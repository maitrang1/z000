pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "rt-rout-tflz"; pub const verb = "rout"; pub const argn: usize = 2; pub const send = false;
pub const usag = "rt-rout-tflz <rout|stat> <from> <dest> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "TfL app key";
pub const defs = [_][2][]const u8{ .{ "keys", "ke-keys.txt" } };
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.tfl.gov.uk/Journey/JourneyResults/${1}/to/${2}?app_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "journeys|duration,startDateTime,arrivalDateTime" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.tfl.gov.uk/Line/victoria?app_key=${key}", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
