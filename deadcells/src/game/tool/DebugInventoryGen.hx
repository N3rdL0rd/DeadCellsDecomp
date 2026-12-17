// This file has been completely decompiled.
package tool;

class DebugInventoryGen {
    public static function getEstimatedScrollUps(u: User, levelId: String): Int {
        var mobTier: Float = Cdb.getMobTier(levelId == "Bank" ? pr.Game.ME.data.bankReplacedLevel : levelId, 0);
        var var14 = mobTier * u.br_getDifficultyData().approxUpMobTierRatio;
        return Std.int((var14 > 0.0 ? var14 + 0.5 : (var14 < 0.0 ? var14 - 0.5 : 0.0)));
    }
}
