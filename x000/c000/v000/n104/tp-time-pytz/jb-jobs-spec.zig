const reqs = @import("rq-reqs-make.zig"); pub const name = "tp-time-pytz"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "vers", .meth = .exec, .body = "python3\n-c\nimport pytz;print(pytz.__version__)", .kind = .text }, .{ .name = "nowz", .meth = .exec, .help = "zone", .argn = 1, .body = "python3\n-c\nimport sys,pytz,datetime;print(datetime.datetime.now(pytz.timezone(sys.argv[1])).isoformat())\n{{1}}", .kind = .text } };
