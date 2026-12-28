const reqs = @import("rq-reqs-make.zig"); pub const name = "td-time-dftz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "iso-time zone", .argn = 2, .body = "import { formatInTimeZone } from \"date-fns-tz\";\nconsole.log(formatInTimeZone(new Date(\"{{1}}\"), \"{{2}}\", \"yyyy-MM-dd HH:mm zzz\"));\n", .kind = .text } };
