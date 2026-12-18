import pathlib
import tempfile
import unittest
import zipfile

from safe_extract import safe_extract

ROOT = pathlib.Path(__file__).resolve().parents[2]
ARCHIVE = ROOT / 'Fireroz_Saathi_Phase_1.zip'


class SafeExtractTest(unittest.TestCase):
    def test_generated_zip_root_layout(self):
        with tempfile.TemporaryDirectory() as td:
            out = pathlib.Path(td) / 'out'
            safe_extract(ARCHIVE, out)
            self.assertTrue((out / 'frontend/lib/main.dart').is_file())
            self.assertTrue((out / 'backend/package.json').is_file())
            self.assertTrue((out / 'admin-panel/package.json').is_file())

    def test_rejects_path_traversal(self):
        with tempfile.TemporaryDirectory() as td:
            source = pathlib.Path(td) / 'bad.zip'
            with zipfile.ZipFile(source, 'w') as z:
                z.writestr('../escape.txt', 'bad')
            with self.assertRaises(ValueError):
                safe_extract(source, pathlib.Path(td) / 'out')

    def test_rejects_symlink_entry(self):
        with tempfile.TemporaryDirectory() as td:
            source = pathlib.Path(td) / 'bad.zip'
            with zipfile.ZipFile(source, 'w') as z:
                info = zipfile.ZipInfo('frontend/link')
                info.create_system = 3
                info.external_attr = (0o120777 << 16)
                z.writestr(info, '../escape')
            with self.assertRaises(ValueError):
                safe_extract(source, pathlib.Path(td) / 'out')


if __name__ == '__main__':
    unittest.main()
