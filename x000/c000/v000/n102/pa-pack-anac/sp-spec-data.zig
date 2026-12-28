pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pa-pack-anac"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "pa-pack-anac <read|stat> <user> <pack> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.anaconda.org/package/${1}/${2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "latest_version" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.anaconda.org/package/conda-forge/numpy", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
