#!/usr/bin/env python3
"""Safely extract and validate a root-layout Fireroz Saathi Phase 1 ZIP."""
import pathlib
import stat
import sys
import zipfile

REQUIRED_DIRS = {'frontend', 'backend', 'admin-panel'}
REQUIRED_FILES = (
    pathlib.Path('frontend/lib/main.dart'),
    pathlib.Path('frontend/android/app/src/main/AndroidManifest.xml'),
)
MAX_UNCOMPRESSED_BYTES = 1_000_000_000
MAX_ENTRIES = 20_000


def safe_extract(archive: pathlib.Path, output: pathlib.Path) -> None:
    output = output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(archive) as zf:
        infos = zf.infolist()
        if len(infos) > MAX_ENTRIES:
            raise ValueError(f'Archive has too many entries: {len(infos)}')
        if sum(i.file_size for i in infos) > MAX_UNCOMPRESSED_BYTES:
            raise ValueError('Archive exceeds the uncompressed size limit')
        names: set[str] = set()
        for info in infos:
            name = info.filename
            path = pathlib.PurePosixPath(name)
            if not name or path.is_absolute() or '..' in path.parts:
                raise ValueError(f'Unsafe ZIP path: {name!r}')
            if '\\' in name or (path.parts and ':' in path.parts[0]):
                raise ValueError(f'Non-portable ZIP path rejected: {name!r}')
            mode = info.external_attr >> 16
            if stat.S_ISLNK(mode):
                raise ValueError(f'Symlink rejected: {name!r}')
            target = (output / pathlib.Path(*path.parts)).resolve()
            if target != output and output not in target.parents:
                raise ValueError(f'Path escapes output: {name!r}')
            names.add(path.parts[0])
        missing = REQUIRED_DIRS - names
        if missing:
            raise ValueError(f'ZIP root missing required folders: {sorted(missing)}')
        zf.extractall(output)
    missing_files = [str(p) for p in REQUIRED_FILES if not (output / p).is_file()]
    missing_dirs = [name for name in REQUIRED_DIRS if not (output / name).is_dir()]
    if missing_files or missing_dirs:
        raise ValueError(f'Extracted project validation failed; dirs={missing_dirs}, files={missing_files}')


if __name__ == '__main__':
    if len(sys.argv) != 3:
        raise SystemExit('usage: safe_extract.py input.zip output-directory')
    safe_extract(pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]))
    print(f'Validated root-layout project extracted to {pathlib.Path(sys.argv[2]).resolve()}')
