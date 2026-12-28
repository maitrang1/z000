const reqs = @import("rq-reqs-make.zig"); pub const name = "sp-spee-pico"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "prog", "leopard_demo_file" }, .{ "akey", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "sh\n-c\ncommand -v \"$0\"\n{{c.prog}}", .kind = .text, .say = "up" }, .{ .name = "read", .meth = .exec, .help = "path", .argn = 1, .body = "{{c.prog}}\n--access_key\n{{c.akey}}\n--audio_paths\n{{1}}", .kind = .text } };
