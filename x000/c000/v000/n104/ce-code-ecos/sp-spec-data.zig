pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ce-code-ecos"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ce-code-ecos <find|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://packages.ecosyste.ms/api/v1/packages/lookup?name=${1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "|ecosystem,name,latest_release_number" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://packages.ecosyste.ms/api/v1/registries?per_page=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
