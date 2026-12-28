pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ag-artx-gett"; pub const verb = "read"; pub const argn: usize = 2; pub const send = false;
pub const usag = "ag-artx-gett <read|stat> <vocb> <numb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://vocab.getty.edu/${1}/${n2}.json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "_label" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://vocab.getty.edu/ulan/500011051.json", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
