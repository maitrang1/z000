const std = @import("std");
const CONS = .{ .okay = 0, .fail = 1, .usag = 2, .find = 3, .bloc = 4 };
pub const Erro = error{ UsagFail, ConfFail, SourNone, SourBadz, SourDrft, AdapNone, PushFail, SqliOpen, SqliExec, SqliPrep, SqliBind, SqliStep, Fail };
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail, error.SourBadz => CONS.usag, error.SourDrft => CONS.find, error.SourNone => CONS.bloc, else => CONS.fail }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or word", .fixz = "run: cs-cont-scan help" },
error.ConfFail => .{ .what = "bad config", .whyz = "bad ac-conf.json or no z000 folder, see the log above", .fixz = "fix the config or run the app from inside z000" },
error.SourNone => .{ .what = "no source", .whyz = "the source name or its file was not found", .fixz = "run: cs-cont-scan sour list, then sour addz" },
error.SourBadz => .{ .what = "bad source", .whyz = "name, adapter or path not valid", .fixz = "run: cs-cont-scan help" },
error.SourDrft => .{ .what = "source changed", .whyz = "the source DB no longer has the columns the adapter needs", .fixz = "update the adapter for that app" },
error.AdapNone => .{ .what = "no adapter", .whyz = "this adapter name is not built in", .fixz = "use adapter: zalo" },
error.PushFail => .{ .what = "outside app failed", .whyz = "exit code not 0, or timeout", .fixz = "run that app by hand, check exte_list in ac-conf.json" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "re-run, check the 2-line log" } }; }
