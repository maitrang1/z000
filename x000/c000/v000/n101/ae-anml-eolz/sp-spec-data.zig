pub const name = "ae-anml-eolz"; pub const keyn: usize = 0; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{  };
pub const cmds = [_]Cmdz{ .{ .name = "srch", .help = "name", .argc = 1, .verb = "GET", .urlz = "https://eol.org/api/search/1.0.json?q={1}" }, .{ .name = "show", .help = "pageid", .argc = 1, .verb = "GET", .urlz = "https://eol.org/api/pages/1.0/{1}.json?details=true&images_per_page=3" } };
