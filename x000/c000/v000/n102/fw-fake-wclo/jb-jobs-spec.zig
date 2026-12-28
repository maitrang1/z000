const reqs = @import("rq-reqs-make.zig"); pub const name = "fw-fake-wclo"; pub const hint = " - put the WireMock Cloud API token in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "authorization", "Token {{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://api.wiremock.cloud/v1/mock-apis", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://api.wiremock.cloud/v1/mock-apis" }, .{ .name = "stub", .meth = .get, .help = "iden", .argn = 1, .urlz = "https://api.wiremock.cloud/v1/mock-apis/{{1}}/mappings" } };
