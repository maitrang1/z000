pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ds-docs-swag"; pub const verb = "open"; pub const argn: usize = 1; pub const send = true;
pub const usag = "ds-docs-swag <open|stat> <file> [--data DIR] [--live]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "install Docker; pass an absolute spec path";
pub const defs = [_][2][]const u8{};
pub const argv = [_][]const u8{ "docker", "run", "--rm", "-p", "127.0.0.1:8089:8080", "-v", "${1}:/spec.json:ro", "-e", "SWAGGER_JSON=/spec.json", "swaggerapi/swagger-ui" };
pub const statv = [_][]const u8{ "docker", "version" };
