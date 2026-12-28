pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "vn-vehi-nhts"; pub const verb = "find"; pub const argn: usize = 3; pub const send = false;
pub const usag = "vn-vehi-nhts <find|stat> <make> <modl> <year> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.nhtsa.gov/recalls/recallsByVehicle?make=${1}&model=${2}&modelYear=${n3}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "results|NHTSACampaignNumber,Component" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.nhtsa.gov/recalls/recallsByVehicle?make=acura&model=rdx&modelYear=2012", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
