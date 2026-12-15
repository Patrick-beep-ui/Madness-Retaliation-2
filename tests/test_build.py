"""Integration checks for the pinned SWF and variable-length data edits."""
import copy
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from mr2.build import build
from mr2.campaign import read_campaign, validate
from mr2.reference import extract, write_json
from mr2.swf import Swf, sha256


def resized_variant():
    c = read_campaign(ROOT / 'campaign')
    c['rooms']['1'][1] = 3
    for i in range(8):
        extra = copy.deepcopy(c['enemies']['3'][-1])
        extra.update(col=8 + i // 6, row=i % 6, abshp=300, scale=1.375)
        c['enemies']['3'].append(extra)
    rewards = c['lockers'].pop('2')
    c['lockers']['4'] = rewards + [{'type': 'item', 'id': 1, 'qty': 2}]
    c['access']['4'] = {'door': 'right', 'type': 'door', 'level': 1}
    c['inventory']['heads'][7] = 2
    c['settings']['save_namespace'] = 'madness_phase1_variable_length_verification'
    return c


class BuildTests(unittest.TestCase):
    def write_campaign(self, directory, campaign):
        for name, value in campaign.items():
            write_json(Path(directory) / (name + '.json'), value)

    def test_default_is_user_verified_binary_and_deterministic(self):
        first, manifest = build(ROOT)
        second, manifest2 = build(ROOT)
        self.assertEqual(first, (ROOT / 'reference/base.swf').read_bytes())
        self.assertEqual(first, second)
        self.assertEqual(manifest, manifest2)
        self.assertTrue(manifest['byte_identical_to_verified_test02'])
        self.assertEqual(sha256(first), '77019e29d36dacf0481a28d59e45dc22b8ad171618b74626929022d4e37a8d69')

    def test_variable_length_build_preserves_resources_and_reference(self):
        base = (ROOT / 'reference/base.swf').read_bytes()
        with tempfile.TemporaryDirectory() as td:
            self.write_campaign(td, resized_variant())
            output, manifest = build(ROOT, td)
        self.assertFalse(manifest['byte_identical_to_verified_test02'])
        self.assertEqual(len(manifest['resized_methods']), 3)
        frame = next(m for m in manifest['resized_methods'] if m['method'] == 'frame2')
        self.assertGreater(frame['new_max_stack'], frame['old_max_stack'])
        self.assertNotEqual(len(output), len(base))
        self.assertEqual((ROOT / 'reference/base.swf').read_bytes(), base)
        before, after = Swf.read(base), Swf.read(output)
        self.assertEqual(before.movie_header, after.movie_header)
        self.assertEqual([(t.code, t.payload) for t in before.tags if t.code != 82],
                         [(t.code, t.payload) for t in after.tags if t.code != 82])

    def test_invalid_data_fails_before_output_is_written(self):
        with tempfile.TemporaryDirectory() as td:
            td = Path(td)
            campaign = resized_variant()
            campaign['enemies']['3'][0]['weapon1'] = 999
            self.write_campaign(td / 'campaign', campaign)
            out = td / 'game.swf'
            out.write_bytes(b'KEEP-EXISTING-FILE')
            result = subprocess.run([sys.executable, str(ROOT / 'tools/build.py'), '--campaign', str(td / 'campaign'),
                                     '--output', str(out), '--manifest', str(td / 'manifest.json')], capture_output=True)
            self.assertNotEqual(result.returncode, 0)
            self.assertEqual(out.read_bytes(), b'KEEP-EXISTING-FILE')
            self.assertFalse((td / 'manifest.json').exists())

    def test_guardrails_for_map_capacity_and_original_saves(self):
        campaign = read_campaign(ROOT / 'campaign')
        campaign['settings']['save_namespace'] = 'madness_retaliation'
        with self.assertRaisesRegex(ValueError, 'reserved'):
            validate(campaign)
        campaign = read_campaign(ROOT / 'campaign')
        campaign['rooms']['177'] = [0, 0, 0, 0]
        with self.assertRaisesRegex(ValueError, '176'):
            validate(campaign)
        campaign = read_campaign(ROOT / 'campaign')
        campaign['lockers']['2'] *= 2
        with self.assertRaisesRegex(ValueError, '3 reward slots'):
            validate(campaign)

    def test_truncated_or_trailing_swf_rejected(self):
        base = (ROOT / 'reference/base.swf').read_bytes()
        for bad in (base[:10], base[:-1], base + b'trailing'):
            with self.subTest(size=len(bad)), self.assertRaises(ValueError):
                Swf.read(bad)

    @unittest.skipUnless(os.environ.get('FFDEC_JAR'), 'Optional independent FFDec decompilation check')
    def test_variable_length_tables_match_independent_decompilation(self):
        jar = Path(os.environ['FFDEC_JAR']).resolve()
        with tempfile.TemporaryDirectory() as td:
            td = Path(td)
            expected = resized_variant()
            self.write_campaign(td / 'campaign', expected)
            output, _ = build(ROOT, td / 'campaign')
            swf = td / 'variant.swf'
            swf.write_bytes(output)
            export = td / 'export'
            result = subprocess.run(['java', '-Djava.awt.headless=true', '-jar', str(jar),
                                     '-selectclass', 'Game_fla.MainTimeline,ITEM,SaveMenu,Game_fla.MainMenu_LoadView_126',
                                     '-export', 'script', str(export), str(swf)], capture_output=True, text=True, timeout=60)
            self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
            self.assertNotIn('SEVERE', result.stderr)
            (td / 'reference/as3').mkdir(parents=True)
            shutil.copytree(export / 'scripts', td / 'reference/as3', dirs_exist_ok=True)
            recovered, _ = extract(td)
            self.assertEqual(recovered, expected)
            for relative in ('SaveMenu.as', 'Game_fla/MainMenu_LoadView_126.as'):
                self.assertIn(expected['settings']['save_namespace'], (td / 'reference/as3' / relative).read_text())


if __name__ == '__main__':
    unittest.main()
