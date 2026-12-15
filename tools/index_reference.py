"""Regenerate the pinned edit index from FFDec's MainTimeline p-code export.
Optional maintenance command; ordinary builds do not require Java or FFDec.
"""
import argparse
import re
from pathlib import Path
from mr2.reference import TABLES, INVENTORY, extract, write_json
from mr2.swf import Pool, Swf, read_u, sha256, u30

ROOT = Path(__file__).resolve().parents[1]


def instructions(text, method):
    lines = [line.strip() for line in text.splitlines()]
    start = next(i for i, line in enumerate(lines)
                 if line.startswith('trait method ') and line.endswith(f',"{method}")'))
    code_start = next(i for i in range(start, len(lines)) if lines[i] == 'code')
    code_end = next(i for i in range(code_start, len(lines)) if lines[i] == 'end ; code')
    headers = {}
    for key in ('maxstack', 'localcount', 'initscopedepth', 'maxscopedepth'):
        headers[key] = next(int(line.split()[1]) for line in lines[start:code_start] if line.startswith(key + ' '))
    ops = []
    offset = 0
    for i in range(code_start + 1, code_end):
        line = lines[i]
        if re.fullmatch(r'; [0-9a-f]{2}(?: [0-9a-f]{2})*', line):
            blob = bytes.fromhex(line[2:])
            op = lines[i + 1]
            if re.match(r'^(if\w*|jump|lookupswitch|throw)\b', op):
                raise ValueError(f'Cannot resize control-flow method {method}')
            ops.append({'offset': offset, 'bytes': blob, 'op': op})
            offset += len(blob)
    return headers, ops


def index(pcode_path):
    text = pcode_path.read_text()
    raw = (ROOT / 'reference/base.swf').read_bytes()
    _, _, abc = Swf.read(raw).abc()
    snapshot, catalog = extract(ROOT)
    result = {'schema_version': 1, 'base_sha256': sha256(raw),
              'original_sha256': sha256((ROOT / 'reference/original.swf').read_bytes()),
              'tool': 'JPEXS Free Flash Decompiler 26.6.0', 'methods': {}, 'references': {}}
    for method in ('frame2', 'setDefaultLootData', 'setDefaultLockData'):
        headers, ops = instructions(text, method)
        code = b''.join(op['bytes'] for op in ops)
        if abc.count(code) != 1:
            raise ValueError(f'P-code does not match the pinned base: {method}')
        offset = abc.index(code)
        header = b''.join(u30(headers[k]) for k in ('maxstack', 'localcount', 'initscopedepth', 'maxscopedepth')) + u30(len(code))
        header_start = offset - len(header)
        if abc[header_start:offset] != header:
            raise ValueError('Method body header mismatch')
        exception_count, _ = read_u(abc, offset + len(code))
        if exception_count:
            raise ValueError('Cannot resize a method with exception handlers')
        meta = {'code_offset': offset, 'code_length': len(code), 'code_sha256': sha256(code),
                'header_start': header_start, 'header_hex': header.hex(), **headers, 'blocks': {}}
        for filename, (field, owner) in TABLES.items():
            if owner != method:
                continue
            qname = f'QName(PackageNamespace(""),"{field}")'
            first = next(i for i, op in enumerate(ops) if op['op'] == 'findproperty ' + qname)
            if ops[first + 1]['op'] != 'newarray 0' or ops[first + 2]['op'] != 'initproperty ' + qname:
                raise ValueError('Unexpected table initialization')
            cursor = first + 3
            keys = []
            setter = None
            while cursor < len(ops) and ops[cursor]['op'] == 'getlex ' + qname:
                key = int(ops[cursor + 1]['op'].split()[1])
                end = next(i for i in range(cursor + 2, len(ops)) if ops[i]['op'].startswith('setproperty '))
                keys.append(str(key))
                setter = ops[end]['bytes'].hex()
                cursor = end + 1
            if set(keys) != set(snapshot[filename]):
                raise ValueError(f'Source/p-code assignment mismatch: {filename}')
            meta['blocks'][filename] = {'start': ops[first]['offset'], 'end': ops[cursor]['offset'],
                                       'findproperty': ops[first]['bytes'].hex(),
                                       'initproperty': ops[first + 2]['bytes'].hex(),
                                       'getlex': ops[first + 3]['bytes'].hex(),
                                       'setproperty': setter, 'order': keys}
        if method == 'frame2':
            for category, field in INVENTORY.items():
                qname = f'QName(PackageNamespace(""),"{field}")'
                first = next(i for i, op in enumerate(ops) if op['op'] == 'findproperty ' + qname)
                last = next(i for i in range(first, len(ops)) if ops[i]['op'] == 'initproperty ' + qname)
                meta['blocks']['inventory.' + category] = {
                    'start': ops[first]['offset'], 'end': ops[last + 1]['offset'],
                    'findproperty': ops[first]['bytes'].hex(), 'initproperty': ops[last]['bytes'].hex()}
        result['methods'][method] = meta
        for op in ops:
            for field in ('jesusdata', 'trickydata'):
                if op['op'] == f'getlex QName(PackageNamespace(""),"{field}")':
                    result['references'][field] = op['bytes'].hex()
    result['snapshot_hashes'] = {}
    for name, value in snapshot.items():
        path = ROOT / 'reference/snapshot' / (name + '.json')
        write_json(path, value)
        result['snapshot_hashes'][name] = sha256(path.read_bytes())
    result['source_hashes'] = {
        str(p.relative_to(ROOT)): sha256(p.read_bytes()) for p in sorted((ROOT / 'reference/as3').rglob('*.as'))
    }
    write_json(ROOT / 'reference/index.json', result)
    write_json(ROOT / 'reference/item_ids.json', catalog)
    return snapshot


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('pcode', type=Path)
    parser.add_argument('--initialize-campaign', action='store_true')
    args = parser.parse_args()
    snapshot = index(args.pcode)
    if args.initialize_campaign:
        for name, value in snapshot.items():
            write_json(ROOT / 'campaign' / (name + '.json'), value)
    print('Reference indexed: 3 branch-free methods; campaign tables checked against AS3')
