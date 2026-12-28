pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "gnh-gpuz-note-hugg"; pub const verb = "stts"; pub const argn: usize = 1; pub const send = false;
pub const usag = "gnh-gpuz-note-hugg <stts|stat> <repo> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://huggingface.co/api/spaces/${r1}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "runtime" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://huggingface.co/api/spaces?limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
