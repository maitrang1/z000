pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cqg-code-qual-gitl"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cqg-code-qual-gitl <chek|stat> <fold> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install gitleaks";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "gitleaks", "dir", "${1}", "--redact", "--no-banner" };
pub const statv = [_][]const u8{ "gitleaks", "version" };
