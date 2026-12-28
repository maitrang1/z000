const reqs = @import("rq-reqs-make.zig"); pub const name = "ri-remo-iprz"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "remote-id person", .argn = 2, .body = "Iperius Remote session\nRemote ID: {{1}}\nPerson: {{2}}\nSteps: open Iperius Remote, enter the ID, ask the person for the password shown on their screen.\n", .kind = .text } };
