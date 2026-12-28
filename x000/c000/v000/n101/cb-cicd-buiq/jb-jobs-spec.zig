const reqs = @import("rq-reqs-make.zig"); pub const name = "cb-cicd-buiq"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "send", .meth = .emit, .help = "fold acct repo", .argn = 3, .body = "BUILDPULSE_ACCESS_KEY_ID=\"$BUILDPULSE_ACCESS_KEY_ID\" BUILDPULSE_SECRET_ACCESS_KEY=\"$BUILDPULSE_SECRET_ACCESS_KEY\" buildpulse-test-reporter submit \"{{1}}\" --account-id {{2}} --repository-id {{3}}\n", .kind = .text } };
