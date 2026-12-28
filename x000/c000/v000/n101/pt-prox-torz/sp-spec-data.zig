pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pt-prox-torz"; pub const verb = "chek"; pub const argn: usize = 0; pub const send = false;
pub const usag = "pt-prox-torz <chek|stat> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "run Tor locally (SOCKS port in port)";
pub const defs = [_][2][]const u8{ .{ "port", "9050" } };
pub const argv = [_][]const u8{ "curl", "-sS", "--max-time", "30", "--socks5-hostname", "127.0.0.1:${port}", "https://check.torproject.org/api/ip" };
pub const statv = [_][]const u8{ "curl", "--version" };
