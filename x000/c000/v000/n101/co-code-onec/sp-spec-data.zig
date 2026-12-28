pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "co-code-onec"; pub const verb = "runz"; pub const argn: usize = 2; pub const send = false;
pub const usag = "co-code-onec <runz|stat> <lang> <code> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "OneCompiler API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.onecompiler.com/v1/run", .body = "{\"language\":\"${1}\",\"files\":[{\"name\":\"main\",\"content\":\"${2}\"}]}", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://api.onecompiler.com/v1/run", .body = "{\"language\":\"python\",\"files\":[{\"name\":\"main.py\",\"content\":\"print(1)\"}]}", .ctyp = "application/json", .heds = &.{ .{ "X-API-Key", "${key}" } }, .pick = "" };
