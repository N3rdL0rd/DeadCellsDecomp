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
        var var25: Bool;
        var var27: Int;
        var var1: Null<Int>;
        if (cast(n, Int) < 0) {
            return false;
        }
        var any: Bool = false;
        for (b in (cast pr.Level.inlineL41(e._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (b.snappedEnt != null) {
                bSnappedEnt = b.snappedEnt;
                var25 = bSnappedEnt.life > 0 && !bSnappedEnt.destroyed;
            } else {
                var25 = false;
            }
            if (var25 && (e == null || b.snappedEnt == e)) {
                b.fallFromEntity(immediateGrab);
                var27 = cast(n, Int);
                n = --var27;
                var1 = n;
                any = true;
                if (var27 <= 0) {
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
        var spr2: HSprite = this.spr;
        spr2.rotation = this.ang;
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
            var var35: Int = tries;
            tries--;
            var var13: Bool;
            if (var35 > 0) {
                var var11: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var13 = var11.hasColl(cx2, cy2);
            } else {
                var13 = false;
            }
            if (!var13) {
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
        var var40: Float = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var var41: Float = 0.0;
        while (var41 < -3.141592653589793) {
            var41 += 6.283185307179586;
        }
        while (var41 > 3.141592653589793) {
            var41 -= 6.283185307179586;
        }
        var var48: Float = var40;
        while (var48 < -3.141592653589793) {
            var48 += 6.283185307179586;
        }
        while (var48 > 3.141592653589793) {
            var48 -= 6.283185307179586;
        }
        var var54: Float = var41 - var48;
        while (var54 < -3.141592653589793) {
            var54 += 6.283185307179586;
        }
        while (var54 > 3.141592653589793) {
            var54 -= 6.283185307179586;
        }
        var bDir: Int = ((var54 < 0.0 ? -var54 : var54) <= 1.57 ? 1 : -1);
        var yOffSet: Float = 0.0;
        if (e.hei > 288.0) {
            yOffSet = -e.hei * 0.25;
        }
        if (Std.is(e, en.Mob)) {
            super.setPosPixel((e.cx + e.xr) * 24.0 - bDir * e.radius * (Math.random() * 0.2), (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.radius * (0.2 + Math.random() * 0.3) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5 ? 1 : -1) + yOffSet);
        } else {
            var var120: Float = e.cx + e.xr;
            var var127: Float = Math.random() * 7.0;
            super.setPosPixel(var120 * 24.0 - bDir * (8.0 + var127), (this.cy + this.yr) * 24.0);
        }
        var spr2: HSprite = this.spr;
        var var141: Float = 0.7 + Math.random() * 0.15000000000000002;
        var pivot2: SpritePivot = spr2.pivot;
        pivot2.centerFactorX = var141;
        pivot2.centerFactorY = 0.5;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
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
        var spr2: HSprite = this.spr;
        spr2.set(null, sprId);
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
        var var16: Bool;
        var var14: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var21: Bool;
        var var26: Int;
        var var25: Int;
        if (this.item == null) {
            return;
        }
        var item2: tool.InventItem = this.item;
        var var31: Int = item2.ammo + 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var16 = false;
        } else {
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam72):
                    var14 = enumParam72;
                case Active(enumParam73):
                    var14 = enumParam73;
                case Talisman(enumParam74):
                    var14 = enumParam74;
                case BagItem(enumParam75):
                    var14 = enumParam75;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam76):
                    var14 = enumParam76;
                case PreciousLoot(enumParam77):
                    var14 = enumParam77;
                case Meta(enumParam78):
                    var14 = enumParam78;
                case Perk(enumParam79):
                    var14 = enumParam79;
                case Skin(enumParam80):
                    var14 = enumParam80;
                case Head(enumParam81):
                    var14 = enumParam81;
                case Aspect(enumParam82):
                    var14 = enumParam82;
                case BossRushStatueUnlock(enumParam83):
                    var14 = enumParam83;
            }
            var16 = var14 != null;
        }
        if (var16) {
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind3 = item2.kind;
                switch (kind3) {
                    case Weapon(enumParam84):
                        var14 = enumParam84;
                    case Active(enumParam85):
                        var14 = enumParam85;
                    case Talisman(enumParam86):
                        var14 = enumParam86;
                    case BagItem(enumParam87):
                        var14 = enumParam87;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam88):
                        var14 = enumParam88;
                    case PreciousLoot(enumParam89):
                        var14 = enumParam89;
                    case Meta(enumParam90):
                        var14 = enumParam90;
                    case Perk(enumParam91):
                        var14 = enumParam91;
                    case Skin(enumParam92):
                        var14 = enumParam92;
                    case Head(enumParam93):
                        var14 = enumParam93;
                    case Aspect(enumParam94):
                        var14 = enumParam94;
                    case BossRushStatueUnlock(enumParam95):
                        var14 = enumParam95;
                }
                item2._itemData = dataItem.byId.get(var14);
            }
            var21 = item2._itemData.commonProps.ammo != null;
        } else {
            var21 = false;
        }
        if (var21) {
            var maxAmmo: Int = item2.getMaxAmmo();
            if (var31 < 0) {
                var26 = 0;
            } else {
                if (maxAmmo < var31) {
                    var26 = maxAmmo;
                } else {
                    var26 = var31;
                }
            }
            var25 = var26;
        } else {
            var25 = var31;
        }
        @:bypassAccessor item2.ammo = var25;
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
            var var5: Float = this.ang;
            while (var5 < -3.141592653589793) {
                var5 += 6.283185307179586;
            }
            while (var5 > 3.141592653589793) {
                var5 -= 6.283185307179586;
            }
            var var21: Float = 0.0;
            while (var21 < -3.141592653589793) {
                var21 += 6.283185307179586;
            }
            while (var21 > 3.141592653589793) {
                var21 -= 6.283185307179586;
            }
            var var27: Float = var5 - var21;
            while (var27 < -3.141592653589793) {
                var27 += 6.283185307179586;
            }
            while (var27 > 3.141592653589793) {
                var27 -= 6.283185307179586;
            }
            var horiz: Float = ((var27 < 0.0 ? -var27 : var27) <= 1.57 ? 0.0 : 3.14);
            this.dr *= 0.7;
            var bounces2: Int = this.bounces;
            var var13: Int = bounces2;
            this.bounces = bounces2 - 1;
            if (bounces2 > 0) {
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
        var var28: Bool;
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
                    var28 = snappedEnt3.dy + snappedEnt3.bdy != 0.0;
                } else {
                    var28 = true;
                }
                if (var28 && ({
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
                var var182: Float = from1;
                while (var182 < -3.141592653589793) {
                    var182 += 6.283185307179586;
                }
                while (var182 > 3.141592653589793) {
                    var182 -= 6.283185307179586;
                }
                var var189: Float = to1;
                while (var189 < -3.141592653589793) {
                    var189 += 6.283185307179586;
                }
                while (var189 > 3.141592653589793) {
                    var189 -= 6.283185307179586;
                }
                var var195: Float = var182 - var189;
                while (var195 < -3.141592653589793) {
                    var195 += 6.283185307179586;
                }
                while (var195 > 3.141592653589793) {
                    var195 -= 6.283185307179586;
                }
                if (var195 > 0.1) {
                    this.dr += this.shakeRotSpd * super.get_tmod();
                }
                var from2: Float = this.baseAng;
                var to2: Float = this.ang;
                var var208: Float = from2;
                while (var208 < -3.141592653589793) {
                    var208 += 6.283185307179586;
                }
                while (var208 > 3.141592653589793) {
                    var208 -= 6.283185307179586;
                }
                var var214: Float = to2;
                while (var214 < -3.141592653589793) {
                    var214 += 6.283185307179586;
                }
                while (var214 > 3.141592653589793) {
                    var214 -= 6.283185307179586;
                }
                var var220: Float = var208 - var214;
                while (var220 < -3.141592653589793) {
                    var220 += 6.283185307179586;
                }
                while (var220 > 3.141592653589793) {
                    var220 -= 6.283185307179586;
                }
                if (var220 < -0.1) {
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
        var var33: Bool;
        var snappedEnt3: Entity;
        var var41: Bool;
        var var44: Bool;
        var var18: Float;
        var var48: Float;
        var var55: Float;
        var var68: Float;
        var var26: en.Homunculus;
        var var80: Float;
        var var82: Float;
        var var92: Float;
        var var106: Float;
        var var112: Bool;
        super.fixedUpdate();
        if (this.destroyed) {
            return;
        }
        if (this.snappedEnt != null) {
            var snappedEnt2: Entity = this.snappedEnt;
            var33 = snappedEnt2.life <= 0 || snappedEnt2.destroyed || !this.cd.fastCheck.exists(958398464);
        } else {
            var33 = false;
        }
        if (var33) {
            this.fallFromEntity(null);
        }
        var homunculusEnts: Array<en.Homunculus> = pr.Level.inlineL41(this._level.entitiesByClass, 17969);
        if (this.allowManualRecovery) {
            var e: Entity = null;
            if (this.snappedEnt != null) {
                snappedEnt3 = this.snappedEnt;
                var41 = snappedEnt3.life > 0 && !snappedEnt3.destroyed;
            } else {
                var41 = false;
            }
            var var15: Bool = var41 && (e == null || this.snappedEnt == e);
            var44 = !var15;
        } else {
            var44 = false;
        }
        if (var44 && !this.magneting) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var18 = 99999.0;
            } else {
                if (gameHero == null) {
                    var48 = 99999.0;
                } else {
                    var55 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var68 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var48 = var55 * var55 + var68 * var68;
                }
                var18 = Math.sqrt(var48);
            }
            if (!(3.5 >= var18)) {
                if (homunculusEnts.length > 0) {
                    var26 = homunculusEnts[0];
                    if (var26 == null) {
                        var80 = 99999.0;
                    } else {
                        if (var26 == null) {
                            var82 = 99999.0;
                        } else {
                            var92 = this.cx + this.xr - (var26.cx + var26.xr);
                            var106 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var26.cy + var26.yr - 0.020833333333333332 * var26.hei);
                            var82 = var92 * var92 + var106 * var106;
                        }
                        var80 = Math.sqrt(var82);
                    }
                    var112 = var80 <= 3.5;
                } else {
                    var112 = false;
                }
            } else {
                var112 = true;
            }
        } else {
            var112 = false;
        }
        if (var112) {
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
