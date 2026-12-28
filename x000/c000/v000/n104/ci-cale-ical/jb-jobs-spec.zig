const reqs = @import("rq-reqs-make.zig"); pub const name = "ci-cale-ical"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "evnt", .meth = .emit, .help = "iden titl from toat", .argn = 4, .body = "BEGIN:VCALENDAR\r\nVERSION:2.0\r\nPRODID:-//z000//ical//EN\r\nBEGIN:VEVENT\r\nUID:{{1}}\r\nDTSTAMP:{{3}}\r\nDTSTART:{{3}}\r\nDTEND:{{4}}\r\nSUMMARY:{{2}}\r\nEND:VEVENT\r\nEND:VCALENDAR\r\n", .kind = .text } };
