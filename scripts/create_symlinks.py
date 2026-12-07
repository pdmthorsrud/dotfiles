#!/usr/bin/env python3
"""Symlink everything in this repo to where the tools expect it.

Usage:
    create_symlinks.py            interactive (asks per item)
    create_symlinks.py -y         accept all, back up anything that is in the way
    create_symlinks.py -n         dry run, only print what would happen

No dependencies: the repo location is derived from this file's location.
"""
import argparse
import platform
import shutil
import sys
import time
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
HOME = Path.home()
CONFIG = HOME / ".config"
IS_MAC = platform.system() == "Darwin"

# (repo path, destination, mac_only)
LINKS = [
    # shell (starship is read straight from the repo via STARSHIP_CONFIG in zshrc)
    ("dots/zshrc", HOME / ".zshrc", False),
    ("dots/aliases", HOME / ".aliases", False),
    ("dots/envfile_mac", HOME / ".envfile_mac", True),
    ("dots/envfile_linux", HOME / ".envfile_linux", False),
    ("dots/p10k.zsh", HOME / ".p10k.zsh", False),
    # terminal / multiplexer / editor
    ("dots/tmux.conf", CONFIG / "tmux" / "tmux.conf", False),
    ("nvim", CONFIG / "nvim", False),
    ("ghostty", CONFIG / "ghostty", False),
    ("dots/everforest-dark-medium.itermcolors", HOME / ".everforest-dark-medium.itermcolors", True),
    # macOS window management / bar
    ("dots/aerospace.toml", HOME / ".aerospace.toml", True),
    ("sketchybar", CONFIG / "sketchybar", True),
]


def confirm(prompt: str) -> bool:
    while True:
        answer = input(f"{prompt} ([y]/n) ").strip().lower()
        if answer in ("y", ""):
            return True
        if answer == "n":
            return False
        print("Invalid option, please answer y or n.")


def link(src: Path, dest: Path, args) -> None:
    if dest.is_symlink() and dest.resolve() == src.resolve():
        print(f"ok       {dest} (already linked)")
        return

    if not (args.yes or args.dry_run) and not confirm(f"Link {dest} -> {src}?"):
        print(f"skipped  {dest}")
        return

    if dest.is_symlink() or dest.exists():
        if dest.is_symlink():
            action = "relink"
        else:
            backup = dest.with_name(f"{dest.name}.bak-{time.strftime('%Y%m%d%H%M%S')}")
            action = f"backup -> {backup.name}, then link"
        if not args.yes and not args.dry_run and not confirm(f"{dest} exists ({action}). Continue?"):
            print(f"skipped  {dest}")
            return
        print(f"{'would ' if args.dry_run else ''}{action:8} {dest}")
        if args.dry_run:
            return
        if dest.is_symlink():
            dest.unlink()
        else:
            shutil.move(str(dest), str(backup))
    else:
        print(f"{'would ' if args.dry_run else ''}link     {dest} -> {src}")
        if args.dry_run:
            return

    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.symlink_to(src)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("-y", "--yes", action="store_true", help="don't ask, back up conflicting files")
    parser.add_argument("-n", "--dry-run", action="store_true", help="only print what would be done")
    args = parser.parse_args()

    for rel, dest, mac_only in LINKS:
        src = REPO / rel
        if mac_only and not IS_MAC:
            continue
        if not src.exists():
            print(f"missing  {src} (skipped)")
            continue
        link(src, dest, args)
    return 0


if __name__ == "__main__":
    sys.exit(main())
