pub const name = "mm-mail-msac"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "mailsac-key", "{k1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "list", .help = "address", .argc = 1, .verb = "GET", .urlz = "https://mailsac.com/api/addresses/{1}/messages" }, .{ .name = "read", .help = "address messageid", .argc = 2, .verb = "GET", .urlz = "https://mailsac.com/api/text/{1}/{2}" } };
