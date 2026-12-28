pub const name = "jn-jobs-navj"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "authorization", "Bearer {k1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "feed", .help = "", .argc = 0, .verb = "GET", .urlz = "https://pam-stilling-feed.nav.no/api/v1/feed" }, .{ .name = "show", .help = "entryid", .argc = 1, .verb = "GET", .urlz = "https://pam-stilling-feed.nav.no/api/v1/feedentry/{1}" } };
