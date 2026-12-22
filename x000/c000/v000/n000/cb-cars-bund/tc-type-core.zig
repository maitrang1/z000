const std = @import("std");
pub const Kind = enum { text, phot, recl };
pub const Line = struct { grou: []const u8, iden: []const u8, frmz: []const u8, tsms: i64, kind: Kind, text: []const u8, sold: bool, buyz: bool, safe: bool, bran: []const u8, bcnf: u32, mode: []const u8, mcnf: u32, colr: []const u8, nonv: bool, dupe: []const u8 };
pub const Plac = enum { open, bund, evnt, orph };
pub const Role = enum { none, capt, foll, medi };
pub const Slot = struct { plac: Plac = .open, bund: u32 = 0, role: Role = .none, whyz: []const u8 = "" };
pub const WARN_TIEZ: u8 = 1;
pub const WARN_NOCA: u8 = 2;
pub const WARN_TRAI: u8 = 4;
pub const WARN_YEAR: u8 = 8;
pub const WARN_MISM: u8 = 16;
pub const WARN_NOFE: u8 = 32;
pub const WARN_LATE: u8 = 64;
pub const Bund = struct { frst: u32, conf: u32 = 0, warn: u8 = 0, phot: u32 = 0, capt: u32 = 0, capz: i64 = -1, bran: []const u8 = "", mode: []const u8 = "" };
pub const Tune = struct { runz: i64, burs: i64, merg: i64, smoo: u32, bcnf: u32, mcnf: u32, capb: usize, habi: u32, late: i64 };
pub fn tuneMake(runz: u32, burs: u32, merg: u32, smoo: u32, bcnf: u32, mcnf: u32, capb: u32, habi: u32, late: u32) Tune { return .{ .runz = runz, .burs = burs, .merg = merg, .smoo = smoo, .bcnf = bcnf, .mcnf = mcnf, .capb = capb, .habi = habi, .late = late }; }
