const reqs = @import("rq-reqs-make.zig"); pub const name = "ti-text-inla"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "conf", .meth = .emit, .help = "base lang", .argn = 2, .body = "{\"baseLocale\":\"{{1}}\",\"locales\":[\"{{1}}\",\"{{2}}\"],\"modules\":[\"https://cdn.jsdelivr.net/npm/@inlang/plugin-message-format@4/dist/index.js\"],\"plugin.inlang.messageFormat\":{\"pathPattern\":\"./messages/{locale}.json\"}}\n", .kind = .text }, .{ .name = "comd", .meth = .emit, .body = "npx @inlang/cli validate --project ./project.inlang\n", .kind = .text } };
