const reqs = @import("rq-reqs-make.zig"); pub const name = "iv-imag-vlmr"; pub const hint = " - put the VLM Run API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.vlm.run/v1/health", .say = "up" }, .{ .name = "read", .meth = .post, .help = "link", .argn = 1, .urlz = "https://api.vlm.run/v1/document/generate", .body = "{\"url\":\"{{1}}\",\"domain\":\"document.markdown\"}", .kind = .json }, .{ .name = "getz", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.vlm.run/v1/predictions/{{1}}" } };
