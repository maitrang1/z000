const std = @import("std");
const CONS = .{ .maxz = 65536, .base = "x000/c000/v000/n000", .appz = "dbyr-year-repo", .file = "ac-conf.json" };
pub const Conf = struct { base_root_path: []const u8 = "", time_zone_hour: i8 = 7 };
pub const Ctxz = struct { iozz: std.Io, allo: std.mem.Allocator, conf: Conf, base: []const u8, data: []const u8, dbpz: [:0]const u8 };
fn confPath(init: std.process.Init, allo: std.mem.Allocator) []const u8 { const dirp = std.process.executableDirPathAlloc(init.io, allo) catch return CONS.file; for ([_][]const u8{ ".", "..", "../.." }) |upzz| { const path = std.fs.path.join(allo, &.{ dirp, upzz, CONS.file }) catch continue; if (std.Io.Dir.cwd().statFile(init.io, path, .{})) |_| return path else |_| {} } return CONS.file; }
fn baseSeek(start: []const u8) ?[]const u8 { var curz = start; while (std.fs.path.dirname(curz)) |upzz| { if (std.mem.eql(u8, std.fs.path.basename(curz), "z000")) return upzz; curz = upzz; } return null; }
fn rootFind(init: std.process.Init, allo: std.mem.Allocator, conf: Conf) ![]const u8 { if (conf.base_root_path.len > 0) return conf.base_root_path; return baseSeek(try std.process.executableDirPathAlloc(init.io, allo)) orelse baseSeek(try std.process.currentPathAlloc(init.io, allo)) orelse error.RepoNone; }
pub fn ctxzMake(init: std.process.Init, over: []const u8) !Ctxz {
const allo = init.arena.allocator(); const path = if (over.len > 0) over else confPath(init, allo); var conf: Conf = .{}; if (std.Io.Dir.cwd().readFileAlloc(init.io, path, allo, .limited(CONS.maxz))) |byte| { conf = std.json.parseFromSliceLeaky(Conf, allo, byte, .{ .allocate = .alloc_always }) catch return error.ConfFail; } else |errz| if (errz != error.FileNotFound or over.len > 0) return error.ConfFail;
if (conf.time_zone_hour < -12 or conf.time_zone_hour > 14) return error.ConfFail; const base = try std.fs.path.resolve(allo, &.{ try rootFind(init, allo, conf), ".z000-data", CONS.base }); const data = try std.fs.path.join(allo, &.{ base, CONS.appz });
return .{ .iozz = init.io, .allo = allo, .conf = conf, .base = base, .data = data, .dbpz = try std.fs.path.joinZ(allo, &.{ data, "data.db" }) }; }
pub fn here(ctxz: Ctxz, path: []const u8) bool { _ = std.Io.Dir.cwd().statFile(ctxz.iozz, path, .{}) catch |errz| return errz != error.FileNotFound; return true; }
pub fn sayz(ctxz: Ctxz, comptime fmtz: []const u8, args: anytype) void { const line = std.fmt.allocPrint(ctxz.allo, fmtz ++ "\n", args) catch return; std.Io.File.stdout().writeStreamingAll(ctxz.iozz, line) catch {}; }
