pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "mk-maps-kaka"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "mk-maps-kaka <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Kakao REST API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://dapi.kakao.com/v2/local/search/address.json?query=${1}", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "KakaoAK ${key}" } }, .pick = "documents|address_name,x,y" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://dapi.kakao.com/v2/local/search/address.json?query=seoul", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "KakaoAK ${key}" } }, .pick = "" };
