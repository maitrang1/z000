const reqs = @import("rq-reqs-make.zig"); pub const name = "cl-code-lcst"; pub const hint = "";
pub const conf = [_][2][]const u8{ .{ "hosn", "" }, .{ "keys", "ke-keys.txt" }, .{ "maxi", "8" } };
pub const heads = [_][2][]const u8{  };
pub const jobs = [_]reqs.Jobz{ .{ .name = "make", .meth = .emit, .help = "path", .argn = 1, .body = "from locust import HttpUser, task\nclass Userz(HttpUser):\n    @task\n    def hitz(self):\n        self.client.get(\"{{1}}\")\n", .kind = .text }, .{ .name = "stat", .meth = .get, .urlz = "https://{{c.hosn}}/stats/requests", .say = "up" } };
