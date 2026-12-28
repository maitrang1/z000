const reqs = @import("rq-reqs-make.zig"); pub const name = "md-mail-debu"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "curl" }, .{ "addr", "app.debugmail.io:25" }, .{ "cred", "" }, .{ "from", "test@example.com" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "send", .meth = .exec, .help = "to mail-file", .argn = 2, .body = "{{c.tool}} --silent --show-error --ssl-reqd --netrc-file {{c.cred}} --url smtp://{{c.addr}} --mail-from {{c.from}} --mail-rcpt {{1}} --upload-file {{2}}", .live = true } };
