"""Convert an integer between decimal and binary representations.

Input format: D2B <decimal_integer> or B2D <binary_digits>
The first line of standard input is also accepted as two whitespace-separated tokens.
"""

from __future__ import annotations

import argparse
import sys


def convert(choice: str, value: str) -> str:
    """Return the converted value, or a readable validation message."""
    mode = choice.strip().upper()

    if mode == "D2B":
        try:
            number = int(value, 10)
        except ValueError:
            return "Invalid decimal number"
        sign = "-" if number < 0 else ""
        return sign + format(abs(number), "b")

    if mode == "B2D":
        digits = value.strip()
        if not digits or any(digit not in "01" for digit in digits):
            return "Invalid binary number"
        return str(int(digits, 2))

    return "Invalid choice"


def main() -> int:
    parser = argparse.ArgumentParser(description="Convert decimal and binary integers.")
    parser.add_argument("choice", nargs="?", help="D2B (decimal to binary) or B2D")
    parser.add_argument("value", nargs="?", help="integer to convert")
    args = parser.parse_args()

    if args.choice is not None and args.value is not None:
        print(convert(args.choice, args.value))
        return 0

    # Keep compatibility with coding platforms that send stdin instead of CLI args.
    fields = sys.stdin.read().split()
    if len(fields) != 2:
        print("Usage: D2B <decimal_integer> or B2D <binary_digits>")
        return 2

    print(convert(fields[0], fields[1]))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
