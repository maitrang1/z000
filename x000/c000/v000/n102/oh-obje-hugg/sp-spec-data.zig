pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "oh-obje-hugg"; pub const verb = "pull"; pub const argn: usize = 3; pub const send = false;
pub const usag = "oh-obje-hugg <pull|stat> <repo> <path> <outp> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://huggingface.co/datasets/${r1}/resolve/main/${r2}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = ">3" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://huggingface.co/api/datasets?limit=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
