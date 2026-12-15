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
        var var12: Bool;
        var var28: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var44: Bool;
        super.onTouch(e);
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable) {
            var cd2: tool.Cooldown = this.cd;
            var var23: Float = this.tick * this.cd.baseFps;
            if (cd2.fastCheck.exists(1698693120)) {
                var12 = true;
            } else {
                var28 = Math.ffloor(var23 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1698693120);
                if (get2 == null || !(var28 < get2.frames) || !false) {
                    if (var28 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var28;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1698693120, var28);
                            cd2.fastCheck.set(1698693120, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            var44 = !var12;
        } else {
            var44 = false;
        }
        if (var44) {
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
