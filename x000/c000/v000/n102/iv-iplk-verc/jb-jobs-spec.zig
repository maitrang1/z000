const reqs = @import("rq-reqs-make.zig"); pub const name = "iv-iplk-verc"; pub const hint = " - this app needs no key";
pub const conf = [_][2][]const u8{ .{ "host", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{};
pub const jobs = [_]reqs.Jobz{ .{ .name = "stat", .meth = .get, .urlz = "https://{{c.host}}/api/geoz", .say = "up" }, .{ .name = "getz", .meth = .get, .urlz = "https://{{c.host}}/api/geoz" }, .{ .name = "emit", .meth = .emit, .body = "export default function handler(req,res){const h=req.headers;res.json({ctry:h[\"x-vercel-ip-country\"],city:h[\"x-vercel-ip-city\"],latt:h[\"x-vercel-ip-latitude\"],long:h[\"x-vercel-ip-longitude\"]})}\n", .kind = .text } };
