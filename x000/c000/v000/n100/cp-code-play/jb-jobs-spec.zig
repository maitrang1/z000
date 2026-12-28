const reqs = @import("rq-reqs-make.zig"); pub const name = "cp-code-play"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "url", .argn = 1, .body = "const { test, expect } = require('@playwright/test');\ntest('smoke', async ({ page }) => {\n  const res = await page.goto('{{1}}');\n  expect(res.ok()).toBeTruthy();\n});\n", .kind = .text } };
