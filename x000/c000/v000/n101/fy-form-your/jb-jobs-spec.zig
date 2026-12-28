const reqs = @import("rq-reqs-make.zig"); pub const name = "fy-form-your"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "link", .meth = .emit, .help = "form", .argn = 1, .body = "https://app.youform.com/forms/{{1}}\n", .kind = .text }, .{ .name = "code", .meth = .emit, .help = "form", .argn = 1, .body = "<iframe src=\"https://app.youform.com/forms/{{1}}\" width=\"100%\" height=\"600\" frameborder=\"0\"></iframe>\n", .kind = .text } };
