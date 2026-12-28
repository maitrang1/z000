const reqs = @import("rq-reqs-make.zig"); pub const name = "ti-text-ibmz"; pub const hint = " - put the IBM Cloud API key written as apikey:KEY in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "voic", "en-US_AllisonV3Voice" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Basic {{kb}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/voices", .say = "up" }, .{ .name = "emit", .meth = .post, .help = "text out.wav", .argn = 2, .urlz = "https://{{c.host}}/v1/synthesize?voice={{c.voic}}&accept=audio%2Fwav", .body = "{\"text\":\"{{1}}\"}", .kind = .json, .save = 2 } };
