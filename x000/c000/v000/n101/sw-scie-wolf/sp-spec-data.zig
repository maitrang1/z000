pub const name = "sw-scie-wolf"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "askz", .help = "query", .argc = 1, .verb = "GET", .urlz = "https://api.wolframalpha.com/v1/result?appid={k1}&i={1}" }, .{ .name = "full", .help = "query", .argc = 1, .verb = "GET", .urlz = "https://api.wolframalpha.com/v2/query?appid={k1}&input={1}&output=json" } };
