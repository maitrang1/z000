const std = @import("std"); const builtin = @import("builtin"); const erro = @import("et-erro-type.zig"); const targ = @import("ca-ctrl-args.zig");
const CONS = .{ .maxz = 65536, .file = "ac-conf.json", .appz = ".z000-data/x000/c000/v000/n000/" };
pub const Conf = struct {
repo_root_path: []const u8 = "~/z000",
encz_root_path: []const u8 = "~/.z000-encz",
trsh_root_path: []const u8 = "",
stat_root_path: []const u8 = "~/" ++ CONS.appz ++ "cs-clou-sync",
keyz_file_path: []const u8 = "~/.config/cs-clou-sync/keyz-main.txt",
sync_bran_main: []const u8 = "main",
publ_remo_list: []const []const u8 = &.{ "github", "gitlab" },
priv_remo_list: []const []const u8 = &.{ "github", "gitlab" },
publ_urlz_list: []const []const u8 = &.{},
priv_urlz_list: []const []const u8 = &.{},
devi_name_main: []const u8 = "",
user_name_main: []const u8 = "z000",
mail_addr_main: []const u8 = "",
idle_secs_minz: i64 = 120,
tiez_secs_maxz: i64 = 120,
file_byte_maxz: u64 = 10 * 1024 * 1024,
publ_byte_maxz: u64 = 50 * 1024 * 1024,
dele_file_maxz: usize = 50,
dele_pcnt_maxz: usize = 50,
bigz_file_maxz: usize = 1000,
warn_byte_maxz: u64 = 1024 * 1024 * 1024,
dbzz_ever_secs: i64 = 86400,
publ_allo_list: []const []const u8 = &.{},
priv_incl_list: []const []const u8 = &.{ ".z000-secr/", ".z000-docs/", ".z000-user-data/", ".z000-user-cont/", ".z000-prod-data/", ".z000-prod-cont/", CONS.appz ++ "as-sche/", CONS.appz ++ "cb-cars-bund/", CONS.appz ++ "cs-cont-scan/", CONS.appz ++ "za-zalo-grou/", CONS.appz ++ "rr-name-upda/", CONS.appz ++ "tr-text-read/", CONS.appz ++ "ir-imgs-read/", CONS.appz ++ "ir-imgs-ocre/", CONS.appz ++ "iro-imgs-loca-ocre/", CONS.appz ++ "irg-imgs-read-gcvi/", CONS.appz ++ "im-jxlz-jpgz/", CONS.appz ++ "za-zalo-post/", CONS.appz ++ "pt-post-text/", CONS.appz ++ "fb-frie-addz/", CONS.appz ++ "fb-grou-join/", CONS.appz ++ "fb-grou-post/", CONS.appz ++ "fb-prof-post/", CONS.appz ++ "fm-face-mark/", CONS.appz ++ "fcw-cars-webs/", CONS.appz ++ "cmr-cars-mess-repl/", CONS.appz ++ "uu-user-upda/", CONS.appz ++ "vy-vide-yout/", CONS.appz ++ "vf-vide-face/", CONS.appz ++ "cr-cars-rank/", CONS.appz ++ "dbph-prod-hist/", CONS.appz ++ "dbpm-prod-matc/", CONS.appz ++ "cd-cars-data/", CONS.appz ++ "fb-mark-addz/", CONS.appz ++ "fca-face-cmts-anew/", CONS.appz ++ "vs-vide-shor/", CONS.appz ++ "vz-vide-zalo/", CONS.appz ++ "dbbp-busi-pape/", CONS.appz ++ "dbyd-year-data/" },
priv_skip_list: []const []const u8 = &.{ CONS.appz ++ "irl-imgs-read-lama/", CONS.appz ++ "trl-text-read-lama/", CONS.appz ++ "au-user-samp/", CONS.appz ++ "cs-clou-sync/" },
priv_excl_list: []const []const u8 = &.{ "prof*/", "medi/", "back/", "logs/", "outz/", "work/", "zig-out/", ".zig-cache/", "zig-pkg/", "node_modules/", "*cache*/", "*.pre-linux", "*.gguf", "*.so", "*.so.*", "*.dll", "*.exe", "*.wasm", "*.log", "*-logz.ndjson", "sl-stat-list.json", "*-wal", "*-shm", "*-journal", "*.part", "*.lock", "*.bak", "*.bak_*", "*.bak-*", "*.bak.*" },
repo_extn_list: []const []const u8 = &.{ ".txt", ".md" },
dbzz_core_list: []const []const u8 = &.{ CONS.appz ++ "za-zalo-grou/data.db", CONS.appz ++ "cs-cont-scan/data.db", CONS.appz ++ "cb-cars-bund/data.db", CONS.appz ++ "za-zalo-post/data.db", CONS.appz ++ "pt-post-text/data.db", CONS.appz ++ "fb-frie-addz/data.db", CONS.appz ++ "fb-grou-join/data.db", CONS.appz ++ "fb-grou-post/data.db", CONS.appz ++ "fb-prof-post/data.db", CONS.appz ++ "fm-face-mark/data.db", CONS.appz ++ "fcw-cars-webs/data.db", CONS.appz ++ "cmr-cars-mess-repl/data.db", CONS.appz ++ "uu-user-upda/data.db", CONS.appz ++ "vy-vide-yout/data.db", CONS.appz ++ "vf-vide-face/data.db", CONS.appz ++ "cr-cars-rank/data.db", CONS.appz ++ "cd-cars-data/data.db", CONS.appz ++ "dbph-prod-hist/data.db", CONS.appz ++ "dbuh-user-hist/data.db", CONS.appz ++ "dbpm-prod-matc/data.db", CONS.appz ++ "fb-mark-addz/data.db", CONS.appz ++ "fca-face-cmts-anew/data.db", CONS.appz ++ "vs-vide-shor/data.db", CONS.appz ++ "vz-vide-zalo/ld-ledg-data.db", CONS.appz ++ "dbbp-busi-pape/data.db", CONS.appz ++ "dbyr-year-repo/data.db", CONS.appz ++ "dbyd-year-data/data.db" } };
pub const Ctxz = struct { allo: std.mem.Allocator, iozz: std.Io, envm: *const std.process.Environ.Map, args: targ.Args, conf: Conf, home: []const u8, repo: []const u8, encz: []const u8, trsh: []const u8, stat: []const u8, keyz: []const u8, rept: *erro.Rept,
pub fn join(self: *const Ctxz, list: []const []const u8) ![]u8 { return std.fs.path.join(self.allo, list); }
pub fn nowz(self: *const Ctxz) i64 { return @intCast(@divFloor(std.Io.Clock.real.now(self.iozz).toMilliseconds(), 1000)); } };
fn homeExpa(allo: std.mem.Allocator, home: []const u8, path: []const u8) ![]const u8 { if (std.mem.startsWith(u8, path, "~/") or std.mem.startsWith(u8, path, "~\\")) return std.fs.path.join(allo, &.{ home, path[2..] }); return path; }
fn confPath(init: std.process.Init, allo: std.mem.Allocator) []const u8 { const dirp = std.process.executableDirPathAlloc(init.io, allo) catch return CONS.file; for ([_][]const u8{ ".", "..", "../.." }) |upzz| { const pthz = std.fs.path.join(allo, &.{ dirp, upzz, CONS.file }) catch continue; if (std.Io.Dir.cwd().statFile(init.io, pthz, .{})) |_| return pthz else |_| {} } return CONS.file; }
fn rootFind(init: std.process.Init, allo: std.mem.Allocator) ?[]const u8 { var dirp: []const u8 = std.process.executableDirPathAlloc(init.io, allo) catch return null; while (std.fs.path.dirname(dirp)) |uppr| : (dirp = uppr) { if (std.mem.eql(u8, std.fs.path.basename(dirp), "z000")) return uppr; } return null; }
pub fn load(init: std.process.Init, args: targ.Args, rept: *erro.Rept) !Ctxz { const allo = init.arena.allocator(); const path = if (args.conf.len > 0) args.conf else confPath(init, allo); const byte: ?[]u8 = std.Io.Dir.cwd().readFileAlloc(init.io, path, allo, .limited(CONS.maxz)) catch |errz| blok: { if (errz == error.FileNotFound and args.conf.len == 0) break :blok null; return error.ConfFail; }; var conf: Conf = if (byte) |text| std.json.parseFromSliceLeaky(Conf, allo, text, .{ .allocate = .alloc_always }) catch return error.ConfFail else .{}; const home = rootFind(init, allo) orelse return error.RepoNone; if (conf.devi_name_main.len == 0) conf.devi_name_main = if (std.fs.path.basename(home).len > 0) std.fs.path.basename(home) else "dev1"; const trsh = if (conf.trsh_root_path.len > 0) try homeExpa(allo, home, conf.trsh_root_path) else switch (builtin.os.tag) { .windows => "E:/zz-dele-auto", .linux => "/home/.zz-dele-auto", else => try std.fs.path.join(allo, &.{ home, ".zz-dele-auto" }) }; return .{ .allo = allo, .iozz = init.io, .envm = init.environ_map, .args = args, .conf = conf, .home = home, .repo = try homeExpa(allo, home, conf.repo_root_path), .encz = try homeExpa(allo, home, conf.encz_root_path), .trsh = trsh, .stat = try homeExpa(allo, home, conf.stat_root_path), .keyz = try homeExpa(allo, home, conf.keyz_file_path), .rept = rept }; }
