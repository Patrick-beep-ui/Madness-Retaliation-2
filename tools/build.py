"""Build the stable SWF from campaign JSON using Python 3.10+ (standard library only)."""
import argparse
import json
from pathlib import Path
from mr2.build import build

ROOT = Path(__file__).resolve().parents[1]


def atomic_write(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary = path.with_name(path.name + '.tmp')
    temporary.write_bytes(data)
    temporary.replace(path)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--campaign', type=Path, default=ROOT / 'campaign')
    parser.add_argument('--output', type=Path, default=ROOT / 'Madness_Retaliation_Prueba.swf')
    parser.add_argument('--manifest', type=Path, default=ROOT / 'BUILD_MANIFEST.json')
    args = parser.parse_args()
    try:
        output, manifest = build(ROOT, args.campaign)
        protected = {(ROOT / 'reference/base.swf').resolve(), (ROOT / 'reference/original.swf').resolve()}
        if args.output.resolve() in protected or (ROOT / 'reference').resolve() in args.output.resolve().parents:
            raise ValueError('Build output cannot overwrite the read-only reference directory')
        if args.manifest.resolve() == args.output.resolve() or (ROOT / 'reference').resolve() in args.manifest.resolve().parents:
            raise ValueError('Invalid manifest path')
        atomic_write(args.output, output)
        atomic_write(args.manifest, (json.dumps(manifest, ensure_ascii=False, indent=2) + '\n').encode())
        print(f'Built {args.output.name}: {len(output):,} bytes; SHA-256 {manifest["output_sha256"]}')
        print('Identical to verified test 02' if manifest['byte_identical_to_verified_test02'] else 'Changed: ' + ', '.join(manifest['changed_data']) + '; gameplay test pending')
    except (ValueError, KeyError, OSError) as error:
        parser.exit(1, f'Build failed: {error}\n')
