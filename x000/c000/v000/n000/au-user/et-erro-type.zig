const std = @import("std");
const CONS = .{ .okay = 0, .fail = 1, .usag = 2, .drif = 3, .bloc = 4 };
pub const Erro = error{ UsagFail, ConfFail, SqliOpen, SqliExec, SqliPrep, SqliBind, SqliStep, UserNone, SharFull, UserDupe, IndxDrif, AbbrFull, Fail };
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail => CONS.usag, error.IndxDrif => CONS.drif, error.SharFull, error.AbbrFull, error.UserDupe => CONS.bloc, else => CONS.fail }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or value", .fixz = "run: au-user help" },
error.ConfFail => .{ .what = "bad config", .whyz = "bad ac-conf.json or no z000 folder, see the log above", .fixz = "fix the config or run the app from inside z000" },
error.UserNone => .{ .what = "user not found", .whyz = "no user matches that id", .fixz = "run: au-user find --name <text>" },
error.SharFull => .{ .what = "no room for a new shard", .whyz = "every group folder is full", .fixz = "raise fold_file_maxz or move old shards away" },
error.AbbrFull => .{ .what = "abbr counter full", .whyz = "this prefix ran out of digits", .fixz = "report it: user_abbr needs more digits" },
error.UserDupe => .{ .what = "user exists", .whyz = "same contact as a saved user", .fixz = "check: au-user getz <abbr>; or add --forc if truly new" },
error.IndxDrif => .{ .what = "index differs from the shard files", .whyz = "indx.db is a cache and fell behind", .fixz = "run: au-user indx" },
error.SqliOpen, error.SqliExec, error.SqliPrep, error.SqliBind, error.SqliStep => .{ .what = "database error", .whyz = @errorName(erro), .fixz = "check the data folder is writable; run: au-user indx" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "re-run, check the 2-line log" } }; }
