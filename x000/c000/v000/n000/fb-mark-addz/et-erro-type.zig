pub const Fail = struct { code: u8, what: []const u8, fixz: []const u8 };
pub fn failKind(erro: anyerror) Fail { return switch (erro) {
error.UsagFail => .{ .code = 2, .what = "bad usage", .fixz = "run: fb-mark-addz help" },
error.ConfFail => .{ .code = 2, .what = "bad config", .fixz = "fix ac-conf.json" },
error.PageDrif => .{ .code = 3, .what = "page changed", .fixz = "run: fb-mark-addz find --live, then open prob-shot.png in the data dir" },
error.Halt => .{ .code = 4, .what = "checkpoint, captcha or block seen, halt.txt written", .fixz = "owner checks the account, then moves it" },
error.Busy => .{ .code = 4, .what = "browser profile in use", .fixz = "the next run retries" },
error.NeedLogi => .{ .code = 4, .what = "not logged in", .fixz = "run: uf-user-face logi --live" },
else => .{ .code = 1, .what = "failed", .fixz = "run again, read the log" } }; }
