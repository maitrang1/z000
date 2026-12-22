const std = @import("std");
const CONS = .{ .okay = 0, .fail = 1, .usag = 2, .drif = 3, .bloc = 4 };
pub const Erro = error{ UsagFail, ConfFail, SqliOpen, SqliExec, SqliPrep, SqliBind, SqliStep, ProdNone, SharFull, IndxDrif, GtinFail, PareFail, KindFail, UnitFail, PricFail, AttrFail, Fail };
pub const Mesg = struct { what: []const u8, whyz: []const u8, fixz: []const u8 };
pub fn exitCode(erro: anyerror) u8 { return switch (erro) { error.UsagFail, error.ConfFail, error.GtinFail, error.PareFail, error.KindFail, error.UnitFail, error.PricFail, error.AttrFail => CONS.usag, error.IndxDrif => CONS.drif, error.SharFull => CONS.bloc, else => CONS.fail }; }
pub fn mesgAnyz(erro: anyerror) Mesg { return switch (erro) {
error.UsagFail => .{ .what = "bad usage", .whyz = "unknown command, flag or value", .fixz = "run: ap-prod help" },
error.ConfFail => .{ .what = "bad config", .whyz = "ac-conf.json has an unknown key or a bad value", .fixz = "fix the key or remove the file for defaults" },
error.ProdNone => .{ .what = "product not found", .whyz = "no product matches that id or code", .fixz = "run: ap-prod find --name <text>" },
error.SharFull => .{ .what = "no room for a new shard", .whyz = "every group folder is full", .fixz = "raise fold_file_maxz or move old shards away" },
error.IndxDrif => .{ .what = "index differs from the shard files", .whyz = "indx.db is a cache and fell behind", .fixz = "run: ap-prod indx" },
error.GtinFail => .{ .what = "bad gtin", .whyz = "needs 8, 12, 13 or 14 digits with a valid GS1 check digit", .fixz = "check the barcode digits" },
error.PareFail => .{ .what = "bad variant parent", .whyz = "the group must exist and must not be a variant itself", .fixz = "use the prod_iden of a normal product" },
error.KindFail => .{ .what = "bad kind", .whyz = "a kind is 4 lowercase letters", .fixz = "e.g. cars moto hous clea" },
error.UnitFail => .{ .what = "bad unit", .whyz = "unit_code is 3 uppercase chars (UN/ECE Rec. 20)", .fixz = "e.g. C62 KGM HUR DAY" },
error.PricFail => .{ .what = "bad price", .whyz = "kind, amount, currency or date is invalid", .fixz = "run: ap-prod help" },
error.AttrFail => .{ .what = "bad attr", .whyz = "use name:value, name = 1-2 four-char words", .fixz = "e.g. make_name:Toyota or !vinz_code:ABC123" },
error.SqliOpen, error.SqliExec, error.SqliPrep, error.SqliBind, error.SqliStep => .{ .what = "database error", .whyz = @errorName(erro), .fixz = "check the data folder is writable; run: ap-prod indx" },
else => .{ .what = "failed", .whyz = @errorName(erro), .fixz = "re-run, check the 2-line log" } }; }
