const reqs = @import("rq-reqs-make.zig"); pub const name = "fb-frau-botd"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://openfpcdn.io/botd/v2", .say = "up" }, .{ .name = "emit", .meth = .emit, .body = "<script type=\"module\">import Botd from \"https://openfpcdn.io/botd/v2\";const b=await Botd.load();console.log(b.detect());</script>\n", .kind = .text } };
