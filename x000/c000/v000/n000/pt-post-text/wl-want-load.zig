const std = @import("std"); const cfgz = @import("cl-conf-load.zig");
pub const Want = struct { bran: []const []const u8 = &.{}, mode: []const []const u8 = &.{}, loca: []const []const u8 = &.{}, year_from: u32 = 0, year_upto: u32 = 9999, pric_from: u32 = 0, pric_upto: u32 = 999999, kilo_upto: u32 = 0 };
pub const File = struct { want_list: Want = .{}, phon_skip: []const []const u8 = &.{}, name_skip: []const []const u8 = &.{}, zalo_grou_skip: []const []const u8 = &.{}, phon_line: []const u8 = "", line_drop: []const []const u8 = &.{} };
pub const SAMP = "{\"want_list\":{\"bran\":[\"vinfast\"],\"loca\":[\"Hà Nội\"]},\"phon_skip\":[],\"name_skip\":[],\"zalo_grou_skip\":[]}";
pub fn path(ctxz: cfgz.Ctxz, abbr: []const u8) ![]const u8 { return std.fmt.allocPrint(ctxz.allo, "{s}/{s}.json", .{ ctxz.data, abbr }); }
pub fn load(ctxz: cfgz.Ctxz, abbr: []const u8) !File { const byte = std.Io.Dir.cwd().readFileAlloc(ctxz.iozz, try path(ctxz, abbr), ctxz.allo, .limited(65536)) catch |errz| return if (errz == error.FileNotFound) error.WantNone else errz; return std.json.parseFromSliceLeaky(File, ctxz.allo, byte, .{ .allocate = .alloc_always }) catch return error.WantFail; }
