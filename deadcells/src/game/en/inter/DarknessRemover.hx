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
        var var26: Float;
        super(lvl, x, y);
        this.xr = 0.5;
        this.permanent = cast(perma, Bool);
        this.radius = 24.0;
        this.hei = 44.400000000000006;
        super.set_targetable(false);
        this.baseWeight = 0.0;
        this.active = this.permanent;
        this.depleted = false;
        if (r == null) {
            var26 = (cast 8) * 24.0 * (0.9 + Math.random() * 0.20000000000000007);
        } else {
            var26 = cast(r, Float) * 24.0;
        }
        this.maxRadius = var26;
        this.onScreenPadding = 300;
    }

    public override function initGfx(): Void {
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
        if (null != null) {
            s.smooth = null;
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
        if (null != null) {
            s1.smooth = null;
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
        if (null != null) {
            s11.smooth = null;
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
        if (null != null) {
            s.smooth = null;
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
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var174, Float);
        pivot2.centerFactorY = cast(var176, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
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
        var var27: Float;
        var var33: Float;
        var var37: Float;
        var var40: Float;
        var var18: Bool;
        if (!this.depleted) {
            super.removeAllLights(true);
            var close: Bool = false;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47871) : Array<en.inter.DarknessRemover>)) {
                if (e != this) {
                    var27 = e.cx + e.xr;
                    var33 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                    var37 = this.cx + 0.5;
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
        var pivot2: SpritePivot;
        var var59: LibGroup;
        var var61: LibGroup;
        var var64: FrameData;
        if (this.destroyed) {
            return;
        }
        var spr2: HSprite = this.spr;
        var var6: String = (this.depleted ? "steleCurseSmallBroken" : (this.permanent ? "steleCurseBig" : "steleCurseSmall"));
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var6 == null) {
                spr2.groupName = null;
                spr2.group = null;
                spr2.frameData = null;
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (var6 != null && var6 != spr2.groupName) {
            spr2.groupName = var6;
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var59 = lib3.currentGroup;
            } else {
                var59 = lib3.groups.get(groupName2);
            }
            spr2.group = var59;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var61 = lib2.currentGroup;
            } else {
                var61 = lib2.groups.get(groupName3);
            }
            if (var61 == null) {
                var64 = null;
            } else {
                var64 = var61.frames[0];
            }
            spr2.frameData = var64;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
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
        var cdInst: tool.Cooldown.CdInst;
        if (this.depleted || this.active) {
            return;
        }
        this.active = true;
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor((cast 35) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(132120576);
        if (get2 == null || var31 >= get2.frames || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(132120576, var31);
                    cd2.fastCheck.set(132120576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.updateSprite();
        this._level.fx.darknessRemoverSpawn(super.get_headX(), super.get_headY(), this.getLightRadius(), this.getParticuleColorBright());
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/crypt_light.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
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
        var var25: Float = (0.2 < 0.0 ? 0.0 : (1.0 < 0.2 ? 1.0 : 0.2));
        return Std.int(var19 + (var6.r - var19) * var25) << 16 | Std.int(var22 + (var6.g - var22) * var25) << 8 | Std.int(var23 + (var6.b - var23) * var25);
    }

    public override function postUpdate(): Void {
        var var6: Float;
        var var72: Float;
        var var116: Float;
        var var22: Bool;
        var cd2: tool.Cooldown;
        var var125: Float;
        var var27: Bool;
        var var131: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var147: Bool;
        var cS2: HSprite;
        var var165: pr.Game;
        var ftime2: Float;
        var var173: Float;
        var cS3: HSprite;
        var var179: pr.Game;
        var ftime3: Float;
        var var187: Float;
        var cS4: HSprite;
        var var194: Float;
        var rotation2: Float;
        var cS5: HSprite;
        var var202: Float;
        var cS: HSprite;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var44: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var rawTile2: h2d.Tile;
        var rawTile3: h2d.Tile;
        var rawTile4: h2d.Tile;
        var var279: Float;
        var var310: Float;
        var var318: Bool;
        var cd3: tool.Cooldown;
        var var323: Float;
        var var54: Bool;
        var var331: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var351: Bool;
        var viewport4: Viewport;
        var var358: Float;
        var var368: Float;
        var var376: Bool;
        var var484: Float;
        var var492: Bool;
        var cd4: tool.Cooldown;
        var var497: Float;
        var var501: Bool;
        var var506: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var527: Bool;
        var var576: Float;
        var var585: Bool;
        var cd5: tool.Cooldown;
        var var590: Float;
        var var594: Bool;
        var var599: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var620: Bool;
        var var685: Float;
        var var692: Float;
        var var716: Float;
        var var745: Float;
        var var773: Float;
        super.postUpdate();
        var r: Float = this.getLightRadius();
        this.specular.set_visible(!this.depleted);
        var specular2: HSprite = this.specular;
        specular2.posChanged = true;
        if (this.spr != null) {
            var6 = this.spr.x;
        } else {
            var6 = (this.cx + this.xr) * 24.0;
        }
        specular2.x = var6;
        specular2.posChanged = true;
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
            if (((viewport2.wid >> 1) + lightRadius : Float) >= (var16 < 0.0 ? -var16 : var16)) {
                var116 = deferredY - viewport2.y;
                var22 = (var116 < 0.0 ? -var116 : var116) <= ((viewport2.hei >> 1) + lightRadius : Float);
            } else {
                var22 = false;
            }
            if (var22) {
                cd2 = this.cd;
                var125 = 0.1 * this.cd.baseFps;
                if (cd2.fastCheck.exists(442499072)) {
                    var27 = true;
                } else {
                    var131 = Math.ffloor(var125 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(442499072);
                    if (get2 == null || var131 >= get2.frames || !false) {
                        if (var131 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var131;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(442499072, var131);
                                cd2.fastCheck.set(442499072, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var27 = false;
                }
                var147 = !var27;
            } else {
                var147 = false;
            }
            if (var147) {
                this._level.fx.darknessRemoverRadius(this.deferred.x, this.deferred.y, this.getLightRadius(), this.getParticuleColor());
            }
            var i: Int = 0;
            for (c in this.holes) {
                c.s.set_visible(true);
                cS2 = c.s;
                var165 = pr.Game.ME;
                ftime2 = var165.ftime;
                var173 = Math.cos(var165.ftime * 0.02 + i * 1.5);
                cS2.posChanged = true;
                cS2.x = var173 * 3.0;
                cS3 = c.s;
                var179 = pr.Game.ME;
                ftime3 = var179.ftime;
                var187 = Math.sin(var179.ftime * 0.011 + i * 1.5);
                cS3.posChanged = true;
                cS3.y = var187 * 3.0;
                cS4 = c.s;
                var194 = super.get_tmod() * c.dr;
                cS4.posChanged = true;
                rotation2 = cS4.rotation;
                cS4.rotation += var194;
                cS5 = c.s;
                var202 = 2.0 * r * c.scale;
                cS = c.s;
                if (!cS.destroyed && cS.lib != null && cS.groupName != null && cS.frameData != null) {
                    frameData2 = cS.frameData;
                    cS.rawTile.setPosition(frameData2.x, frameData2.y);
                    cS.rawTile.setSize(frameData2.wid, frameData2.hei);
                    realX2 = frameData2.realX;
                    realY2 = frameData2.realY;
                    realWid2 = frameData2.realWid;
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
                    rawTileWidth = cS.rawTile.width;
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
                rawTile2 = cS.rawTile;
                cS.rawTile.dx = var44.x;
                rawTile3 = cS.rawTile;
                cS.rawTile.dy = var44.y;
                rawTile4 = cS.rawTile;
                var279 = var202 / (cS.rawTile.width - 40);
                cS5.posChanged = true;
                cS5.scaleX = var279;
                cS5.posChanged = true;
                cS5.scaleY = var279;
                i++;
            }
            var viewport3: Viewport = this._level.viewport;
            var var291: Float = (this.cx + this.xr) * 24.0 - viewport3.x;
            if (((viewport3.wid >> 1) + 100 : Float) >= (var291 < 0.0 ? -var291 : var291)) {
                var310 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport3.y;
                var318 = (var310 < 0.0 ? -var310 : var310) <= ((viewport3.hei >> 1) + 100 : Float);
            } else {
                var318 = false;
            }
            if (var318) {
                cd3 = this.cd;
                var323 = 0.06 * this.cd.baseFps;
                if (cd3.fastCheck.exists(423624704)) {
                    var54 = true;
                } else {
                    var331 = Math.ffloor(var323 * 1000.0) / 1000.0;
                    get3 = cd3.fastCheck.get(423624704);
                    if (get3 == null || var331 >= get3.frames || !false) {
                        if (var331 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd3.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd3.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var331;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(423624704, var331);
                                cd3.fastCheck.set(423624704, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
                    var54 = false;
                }
                var351 = !var54;
            } else {
                var351 = false;
            }
            if (var351) {
                viewport4 = this._level.viewport;
                var358 = this.deferred.x - viewport4.x;
                if (((viewport4.wid >> 1) + 100 : Float) >= (var358 < 0.0 ? -var358 : var358)) {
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
            if (((viewport5.wid >> 1) + 100 : Float) >= (var465 < 0.0 ? -var465 : var465)) {
                var484 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport5.y;
                var492 = (var484 < 0.0 ? -var484 : var484) <= ((viewport5.hei >> 1) + 100 : Float);
            } else {
                var492 = false;
            }
            if (var492) {
                cd4 = this.cd;
                var497 = 0.06 * this.cd.baseFps;
                if (cd4.fastCheck.exists(444596224)) {
                    var501 = true;
                } else {
                    var506 = Math.ffloor(var497 * 1000.0) / 1000.0;
                    get4 = cd4.fastCheck.get(444596224);
                    if (get4 == null || var506 >= get4.frames || !false) {
                        if (var506 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd4.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd4.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var506;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(444596224, var506);
                                cd4.fastCheck.set(444596224, cdInst3);
                                cd4.cdList.push(cdInst3);
                            }
                        }
                    }
                    var501 = false;
                }
                var527 = !var501;
            } else {
                var527 = false;
            }
            if (var527) {
                this._level.fx.darknessRemoverOff((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 9.0, this.getParticuleColor());
            }
            var viewport6: Viewport = this._level.viewport;
            var var556: Float = (this.cx + this.xr) * 24.0 - viewport6.x;
            if (((viewport6.wid >> 1) + 250 : Float) >= (var556 < 0.0 ? -var556 : var556)) {
                var576 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport6.y;
                var585 = (var576 < 0.0 ? -var576 : var576) <= ((viewport6.hei >> 1) + 250 : Float);
            } else {
                var585 = false;
            }
            if (var585) {
                cd5 = this.cd;
                var590 = 0.06 * this.cd.baseFps;
                if (cd5.fastCheck.exists(446693376)) {
                    var594 = true;
                } else {
                    var599 = Math.ffloor(var590 * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(446693376);
                    if (get5 == null || var599 >= get5.frames || !false) {
                        if (var599 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var599;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(446693376, var599);
                                cd5.fastCheck.set(446693376, cdInst4);
                                cd5.cdList.push(cdInst4);
                            }
                        }
                    }
                    var594 = false;
                }
                var620 = !var594;
            } else {
                var620 = false;
            }
            if (var620) {
                this._level.fx.darknessRemoverOffHelper((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 45.0, 240.0, 11611730);
            }
        }
        if (this.cachedLights != null && this.cachedLights.length > 0) {
            var l: tool.EntityLight = this.cachedLights[0];
            l.offY = super.get_headY() - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
            if (!this.permanent && !this.active) {
                var685 = this.baseLightInt * (0.95 + 0.05 * Math.cos(pr.Game.ME.ftime * 0.8)) * (0.92 + 0.08 * Math.sin(pr.Game.ME.ftime * 0.2));
                l.invalidateDebug = true;
                l.l.shader.intensity__ = var685 * l.globalAlpha;
                l.intensity = var685;
            } else {
                if (!this.permanent) {
                    var692 = this.cd._getRatio(132120576);
                    if (en.inter.DarknessRemover.LOW_LIFE >= var692) {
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
        var var15: Float;
        var var107: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var110: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var114: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var118: Float;
        var hei2: Float;
        var var120: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var124: Float;
        var eHei: Float;
        var var126: Float;
        var var29: Bool;
        var var28: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid2: Int;
        var eCx4: Int;
        var var152: Int;
        var eCy4: Int;
        var var162: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var171: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var177: Float;
        var hei3: Float;
        var var184: Int;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var193: Int;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var199: Float;
        var eHei2: Float;
        var var206: Int;
        var var207: Int;
        var var39: Int;
        var var40: Int;
        var var41: Int;
        var var209: LevelMap;
        var wid3: Int;
        var var228: Bool;
        var wid5: Int;
        var var32: LevelMap;
        var var47: Bool;
        var var295: LevelMap;
        var var297: Int;
        var wid6: Int;
        var var300: Int;
        var var49: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var50: SpotFlags;
        var var307: Int;
        var var313: LevelMap;
        var wid7: Int;
        var var335: Bool;
        var wid8: Int;
        var var45: LevelMap;
        var var51: Bool;
        var var404: LevelMap;
        var var406: Int;
        var wid9: Int;
        var var409: Int;
        var var52: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var414: SpotFlags;
        var var418: Int;
        var var423: Bool;
        var var426: Int;
        var var427: Int;
        var var429: Int;
        var var431: Int;
        var var432: Bool;
        var var433: Int;
        var var434: Int;
        var var435: Int;
        var var436: Int;
        var var438: Int;
        var var442: Int;
        var var56: Int;
        var var57: Int;
        var var443: Bool;
        var var59: Int;
        var var446: LevelMap;
        var wid4: Int;
        var var465: Bool;
        var wid10: Int;
        var var479: LevelMap;
        var var65: Bool;
        var var533: LevelMap;
        var var535: Int;
        var wid11: Int;
        var var538: Int;
        var var67: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var543: SpotFlags;
        var var547: Int;
        var var553: Int;
        var var559: Int;
        var var562: LevelMap;
        var wid12: Int;
        var var584: Bool;
        var wid13: Int;
        var var598: LevelMap;
        var var653: Bool;
        var var655: LevelMap;
        var var657: Int;
        var wid14: Int;
        var var660: Int;
        var var663: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var666: SpotFlags;
        var var670: Int;
        var var676: Int;
        var var680: Int;
        var var681: Int;
        var var682: Int;
        var var683: Int;
        var var68: ((Int, Int) -> Bool);
        var var687: Int;
        var var688: Int;
        var var690: Int;
        var var692: Int;
        var var693: Bool;
        var var694: Int;
        var var695: Int;
        var var696: Int;
        var var697: Int;
        var var701: Int;
        var var705: Int;
        var var706: Int;
        var var707: Int;
        var var708: Bool;
        var var711: Int;
        var var715: Int;
        var var721: Int;
        var var725: Int;
        var found: Bool;
        var var731: pr.Level;
        var entitiesByClass2: haxe.ds.IntMap<Dynamic>;
        var var734: Dynamic;
        var var742: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var748: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var754: Float;
        var hei4: Float;
        var var758: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var764: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var770: Float;
        var e1Hei: Float;
        var var773: Float;
        var var785: Bool;
        var var799: Float;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var805: Float;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var811: Float;
        var hei5: Float;
        var var815: Float;
        var eCx7: Int;
        var eCx8: Float;
        var eXr3: Float;
        var var821: Float;
        var eCy7: Int;
        var eCy8: Float;
        var eYr3: Float;
        var var827: Float;
        var eHei3: Float;
        var var830: Float;
        var var845: LevelMap;
        var var856: Bool;
        var lightColor: Int;
        var var82: Null<Float>;
        var var938: LevelMap;
        var var95: Null<Int>;
        var infosFlagsProps2: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; };
        var var949: Bool;
        super.fixedUpdate();
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        if (!this.active && !this.depleted && !this.cd.fastCheck.exists(448790528)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e == null) {
                    var15 = 99999.0;
                } else {
                    if (e == null) {
                        var107 = 99999.0;
                    } else {
                        cx3 = this.cx;
                        cx2 = this.cx;
                        xr2 = this.xr;
                        var110 = cx2 + this.xr;
                        eCx = e.cx;
                        eCx2 = e.cx;
                        eXr = e.xr;
                        var114 = var110 - (eCx2 + e.xr);
                        cy2 = this.cy;
                        cy3 = this.cy;
                        yr2 = this.yr;
                        var118 = cy3 + this.yr;
                        hei2 = this.hei;
                        var120 = var118 - 0.020833333333333332 * this.hei;
                        eCy = e.cy;
                        eCy2 = e.cy;
                        eYr = e.yr;
                        var124 = eCy2 + e.yr;
                        eHei = e.hei;
                        var126 = var124 - 0.020833333333333332 * e.hei;
                        var107 = var114 * var114 + (var120 - var126) * (var120 - var126);
                    }
                    var15 = Math.sqrt(var107);
                }
                if (var15 <= 2.0) {
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var29 = false;
                    } else {
                        if (this._level == null) {
                            var28 = null;
                        } else {
                            var28 = this._level.map;
                        }
                        eCx3 = e.cx;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var28.wid && eCy3 >= 0 && eCy3 < var28.hei) {
                            wid2 = var28.wid;
                            var29 = var28.collisions[eCx3 + eCy3 * var28.wid] & 1 != 0;
                        } else {
                            var29 = true;
                        }
                    }
                    if (var29) {
                        eCx4 = e.cx;
                        var152 = e.cx - 1;
                        eCy4 = e.cy;
                        var162 = super.sightCheckCase(var152, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        cx4 = this.cx;
                        cx5 = this.cx;
                        xr3 = this.xr;
                        var171 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        cy4 = this.cy;
                        cy5 = this.cy;
                        yr3 = this.yr;
                        var177 = (cy5 + this.yr) * 24.0;
                        hei3 = this.hei;
                        var184 = Std.int((var177 - this.hei * 0.5) / 24.0);
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr2 = e.xr;
                        var193 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        eCy5 = e.cy;
                        eCy6 = e.cy;
                        eYr2 = e.yr;
                        var199 = (eCy6 + e.yr) * 24.0;
                        eHei2 = e.hei;
                        var206 = Std.int((var199 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var207 = var171;
                            var39 = var184;
                            var40 = var193;
                            var41 = var206;
                            if (this._level == null) {
                                var209 = null;
                            } else {
                                var209 = this._level.map;
                            }
                            if (var171 >= 0 && var171 < var209.wid && var184 >= 0 && var184 < var209.hei) {
                                if (var171 >= 0 && var171 < var209.wid && var184 >= 0 && var184 < var209.hei) {
                                    wid3 = var209.wid;
                                    var228 = var209.collisions[var171 + var184 * var209.wid] & 1 != 0;
                                } else {
                                    var228 = true;
                                }
                                if (var228) {
                                    wid5 = var209.wid;
                                    if (var209.collisions[var171 + var184 * var209.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var32 = null;
                                            } else {
                                                var32 = this._level.map;
                                            }
                                            if (var171 >= 0 && var171 < var32.wid && var184 >= 0 && var184 < var32.hei) {
                                                if (var32.collisions[var171 + var184 * var32.wid] & 8 != 0) {
                                                    if (var171 < 0 || var171 >= var32.wid || var184 + 1 < 0 || var184 + 1 >= var32.hei || var32.collisions[var171 + (var184 + 1) * var32.wid] & 1 != 0) {
                                                        var47 = var171 >= 0 && var171 < var32.wid && var184 - 1 >= 0 && var184 - 1 < var32.hei && var32.collisions[var171 + (var184 - 1) * var32.wid] & 512 != 0;
                                                    } else {
                                                        var47 = true;
                                                    }
                                                } else {
                                                    var47 = false;
                                                }
                                            } else {
                                                var47 = false;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var32 = null;
                                    } else {
                                        var32 = this._level.map;
                                    }
                                    if (var171 >= 0 && var171 < var32.wid && var184 >= 0 && var184 < var32.hei) {
                                        if (var32.collisions[var171 + var184 * var32.wid] & 8 != 0) {
                                            if (var171 < 0 || var171 >= var32.wid || var184 + 1 < 0 || var184 + 1 >= var32.hei || var32.collisions[var171 + (var184 + 1) * var32.wid] & 1 != 0) {
                                                var47 = var171 >= 0 && var171 < var32.wid && var184 - 1 >= 0 && var184 - 1 < var32.hei && var32.collisions[var171 + (var184 - 1) * var32.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            }
                            if (!var47) {
                                if (this._level == null) {
                                    var295 = null;
                                } else {
                                    var295 = this._level.map;
                                }
                                var297 = cast(null, Int);
                                wid6 = var295.wid;
                                var300 = var171 + var184 * var295.wid;
                                if (var300 >= var295.fastSpots.length) {
                                    var49 = false;
                                } else {
                                    fastSpots2 = cast var295.fastSpots;
                                    var50 = var295.fastSpots[var300];
                                    if (var50 != null) {
                                        if (var297 > 31) {
                                            var307 = var50.high;
                                        } else {
                                            var307 = var50.low;
                                        }
                                        var49 = var307 & 1 << var297 != 0;
                                    } else {
                                        var49 = false;
                                    }
                                }
                            } else {
                                var49 = true;
                            }
                            if (var49) {
                                if (this._level == null) {
                                    var313 = null;
                                } else {
                                    var313 = this._level.map;
                                }
                                if (var193 >= 0 && var193 < var313.wid && var206 >= 0 && var206 < var313.hei) {
                                    if (var193 >= 0 && var193 < var313.wid && var206 >= 0 && var206 < var313.hei) {
                                        wid7 = var313.wid;
                                        var335 = var313.collisions[var193 + var206 * var313.wid] & 1 != 0;
                                    } else {
                                        var335 = true;
                                    }
                                    if (var335) {
                                        wid8 = var313.wid;
                                        if (var313.collisions[var193 + var206 * var313.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var45 = null;
                                                } else {
                                                    var45 = this._level.map;
                                                }
                                                if (var193 >= 0 && var193 < var45.wid && var206 >= 0 && var206 < var45.hei) {
                                                    if (var45.collisions[var193 + var206 * var45.wid] & 8 != 0) {
                                                        if (var193 < 0 || var193 >= var45.wid || var206 + 1 < 0 || var206 + 1 >= var45.hei || var45.collisions[var193 + (var206 + 1) * var45.wid] & 1 != 0) {
                                                            var51 = var193 >= 0 && var193 < var45.wid && var206 - 1 >= 0 && var206 - 1 < var45.hei && var45.collisions[var193 + (var206 - 1) * var45.wid] & 512 != 0;
                                                        } else {
                                                            var51 = true;
                                                        }
                                                    } else {
                                                        var51 = false;
                                                    }
                                                } else {
                                                    var51 = false;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var45 = null;
                                        } else {
                                            var45 = this._level.map;
                                        }
                                        if (var193 >= 0 && var193 < var45.wid && var206 >= 0 && var206 < var45.hei) {
                                            if (var45.collisions[var193 + var206 * var45.wid] & 8 != 0) {
                                                if (var193 < 0 || var193 >= var45.wid || var206 + 1 < 0 || var206 + 1 >= var45.hei || var45.collisions[var193 + (var206 + 1) * var45.wid] & 1 != 0) {
                                                    var51 = var193 >= 0 && var193 < var45.wid && var206 - 1 >= 0 && var206 - 1 < var45.hei && var45.collisions[var193 + (var206 - 1) * var45.wid] & 512 != 0;
                                                } else {
                                                    var51 = true;
                                                }
                                            } else {
                                                var51 = false;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                }
                                if (!var51) {
                                    if (this._level == null) {
                                        var404 = null;
                                    } else {
                                        var404 = this._level.map;
                                    }
                                    var406 = cast(null, Int);
                                    wid9 = var404.wid;
                                    var409 = var193 + var206 * var404.wid;
                                    if (var409 >= var404.fastSpots.length) {
                                        var52 = false;
                                    } else {
                                        fastSpots3 = cast var404.fastSpots;
                                        var414 = var404.fastSpots[var409];
                                        if (var414 != null) {
                                            if (var406 > 31) {
                                                var418 = var414.high;
                                            } else {
                                                var418 = var414.low;
                                            }
                                            var52 = var418 & 1 << var406 != 0;
                                        } else {
                                            var52 = false;
                                        }
                                    }
                                } else {
                                    var52 = true;
                                }
                                var423 = !var52;
                            } else {
                                var423 = true;
                            }
                            if (var423) {
                                var162 = false;
                            } else {
                                var426 = var206 - var184;
                                var427 = var193 - var171;
                                var429 = (var426 < 0 ? -var426 : var426);
                                var431 = (var427 < 0 ? -var427 : var427);
                                var432 = var429 > var431;
                                if (var429 > var431) {
                                    var207 = var184;
                                    var39 = var171;
                                    var40 = var206;
                                    var41 = var193;
                                }
                                if (var40 < var207) {
                                    var433 = var207;
                                    var207 = var40;
                                    var40 = var433;
                                    var434 = var39;
                                    var39 = var41;
                                    var41 = var434;
                                }
                                var435 = var40 - var207;
                                var436 = var41 - var39;
                                var438 = Math.floor((var41 - var39 < 0 ? -var436 : var436));
                                var442 = Math.floor(var435 / 2.0);
                                var56 = var39;
                                var57 = (var39 < var41 ? 1 : -1);
                                var443 = true;
                                if (var432) {
                                    var59 = var40 + 1;
                                    for (var444 in var207...var59) {
                                        if (this._level == null) {
                                            var446 = null;
                                        } else {
                                            var446 = this._level.map;
                                        }
                                        if (var56 >= 0 && var56 < var446.wid && var444 >= 0 && var444 < var446.hei) {
                                            if (var56 >= 0 && var56 < var446.wid && var444 >= 0 && var444 < var446.hei) {
                                                wid4 = var446.wid;
                                                var465 = var446.collisions[var56 + var444 * var446.wid] & 1 != 0;
                                            } else {
                                                var465 = true;
                                            }
                                            if (var465) {
                                                wid10 = var446.wid;
                                                if (var446.collisions[var56 + var444 * var446.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var479 = null;
                                                        } else {
                                                            var479 = this._level.map;
                                                        }
                                                        if (var56 >= 0 && var56 < var479.wid && var444 >= 0 && var444 < var479.hei) {
                                                            if (var479.collisions[var56 + var444 * var479.wid] & 8 != 0) {
                                                                if (var56 < 0 || var56 >= var479.wid || var444 + 1 < 0 || var444 + 1 >= var479.hei || var479.collisions[var56 + (var444 + 1) * var479.wid] & 1 != 0) {
                                                                    var65 = var56 >= 0 && var56 < var479.wid && var444 - 1 >= 0 && var444 - 1 < var479.hei && var479.collisions[var56 + (var444 - 1) * var479.wid] & 512 != 0;
                                                                } else {
                                                                    var65 = true;
                                                                }
                                                            } else {
                                                                var65 = false;
                                                            }
                                                        } else {
                                                            var65 = false;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var479 = null;
                                                } else {
                                                    var479 = this._level.map;
                                                }
                                                if (var56 >= 0 && var56 < var479.wid && var444 >= 0 && var444 < var479.hei) {
                                                    if (var479.collisions[var56 + var444 * var479.wid] & 8 != 0) {
                                                        if (var56 < 0 || var56 >= var479.wid || var444 + 1 < 0 || var444 + 1 >= var479.hei || var479.collisions[var56 + (var444 + 1) * var479.wid] & 1 != 0) {
                                                            var65 = var56 >= 0 && var56 < var479.wid && var444 - 1 >= 0 && var444 - 1 < var479.hei && var479.collisions[var56 + (var444 - 1) * var479.wid] & 512 != 0;
                                                        } else {
                                                            var65 = true;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        }
                                        if (!var65) {
                                            if (this._level == null) {
                                                var533 = null;
                                            } else {
                                                var533 = this._level.map;
                                            }
                                            var535 = cast(null, Int);
                                            wid11 = var533.wid;
                                            var538 = var56 + var444 * var533.wid;
                                            if (var538 >= var533.fastSpots.length) {
                                                var67 = false;
                                            } else {
                                                fastSpots4 = cast var533.fastSpots;
                                                var543 = var533.fastSpots[var538];
                                                if (var543 != null) {
                                                    if (var535 > 31) {
                                                        var547 = var543.high;
                                                    } else {
                                                        var547 = var543.low;
                                                    }
                                                    var67 = var547 & 1 << var535 != 0;
                                                } else {
                                                    var67 = false;
                                                }
                                            }
                                        } else {
                                            var67 = true;
                                        }
                                        if (!var67) {
                                            var443 = false;
                                            break;
                                        }
                                        var553 = var442 - var438;
                                        var442 = var553;
                                        if (var553 < 0) {
                                            var56 += var57;
                                            var442 += var435;
                                        }
                                    }
                                } else {
                                    var559 = var40 + 1;
                                    for (var560 in var207...var559) {
                                        if (this._level == null) {
                                            var562 = null;
                                        } else {
                                            var562 = this._level.map;
                                        }
                                        if (var560 >= 0 && var560 < var562.wid && var56 >= 0 && var56 < var562.hei) {
                                            if (var560 >= 0 && var560 < var562.wid && var56 >= 0 && var56 < var562.hei) {
                                                wid12 = var562.wid;
                                                var584 = var562.collisions[var560 + var56 * var562.wid] & 1 != 0;
                                            } else {
                                                var584 = true;
                                            }
                                            if (var584) {
                                                wid13 = var562.wid;
                                                if (var562.collisions[var560 + var56 * var562.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var598 = null;
                                                        } else {
                                                            var598 = this._level.map;
                                                        }
                                                        if (var560 >= 0 && var560 < var598.wid && var56 >= 0 && var56 < var598.hei) {
                                                            if (var598.collisions[var560 + var56 * var598.wid] & 8 != 0) {
                                                                if (var560 < 0 || var560 >= var598.wid || var56 + 1 < 0 || var56 + 1 >= var598.hei || var598.collisions[var560 + (var56 + 1) * var598.wid] & 1 != 0) {
                                                                    var653 = var560 >= 0 && var560 < var598.wid && var56 - 1 >= 0 && var56 - 1 < var598.hei && var598.collisions[var560 + (var56 - 1) * var598.wid] & 512 != 0;
                                                                } else {
                                                                    var653 = true;
                                                                }
                                                            } else {
                                                                var653 = false;
                                                            }
                                                        } else {
                                                            var653 = false;
                                                        }
                                                    } else {
                                                        var653 = false;
                                                    }
                                                } else {
                                                    var653 = true;
                                                }
                                            } else {
                                                var653 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var598 = null;
                                                } else {
                                                    var598 = this._level.map;
                                                }
                                                if (var560 >= 0 && var560 < var598.wid && var56 >= 0 && var56 < var598.hei) {
                                                    if (var598.collisions[var560 + var56 * var598.wid] & 8 != 0) {
                                                        if (var560 < 0 || var560 >= var598.wid || var56 + 1 < 0 || var56 + 1 >= var598.hei || var598.collisions[var560 + (var56 + 1) * var598.wid] & 1 != 0) {
                                                            var653 = var560 >= 0 && var560 < var598.wid && var56 - 1 >= 0 && var56 - 1 < var598.hei && var598.collisions[var560 + (var56 - 1) * var598.wid] & 512 != 0;
                                                        } else {
                                                            var653 = true;
                                                        }
                                                    } else {
                                                        var653 = false;
                                                    }
                                                } else {
                                                    var653 = false;
                                                }
                                            } else {
                                                var653 = false;
                                            }
                                        }
                                        if (!var653) {
                                            if (this._level == null) {
                                                var655 = null;
                                            } else {
                                                var655 = this._level.map;
                                            }
                                            var657 = cast(null, Int);
                                            wid14 = var655.wid;
                                            var660 = var560 + var56 * var655.wid;
                                            if (var660 >= var655.fastSpots.length) {
                                                var663 = false;
                                            } else {
                                                fastSpots5 = cast var655.fastSpots;
                                                var666 = var655.fastSpots[var660];
                                                if (var666 != null) {
                                                    if (var657 > 31) {
                                                        var670 = var666.high;
                                                    } else {
                                                        var670 = var666.low;
                                                    }
                                                    var663 = var670 & 1 << var657 != 0;
                                                } else {
                                                    var663 = false;
                                                }
                                            }
                                        } else {
                                            var663 = true;
                                        }
                                        if (!var663) {
                                            var443 = false;
                                            break;
                                        }
                                        var676 = var442 - var438;
                                        var442 = var676;
                                        if (var676 < 0) {
                                            var56 += var57;
                                            var442 += var435;
                                        }
                                    }
                                }
                                var162 = var443;
                            }
                        } else {
                            var680 = var171;
                            var681 = var184;
                            var682 = var193;
                            var683 = var206;
                            if (false) {
                                var68 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var68 = this.isPositionEmpty;
                            }
                            if (var68(var171, var184) && var68(var193, var206)) {
                                var687 = var206 - var184;
                                var688 = var193 - var171;
                                var690 = (var687 < 0 ? -var687 : var687);
                                var692 = (var688 < 0 ? -var688 : var688);
                                var693 = var690 > var692;
                                if (var690 > var692) {
                                    var680 = var184;
                                    var681 = var171;
                                    var682 = var206;
                                    var683 = var193;
                                }
                                if (var682 < var680) {
                                    var694 = var680;
                                    var680 = var682;
                                    var682 = var694;
                                    var695 = var681;
                                    var681 = var683;
                                    var683 = var695;
                                }
                                var696 = var682 - var680;
                                var697 = var683 - var681;
                                var701 = Math.floor((var683 - var681 < 0 ? -var697 : var697));
                                var705 = Math.floor(var696 / 2.0);
                                var706 = var681;
                                var707 = (var681 < var683 ? 1 : -1);
                                var708 = true;
                                if (var693) {
                                    var711 = var682 + 1;
                                    for (var712 in var680...var711) {
                                        if (!var68(var706, var712)) {
                                            var708 = false;
                                            break;
                                        }
                                        var715 = var705 - var701;
                                        var705 = var715;
                                        if (var715 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                } else {
                                    var721 = var682 + 1;
                                    for (var722 in var680...var721) {
                                        if (!var68(var722, var706)) {
                                            var708 = false;
                                            break;
                                        }
                                        var725 = var705 - var701;
                                        var705 = var725;
                                        if (var725 < 0) {
                                            var706 += var707;
                                            var705 += var696;
                                        }
                                    }
                                }
                                var162 = var708;
                            } else {
                                var162 = false;
                            }
                        }
                    }
                } else {
                    var162 = false;
                }
                if (var162) {
                    found = false;
                    var731 = this._level;
                    entitiesByClass2 = this._level.entitiesByClass;
                    var734 = pr.Level.inlineL41(entitiesByClass2, 47871);
                    for (e1 in (cast var734 : Array<en.inter.DarknessRemover>)) {
                        if (e1 != this && e1.active) {
                            if (e1 == null) {
                                var742 = 99999.0;
                            } else {
                                cx6 = this.cx;
                                cx7 = this.cx;
                                xr4 = this.xr;
                                var748 = (cx7 + this.xr) * 24.0;
                                cy6 = this.cy;
                                cy7 = this.cy;
                                yr4 = this.yr;
                                var754 = (cy7 + this.yr) * 24.0;
                                hei4 = this.hei;
                                var758 = var754 - this.hei * 0.5;
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var764 = (e1Cx2 + e1.xr) * 24.0;
                                e1Cy = e1.cy;
                                e1Cy2 = e1.cy;
                                e1Yr = e1.yr;
                                var770 = (e1Cy2 + e1.yr) * 24.0;
                                e1Hei = e1.hei;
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
                if (e == null) {
                    var799 = 99999.0;
                } else {
                    cx8 = this.cx;
                    cx9 = this.cx;
                    xr5 = this.xr;
                    var805 = (cx9 + this.xr) * 24.0;
                    cy8 = this.cy;
                    cy9 = this.cy;
                    yr5 = this.yr;
                    var811 = (cy9 + this.yr) * 24.0;
                    hei5 = this.hei;
                    var815 = var811 - this.hei * 0.5;
                    eCx7 = e.cx;
                    eCx8 = e.cx;
                    eXr3 = e.xr;
                    var821 = (eCx8 + e.xr) * 24.0;
                    eCy7 = e.cy;
                    eCy8 = e.cy;
                    eYr3 = e.yr;
                    var827 = (eCy8 + e.yr) * 24.0;
                    eHei3 = e.hei;
                    var830 = e.hei * 0.5;
                    var799 = Math.sqrt((var805 - var821) * (var805 - var821) + (var815 - (var827 - var830)) * (var815 - (var827 - var830)));
                }
                if (this.getLightRadius() + e.radius >= var799) {
                    e.reduceDarkness(0.2);
                }
            }
            if (this._level == null) {
                var845 = null;
            } else {
                var845 = this._level.map;
            }
            var var71: Null<Int> = 3;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var845.infos.flagsProps;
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
                lightColor = this.getLightColor();
                var82 = cast 1;
                if (var82 == null) {
                    var82 = 1.0;
                }
                FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, lightColor, 120.0, var82, null, null);
                this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
                if (this._level == null) {
                    var938 = null;
                } else {
                    var938 = this._level.map;
                }
                var95 = 3;
                infosFlagsProps2 = var938.infos.flagsProps;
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.permanent = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.active = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.depleted = input4.get(inPos4) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxRadius = float;
    }
}
