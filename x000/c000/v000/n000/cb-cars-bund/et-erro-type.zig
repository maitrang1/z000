const std = @import("std");
const CONS = .{ .okay = 0, .fail = 1, .usag = 2, .find = 3, .bloc = 4 };
pub const Erro = error{ UsagFail, ConfFail, NeedLive, SourNone, SourDrft, ChekFail, SqliOpen, SqliExec, SqliPrep, SqliBind, SqliStep, Fail };
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail => CONS.usag, error.SourDrft => CONS.find, error.NeedLive, error.SourNone => CONS.bloc, else => CONS.fail }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or word", .fixz = "run: cb-cars-bund help" },
error.ConfFail => .{ .what = "bad config", .whyz = "ac-conf.json has an unknown key or a bad value", .fixz = "fix the key or remove the file for defaults" },
error.NeedLive => .{ .what = "dry-run only", .whyz = "this command writes data.db", .fixz = "add --live to write for real" },
error.SourNone => .{ .what = "no source", .whyz = "a source DB file was not found", .fixz = "set sour_path_zalo and scan_path_data in ac-conf.json" },
error.SourDrft => .{ .what = "source changed", .whyz = "a source DB lacks a table or column cb needs", .fixz = "update sr-sour-read for that source" },
error.ChekFail => .{ .what = "recount failed", .whyz = "a line is lost, doubled or points to no bundle", .fixz = "run: cb-cars-bund chek, then runz --live" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "re-run, check the 2-line log" } }; }
