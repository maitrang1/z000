const reqs = @import("rq-reqs-make.zig"); pub const name = "be-buil-expo"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "eas\nwhoami", .kind = .text }, .{ .name = "list", .meth = .exec, .body = "eas\nbuild:list\n--non-interactive", .kind = .text }, .{ .name = "buil", .meth = .exec, .help = "plat", .argn = 1, .body = "eas\nbuild\n--platform\n{{1}}\n--non-interactive\n--no-wait", .kind = .text, .live = true } };
