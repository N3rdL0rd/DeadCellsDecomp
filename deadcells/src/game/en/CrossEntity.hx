// This file has been completely decompiled.
package en;

import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

import ui.HUD;
import libs.heaps.slib.SpriteLib;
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
        super(Assets.gameElements, "crossAvrilFlat");
        super.set_visible(false);
        var pivot: SpritePivot = this.pivot;
        pivot.centerFactorX = 0.5;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
    }

    public function init(parentCross: en.CrossEntity, posX: Float, posY: Float, dx: Float, dr: Float, alpha: Float): Void {
        this.parentCross = parentCross;
        this.x = posX;
        this.oldX = posX;
        this.nextX = posX;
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
        if (this.killPos > -1.0 && this.nextX * -this.parentCross.initDir > this.killPos * -this.parentCross.initDir) {
            this.free();
        }
    }

    public function postUpdate(tmod: Float): Void {
        var r: Float = this.parentCross._level.accu * 0.5;
        var oldX2: Float = this.oldX;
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
        if (this.parentCross.cd != null && this.parentCross.cd.has("stay")) {
            mul = 2;
        }
        var self: CrossFake = this;
        self.rotation += self.dr * tmod * mul;
    }
}

class CrossEntity extends Entity {
    public static var NB_ONION: Int = 4;
    public static var DELAY_COUNTER: Int = 1;
    @:generated public static var __eclids: Array<Int> = [57501, 38538];

