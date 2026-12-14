// This file has been completely decompiled.
package tool;

class DebugInventoryGen {
    public static function getEstimatedScrollUps(u: User, levelId: String): Int {
        var var4: String;
        if (levelId == "Bank") {
            var4 = pr.Game.ME.data.bankReplacedLevel;
        } else {
            var4 = levelId;
        }
        var mobTier: Int = Cdb.getMobTier(var4, 0);
        var br_getDifficultyData2: { var aggressiveMobs: Bool; var approxUpMobTierRatio: Float; var bossExtraLife: Float; var carriedInfection: Bool; var cellDropMultiplier: Int; var difficultyLevel: Int; var eliteExtraLife: Float; var exitsLocked: Bool; var extraElitesPerLevel: Int; var extraLootLevel: Int; var extraMobDensity: Float; @:optional var forgeCaps: Dynamic; var fountainLockLevel: Int; var goldRatio: Float; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; @:optional var levelSettings: Array<Dynamic>; var levelsWithCursedMobsCap: Int; var maxUpLevelForStartItems: Int; @:optional var minAmuletLevel: Null<Int>; @:optional var name: String; } = u.br_getDifficultyData();
        var var14: Float = mobTier * br_getDifficultyData2.approxUpMobTierRatio;
        return Std.int((var14 > 0.0 ? var14 + 0.5 : (var14 < 0.0 ? var14 - 0.5 : 0.0)));
    }
}
