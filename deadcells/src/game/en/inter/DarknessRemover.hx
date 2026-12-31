// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import light.DarknessRemover as Pkg_light_DarknessRemover;
import shader.GlowKey;

class DarknessRemover extends en.Interactive {
    public static var LOW_LIFE: Float = 0.2;
    public static var __eclids: Array<Int> = [47871, 47977, 38538];

    public var deferred: Pkg_light_DarknessRemover;
    public var holes: Array<{ var dr: Float; var s: HSprite; var scale: Float; }>;
    public var specular: HSprite;
    public var baseLightInt: Float;
    @:s public var permanent: Bool;
    @:s public var active: Bool;
    @:s public var depleted: Bool;
    @:s public var maxRadius: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, r: Null<Float>, perma: Null<Bool> = false) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.permanent = cast(perma, Bool);
        this.radius = 24.0;
        this.hei = 44.400000000000006;
        super.set_targetable(false);
        this.baseWeight = 0.0;
        this.active = this.permanent;
        this.depleted = false;
        var maxRadius: Float = (r == null ? (cast 8) * 24.0 * (0.9 + Math.random() * 0.20000000000000007) : cast(r, Float) * 24.0);
        this.maxRadius = maxRadius;
        this.onScreenPadding = 300;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "empty", 0.5, cast 1, dpRoomBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.updateSprite();
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        this.deferred = new Pkg_light_DarknessRemover(null);
        this._level.scroller.addChildAt(this.deferred, Const.DP_FOREGROUND);
        this.holes = ([] : Array<{ var dr: Float; var s: HSprite; var scale: Float; }>);
        var deferred2: Pkg_light_DarknessRemover = this.deferred;
        var s: HSprite = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
        if (deferred2 != null) {
            deferred2.addChild(s);
        }
        var sPivot: SpritePivot = s.pivot;
        sPivot.centerFactorX = 0.0;
        sPivot.centerFactorY = 0.0;
        sPivot.usingFactor = true;
        sPivot.isUndefined = false;
        if (__dcNs != null) {
            s.smooth = __dcNs;
        }
        var sPivot2: SpritePivot = s.pivot;
        sPivot2.centerFactorX = 0.5;
        sPivot2.centerFactorY = 0.5;
        sPivot2.usingFactor = true;
        sPivot2.isUndefined = false;
        var rotation: Float = Math.random() * 6.28;
        s.rotation = rotation;
        s.alpha = 0.6;
        this.holes.push(cast { s: s, dr: 0.004 + Math.random() * 0.001, scale: 1.0 });
        var deferred3: Pkg_light_DarknessRemover = this.deferred;
        var s1: HSprite = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
        if (deferred3 != null) {
            deferred3.addChild(s1);
        }
        var s1Pivot: SpritePivot = s1.pivot;
        s1Pivot.centerFactorX = 0.0;
        s1Pivot.centerFactorY = 0.0;
        s1Pivot.usingFactor = true;
        s1Pivot.isUndefined = false;
        if (__dcNs != null) {
            s1.smooth = __dcNs;
        }
        var s1Pivot2: SpritePivot = s1.pivot;
        s1Pivot2.centerFactorX = 0.5;
        s1Pivot2.centerFactorY = 0.5;
        s1Pivot2.usingFactor = true;
        s1Pivot2.isUndefined = false;
        var rotation2: Float = Math.random() * 6.28;
        s1.rotation = rotation2;
        s1.alpha = 0.6;
        this.holes.push(cast { s: s1, dr: (0.004 + Math.random() * 0.001) * 2.0, scale: 0.85 });
        var deferred4: Pkg_light_DarknessRemover = this.deferred;
        var s11: HSprite = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
        if (deferred4 != null) {
            deferred4.addChild(s11);
        }
        var s11Pivot: SpritePivot = s11.pivot;
        s11Pivot.centerFactorX = 0.0;
        s11Pivot.centerFactorY = 0.0;
        s11Pivot.usingFactor = true;
        s11Pivot.isUndefined = false;
        if (__dcNs != null) {
            s11.smooth = __dcNs;
        }
        var s11Pivot2: SpritePivot = s11.pivot;
        s11Pivot2.centerFactorX = 0.5;
        s11Pivot2.centerFactorY = 0.5;
        s11Pivot2.usingFactor = true;
        s11Pivot2.isUndefined = false;
        var rotation3: Float = Math.random() * 6.28;
        s11.rotation = rotation3;
        s11.alpha = 0.6;
        this.holes.push(cast { s: s11, dr: (0.004 + Math.random() * 0.001) * 3.0, scale: 0.7 });
        var deferred5: Pkg_light_DarknessRemover = this.deferred;
        s = new HSprite(Assets.fx, "fxDarknessHalo", 0, null);
        if (deferred5 != null) {
            deferred5.addChild(s);
        }
        var sPivot3: SpritePivot = s.pivot;
        sPivot3.centerFactorX = 0.0;
        sPivot3.centerFactorY = 0.0;
        sPivot3.usingFactor = true;
        sPivot3.isUndefined = false;
        if (__dcNs != null) {
            s.smooth = __dcNs;
        }
        var sPivot4: SpritePivot = s.pivot;
        sPivot4.centerFactorX = 0.5;
        sPivot4.centerFactorY = 0.5;
        sPivot4.usingFactor = true;
        sPivot4.isUndefined = false;
        var rotation4: Float = Math.random() * 6.28;
        s.rotation = rotation4;
        s.alpha = 0.6;
        this.holes.push(cast { s: s, dr: (0.004 + Math.random() * 0.001) * 4.0, scale: 0.55 });
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (this.permanent ? "steleCurseBigSpec" : "steleCurseSmallSpec"), n, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.specular = hSprite;
        this._level.scroller.addChildAt(this.specular, Const.DP_ROOM_BACK);
        this.initLight();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.specular != null) {
            this.specular.set_visible(!this.depleted && !this.isOutOfGame && this.visible);
        }
        for (h in this.holes) {
            h.s.set_visible(this.active && !this.depleted && !this.isOutOfGame && this.visible);
        }
    }

    public function initLight(): Void {
        if (!this.depleted) {
            super.removeAllLights(true);
            var close: Bool = false;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47871) : Array<en.inter.DarknessRemover>)) {
                var flag: Bool;
                if (e != this) {
                    var value: Float;
                    value = e.cx + e.xr;
                    var value2: Float;
                    value2 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var value3: Float;
                    value3 = this.cx + 0.5;
                    var value4: Float;
                    value4 = this.cy + 0.5;
                    flag = Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) <= 4.0;
                } else {
                    flag = false;
                }
                if (flag && e.active) {
                    close = true;
                }
            }
            var l: tool.EntityLight = super.createConfLight((this.permanent ? "DarknessRemoverPerma" : "DarknessRemoverTemp"));
            this.baseLightInt = l.intensity * (close ? 0.66 : 1.0);
        }
    }

    public function updateSprite(): Void {
        if (this.destroyed) {
            return;
        }
        var spr: HSprite = this.spr;
        spr.set(null, (this.depleted ? "steleCurseSmallBroken" : (this.permanent ? "steleCurseBig" : "steleCurseSmall")));
        var glowColor: Int = (this.permanent ? 16745472 : 65490);
        var old: GlowKey = (cast this.spr.getShader(GlowKey) : GlowKey);
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        nativeArray[0] = cast { inner: glowColor };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        this.spr.removeShader(old);
        (cast this.spr.addShader(new GlowKey(colorsData)) : GlowKey);
    }

    public override function dispose(): Void {
        super.dispose();
        var deferred: Pkg_light_DarknessRemover = this.deferred;
        if (deferred != null && deferred.parent != null) {
            deferred.parent.removeChild(deferred);
        }
        var specular: HSprite = this.specular;
        if (specular != null && specular.parent != null) {
            specular.parent.removeChild(specular);
        }
        this.holes = null;
    }

    public function getLightRadius(): Float {
        if (this.permanent) {
            return this.maxRadius;
        }
        var getRatio: Float = this.cd._getRatio(132120576);
        if (en.inter.DarknessRemover.LOW_LIFE >= getRatio) {
            return en.inter.DarknessRemover.LOW_LIFE * this.maxRadius;
        }
        return this.maxRadius * this.cd._getRatio(132120576);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function turnOn(): Void {
        if (this.depleted || this.active) {
            return;
        }
        this.active = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(132120576, (cast 35) * this.cd.baseFps, false);
        this.updateSprite();
        this._level.fx.darknessRemoverSpawn(super.get_headX(), super.get_headY(), this.getLightRadius(), this.getParticuleColorBright());
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/crypt_light.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
    }

    public function getLightColor(): Int {
        if (this.permanent) {
            return 16351007;
        }
        var value: Float = 1.0 - this.cd._getRatio(132120576);
        var value2: Float = 5950668 >>> 16;
        var value3: Float = value2 + ((16733782 >>> 16) - value2) * value;
        var value4: Float = 5950668 >>> 8 & 255;
        var value5: Float = value4 + ((16733782 >>> 8 & 255) - value4) * value;
        var value6: Float = 5950668 & 255;
        var value7: Float = value6 + ((16733782 & 255) - value6) * value;
        return Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
    }

    public function getParticuleColor(): Int {
        if (this.permanent) {
            return 15524451;
        }
        var value: Float = 1.0 - this.cd._getRatio(132120576);
        var value2: Float = 6716912 >>> 16;
        var value3: Float = value2 + ((16733782 >>> 16) - value2) * value;
        var value4: Float = 6716912 >>> 8 & 255;
        var value5: Float = value4 + ((16733782 >>> 8 & 255) - value4) * value;
        var value6: Float = 6716912 & 255;
        var value7: Float = value6 + ((16733782 & 255) - value6) * value;
        return Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) << 16 | Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
    }

    public function getParticuleColorBright(): Int {
        var particuleColor: Int = this.getParticuleColor();
        var n: Int = particuleColor >> 16 & 255;
        var n2: Int = particuleColor >> 8 & 255;
        var n3: Int = particuleColor & 255;
        var white: { var b: Int; var g: Int; var r: Int; } = Color.WHITE;
        var ratio = 0.2;
        ratio = if (ratio < 0.0) 0.0 else if (1.0 < ratio) 1.0 else ratio;
        var r = Std.int(n + (white.r - n) * ratio);
        var g = Std.int(n2 + (white.g - n2) * ratio);
        var b = Std.int(n3 + (white.b - n3) * ratio);
        return r << 16 | g << 8 | b;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var r: Float = this.getLightRadius();
        this.specular.set_visible(!this.depleted);
        var specular: HSprite = this.specular;
        specular.posChanged = true;
        var x: Float;
        if (this.spr != null) {
            x = this.spr.x;
        } else {
            x = (this.cx + this.xr) * 24.0;
        }
        @:bypassAccessor specular.x = x;
        specular.posChanged = true;
        var y: Float;
        if (this.spr != null) {
            y = this.spr.y;
        } else {
            y = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor specular.y = y;
        this.deferred.set_visible(this.active && !this.depleted);
        if (this.active && !this.depleted) {
            var deferred2: Pkg_light_DarknessRemover = this.deferred;
            var moved862: Float = (super.get_headX() + Math.cos(pr.Game.ME.ftime * 0.02) * 3.0);
            deferred2.posChanged = true;
            @:bypassAccessor deferred2.x = moved862;
            var deferred3: Pkg_light_DarknessRemover = this.deferred;
            var moved1062: Float = (super.get_headY() + Math.sin(pr.Game.ME.ftime * 0.011) * 3.0);
            deferred3.posChanged = true;
            @:bypassAccessor deferred3.y = moved1062;
            var flag: Bool = ({ var vp: Viewport = this._level.viewport; var sx: Float = this.deferred.x; var sy: Float = this.deferred.y; var rad: Int = Std.int(this.getLightRadius()); var dx: Float = sx - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + rad : Float) >= adx && ({ var dy: Float = sy - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + rad : Float); }); });
            if (flag && !this.cd._hasSetF(442499072, 0.1 * this.cd.baseFps, false)) {
                this._level.fx.darknessRemoverRadius(this.deferred.x, this.deferred.y, this.getLightRadius(), this.getParticuleColor());
            }
            var i: Int = 0;
            for (c in this.holes) {
                c.s.set_visible(true);
                var cS2: HSprite;
                cS2 = c.s;
                var moved2175: Float = Math.cos(pr.Game.ME.ftime * 0.02 + i * 1.5) * 3.0;
                cS2.posChanged = true;
                @:bypassAccessor cS2.x = moved2175;
                var cS3: HSprite;
                cS3 = c.s;
                var moved2350: Float = Math.sin(pr.Game.ME.ftime * 0.011 + i * 1.5) * 3.0;
                cS3.posChanged = true;
                @:bypassAccessor cS3.y = moved2350;
                var cS4: HSprite;
                cS4 = c.s;
                var spin: Float = super.get_tmod() * c.dr;
                cS4.posChanged = true;
                @:bypassAccessor cS4.rotation += spin;
                var cS5: HSprite;
                cS5 = c.s;
                var value: Float;
                value = 2.0 * r * c.scale;
                var cS: HSprite;
                cS = c.s;
                var iPoint: h2d.col.IPoint;
                if (!cS.destroyed && cS.lib != null && cS.groupName != null && cS.frameData != null) {
                    var frameData: FrameData;
                    frameData = cS.frameData;
                    cS.rawTile.setPosition(frameData.x, frameData.y);
                    cS.rawTile.setSize(frameData.wid, frameData.hei);
                    var realX2: Float;
                    realX2 = frameData.realX;
                    var realY2: Float;
                    realY2 = frameData.realY;
                    var realWid: Float = frameData.realWid;
                    var realHei: Float = frameData.realHei;
                    iPoint = new h2d.col.IPoint();
                    var owner3822 = cS.pivot;
                    if (!owner3822.isUndefined && !owner3822.usingFactor) {
                        @:bypassAccessor iPoint.x = -Std.int(cS.pivot.coordX + realX2);
                        @:bypassAccessor iPoint.y = -Std.int(cS.pivot.coordY + realY2);
                    } else {
                        var owner4015 = cS.pivot;
                        if (!owner4015.isUndefined && owner4015.usingFactor) {
                                                        @:bypassAccessor iPoint.x = -Std.int(realWid * cS.pivot.centerFactorX + realX2);
                            @:bypassAccessor iPoint.y = -Std.int(realHei * cS.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float = cS.rawTile.width;
                    var rawTileHeight: Float = cS.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    var pv1 = cS.pivot;
                    if (!pv1.isUndefined && !pv1.usingFactor) {
                        @:bypassAccessor iPoint.x = -Std.int(cS.pivot.coordX);
                        @:bypassAccessor iPoint.y = -Std.int(cS.pivot.coordY);
                    } else {
                        var pv2 = cS.pivot;
                        if (!pv2.isUndefined && pv2.usingFactor) {
                            @:bypassAccessor iPoint.x = -Std.int(rawTileWidth * cS.pivot.centerFactorX);
                            @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * cS.pivot.centerFactorY);
                        }
                    }
                }
                cS.rawTile.dx = iPoint.x;
                cS.rawTile.dy = iPoint.y;
                var scaleX: Float;
                scaleX = value / (cS.rawTile.width - 40);
                cS5.posChanged = true;
                @:bypassAccessor cS5.scaleX = scaleX;
                cS5.posChanged = true;
                @:bypassAccessor cS5.scaleY = scaleX;
                i++;
            }
            var flag2: Bool = ({ var vp: Viewport = this._level.viewport; var pad: Int = 100; var dx: Float = (this.cx + this.xr) * 24.0 - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + pad : Float) >= adx && ({ var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + pad : Float); }); }) && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false) && ({ var vp: Viewport = this._level.viewport; var pad: Int = 100; var dx: Float = this.deferred.x - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + pad : Float) >= adx && ({ var dy: Float = this.deferred.y - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + pad : Float); }); });
            if (flag2) {
                if (this.permanent) {
                    this._level.fx.darknessRemoverCore(this.deferred.x, this.deferred.y, r, this.getParticuleColor(), 1.0);
                    this._level.fx.darknessRemoverGlassSphere(super.get_headX(), super.get_headY(), 20.0, this.getParticuleColorBright(), true);
                } else {
                    this._level.fx.darknessRemoverCore((this.cx + this.xr) * 24.0 + Math.cos(pr.Game.ME.ftime * 0.03), (this.cy + this.yr) * 24.0 - 45.0 + Math.sin(pr.Game.ME.ftime * 0.02), r, this.getParticuleColor(), 0.7);
                    this._level.fx.darknessRemoverGlassSphere((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 9.0, this.getParticuleColorBright(), false);
                }
            }
        } else {
            for (c in this.holes) {
                c.s.set_visible(false);
            }
        }
        if (!this.depleted && !this.active) {
            var flag3: Bool = ({ var vp: Viewport = this._level.viewport; var pad: Int = 100; var dx: Float = (this.cx + this.xr) * 24.0 - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + pad : Float) >= adx && ({ var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + pad : Float); }); });
            if (flag3 && !this.cd._hasSetF(444596224, 0.06 * this.cd.baseFps, false)) {
                this._level.fx.darknessRemoverOff((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 9.0, this.getParticuleColor());
            }
            var flag4: Bool = ({ var vp: Viewport = this._level.viewport; var dx: Float = (this.cx + this.xr) * 24.0 - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + 250 : Float) >= adx && ({ var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + 250 : Float); }); });
            if (flag4 && !this.cd._hasSetF(446693376, 0.06 * this.cd.baseFps, false)) {
                this._level.fx.darknessRemoverOffHelper((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 240.0, 11611730);
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var l: tool.EntityLight = this.cachedLights[0];
            l.offY = super.get_headY() - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
            if (!this.permanent && !this.active) {
                var intensity: Float;
                intensity = this.baseLightInt * (0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.8)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2));
                l.invalidateDebug = true;
                l.l.shader.intensity = intensity * l.globalAlpha;
                l.intensity = intensity;
            } else {
                if (!this.permanent && this.cd._getRatio(132120576) <= en.inter.DarknessRemover.LOW_LIFE) {
                    var intensity2: Float = this.baseLightInt * (0.85 + 0.15 * Math.cos(pr.Game.ME.ftime * 0.8)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2));
                        l.invalidateDebug = true;
                        l.l.shader.intensity = intensity2 * l.globalAlpha;
                        l.intensity = intensity2;
                } else if (!this.permanent) {
                    var intensity3: Float = this.baseLightInt * (0.92 + 0.08 * Math.cos(pr.Game.ME.ftime * 0.2)) * (0.9 + 0.1 * Math.sin(pr.Game.ME.ftime * 0.2));
                            l.invalidateDebug = true;
                            l.l.shader.intensity = intensity3 * l.globalAlpha;
                            l.intensity = intensity3;
                } else {
                    var intensity4: Float = this.baseLightInt * (0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.2)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.1));
                            l.invalidateDebug = true;
                            l.l.shader.intensity = intensity4 * l.globalAlpha;
                            l.intensity = intensity4;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        @:bypassAccessor this.dir = 1;
        if (!this.active && !this.depleted && !this.cd.fastCheck.exists(448790528)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (e == null) {
                        value2 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var value3: Float;
                        value3 = cx2 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var value4: Float;
                        value4 = value3 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var value5: Float;
                        value5 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var value6: Float;
                        value6 = value5 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var value7: Float;
                        value7 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var value8: Float;
                        value8 = value7 - 0.020833333333333332 * e.hei;
                        value2 = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    value = Math.sqrt(value2);
                }
                var tr0Var397_2: Bool;
                if (value <= 2.0) {
                    var flag: Bool;
                    var tr0Var165: LevelMap;
                    var tr0Var27: LevelMap;
                    var tr0Var251: LevelMap;
                    var tr0Var267: LevelMap;
                    var tr0Var40: LevelMap;
                    var tr0Var358: LevelMap;
                    var tr0Var390: Int;
                    var tr0Var651: Int;
                    var tr0RtFlag0:Bool = false;
                    var tr0RtLimit0:Null<Int> = null;
                    var tr0RtOwner0:Entity = this;
                    var tr0Var24: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0Var22: LevelMap = (this._level == null ? null : this._level.map);
                        var tr0HCx: Int = e.cx;
                        var tr0HCy: Int = e.cy;
                        tr0Var24 = tr0Var22.hasColl(tr0HCx, tr0HCy);
                    } else {
                        tr0Var24 = false;
                    }
                    if (tr0Var24) {
                        tr0Var397_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0RtLimit0 != null) {
                            var tr0Var163: Int = tr0Var132;
                            var tr0Var34: Int = tr0Var140;
                            var tr0Var35: Int = tr0Var149;
                            var tr0Var36: Int = tr0Var162;
                            if ((this : Entity)._level == null) {
                                tr0Var165 = null;
                            } else {
                                tr0Var165 = (this : Entity)._level.map;
                            }
                            var tr0Var42: Bool;
                            if (!(tr0Var132 >= 0 && tr0Var132 < tr0Var165.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var165.hei) || tr0Var165.hasColl(tr0Var132, tr0Var140) && tr0Var165.collisions[tr0Var132 + tr0Var140 * tr0Var165.wid] & 4 == 0) {
                                if (tr0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var27 = null;
                                    } else {
                                        tr0Var27 = (this : Entity)._level.map;
                                    }
                                    if (tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var27.hei) {
                                        if (tr0Var27.collisions[tr0Var132 + tr0Var140 * tr0Var27.wid] & 8 != 0) {
                                            if (tr0Var27.hasColl(tr0Var132, tr0Var140 + 1)) {
                                                var tr0RtIndex = tr0Var140 - 1;
                                                tr0Var42 = tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var27.hei && tr0Var27.collisions[tr0Var132 + (tr0RtIndex) * tr0Var27.wid] & 512 != 0;
                                            } else {
                                                tr0Var42 = true;
                                            }
                                        } else {
                                            tr0Var42 = false;
                                        }
                                    } else {
                                        tr0Var42 = false;
                                    }
                                } else {
                                    tr0Var42 = false;
                                }
                            } else {
                                tr0Var42 = true;
                            }
                            var tr0Var45: Bool;
                            if (!tr0Var42) {
                                if ((this : Entity)._level == null) {
                                    tr0Var251 = null;
                                } else {
                                    tr0Var251 = (this : Entity)._level.map;
                                }
                                var tr0Var253: Int = cast(tr0RtLimit0, Int);
                                var tr0Var256: Int = tr0Var132 + tr0Var140 * tr0Var251.wid;
                                if (tr0Var256 >= tr0Var251.fastSpots.length) {
                                    tr0Var45 = false;
                                } else {
                                    var tr0Var46: SpotFlags = tr0Var251.fastSpots[tr0Var256];
                                    if (tr0Var46 != null && (tr0Var253 > 31 ? tr0Var46.high : tr0Var46.low) & 1 << tr0Var253 != 0) { tr0Var45 = true; } else { tr0Var45 = false; }
                                }
                            } else {
                                tr0Var45 = true;
                            }
                            var tr0Var377: Bool;
                            if (tr0Var45) {
                                if ((this : Entity)._level == null) {
                                    tr0Var267 = null;
                                } else {
                                    tr0Var267 = (this : Entity)._level.map;
                                }
                                var tr0Var49: Bool;
                                if (!(tr0Var149 >= 0 && tr0Var149 < tr0Var267.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var267.hei) || tr0Var267.hasColl(tr0Var149, tr0Var162) && tr0Var267.collisions[tr0Var149 + tr0Var162 * tr0Var267.wid] & 4 == 0) {
                                    if (tr0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0Var40 = null;
                                        } else {
                                            tr0Var40 = (this : Entity)._level.map;
                                        }
                                        if (tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var40.hei) {
                                            if (tr0Var40.collisions[tr0Var149 + tr0Var162 * tr0Var40.wid] & 8 != 0) {
                                                if (tr0Var40.hasColl(tr0Var149, tr0Var162 + 1)) {
                                                    var tr0RtIndex = tr0Var162 - 1;
                                                    tr0Var49 = tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var40.hei && tr0Var40.collisions[tr0Var149 + (tr0RtIndex) * tr0Var40.wid] & 512 != 0;
                                                } else {
                                                    tr0Var49 = true;
                                                }
                                            } else {
                                                tr0Var49 = false;
                                            }
                                        } else {
                                            tr0Var49 = false;
                                        }
                                    } else {
                                        tr0Var49 = false;
                                    }
                                } else {
                                    tr0Var49 = true;
                                }
                                var tr0Var50: Bool;
                                if (!tr0Var49) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var358 = null;
                                    } else {
                                        tr0Var358 = (this : Entity)._level.map;
                                    }
                                    var tr0Var360: Int = cast(tr0RtLimit0, Int);
                                    var tr0Var363: Int = tr0Var149 + tr0Var162 * tr0Var358.wid;
                                    if (tr0Var363 >= tr0Var358.fastSpots.length) {
                                        tr0Var50 = false;
                                    } else {
                                        var tr0Var368: SpotFlags = tr0Var358.fastSpots[tr0Var363];
                                        if (tr0Var368 != null && (tr0Var360 > 31 ? tr0Var368.high : tr0Var368.low) & 1 << tr0Var360 != 0) { tr0Var50 = true; } else { tr0Var50 = false; }
                                    }
                                } else {
                                    tr0Var50 = true;
                                }
                                tr0Var377 = !tr0Var50;
                            } else {
                                tr0Var377 = true;
                            }
                            if (tr0Var377) {
                                tr0Var397_2 = false;
                            } else {
                                var tr0Var380: Int = tr0Var162 - tr0Var140;
                                var tr0Var381: Int = tr0Var149 - tr0Var132;
                                var tr0Var383: Int = (tr0Var380 < 0 ? -tr0Var380 : tr0Var380);
                                var tr0Var385: Int = (tr0Var381 < 0 ? -tr0Var381 : tr0Var381);
                                var tr0Var386: Bool = tr0Var383 > tr0Var385;
                                if (tr0Var386) {
                                    tr0Var163 = tr0Var140;
                                    tr0Var34 = tr0Var132;
                                    tr0Var35 = tr0Var162;
                                    tr0Var36 = tr0Var149;
                                }
                                if (tr0Var35 < tr0Var163) {
                                    var tr0Var387: Int = tr0Var163;
                                    tr0Var163 = tr0Var35;
                                    tr0Var35 = tr0Var387;
                                    var tr0Var388: Int = tr0Var34;
                                    tr0Var34 = tr0Var36;
                                    tr0Var36 = tr0Var388;
                                }
                                var tr0Var389: Int = tr0Var35 - tr0Var163;
                                var tr0Var390: Int = tr0Var36 - tr0Var34;
                                var tr0Var392T: Int = (tr0Var390 < 0 ? -tr0Var390 : tr0Var390);
                                var tr0Var392: Int = Math.floor(tr0Var392T);
                                var tr0Var396: Int = Math.floor(tr0Var389 / 2.0);
                                var tr0Var54: Int = tr0Var34;
                                var tr0Var55: Int = (tr0Var34 < tr0Var36 ? 1 : -1);
                                var tr0Var397: Bool = true;
                                if (tr0Var386) {
                                    for (tr0Var398 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var400: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var63: Bool;
                                        if (!(tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei) || (tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei ? tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 1 != 0 : true) && tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var433: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var433.hei) {
                                                    if (tr0Var433.collisions[tr0Var54 + tr0Var398 * tr0Var433.wid] & 8 != 0) {
                                                        if (tr0Var433.hasColl(tr0Var54, tr0Var398 + 1)) {
                                                            var tr0RtIndex = tr0Var398 - 1;
                                                            tr0Var63 = tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var433.hei && tr0Var433.collisions[tr0Var54 + (tr0RtIndex) * tr0Var433.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var63 = true;
                                                        }
                                                    } else {
                                                        tr0Var63 = false;
                                                    }
                                                } else {
                                                    tr0Var63 = false;
                                                }
                                            } else {
                                                tr0Var63 = false;
                                            }
                                        } else {
                                            tr0Var63 = true;
                                        }
                                        var tr0Var65: Bool;
                                        if (!tr0Var63) {
                                            var tr0Var487: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var489: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var492: Int = tr0Var54 + tr0Var398 * tr0Var487.wid;
                                            if (tr0Var492 >= tr0Var487.fastSpots.length) {
                                                tr0Var65 = false;
                                            } else {
                                                var tr0Var497: SpotFlags = tr0Var487.fastSpots[tr0Var492];
                                                if (tr0Var497 != null && (tr0Var489 > 31 ? tr0Var497.high : tr0Var497.low) & 1 << tr0Var489 != 0) { tr0Var65 = true; } else { tr0Var65 = false; }
                                            }
                                        } else {
                                            tr0Var65 = true;
                                        }
                                        if (!tr0Var65) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                } else {
                                    for (tr0Var514 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var516: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var607: Bool;
                                        if (!(tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei) || (tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei ? tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 1 != 0 : true) && tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var552: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var552.hei) {
                                                    if (tr0Var552.collisions[tr0Var514 + tr0Var54 * tr0Var552.wid] & 8 != 0) {
                                                        if (tr0Var552.hasColl(tr0Var514, tr0Var54 + 1)) {
                                                            var tr0RtIndex = tr0Var54 - 1;
                                                            tr0Var607 = tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var552.hei && tr0Var552.collisions[tr0Var514 + (tr0RtIndex) * tr0Var552.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var607 = true;
                                                        }
                                                    } else {
                                                        tr0Var607 = false;
                                                    }
                                                } else {
                                                    tr0Var607 = false;
                                                }
                                            } else {
                                                tr0Var607 = false;
                                            }
                                        } else {
                                            tr0Var607 = true;
                                        }
                                        var tr0Var617: Bool;
                                        if (!tr0Var607) {
                                            var tr0Var609: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var611: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var614: Int = tr0Var514 + tr0Var54 * tr0Var609.wid;
                                            if (tr0Var614 >= tr0Var609.fastSpots.length) {
                                                tr0Var617 = false;
                                            } else {
                                                var tr0Var620: SpotFlags = tr0Var609.fastSpots[tr0Var614];
                                                if (tr0Var620 != null && (tr0Var611 > 31 ? tr0Var620.high : tr0Var620.low) & 1 << tr0Var611 != 0) { tr0Var617 = true; } else { tr0Var617 = false; }
                                            }
                                        } else {
                                            tr0Var617 = true;
                                        }
                                        if (!tr0Var617) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                }
                                tr0Var397_2 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                tr0Var397_2 = false;
                            } else {
                                var tr0Var641: Int = tr0Var162 - tr0Var140;
                                var tr0Var642: Int = tr0Var149 - tr0Var132;
                                var tr0Var644: Int = (tr0Var641 < 0 ? -tr0Var641 : tr0Var641);
                                var tr0Var646: Int = (tr0Var642 < 0 ? -tr0Var642 : tr0Var642);
                                var tr0Var647: Bool = tr0Var644 > tr0Var646;
                                if (tr0Var647) {
                                    tr0Var634 = tr0Var140;
                                    tr0Var635 = tr0Var132;
                                    tr0Var636 = tr0Var162;
                                    tr0Var637 = tr0Var149;
                                }
                                if (tr0Var636 < tr0Var634) {
                                    var tr0Var648: Int = tr0Var634;
                                    tr0Var634 = tr0Var636;
                                    tr0Var636 = tr0Var648;
                                    var tr0Var649: Int = tr0Var635;
                                    tr0Var635 = tr0Var637;
                                    tr0Var637 = tr0Var649;
                                }
                                var tr0Var650: Int = tr0Var636 - tr0Var634;
                                var tr0Var651: Int = tr0Var637 - tr0Var635;
                                var tr0Var655T: Int = (tr0Var651 < 0 ? -tr0Var651 : tr0Var651);
                                var tr0Var655: Int = Math.floor(tr0Var655T);
                                var tr0Var659: Int = Math.floor(tr0Var650 / 2.0);
                                var tr0Var660: Int = tr0Var635;
                                var tr0Var661: Int = (tr0Var635 < tr0Var637 ? 1 : -1);
                                var tr0Var662: Bool = true;
                                if (tr0Var647) {
                                    for (tr0Var666 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var660, tr0Var666)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                } else {
                                    for (tr0Var676 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var676, tr0Var660)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                }
                                tr0Var397_2 = tr0Var662;
                            }
                        }
                    }
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    var found: Bool;
                    found = false;
                    var level2: pr.Level;
                    level2 = this._level;
                    var entitiesByClass: haxe.ds.IntMap<Dynamic>;
                    entitiesByClass = this._level.entitiesByClass;
                    var inlineL41: Dynamic;
                    inlineL41 = pr.Level.inlineL41(entitiesByClass, 47871);
                    for (e1 in (cast inlineL41 : Array<en.inter.DarknessRemover>)) {
                        var flag2: Bool;
                        if (e1 != this && e1.active) {
                            var value9: Float;
                            if (e1 == null) {
                                value9 = 99999.0;
                            } else {
                                var cx6: Int;
                                cx6 = this.cx;
                                var cx7: Float;
                                cx7 = this.cx;
                                var xr4: Float;
                                xr4 = this.xr;
                                var value10: Float;
                                value10 = (cx7 + this.xr) * 24.0;
                                var cy6: Int;
                                cy6 = this.cy;
                                var cy7: Float;
                                cy7 = this.cy;
                                var yr4: Float;
                                yr4 = this.yr;
                                var value11: Float;
                                value11 = (cy7 + this.yr) * 24.0;
                                var hei4: Float;
                                hei4 = this.hei;
                                var value12: Float;
                                value12 = value11 - this.hei * 0.5;
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var value13: Float;
                                value13 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Cy: Int;
                                e1Cy = e1.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e1.cy;
                                var e1Yr: Float;
                                e1Yr = e1.yr;
                                var value14: Float;
                                value14 = (e1Cy2 + e1.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var value15: Float;
                                value15 = e1.hei * 0.5;
                                value9 = Math.sqrt((value10 - value13) * (value10 - value13) + (value12 - (value14 - value15)) * (value12 - (value14 - value15)));
                            }
                            flag2 = value9 <= e1.getLightRadius() * 1.1;
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            found = true;
                            break;
                        }
                    }
                    if (!found) {
                        this.turnOn();
                    }
                }
            }
        }
        if (this.active) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var value16: Float;
                if (e == null) {
                    value16 = 99999.0;
                } else {
                    var cx8: Int;
                    cx8 = this.cx;
                    var cx9: Float;
                    cx9 = this.cx;
                    var xr5: Float;
                    xr5 = this.xr;
                    var value17: Float;
                    value17 = (cx9 + this.xr) * 24.0;
                    var cy8: Int;
                    cy8 = this.cy;
                    var cy9: Float;
                    cy9 = this.cy;
                    var yr5: Float;
                    yr5 = this.yr;
                    var value18: Float;
                    value18 = (cy9 + this.yr) * 24.0;
                    var hei5: Float;
                    hei5 = this.hei;
                    var value19: Float;
                    value19 = value18 - this.hei * 0.5;
                    var eCx7: Int;
                    eCx7 = e.cx;
                    var eCx8: Float;
                    eCx8 = e.cx;
                    var eXr3: Float;
                    eXr3 = e.xr;
                    var value20: Float;
                    value20 = (eCx8 + e.xr) * 24.0;
                    var eCy7: Int;
                    eCy7 = e.cy;
                    var eCy8: Float;
                    eCy8 = e.cy;
                    var eYr3: Float;
                    eYr3 = e.yr;
                    var value22: Float;
                    value22 = (eCy8 + e.yr) * 24.0;
                    var eHei3: Float;
                    eHei3 = e.hei;
                    var value23: Float;
                    value23 = e.hei * 0.5;
                    value16 = Math.sqrt((value17 - value20) * (value17 - value20) + (value19 - (value22 - value23)) * (value19 - (value22 - value23)));
                }
                if (this.getLightRadius() + e.radius >= value16) {
                    e.reduceDarkness(0.2);
                }
            }
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Null<Int> = 3;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
            var flag3: Bool;
            if (null != null) {
                flag3 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag3 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag3 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag3 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (!flag3 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || levelMap.infos.group == 3 || levelMap.infos.group == 1) || !this.permanent && this.active && !this.cd.fastCheck.exists(132120576)) {
                this.depleted = true;
                this.active = false;
                this.isAlwaysUpdated = false;
                super.removeAllLights(false);
                this.updateSprite();
                this._level.fx.darknessRemoverVanish(super.get_headX(), super.get_headY(), 48.0, 2699335, null);
                this._level.fx.brokenGlass(super.get_headX(), super.get_headY());
                var lightColor: Int;
                lightColor = this.getLightColor();
                var value21: Null<Float>;
                value21 = cast 1;
                if (value21 == null) {
                    value21 = 1.0;
                }
                FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, lightColor, 120.0, value21, null, null);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var n2: Null<Int>;
                n2 = 3;
                var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps2 = levelMap2.infos.flagsProps;
                var flag4: Bool;
                if (null != null) {
                    flag4 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag4 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (n2 != null) {
                            flag4 = infosFlagsProps2.gameplayFlags & 1 << cast(n2, Int) != 0;
                        } else {
                            if (null != null) {
                                flag4 = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                flag4 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (!flag4 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || levelMap2.infos.group == 3 || levelMap2.infos.group == 1)) {
                    super.destroy();
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DarknessRemover.__eclids;
    }
}
