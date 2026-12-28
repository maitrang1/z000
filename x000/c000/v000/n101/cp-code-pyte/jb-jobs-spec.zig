const reqs = @import("rq-reqs-make.zig"); pub const name = "cp-code-pyte"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "modl func", .argn = 2, .body = "from {{1}} import {{2}}\n\ndef test_{{2}}():\n    assert {{2}} is not None\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .help = "path", .argn = 1, .body = "python -m pytest -q {{1}}\n", .kind = .text } };
