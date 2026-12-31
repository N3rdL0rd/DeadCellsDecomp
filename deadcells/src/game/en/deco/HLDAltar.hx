// This file has been completely decompiled.
package en.deco;

import level.LevelAudio;
import level.LevelAudio.Event;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class HLDAltar extends en.Deco {
    public static var __eclids: Array<Int> = [36249, 56110, 38538];

    @:s public var playSound: Bool;
    @:s public var transitionTime: Float;
    @:s public var offTime: Float;
    @:s public var onTime: Float;
    public var glow: HSprite;
    public var force: Float = 1.0;
    public var volume: Float;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
    }

    public override function initGfx(): Void {
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var friendAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
        super.initSprite(friendAtlas, "hyperLightDrifterRoom", 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        this._level.lDisp.applyLayerConf(this.spr, "MainBackProps", 0.5);
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; } = this._level.lDisp.getLayerConf("MainBackProps");
        if (cfg != null && cfg.lightType != 0) {
            var friendAtlas1: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
            if (friendAtlas1 != null) {
                var normalMapTexture: h3d.mat.Texture;
                normalMapTexture = friendAtlas1.getNormalMapFromSprite(this.spr);
                if (normalMapTexture != null) {
                    this.spr.addOrUpdateNormalMapTexture(normalMapTexture);
                }
            }
        }
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 1.0;
        var spr: h2d.Object = this.spr;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(friendAtlas, "hyperLightDrifterRoomLight", n);
        if (spr != null) {
            spr.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_BACK_FX);
        this.glow.blendMode = h2d.BlendMode.Add;
        this.glow.alpha = 0.0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        var _tween: Tween;
        if (k == "startOffToOn") {
            _tween = this.tw.create_(function(): Dynamic { return this.glow.alpha; }, function(_setV: Dynamic): Void { this.glow.alpha = cast(_setV, Float); }, null, this.force, TType.TEaseIn, this.transitionTime * 1000.0);
            this.cd._setS(1151336448, this.transitionTime + this.onTime, false);
        } else if (k == "startOnToOff") {
            _tween = this.tw.create_(function(): Dynamic { return this.glow.alpha; }, function(_setV: Dynamic): Void { this.glow.alpha = cast(_setV, Float); }, null, 0.0, TType.TEaseIn, this.transitionTime * 1000.0);
            this.cd._setS(#if deadcells_windows 847249408 #else 845152256 #end, this.transitionTime + this.offTime, false);
        } else if (k == "fadePulse") {
            _tween = this.tw.create_(function(): Dynamic { return this.force; }, function(_setV: Dynamic): Void { this.force = cast(_setV, Float); }, null, 0.0, TType.TEaseIn, cast 15000);
            this.playSound = false;
        }
    }

    public function startPulse(transitionTime: Float, offTime: Float, onTime: Float, snd: hxd.res.Sound, fadeTime: Float, volume: Null<Float>): Void {
        this.transitionTime = transitionTime;
        this.offTime = offTime;
        this.onTime = onTime;
        this.volume = cast(volume, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(#if deadcells_windows 847249408 #else 845152256 #end, 1.0, false);
        this.playSound = true;
        if (snd != null) {
            var loop: Event = this._level.lAudio.playEventOn(snd, this, volume == null ? 1.0 : this.volume, 1.0, null);
            loop.holdWhile(() -> this.playSound, true, fadeTime, null);
        }
    }

    public override function fixedUpdate(): Void {
        var glow: HSprite = this.glow;
        glow.x = (this.cx + this.xr) * 24.0;
        glow.y = (this.cy + this.yr) * 24.0;
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.HLDAltar.__eclids;
    }
}
