pub const name = "gu-govt-ukgv"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "srch", .help = "word", .argc = 1, .verb = "GET", .urlz = "https://data.gov.uk/api/action/package_search?q={1}&rows=10" }, .{ .name = "show", .help = "id", .argc = 1, .verb = "GET", .urlz = "https://data.gov.uk/api/action/package_show?id={1}" } };
