// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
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
        var maxRadius: Float = (r == null ? (cast Const.value0("FreeDarknessRemover")) * 24.0 * (0.9 + Math.random() * 0.20000000000000007) : cast(r, Float) * 24.0);
        this.maxRadius = maxRadius;
        this.onScreenPadding = 300;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        super.initSprite(assetsGameElements, "empty", 0.5, cast 1, dpRoomBack, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        this.updateSprite();
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        this.deferred = new Pkg_light_DarknessRemover(null);
        this._level.scroller.addChildAt(this.deferred, Const.DP_FOREGROUND);
        this.holes = ([] : Array<{ var dr: Float; var s: HSprite; var scale: Float; }>);
        var s: HSprite = Assets.fx.h_get("fxDarknessHalo", __dcNs, this.deferred);
        var sPivot2: SpritePivot = s.pivot;
        sPivot2.centerFactorX = 0.5;
        sPivot2.centerFactorY = 0.5;
        sPivot2.usingFactor = true;
        sPivot2.isUndefined = false;
        var rotation: Float = Math.random() * 6.28;
        s.rotation = rotation;
        s.alpha = 0.6;
        this.holes.push(cast { s: s, dr: 0.004 + Math.random() * 0.001, scale: 1.0 });
        var s2: HSprite = Assets.fx.h_get("fxDarknessHalo", __dcNs, this.deferred);
        var s1Pivot2: SpritePivot = s2.pivot;
        s1Pivot2.centerFactorX = 0.5;
        s1Pivot2.centerFactorY = 0.5;
        s1Pivot2.usingFactor = true;
        s1Pivot2.isUndefined = false;
        var rotation2: Float = Math.random() * 6.28;
        s2.rotation = rotation2;
        s2.alpha = 0.6;
        this.holes.push(cast { s: s2, dr: (0.004 + Math.random() * 0.001) * 2.0, scale: 0.85 });
        var s3: HSprite = Assets.fx.h_get("fxDarknessHalo", __dcNs, this.deferred);
        var s11Pivot2: SpritePivot = s3.pivot;
        s11Pivot2.centerFactorX = 0.5;
        s11Pivot2.centerFactorY = 0.5;
        s11Pivot2.usingFactor = true;
        s11Pivot2.isUndefined = false;
        var rotation3: Float = Math.random() * 6.28;
        s3.rotation = rotation3;
        s3.alpha = 0.6;
        this.holes.push(cast { s: s3, dr: (0.004 + Math.random() * 0.001) * 3.0, scale: 0.7 });
        s = Assets.fx.h_get("fxDarknessHalo", __dcNs, this.deferred);
        var sPivot4: SpritePivot = s.pivot;
        sPivot4.centerFactorX = 0.5;
        sPivot4.centerFactorY = 0.5;
        sPivot4.usingFactor = true;
        sPivot4.isUndefined = false;
        var rotation4: Float = Math.random() * 6.28;
        s.rotation = rotation4;
        s.alpha = 0.6;
        this.holes.push(cast { s: s, dr: (0.004 + Math.random() * 0.001) * 4.0, scale: 0.55 });
        var hSprite: HSprite = Assets.gameElements.h_get((this.permanent ? "steleCurseBigSpec" : "steleCurseSmallSpec"), 0, 0.5, 1, __dcNs, __dcNp);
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
            for (e in this._level.getEntities(en.inter.DarknessRemover)) {
                var inRange: Bool;
                if (e != this) {
                    var eCellX: Float = e.cx + e.xr;
                    var eCenterY: Float = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var value3: Float = this.cx + 0.5;
                    var value4: Float = this.cy + 0.5;
                    inRange = Math.sqrt((eCellX - value3) * (eCellX - value3) + (eCenterY - value4) * (eCenterY - value4)) <= 4.0;
                } else {
                    inRange = false;
                }
                if (inRange && e.active) {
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
        var getRatio: Float = this.cd.getRatio("alive");
        if (en.inter.DarknessRemover.LOW_LIFE >= getRatio) {
            return en.inter.DarknessRemover.LOW_LIFE * this.maxRadius;
        }
        return this.maxRadius * this.cd.getRatio("alive");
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
        cd2.setF("alive", (cast Const.value1("FreeDarknessRemover")) * this.cd.baseFps, false);
        this.updateSprite();
        this._level.fx.darknessRemoverSpawn(super.get_headX(), super.get_headY(), this.getLightRadius(), this.getParticuleColorBright());
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.crypt_light, super.get_headX(), super.get_headY(), null, null, null);
    }

    public function getLightColor(): Int {
        if (this.permanent) {
            return Const.color("PermaDR_Light");
        }
        var value: Float = 1.0 - this.cd.getRatio("alive");
        var red: Float = 5950668 >>> 16;
        var mixedRed: Float = red + ((16733782 >>> 16) - red) * value;
        var green: Float = 5950668 >>> 8 & 255;
        var mixedGreen: Float = green + ((16733782 >>> 8 & 255) - green) * value;
        var value6: Float = 5950668 & 255;
        var value7: Float = value6 + ((16733782 & 255) - value6) * value;
        return Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
    }

    public function getParticuleColor(): Int {
        if (this.permanent) {
            return Const.color("PermaDR_Parts");
        }
        var value: Float = 1.0 - this.cd.getRatio("alive");
        var red: Float = 6716912 >>> 16;
        var mixedRed: Float = red + ((16733782 >>> 16) - red) * value;
        var green: Float = 6716912 >>> 8 & 255;
        var mixedGreen: Float = green + ((16733782 >>> 8 & 255) - green) * value;
        var value6: Float = 6716912 & 255;
        var value7: Float = value6 + ((16733782 & 255) - value6) * value;
        return Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) << 16 | Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) << 8 | Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0)));
    }

    public function getParticuleColorBright(): Int {
        var particuleColor: Int = this.getParticuleColor();
        var red: Int = particuleColor >> 16 & 255;
        var green: Int = particuleColor >> 8 & 255;
        var blue: Int = particuleColor & 255;
        var white: { var b: Int; var g: Int; var r: Int; } = Color.WHITE;
        var ratio = 0.2;
        ratio = if (ratio < 0.0) 0.0 else if (1.0 < ratio) 1.0 else ratio;
        var r = Std.int(red + (white.r - red) * ratio);
        var g = Std.int(green + (white.g - green) * ratio);
        var b = Std.int(blue + (white.b - blue) * ratio);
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
            if (flag && !this.cd.hasSetS("radiusFx", 0.1, false)) {
                this._level.fx.darknessRemoverRadius(this.deferred.x, this.deferred.y, this.getLightRadius(), this.getParticuleColor());
            }
            var i: Int = 0;
            for (c in this.holes) {
                c.s.set_visible(true);
                var cS2: HSprite = c.s;
                var moved2175: Float = Math.cos(pr.Game.ME.ftime * 0.02 + i * 1.5) * 3.0;
                cS2.posChanged = true;
                @:bypassAccessor cS2.x = moved2175;
                var cS3: HSprite = c.s;
                var moved2350: Float = Math.sin(pr.Game.ME.ftime * 0.011 + i * 1.5) * 3.0;
                cS3.posChanged = true;
                @:bypassAccessor cS3.y = moved2350;
                var cS4: HSprite = c.s;
                var spin: Float = super.get_tmod() * c.dr;
                cS4.posChanged = true;
                @:bypassAccessor cS4.rotation += spin;
                var cS5: HSprite = c.s;
                var value: Float = 2.0 * r * c.scale;
                var cS: HSprite = c.s;
                var iPoint: h2d.col.IPoint;
                if (!cS.destroyed && cS.lib != null && cS.groupName != null && cS.frameData != null) {
                    var frameData: FrameData;
                    frameData = cS.frameData;
                    cS.rawTile.setPosition(frameData.x, frameData.y);
                    cS.rawTile.setSize(frameData.wid, frameData.hei);
                    var realX2: Float = frameData.realX;
                    var realY2: Float = frameData.realY;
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
                var scaleX: Float = value / (cS.rawTile.width - 40);
                cS5.posChanged = true;
                @:bypassAccessor cS5.scaleX = scaleX;
                cS5.posChanged = true;
                @:bypassAccessor cS5.scaleY = scaleX;
                i++;
            }
            var flag2: Bool = ({ var vp: Viewport = this._level.viewport; var pad: Int = 100; var dx: Float = (this.cx + this.xr) * 24.0 - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + pad : Float) >= adx && ({ var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + pad : Float); }); }) && !this.cd.hasSetS("fx", 0.06, false) && ({ var vp: Viewport = this._level.viewport; var pad: Int = 100; var dx: Float = this.deferred.x - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + pad : Float) >= adx && ({ var dy: Float = this.deferred.y - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + pad : Float); }); });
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
            if (flag3 && !this.cd.hasSetS("offFx", 0.06, false)) {
                this._level.fx.darknessRemoverOff((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 9.0, this.getParticuleColor());
            }
            var flag4: Bool = ({ var vp: Viewport = this._level.viewport; var dx: Float = (this.cx + this.xr) * 24.0 - vp.x; var adx: Float = dx < 0 ? -dx : dx; ((vp.wid >> 1) + 250 : Float) >= adx && ({ var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - vp.y; (dy < 0 ? -dy : dy) <= ((vp.hei >> 1) + 250 : Float); }); });
            if (flag4 && !this.cd.hasSetS("helperFx", 0.06, false)) {
                this._level.fx.darknessRemoverOffHelper((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 240.0, 11611730);
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var l: tool.EntityLight = this.cachedLights[0];
            l.offY = super.get_headY() - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
            if (!this.permanent && !this.active) {
                var intensity: Float = this.baseLightInt * (0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.8)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2));
                l.invalidateDebug = true;
                l.l.shader.intensity = intensity * l.globalAlpha;
                l.intensity = intensity;
            } else {
                if (!this.permanent && this.cd.getRatio("alive") <= en.inter.DarknessRemover.LOW_LIFE) {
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
        this.dir = 1;
        if (!this.active && !this.depleted && !this.cd.has("autoTurn")) {
            for (e in this._level.getEntities(en.Hero)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx3: Int = this.cx;
                        var cx2: Float = this.cx;
                        var xr2: Float = this.xr;
                        var value3: Float = cx2 + this.xr;
                        var eCx: Int = e.cx;
                        var eCx2: Float = e.cx;
                        var eXr: Float = e.xr;
                        var value4: Float = value3 - (eCx2 + e.xr);
                        var cy2: Int = this.cy;
                        var cy3: Float = this.cy;
                        var yr2: Float = this.yr;
                        var value5: Float = cy3 + this.yr;
                        var hei2: Float = this.hei;
                        var value6: Float = value5 - 0.020833333333333332 * this.hei;
                        var eCy: Int = e.cy;
                        var eCy2: Float = e.cy;
                        var eYr: Float = e.yr;
                        var value7: Float = eCy2 + e.yr;
                        var eHei: Float = e.hei;
                        var value8: Float = value7 - 0.020833333333333332 * e.hei;
                        distSq = value4 * value4 + (value6 - value8) * (value6 - value8);
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr0Var397_2: Bool;
                if (dist <= 2.0) {
                    tr0Var397_2 = this.sightCheck(e);
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    var found: Bool = false;
                    var level2: pr.Level = this._level;
                    var entitiesByClass: haxe.ds.IntMap<Dynamic>;
                    entitiesByClass = this._level.entitiesByClass;
                    var value: Dynamic = (cast entitiesByClass.get(47871));
                    for (e in (cast value : Array<en.inter.DarknessRemover>)) {
                        var flag2: Bool;
                        if (e != this && e.active) {
                            var dist: Float;
                            if (e == null) {
                                dist = 99999.0;
                            } else {
                                var cx6: Int = this.cx;
                                var cx7: Float = this.cx;
                                var xr4: Float = this.xr;
                                var value10: Float = (cx7 + this.xr) * 24.0;
                                var cy6: Int = this.cy;
                                var cy7: Float = this.cy;
                                var yr4: Float = this.yr;
                                var value11: Float = (cy7 + this.yr) * 24.0;
                                var hei4: Float = this.hei;
                                var value12: Float = value11 - this.hei * 0.5;
                                var e1Cx: Int = e.cx;
                                var e1Cx2: Float = e.cx;
                                var e1Xr: Float = e.xr;
                                var value13: Float = (e1Cx2 + e.xr) * 24.0;
                                var e1Cy: Int = e.cy;
                                var e1Cy2: Float = e.cy;
                                var e1Yr: Float = e.yr;
                                var value14: Float = (e1Cy2 + e.yr) * 24.0;
                                var e1Hei: Float = e.hei;
                                var value15: Float = e.hei * 0.5;
                                dist = Math.sqrt((value10 - value13) * (value10 - value13) + (value12 - (value14 - value15)) * (value12 - (value14 - value15)));
                            }
                            flag2 = dist <= e.getLightRadius() * 1.1;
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
            for (e in this._level.getEntities(en.Hero)) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var cx8: Int = this.cx;
                    var cx9: Float = this.cx;
                    var xr5: Float = this.xr;
                    var value17: Float = (cx9 + this.xr) * 24.0;
                    var cy8: Int = this.cy;
                    var cy9: Float = this.cy;
                    var yr5: Float = this.yr;
                    var value18: Float = (cy9 + this.yr) * 24.0;
                    var hei5: Float = this.hei;
                    var value19: Float = value18 - this.hei * 0.5;
                    var eCx7: Int = e.cx;
                    var eCx8: Float = e.cx;
                    var eXr3: Float = e.xr;
                    var value20: Float = (eCx8 + e.xr) * 24.0;
                    var eCy7: Int = e.cy;
                    var eCy8: Float = e.cy;
                    var eYr3: Float = e.yr;
                    var value22: Float = (eCy8 + e.yr) * 24.0;
                    var eHei3: Float = e.hei;
                    var value23: Float = e.hei * 0.5;
                    dist = Math.sqrt((value17 - value20) * (value17 - value20) + (value19 - (value22 - value23)) * (value19 - (value22 - value23)));
                }
                if (this.getLightRadius() + e.radius >= dist) {
                    e.reduceDarkness(0.2);
                }
            }
            var levelMap: LevelMap = this.getLevelMap();
            var n: Null<Int> = 3;
            var infosFlagsProps: Data.Level_flagsProps = levelMap.infos.flagsProps;
            var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
                || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
            if (!hasFlag && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || levelMap.infos.group == Data.Level_group.Challenge || levelMap.infos.group == Data.Level_group.Transition) || !this.permanent && this.active && !this.cd.has("alive")) {
                this.depleted = true;
                this.active = false;
                this.isAlwaysUpdated = false;
                super.removeAllLights(false);
                this.updateSprite();
                this._level.fx.darknessRemoverVanish(super.get_headX(), super.get_headY(), 48.0, 2699335, null);
                this._level.fx.brokenGlass(super.get_headX(), super.get_headY());
                var lightColor: Int = this.getLightColor();
                var value21: Null<Float> = cast 1;
                if (value21 == null) {
                    value21 = 1.0;
                }
                FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, lightColor, 120.0, value21, null, null);
                this._level.lAudio.playEventAt(hxd.Res.sfx.env.item_break1, super.get_headX(), super.get_headY(), null, null, null);
                var levelMap2: LevelMap = this.getLevelMap();
                var n2: Null<Int> = 3;
                var infosFlagsProps2: Data.Level_flagsProps = levelMap2.infos.flagsProps;
                var hasFlag: Bool = null != null ? infosFlagsProps2.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps2.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n2 != null ? infosFlagsProps2.gameplayFlags.toInt() & 1 << cast(n2, Int) != 0 : null != null ? infosFlagsProps2.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
                    || infosFlagsProps2.visualFlags.toInt() & 1 << cast(null, Int) != 0;
                if (!hasFlag && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || levelMap2.infos.group == Data.Level_group.Challenge || levelMap2.infos.group == Data.Level_group.Transition)) {
                    super.destroy();
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DarknessRemover.__eclids;
    }
}
