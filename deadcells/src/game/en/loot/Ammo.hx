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
    public static var __eclids: Array<Int> = [60619, 35645, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.Ammo);

    public var item: tool.InventItem;
    public var dr: Float;
    public var ang: Float;
    public var shakeRotSpd: Float;
    public var baseAng: Float;
    public var bounces: Int;
    public var snappedEnt: Entity;
    public var snapOff: { var dir: Int; var ox: Float; var oy: Float; };
    public var allowManualRecovery: Bool;
    public var stuckInWall: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, team: tool.Team) {
        this.stuckInWall = false;
        this.allowManualRecovery = false;
        this.shakeRotSpd = 0.07;
        this.ang = 0.0;
        this.dr = 0.0;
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
        this.floating = false;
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

    public static function countOnEntity(e: Entity): Int {
        var n: Int = 0;
        for (b in (cast pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (b.snappedEnt == e) {
                n++;
            }
        }
        return n;
    }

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
                var1 = var27 - 1;
                any = true;
                if (cast(var1, Int) <= 0) {
                    break;
                }
            }
        }
        return any;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "tinyArrow", 0.5, 0.5, Const.DP_ROOM_FRONT, null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.ang;
    }

    public override function startMagnet(e: Entity): Void {
        super.startMagnet(e);
        this.dx *= -1.0;
    }

    public function stickInWall(b: en.Bullet): Void {
        var var11: LevelMap;
        var var13: Bool;
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        super.disableAllPhysics();
        super.cancelVelocities();
        var a: Float = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var tries: Int = 72;
        while (true) {
            var var35: Int = tries;
            tries--;
            if (var35 > 0) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var13 = cx2 < 0 || cx2 >= var11.wid || cy2 < 0 || cy2 >= var11.hei || var11.collisions[cx2 + cy2 * var11.wid] & 1 != 0;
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
        var cdInst: tool.Cooldown.CdInst;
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
        var var163: Float = Math.ffloor((cast 12) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(958398464);
        if (get2 == null || var163 >= get2.frames || !false) {
            if (var163 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var163;
                } else {
                    cdInst = new tool.Cooldown.CdInst(958398464, var163);
                    cd2.fastCheck.set(958398464, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var pivot2: SpritePivot;
        var var51: LibGroup;
        var var53: LibGroup;
        var var56: FrameData;
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (sprId == null) {
                spr2.groupName = null;
                spr2.group = null;
                spr2.frameData = null;
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (sprId != null && sprId != spr2.groupName) {
            spr2.groupName = sprId;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var51 = lib3.currentGroup;
            } else {
                var51 = lib3.groups.get(groupName2);
            }
            spr2.group = var51;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var53 = lib2.currentGroup;
            } else {
                var53 = lib2.groups.get(groupName3);
            }
            if (var53 == null) {
                var56 = null;
            } else {
                var56 = var53.frames[0];
            }
            spr2.frameData = var56;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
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
        var var14: String = "";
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
        item2.ammo = var25;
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
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1889533952);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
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
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var snappedEnt4: Entity;
        var snappedEnt2: Entity;
        var var97: Float;
        var var106: Float;
        var var116: Float;
        var snappedEnt3: Entity;
        var var28: Bool;
        var cd3: tool.Cooldown;
        var var134: Float;
        var var30: Bool;
        var var142: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var162: Bool;
        var ang2: Float;
        var var182: Float;
        var var189: Float;
        var var195: Float;
        var ang3: Float;
        var var208: Float;
        var var214: Float;
        var var220: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.posChanged = true;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        var cd2: tool.Cooldown = this.cd;
        var var48: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1688207360)) {
            var12 = true;
        } else {
            var var53: Float = Math.ffloor(var48 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1688207360);
            if (get2 == null || var53 >= get2.frames || !false) {
                if (var53 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var53;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1688207360, var53);
                        cd2.fastCheck.set(-1688207360, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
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
                snappedEnt4 = this.snappedEnt;
                snappedEnt2 = this.snappedEnt;
                var97 = (snappedEnt4.cx + snappedEnt4.xr) * 24.0 + this.snapOff.ox * this.snappedEnt.dir * this.snapOff.dir;
                var106 = (snappedEnt2.cy + snappedEnt2.yr) * 24.0 + this.snapOff.oy;
                if (this.snappedEnt.affects[8].length > 0) {
                    var116 = this.snappedEnt.hei * 0.35;
                } else {
                    var116 = 0.0;
                }
                super.setPosPixel(var97, var106 + var116);
                if (this.snappedEnt.dx + this.snappedEnt.bdx == 0.0) {
                    snappedEnt3 = this.snappedEnt;
                    var28 = snappedEnt3.dy + snappedEnt3.bdy != 0.0;
                } else {
                    var28 = true;
                }
                if (var28) {
                    cd3 = this.cd;
                    var134 = (0.1 + Math.random() * 0.1) * this.cd.baseFps;
                    if (cd3.fastCheck.exists(413138944)) {
                        var30 = true;
                    } else {
                        var142 = Math.ffloor(var134 * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(413138944);
                        if (get3 == null || var142 >= get3.frames || !false) {
                            if (var142 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var142;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(413138944, var142);
                                    cd3.fastCheck.set(413138944, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        var30 = false;
                    }
                    var162 = !var30;
                } else {
                    var162 = false;
                }
                if (var162) {
                    this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
                    this.shakeRotSpd = 0.07;
                }
                this.spr.alpha = this.snappedEnt.sprAlpha;
            }
            if (!this.hasGravity) {
                ang2 = this.ang;
                var182 = this.baseAng;
                while (var182 < -3.141592653589793) {
                    var182 += 6.283185307179586;
                }
                while (var182 > 3.141592653589793) {
                    var182 -= 6.283185307179586;
                }
                var189 = ang2;
                while (var189 < -3.141592653589793) {
                    var189 += 6.283185307179586;
                }
                while (var189 > 3.141592653589793) {
                    var189 -= 6.283185307179586;
                }
                var195 = var182 - var189;
                while (var195 < -3.141592653589793) {
                    var195 += 6.283185307179586;
                }
                while (var195 > 3.141592653589793) {
                    var195 -= 6.283185307179586;
                }
                if (var195 > 0.1) {
                    this.dr += this.shakeRotSpd * super.get_tmod();
                }
                ang3 = this.ang;
                var208 = this.baseAng;
                while (var208 < -3.141592653589793) {
                    var208 += 6.283185307179586;
                }
                while (var208 > 3.141592653589793) {
                    var208 -= 6.283185307179586;
                }
                var214 = ang3;
                while (var214 < -3.141592653589793) {
                    var214 += 6.283185307179586;
                }
                while (var214 > 3.141592653589793) {
                    var214 -= 6.283185307179586;
                }
                var220 = var208 - var214;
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
        spr3.posChanged = true;
        spr3.rotation = this.ang;
        if (this.snappedEnt != null && this.snapOff.dir != this.snappedEnt.dir) {
            var spr4: HSprite = this.spr;
            spr4.posChanged = true;
            var sprRotation: Float = this.spr.rotation;
            spr4.rotation = 3.14 - sprRotation;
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
            if (this.snappedEnt != null) {
                snappedEnt3 = this.snappedEnt;
                var41 = snappedEnt3.life > 0 && !snappedEnt3.destroyed;
            } else {
                var41 = false;
            }
            var var15: Bool = var41 && (null == null || this.snappedEnt == null);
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

    public override function getCLID(): Int {
        return en.loot.Ammo.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out10: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out11: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out12: haxe.io.BytesBuffer;
        var out13: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out14: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out15: haxe.io.BytesBuffer;
        var bytesAlignBuffer5: hl.Bytes;
        var bytesAlignBuffer6: hl.Bytes;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var dr2: Float = this.dr;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), dr2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dr2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var ang2: Float = this.ang;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), ang2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ang2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var shakeRotSpd2: Float = this.shakeRotSpd;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), shakeRotSpd2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, shakeRotSpd2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var baseAng2: Float = this.baseAng;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), baseAng2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, baseAng2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var bounces2: Int = this.bounces;
        if (bounces2 >= 0 && bounces2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out6.b);
            var pos2: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos2 + 1;
            b2[pos2] = bounces2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out7.b);
            var pos3: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos3 + 1;
            b3[pos3] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), bounces2);
            @:privateAccess out8.pos += 4;
        }
        __ctx.addKnownRef(this.snappedEnt);
        var v: { var dir: Int; var ox: Float; var oy: Float; } = this.snapOff;
        if (v == null) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out9.b);
            var pos4: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var fbits: Int = 0;
            var var159: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b5 = (@:privateAccess out10.b);
                pos5 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos5 + 1;
                b5[pos5] = var159;
            } else {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b6 = (@:privateAccess out11.b);
                pos6 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos6 + 1;
                b6[pos6] = 128;
                out12 = __ctx.out;
                if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                    (@:privateAccess out12.__expand(0));
                }
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), var159);
                @:privateAccess out12.pos += 4;
            }
            var vDir: Int = v.dir;
            if (vDir >= 0 && vDir < 128) {
                out13 = __ctx.out;
                if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                    (@:privateAccess out13.__expand(0));
                }
                b7 = (@:privateAccess out13.b);
                pos7 = (@:privateAccess out13.pos);
                @:privateAccess out13.pos = pos7 + 1;
                b7[pos7] = vDir;
            } else {
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b8 = (@:privateAccess out14.b);
                pos8 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos8 + 1;
                b8[pos8] = 128;
                out15 = __ctx.out;
                if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
                    (@:privateAccess out15.__expand(0));
                }
                (@:privateAccess out15.b).setI32((@:privateAccess out15.pos), vDir);
                @:privateAccess out15.pos += 4;
            }
            var vOx: Float = v.ox;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            if ((@:privateAccess out16.pos) & 3 == 0) {
                (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), vOx);
            } else {
                bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer5.setF32(0, vOx);
                ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out16.pos += 4;
            var vOy: Float = v.oy;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            if ((@:privateAccess out17.pos) & 3 == 0) {
                (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), vOy);
            } else {
                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer6.setF32(0, vOy);
                ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out17.pos += 4;
        }
        var var274: Int = (this.allowManualRecovery ? 1 : 0);
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
            (@:privateAccess out18.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out18.b);
        var pos9: Int = (@:privateAccess out18.pos);
        @:privateAccess out18.pos = pos9 + 1;
        b9[pos9] = var274;
        var var284: Int = (this.stuckInWall ? 1 : 0);
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
            (@:privateAccess out19.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out19.b);
        var pos10: Int = (@:privateAccess out19.pos);
        @:privateAccess out19.pos = pos10 + 1;
        b10[pos10] = var284;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("dr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("shakeRotSpd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("baseAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bounces");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("snappedEnt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("snapOff");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var7[0] = cast { name: "dir", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[1] = cast { name: "ox", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "oy", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("allowManualRecovery");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("stuckInWall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.loot.Ammo.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.dr = 0.0;
        this.ang = 0.0;
        this.shakeRotSpd = 0.07;
        this.allowManualRecovery = false;
        this.stuckInWall = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dr = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shakeRotSpd = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseAng = float4;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var46: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var48: Int = input2.get(inPos2);
        if (var48 == 128) {
            var48 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bounces = var48;
        this.snappedEnt = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var59: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var61: Int = input3.get(inPos3);
        if (var61 == 128) {
            var61 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var61;
        if (var61 == 0) {
            this.snapOff = null;
        } else {
            fbits--;
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            var var70: Int = inPos4;
            __ctx.inPos = inPos4 + 1;
            var dir: Int = input4.get(inPos4);
            if (dir == 128) {
                dir = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var ox: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var oy: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.snapOff = { dir: dir, ox: ox, oy: oy };
        }
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.allowManualRecovery = input5.get(inPos5) != 0;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.stuckInWall = input6.get(inPos6) != 0;
    }

    public dynamic function doCustomUpdate(): Void {
    }

    public dynamic function doCustomFx(): Void {
    }

    public dynamic function beforeFallFromEntity(): Void {
    }

    public dynamic function onManualPickUp(): Void {
    }
}
