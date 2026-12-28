const reqs = @import("rq-reqs-make.zig"); pub const name = "vm-vehi-moto"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "tool", "curl" }, .{ "addr", "5.44.137.84" }, .{ "cred", "" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .exec, .body = "{{c.tool}} --version" }, .{ .name = "list", .meth = .exec, .body = "{{c.tool}} --silent --show-error --netrc-file {{c.cred}} ftp://{{c.addr}}/ESStatistikListeModtag/" }, .{ .name = "down", .meth = .exec, .help = "name out-file", .argn = 2, .body = "{{c.tool}} --netrc-file {{c.cred}} --no-clobber -o {{2}} ftp://{{c.addr}}/ESStatistikListeModtag/{{1}}" } };
