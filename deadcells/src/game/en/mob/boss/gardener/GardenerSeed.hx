// This file has been completely decompiled.
package en.mob.boss.gardener;

import level.LevelMap;
import libs.heaps.slib.SpriteLib;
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
        this.gravity = Const.value0("Gravity");
        this.radius = this.inf.radius * 24.0;
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        this.inWall = levelMap.hasColl(cx, cy);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "seed_spore", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spr: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr.destroyed && spr.lib != null && spr.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName: String = spr.groupName;
            var chooseFrame2: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib: SpriteLib = spr.lib;
            var firstFrame:Int = 0;
                if (groupName == null || firstFrame < 0 || !lib.groups.exists(groupName) || (lib.groups.get(groupName) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName;
            }
            var currentGroup: LibGroup = (groupName == null ? lib.currentGroup : lib.groups.get(groupName));
            var n: Int = (chooseFrame2 == null ? Std.random : chooseFrame2)(currentGroup.frames.length);
                        spr.set(overrideLib, groupName, n);
        }
        super.set_easeSpritePos(true);
    }

    public function pushToThePickedCx(): Void {
        var diffX: Float = this.pickedCx - (this.cx + this.xr);
        this.dx = diffX / 15.0;
        var dx: Float = Math.abs(this.dx);
        if (dx <= 0.05) {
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
        var flag: Bool;
        if (this.inWall) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            flag = !(levelMap.hasColl(cx2, cy2));
        } else {
            flag = false;
        }
        if (flag) {
            this.inWall = false;
        }
        super.fixedUpdate();
        this.pushToThePickedCx();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hasSetS:Bool = this.cd.hasSetS("smog", 0.05, false);
        if (!hasSetS) {
            this._level.fx.mushSpores((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -0.5 + Math.random(), 7682459, null);
        }
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var belowCy: Int;
                belowCy = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.gardener.GardenerSeed.__eclids;
    }
}
