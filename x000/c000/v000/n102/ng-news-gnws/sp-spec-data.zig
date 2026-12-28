pub const name = "ng-news-gnws"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "srch", .help = "words", .argc = 1, .verb = "GET", .urlz = "https://news.google.com/rss/search?q={1}&hl=en-US&gl=US&ceid=US:en" }, .{ .name = "topz", .help = "", .argc = 0, .verb = "GET", .urlz = "https://news.google.com/rss?hl=en-US&gl=US&ceid=US:en" } };
