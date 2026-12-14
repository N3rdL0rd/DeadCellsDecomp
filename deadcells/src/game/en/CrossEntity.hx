// This file has been completely decompiled.
package en;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.Weapon;
class CrossFake extends HSprite {
    public var parentCross: en.CrossEntity;
    public var dx: Float;
    public var dr: Float;
    public var counter: Int;
    public var oldX: Float;
    public var nextX: Float;
    public var killPos: Float;
    public var isReturning: Bool;
    public var baseAlpha: Float;
    public var active: Bool;

    public function new() {
        super(Assets.gameElements, "crossAvrilFlat", 0, null);
        super.set_visible(false);
        var pivot2: SpritePivot = this.pivot;
        pivot2.centerFactorX = 0.5;
        pivot2.centerFactorY = 0.5;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
    }

    public function init(parentCross: en.CrossEntity, posX: Float, posY: Float, dx: Float, dr: Float, alpha: Float): Void {
        this.parentCross = parentCross;
        this.posChanged = true;
        this.x = posX;
        this.oldX = posX;
        this.nextX = posX;
        this.posChanged = true;
        this.y = posY;
        this.dx = dx * 24.0;
        this.dr = dr;
        this.alpha = alpha;
        this.baseAlpha = alpha;
        this.counter = -1;
        this.isReturning = false;
        this.killPos = -1.0;
        this.active = false;
    }

    public function isActive(): Bool {
        return this.active;
    }

    public function activate(angle: Float): Void {
        this.active = true;
        super.set_visible(true);
        this.posChanged = true;
        this.rotation = angle;
    }

    public function fadeOut(killPos: Float): Void {
        this.killPos = killPos;
    }

    public function free(): Void {
        super.set_visible(false);
        this.active = false;
    }

    public function fixedUpdate(): Void {
        this.counter++;
        this.oldX = this.nextX;
        if (this.parentCross.get_currentRegisterLength() > 0) {
            var index: Int = this.counter - this.parentCross.registerBeginCounter - 1;
            if (index >= 0 && index < this.parentCross.get_currentRegisterLength()) {
                this.nextX = this.parentCross.registeredPos[index];
                return;
            }
            if (index >= this.parentCross.get_currentRegisterLength() && !this.isReturning) {
                this.dx *= -1.0;
                this.isReturning = true;
            }
        }
        this.nextX += this.dx;
        if (this.killPos > -1.0 && this.killPos * -this.parentCross.initDir < this.nextX * -this.parentCross.initDir) {
            this.free();
        }
    }

    public function postUpdate(tmod: Float): Void {
        var r: Float = this.parentCross._level.accu * 0.5;
        var oldX2: Float = this.oldX;
        this.posChanged = true;
        this.x = (this.nextX - oldX2) * r + oldX2;
        if (this.parentCross.stayBeginCounter > 0 && this.counter >= this.parentCross.stayBeginCounter && (this.parentCross.returnBeginCounter < 0 || this.counter < this.parentCross.returnBeginCounter)) {
            this.alpha -= 0.05 * tmod;
            if (this.alpha < 0.0) {
                this.alpha = 0.0;
            }
        } else {
            if (this.alpha < this.baseAlpha) {
                this.alpha += 0.05 * tmod;
                if (this.baseAlpha < this.alpha) {
                    this.alpha = this.baseAlpha;
                }
            }
        }
        var mul: Int = 1;
        if (this.parentCross.cd != null && this.parentCross.cd.fastCheck.exists(1361051648)) {
            mul = 2;
        }
        this.posChanged = true;
        this.rotation += this.dr * tmod * mul;
    }
}

class CrossEntity extends Entity {
    public static var NB_ONION: Int = 4;
    public static var DELAY_COUNTER: Int = 1;
    public static var __clid: Int = hxbit.Serializer.registerClass(en.CrossEntity);
    public static var __eclids: Array<Int> = [57501, 38538];

    public var weapon: tool.weap.Cross;
    public var item: tool.InventItem;
    public var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var isReturning: Bool;
    public var targetX: Float;
    public var counter: Int;
    public var registerBeginCounter: Int;
    public var stayBeginCounter: Int;
    public var returnBeginCounter: Int;
    public var attackData: tool.atk.AttackData;
    public var initDir: Int;
    public var active: Bool;
    public var registering: Bool;
    public var registeredPos: Array<Float>;
    public var fakeCrosses: Array<en.CrossEntity.CrossFake>;

