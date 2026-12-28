pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "is-imag-sigh"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "is-imag-sigh <chek|stat> <link> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Sightengine API_USER:API_SECRET";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.sightengine.com/1.0/check.json?url=${1}&models=genai&api_user=${usr}&api_secret=${pwd}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.sightengine.com/1.0/check.json?url=https%3A%2F%2Fsightengine.com%2Fassets%2Fimg%2Fexamples%2Fexample7.jpg&models=genai&api_user=${usr}&api_secret=${pwd}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
