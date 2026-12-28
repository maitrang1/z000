const reqs = @import("rq-reqs-make.zig"); pub const name = "pe-plat-encc"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "name", .argn = 1, .body = "import { api } from \"encore.dev/api\";\n\nexport const get = api(\n  { expose: true, method: \"GET\", path: \"/{{1}}\" },\n  async (): Promise<{ ok: boolean }> => ({ ok: true }),\n);\n", .kind = .text }, .{ .name = "chek", .meth = .get, .urlz = "https://{{c.hosn}}/", .say = "up" } };
