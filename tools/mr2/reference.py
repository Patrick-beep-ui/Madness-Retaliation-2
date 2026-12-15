"""Extract the supported JSON data subset from the checked-in AS3 reference."""
import json
import re
from pathlib import Path

TABLES = {
    'rooms': ('roomdata', 'frame2'),
    'enemies': ('enemy_chardata', 'frame2'),
    'lockers': ('lootdata', 'setDefaultLootData'),
    'access': ('lockedrooms', 'setDefaultLockData'),
}
INVENTORY = {
    'items': 'default_gear_item',
    'heads': 'default_gear_head',
    'bodies': 'default_gear_armo',
    'weapons': 'default_gear_hand',
}


def extract(root):
    source = (root / 'reference/as3/Game_fla/MainTimeline.as').read_text()
    item_source = (root / 'reference/as3/ITEM.as').read_text()
    items = {name: int(value) for name, value in re.findall(r'public static var (\w+):\* = (\d+);', item_source)}

    def literal(text):
        text = text.strip()
        if text in ('jesusdata', 'trickydata'):
            return {'$ref': text}
        text = re.sub(r'ITEM\.(\w+)', lambda m: str(items[m[1]]), text)
        return json.loads(text)

    result = {}
    for filename, (field, _) in TABLES.items():
        pattern = rf'\b{field}\[(\d+)\] = (.*?);'
        entries = {}
        for match in re.finditer(pattern, source, re.S):
            value = match[2].strip()
            # Ignore later dynamic writes outside initialization.
            if value.startswith(('[', '{')) or value in ('jesusdata', 'trickydata'):
                key = match[1]
                if key in entries:
                    raise ValueError(f'Duplicate reference assignment: {field}[{key}]')
                entries[key] = literal(value)
        result[filename] = entries
    result['inventory'] = {}
    for category, field in INVENTORY.items():
        match = re.search(rf'\b{field} = (\[[^;]+\]);', source)
        if not match:
            raise ValueError(f'Missing inventory table {field}')
        result['inventory'][category] = literal(match[1])
    save_names = set(re.findall(r'SharedObject\.getLocal\("([^"]+)"\)', source))
    if len(save_names) != 1:
        raise ValueError('Expected one save namespace in MainTimeline')
    result['settings'] = {'schema_version': 1, 'save_namespace': save_names.pop()}
    return result, items


def write_json(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
