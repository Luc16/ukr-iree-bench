"""Print a summary table from a tile_bench CSV.

    python3 bench/summarize.py results/<host>_<isa>.csv

One row per (mode, K, accumulate, tile): IREE and ukr median GFLOP/s, their
ratio (ukr / IREE), and ukr's share of the measured FMA peak. Tiles that only
ukr has show no IREE column. Standard library only.
"""

import csv
import sys
from collections import defaultdict


def main(path):
    with open(path) as f:
        rows = list(csv.DictReader(f))
    if not rows:
        print("no rows")
        return
    peak = float(rows[0]["peak_gflops"])
    cells = defaultdict(dict)  # (mode, K, acc, tile) -> impl -> row
    order = []
    for r in rows:
        key = (r["mode"], int(r["K"]), int(r["accumulate"]), f'{r["M0"]}x{r["N0"]}')
        if key not in cells:
            order.append(key)
        cells[key][r["impl"]] = r

    print(f"measured FMA peak: {peak:.1f} GFLOP/s; GFLOP/s are medians, "
          f"ratio = ukr / iree, mad = median abs deviation")
    hdr = f'{"mode":<16}{"K":>6}{"acc":>4}  {"tile":<7}{"iree":>9}{"ukr":>9}{"ratio":>7}{"ukr %pk":>9}{"mad%":>6}'
    print(hdr)
    print("-" * len(hdr))
    last = None
    for key in order:
        mode, k, acc, tile = key
        if last and (mode, k, acc) != last:
            print()
        last = (mode, k, acc)
        c = cells[key]
        iree = float(c["iree"]["median_gflops"]) if "iree" in c else None
        ukr = float(c["ukr"]["median_gflops"]) if "ukr" in c else None
        mad = max(float(r["mad_pct"]) for r in c.values())
        fmt = lambda v: f"{v:9.1f}" if v is not None else f'{"-":>9}'
        ratio = f"{ukr / iree:7.2f}" if iree and ukr else f'{"-":>7}'
        pk = f"{100 * ukr / peak:8.0f}%" if ukr else f'{"-":>9}'
        print(f"{mode:<16}{k:>6}{acc:>4}  {tile:<7}{fmt(iree)}{fmt(ukr)}{ratio}{pk}{mad:6.1f}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    main(sys.argv[1])
