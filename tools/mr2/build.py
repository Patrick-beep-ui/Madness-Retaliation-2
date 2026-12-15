"""Resize only indexed straight-line data initializers, preserving the rest of the SWF."""
import json
from pathlib import Path
from .campaign import Literals, read_campaign
from .swf import Pool, Swf, apply_edits, sha256, u30


def checked_reference(root):
    index = json.loads((root / 'reference/index.json').read_text())
    raw = (root / 'reference/base.swf').read_bytes()
    if sha256((root / 'reference/original.swf').read_bytes()) != index['original_sha256']:
        raise ValueError('Preserved original.swf hash mismatch')
    if sha256(raw) != index['base_sha256']:
        raise ValueError('Pinned reference/base.swf hash mismatch')
    for path, expected in index['source_hashes'].items():
        if sha256((root / path).read_bytes()) != expected:
            raise ValueError(f'Read-only AS3 reference changed: {path}')
    snapshot = read_campaign(root / 'reference/snapshot')
    for name, expected in index['snapshot_hashes'].items():
        if sha256((root / 'reference/snapshot' / (name + '.json')).read_bytes()) != expected:
            raise ValueError(f'Pinned snapshot changed: {name}')
    return index, raw, snapshot


def build(root, directory=None):
    root = Path(root)
    index, raw, baseline = checked_reference(root)
    campaign = read_campaign(directory or root / 'campaign')
    swf = Swf.read(raw)
    tag_index, abc_start, abc = swf.abc()
    pool = Pool(abc)
    compiler = Literals(pool, index['references'])
    abc_edits = []
    changed = []
    method_changes = []
    for method, meta in index['methods'].items():
        code = abc[meta['code_offset']:meta['code_offset'] + meta['code_length']]
        if sha256(code) != meta['code_sha256'] or abc[meta['header_start']:meta['code_offset']].hex() != meta['header_hex']:
            raise ValueError(f'Indexed method mismatch: {method}')
        code_edits = []
        max_stack = meta['maxstack']
        for name, block in meta['blocks'].items():
            if name.startswith('inventory.'):
                category = name.split('.')[1]
                value, old = campaign['inventory'][category], baseline['inventory'][category]
            else:
                value, old = campaign[name], baseline[name]
            if value == old:
                continue
            changed.append(name)
            if name.startswith('inventory.'):
                literal, peak = compiler.compile(value)
                replacement = bytes.fromhex(block['findproperty']) + literal + bytes.fromhex(block['initproperty'])
                max_stack = max(max_stack, 1 + peak)
            else:
                replacement = bytearray(bytes.fromhex(block['findproperty']) + b'\x56\x00' + bytes.fromhex(block['initproperty']))
                order = [key for key in block['order'] if key in value]
                order += sorted(set(value) - set(order), key=int)
                for key in order:
                    room, _ = compiler.compile(int(key))
                    literal, peak = compiler.compile(value[key])
                    replacement += bytes.fromhex(block['getlex']) + room + literal + bytes.fromhex(block['setproperty'])
                    max_stack = max(max_stack, 2 + peak)
                replacement = bytes(replacement)
            code_edits.append((block['start'], block['end'], replacement))
        if code_edits:
            new_code = apply_edits(code, code_edits)
            header = b''.join(u30(n) for n in (max_stack, meta['localcount'], meta['initscopedepth'], meta['maxscopedepth'], len(new_code)))
            abc_edits.append((meta['header_start'], meta['code_offset'] + meta['code_length'], header + new_code))
            method_changes.append({'method': method, 'old_code_bytes': len(code), 'new_code_bytes': len(new_code),
                                   'old_max_stack': meta['maxstack'], 'new_max_stack': max_stack})
    if campaign['settings'] != baseline['settings']:
        old_name = baseline['settings']['save_namespace']
        if pool.strings.count(old_name) != 1:
            raise ValueError('Expected one interned save namespace')
        pool.strings[pool.strings.index(old_name)] = campaign['settings']['save_namespace']
        changed.append('settings.save_namespace')
    encoded_pool = pool.encoded()
    if encoded_pool != abc[pool.integer_start:pool.end]:
        abc_edits.append((pool.integer_start, pool.end, encoded_pool))
    if abc_edits:
        patched_abc = apply_edits(abc, abc_edits)
        swf.tags[tag_index].payload = swf.tags[tag_index].payload[:abc_start] + patched_abc
        output = swf.write()
    else:
        output = raw  # Preserve the known-good compressed stream exactly.
    check = Swf.read(output)
    old_swf = Swf.read(raw)
    if check.movie_header != old_swf.movie_header or len(check.tags) != len(old_swf.tags):
        raise ValueError('Unexpected container change')
    for i, (old, new) in enumerate(zip(old_swf.tags, check.tags)):
        if old.code != new.code or (i != tag_index and old.payload != new.payload):
            raise ValueError(f'Unexpected resource/code tag change: {i}')
    manifest = {'schema_version': 1, 'base_sha256': sha256(raw), 'output_sha256': sha256(output),
                'byte_identical_to_verified_test02': output == raw, 'output_bytes': len(output),
                'changed_data': changed, 'resized_methods': method_changes,
                'all_non_code_tags_preserved': True, 'original_game_save_untouched': True,
                'save_namespace': campaign['settings']['save_namespace'],
                'visual_map_updated': False,
                'runtime_validation': 'user_confirmed_test02_identical_bytes' if output == raw else 'pending_Flash_Player_test'}
    return output, manifest
