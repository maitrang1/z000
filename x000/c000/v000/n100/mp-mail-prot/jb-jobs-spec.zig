const reqs = @import("rq-reqs-make.zig"); pub const name = "mp-mail-prot"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "curl" }, .{ "addr", "127.0.0.1:1143" }, .{ "cred", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "list", .meth = .exec, .body = "{{c.tool}} --silent --show-error --ssl-reqd --insecure --netrc-file {{c.cred}} imap://{{c.addr}}/INBOX -X SEARCH%20ALL" }, .{ .name = "getz", .meth = .exec, .help = "uidz", .argn = 1, .body = "{{c.tool}} --silent --show-error --ssl-reqd --insecure --netrc-file {{c.cred}} imap://{{c.addr}}/INBOX;UID={{1}}" } };
