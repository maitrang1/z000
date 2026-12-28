const reqs = @import("rq-reqs-make.zig"); pub const name = "ci-chat-ircz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "nick channel text", .argn = 3, .body = "NICK {{1}}\r\nUSER {{1}} 0 * :{{1}}\r\nJOIN {{2}}\r\nPRIVMSG {{2}} :{{3}}\r\nQUIT\r\n", .kind = .text } };
