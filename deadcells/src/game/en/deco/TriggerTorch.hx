// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.BiomeDisp;
import libs.heaps.HParticle.Emitter;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpritePivot;

class TriggerTorch extends en.Deco {
    public static var __eclids: Array<Int> = [53202, 56110, 38538];

    @:s public var activated: Bool = false;
    @:s public var haveBack: Bool = false;
    public var audioChannel: hxd.snd.Channel;
    public var bd: BiomeDisp;

    public function new(lvl: pr.Level, x: Int, y: Int, haveBack: Bool = false) {
        this.haveBack = haveBack;
        super(lvl, x, y);
    }

    public override function init(): Void {
        this.bd = (cast this._level.lDisp : BiomeDisp);
        super.init();
        if (this.activated) {
            this.activateTorch();
        }
    }

    public function activateTorch(): Void {
        this.activated = true;
        this._level.lDisp.addDecoLight((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, "DookuArenaTorch");
        var torchStartFx: HSprite = Assets.fx.h_get("fxTorchBlueDouble_start", 0, 0.5, 0.5);
        torchStartFx.get_anim().play("fxTorchBlueDouble_start", 1, null);
        torchStartFx.get_anim().killAfterPlay();
        var anim: AnimManager = torchStartFx.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.5;
        }
        torchStartFx.get_anim().onEnd(function() {
            var light: HSpriteBE = this.bd.addLightFX(this.bd.fxTorch);
            var light_Pivot: SpritePivot = light.pivot;
            light_Pivot.centerFactorX = 0.5;
            light_Pivot.centerFactorY = 0.5;
            light_Pivot.usingFactor = true;
            light_Pivot.isUndefined = false;
            light.updateTile();
            var cellY: Float = this.cy + this.yr;
            light.x = (this.cx + this.xr) * 24.0;
            light.y = cellY * 24.0;
            if (light._animManager == null) {
                light._animManager = new AnimManager(light);
                if (light.batch != null) {
                    light.batch.hasUpdate = true;
                }
                if (light.onAnimManAlloc != null) {
                    light.onAnimManAlloc(light._animManager);
                }
            }
            var animManager: AnimManager = light._animManager;
            if (!animManager.destroyed && animManager.stack.length > 0) {
                animManager.stack[animManager.stack.length - 1].speed = 0.5;
            }
            light.a = 0.5;
            if (light._animManager == null) {
                light._animManager = new AnimManager(light);
                if (light.batch != null) {
                    light.batch.hasUpdate = true;
                }
                if (light.onAnimManAlloc != null) {
                    light.onAnimManAlloc(light._animManager);
                }
            }
            light._animManager.unsync();
            this.audioChannel = this._level.lAudio.addAmbientPoint(hxd.Res.sfx.env.torch_loop1, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.1);
        });
        torchStartFx.x = (this.cx + this.xr) * 24.0;
        torchStartFx.y = (this.cy + this.yr) * 24.0;
        this._level.lAudio.playEventAt(hxd.Res.sfx.env.purpleDLC_candlesLighting, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.scroller.addChildAt(torchStartFx, Const.DP_ROOM_BACK_FX);
        var fx: Fx = this._level.fx;
        var startX: Null<Float> = null;
        var startY: Null<Float> = null;
        var startTick: Null<Float> = null;
        var e: Emitter = new Emitter("torch", 60);
        if (startX != null) {
            e.x = cast(startX, Float);
        }
        if (startY != null) {
            e.y = cast(startY, Float);
        }
        if (startTick != null) {
            e.tickS = cast(startTick, Float);
        }
        e.padding = 100;
        fx.emitters.push(e);
        e.activeCond = () -> {
            var viewport: Viewport = fx.viewport;
            var x2: Float = e.x;
            var y2: Float = e.y;
            var padding: Int = e.padding;
            if (viewport.x + (viewport.wid >> 1) + padding < x2 || x2 + e.wid < viewport.x - (viewport.wid >> 1) - padding) {
                return false;
            }
            if (viewport.y + (viewport.hei >> 1) + padding < y2 || y2 + e.hei < viewport.y - (viewport.hei >> 1) - padding) {
                return false;
            }
            return true;
        };
        var startWid: Null<Float> = null;
        var startHei: Null<Float> = null;
        e.x = (this.cx + this.xr) * 24.0;
        e.y = (this.cy + this.yr) * 24.0 - 2.0;
        if (startWid != null) {
            e.wid = cast(startWid, Float);
        }
        if (startHei != null) {
            e.hei = cast(startHei, Float);
        }
        if (startHei == null && startWid != null) {
            e.hei = cast(startWid, Float);
        }
        e.padding = 50;
        e.tickS = 0.3;
        e.onUpdate = fx.torchFlame.bind(e.x, e.y, 16731392);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        if (this.haveBack) {
            var back: h2d.Tile = Assets.common.getTile("sculptureTorch", 0, 0.5, 0.5, null);
            this.bd.addPixelTile(this.bd.groupBackWallProps, back, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null, null, null, null);
        }
        var t: h2d.Tile = Assets.common.getTile("torch", 0, 0.5, 0.0, null);
        this.bd.addPixelTile(this.bd.groupBackWallProps, t, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null, null, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (!this.activated && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            flag = dist < 8.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag2 = this.sightCheck(gameHero2);
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.activateTorch();
        }
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.TriggerTorch.__eclids;
    }
}
