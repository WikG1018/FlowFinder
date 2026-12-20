#!/usr/bin/env bash
set -eu
test "$1" = --qa-tour
test "$2" = --qa-output
case "$MODE" in
  crash) exit 1 ;;
  nooutput) exit 0 ;;
esac
/usr/bin/python3 - "$3" <<'PY'
import os,sys,json
with open(os.path.join(sys.argv[1],"qa-report.json"),"w") as out:
    json.dump(dict(buildVersion="123" if os.environ["MODE"] != "wrong" else "999",
                   allPassed=True,assertions=[{"passed": True}]*15),out)
PY
