const reqs = @import("rq-reqs-make.zig"); pub const name = "cc-code-cola"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "gith", .meth = .emit, .help = "owner repo path", .argn = 3, .body = "https://colab.research.google.com/github/{{p1}}/{{p2}}/blob/main/{{p3}}\n", .kind = .text }, .{ .name = "driv", .meth = .emit, .help = "file-id", .argn = 1, .body = "https://colab.research.google.com/drive/{{p1}}\n", .kind = .text } };
