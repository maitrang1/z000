const reqs = @import("rq-reqs-make.zig"); pub const name = "we-wrtc-expr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "conf", .meth = .emit, .help = "user pass", .argn = 2, .body = "{\"iceServers\":[{\"urls\":\"stun:free.expressturn.com:3478\"},{\"urls\":\"turn:free.expressturn.com:3478\",\"username\":\"{{1}}\",\"credential\":\"{{2}}\"}]}\n", .kind = .text } };
