const std = @import("std");
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail => 2, error.BridNone, error.PageDrft, error.RecoFail => 3, error.Halt, error.HaltFail, error.HaltFile, error.AwayLogi, error.NeedLogi, error.ProfBusy, error.ProfNone => 4, else => 1 }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or word", .fixz = "run: uz-user-zalo help" },
error.ConfFail => .{ .what = "bad config", .whyz = "ac-conf.json has an unknown key or a bad value", .fixz = "fix the key or remove the file for defaults" },
error.ProfBusy => .{ .what = "profile busy", .whyz = "another Chrome uses the Zalo profile", .fixz = "close it, then run again" },
error.ProfNone => .{ .what = "profile missing", .whyz = "za-zalo-grou/prof-new is not there", .fixz = "set prof_dirz_path to the Zalo profile" },
error.NeedLogi => .{ .what = "login needed", .whyz = "Zalo Web shows the QR page", .fixz = "run: uz-user-zalo logi and scan the QR" },
error.HaltFile => .{ .what = "halted before", .whyz = "halt.txt is in the data folder", .fixz = "clear Zalo by hand, then move halt.txt away" },
error.Halt => .{ .what = "halted", .whyz = "lock or captcha seen on the page", .fixz = "clear Zalo by hand, then move halt.txt away" },
error.HaltFail => .{ .what = "halted", .whyz = "lock or captcha seen, and halt.txt could not be written", .fixz = "clear Zalo by hand and check the data folder" },
error.AwayLogi => .{ .what = "session in use", .whyz = "Zalo is open on another tab or device", .fixz = "close it, then run again" },
error.BrowNone => .{ .what = "no browser", .whyz = "Chrome or Edge not found", .fixz = "install Chrome or set brow_exec_path" },
error.BridNone, error.PageDrft, error.RecoFail => .{ .what = "page changed", .whyz = "Zalo Web data is not in the known shape", .fixz = "run: uz-user-zalo prob" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "run again" } }; }
