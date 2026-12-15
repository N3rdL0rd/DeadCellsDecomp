// This file has been completely decompiled.
package en.inter.exit;

import en.CultistStatue;
class RockDoorWithCultistStatues extends en.inter.exit.RockDoor {
    public static var __eclids: Array<Int> = [29730, 11313, 52268, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.RockDoorWithCultistStatues);

    public var cultistStatues: Array<CultistStatue>;
    public var isFirstUpdate: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>, shouldServeAsTp: Null<Bool> = false) {
        super(lvl, x, y, destLevel, _destName, _destColor, shouldServeAsTp, null);
        var leftStatue: CultistStatue = new CultistStatue(this._level, this.cx - 3, this.cy);
        leftStatue.init();
        var rightStatue: CultistStatue = new CultistStatue(this._level, this.cx + 2, this.cy);
        rightStatue.init();
        leftStatue.setPosPixel((this.cx + this.xr) * 24.0 - 67.19999999999999, (this.cy + this.yr) * 24.0);
        rightStatue.setPosPixel((this.cx + this.xr) * 24.0 + 67.19999999999999, (this.cy + this.yr) * 24.0);
        if (rightStatue.onDirChange != null && rightStatue.dir != -1) {
            rightStatue.onDirChange(-1);
        }
        rightStatue.dir = -1;
        this.cultistStatues = ([] : Array<CultistStatue>);
        this.cultistStatues.push(leftStatue);
        this.cultistStatues.push(rightStatue);
    }

    public override function init(): Void {
        super.init();
        if (this.cultistStatues == null) {
            this.cultistStatues = ([] : Array<CultistStatue>);
            for (statue in (cast pr.Level.inlineL41(this._level.entitiesByClass, 19478) : Array<CultistStatue>)) {
                if (statue != null) {
                    this.cultistStatues.push(statue);
                }
            }
        }
        this.isFirstUpdate = true;
        this.gridXOffset = 7.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function launchClosedDoorCine(by: en.Hero): Void {
        new cine.CliffEntranceDiscreetDoor(by, this, null);
    }

    public override function open(delayMs: Int = 600): Void {
        this.locked = false;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        for (statue in this.cultistStatues) {
            gc.cm.__add(() -> statue.open(null), 0, null);
        }
        gc.cm.__add(() -> this._level.viewport.shakeS(1.2, 1.2, 2.0), 0, null);
        gc.cm.__add(function() {}, 2000, null);
        gc.cm.__add(() -> this.openDoor(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
    }

    public function openWithoutCine(): Void {
        this.locked = false;
        for (statue in this.cultistStatues) {
            statue.open(null);
        }
        this.openDoor();
    }

    public function openDoor(): Void {
        super.open(2000);
    }

    public override function close(delayMs: Int = 1200, offsetMs: Int = 0): Void {
        super.close();
        for (statue in this.cultistStatues) {
            statue.lock = true;
        }
    }

    public override function postUpdate(): Void {
        var var7: Null<Int>;
        var cd2: tool.Cooldown;
        var var34: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (this.isFirstUpdate) {
            this.isFirstUpdate = false;
            var userStory: tool.StoryManager = this._level.game.user.story;
            if (userStory.counters.exists("cliffUnlocked")) {
                var7 = userStory.counters.get("cliffUnlocked");
            } else {
                var7 = 0;
            }
            if (var7 == 1) {
                this.openWithoutCine();
            } else {
                this.locked = true;
                cd2 = this.cd;
                var34 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(901775360);
                if (get2 == null || !(var34 < get2.frames) || !false) {
                    if (var34 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var34;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(901775360, var34);
                            cd2.fastCheck.set(901775360, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                this.close();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.RockDoorWithCultistStatues.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.exit.RockDoorWithCultistStatues.__clid;
    }

    public static function __anon_25271(): Void {
    }
}