    public var weapon: tool.weap.Cross;
    public var item: tool.InventItem;
    public var infos: Rows.ItemRow2;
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
        var fromHeroWeapon: tool.atk.AttackData;
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        this.item = item;
        this.radius = 18.0;
        this.hei = 36.0;
        this.infos = (cast item.getItemData());
        super.setPosPixel(shootX, shootY);
        this.initDir = shootDir;
        var dir: Int = (shootDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.isReturning = false;
        this.targetX = this.cx + this.xr + cast(this.infos.props.range, Float) * this.dir;
        this.dx = cast(this.infos.props.speed, Float) * this.dir;
        this.frict = 1.0;
        this.hasGravity = false;
        if (this.weapon != null) {
            fromHeroWeapon = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        } else {
            fromHeroWeapon = tool.atk.AttackUtils.createFromHeroItem(from, item, this.infos.props.dps);
        }
        this.attackData = fromHeroWeapon;
        this.attackData.carrier = this;
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                super.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
        var nbOnion: Int = en.CrossEntity.NB_ONION;
        var fakeCrosses: Array<en.CrossEntity.CrossFake> = ([] : Array<en.CrossEntity.CrossFake>);
        if (nbOnion > 0) {
            fakeCrosses[nbOnion - 1] = cast null;
        }
        this.fakeCrosses = fakeCrosses;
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
        var fakeCross: en.CrossEntity.CrossFake = new en.CrossEntity.CrossFake();
        this.parent._level.scroller.addChildAt(fakeCross, Const.DP_ROOM_BACK_FX);
        fakeCross.init(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx, cast(this.infos.props.speed2, Float), cast(this.infos.props.power[i], Float));
        var color: Int;
        var propsColor: Null<Int> = this.infos.props.color;
        var propsColor2: Null<Int> = this.infos.props.color2;
        var value: Float = i / en.CrossEntity.NB_ONION;
        var enumIndex: Int = Type.enumIndex(Type.typeof(propsColor));
        switch (enumIndex) {
            case 1:
                var propsColor3: UInt = cast(propsColor, UInt);
                var propsColor4: UInt = cast(propsColor2, UInt);
                var red: Float = propsColor3 >>> 16;
                var mixedRed: Float = red + ((propsColor4 >>> 16) - red) * value;
                var green: Float = propsColor3 >>> 8 & 255;
                var mixedGreen: Float = green + ((propsColor4 >>> 8 & 255) - green) * value;
                var blue: Float = propsColor3 & 255;
                var mixedBlue: Float = blue + ((propsColor4 & 255) - blue) * value;
                color = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0)));
            case 4:
                var propsColor5: { var b: Int; var g: Int; var r: Int; } = cast propsColor;
                var propsColor6: { var b: Int; var g: Int; var r: Int; } = cast propsColor2;
                var value8: Float = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
                var n: Int = Std.int(propsColor5.r + (propsColor6.r - propsColor5.r) * value8);
                var n2: Int = Std.int(propsColor5.g + (propsColor6.g - propsColor5.g) * value8);
                color = cast({ r: n, g: n2, b: Std.int(propsColor5.b + (propsColor6.b - propsColor5.b) * value8) }, Int);
            default:
                throw "error";
        }
        var fakeCrossColor: h3d.Vector = fakeCross.color;
        var value9: Null<Float> = 1.0;
        if (value9 == null) {
            value9 = 1.0;
        }
        var color2: Int = Std.int(cast(value9, Float) * 255.0) << 24 | color;
        fakeCrossColor.x = (color2 >> 16 & 255) / 255.0;
        fakeCrossColor.y = (color2 >> 8 & 255) / 255.0;
        fakeCrossColor.z = (color2 & 255) / 255.0;
        fakeCrossColor.w = (color2 >>> 24) / 255.0;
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
        for (i in 0...en.CrossEntity.NB_ONION) {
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
        var x = (this.cx + this.xr) * this.initDir;
        return (this.targetX - cast(this.infos.props.distance, Float) * this.initDir) * this.initDir < x
            && (this.cx + this.xr) * this.initDir < this.targetX * this.initDir;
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
        super.fixedUpdate();
        this.counter++;
        if (this.active) {
            if (!this.cd.has("stay")) {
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
                for (i in 0...en.CrossEntity.NB_ONION) {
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
            for (i in 0...this.fakeCrosses.length) {
                if (this.fakeCrosses[i].isActive()) {
                    canBeDestroyed = false;
                    break;
                }
            }
            if (canBeDestroyed) {
                super.destroy();
            }
        }
        for (i in 0...this.fakeCrosses.length) {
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
        if (this.cd.has("stay")) {
            mul = 2;
        }
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + cast(this.infos.props.speed2, Float) * super.get_tmod() * mul;
        spr.rotation = rotation;
    }

    public override function onDie(): Void {
        super.onDie();
        this.retrieve();
    }

    public function beginRegistering(): Void {
        this.registering = true;
    }

    public function beginStay(): Void {
        this.beginRegistering();
        this.stayBeginCounter = this.counter;
        this.targetX = this.cx + this.xr;
        this.dx = 0.0;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("stay", cast(this.infos.props.duration2, Float) * this.cd.baseFps, false);
        this.attackData.addTag(2);
    }

    public function beginReturn(): Void {
        this.returnBeginCounter = this.counter;
        var dir: Int = (-this.initDir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.dx = 0.05 * this.dir;
        this.isReturning = true;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("lifeTime", cast(this.infos.props.duration3, Float) * this.cd.baseFps, false);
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
        var hasAmmo: Bool;
        var maxAmmo: Int;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        var flag2: Bool;
        if (this.item != null && !this.cd.hasSetS("retrieved", 99999.0, false) && this.parent != null) {
            var parent: Entity = this.parent;
            flag2 = parent.life > 0 && !parent.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2) {
            var item: tool.InventItem = this.item;
            var nextAmmo: Int = item.ammo + 1;
            var flag3: Bool;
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
        if (opponent == null || opponent.life <= 0 || opponent.destroyed || !opponent._targetable) {
            return;
        }
        var tick: Float = cast(this.infos.props.tick, Float) * (this.cd.has("stay") ? 0.5 : 1.0);
        var cd2: tool.Cooldown = this.cd;
        var n: Int = 956301312 | (opponent.__uid & 2097151);
        var frames: Float = cast(this.infos.props.tick, Float) * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(n)) {
            flag = true;
        } else {
            cd2._setF(n, frames, false);
            flag = false;
        }
        if (!flag) {
            var attackData: tool.atk.AttackData = this.attackData;
            var atk: tool.atk.AttackData = tool.atk.AttackData._create(attackData.source, attackData.baseDmg, attackData.sourceTier);
            atk.carrier = attackData.carrier;
            atk.lastHitTarget = attackData.lastHitTarget;
            atk.rawFinalDmg = attackData.rawFinalDmg;
            atk.dmgBonusMul = attackData.dmgBonusMul;
            atk.dmgScaledAdd = attackData.dmgScaledAdd;
            atk.breachBonus = attackData.breachBonus;
            atk.targetFreezeCast = attackData.targetFreezeCast;
            atk.dmgMultiplier = attackData.dmgMultiplier;
            atk.useHeroScaling = attackData.useHeroScaling;
            atk.critMul = attackData.critMul;
            atk.hitResult = attackData.hitResult;
            atk.dmgType = attackData.dmgType;
            atk.affixes = attackData.affixes;
            atk.sourceTier = attackData.sourceTier;
            atk.onHit = attackData.onHit;
            atk.volleyDmg = attackData.volleyDmg;
            atk.inflictedDmg = attackData.inflictedDmg;
            atk.tags = attackData.tags.copy();
            atk.sourceItem = attackData.sourceItem;
            atk.sourceWeapon = attackData.sourceWeapon;
            tool.atk.AttackUtils.hit(atk, opponent);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CrossEntity.__eclids;
    }
}
