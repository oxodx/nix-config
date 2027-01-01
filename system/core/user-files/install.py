import json
import os
import re
import shutil
import sys
import tempfile
from pathlib import Path


LEGACY = re.compile(r"/nix/store/[a-z0-9]{32}-home-manager-files/")


def install_file(path, source, mutable):
    if path.is_symlink():
        previous = os.readlink(path)
        if previous == str(source) and not mutable:
            return
        if previous != str(source) and not LEGACY.match(previous):
            raise FileExistsError(path)
    else:
        previous = None
        if path.exists():
            raise FileExistsError(path)
        if not mutable:
            path.symlink_to(source)
            return

    with tempfile.TemporaryDirectory(dir=path.parent) as temp:
        staged = Path(temp) / "file"
        if mutable:
            shutil.copyfile(source, staged)
            staged.chmod(0o600)
        else:
            staged.symlink_to(source)
        if previous is None:
            os.link(staged, path)
        elif path.is_symlink() and os.readlink(path) == previous:
            staged.replace(path)
        else:
            raise FileExistsError(path)


def install(home, files, retired, directories, source_root=Path("/etc/home-files")):
    for key in (".gnupg", ".ssh"):
        (home / key).mkdir(mode=0o700, exist_ok=True)
    for key in directories:
        (home / key).mkdir(parents=True, exist_ok=True)
    for key in retired:
        path = home / key
        if path.is_symlink() and LEGACY.match(os.readlink(path)):
            path.unlink()
    for key, mutable in files.items():
        path = home / key
        path.parent.mkdir(parents=True, exist_ok=True)
        try:
            install_file(path, source_root / key, mutable)
        except FileExistsError:
            print(f"Keeping existing {key}", file=sys.stderr)


if __name__ == "__main__":
    manifest = json.loads(Path(sys.argv[2]).read_text())
    install(Path(sys.argv[1]), **manifest)
