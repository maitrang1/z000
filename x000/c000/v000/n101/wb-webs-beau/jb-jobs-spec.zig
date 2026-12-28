const reqs = @import("rq-reqs-make.zig"); pub const name = "wb-webs-beau"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "link slct", .argn = 2, .body = "import urllib.request\nfrom bs4 import BeautifulSoup\nhtml = urllib.request.urlopen(\"{{1}}\").read()\nfor el in BeautifulSoup(html, \"html.parser\").select(\"{{2}}\"):\n    print(el.get_text(strip=True))\n", .kind = .text } };
