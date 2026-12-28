pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "cc-cont-clon"; pub const verb = "chek"; pub const argn: usize = 1; pub const send = false;
pub const usag = "cc-cont-clon <chek|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Cloudmersive API key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const murl = "https://api.cloudmersive.com/image/nsfw/classify"; pub const surl = "https://api.cloudmersive.com/validate/domain/post"; pub const mfld = "imageFile"; pub const mhed = "Apikey"; pub const mval = "${key}"; pub const xnam = ""; pub const xval = "";
pub const smet = "POST";
