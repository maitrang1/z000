const reqs = @import("rq-reqs-make.zig"); pub const name = "wp-wrtc-peer"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://0.peerjs.com/", .say = "up" }, .{ .name = "iden", .meth = .get, .urlz = "https://0.peerjs.com/peerjs/id" }, .{ .name = "emit", .meth = .emit, .help = "iden", .argn = 1, .urlz = "const peer=new Peer(\"{{1}}\");peer.on(\"connection\",c=>c.on(\"data\",d=>console.log(d)));\\n" } };
