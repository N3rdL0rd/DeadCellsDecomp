// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.Rand;
import libs.data.GetText;
import ui.sel.BiomeMobsSelector;

class TrainingMobPresetBook extends en.Interactive {
    public static var __eclids: Array<Int> = [40867, 47977, 38538];

    public var presetBiomes: Array<Data.Level> = ([] : Array<Data.Level>);
    public var selectedBiome: String;
    public var hasLinkedSpawners: Bool = false;
    public var linkedSpawners: Array<en.inter.TrainingMobSpawnerStatue> = ([] : Array<en.inter.TrainingMobSpawnerStatue>);
    public var rseed: Rand;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
        this.xr = 0.5;
        super.disableAllPhysics();
        this.selectedBiome = "PrisonStart";
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.hasLinkedSpawners) {
            for (spawner in this._level.getEntities(en.inter.TrainingMobSpawnerStatue)) {
                var roomAt: Room;
                if (spawner._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (spawner._level == null ? null : spawner._level.map);
                    roomAt = levelMap.getRoomAt(spawner.cx, spawner.cy);
                }
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                if (roomAt == roomAt2) {
                    this.linkedSpawners.push(spawner);
                }
            }
            this.hasLinkedSpawners = true;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "switchBiomeMobs", null, null, null, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(Lang.t._("Select a biome preset || Biome preset select"), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        new BiomeMobsSelector([0], this.onCloseUI, this.selectedBiome);
    }

    public function onCloseUI(biomePreset: { var bitmap: h2d.Bitmap; var gearLevel: Int; var id: String; var level: Data.Level; var mobTier: Int; var name: String; var scrollUps: Int; }): Void {
        if (biomePreset != null && biomePreset.id != null) {
            this.selectedBiome = biomePreset.id;
            this.setPresetMobs();
        }
    }

    public function setPresetMobs(): Void {
        var random: Int = Std.random(999);
        this.rseed = new Rand(this._level.map.seed + random);
        var lvlInf = Data.level.byId.get(this.selectedBiome);
        var biomeMobs: Array<Data.Level_mobs> = cast lvlInf.mobs;
        var biomeMobs2: Array<Data.Level_mobs> = ([] : Array<Data.Level_mobs>);
        for (biomeMob in biomeMobs) {
            var mob2: Data.Mob;
            mob2 = biomeMob.mob;
            if (!mob2.genTags.has(Data.Mob_genTags.NoTraining)) {
                biomeMobs2.push(biomeMob);
            }
        }
        var possibleMobs: Array<Data.Level_mobs> = ([] : Array<Data.Level_mobs>);
        for (mob in biomeMobs2) {
            for (mobStat in this._level.game.user.userStats.monsters) {
                if (mob.mobId.toString() == mobStat.id) {
                    possibleMobs.push(mob);
                }
            }
        }
        if (possibleMobs.length == 0) {
            return;
        }
        var possibleMobsClone: Array<Data.Level_mobs> = cast possibleMobs.copy();
        var spawnedMobs: haxe.Constraints.IMap<String, Int> = cast new haxe.ds.StringMap<Dynamic>();
        for (spawner in this.linkedSpawners) {
            if (possibleMobsClone.length <= 0) {
                possibleMobsClone = cast possibleMobs.copy();
                spawnedMobs = cast new haxe.ds.StringMap<Dynamic>();
            }
            var decisionHelper: tool.DecisionHelper<Dynamic>;
            decisionHelper = new tool.DecisionHelper((cast possibleMobsClone : Array<Dynamic>));
            decisionHelper.score(function(mobInf) return (cast mobInf : Data.Level_mobs).quantityFactor * this.rseed.rand());
            var chosenMob: Data.Level_mobs;
            chosenMob = decisionHelper.getBest();
            var chosenMobId: String;
            chosenMobId = chosenMob.mobId.toString();
            if (spawnedMobs.exists(chosenMobId)) {
                var nextSpawnedMob: Int;
                nextSpawnedMob = spawnedMobs.get(chosenMobId) + 1;
                spawnedMobs.set(chosenMobId, nextSpawnedMob);
            } else {
                spawnedMobs.set(chosenMobId, 1);
            }
            if (spawnedMobs.get(chosenMobId) > Std.int(chosenMob.quantityFactor / 5.0)) {
                possibleMobsClone.remove(chosenMob);
            }
            spawner.selectedMob = chosenMobId;
            spawner.updateStatueVisual();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingMobPresetBook.__eclids;
    }
}
