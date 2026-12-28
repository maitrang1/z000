const reqs = @import("rq-reqs-make.zig"); pub const name = "cf-cont-fron"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "conf", .meth = .emit, .body = "open frontmatter.json in your project root", .kind = .text }, .{ .name = "inst", .meth = .exec, .body = "code\n--install-extension\neliostruyf.vscode-front-matter", .kind = .text, .say = "done" }, .{ .name = "list", .meth = .exec, .help = "fold", .argn = 1, .body = "find\n{{1}}\n-name\n*.md", .kind = .text } };
