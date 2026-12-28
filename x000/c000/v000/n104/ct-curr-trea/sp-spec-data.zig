pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "ct-curr-trea"; pub const verb = "rate"; pub const argn: usize = 1; pub const send = false;
pub const usag = "ct-curr-trea <rate|stat> <curr> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .GET, .urlz = "https://api.fiscaldata.treasury.gov/services/api/fiscal_service/v1/accounting/od/rates_of_exchange?filter=currency:eq:${1}&sort=-record_date&page%5Bsize%5D=3", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "data|record_date,country,exchange_rate" };
pub const stat: Call = .{ .meth = .GET, .urlz = "https://api.fiscaldata.treasury.gov/services/api/fiscal_service/v1/accounting/od/rates_of_exchange?page%5Bsize%5D=1", .body = "", .ctyp = "application/json", .heds = &.{}, .pick = "" };
