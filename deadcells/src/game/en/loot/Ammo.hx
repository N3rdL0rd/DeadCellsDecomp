// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class Ammo extends en.Loot {
    public static function dropFromEntity(e: Entity, n: Null<Int> = 9999, immediateGrab: Null<Bool> = false): Bool {
        var bSnappedEnt: Entity;
        var flag: Bool;
        var n2: Int;
        var n3: Null<Int>;
        if (cast(n, Int) < 0) {
            return false;
        }
        var any: Bool = false;
        for (b in (cast pr.Level.inlineL41(e._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (b.snappedEnt != null) {
                bSnappedEnt = b.snappedEnt;
                flag = bSnappedEnt.life > 0 && !bSnappedEnt.destroyed;
            } else {
                flag = false;
            }
            if (flag && (e == null || b.snappedEnt == e)) {
                b.fallFromEntity(immediateGrab);
                n2 = cast(n, Int);
                n = --n2;
                n3 = n;
                any = true;
                if (n2 <= 0) {
                    break;
                }
            }
        }
        return any;
    }

    public static function countOnEntity(e: Entity): Int {
        var n: Int = 0;
        for (b in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (b.snappedEnt == e) {
                n++;
            }
        }
        return n;
    }

    @:s public var item: tool.InventItem;
    @:s public var dr: Float = 0.0;
    @:s public var ang: Float = 0.0;
    @:s public var shakeRotSpd: Float = 0.07;
    @:s public var baseAng: Float;
    @:s public var bounces: Int;
    @:s public var snappedEnt: Entity;
    @:s public var snapOff: { var dir: Int; var ox: Float; var oy: Float; };
    @:s public var allowManualRecovery: Bool = false;
    @:s public var stuckInWall: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, team: tool.Team) {
        super(lvl, x, y);
        this.item = i;
        this.magnetDist = cast 99;
        this.magnetMaxDurationS = 0.7;
        this.tailColor = 16749082;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = false;
        this.needSightToMagnet = false;
        this.detectsWater = false;
        super.lockFor(0.9 + Math.random() * 0.6);
        this.radius = 8.0;
        this.hei = 8.0;
        this.bounces = 1 + Std.random(3);
        super.cancelVelocities();
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.isAlwaysUpdated = true;
        if (team != null) {
            super.set_team(team);
        }
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, team: tool.Team): en.loot.Ammo {
        var e: en.loot.Ammo = new en.loot.Ammo(lvl, x, y, i, team);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [60619, 35645, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "tinyArrow", 0.5, 0.5, Const.DP_ROOM_FRONT, null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = this.ang;
    }

    public override function startMagnet(e: Entity): Void {
        super.startMagnet(e);
        this.dx *= -1.0;
    }

    public function stickInWall(b: en.Bullet): Void {
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        super.disableAllPhysics();
        super.cancelVelocities();
        var a: Float = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var tries: Int = 72;
        while (true) {
            var tries2: Int = tries;
            tries--;
            var hasColl: Bool;
            if (tries2 > 0) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (!hasColl) {
                break;
            }
            this.xr += Math.cos(this.baseAng + 3.14) * 0.1;
            this.yr += Math.sin(this.baseAng + 3.14) * 0.1;
            while (this.xr > 1.0) {
                this.cx++;
                this.xr -= 1.0;
            }
            while (this.xr < 0.0) {
                this.cx--;
                this.xr += 1.0;
            }
            while (this.yr > 1.0) {
                this.cy++;
                this.yr -= 1.0;
            }
            while (this.yr < 0.0) {
                this.cy--;
                this.yr += 1.0;
            }
        }
        if (tries <= 0) {
            super.setPosCase(b.lastStablePt.cx, b.lastStablePt.cy, null, null);
        }
        this.xr += Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.yr += Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.stuckInWall = true;
        b.initAmmo(this);
    }

    public function stickToEntity(b: en.Bullet, e: Entity): Void {
        var value: Float = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var value2: Float = 0.0;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var value3: Float = value;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        var value4: Float = value2 - value3;
        while (value4 < -3.141592653589793) {
            value4 += 6.283185307179586;
        }
        while (value4 > 3.141592653589793) {
            value4 -= 6.283185307179586;
        }
        var bDir: Int = ((value4 < 0.0 ? -value4 : value4) <= 1.57 ? 1 : -1);
        var yOffSet: Float = 0.0;
        if (e.hei > 288.0) {
            yOffSet = -e.hei * 0.25;
        }
        if (Std.is(e, en.Mob)) {
            super.setPosPixel((e.cx + e.xr) * 24.0 - bDir * e.radius * (Math.random() * 0.2), (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.radius * (0.2 + Math.random() * 0.3) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5 ? 1 : -1) + yOffSet);
        } else {
            var value5: Float = e.cx + e.xr;
            var value6: Float = Math.random() * 7.0;
            super.setPosPixel(value5 * 24.0 - bDir * (8.0 + value6), (this.cy + this.yr) * 24.0);
        }
        var spr: HSprite = this.spr;
        var centerFactorX: Float = 0.7 + Math.random() * 0.15000000000000002;
        var pivot: SpritePivot = spr.pivot;
        pivot.centerFactorX = centerFactorX;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        this.snappedEnt = e;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(958398464, (cast 12) * this.cd.baseFps, false);
        this.snapOff = { ox: (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0, oy: (this.cy + this.yr) * 24.0 - (e.cy + e.yr) * 24.0, dir: e.dir };
        this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_BACK);
        super.disableAllPhysics();
        super.cancelVelocities();
        b.initAmmo(this);
    }

    public function bulletBlocked(b: en.Bullet): Void {
        this.dx = -b.dx * (0.1 + Math.random() * 0.19999999999999998);
        this.dy = -(0.2 + Math.random() * 0.2);
        this.dr = (0.4 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
        this.ang += (0.3 + Math.random() * 0.10000000000000003) * (Std.random(2) * 2 - 1);
        b.initAmmo(this);
    }

    public function bulletVanish(b: en.Bullet): Void {
        this.dx = b.dx * 0.3;
        this.dy = b.dy * 0.3;
        this.dr = (0.1 + Math.random() * 0.1) * (Std.random(2) * 2 - 1);
        b.initAmmo(this);
    }

    public function droppedByMob(sprId: String): Void {
        var spr: HSprite = this.spr;
        spr.set(null, sprId);
        this.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.dy = -(0.6 + Math.random() * 0.4);
        this.dr = (0.3 + Math.random() * 0.10000000000000003) * (Std.random(2) * 2 - 1);
        this.ang = Math.random() * 6.28;
    }

    public override function canBePickedUpBy(e: Entity): Bool {
        if (this.snappedEnt != null && Std.is(this.snappedEnt, en.Mob)) {
            return false;
        }
        return super.canBePickedUpBy(e);
    }

    public function retrieve(h: en.Hero): Void {
        var flag: Bool;
        var enumParam: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag2: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        if (this.item == null) {
            return;
        }
        var item: tool.InventItem = this.item;
        var n: Int = item.ammo + 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam72):
                    enumParam = enumParam72;
                case Active(enumParam73):
                    enumParam = enumParam73;
                case Talisman(enumParam74):
                    enumParam = enumParam74;
                case BagItem(enumParam75):
                    enumParam = enumParam75;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam76):
                    enumParam = enumParam76;
                case PreciousLoot(enumParam77):
                    enumParam = enumParam77;
                case Meta(enumParam78):
                    enumParam = enumParam78;
                case Perk(enumParam79):
                    enumParam = enumParam79;
                case Skin(enumParam80):
                    enumParam = enumParam80;
                case Head(enumParam81):
                    enumParam = enumParam81;
                case Aspect(enumParam82):
                    enumParam = enumParam82;
                case BossRushStatueUnlock(enumParam83):
                    enumParam = enumParam83;
            }
            flag = enumParam != null;
        }
        if (flag) {
            if (item._itemData == null) {
                dataItem = Data.item;
                kind3 = item.kind;
                switch (kind3) {
                    case Weapon(enumParam84):
                        enumParam = enumParam84;
                    case Active(enumParam85):
                        enumParam = enumParam85;
                    case Talisman(enumParam86):
                        enumParam = enumParam86;
                    case BagItem(enumParam87):
                        enumParam = enumParam87;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam88):
                        enumParam = enumParam88;
                    case PreciousLoot(enumParam89):
                        enumParam = enumParam89;
                    case Meta(enumParam90):
                        enumParam = enumParam90;
                    case Perk(enumParam91):
                        enumParam = enumParam91;
                    case Skin(enumParam92):
                        enumParam = enumParam92;
                    case Head(enumParam93):
                        enumParam = enumParam93;
                    case Aspect(enumParam94):
                        enumParam = enumParam94;
                    case BossRushStatueUnlock(enumParam95):
                        enumParam = enumParam95;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            flag2 = item._itemData.commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var maxAmmo: Int = item.getMaxAmmo();
            if (n < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < n) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = n;
                }
            }
            maxAmmo3 = maxAmmo2;
        } else {
            maxAmmo3 = n;
        }
        @:bypassAccessor item.ammo = maxAmmo3;
        HUD.ME.updateAmmo(this.item);
        this.item = null;
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        this._level.fx.pickUpAmmo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        this.retrieve(h);
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.item != null) {
            this.retrieve(this._level.game.hero);
        }
    }

    public override function onTouchGround(): Void {
        if (this.hasGravity) {
            var ang: Float = this.ang;
            while (ang < -3.141592653589793) {
                ang += 6.283185307179586;
            }
            while (ang > 3.141592653589793) {
                ang -= 6.283185307179586;
            }
            var value: Float = 0.0;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            var value2: Float = ang - value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var horiz: Float = ((value2 < 0.0 ? -value2 : value2) <= 1.57 ? 0.0 : 3.14);
            this.dr *= 0.7;
            var bounces: Int = this.bounces;
            var bounces3: Int = bounces;
            this.bounces = bounces - 1;
            if (bounces > 0) {
                this.dx *= 0.4 + Math.random() * 0.29999999999999993;
                this.dy = -this.dy * (0.5 + Math.random() * 0.19999999999999996);
                this.ang = horiz + (0.05 + Math.random() * 0.15000000000000002) * (Std.random(2) * 2 - 1);
            } else {
                this.dy = 0.0;
                this.dr = 0.0;
                this.ang = horiz + Math.random() * 0.05 * (Std.random(2) * 2 - 1);
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1889533952);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        super.destroy();
    }

    public function fallFromEntity(immediateGrab: Null<Bool> = false): Void {
        this.beforeFallFromEntity();
        if (this.hasGravity) {
            return;
        }
        if (this.item.hasTag("AmmoComesBackImmediately")) {
            super.unlock();
        } else {
            if (cast(immediateGrab, Bool)) {
                super.lockFor(0.1 + Math.random() * 0.1);
            } else {
                super.lockFor(1.1 + Math.random() * 0.19999999999999996);
            }
        }
        this.snappedEnt = null;
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        super.cancelVelocities();
        this.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.dy = -(0.7 + Math.random() * 0.20000000000000007);
        this.dr = (0.2 + Math.random() * 0.2) * (Std.random(2) * 2 - 1);
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        if (!this.cd._hasSetF(-1688207360, 0.06 * this.cd.baseFps, false)) {
            this.doCustomFx();
        }
        if (this.magneting) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
            this.ang += 0.3 * super.get_tmod();
            this.spr.alpha = 0.4;
        } else {
            if (this.snappedEnt != null) {
                var snappedEnt4: Entity = this.snappedEnt;
                var snappedEnt2: Entity = this.snappedEnt;
                super.setPosPixel(((snappedEnt4.cx + snappedEnt4.xr) * 24.0 + this.snapOff.ox * this.snappedEnt.dir * this.snapOff.dir), ((snappedEnt2.cy + snappedEnt2.yr) * 24.0 + this.snapOff.oy) + ((this.snappedEnt.affects[8].length > 0 ? this.snappedEnt.hei * 0.35 : 0.0)));
                var movedEnt: Entity = this.snappedEnt;
                if (movedEnt.dx + movedEnt.bdx == 0.0) {
                    var snappedEnt3: Entity = this.snappedEnt;
                    flag = snappedEnt3.dy + snappedEnt3.bdy != 0.0;
                } else {
                    flag = true;
                }
                if (flag && ({
                    var ownerCd: tool.Cooldown = this.cd;
                    var ownerCd2: tool.Cooldown = this.cd;
                    !ownerCd._hasSetF(413138944, (0.1 + Math.random() * 0.1) * ownerCd2.baseFps, false);
                })) {
                    this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
                    this.shakeRotSpd = 0.07;
                }
                this.spr.alpha = this.snappedEnt.sprAlpha;
            }
            if (!this.hasGravity) {
                var from1: Float = this.baseAng;
                var to1: Float = this.ang;
                var from: Float = from1;
                while (from < -3.141592653589793) {
                    from += 6.283185307179586;
                }
                while (from > 3.141592653589793) {
                    from -= 6.283185307179586;
                }
                var to1_2: Float = to1;
                while (to1_2 < -3.141592653589793) {
                    to1_2 += 6.283185307179586;
                }
                while (to1_2 > 3.141592653589793) {
                    to1_2 -= 6.283185307179586;
                }
                var value: Float = from - to1_2;
                while (value < -3.141592653589793) {
                    value += 6.283185307179586;
                }
                while (value > 3.141592653589793) {
                    value -= 6.283185307179586;
                }
                if (value > 0.1) {
                    this.dr += this.shakeRotSpd * super.get_tmod();
                }
                var from2: Float = this.baseAng;
                var to2: Float = this.ang;
                var from3: Float = from2;
                while (from3 < -3.141592653589793) {
                    from3 += 6.283185307179586;
                }
                while (from3 > 3.141592653589793) {
                    from3 -= 6.283185307179586;
                }
                var to2_2: Float = to2;
                while (to2_2 < -3.141592653589793) {
                    to2_2 += 6.283185307179586;
                }
                while (to2_2 > 3.141592653589793) {
                    to2_2 -= 6.283185307179586;
                }
                var value2: Float = from3 - to2_2;
                while (value2 < -3.141592653589793) {
                    value2 += 6.283185307179586;
                }
                while (value2 > 3.141592653589793) {
                    value2 -= 6.283185307179586;
                }
                if (value2 < -0.1) {
                    this.dr -= this.shakeRotSpd * super.get_tmod();
                }
                this.shakeRotSpd *= Math.pow(0.94, super.get_tmod());
                this.dr *= Math.pow(0.93, super.get_tmod());
            }
            this.ang += this.dr * super.get_tmod();
            this.dr *= Math.pow(0.98, super.get_tmod());
        }
        if (this.snappedEnt != null) {
            var snappedEnt5: Entity = this.snappedEnt;
            if (snappedEnt5.life > 0 && !snappedEnt5.destroyed && (Std.is(this.snappedEnt, en.mob.boss.BeholderTtcl) && (cast this.snappedEnt : en.mob.boss.BeholderTtcl)._isInGround || Std.is(this.snappedEnt, en.mob.SewerTtcl) && (cast this.snappedEnt : en.mob.SewerTtcl).isInGround)) {
                this.spr.set_visible(false);
            } else {
                this.spr.set_visible(true);
            }
        }
        var spr3: HSprite = this.spr;
        spr3.rotation = this.ang;
        if (this.snappedEnt != null && this.snapOff.dir != this.snappedEnt.dir) {
            var spr4: HSprite = this.spr;
            spr4.rotation = 3.14 - this.spr.rotation;
        }
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        var snappedEnt3: Entity;
        var flag2: Bool;
        var flag3: Bool;
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var homunculusEnt: en.Homunculus;
        var value5: Float;
        var value6: Float;
        var value7: Float;
        var value8: Float;
        var flag4: Bool;
        super.fixedUpdate();
        if (this.destroyed) {
            return;
        }
        if (this.snappedEnt != null) {
            var snappedEnt2: Entity = this.snappedEnt;
            flag = snappedEnt2.life <= 0 || snappedEnt2.destroyed || !this.cd.fastCheck.exists(958398464);
        } else {
            flag = false;
        }
        if (flag) {
            this.fallFromEntity(null);
        }
        var homunculusEnts: Array<en.Homunculus> = pr.Level.inlineL41(this._level.entitiesByClass, 17969);
        if (this.allowManualRecovery) {
            var e: Entity = null;
            if (this.snappedEnt != null) {
                snappedEnt3 = this.snappedEnt;
                flag2 = snappedEnt3.life > 0 && !snappedEnt3.destroyed;
            } else {
                flag2 = false;
            }
            var flag5: Bool = flag2 && (e == null || this.snappedEnt == e);
            flag3 = !flag5;
        } else {
            flag3 = false;
        }
        if (flag3 && !this.magneting) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            if (!(3.5 >= value)) {
                if (homunculusEnts.length > 0) {
                    homunculusEnt = homunculusEnts[0];
                    if (homunculusEnt == null) {
                        value5 = 99999.0;
                    } else {
                        if (homunculusEnt == null) {
                            value6 = 99999.0;
                        } else {
                            value7 = this.cx + this.xr - (homunculusEnt.cx + homunculusEnt.xr);
                            value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (homunculusEnt.cy + homunculusEnt.yr - 0.020833333333333332 * homunculusEnt.hei);
                            value6 = value7 * value7 + value8 * value8;
                        }
                        value5 = Math.sqrt(value6);
                    }
                    flag4 = value5 <= 3.5;
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = true;
            }
        } else {
            flag4 = false;
        }
        if (flag4) {
            this.allowManualRecovery = false;
            this.onManualPickUp();
            super.unlock();
        }
        this.doCustomUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.Ammo.__eclids;
    }

    public dynamic function onManualPickUp(): Void {
    }

    public dynamic function beforeFallFromEntity(): Void {
    }

    public dynamic function doCustomFx(): Void {
    }

    public dynamic function doCustomUpdate(): Void {
    }
}
