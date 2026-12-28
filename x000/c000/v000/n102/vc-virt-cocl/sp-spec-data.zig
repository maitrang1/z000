pub const name = "vc-virt-cocl"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "authorization", "Basic {bas1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "proj", .help = "", .argc = 0, .verb = "POST", .urlz = "https://cocalc.com/api/v2/projects/get", .ctyp = "application/json", .body = "{}" }, .{ .name = "conn", .help = "user-at-host", .argc = 1, .exec = &.{ "ssh", "{1}" } } };
