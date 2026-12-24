#!/usr/bin/env python3
"""Downloads the tables of the latest build of the Forever client into dev/update/cache/<build>/.

    python3 dev/update/fetch.py            the latest build
    python3 dev/update/fetch.py --check    only says whether there is a newer one than the addon knows
"""
import sys
import time

import client


def main():
    build, last = client.latest_build(), client.known()["build"]
    print(f"client {build}, addon up to date with {last}")
    if "--check" in sys.argv:
        return int(build != last)
    target = client.folder(build)
    target.mkdir(parents=True, exist_ok=True)
    wanted = [(t, l) for t in client.NAMED for l in client.LOCALES] + [(t, "enUS") for t in client.PLAIN]
    for name, locale in wanted:
        path = target / f"{name}.{locale}.csv"
        if path.exists():
            continue
        data = client.get(f"https://wago.tools/db2/{name}/csv?product={client.PRODUCT}&locale={locale}&build={build}")
        if not data.startswith(b"ID") and b"ID" not in data[:400]:
            sys.exit(f"{name} {locale}: not a table")
        part = path.with_suffix(".part")
        part.write_bytes(data)
        part.replace(path)  # never half a table
        print(path.name)
        time.sleep(1)
    print(f"now: python3 dev/update/report.py {build}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
