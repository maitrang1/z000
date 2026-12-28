pub const name = "uo-upti-onup"; pub const keyn: usize = 2; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "apikey", "{k1}" }, .{ "tenantid", "{k2}" } };
pub const cmds = [_]Cmdz{ .{ .name = "list", .help = "", .argc = 0, .verb = "POST", .urlz = "{v.base}/api/monitor/get-list", .ctyp = "application/json", .body = "{\"select\":{\"name\":true,\"currentMonitorStatusId\":true}}" } };
