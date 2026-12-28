pub const name = "lm-logs-mezm"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "apikey", "{k1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "send", .help = "host message", .argc = 2, .verb = "POST", .urlz = "https://logs.mezmo.com/logs/ingest?hostname={1}", .ctyp = "application/json", .body = "{\"lines\":[{\"line\":\"{2}\",\"app\":\"cli\"}]}" } };
