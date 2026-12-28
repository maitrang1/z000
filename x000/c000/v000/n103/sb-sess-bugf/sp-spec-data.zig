pub const name = "sb-sess-bugf"; pub const keyn: usize = 2; pub const svcz = ""; pub const tokUrl = "https://dashboard.bugfender.com/auth/token"; pub const tokBody = "grant_type=password&username={k1}&password={k2}&client_id=integration"; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "authorization", "Bearer {tokn}" } };
pub const cmds = [_]Cmdz{ .{ .name = "sess", .help = "", .argc = 0, .verb = "GET", .urlz = "https://dashboard.bugfender.com/api/app/{v.appi}/sessions" } };
