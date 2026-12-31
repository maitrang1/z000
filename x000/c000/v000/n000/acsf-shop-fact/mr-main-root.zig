const std = @import("std"); const core = @import("cb-core-base.zig"); const shop = @import("sf-shop-read.zig");
pub const Conf = struct { data_root_path: []const u8 = "", docs_root_path: []const u8 = "", apps_root_path: []const u8 = "" };
const HELP = "acsf-shop-fact: the shop facts other apps may use.\n  show            facts and the empty fields, as JSON\n  any command takes --conf FILE";
fn flow(init: std.process.Init) !u8 { const args = try core.argz(init); if (args.cmdz.len == 0 or std.mem.eql(u8, args.cmdz, "help")) { try std.Io.File.stdout().writeStreamingAll(init.io, HELP ++ "\n"); return 0; } if (args.live or args.maxz.len > 0) return error.Usag; for ([_][]const u8{ "show" }) |name| { if (std.mem.eql(u8, args.cmdz, name)) break; } else return error.Usag; const boxz = try core.load(Conf, init, "acsf-shop-fact", args.conf); const ctxz = boxz.ctxz; const conf = boxz.conf; _ = conf; if (args.arg1.len > 0) return error.Usag; try core.sayj(ctxz, try shop.read(ctxz)); return 0; }
pub fn main(init: std.process.Init) void { core.mainz(init, flow); }
test { _ = core; _ = shop; }
