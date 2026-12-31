// This file has been completely decompiled.
package en;

import level.LevelAudio.Event;
import level.LevelMap;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var enumParam: String;
        super(from._level, 0, 0);
        this.item = i;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam162):
                    enumParam = enumParam162;
                case Active(enumParam163):
                    enumParam = enumParam163;
                case Talisman(enumParam164):
                    enumParam = enumParam164;
                case BagItem(enumParam165):
                    enumParam = enumParam165;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam166):
                    enumParam = enumParam166;
                case PreciousLoot(enumParam167):
                    enumParam = enumParam167;
                case Meta(enumParam168):
                    enumParam = enumParam168;
                case Perk(enumParam169):
                    enumParam = enumParam169;
                case Skin(enumParam170):
                    enumParam = enumParam170;
                case Head(enumParam171):
                    enumParam = enumParam171;
                case Aspect(enumParam172):
                    enumParam = enumParam172;
                case BossRushStatueUnlock(enumParam173):
                    enumParam = enumParam173;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        this.inf = (cast i._itemData);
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
        cd2._setF(1400897536, cast(this.inf.props.duration, Float) * this.cd.baseFps, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_boomerang_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.4, null, null);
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
            spr2.set(null, (Main.ME != null && Main.ME.options.noBlood == false && this.cd.fastCheck.exists(1000341504) ? "boomerangBloodPower" : "boomerangPower"));
        } else {
            var spr3: HSprite = this.spr;
            spr3.set(null, (Main.ME != null && Main.ME.options.noBlood == false && this.cd.fastCheck.exists(1000341504) ? "boomerangBlood" : "boomerang"));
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
        if (this.cd.fastCheck.exists(956301312 | (e.__uid & 2097151)) || !e._targetable || !super.isOpponent(e)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var n: Int = -1681915904 | (e.__uid & 2097151);
        var value: Float = cast(this.inf.props.tick, Float) * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(n)) {
            flag = true;
        } else {
            cd2._setF(n, value, false);
            flag = false;
        }
        if (!flag && this.onTouchTarget(e)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1000341504, 99999.0 * this.cd.baseFps, false);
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
        var flag2: Bool;
        var flag3: Bool;
        var kind2: tool.InventItemKind;
        var enumParam: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var flag4: Bool;
        var maxAmmo: Int;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1358954496)) {
            flag = true;
        } else {
            cd2._setF(1358954496, value, false);
            flag = false;
        }
        if (!flag && this.parent != null) {
            var parent: Entity = this.parent;
            flag2 = parent.life > 0 && !parent.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var item: tool.InventItem = this.item;
            var n: Int = item.ammo + 1;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                kind2 = item.kind;
                switch (kind2) {
                    case Weapon(enumParam129):
                        enumParam = enumParam129;
                    case Active(enumParam130):
                        enumParam = enumParam130;
                    case Talisman(enumParam131):
                        enumParam = enumParam131;
                    case BagItem(enumParam132):
                        enumParam = enumParam132;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam133):
                        enumParam = enumParam133;
                    case PreciousLoot(enumParam134):
                        enumParam = enumParam134;
                    case Meta(enumParam135):
                        enumParam = enumParam135;
                    case Perk(enumParam136):
                        enumParam = enumParam136;
                    case Skin(enumParam137):
                        enumParam = enumParam137;
                    case Head(enumParam138):
                        enumParam = enumParam138;
                    case Aspect(enumParam139):
                        enumParam = enumParam139;
                    case BossRushStatueUnlock(enumParam140):
                        enumParam = enumParam140;
                }
                flag3 = enumParam != null;
            }
            if (flag3) {
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind3 = item.kind;
                    switch (kind3) {
                        case Weapon(enumParam141):
                            enumParam = enumParam141;
                        case Active(enumParam142):
                            enumParam = enumParam142;
                        case Talisman(enumParam143):
                            enumParam = enumParam143;
                        case BagItem(enumParam144):
                            enumParam = enumParam144;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam145):
                            enumParam = enumParam145;
                        case PreciousLoot(enumParam146):
                            enumParam = enumParam146;
                        case Meta(enumParam147):
                            enumParam = enumParam147;
                        case Perk(enumParam148):
                            enumParam = enumParam148;
                        case Skin(enumParam149):
                            enumParam = enumParam149;
                        case Head(enumParam150):
                            enumParam = enumParam150;
                        case Aspect(enumParam151):
                            enumParam = enumParam151;
                        case BossRushStatueUnlock(enumParam152):
                            enumParam = enumParam152;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                flag4 = item._itemData.commonProps.ammo != null;
            } else {
                flag4 = false;
            }
            if (flag4) {
                maxAmmo = item.getMaxAmmo();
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
        }
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.3, 9742526);
        super.destroy();
    }

    public function comeBack(causedByObstacle: Bool): Void {
        if (causedByObstacle && !this.cd._hasSetF(1518338048, 99999.0 * this.cd.baseFps, false)) {
            this._level.fx.boomerangSparks(this, 16762368);
            this.onObstacle();
            this.dx = 0.0;
            this._level.fx.sparkBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 8106444);
            this.ang += 3.14 + (0.05 + Math.random() * 0.05) * (Std.random(2) * 2 - 1);
        }
        if (!this.comingBack) {
            this.comingBack = true;
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1520435200, 0.23 * this.cd.baseFps, false);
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
        if (!this.cd._hasSetF(-1679818752, 0.03 * this.cd.baseFps, false)) {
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
            var value: Float = (parent4 == null ? 0.0 : Math.atan2((parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parent4.cx + parent4.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var ang2: Float = this.ang;
            var value2: Float = value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var ang: Float = ang2;
            while (ang < -3.141592653589793) {
                ang += 6.283185307179586;
            }
            while (ang > 3.141592653589793) {
                ang -= 6.283185307179586;
            }
            var value3: Float = value2 - ang;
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
            var value4: Float = (parent2 == null ? 0.0 : Math.atan2((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parent2.cx + parent2.xr) * 24.0 - (this.cx + this.xr) * 24.0));
            var ang4: Float = this.ang;
            var value5: Float = value4;
            while (value5 < -3.141592653589793) {
                value5 += 6.283185307179586;
            }
            while (value5 > 3.141592653589793) {
                value5 -= 6.283185307179586;
            }
            var ang3: Float = ang4;
            while (ang3 < -3.141592653589793) {
                ang3 += 6.283185307179586;
            }
            while (ang3 > 3.141592653589793) {
                ang3 -= 6.283185307179586;
            }
            var value6: Float = value5 - ang3;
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
            var value7: Float = (this.cx + this.xr) * 24.0;
            var value8: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((value7 - x2) * (value7 - x2) + (value8 - y2) * (value8 - y2)) / 24.0 >= this.maxDistCase) {
                this.comeBack(false);
            }
        }
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n: Int = this.cx + this.dir;
        var cy2: Int = this.cy;
        var flag2: Bool;
        if (levelMap.hasColl(n, cy2)) {
            var dx2: Float = this.dx;
            flag2 = (dx2 > 0.0 ? 1 : (dx2 < 0.0 ? -1 : 0)) == this.dir;
        } else {
            flag2 = false;
        }
        if ((flag2 && (this.dir == -1 && this.xr <= 0.6 || this.dir == 1 && this.xr >= 0.4)) && !this.cd._hasSetF(-1677721600, 99999.0 * this.cd.baseFps, false)) {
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
        if (flag3 && !this.cd._hasSetF(-1677721600, 99999.0 * this.cd.baseFps, false)) {
            this.comeBack(true);
        }
        this.dx += Math.cos(this.ang) * cast(this.inf.props.speed, Float) * (this.cd.fastCheck.exists(127926272) ? 0.5 : 1.0);
        this.dy += Math.sin(this.ang) * cast(this.inf.props.speed, Float) * (this.cd.fastCheck.exists(127926272) ? 0.5 : 1.0);
        super.fixedUpdate();
        if (!this.destroyed) {
            this.onFixedUpdate();
        }
        var flag4: Bool;
        if (this.comingBack) {
            var parent5: Entity = this.parent;
            var value9: Float;
            if (parent5 == null) {
                value9 = 99999.0;
            } else {
                var value10: Float;
                if (parent5 == null) {
                    value10 = 99999.0;
                } else {
                    var value11: Float;
                    value11 = this.cx + this.xr - (parent5.cx + parent5.xr);
                    var value12: Float;
                    value12 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei);
                    value10 = value11 * value11 + value12 * value12;
                }
                value9 = Math.sqrt(value10);
            }
            flag4 = value9 <= 0.6;
        } else {
            flag4 = false;
        }
        if (flag4) {
            this.retrieve();
        } else {
            if (!this.cd.fastCheck.exists(1400897536)) {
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
