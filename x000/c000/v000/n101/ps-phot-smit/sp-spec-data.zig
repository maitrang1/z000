pub const name = "ps-phot-smit"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "srch", .help = "words", .argc = 1, .verb = "GET", .urlz = "https://api.si.edu/openaccess/api/v1.0/search?q={1}&rows=10&api_key={k1}" }, .{ .name = "show", .help = "id", .argc = 1, .verb = "GET", .urlz = "https://api.si.edu/openaccess/api/v1.0/content/{1}?api_key={k1}" } };
