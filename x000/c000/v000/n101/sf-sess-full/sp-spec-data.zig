pub const name = "sf-sess-full"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "authorization", "Basic {k1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "sess", .help = "email", .argc = 1, .verb = "GET", .urlz = "https://api.fullstory.com/sessions/v2?email={1}" }, .{ .name = "user", .help = "uid", .argc = 1, .verb = "GET", .urlz = "https://api.fullstory.com/v2/users?uid={1}" } };
