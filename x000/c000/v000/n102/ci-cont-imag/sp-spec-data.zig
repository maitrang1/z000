pub const name = "ci-cont-imag"; pub const keyn: usize = 2; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "authorization", "Basic {basc}" } };
pub const cmds = [_]Cmdz{ .{ .name = "nsfw", .help = "imageurl", .argc = 1, .verb = "GET", .urlz = "https://api.imagga.com/v2/categories/nsfw_beta?image_url={1}" }, .{ .name = "usag", .help = "", .argc = 0, .verb = "GET", .urlz = "https://api.imagga.com/v2/usage" } };
