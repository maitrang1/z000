pub const Call = struct { meth: @import("std").http.Method = .GET, urlz: []const u8, body: []const u8 = "", ctyp: []const u8 = "application/json", heds: []const [2][]const u8 = &.{}, pick: []const u8 = "" };
pub const name = "hg-hlth-gnom"; pub const verb = "find"; pub const argn: usize = 1; pub const send = false;
pub const usag = "hg-hlth-gnom <find|stat> <gene> [--data DIR]\nexit: 0 good, 1 fail, 2 usage, 3 drift, 4 blocked\n";
pub const keyh = "no key needed";
pub const defs = [_][2][]const u8{};
pub const call: Call = .{ .meth = .POST, .urlz = "https://gnomad.broadinstitute.org/api", .body = "{\"query\":\"query($s:String){gene(gene_symbol:$s,reference_genome:GRCh38){gene_id,name,chrom}}\",\"variables\":{\"s\":\"${1}\"}}", .ctyp = "application/json", .heds = &.{}, .pick = "data.gene.name" };
pub const stat: Call = .{ .meth = .POST, .urlz = "https://gnomad.broadinstitute.org/api", .body = "{\"query\":\"{__typename}\"}", .ctyp = "application/json", .heds = &.{}, .pick = "" };
