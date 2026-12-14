// This file has been completely decompiled.
package en;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Color;
class PrisonBatCine extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.PrisonBatCine);
    public static var __eclids: Array<Int> = [20967, 38538];

    public var speed: Float;
    public var big: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, big: Bool = true) {
        var var26: Float;
        var cdInst: tool.Cooldown.CdInst;
        super(lvl, x, y);
        this.baseWeight = 0.0;
        super.disableAllPhysics(true);
        this.radius = 24.0;
        var var8: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var8) {
            this.onDirChange(var8);
        }
        this.dir = var8;
        this.big = big;
        if (big) {
            var26 = 9.0;
        } else {
            var26 = 0.7 + Math.random() * 0.7;
        }
        this.speed = var26;
        this.isAlwaysUpdated = true;
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1035993088);
        if (get2 == null || var36 >= get2.frames || !false) {
            if (var36 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var36;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1035993088, var36);
                    cd2.fastCheck.set(1035993088, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.colLayer = 32;
    }

    public override function initGfx(): Void {
        var var9: Null<Int>;
        super.initGfx();
        var assetsFx: SpriteLib = Assets.fx;
        var var6: Null<Float> = 0.5;
        var var8: Null<Float> = cast 1;
        if (this.big) {
            var9 = Const.DP_FOREGROUND_FX;
        } else {
            var9 = Const.DP_FOREGROUND;
        }
        super.initSprite(assetsFx, "batDooku", var6, var8, var9, false, null, null);
        this.spr.get_anim().registerStateAnim("batDooku", 0, 0.5, () -> true, true, null);
        this.sprScaleX = this.sprScaleY = this.speed;
        var var37: Float = this.speed - 1.0;
        var lerp: Float = (var37 < 0.0 ? 0.0 : (var37 > 1.0 ? 1.0 : var37));
        var spr2: HSprite = this.spr;
        var brightnessInt2: Int = Color.brightnessInt(16777215, -lerp * 2.0);
        var color2: h3d.Vector = spr2.color;
        var var45: Null<Float> = 1.0;
        if (var45 == null) {
            var45 = 1.0;
        }
        var var52: Int = Std.int(cast(var45, Float) * 255.0) << 24 | brightnessInt2;
        color2.x = (var52 >> 16 & 255) / 255.0;
        color2.y = (var52 >> 8 & 255) / 255.0;
        color2.z = (var52 & 255) / 255.0;
        color2.w = (var52 >>> 24) / 255.0;
    }

    public override function postUpdate(): Void {
        var var2: Float;
        super.postUpdate();
        if (this.big) {
            var2 = 2.3;
        } else {
            var2 = this.dir * this.speed * 0.7;
        }
        this.dx = var2;
    }

    public override function onTouch(e: Entity): Void {
        var var16: Bool;
        var var35: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var48: Bool;
        var var53: Int;
        super.onTouch(e);
        if (Std.is(e, en.Mob) && e.canBeHitBy(this) && e.isOpponent(this._level.game.hero) && e._targetable) {
            var cd2: tool.Cooldown = this.cd;
            var var30: Int = 1113587712 | (e.__uid & 2097151);
            var var31: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(var30)) {
                var16 = true;
            } else {
                var35 = Math.ffloor(var31 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(var30);
                if (get2 == null || var35 >= get2.frames || !false) {
                    if (var35 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var35;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var30, var35);
                            cd2.fastCheck.set(var30, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var16 = false;
            }
            var48 = !var16;
        } else {
            var48 = false;
        }
        if (var48) {
            var gameHero: en.Hero = this._level.game.hero;
            if (e == null) {
                var53 = gameHero.dir;
            } else {
                var53 = ((e.cx + e.xr) * 24.0 < (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1);
            }
            e.bump(var53 * 0.11, 0.0, null);
            e.setAffectS(8, 1.5, 0.0, null);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "kill") {
            super.destroy();
        }
    }

    public override function getCLID(): Int {
        return en.PrisonBatCine.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.PrisonBatCine.__eclids;
    }
}
