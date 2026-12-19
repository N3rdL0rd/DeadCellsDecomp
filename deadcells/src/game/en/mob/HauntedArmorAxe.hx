// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class HauntedArmorAxe extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.HauntedArmorAxe);
    public static var __eclids: Array<Int> = [34484, 38538];

    public var attackData: tool.atk.AttackData;
    public var tick: Float;
    public var rotationSpeed: Float;

    public function new(from: en.mob.HauntedArmor, angle: Float, speed: Float, baseDamage: Float, tick: Float, rotationSpeed: Float) {
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.radius = 12.0;
        this.hei = 24.0;
        super.setPosPixel(from.get_shootX(), from.get_shootY());
        var var24: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var24) {
            this.onDirChange(var24);
        }
        this.dir = var24;
        this.dx = Math.cos(angle) * speed * this.dir;
        this.dy = -Math.sin(angle) * speed;
        this.frict = 1.0;
        this.hasGravity = true;
        this.collisionMode = CollisionMode.None;
        this.tick = tick;
        this.rotationSpeed = rotationSpeed;
        this.attackData = tool.atk.AttackUtils.createFromMob(this.parent, baseDamage, null);
        this.attackData.carrier = this;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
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
        this.initSprite(Assets.gameElements, "throwingAxe", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = Math.PI;
        super.set_easeSpritePos(true);
        var mobParent: en.Mob = (cast this.parent : en.Mob);
        if (mobParent != null) {
            if (mobParent._infos == null) {
                mobParent._infos = Data.mob.byId.get(mobParent.type);
            }
            var glowInnerColor2: Null<Int> = mobParent._infos.glowInnerColor;
            if (mobParent._infos == null) {
                mobParent._infos = Data.mob.byId.get(mobParent.type);
            }
            super.setGlowColor(cast(glowInnerColor2, Int), mobParent._infos.glowOuterColor, null, null);
        }
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable && !this.cd._hasSetF(1698693120, this.tick * this.cd.baseFps, false)) {
            tool.atk.AttackUtils.hit(this.attackData, e);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation += this.rotationSpeed;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (!this.isOnScreen && this.isOutOfGame || this.parent.isOutOfGame) {
            super.destroy();
        }
    }

    public override function getCLID(): Int {
        return en.mob.HauntedArmorAxe.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.HauntedArmorAxe.__eclids;
    }
}
