const std = @import("std");
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail => 2, error.PageDrif => 3, error.Halt, error.NeedLogi, error.Rest, error.ProfBusy => 4, else => 1 }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or value", .fixz = "run: fb-grou-join help" },
error.ConfFail => .{ .what = "bad config", .whyz = "bad ac-conf.json or no z000 folder, see the log above", .fixz = "fix the config or run the app from inside z000" },
error.NeedLogi => .{ .what = "login needed", .whyz = "Facebook is not logged in", .fixz = "run: fb-grou-join logi --live" },
error.Halt => .{ .what = "halted", .whyz = "block, checkpoint, captcha or limit seen", .fixz = "open Facebook by hand and clear it; runs rest first" },
error.Rest => .{ .what = "resting", .whyz = "a halt happened less than rest_hour_nums ago", .fixz = "wait, then run again" },
error.PageDrif => .{ .what = "page changed", .whyz = "3 groups in a row did not respond as expected", .fixz = "check a group page by hand, then the labels in ac-conf.json" },
error.BrowNone => .{ .what = "no browser", .whyz = "Chrome or Edge not found", .fixz = "install Chrome or set brow_exec_path" },
error.LaunTime => .{ .what = "browser start timeout", .whyz = "no debug port file appeared", .fixz = "close windows that use this profile, retry" },
error.ProfBusy => .{ .what = "profile busy", .whyz = "another browser still uses the profile after 4 min", .fixz = "close that window; the next run retries" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "re-run, check the 2-line log" } }; }
