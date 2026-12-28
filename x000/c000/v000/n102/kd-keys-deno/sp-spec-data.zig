pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "kd-keys-deno"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "kd-keys-deno <read|stat> <name> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Deno, set DENO_KV_ACCESS_TOKEN and kvdb";
pub const defs = [_][2][]const u8{ .{ "kvdb", "" } };
pub const argv = [_][]const u8{ "deno", "eval", "--unstable-kv", "const kv=await Deno.openKv(Deno.args[0]);console.log((await kv.get([Deno.args[1]])).value)", "${kvdb}", "${1}" };
pub const statv = [_][]const u8{ "deno", "--version" };
