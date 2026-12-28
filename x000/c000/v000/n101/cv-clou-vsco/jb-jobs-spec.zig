const reqs = @import("rq-reqs-make.zig"); pub const name = "cv-clou-vsco"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .help = "ownr repo", .argn = 2, .body = "https://vscode.dev/github/{{1}}/{{2}}\n", .kind = .text }, .{ .name = "gist", .meth = .emit, .help = "ownr repo brnc", .argn = 3, .body = "https://vscode.dev/github/{{1}}/{{2}}/tree/{{3}}\n", .kind = .text } };
