pub const name = "us-user-smpa"; pub const keyn: usize = 2; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "api-key", "{k1}" }, .{ "user-id", "{k2}" } };
pub const cmds = [_]Cmdz{ .{ .name = "stat", .help = "start end", .argc = 2, .verb = "GET", .urlz = "https://simpleanalytics.com/{v.site}.json?version=5&fields=pageviews,visitors,pages&start={1}&end={2}" } };
