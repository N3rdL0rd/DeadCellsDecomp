// This file has been completely decompiled.
package en;

import level.LevelAudio.Event;
import level.LevelMap;
import ui.HUD;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Boomerang extends Entity {
    @:generated public static var __eclids: Array<Int> = [48102, 38538];

    public var ang: Float;
    public var comingBack: Bool;
    public var isPowerful: Bool;
    public var item: tool.InventItem;
    public var inf: Rows.ItemRow2;
    public var origin: tool.FPoint;
    public var maxDistCase: Float;
    public var backHits: Int = 0;

    public function new(from: Entity, i: tool.InventItem, ang: Float) {
        super(from._level, 0, 0);
        this.item = i;
        this.inf = (cast i.getItemData());
        this.parent = from;
        var n: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
        super.setBrutalityTier(n);
        super.setSurvivalTier(n);
        super.setTacticTier(n);
        super.set_team(this.parent._team);
        this.ang = ang;
        this.comingBack = false;
        this.maxDistCase = cast(this.inf.props.range, Float);
        this.isPowerful = false;
        super.disableAllPhysics(true);
        this.frict = cast(this.inf.props.frict, Float);
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        var dir: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.isAlwaysUpdated = true;
        super.setPosPixel(from.get_shootX(), from.get_shootY());
        this.origin = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var dx: Float = Math.cos(ang);
        dx *= cast(this.inf.props.speed, Float);
        dx *= 3.0;
        this.dx = dx;
        dx = Math.sin(ang);
        dx *= cast(this.inf.props.speed, Float);
        dx *= 3.0;
        this.dy = dx;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("lifeLimit", cast(this.inf.props.duration, Float) * this.cd.baseFps, false);
        var e: Event = this._level.lAudio.playEventAt(hxd.Res.sfx.weapon.weapon_boomerang_loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.4, null, null);
        e.holdWhile(function(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }, true, 0.2, null);
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                super.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "boomerang", 0.35, 0.65, Const.DP_FOREGROUND, null, null, null);
        super.set_easeSpritePos(true);
        this.updateSkin();
    }

    public function updateSkin(): Void {
        if (this.isPowerful) {
            var spr2: HSprite = this.spr;
            spr2.set(null, (Main.ME != null && Main.ME.options.noBlood == false && this.cd.has("blood") ? "boomerangBloodPower" : "boomerangPower"));
        } else {
            var spr3: HSprite = this.spr;
            spr3.set(null, (Main.ME != null && Main.ME.options.noBlood == false && this.cd.has("blood") ? "boomerangBlood" : "boomerang"));
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.onDispose();
    }

    public override function onStep(): Void {
        super.onStep();
        var levelMap: LevelMap = this._level == null ? null : this._level.map;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var b: Bool = cx2 < 0 || cx2 >= levelMap.wid || cy2 < 0 || cy2 >= levelMap.hei || (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 1) != 0;
        if (!b) {
            var lastStablePt: tool.CPoint = this.lastStablePt;
            lastStablePt.cx = this.cx;
            lastStablePt.cy = this.cy;
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (this.cd.has("ignore" + e.__uid) || !e._targetable || !super.isOpponent(e)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var n: Int = -1681915904 | (e.__uid & 2097151);
        var frames: Float = cast(this.inf.props.tick, Float) * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(n)) {
            flag = true;
        } else {
            cd2._setF(n, frames, false);
            flag = false;
        }
        if (!flag && this.onTouchTarget(e)) {
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("blood", 99999.0 * this.cd.baseFps, false);
            this.updateSkin();
            var parent: Entity = this.parent;
            var value2: Float = this.backHits / cast(this.inf.props.count, Int);
            var dir: Int = (parent == null ? this.dir : ((parent.cx + parent.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.dx = -dir * cast(this.inf.props.bump, Float) * (1.0 - (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2))) * (0.8 + Math.random() * 0.19999999999999996);
            this.dy = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            if (this.comingBack) {
                this.backHits++;
            }
        }
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        this.retrieve();
    }

    public function retrieve(): Void {
        var flag: Bool;
        var parentAlive: Bool;
        var flag3: Bool;
        var hasAmmo: Bool;
        var maxAmmo: Int;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 99999.0 * this.cd.baseFps;
        if (cd2.has("retrieved")) {
            flag = true;
        } else {
            cd2.setF("retrieved", frames, false);
            flag = false;
        }
        if (!flag && this.parent != null) {
            var parent: Entity = this.parent;
            parentAlive = parent.life > 0 && !parent.destroyed;
        } else {
            parentAlive = false;
        }
        if (parentAlive) {
            var item: tool.InventItem = this.item;
            var nextAmmo: Int = item.ammo + 1;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                flag3 = item.getKindId() != null;
            }
            if (flag3) {
                hasAmmo = item.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            if (hasAmmo) {
                maxAmmo = item.getMaxAmmo();
                if (nextAmmo < 0) {
                    maxAmmo2 = 0;
                } else {
                    if (maxAmmo < nextAmmo) {
                        maxAmmo2 = maxAmmo;
                    } else {
                        maxAmmo2 = nextAmmo;
                    }
                }
                maxAmmo3 = maxAmmo2;
            } else {
                maxAmmo3 = nextAmmo;
            }
            @:bypassAccessor item.ammo = maxAmmo3;
            HUD.ME.updateAmmo(this.item);
        }
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.3, 9742526);
        super.destroy();
    }

    public function comeBack(causedByObstacle: Bool): Void {
        if (causedByObstacle && !this.cd.hasSetF("obstacle", 99999.0 * this.cd.baseFps, false)) {
            this._level.fx.boomerangSparks(this, 16762368);
            this.onObstacle();
            this.dx = 0.0;
            this._level.fx.sparkBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 8106444);
            this.ang += 3.14 + (0.05 + Math.random() * 0.05) * (Std.random(2) * 2 - 1);
        }
        if (!this.comingBack) {
            this.comingBack = true;
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("recentComeBack", 0.23 * this.cd.baseFps, false);
            this.ang += 3.14 + (0.2 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
        }
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.onPostUpdate();
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + 0.25 * this.dir * super.get_tmod();
        spr.rotation = rotation;
        if (!this.cd.hasSetS("bTail", 0.03, false)) {
            this._level.fx.tailBoomerang(this, this.isPowerful, (this.isPowerful ? 16755712 : 8166321));
        }
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        if (this.parent != null) {
            var parent3: Entity = this.parent;
            flag = !(parent3.life > 0 && !parent3.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            super.destroy();
            return;
        }
        if (this.comingBack) {
            var parent4: Entity = this.parent;
            var ang3: Float = (parent4 == null ? 0.0 : Math.atan2((parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parent4.cx + parent4.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var ang2: Float = this.ang;
            var ang4: Float = ang3;
            while (ang4 < -3.141592653589793) {
                ang4 += 6.283185307179586;
            }
            while (ang4 > 3.141592653589793) {
                ang4 -= 6.283185307179586;
            }
            var ang: Float = ang2;
            while (ang < -3.141592653589793) {
                ang += 6.283185307179586;
            }
            while (ang > 3.141592653589793) {
                ang -= 6.283185307179586;
            }
            var value3: Float = ang4 - ang;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            if ((value3 < 0.0 ? -value3 : value3) >= 1.57) {
                this.dx *= 0.85;
                this.dy *= 0.85;
            }
this.ang += ({
            var parent2: Entity = this.parent;
            var ang: Float = (parent2 == null ? 0.0 : Math.atan2((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parent2.cx + parent2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var ang4: Float = this.ang;
            var ang2: Float = ang;
            while (ang2 < -3.141592653589793) {
                ang2 += 6.283185307179586;
            }
            while (ang2 > 3.141592653589793) {
                ang2 -= 6.283185307179586;
            }
            var ang3: Float = ang4;
            while (ang3 < -3.141592653589793) {
                ang3 += 6.283185307179586;
            }
            while (ang3 > 3.141592653589793) {
                ang3 -= 6.283185307179586;
            }
            var value6: Float = ang2 - ang3;
            while (value6 < -3.141592653589793) {
                value6 += 6.283185307179586;
            }
            while (value6 > 3.141592653589793) {
                value6 -= 6.283185307179586;
            }
            value6;
            }) * cast(this.inf.props.ang, Float);
        } else {
            var origin: tool.FPoint = this.origin;
            var x2: Float = origin.x;
            var y2: Float = origin.y;
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((xPx - x2) * (xPx - x2) + (centerY - y2) * (centerY - y2)) / 24.0 >= this.maxDistCase) {
                this.comeBack(false);
            }
        }
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx: Int = this.cx + this.dir;
        var cy2: Int = this.cy;
        var flag2: Bool;
        if (levelMap.hasColl(cx, cy2)) {
            var dx2: Float = this.dx;
            flag2 = (dx2 > 0.0 ? 1 : (dx2 < 0.0 ? -1 : 0)) == this.dir;
        } else {
            flag2 = false;
        }
        if ((flag2 && (this.dir == -1 && this.xr <= 0.6 || this.dir == 1 && this.xr >= 0.4)) && !this.cd.hasSetS("hitWall", 99999.0, false)) {
            this.comeBack(true);
        }
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy3: Int = this.cy;
        var flag3: Bool;
        if (levelMap2.hasColl(cx2, cy3)) {
            var dx3: Float = this.dx;
            flag3 = (dx3 > 0.0 ? 1 : (dx3 < 0.0 ? -1 : 0)) == this.dir;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.cd.hasSetS("hitWall", 99999.0, false)) {
            this.comeBack(true);
        }
        this.dx += Math.cos(this.ang) * cast(this.inf.props.speed, Float) * (this.cd.has("slow") ? 0.5 : 1.0);
        this.dy += Math.sin(this.ang) * cast(this.inf.props.speed, Float) * (this.cd.has("slow") ? 0.5 : 1.0);
        super.fixedUpdate();
        if (!this.destroyed) {
            this.onFixedUpdate();
        }
        var flag4: Bool;
        if (this.comingBack) {
            var parent5: Entity = this.parent;
            var dist: Float;
            if (parent5 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (parent5 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (parent5.cx + parent5.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag4 = dist <= 0.6;
        } else {
            flag4 = false;
        }
        if (flag4) {
            this.retrieve();
        } else {
            if (!this.cd.has("lifeLimit")) {
                this.retrieve();
            }
        }
    }

    public override function onDie(): Void {
        super.onDie();
        this.retrieve();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Boomerang.__eclids;
    }

    public dynamic function onDispose(): Void {
    }

    public dynamic function onTouchTarget(e: Entity): Bool {
        return false;
    }

    public dynamic function onObstacle(): Void {
    }

    public dynamic function onPostUpdate(): Void {
    }

    public dynamic function onFixedUpdate(): Void {
    }
}
