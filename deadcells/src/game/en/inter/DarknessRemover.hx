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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.DarknessRemover);

    public var deferred: Pkg_light_DarknessRemover;
    public var holes: Array<{ var dr: Float; var s: HSprite; var scale: Float; }>;
    public var specular: HSprite;
    public var baseLightInt: Float;
    public var permanent: Bool;
    public var active: Bool;
    public var depleted: Bool;
    public var maxRadius: Float;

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
        var var26: Float = (r == null ? (cast 8) * 24.0 * (0.9 + Math.random() * 0.20000000000000007) : cast(r, Float) * 24.0);
        this.maxRadius = var26;
        this.onScreenPadding = 300;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "empty", 0.5, cast 1, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var var67: Float = Math.random() * 6.28;
        s.posChanged = true;
        s.rotation = var67;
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
        var var95: Float = Math.random() * 6.28;
        s1.posChanged = true;
        s1.rotation = var95;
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
        var var127: Float = Math.random() * 6.28;
        s11.posChanged = true;
        s11.rotation = var127;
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
        var var159: Float = Math.random() * 6.28;
        s.posChanged = true;
        s.rotation = var159;
        s.alpha = 0.6;
        this.holes.push(cast { s: s, dr: (0.004 + Math.random() * 0.001) * 4.0, scale: 0.55 });
        var var172: Null<Int> = 0;
        var var174: Null<Float> = 0.5;
        var var176: Null<Float> = cast 1;
        if (var176 == null) {
            var176 = 0.0;
        }
        if (var174 == null) {
            var174 = 0.0;
        }
        if (var172 == null) {
            var172 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (this.permanent ? "steleCurseBigSpec" : "steleCurseSmallSpec"), var172, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var174, Float);
        pivot2.centerFactorY = cast(var176, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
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
                var var18: Bool;
                if (e != this) {
                    var var27: Float;
                    var27 = e.cx + e.xr;
                    var var33: Float;
                    var33 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var var37: Float;
                    var37 = this.cx + 0.5;
                    var var40: Float;
                    var40 = this.cy + 0.5;
                    var18 = Math.sqrt((var27 - var37) * (var27 - var37) + (var33 - var40) * (var33 - var40)) <= 4.0;
                } else {
                    var18 = false;
                }
                if (var18 && e.active) {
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
        var spr2: HSprite = this.spr;
        spr2.set(null, (this.depleted ? "steleCurseSmallBroken" : (this.permanent ? "steleCurseBig" : "steleCurseSmall")));
        var glowColor: Int = (this.permanent ? 16745472 : 65490);
        var old: GlowKey = (cast this.spr.getShader(GlowKey) : GlowKey);
        var var102: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var102[0] = cast { inner: glowColor };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var102);
        this.spr.removeShader(old);
        (cast this.spr.addShader(new GlowKey(colorsData)) : GlowKey);
    }

    public override function dispose(): Void {
        super.dispose();
        var deferred2: Pkg_light_DarknessRemover = this.deferred;
        if (deferred2 != null && deferred2.parent != null) {
            deferred2.parent.removeChild(deferred2);
        }
        var specular2: HSprite = this.specular;
        if (specular2 != null && specular2.parent != null) {
            specular2.parent.removeChild(specular2);
        }
        this.holes = null;
    }

    public function getLightRadius(): Float {
        if (this.permanent) {
            return this.maxRadius;
        }
        var var7: Float = this.cd._getRatio(132120576);
        if (en.inter.DarknessRemover.LOW_LIFE >= var7) {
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
        var var16: Float = 1.0 - this.cd._getRatio(132120576);
        var var19: Float = 5950668 >>> 16;
        var var7: Float = var19 + ((16733782 >>> 16) - var19) * var16;
        var var30: Float = 5950668 >>> 8 & 255;
        var var9: Float = var30 + ((16733782 >>> 8 & 255) - var30) * var16;
        var var41: Float = 5950668 & 255;
        var var11: Float = var41 + ((16733782 & 255) - var41) * var16;
        return Std.int((var7 > 0.0 ? var7 + 0.5 : (var7 < 0.0 ? var7 - 0.5 : 0.0))) << 16 | Std.int((var9 > 0.0 ? var9 + 0.5 : (var9 < 0.0 ? var9 - 0.5 : 0.0))) << 8 | Std.int((var11 > 0.0 ? var11 + 0.5 : (var11 < 0.0 ? var11 - 0.5 : 0.0)));
    }

    public function getParticuleColor(): Int {
        if (this.permanent) {
            return 15524451;
        }
        var var16: Float = 1.0 - this.cd._getRatio(132120576);
        var var19: Float = 6716912 >>> 16;
        var var7: Float = var19 + ((16733782 >>> 16) - var19) * var16;
        var var30: Float = 6716912 >>> 8 & 255;
        var var9: Float = var30 + ((16733782 >>> 8 & 255) - var30) * var16;
        var var41: Float = 6716912 & 255;
        var var11: Float = var41 + ((16733782 & 255) - var41) * var16;
        return Std.int((var7 > 0.0 ? var7 + 0.5 : (var7 < 0.0 ? var7 - 0.5 : 0.0))) << 16 | Std.int((var9 > 0.0 ? var9 + 0.5 : (var9 < 0.0 ? var9 - 0.5 : 0.0))) << 8 | Std.int((var11 > 0.0 ? var11 + 0.5 : (var11 < 0.0 ? var11 - 0.5 : 0.0)));
    }

    public function getParticuleColorBright(): Int {
        var particuleColor: Int = this.getParticuleColor();
        var var19: Int = particuleColor >> 16 & 255;
        var var22: Int = particuleColor >> 8 & 255;
        var var23: Int = particuleColor & 255;
        var var6: { var b: Int; var g: Int; var r: Int; } = Color.WHITE;
        var ratio = 0.2;
        ratio = if (ratio < 0.0) 0.0 else if (1.0 < ratio) 1.0 else ratio;
        var r = Std.int(var19 + (var6.r - var19) * ratio);
        var g = Std.int(var22 + (var6.g - var22) * ratio);
        var b = Std.int(var23 + (var6.b - var23) * ratio);
        return r << 16 | g << 8 | b;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var r: Float = this.getLightRadius();
        this.specular.set_visible(!this.depleted);
        var specular2: HSprite = this.specular;
        specular2.posChanged = true;
        var var6: Float;
        if (this.spr != null) {
            var6 = this.spr.x;
        } else {
            var6 = (this.cx + this.xr) * 24.0;
        }
        specular2.x = var6;
        specular2.posChanged = true;
        var var72: Float;
        if (this.spr != null) {
            var72 = this.spr.y;
        } else {
            var72 = (this.cy + this.yr) * 24.0;
        }
        specular2.y = var72;
        this.deferred.set_visible(this.active && !this.depleted);
        if (this.active && !this.depleted) {
            var deferred2: Pkg_light_DarknessRemover = this.deferred;
            var var91: Float = super.get_headX() + Math.cos(pr.Game.ME.ftime * 0.02) * 3.0;
            deferred2.posChanged = true;
            deferred2.x = var91;
            var deferred3: Pkg_light_DarknessRemover = this.deferred;
            var var103: Float = super.get_headY() + Math.sin(pr.Game.ME.ftime * 0.011) * 3.0;
            deferred3.posChanged = true;
            deferred3.y = var103;
            var viewport2: Viewport = this._level.viewport;
            var deferredX: Float = this.deferred.x;
            var deferredY: Float = this.deferred.y;
            var lightRadius: Int = Std.int(this.getLightRadius());
            var var16: Float = deferredX - viewport2.x;
            var var22: Bool;
            if (((viewport2.wid >> 1) + lightRadius : Float) >= (var16 < 0.0 ? -var16 : var16)) {
                var var116: Float;
                var116 = deferredY - viewport2.y;
                var22 = (var116 < 0.0 ? -var116 : var116) <= ((viewport2.hei >> 1) + lightRadius : Float);
            } else {
                var22 = false;
            }
            if (var22 && !this.cd._hasSetF(442499072, 0.1 * this.cd.baseFps, false)) {
                this._level.fx.darknessRemoverRadius(this.deferred.x, this.deferred.y, this.getLightRadius(), this.getParticuleColor());
            }
            var i: Int = 0;
            for (c in this.holes) {
                c.s.set_visible(true);
                var cS2: HSprite;
                cS2 = c.s;
                var var165: pr.Game;
                var165 = pr.Game.ME;
                var ftime2: Float;
                ftime2 = var165.ftime;
                var var173: Float;
                var173 = Math.cos(var165.ftime * 0.02 + i * 1.5);
                cS2.posChanged = true;
                cS2.x = var173 * 3.0;
                var cS3: HSprite;
                cS3 = c.s;
                var var179: pr.Game;
                var179 = pr.Game.ME;
                var ftime3: Float;
                ftime3 = var179.ftime;
                var var187: Float;
                var187 = Math.sin(var179.ftime * 0.011 + i * 1.5);
                cS3.posChanged = true;
                cS3.y = var187 * 3.0;
                var cS4: HSprite;
                cS4 = c.s;
                var var194: Float;
                var194 = super.get_tmod() * c.dr;
                cS4.posChanged = true;
                var rotation2: Float;
                rotation2 = cS4.rotation;
                cS4.rotation += var194;
                var cS5: HSprite;
                cS5 = c.s;
                var var202: Float;
                var202 = 2.0 * r * c.scale;
                var cS: HSprite;
                cS = c.s;
                var var44: h2d.col.IPoint;
                if (!cS.destroyed && cS.lib != null && cS.groupName != null && cS.frameData != null) {
                    var frameData2: FrameData;
                    frameData2 = cS.frameData;
                    cS.rawTile.setPosition(frameData2.x, frameData2.y);
                    cS.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX2: Float;
                    realX2 = frameData2.realX;
                    var realY2: Float;
                    realY2 = frameData2.realY;
                    var realWid2: Float;
                    realWid2 = frameData2.realWid;
                    var realHei2: Float;
                    realHei2 = frameData2.realHei;
                    var44 = new h2d.col.IPoint();
                    if (!cS.pivot.isUndefined && !cS.pivot.usingFactor) {
                        var44.x = -Std.int(cS.pivot.coordX + realX2);
                        var44.y = -Std.int(cS.pivot.coordY + realY2);
                    } else {
                        if (!cS.pivot.isUndefined && cS.pivot.usingFactor) {
                            var44.x = -Std.int(realWid2 * cS.pivot.centerFactorX + realX2);
                            var44.y = -Std.int(realHei2 * cS.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = cS.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = cS.rawTile.height;
                    var44 = new h2d.col.IPoint();
                    if (!cS.pivot.isUndefined && !cS.pivot.usingFactor) {
                        var44.x = -Std.int(cS.pivot.coordX);
                        var44.y = -Std.int(cS.pivot.coordY);
                    } else {
                        if (!cS.pivot.isUndefined && cS.pivot.usingFactor) {
                            var44.x = -Std.int(rawTileWidth * cS.pivot.centerFactorX);
                            var44.y = -Std.int(rawTileHeight * cS.pivot.centerFactorY);
                        }
                    }
                }
                var rawTile2: h2d.Tile;
                rawTile2 = cS.rawTile;
                cS.rawTile.dx = var44.x;
                var rawTile3: h2d.Tile;
                rawTile3 = cS.rawTile;
                cS.rawTile.dy = var44.y;
                var rawTile4: h2d.Tile;
                rawTile4 = cS.rawTile;
                var var279: Float;
                var279 = var202 / (cS.rawTile.width - 40);
                cS5.posChanged = true;
                cS5.scaleX = var279;
                cS5.posChanged = true;
                cS5.scaleY = var279;
                i++;
            }
            var viewport3: Viewport = this._level.viewport;
            var var291: Float = (this.cx + this.xr) * 24.0 - viewport3.x;
            var var318: Bool;
            if (((viewport3.wid >> 1) + 100 : Float) >= (var291 < 0.0 ? -var291 : var291)) {
                var var310: Float;
                var310 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport3.y;
                var318 = (var310 < 0.0 ? -var310 : var310) <= ((viewport3.hei >> 1) + 100 : Float);
            } else {
                var318 = false;
            }
            var var376: Bool;
            if (var318 && !this.cd._hasSetF(423624704, 0.06 * this.cd.baseFps, false)) {
                var viewport4: Viewport;
                viewport4 = this._level.viewport;
                var var358: Float;
                var358 = this.deferred.x - viewport4.x;
                if (((viewport4.wid >> 1) + 100 : Float) >= (var358 < 0.0 ? -var358 : var358)) {
                    var var368: Float;
                    var368 = this.deferred.y - viewport4.y;
                    var376 = (var368 < 0.0 ? -var368 : var368) <= ((viewport4.hei >> 1) + 100 : Float);
                } else {
                    var376 = false;
                }
            } else {
                var376 = false;
            }
            if (var376) {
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
            var viewport5: Viewport = this._level.viewport;
            var var465: Float = (this.cx + this.xr) * 24.0 - viewport5.x;
            var var492: Bool;
            if (((viewport5.wid >> 1) + 100 : Float) >= (var465 < 0.0 ? -var465 : var465)) {
                var var484: Float;
                var484 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport5.y;
                var492 = (var484 < 0.0 ? -var484 : var484) <= ((viewport5.hei >> 1) + 100 : Float);
            } else {
                var492 = false;
            }
            if (var492 && !this.cd._hasSetF(444596224, 0.06 * this.cd.baseFps, false)) {
                this._level.fx.darknessRemoverOff((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 9.0, this.getParticuleColor());
            }
            var viewport6: Viewport = this._level.viewport;
            var var556: Float = (this.cx + this.xr) * 24.0 - viewport6.x;
            var var585: Bool;
            if (((viewport6.wid >> 1) + 250 : Float) >= (var556 < 0.0 ? -var556 : var556)) {
                var var576: Float;
                var576 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport6.y;
                var585 = (var576 < 0.0 ? -var576 : var576) <= ((viewport6.hei >> 1) + 250 : Float);
            } else {
                var585 = false;
            }
            if (var585 && !this.cd._hasSetF(446693376, 0.06 * this.cd.baseFps, false)) {
                this._level.fx.darknessRemoverOffHelper((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 240.0, 11611730);
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var l: tool.EntityLight = this.cachedLights[0];
            l.offY = super.get_headY() - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
            if (!this.permanent && !this.active) {
                var var685: Float;
                var685 = this.baseLightInt * (0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.8)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2));
                l.invalidateDebug = true;
                l.l.shader.intensity__ = var685 * l.globalAlpha;
                l.intensity = var685;
            } else {
                var var745: Float;
                var var773: Float;
                if (!this.permanent) {
                    var var692: Float;
                    var692 = this.cd._getRatio(132120576);
                    if (en.inter.DarknessRemover.LOW_LIFE >= var692) {
                        var var716: Float;
                        var716 = this.baseLightInt * (0.85 + 0.15 * Math.cos(pr.Game.ME.ftime * 0.8)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2));
                        l.invalidateDebug = true;
                        l.l.shader.intensity__ = var716 * l.globalAlpha;
                        l.intensity = var716;
                    } else {
                        if (!this.permanent) {
                            var745 = this.baseLightInt * (0.92 + 0.08 * Math.cos(pr.Game.ME.ftime * 0.2)) * (0.9 + 0.1 * Math.sin(pr.Game.ME.ftime * 0.2));
                            l.invalidateDebug = true;
                            l.l.shader.intensity__ = var745 * l.globalAlpha;
                            l.intensity = var745;
                        } else {
                            var773 = this.baseLightInt * (0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.2)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.1));
                            l.invalidateDebug = true;
                            l.l.shader.intensity__ = var773 * l.globalAlpha;
                            l.intensity = var773;
                        }
                    }
                } else {
                    if (!this.permanent) {
                        var745 = this.baseLightInt * (0.92 + 0.08 * Math.cos(pr.Game.ME.ftime * 0.2)) * (0.9 + 0.1 * Math.sin(pr.Game.ME.ftime * 0.2));
                        l.invalidateDebug = true;
                        l.l.shader.intensity__ = var745 * l.globalAlpha;
                        l.intensity = var745;
                    } else {
                        var773 = this.baseLightInt * (0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.2)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.1));
                        l.invalidateDebug = true;
                        l.l.shader.intensity__ = var773 * l.globalAlpha;
                        l.intensity = var773;
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        if (!this.active && !this.depleted && !this.cd.fastCheck.exists(448790528)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var15: Float;
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    var var107: Float;
                    if (e == null) {
                        var107 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var110: Float;
                        var110 = cx2 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var114: Float;
                        var114 = var110 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var118: Float;
                        var118 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var120: Float;
                        var120 = var118 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var124: Float;
                        var124 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var126: Float;
                        var126 = var124 - 0.020833333333333332 * e.hei;
                        var107 = var114 * var114 + (var120 - var126) * (var120 - var126);
                    }
                    var15 = Math.sqrt(var107);
                }
                var var162: Bool;
                if (var15 <= 2.0) {
                    var var29: Bool;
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
                        var162 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
                                var162 = false;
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
                                var162 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                var162 = false;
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
                                var162 = tr0Var662;
                            }
                        }
                    }
                } else {
                    var162 = false;
                }
                if (var162) {
                    var found: Bool;
                    found = false;
                    var var731: pr.Level;
                    var731 = this._level;
                    var entitiesByClass2: haxe.ds.IntMap<Dynamic>;
                    entitiesByClass2 = this._level.entitiesByClass;
                    var var734: Dynamic;
                    var734 = pr.Level.inlineL41(entitiesByClass2, 47871);
                    for (e1 in (cast var734 : Array<en.inter.DarknessRemover>)) {
                        var var785: Bool;
                        if (e1 != this && e1.active) {
                            var var742: Float;
                            if (e1 == null) {
                                var742 = 99999.0;
                            } else {
                                var cx6: Int;
                                cx6 = this.cx;
                                var cx7: Float;
                                cx7 = this.cx;
                                var xr4: Float;
                                xr4 = this.xr;
                                var var748: Float;
                                var748 = (cx7 + this.xr) * 24.0;
                                var cy6: Int;
                                cy6 = this.cy;
                                var cy7: Float;
                                cy7 = this.cy;
                                var yr4: Float;
                                yr4 = this.yr;
                                var var754: Float;
                                var754 = (cy7 + this.yr) * 24.0;
                                var hei4: Float;
                                hei4 = this.hei;
                                var var758: Float;
                                var758 = var754 - this.hei * 0.5;
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var var764: Float;
                                var764 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Cy: Int;
                                e1Cy = e1.cy;
                                var e1Cy2: Float;
                                e1Cy2 = e1.cy;
                                var e1Yr: Float;
                                e1Yr = e1.yr;
                                var var770: Float;
                                var770 = (e1Cy2 + e1.yr) * 24.0;
                                var e1Hei: Float;
                                e1Hei = e1.hei;
                                var var773: Float;
                                var773 = e1.hei * 0.5;
                                var742 = Math.sqrt((var748 - var764) * (var748 - var764) + (var758 - (var770 - var773)) * (var758 - (var770 - var773)));
                            }
                            var785 = var742 <= e1.getLightRadius() * 1.1;
                        } else {
                            var785 = false;
                        }
                        if (var785) {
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
                var var799: Float;
                if (e == null) {
                    var799 = 99999.0;
                } else {
                    var cx8: Int;
                    cx8 = this.cx;
                    var cx9: Float;
                    cx9 = this.cx;
                    var xr5: Float;
                    xr5 = this.xr;
                    var var805: Float;
                    var805 = (cx9 + this.xr) * 24.0;
                    var cy8: Int;
                    cy8 = this.cy;
                    var cy9: Float;
                    cy9 = this.cy;
                    var yr5: Float;
                    yr5 = this.yr;
                    var var811: Float;
                    var811 = (cy9 + this.yr) * 24.0;
                    var hei5: Float;
                    hei5 = this.hei;
                    var var815: Float;
                    var815 = var811 - this.hei * 0.5;
                    var eCx7: Int;
                    eCx7 = e.cx;
                    var eCx8: Float;
                    eCx8 = e.cx;
                    var eXr3: Float;
                    eXr3 = e.xr;
                    var var821: Float;
                    var821 = (eCx8 + e.xr) * 24.0;
                    var eCy7: Int;
                    eCy7 = e.cy;
                    var eCy8: Float;
                    eCy8 = e.cy;
                    var eYr3: Float;
                    eYr3 = e.yr;
                    var var827: Float;
                    var827 = (eCy8 + e.yr) * 24.0;
                    var eHei3: Float;
                    eHei3 = e.hei;
                    var var830: Float;
                    var830 = e.hei * 0.5;
                    var799 = Math.sqrt((var805 - var821) * (var805 - var821) + (var815 - (var827 - var830)) * (var815 - (var827 - var830)));
                }
                if (this.getLightRadius() + e.radius >= var799) {
                    e.reduceDarkness(0.2);
                }
            }
            var var845: LevelMap = (this._level == null ? null : this._level.map);
            var var71: Null<Int> = 3;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var845.infos.flagsProps;
            var var856: Bool;
            if (null != null) {
                var856 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var856 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var71 != null) {
                        var856 = infosFlagsProps.gameplayFlags & 1 << cast(var71, Int) != 0;
                    } else {
                        if (null != null) {
                            var856 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var856 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            if (!var856 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || var845.infos.group == 3 || var845.infos.group == 1) || !this.permanent && this.active && !this.cd.fastCheck.exists(132120576)) {
                this.depleted = true;
                this.active = false;
                this.isAlwaysUpdated = false;
                super.removeAllLights(false);
                this.updateSprite();
                this._level.fx.darknessRemoverVanish(super.get_headX(), super.get_headY(), 48.0, 2699335, null);
                this._level.fx.brokenGlass(super.get_headX(), super.get_headY());
                var lightColor: Int;
                lightColor = this.getLightColor();
                var var82: Null<Float>;
                var82 = cast 1;
                if (var82 == null) {
                    var82 = 1.0;
                }
                FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, lightColor, 120.0, var82, null, null);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
                var var938: LevelMap = (this._level == null ? null : this._level.map);
                var var95: Null<Int>;
                var95 = 3;
                var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
                infosFlagsProps2 = var938.infos.flagsProps;
                var var949: Bool;
                if (null != null) {
                    var949 = infosFlagsProps2.genFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        var949 = infosFlagsProps2.lootFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (var95 != null) {
                            var949 = infosFlagsProps2.gameplayFlags & 1 << cast(var95, Int) != 0;
                        } else {
                            if (null != null) {
                                var949 = infosFlagsProps2.metaFlags & 1 << cast(null, Int) != 0;
                            } else {
                                var949 = null == null || infosFlagsProps2.visualFlags & 1 << cast(null, Int) != 0;
                            }
                        }
                    }
                }
                if (!var949 && (pr.Game.ME == null || !pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) || var938.infos.group == 3 || var938.infos.group == 1)) {
                    super.destroy();
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DarknessRemover.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.DarknessRemover.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.permanent ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var18: Int = (this.active ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var18;
        var var28: Int = (this.depleted ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var28;
        var maxRadius2: Float = this.maxRadius;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), maxRadius2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, maxRadius2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("permanent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("active");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("depleted");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("maxRadius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.DarknessRemover.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.permanent = __ctx.input.get(__ctx.inPos++) != 0;
        this.active = __ctx.input.get(__ctx.inPos++) != 0;
        this.depleted = __ctx.input.get(__ctx.inPos++) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxRadius = float;
    }
}
