pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "pa-phot-artz"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "pa-phot-artz <find|stat> <text> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.artic.edu/api/v1/artworks/search?q=${1}&query%5Bterm%5D%5Bis_public_domain%5D=true&fields=id,title,image_id&limit=10", .body = "", .ctyp = "application/json", .heds = &.{ .{ "AIC-User-Agent", "asmp-phot-stok-artz" } }, .pick = "data|title,image_id" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.artic.edu/api/v1/artworks?limit=1", .body = "", .ctyp = "application/json", .heds = &.{ .{ "AIC-User-Agent", "asmp-phot-stok-artz" } }, .pick = "" };
