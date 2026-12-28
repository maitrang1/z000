const reqs = @import("rq-reqs-make.zig"); pub const name = "sl-soci-latr"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "image-url caption date-time", .argn = 3, .body = "media_url,caption,scheduled_at\n\"{{1}}\",\"{{2}}\",\"{{3}}\"\n", .kind = .text } };
