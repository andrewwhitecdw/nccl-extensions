import pathlib
import re

README = pathlib.Path(__file__).resolve().parents[1] / "README.md"


def test_readme_quickstart_topk_idx_pointer():
    text = README.read_text()
    match = re.search(r"```c\n(.*?)```", text, re.DOTALL)
    assert match, "C quick-start block not found in README"
    block = match.group(1)
    bad = [
        line
        for line in block.splitlines()
        if ("ncclEpCreateHandle" in line or "ncclEpUpdateHandle" in line)
        and re.search(r"&\s*(new_)?topk_idx\s*,", line)
    ]
    assert not bad, (
        "README quick-start passes address of a topk_idx pointer to a function "
        "expecting const ncclEpTensor_t*:\n" + "\n".join(bad)
    )


if __name__ == "__main__":
    test_readme_quickstart_topk_idx_pointer()
