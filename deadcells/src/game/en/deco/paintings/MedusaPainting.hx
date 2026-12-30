// This file has been completely decompiled.
package en.deco.paintings;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class MedusaPainting extends en.deco.paintings.AnimatedPaintingBase {
    public static var baseSpriteName: String = "animatedPainting/wallJunk_medusaPainting";
    public static var animSpriteName: String = "animatedPainting/wallJunk_medusa";
    public static var fadeSpriteName: String = "animatedPainting/wallJunk_medusaDissapear";
    @:generated public static var __eclids: Array<Int> = [16392, 19924, 56110, 38538];

    @:s public var playedAnim: Bool;
    @:s public var shouldReset: Bool;
    @:s public var resetDistCase: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, _speed: Float, _resetDistCase: Float) {
        super(lvl, x, y, en.deco.paintings.MedusaPainting.baseSpriteName, _speed);
        this.playedAnim = false;
        this.shouldReset = false;
        this.resetDistCase = _resetDistCase;
    }

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var hero: en.Hero = pr.Game.ME.hero;
        var var16: Bool;
        if (!this.playedAnim && hero.life > 0 && !hero.destroyed) {
            var var8: Float;
            if (hero == null) {
                var8 = 99999.0;
            } else {
                var var19: Float;
                if (hero == null) {
                    var19 = 99999.0;
                } else {
                    var var26: Float;
                    var26 = this.cx + this.xr - (hero.cx + hero.xr);
                    var var39: Float;
                    var39 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                    var19 = var26 * var26 + var39 * var39;
                }
                var8 = Math.sqrt(var19);
            }
            var16 = var8 < this.resetDistCase;
        } else {
            var16 = false;
        }
        if (var16) {
            this.playAnim();
        } else {
            var var17: Bool;
            if (this.shouldReset) {
                var var47: Float;
                if (hero == null) {
                    var47 = 99999.0;
                } else {
                    var var49: Float;
                    if (hero == null) {
                        var49 = 99999.0;
                    } else {
                        var var59: Float;
                        var59 = this.cx + this.xr - (hero.cx + hero.xr);
                        var var74: Float;
                        var74 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                        var49 = var59 * var59 + var74 * var74;
                    }
                    var47 = Math.sqrt(var49);
                }
                var17 = var47 > this.resetDistCase;
            } else {
                var17 = false;
            }
            if (var17) {
                this.reset();
            }
        }
    }

    public function playAnim(): Void {
        var stopOnLastFrame2: AnimManager = this.spr.get_anim().play(en.deco.paintings.MedusaPainting.animSpriteName, null, null).stopOnLastFrame();
        var var9: (Void -> Bool) = function(): Bool {
        this.shouldReset = true;
        return true;
    };
        var var10: (Void -> Void);
        var10 = var9;
        stopOnLastFrame2.onEnd(var10);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
        this.playedAnim = true;
    }

    public function reset(): Void {
        this.spr.get_anim().play(en.deco.paintings.MedusaPainting.fadeSpriteName, null, null).onEnd(function() {
            this.spr.set(null, en.deco.paintings.MedusaPainting.baseSpriteName);
            this.playedAnim = false;
        });
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.speed;
        }
        this.shouldReset = false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.paintings.MedusaPainting.__eclids;
    }
}
