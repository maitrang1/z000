const reqs = @import("rq-reqs-make.zig"); pub const name = "dw-dict-wnet"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "sh\n-c\ncommand -v wn", .kind = .text, .say = "up" }, .{ .name = "mean", .meth = .exec, .help = "word", .argn = 1, .body = "sh\n-c\nwn \"$0\" -over; true\n{{1}}", .kind = .text }, .{ .name = "syns", .meth = .exec, .help = "word", .argn = 1, .body = "sh\n-c\nwn \"$0\" -synsn -synsv; true\n{{1}}", .kind = .text } };
