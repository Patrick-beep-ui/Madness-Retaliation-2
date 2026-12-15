"""Campaign schema and limited AVM2 literal compiler for the pinned base."""
import json
import math
import re
from pathlib import Path
from .swf import u30

FILES = ('rooms', 'enemies', 'lockers', 'access', 'inventory', 'settings')
REFERENCES = ('jesusdata', 'trickydata')


def read_campaign(directory):
    directory = Path(directory)
    values = {}
    for name in FILES:
        with (directory / (name + '.json')).open(encoding='utf-8') as handle:
            values[name] = json.load(handle)
    validate(values)
    return values


def require(condition, message):
    if not condition:
        raise ValueError(message)


def integer(value, low, high):
    return type(value) is int and low <= value <= high


def room_keys(table, name):
    require(isinstance(table, dict), f'{name}: expected an object keyed by room ID')
    for key in table:
        require(isinstance(key, str) and key.isascii() and key.isdigit() and str(int(key)) == key
                and 1 <= int(key) <= 176, f'{name}: invalid room ID {key!r}; current visual map has 176 rooms')


def validate(c):
    require(set(c) == set(FILES), 'Unexpected/missing campaign files')
    for name in ('rooms', 'enemies', 'lockers', 'access'):
        room_keys(c[name], name)
    require(set(c['rooms']) == {str(i) for i in range(1, 177)}, 'rooms: keep definitions for IDs 1–176 in phase 1')
    for room, links in c['rooms'].items():
        require(isinstance(links, list) and len(links) == 4 and all(integer(n, 0, 176) for n in links),
                f'rooms[{room}]: expected [left, right, up, down] using 0 for no exit')
    for room, enemies in c['enemies'].items():
        if isinstance(enemies, dict):
            require(set(enemies) == {'$ref'} and enemies['$ref'] in REFERENCES, f'enemies[{room}]: invalid shared group reference')
            continue
        require(isinstance(enemies, list) and len(enemies) <= 12, f'enemies[{room}]: supported maximum is 12 enemies')
        for e in enemies:
            fields = {'col', 'row', 'weapon1', 'head', 'armor', 'charclass', 'abshp'}
            require(isinstance(e, dict) and fields <= set(e) and set(e) <= fields | {'weapon2', 'scale'}, f'enemies[{room}]: invalid enemy fields')
            require(integer(e['col'], 0, 10) and integer(e['row'], 0, 5), f'enemies[{room}]: invalid tile')
            require(integer(e['weapon1'], 1, 21) and integer(e.get('weapon2', 1), 1, 21), f'enemies[{room}]: invalid weapon ID')
            require(integer(e['head'], 1, 20) and integer(e['armor'], 1, 20), f'enemies[{room}]: invalid gear ID')
            require(e['charclass'] in ('NONE', 'CQB', 'Assault', 'Heavy'), f'enemies[{room}]: invalid class')
            require(integer(e['abshp'], 0, 4096), f'enemies[{room}]: invalid HP override')
            scale = e.get('scale', 1)
            require(type(scale) in (int, float) and math.isfinite(scale) and 0.25 <= scale <= 4, f'enemies[{room}]: invalid scale')
    for room, entries in c['lockers'].items():
        require(isinstance(entries, list) and len(entries) <= 3, f'lockers[{room}]: the existing interface supports at most 3 reward slots')
        for item in entries:
            require(isinstance(item, dict) and set(item) == {'type', 'id', 'qty'}, f'lockers[{room}]: invalid reward fields')
            require(item['type'] in ('hand', 'head', 'armor', 'item'), f'lockers[{room}]: invalid reward type')
            max_id = 11 if item['type'] == 'item' else 20
            require(integer(item['id'], 1, max_id) and integer(item['qty'], 1, 99), f'lockers[{room}]: invalid reward ID/quantity')
    for room, lock in c['access'].items():
        require(isinstance(lock, dict) and set(lock) == {'door', 'type', 'level'}, f'access[{room}]: invalid lock fields')
        require(lock['door'] in ('left', 'right', 'up', 'down') and lock['type'] in ('door', 'elev', 'crack')
                and integer(lock['level'], 0, 4), f'access[{room}]: invalid lock')
        directions = ('up', 'down') if lock['type'] == 'elev' else ('left', 'right')
        require(lock['door'] in directions, f'access[{room}]: direction incompatible with lock type')
    require(isinstance(c['inventory'], dict) and set(c['inventory']) == {'items', 'heads', 'bodies', 'weapons'}, 'inventory: invalid categories')
    for name, stock in c['inventory'].items():
        length = 11 if name == 'items' else 21
        require(isinstance(stock, list) and len(stock) == length and all(integer(n, -1, 99) for n in stock), f'inventory.{name}: invalid stock vector')
    s = c['settings']
    require(isinstance(s, dict) and set(s) == {'schema_version', 'save_namespace'} and type(s['schema_version']) is int and s['schema_version'] == 1, 'settings: unsupported schema')
    require(isinstance(s['save_namespace'], str) and re.fullmatch(r'[A-Za-z][A-Za-z0-9_]{0,63}', s['save_namespace']), 'settings: invalid save name')
    require(s['save_namespace'] != 'madness_retaliation', 'settings: the original save name is reserved')


class Literals:
    def __init__(self, pool, references):
        self.pool = pool
        self.references = references

    def compile(self, value):
        """Return bytecode and the maximum temporary operand-stack depth."""
        if value is None:
            return b'\x20', 1
        if type(value) is bool:
            return (b'\x26' if value else b'\x27'), 1
        if type(value) is int:
            if -128 <= value <= 127:
                return bytes([0x24, value & 255]), 1
            if 0 <= value <= 32767:
                return b'\x25' + u30(value), 1
            raise ValueError('Integer literal outside supported range')
        if type(value) is float:
            return b'\x2f' + u30(self.pool.double(value)), 1
        if isinstance(value, str):
            return b'\x2c' + u30(self.pool.string(value)), 1
        if isinstance(value, list):
            code = bytearray()
            peak = 1
            for i, child in enumerate(value):
                part, depth = self.compile(child)
                code += part
                peak = max(peak, i + depth)
            return bytes(code) + b'\x56' + u30(len(value)), peak
        if isinstance(value, dict):
            if set(value) == {'$ref'}:
                return bytes.fromhex(self.references[value['$ref']]), 1
            code = bytearray()
            peak = 1
            for i, (key, child) in enumerate(value.items()):
                code += b'\x2c' + u30(self.pool.string(key))
                part, depth = self.compile(child)
                code += part
                peak = max(peak, 2 * i + 1 + depth)
            return bytes(code) + b'\x55' + u30(len(value)), peak
        raise ValueError(f'Unsupported literal type: {type(value).__name__}')
