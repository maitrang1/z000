pub const name = "tr-text-rime"; pub const keyn: usize = 1; pub const svcz = ""; pub const tokUrl = ""; pub const tokBody = ""; pub const tokBasic = false;
pub const Cmdz = struct { name: []const u8, help: []const u8 = "", argc: usize = 0, verb: []const u8 = "GET", urlz: []const u8 = "", ctyp: []const u8 = "application/json", body: []const u8 = "", pick: []const u8 = "", heds: []const [2][]const u8 = &.{}, exec: []const []const u8 = &.{} };
pub const heds = [_][2][]const u8{ .{ "authorization", "Bearer {k1}" }, .{ "accept", "audio/mp3" } };
pub const cmds = [_]Cmdz{ .{ .name = "speak", .help = "text", .argc = 1, .verb = "POST", .urlz = "https://users.rime.ai/v1/rime-tts", .ctyp = "application/json", .body = "{\"text\":\"{1}\",\"speaker\":\"{v.spkr}\",\"modelId\":\"{v.modl}\"}" } };
