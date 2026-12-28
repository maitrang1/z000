pub const name = "sd-subd-dnse"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "apikey", "{k1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "putz", .help = "domain name ip", .argc = 3, .verb = "POST", .urlz = "https://api.dnsexit.com/dns/", .ctyp = "application/json", .body = "{\"domain\":\"{1}\",\"update\":{\"type\":\"A\",\"name\":\"{2}\",\"content\":\"{3}\",\"ttl\":2}}" } };