    public function new(from: Entity, w: tool.weap.Cross, item: tool.InventItem, shootX: Float, shootY: Float, shootDir: Int) {
        var var19: String = "";
        var var29: tool.atk.AttackData;
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        this.item = item;
        this.radius = 18.0;
        this.hei = 36.0;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam122):
                    var19 = enumParam122;
                case Active(enumParam123):
                    var19 = enumParam123;
                case Talisman(enumParam124):
                    var19 = enumParam124;
                case BagItem(enumParam125):
                    var19 = enumParam125;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam126):
                    var19 = enumParam126;
                case PreciousLoot(enumParam127):
                    var19 = enumParam127;
                case Meta(enumParam128):
                    var19 = enumParam128;
                case Perk(enumParam129):
                    var19 = enumParam129;
                case Skin(enumParam130):
                    var19 = enumParam130;
                case Head(enumParam131):
                    var19 = enumParam131;
                case Aspect(enumParam132):
                    var19 = enumParam132;
                case BossRushStatueUnlock(enumParam133):
                    var19 = enumParam133;
            }
            item._itemData = dataItem.byId.get(var19);
        }
        this.infos = item._itemData;
        super.setPosPixel(shootX, shootY);
        this.initDir = shootDir;
        var var57: Int = (shootDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var57) {
            this.onDirChange(var57);
        }
        this.dir = var57;
        this.isReturning = false;
        this.targetX = this.cx + this.xr + cast(this.infos.props.range, Float) * this.dir;
        this.dx = cast(this.infos.props.speed, Float) * this.dir;
        this.frict = 1.0;
        this.hasGravity = false;
        if (this.weapon != null) {
            var29 = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        } else {
            var29 = tool.atk.AttackUtils.createFromHeroItem(from, item, this.infos.props.dps);
        }
        this.attackData = var29;
        this.attackData.carrier = this;
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                super.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
        var var98: Int = en.CrossEntity.NB_ONION;
        var var101: Array<en.CrossEntity.CrossFake> = ([] : Array<en.CrossEntity.CrossFake>);
        if (var98 > 0) {
            var101[var98 - 1] = cast null;
        }
        this.fakeCrosses = var101;
        this.registering = false;
        this.registeredPos = cast hl.types.ArrayBase.allocF64(new hl.Bytes(0), 0);
        this.counter = -en.CrossEntity.DELAY_COUNTER * 2;
        this.registerBeginCounter = -1;
        this.stayBeginCounter = -1;
        this.returnBeginCounter = -1;
        this.active = true;
        this.ignoreSlopes = true;
    }

    public function get_currentRegisterLength(): Int {
        return this.registeredPos.length;
    }

    public function initFakeCross(i: Int): Void {
        var color: Int;
        var fakeCross: en.CrossEntity.CrossFake = new en.CrossEntity.CrossFake();
        this.parent._level.scroller.addChildAt(fakeCross, Const.DP_ROOM_BACK_FX);
        fakeCross.init(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx, cast(this.infos.props.speed2, Float), cast(this.infos.props.power[i], Float));
        var propsColor: Null<Int> = this.infos.props.color;
        var propsColor2: Null<Int> = this.infos.props.color2;
        var var64: Float = i / en.CrossEntity.NB_ONION;
        var var65: Int = Type.enumIndex(Type.typeof(propsColor));
        switch (var65) {
            case 1:
                var var66: Int = cast(propsColor, Int);
                var var24: Int = cast(propsColor2, Int);
                var var67: Float = var66 >>> 16;
                var var73: Float = var67 + ((var24 >>> 16) - var67) * var64;
                var var78: Float = var66 >>> 8 & 255;
                var var85: Float = var78 + ((var24 >>> 8 & 255) - var78) * var64;
                var var88: Float = var66 & 255;
                var var28: Float = var88 + ((var24 & 255) - var88) * var64;
                color = Std.int((var73 > 0.0 ? var73 + 0.5 : (var73 < 0.0 ? var73 - 0.5 : 0.0))) << 16 | Std.int((var85 > 0.0 ? var85 + 0.5 : (var85 < 0.0 ? var85 - 0.5 : 0.0))) << 8 | Std.int((var28 > 0.0 ? var28 + 0.5 : (var28 < 0.0 ? var28 - 0.5 : 0.0)));
            case 4:
                var var33: { var b: Int; var g: Int; var r: Int; } = cast propsColor;
                var var34: { var b: Int; var g: Int; var r: Int; } = cast propsColor2;
                var var114: Float = (var64 < 0.0 ? 0.0 : (var64 > 1.0 ? 1.0 : var64));
                var var116: Float = var114;
                var var125: Int = Std.int(var33.r + (var34.r - var33.r) * var114);
                var var134: Int = Std.int(var33.g + (var34.g - var33.g) * var114);
                color = cast({ r: var125, g: var134, b: Std.int(var33.b + (var34.b - var33.b) * var114) }, Int);
            default:
                throw "error";
        }
        var fakeCrossColor: h3d.Vector = fakeCross.color;
        var var145: Null<Float> = 1.0;
        if (var145 == null) {
            var145 = 1.0;
        }
        var var153: Int = Std.int(cast(var145, Float) * 255.0) << 24 | color;
        fakeCrossColor.x = (var153 >> 16 & 255) / 255.0;
        fakeCrossColor.y = (var153 >> 8 & 255) / 255.0;
        fakeCrossColor.z = (var153 & 255) / 255.0;
        fakeCrossColor.w = (var153 >>> 24) / 255.0;
        this.fakeCrosses[i] = fakeCross;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "crossAvril", 0.5, 0.5, Const.DP_ROOM_MAIN_FX, null, null, null);
        super.set_easeSpritePos(true);
        var var20: Int = 0;
        while (var20 < en.CrossEntity.NB_ONION) {
            var i: Int = var20;
            var20++;
            this.initFakeCross(i);
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function onOutOfGameChange(): Void {
        this.retrieve();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        this.retrieve();
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (!this.isReturning) {
            this.beginStay();
        } else {
            this.retrieve();
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        switch (k) {
            case "lifeTime":
                this.retrieve();
            case "stay":
                this.beginReturn();
        }
    }

    public function inAccelerationRegion(): Bool {
        return (this.targetX - cast(this.infos.props.distance, Float) * this.initDir) * this.initDir < (this.cx + this.xr) * this.initDir && (this.cx + this.xr) * this.initDir < this.targetX * this.initDir;
    }

    public function accelerate(): Void {
        this.beginRegistering();
        var t: Float = this.initDir * (this.cx + this.xr - (this.targetX - cast(this.infos.props.distance, Float) * this.initDir)) / cast(this.infos.props.distance, Float);
        if (t < 0.0) {
            t = 0.0;
        } else {
            if (t > 1.0) {
                t = 1.0;
            }
        }
        var propsSpeed: Float = cast(this.infos.props.speed, Float);
        this.dx = (propsSpeed + (0.05 - propsSpeed) * (t * t)) * this.dir;
    }

    public override function fixedUpdate(): Void {
        var var39: Int;
        var i: Int;
        super.fixedUpdate();
        this.counter++;
        if (this.active) {
            if (!this.cd.fastCheck.exists(1361051648)) {
                if (this.inAccelerationRegion()) {
                    this.accelerate();
                } else {
                    if (!this.isReturning) {
                        if ((this.cx + this.xr) * this.dir >= this.targetX * this.dir) {
                            this.beginStay();
                        }
                    } else {
                        this.registering = false;
                    }
                }
            }
            if (this.counter < en.CrossEntity.DELAY_COUNTER * en.CrossEntity.NB_ONION) {
                var39 = 0;
                while (var39 < en.CrossEntity.NB_ONION) {
                    i = var39;
                    var39++;
                    if (this.counter == en.CrossEntity.DELAY_COUNTER * i) {
                        this.fakeCrosses[i].activate(this.spr.rotation + Math.PI * 0.25 * (i + 1));
                    }
                }
            }
            if (this.registering) {
                if (this.registerBeginCounter < 0) {
                    this.registerBeginCounter = this.counter;
                }
                this.registeredPos.push((this.cx + this.xr) * 24.0);
            }
        } else {
            var canBeDestroyed: Bool = true;
            var fakeCrossesLength: Int = this.fakeCrosses.length;
            for (i in 0...fakeCrossesLength) {
                if (this.fakeCrosses[i].isActive()) {
                    canBeDestroyed = false;
                    break;
                }
            }
            if (canBeDestroyed) {
                super.destroy();
            }
        }
        var fakeCrossesLength2: Int = this.fakeCrosses.length;
        for (i in 0...fakeCrossesLength2) {
            if (this.fakeCrosses[i].isActive()) {
                this.fakeCrosses[i].fixedUpdate();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fakeCrossesLength: Int = this.fakeCrosses.length;
        for (i in 0...fakeCrossesLength) {
            if (this.fakeCrosses[i].isActive()) {
                this.fakeCrosses[i].postUpdate(super.get_tmod());
            }
        }
        var mul: Int = 1;
        if (this.cd.fastCheck.exists(1361051648)) {
            mul = 2;
        }
        var spr2: HSprite = this.spr;
        var var33: Float = spr2.rotation + cast(this.infos.props.speed2, Float) * super.get_tmod() * mul;
        spr2.posChanged = true;
        spr2.rotation = var33;
    }

    public override function onDie(): Void {
        super.onDie();
        this.retrieve();
    }

    public function beginRegistering(): Void {
        this.registering = true;
    }

    public function beginStay(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.beginRegistering();
        this.stayBeginCounter = this.counter;
        this.targetX = this.cx + this.xr;
        this.dx = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var var27: Float = Math.ffloor(cast(this.infos.props.duration2, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1361051648);
        if (get2 == null || var27 >= get2.frames || !false) {
            if (var27 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var27;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1361051648, var27);
                    cd2.fastCheck.set(1361051648, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.attackData.addTag(2);
    }

    public function beginReturn(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.returnBeginCounter = this.counter;
        var var21: Int = (-this.initDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var21) {
            this.onDirChange(var21);
        }
        this.dir = var21;
        this.dx = 0.05 * this.dir;
        this.isReturning = true;
        var cd2: tool.Cooldown = this.cd;
        var var32: Float = Math.ffloor(cast(this.infos.props.duration3, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1363148800);
        if (get2 == null || var32 >= get2.frames || !false) {
            if (var32 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var32;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1363148800, var32);
                    cd2.fastCheck.set(1363148800, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e == this.parent && this.isReturning) {
            if (this.parent.affects[3].length <= 0) {
                this.retrieve();
            } else {
                if (e.isOpponent(this.parent)) {
                    this.onTouchOpponent(e);
                }
            }
        } else {
            if (e.isOpponent(this.parent)) {
                this.onTouchOpponent(e);
            }
        }
    }

    public function retrieve(): Void {
        var var10: Bool;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var65: Bool;
        var var70: Bool;
        var var28: Bool;
        var kind2: tool.InventItemKind;
        var var26: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var33: Bool;
        var maxAmmo: Int;
        var var38: Int;
        var var37: Int;
        if (this.item != null) {
            var cd2: tool.Cooldown = this.cd;
            var var46: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1358954496)) {
                var10 = true;
            } else {
                var49 = Math.ffloor(var46 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1358954496);
                if (get2 == null || var49 >= get2.frames || !false) {
                    if (var49 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1358954496, var49);
                            cd2.fastCheck.set(1358954496, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var65 = !var10;
        } else {
            var65 = false;
        }
        if (var65 && this.parent != null) {
            var parent2: Entity = this.parent;
            var70 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var70 = false;
        }
        if (var70) {
            var item2: tool.InventItem = this.item;
            var var74: Int = item2.ammo + 1;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var28 = false;
            } else {
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam150):
                        var26 = enumParam150;
                    case Active(enumParam151):
                        var26 = enumParam151;
                    case Talisman(enumParam152):
                        var26 = enumParam152;
                    case BagItem(enumParam153):
                        var26 = enumParam153;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam154):
                        var26 = enumParam154;
                    case PreciousLoot(enumParam155):
                        var26 = enumParam155;
                    case Meta(enumParam156):
                        var26 = enumParam156;
                    case Perk(enumParam157):
                        var26 = enumParam157;
                    case Skin(enumParam158):
                        var26 = enumParam158;
                    case Head(enumParam159):
                        var26 = enumParam159;
                    case Aspect(enumParam160):
                        var26 = enumParam160;
                    case BossRushStatueUnlock(enumParam161):
                        var26 = enumParam161;
                }
                var28 = var26 != null;
            }
            if (var28) {
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind3 = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam162):
                            var26 = enumParam162;
                        case Active(enumParam163):
                            var26 = enumParam163;
                        case Talisman(enumParam164):
                            var26 = enumParam164;
                        case BagItem(enumParam165):
                            var26 = enumParam165;
                        case __D_Passive:
                            var26 = null;
                        case Consumable(enumParam166):
                            var26 = enumParam166;
                        case PreciousLoot(enumParam167):
                            var26 = enumParam167;
                        case Meta(enumParam168):
                            var26 = enumParam168;
                        case Perk(enumParam169):
                            var26 = enumParam169;
                        case Skin(enumParam170):
                            var26 = enumParam170;
                        case Head(enumParam171):
                            var26 = enumParam171;
                        case Aspect(enumParam172):
                            var26 = enumParam172;
                        case BossRushStatueUnlock(enumParam173):
                            var26 = enumParam173;
                    }
                    item2._itemData = dataItem.byId.get(var26);
                }
                var33 = item2._itemData.commonProps.ammo != null;
            } else {
                var33 = false;
            }
            if (var33) {
                maxAmmo = item2.getMaxAmmo();
                if (var74 < 0) {
                    var38 = 0;
                } else {
                    if (maxAmmo < var74) {
                        var38 = maxAmmo;
                    } else {
                        var38 = var74;
                    }
                }
                var37 = var38;
            } else {
                var37 = var74;
            }
            item2.ammo = var37;
            HUD.ME.updateAmmo(this.item);
            this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.3, 9742526);
        }
        var fakeCrossesLength: Int = this.fakeCrosses.length;
        for (i in 0...fakeCrossesLength) {
            this.fakeCrosses[i].fadeOut((this.cx + this.xr) * 24.0);
        }
        this.active = false;
        this.visible = false;
    }

    public function onTouchOpponent(opponent: Entity): Void {
        var var18: Bool;
        var cdInst: tool.Cooldown.CdInst;
        if (opponent == null || opponent.life <= 0 || opponent.destroyed || !opponent._targetable) {
            return;
        }
        var tick: Float = cast(this.infos.props.tick, Float) * (this.cd.fastCheck.exists(1361051648) ? 0.5 : 1.0);
        var cd2: tool.Cooldown = this.cd;
        var var39: Int = 956301312 | (opponent.__uid & 2097151);
        var var44: Float = cast(this.infos.props.tick, Float) * this.cd.baseFps;
        if (cd2.fastCheck.exists(var39)) {
            var18 = true;
        } else {
            var var49: Float = Math.ffloor(var44 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var39);
            if (get2 == null || var49 >= get2.frames || !false) {
                if (var49 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var49;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var39, var49);
                        cd2.fastCheck.set(var39, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var18 = false;
        }
        if (!var18) {
            var attackData2: tool.atk.AttackData = this.attackData;
            var atk: tool.atk.AttackData = tool.atk.AttackData._create(attackData2.source, attackData2.baseDmg, attackData2.sourceTier);
            atk.carrier = attackData2.carrier;
            atk.lastHitTarget = attackData2.lastHitTarget;
            atk.rawFinalDmg = attackData2.rawFinalDmg;
            atk.dmgBonusMul = attackData2.dmgBonusMul;
            atk.dmgScaledAdd = attackData2.dmgScaledAdd;
            atk.breachBonus = attackData2.breachBonus;
            atk.targetFreezeCast = attackData2.targetFreezeCast;
            atk.dmgMultiplier = attackData2.dmgMultiplier;
            atk.useHeroScaling = attackData2.useHeroScaling;
            atk.critMul = attackData2.critMul;
            atk.hitResult = attackData2.hitResult;
            atk.dmgType = attackData2.dmgType;
            atk.affixes = attackData2.affixes;
            atk.sourceTier = attackData2.sourceTier;
            atk.onHit = attackData2.onHit;
            atk.volleyDmg = attackData2.volleyDmg;
            atk.inflictedDmg = attackData2.inflictedDmg;
            atk.tags = attackData2.tags.copy();
            atk.sourceItem = attackData2.sourceItem;
            atk.sourceWeapon = attackData2.sourceWeapon;
            tool.atk.AttackUtils.hit(atk, opponent);
        }
    }

    public override function getCLID(): Int {
        return en.CrossEntity.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CrossEntity.__eclids;
    }
}
