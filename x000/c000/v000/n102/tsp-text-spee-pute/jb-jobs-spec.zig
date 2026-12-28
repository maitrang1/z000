const reqs = @import("rq-reqs-make.zig"); pub const name = "tsp-text-spee-pute"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "page", .meth = .emit, .help = "words", .argn = 1, .body = "<!doctype html><meta charset=\"utf-8\"><script src=\"https://js.puter.com/v2/\"></script><button onclick=\"puter.ai.txt2speech(this.dataset.t).then(a=>a.play())\" data-t=\"{{1}}\">speak</button>\n", .kind = .text } };
