pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "sf-ship-fedx"; pub const verb = "trac"; pub const argn: usize = 1; pub const send = false;
pub const usag = "sf-ship-fedx <trac|stat> <numb> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "FedEx API_KEY:SECRET";
pub const defs = [_][2][]const u8{ .{ "host", "apis-sandbox.fedex.com" }, .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .POST, .urlz = "https://${host}/track/v1/trackingnumbers", .body = "{\"includeDetailedScans\":false,\"trackingInfo\":[{\"trackingNumberInfo\":{\"trackingNumber\":\"${1}\"}}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://${host}/track/v1/trackingnumbers", .body = "{\"includeDetailedScans\":false,\"trackingInfo\":[{\"trackingNumberInfo\":{\"trackingNumber\":\"794843185271\"}}]}", .ctyp = "application/json", .heds = &.{ .{ "authorization", "Bearer ${tokn}" } }, .pick = "" };
pub const toku = "https://${host}/oauth/token"; pub const tokb = "grant_type=client_credentials&client_id=${usr}&client_secret=${pwd}"; pub const tokc = "application/x-www-form-urlencoded"; pub const tokp = "access_token"; pub const tokh = false;
