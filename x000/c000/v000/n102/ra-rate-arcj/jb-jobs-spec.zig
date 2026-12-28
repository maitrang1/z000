const reqs = @import("rq-reqs-make.zig"); pub const name = "ra-rate-arcj"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://docs.arcjet.com/", .say = "up" }, .{ .name = "emit", .meth = .emit, .help = "maxz secs", .argn = 2, .urlz = "import arcjet,{fixedWindow} from \"@arcjet/node\";export const aj=arcjet({key:process.env.ARCJET_KEY,rules:[fixedWindow({mode:\"LIVE\",max:{{1}},window:\"{{2}}s\"})]});\\n" } };
