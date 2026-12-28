pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ac-agen-crew"; pub const verb = "runz"; pub const argn: usize = 0; pub const send = true;
pub const usag = "ac-agen-crew <runz|stat> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "pip install crewai, run in a crew project";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "crewai", "run" };
pub const statv = [_][]const u8{ "crewai", "version" };
