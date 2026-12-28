const reqs = @import("rq-reqs-make.zig"); pub const name = "fw-file-wetr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .help = "file", .argn = 1, .body = "Upload {{1}} at https://wetransfer.com/ (free: up to 3 GB, link expires in 3 days)\n", .kind = .text }, .{ .name = "zipz", .meth = .emit, .help = "name fold", .argn = 2, .body = "zip -r {{1}}.zip {{2}}\n", .kind = .text } };
