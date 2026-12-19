"""Counts the lines, words and characters of files or of standard input."""

import argparse
import collections
import sys


def main():
    parser = argparse.ArgumentParser(
        prog="wordcount", description="Count lines, words and characters."
    )
    parser.add_argument("files", nargs="*", help="files to read (standard input if none)")
    parser.add_argument("--top", type=int, default=0, metavar="N",
                        help="also list the N most common words")
    args = parser.parse_args()

    texts = []
    if not args.files:
        texts.append(("input", sys.stdin.read()))
    for name in args.files:
        try:
            with open(name) as file:
                texts.append((name, file.read()))
        except FileNotFoundError:
            print(f"wordcount: no such file: {name}", file=sys.stderr)
            return 1

    words = collections.Counter()
    for name, text in texts:
        print(f"{name}: lines {len(text.splitlines())}, words {len(text.split())}, "
              f"characters {len(text)}")
        words.update(word.lower().strip(".,;:!?") for word in text.split())

    for word, count in words.most_common(args.top):
        print(f"{count:4} {word}")
    return 0


sys.exit(main())
