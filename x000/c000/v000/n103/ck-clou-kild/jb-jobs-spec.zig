const reqs = @import("rq-reqs-make.zig"); pub const name = "ck-clou-kild"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "title", .argn = 1, .body = "{\"title\":\"{{1}}\",\"details\":{\"intro\":{\"text\":\"intro.md\"},\"steps\":[{\"title\":\"Step 1\",\"text\":\"step1.md\"}],\"finish\":{\"text\":\"finish.md\"}},\"backend\":{\"imageid\":\"ubuntu\"}}\n", .kind = .text } };
