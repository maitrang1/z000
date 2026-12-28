const reqs = @import("rq-reqs-make.zig"); pub const name = "fc-file-crft"; pub const hint = " - put a CraftMyPDF API key in the secret dir file ke-keys.txt";
pub const conf = [_][2][]const u8{ .{ "host", "api.craftmypdf.com" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{ .{ "X-API-KEY", "{{k}}" } };
pub const jobs = [_]reqs.Jobz{ .{ .name = "list", .meth = .get, .urlz = "https://{{c.host}}/v1/list-templates" }, .{ .name = "make", .meth = .post, .help = "tmpl-id json", .argn = 2, .urlz = "https://{{c.host}}/v1/create", .body = "{\"template_id\":\"{{1}}\",\"export_type\":\"json\",\"data\":{{j2}}}", .kind = .json, .pick = "file", .live = true } };
