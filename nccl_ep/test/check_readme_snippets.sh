#!/bin/bash
# Sanity-check the README quick-start C snippet against the public API contract:
# ncclEpCreateHandle / ncclEpUpdateHandle take a const ncclEpTensor_t* for
# topk_idx, so the snippet must pass the bare pointer, not &topk_idx.

set -e

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
README="$ROOT/README.md"

awk '/^```c$/{p=1;next} /^```$/{p=0} p' "$README" > /tmp/nccl_ep_quickstart.c

if grep -E 'ncclEp(Create|Update)Handle.*&topk_idx' /tmp/nccl_ep_quickstart.c; then
    echo "ERROR: README quick-start passes address of topk_idx pointer" >&2
    exit 1
fi

grep -q 'ncclEpCreateHandle(.*layout, topk_idx,' /tmp/nccl_ep_quickstart.c
grep -q 'ncclEpUpdateHandle(.*new_topk_idx,' /tmp/nccl_ep_quickstart.c

echo "README quick-start topk_idx usage OK"
