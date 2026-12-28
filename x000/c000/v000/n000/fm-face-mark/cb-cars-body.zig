const std = @import("std");
const SUVZ = [_][]const u8{ "Tucson", "SantaFe", "Creta", "Fortuner", "Corolla Cross", "Everest", "Territory", "Explorer", "VF3", "VF5", "VF6", "VF7", "VF8", "VF9", "VF e34", "Lux SA2.0", "Herio Green", "Sorento", "Seltos", "Sonet", "Sportage", "CR-V", "HR-V", "Outlander", "Xforce", "CX-5", "CX-8", "Raize", "Prado", "Land Cruiser", "GLC" };
const SEDA = [_][]const u8{ "Accent", "Elantra", "Camry", "Vios", "Lux A2.0", "K3", "K5", "Cerato", "Civic", "City", "MG5", "Mazda3", "Mazda6" };
const HATC = [_][]const u8{ "i10", "Fadil", "Morning", "Minio Green" };
const MINI = [_][]const u8{ "Innova", "Veloz", "Carnival", "Xpander", "XL7", "Stargazer", "Limo Green" };
const PICK = [_][]const u8{"Ranger"};
fn have(list: []const []const u8, mode: []const u8) bool { for (list) |item| if (std.ascii.eqlIgnoreCase(item, mode)) return true; return false; }
pub fn body(mode: []const u8) []const u8 { return if (have(&SUVZ, mode)) "SUV" else if (have(&SEDA, mode)) "Sedan" else if (have(&HATC, mode)) "Hatchback" else if (have(&MINI, mode)) "Minivan" else if (have(&PICK, mode)) "Truck" else ""; }
pub fn fuel(word: []const u8, mode: []const u8, dflt: []const u8) []const u8 { const oilz = std.mem.eql(u8, mode, "Ranger") or std.mem.eql(u8, mode, "Everest"); return if (std.mem.eql(u8, word, "điện")) "Electric" else if (std.mem.eql(u8, word, "dầu")) "Diesel" else if (std.mem.eql(u8, word, "hybrid")) "Hybrid" else if (std.mem.eql(u8, word, "xăng")) "Gasoline" else if (oilz) "Diesel" else dflt; }
pub fn gear(word: []const u8) []const u8 { return if (std.mem.eql(u8, word, "số sàn")) "Manual transmission" else "Automatic transmission"; }
pub fn city(loca: []const u8) []const u8 { const last = std.mem.trim(u8, if (std.mem.findScalarLast(u8, loca, ',')) |indx| loca[indx + 1 ..] else loca, " "); for ([_][]const u8{ "TPHCM", "TP HCM", "TP.HCM", "HCM", "Sài Gòn", "SG", "TP Hồ Chí Minh" }) |item| if (std.ascii.eqlIgnoreCase(item, last)) return "Hồ Chí Minh"; return if (std.mem.eql(u8, last, "Hà Nội")) "Hanoi" else if (std.mem.eql(u8, last, "Hồ Chí Minh")) "Ho Chi Minh City" else last; }
test "fuel" { try std.testing.expectEqualStrings("Diesel", fuel("", "Ranger", "Gasoline")); try std.testing.expectEqualStrings("Gasoline", fuel("xăng", "Ranger", "Gasoline")); try std.testing.expectEqualStrings("Gasoline", fuel("", "Tucson", "Gasoline")); }
