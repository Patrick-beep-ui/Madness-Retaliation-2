"""Check that the committed SWF and manifest reproduce the current campaign."""
import json
from pathlib import Path
from mr2.build import build
from mr2.reference import extract
from mr2.swf import sha256

ROOT = Path(__file__).resolve().parents[1]

if __name__ == '__main__':
    try:
        output, expected = build(ROOT)
        actual = (ROOT / 'Madness_Retaliation_Prueba.swf').read_bytes()
        if actual != output:
            raise ValueError('Stable SWF differs from campaign; run python tools/build.py')
        if json.loads((ROOT / 'BUILD_MANIFEST.json').read_text()) != expected:
            raise ValueError('Stale BUILD_MANIFEST.json')
        extracted, catalog = extract(ROOT)
        for name, value in extracted.items():
            snapshot = json.loads((ROOT / 'reference/snapshot' / (name + '.json')).read_text())
            if snapshot != value:
                raise ValueError(f'Source/snapshot mismatch: {name}')
        if catalog != json.loads((ROOT / 'reference/item_ids.json').read_text()):
            raise ValueError('Catalog/reference mismatch')
        print(f'PASS: reproducible SWF {sha256(actual)}; source snapshots and resources verified')
    except (ValueError, KeyError, OSError) as error:
        raise SystemExit(f'Verification failed: {error}')
