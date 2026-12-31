// This file has been completely decompiled.
package en.mob.boss.gardener;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class GardenerSeed extends en.Interactive {
    public static var __eclids: Array<Int> = [14796, 47977, 38538];

    public var coll: en.mob.boss.GardenerBoss;
    public var inf: Rows.MobSkillRow;
    public var inWall: Bool;
    public var done: Bool = false;
    public var pickedCx: Int;

    public function new(coll: en.mob.boss.GardenerBoss, cx: Int, cy: Int) {
        super(coll._level, cx, cy);
        this.coll = coll;
        this.inf = coll.getOldSkillInfos("seed");
        this.baseWeight = 0.0;
        super.set_targetable(true);
        this.gravity = 0.065;
        this.radius = this.inf.radius * 24.0;
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        var var13: LevelMap = (this._level == null ? null : this._level.map);
        this.inWall = var13.hasColl(cx, cy);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "seed_spore", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spr2: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName2: String = spr2.groupName;
            var var17: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib2: SpriteLib = spr2.lib;
            var firstFrame:Int = 0;
                if (groupName2 == null || firstFrame < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName2;
            }
            var var54: LibGroup = (groupName2 == null ? lib2.currentGroup : lib2.groups.get(groupName2));
            var var59: Int = (var17 == null ? Std.random : var17)(var54.frames.length);
                        spr2.set(overrideLib, groupName2, var59);
        }
        super.set_easeSpritePos(true);
    }

    public function pushToThePickedCx(): Void {
        var diffX: Float = this.pickedCx - (this.cx + this.xr);
        this.dx = diffX / 15.0;
        var var11: Float = Math.abs(this.dx);
        if (var11 <= 0.05) {
            this.dx = 0.0;
        }
    }

    public function startLaunch(cx: Int): Void {
        super.bump(0.0, cast(this.inf.props.speed, Float) * (0.9 + Math.random() * 0.4) * -1.0, null);
        this.pickedCx = cx;
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        if (this.done == false) {
            this.destroy();
            this.coll.initMushroom(this.pickedCx);
            this.done = true;
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.coll.seeds.indexOf(this, null) != -1) {
            this.coll.seeds.remove(this);
        }
    }

    public override function fixedUpdate(): Void {
        var var25: Bool;
        if (this.inWall) {
            var var3: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var25 = !(var3.hasColl(cx2, cy2));
        } else {
            var25 = false;
        }
        if (var25) {
            this.inWall = false;
        }
        super.fixedUpdate();
        this.pushToThePickedCx();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var9:Bool = this.cd._hasSetS(1975517184, 0.05, false);
        if (!var9) {
            this._level.fx.mushSpores((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -0.5 + Math.random(), 7682459, null);
        }
        var var30: Bool;
        if (this._level != null) {
            var var20: LevelMap = (this._level == null ? null : this._level.map);
            if (var20 != null) {
                var var58: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var61: Int;
                var61 = this.cy + 1;
                var var87: LevelMap;
                var var89: Int;
                var var90: Int;
                if ((var58.hasColl(cx2, var61)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var30 = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var87 = null;
                        } else {
                            var87 = this._level.map;
                        }
                        var89 = this.cx;
                        var90 = this.cy;
                        var30 = var89 >= 0 && var89 < var87.wid && var90 >= 0 && var90 < var87.hei && var87.collisions[var89 + var90 * var87.wid] & 512 != 0;
                    } else {
                        var30 = false;
                    }
                }
            } else {
                var30 = false;
            }
        } else {
            var30 = false;
        }
        if (!var30) {
            this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.gardener.GardenerSeed.__eclids;
    }
}
