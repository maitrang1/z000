const reqs = @import("rq-reqs-make.zig"); pub const name = "ad-appz-dead"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "gemz", .meth = .emit, .body = "bundle add dead_bro\n", .kind = .text }, .{ .name = "conf", .meth = .emit, .body = "DeadBro.configure do |c|\n  c.api_key = ENV[\"DEAD_BRO_API_KEY\"]\nend\n", .kind = .text } };
