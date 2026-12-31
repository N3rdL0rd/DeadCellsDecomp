// This file has been completely decompiled.
package en.deco.paintings;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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
        var flag: Bool;
        if (!this.playedAnim && hero.life > 0 && !hero.destroyed) {
            var dist: Float;
            if (hero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (hero == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (hero.cx + hero.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist < this.resetDistCase;
        } else {
            flag = false;
        }
        if (flag) {
            this.playAnim();
        } else {
            var flag2: Bool;
            if (this.shouldReset) {
                var dist: Float;
                if (hero == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (hero == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float;
                        dx = this.cx + this.xr - (hero.cx + hero.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag2 = dist > this.resetDistCase;
            } else {
                flag2 = false;
            }
            if (flag2) {
                this.reset();
            }
        }
    }

    public function playAnim(): Void {
        var stopOnLastFrame: AnimManager = this.spr.get_anim().play(en.deco.paintings.MedusaPainting.animSpriteName, null, null).stopOnLastFrame();
        var fn: (Void -> Bool) = function(): Bool {
        this.shouldReset = true;
        return true;
    };
        var fn2: (Void -> Void);
        fn2 = fn;
        stopOnLastFrame.onEnd(fn2);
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
