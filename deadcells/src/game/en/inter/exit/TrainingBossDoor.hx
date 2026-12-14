// This file has been completely decompiled.
package en.inter.exit;

import libs.heaps.slib.assets.Atlas;

class TrainingBossDoor extends en.inter.exit.BgDoor {
    public static var __eclids: Array<Int> = [57104, 20446, 52268, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.TrainingBossDoor);

    public var bossKind: String;
    public var bossName: String;
    public var doorName: String;
    public var customBossName: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>, shouldServeAsTp: Null<Bool>, bossKind: String, bossName: String, doorName: String, customBossName: Bool = false) {
        this.customBossName = false;
        super(lvl, x, y, destLevel, _destName, _destColor, shouldServeAsTp);
        this.bossKind = bossKind;
        this.bossName = bossName;
        this.customBossName = customBossName;
        if (!this._level.game.user.userStats.hasSeenLevel(destLevel) && !this.hasSeenBoss()) {
            super.lock();
        }
        this.doorName = doorName;
    }

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function getSlibAndNorm(): Void {
        this.slib = Atlas.load("atlas/bossDoors.atlas", null, null, null);
        this.norm = hxd.Res.load("atlas/bossDoors_n.png").toTexture();
    }

    public override function initBackgroundGfx(tname: String): Void {
    }

    public override function getDestName(): String {
        if (this.destLevel == null) {
            return null;
        }
        if (this.locked) {
            return Lang.t.get("", null);
        }
        if (this.customBossName) {
            return Lang.t.untranslated(this.bossName);
        }
        return Lang.t.get(this.bossName, null);
    }

    public override function getDoorName(): String {
        return this.doorName;
    }

    public function hasSeenBoss(): Bool {
        var b: Bool = false;
        if (this.bossKind == "Giant") {
            for (monsterStat in this._level.game.user.userStats.monsters) {
                if (monsterStat.id != "Giant" && monsterStat.id != "GiantEye" && monsterStat.id != "GiantHand") {
                    continue;
                }
                b = true;
            }
        } else {
            if (this.bossKind == "AmazonSurvival") {
                for (monsterStat in this._level.game.user.userStats.monsters) {
                    if (monsterStat.id != "AmazonSurvival" && monsterStat.id != "AmazonTactic" && monsterStat.id != "AmazonBrutal") {
                        continue;
                    }
                    b = true;
                }
            } else {
                for (monsterStat in this._level.game.user.userStats.monsters) {
                    if (this.bossKind == monsterStat.id) {
                        b = true;
                    }
                }
            }
        }
        return b;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this._level.game.isTraining()) {
            this._level.game.training.curBossKind = this.bossKind;
        }
    }

    public override function minimapTracking(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.TrainingBossDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.exit.TrainingBossDoor.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.customBossName = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
