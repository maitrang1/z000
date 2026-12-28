pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hh-hlth-heal"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "hh-hlth-heal <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://health-products.canada.ca/api/drug/drugproduct/?brandname=${1}&type=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|drug_identification_number,brand_name" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://health-products.canada.ca/api/drug/drugproduct/?din=00559393&type=json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
