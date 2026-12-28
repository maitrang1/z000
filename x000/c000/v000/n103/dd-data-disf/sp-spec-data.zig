pub const name = "dd-data-disf"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "chek", .help = "email", .argc = 1, .verb = "GET", .urlz = "https://www.disify.com/api/email/{1}" }, .{ .name = "domn", .help = "domain", .argc = 1, .verb = "GET", .urlz = "https://www.disify.com/api/domain/{1}" } };
