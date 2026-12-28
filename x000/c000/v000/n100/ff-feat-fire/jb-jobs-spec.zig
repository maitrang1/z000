const reqs = @import("rq-reqs-make.zig"); pub const name = "ff-feat-fire"; pub const hint = " - put a Google OAuth access token (gcloud auth print-access-token; expires in 1h) in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "firebaseremoteconfig.googleapis.com" }, .{ "proj", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Bearer {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/v1/projects/{{c.proj}}/remoteConfig:listVersions?pageSize=1", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/projects/{{c.proj}}/remoteConfig", .pick = "parameters" } };
