"""Expose four Rattle functions to AppKit. Reject any change of ABI."""
import pathlib
import re

src = pathlib.Path("build/work/llvm/orbit.ll").read_text()
entries = [
    ("archive", "i64", "i64 %p0, i64 %p1, i64 %p2"),
    ("burn", "zeroext i8", "i64 %p0, i64 %p1, ptr %p2"),
    ("step", "zeroext i8", "ptr %p0, ptr %p1"),
    ("charts::chart", "void", "i64 %p0, ptr %p1"),
]
for name, ret, args in entries:
    pattern = rf'^define internal {ret} (@"orbit::{name}\.[0-9a-f]+")\({re.escape(args)}\)'
    [orig] = re.findall(pattern, src, re.M)
    symbol = "@orbit_" + name.split("::")[-1]
    src = src.replace("define internal " + ret + " " + orig, "define " + ret + " " + orig)
    src = src.replace(orig, symbol)
pathlib.Path("build/flight.ll").write_text(src)
