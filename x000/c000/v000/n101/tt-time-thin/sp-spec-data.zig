pub const name = "tt-time-thin"; pub const keyn: usize = 2; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "send", .help = "value", .argc = 1, .verb = "GET", .urlz = "https://api.thingspeak.com/update?api_key={k1}&field1={1}" }, .{ .name = "read", .help = "", .argc = 0, .verb = "GET", .urlz = "https://api.thingspeak.com/channels/{v.chan}/feeds.json?api_key={k2}&results=20" } };
