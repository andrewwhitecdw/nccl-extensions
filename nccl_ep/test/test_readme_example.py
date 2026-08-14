#!/usr/bin/env python3
"""Verify README LL rank-major out_topk_idx uses ncclInt64."""


def test_rank_major_topk_idx_type():
    with open('nccl_ep/README.md') as f:
        readme = f.read()

    block = readme.split(
        '// Rank-major REQUIRES dispatch to also return per-slot routing metadata, both')[1]
    block = block.split('dispatch_out.topk_idx')[0]

    assert 'sizeof(int64_t)' in block
    assert 'ncclInt64' in block
    assert 'sizeof(int32_t)' not in block
    assert 'ncclInt32' not in block


