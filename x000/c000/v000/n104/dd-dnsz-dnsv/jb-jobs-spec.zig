const reqs = @import("rq-reqs-make.zig"); pub const name = "dd-dnsz-dnsv"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "host", "dns.google" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "zone", .meth = .emit, .help = "name addr", .argn = 2, .body = "$ORIGIN {{1}}.\n$TTL 3600\n@ IN A {{2}}\nwww IN CNAME @\n", .kind = .text }, .{ .name = "look", .meth = .get, .help = "name type", .argn = 2, .urlz = "https://{{c.host}}/resolve?name={{1}}&type={{2}}", .pick = "Answer[].data" }, .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/resolve?name=example.com&type=A", .say = "up" } };
