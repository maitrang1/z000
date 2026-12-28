pub const name = "vd-vehi-dvla"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "x-api-key", "{k1}" } };
pub const cmds = [_]Cmdz{ .{ .name = "look", .help = "registration", .argc = 1, .verb = "POST", .urlz = "https://driver-vehicle-licensing.api.gov.uk/vehicle-enquiry/v1/vehicles", .ctyp = "application/json", .body = "{\"registrationNumber\":\"{1}\"}" } };
