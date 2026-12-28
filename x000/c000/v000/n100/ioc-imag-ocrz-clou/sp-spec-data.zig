pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ioc-imag-ocrz-clou"; pub const verb = "read"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ioc-imag-ocrz-clou <read|stat> <file> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "Cloudflare API token from dash.cloudflare.com";
pub const defs = [_][2][]const u8{ .{ "accn", "" }, .{ "modl", "@cf/meta/llama-4-scout-17b-16e-instruct" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://api.cloudflare.com/client/v4/accounts/${accn}/ai/run/${modl}", .body = "{\"messages\":[{\"role\":\"user\",\"content\":[{\"type\":\"text\",\"text\":\"Transcribe all text in this image.\"},{\"type\":\"image_url\",\"image_url\":{\"url\":\"data:image/jpeg;base64,${f1}\"}}]}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "result.response" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.cloudflare.com/client/v4/user/tokens/verify", .body = "", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${key}" } }, .pick = "" };
