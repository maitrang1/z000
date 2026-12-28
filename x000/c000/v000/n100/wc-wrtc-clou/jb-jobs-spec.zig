const reqs = @import("rq-reqs-make.zig"); pub const name = "wc-wrtc-clou"; pub const hint = " - put the TURN key API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "rtc.live.cloudflare.com" }, .{ "turn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "cred", .meth = .post, .help = "ttl-seconds", .argn = 1, .urlz = "https://{{c.host}}/v1/turn/keys/{{c.turn}}/credentials/generate-ice-servers", .body = "{\"ttl\":{{j1}}}", .kind = .json, .pick = "iceServers" } };
