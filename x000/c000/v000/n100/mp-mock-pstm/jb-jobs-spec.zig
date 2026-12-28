const reqs = @import("rq-reqs-make.zig"); pub const name = "mp-mock-pstm"; pub const hint = " - put an API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.getpostman.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-Api-Key", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/me", .say = "up" }, .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/mocks", .pick = "mocks[].mockUrl" }, .{ .name = "make", .meth = .post, .help = "collection-uid name", .argn = 2, .urlz = "https://{{c.host}}/mocks", .body = "{\"mock\":{\"collection\":\"{{1}}\",\"name\":\"{{2}}\"}}", .kind = .json, .pick = "mock.mockUrl", .live = true } };
