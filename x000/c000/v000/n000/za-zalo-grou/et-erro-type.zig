const std = @import("std");
const CONS = .{ .okay = 0, .fail = 1, .usag = 2, .find = 3, .bloc = 4 };
pub const Erro = error{ UsagFail, ConfFail, NeedLive, NeedLogi, Halt, BrowNone, BrowFail, TimeLate, Shut, HandFail, FramFail, CdpzErro, Huge, LaunTime, PageNone, BridNone, RecoFail, ReplFail, SqliOpen, SqliExec, SqliPrep, SqliBind, SqliStep, JsonFail, LinkDead, CapsFull, GrouNone, Fail };
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail => CONS.usag, error.BridNone, error.RecoFail => CONS.find, error.Halt, error.NeedLogi, error.NeedLive, error.CapsFull, error.GrouNone, error.ProfBusy => CONS.bloc, else => CONS.fail }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or word", .fixz = "run: za-zalo-grou help" },
error.ConfFail => .{ .what = "bad config", .whyz = "bad ac-conf.json or no z000 folder, see the line above", .fixz = "fix what the line above says" },
error.NeedLive => .{ .what = "dry-run only", .whyz = "this command touches Zalo or the network", .fixz = "add --live to run it for real" },
error.NeedLogi => .{ .what = "login needed", .whyz = "Zalo Web shows the QR page", .fixz = "run: za-zalo-grou logi --live and scan the QR with the Zalo phone app" },
error.Halt => .{ .what = "halted", .whyz = "lock, captcha, warning or login-elsewhere seen on the page", .fixz = "open Zalo by hand, clear it, then run again" },
error.BrowNone => .{ .what = "no browser", .whyz = "Chrome or Edge not found", .fixz = "install Chrome or set brow_exec_path" },
error.BrowFail => .{ .what = "browser failed", .whyz = "launch or page command failed", .fixz = "close other runs that use the same profile, retry" },
error.LaunTime => .{ .what = "browser start timeout", .whyz = "no debug port file appeared", .fixz = "close Chrome windows that use this profile, retry" },
error.ProfBusy => .{ .what = "profile busy", .whyz = "another browser still uses the profile after 4 min", .fixz = "close that window; the next run retries" },
error.TimeLate => .{ .what = "timeout", .whyz = "no answer in time", .fixz = "retry later" },
error.BridNone => .{ .what = "data layer not found", .whyz = "Zalo Web changed: a needed internal module is missing", .fixz = "run: za-zalo-grou prob --live and report the missing names" },
error.RecoFail => .{ .what = "bad record", .whyz = "the page returned data in an unknown shape", .fixz = "run: za-zalo-grou prob --live" },
error.JsonFail => .{ .what = "ag-grou.json not valid", .whyz = "the file has a JSON mistake, so the refresh stopped to keep your loca/addr values", .fixz = "repair the file or move it aside, then run: za-zalo-grou json" },
error.LinkDead => .{ .what = "media link dead", .whyz = "the server refused the link (expired or removed)", .fixz = "none: the file is marked dead" },
error.CapsFull => .{ .what = "daily cap reached", .whyz = "medi_caps_byte bytes were downloaded today", .fixz = "run pull again tomorrow or raise the cap" },
error.GrouNone => .{ .what = "no group picked", .whyz = "nothing to do", .fixz = "run: za-zalo-grou grou --live, then pick <iden>" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "re-run, check the 2-line log" } }; }
