const reqs = @import("rq-reqs-make.zig"); pub const name = "ma-mail-atom"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "imap.atomicmail.io" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .emit, .help = "user", .argn = 1, .body = "curl --ssl-reqd -u \"{{1}}\" \"imaps://{{c.hosn}}/INBOX\" -X \"UID SEARCH ALL\"\n", .kind = .text } };
