// This file has been completely decompiled.
package tool;

import level.LevelMap;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.HParticle.HParticleList;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.misc.Lib;
import shader.GlowKey;
import shader.GradientHiLo;
import shader.NormalMap;

enum __ClosureCtx_21270 {
    Ctx(arg0: (Void -> Bool), arg1: (Void -> Bool));
}

enum __ClosureCtx_21273 {
    Ctx(arg0: HSprite, arg1: NormalMap);
}

class HeroHead implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.HeroHead);

    public var level: pr.Level;
    public var hero: en.Hero;
    public var parent: h2d.Object<Dynamic>;
    public var lastLookingBackward: Bool;
    public var lastHeadBehind: Bool;
    public var isMoving: Bool;
    public var heroHasHead: Bool;
    public var forcedPos: tool.FPoint;
    public var forcedCustomHead: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
    public var customHead: Bool;
    public var customHeadSpr: HSprite;
    public var _customHeadInfoCache: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
    public var headParts: Array<HSprite>;
    public var isPlayingInitialAnim: Bool;
    public var alwaysShowHead: Bool;
    public var customHeadInf: { var alwaysShow: Bool; @:optional var anims: Array<Dynamic>; @:optional var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; };
    public var customEyeInf: { var alwaysShow: Bool; @:optional var anims: Array<Dynamic>; @:optional var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; };
    public var customBackInf: { var alwaysShow: Bool; @:optional var anims: Array<Dynamic>; @:optional var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; };
    public var customBackSpr: HSprite;
    public var alwaysShowBack: Bool;
    public var pool: ParticlePool;
    public var headNormalSb: HSpriteBatch;
    public var headAddSb: HSpriteBatch;
    public var headBlack: Int;
    public var eye: HSprite;
    public var alwaysShowEye: Bool;
    public var eyeDir: Float;
    public var cd: tool.Cooldown;
    public var headModes: Array<{ var duration: Float; var id: Int; var mode: tool.HeadMode; }>;
    public var cineHeadMode: tool.HeadMode;
    public var fromUI: Bool;
    public var __uid: Int;

    public function new() {
        var var11: Int = hxbit.Serializer.SEQ << 24;
        var var14: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var14;
        this.__uid = var11 | var14;
        this.fromUI = false;
        this.headModes = new Array();
        this.alwaysShowEye = false;
        this.alwaysShowBack = false;
        this.alwaysShowHead = false;
        this.isPlayingInitialAnim = false;
        this.headParts = null;
        this._customHeadInfoCache = null;
        this.customHead = false;
        this.forcedCustomHead = null;
        this.forcedPos = null;
        this.isMoving = false;
        this.lastHeadBehind = false;
        this.lastLookingBackward = false;
        this.parent = null;
        this.eyeDir = 0.0;
    }

    public function get_headMode(): tool.HeadMode {
        var var7: { var duration: Float; var id: Int; var mode: tool.HeadMode; };
        if (this.cineHeadMode != null) {
            return this.cineHeadMode;
        }
        if (this.headModes.length > 0) {
            var7 = this.headModes[this.headModes.length - 1];
        } else {
            return tool.HeadMode.Normal;
        }
        return var7.mode;
    }

    public function init(level_: pr.Level, parent: h2d.Object<Dynamic>, fromUI: Bool = false): Void {
        var var22: Float;
        var var27: Float;
        var var33: Float;
        var var38: Float;
        var var121: Float;
        var var46: Float;
        var var160: Int;
        var var161: Int;
        var var162: Int;
        var var177: Float;
        var var178: Float;
        var var179: Float;
        var var73: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        this.hero = pr.Game.ME.hero;
        this.level = level_;
        this.parent = parent;
        this.fromUI = fromUI;
        this.headParts = ([] : Array<HSprite>);
        if (this.headModes == null) {
            this.headModes = new Array();
        }
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        this.cd.init(this.onCooldownEnd);
        var scrollerFogColor: h3d.Vector = level_.lDisp.level.scroller.fogColor;
        var w2: Float = scrollerFogColor.w;
        if (w2 < 0.0) {
            var22 = 0.0;
        } else {
            if (w2 > 1.0) {
                var22 = 1.0;
            } else {
                var22 = w2;
            }
        }
        var var86: Int = Std.int(var22 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        if (x2 < 0.0) {
            var27 = 0.0;
        } else {
            if (x2 > 1.0) {
                var27 = 1.0;
            } else {
                var27 = x2;
            }
        }
        var var92: Int = var86 | Std.int(var27 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        if (y2 < 0.0) {
            var33 = 0.0;
        } else {
            if (y2 > 1.0) {
                var33 = 1.0;
            } else {
                var33 = y2;
            }
        }
        var var99: Int = var92 | Std.int(var33 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        if (z2 < 0.0) {
            var38 = 0.0;
        } else {
            if (z2 > 1.0) {
                var38 = 1.0;
            } else {
                var38 = z2;
            }
        }
        var var107: Int = var99 | Std.int(var38 * 255.0 + 0.499) & 16777215;
        var var116: Float = (var107 >> 16 & 255) / 255.0;
        var var118: Float = (var107 >> 8 & 255) / 255.0;
        var var120: Float = (var107 & 255) / 255.0;
        if (var118 >= var116 && var120 >= var116) {
            var121 = var116;
        } else {
            if (var120 >= var118) {
                var121 = var118;
            } else {
                var121 = var120;
            }
        }
        if (var116 >= var118 && var116 >= var120) {
            var46 = var116;
        } else {
            if (var118 >= var120) {
                var46 = var118;
            } else {
                var46 = var120;
            }
        }
        var var47: Float = var46 - var121;
        var var48: Float = 0.0;
        var var49: Float = 0.0;
        if (var47 != 0.0) {
            var49 = var47 / var46;
            var var127: Float = ((var46 - var116) / 6.0 + var47 / 2.0) / var47;
            var var133: Float = ((var46 - var118) / 6.0 + var47 / 2.0) / var47;
            var var139: Float = ((var46 - var120) / 6.0 + var47 / 2.0) / var47;
            if (var116 == var46) {
                var48 = var139 - var133;
            } else {
                if (var118 == var46) {
                    var48 = 0.3333333333333333 + var127 - var139;
                } else {
                    if (var120 == var46) {
                        var48 = 0.6666666666666666 + var133 - var127;
                    }
                }
            }
            if (var48 < 0.0) {
                var48 += 1.0;
            }
            if (var48 > 1.0) {
                var48 -= 1.0;
            }
        }
        if (var49 == 0.0) {
            var var58: Int = Math.round(0.1 * 255.0);
            var160 = var58;
            var161 = var58;
            var162 = var58;
        } else {
            var var164: Float = var48 * 6.0;
            var var165: Int = Math.floor(var48 * 6.0);
            var var167: Float = 0.1 * (1.0 - var49);
            var var169: Float = 0.1 * (1.0 - var49 * (var164 - var165));
            var var175: Float = 0.1 * (1.0 - var49 * (1.0 - (var164 - var165)));
            if (var165 != 0 && var165 != 6) {
                switch (var165) {
                    case 1:
                        var177 = var169;
                        var178 = 0.1;
                        var179 = var167;
                    case 2:
                        var177 = var167;
                        var178 = 0.1;
                        var179 = var175;
                    case 3:
                        var177 = var167;
                        var178 = var169;
                        var179 = 0.1;
                    case 4:
                        var177 = var175;
                        var178 = var167;
                        var179 = 0.1;
                    default:
                        var177 = 0.1;
                        var178 = var167;
                        var179 = var169;
                }
            } else {
                var177 = 0.1;
                var178 = var175;
                var179 = var167;
            }
            var162 = Math.round(var177 * 255.0);
            var161 = Math.round(var178 * 255.0);
            var160 = Math.round(var179 * 255.0);
        }
        this.headBlack = var162 << 16 | var161 << 8 | var160;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var73 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var73 = this._customHeadInfoCache;
            } else {
                var73 = this.forcedCustomHead;
            }
        }
        var dynamicLoadAtlas: DynamicLoadAtlas = Assets.getDynamicLoadAtlasEnumFromString(var73.atlas);
        if (dynamicLoadAtlas != DynamicLoadAtlas.Unknow) {
            Assets.loadAtlas(dynamicLoadAtlas);
        }
        this.initHead(level_, Const.DP_ROOM_MAIN_HERO);
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
    }

    public function initHead(level_: pr.Level, layer: Int): Void {
        var var28: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var29: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var30: Bool;
        var customHeadSpr2: HSprite;
        var customBackSpr2: HSprite;
        if (this.pool != null) {
            this.pool.dispose();
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pool = new ParticlePool(assetsFx.pages[0], 100, 30);
        if (this.headNormalSb != null) {
            var headNormalSb2: HSpriteBatch = this.headNormalSb;
            if (headNormalSb2 != null && headNormalSb2.parent != null) {
                headNormalSb2.parent.removeChild(headNormalSb2);
            }
        }
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.headNormalSb = new HSpriteBatch(assetsFx2.pages[0], this.parent);
        this.headNormalSb.hasRotationScale = true;
        if (this.parent == null) {
            level_.scroller.addChildAt(this.headNormalSb, layer);
        }
        if (this.headAddSb != null) {
            var headAddSb2: HSpriteBatch = this.headAddSb;
            if (headAddSb2 != null && headAddSb2.parent != null) {
                headAddSb2.parent.removeChild(headAddSb2);
            }
        }
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.headAddSb = new HSpriteBatch(assetsFx3.pages[0], this.parent);
        this.headAddSb.hasRotationScale = true;
        this.headAddSb.blendMode = h2d.BlendMode.Add;
        if (this.parent == null) {
            level_.scroller.addChildAt(this.headAddSb, layer);
        }
        if (this.eye != null) {
            var eye3: HSprite = this.eye;
            if (eye3 != null && eye3.parent != null) {
                eye3.parent.removeChild(eye3);
            }
        }
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var28 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var28 = this._customHeadInfoCache;
            } else {
                var28 = this.forcedCustomHead;
            }
        }
        if (var28 != null) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var29 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var29 = this._customHeadInfoCache;
                } else {
                    var29 = this.forcedCustomHead;
                }
            }
            var30 = var29.properties.length > 0;
        } else {
            var30 = false;
        }
        if (var30) {
            if (this.customHeadSpr != null) {
                customHeadSpr2 = this.customHeadSpr;
                if (customHeadSpr2 != null && customHeadSpr2.parent != null) {
                    customHeadSpr2.parent.removeChild(customHeadSpr2);
                }
                this.customHeadSpr = null;
            }
            if (this.customBackSpr != null) {
                customBackSpr2 = this.customBackSpr;
                if (customBackSpr2 != null && customBackSpr2.parent != null) {
                    customBackSpr2.parent.removeChild(customBackSpr2);
                }
                this.customBackSpr = null;
            }
            this.initCustomHead();
            this.customHead = true;
        } else {
            var var31: Null<Int> = 0;
            var var33: Null<Float> = 0.5;
            var var34: Null<Float> = 0.5;
            var parent2: h2d.Object<Dynamic> = this.parent;
            if (var34 == null) {
                var34 = 0.0;
            }
            if (var33 == null) {
                var33 = 0.0;
            }
            if (var31 == null) {
                var31 = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", var31, null);
            if (parent2 != null) {
                parent2.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var33, Float);
            pivot2.centerFactorY = cast(var34, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.eye = hSprite;
            var eye2: HSprite = this.eye;
            eye2.posChanged = true;
            eye2.rotation = 1.57;
            this.customHead = false;
            this.eye.blendMode = h2d.BlendMode.Add;
        }
        if (this.eye != null && this.parent == null) {
            level_.scroller.addChildAt(this.eye, Const.DP_ROOM_MAIN_HERO);
        }
    }

    public function initCustomHead(): Void {
        var var11: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var12: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var13: Bool;
        var var103: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var116: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var19: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var part: Int;
        var baseSpr: String;
        var anims: Array<Dynamic>;
        var offsetX: Int;
        var offsetY: Int;
        var scale: Float;
        var colorDark: Null<Int>;
        var colorLight: Null<Int>;
        var var33: Null<Int>;
        var var35: Null<Float>;
        var var36: Null<Float>;
        var parent2: h2d.Object<Dynamic>;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var spr: HSprite = cast null;
        var var144: Null<Int>;
        var var146: Null<Float>;
        var var148: Null<Float>;
        var parent3: h2d.Object<Dynamic>;
        var hSprite2: HSprite;
        var pivot3: SpritePivot;
        var var166: Null<Int>;
        var var168: Null<Float>;
        var var170: Null<Float>;
        var parent4: h2d.Object<Dynamic>;
        var hSprite3: HSprite;
        var pivot4: SpritePivot;
        var colorD: Null<Int>;
        var colorL: Null<Int>;
        var normalTexture: h3d.mat.Texture;
        var nrmShader: NormalMap;
        var var257: h2d.BlendMode;
        var getStateAnimCond: ((Int, Int) -> (Void -> Bool)) = function(mode: Int, state: Int): (Void -> Bool) {
        var funcMode: (Void -> Bool) = switch (mode) {
            case 0: () -> true;
            case 1: function(): Bool {
        if (!this.hero.isChargingSkill() && !this.hero.cd.fastCheck.exists(174063616)) {
            return Assets.checkBackFrames(this.hero.spr, 4);
        }
        return true;
        };
            case 2: function(): Bool {
        var headMode: tool.HeadMode = this.get_headMode();
        switch (headMode) {
            case Fire(_, _):
                return true;
            default:
        }
        return false;
        };
            case 3: function(): Bool {
        var headMode: tool.HeadMode = this.get_headMode();
        switch (headMode) {
            case Electric(_, _):
                return true;
            default:
        }
        return false;
        };
            default: () -> true;
        }
        var funcState: (Void -> Bool) = switch (state) {
            case 0: function(): Bool {
        var var3: LevelMap;
        var var24: LevelMap;
        var cx2: Int;
        var var26: Int;
        var yr2: Float;
        var var9: LevelMap;
        var var49: LevelMap;
        var cx3: Int;
        var cy2: Int;
        var var60: Int;
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero._level != null) {
            if (arg0Hero._level == null) {
                var3 = null;
            } else {
                var3 = arg0Hero._level.map;
            }
            if (var3 != null) {
                if (arg0Hero._level == null) {
                    var24 = null;
                } else {
                    var24 = arg0Hero._level.map;
                }
                cx2 = arg0Hero.cx;
                var26 = arg0Hero.cy + 1;
                if (cx2 < 0 || cx2 >= var24.wid || var26 < 0 || var26 >= var24.hei || var24.collisions[cx2 + var26 * var24.wid] & 1 != 0) {
                    yr2 = arg0Hero.yr;
                    if (arg0Hero._level == null) {
                        var9 = null;
                    } else {
                        var9 = arg0Hero._level.map;
                    }
                    if (yr2 >= var9.getGroundYr(arg0Hero.cx, arg0Hero.cy, arg0Hero.xr, arg0Hero.yr) && arg0Hero.dy == 0.0) {
                        return true;
                    }
                }
                if (!arg0Hero.ignoreSlopes && Math.abs(arg0Hero.dy) < 0.1) {
                    if (arg0Hero._level == null) {
                        var49 = null;
                    } else {
                        var49 = arg0Hero._level.map;
                    }
                } else {
                    return false;
                }
                cx3 = arg0Hero.cx;
                cy2 = arg0Hero.cy;
                if (cx3 >= 0 && cx3 < var49.wid && cy2 >= 0 && cy2 < var49.hei) {
                    var60 = var49.collisions[cx3 + cy2 * var49.wid];
                } else {
                    return false;
                }
                return var60 & 512 != 0;
            }
        }
        return false;
        };
            case 1: function(): Bool {
        var var6: LevelMap;
        var var34: LevelMap;
        var cx2: Int;
        var var36: Int;
        var yr2: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var59: LevelMap;
        var var61: Int;
        var var62: Int;
        var var77: Bool;
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.collisionMode != CollisionMode.Ladder && arg0Hero.collisionMode != CollisionMode.WallGrab && this.hero.collisionMode != CollisionMode.Pully) {
            var arg0Hero2: en.Hero = this.hero;
            if (arg0Hero2._level != null) {
                if (arg0Hero2._level == null) {
                    var6 = null;
                } else {
                    var6 = arg0Hero2._level.map;
                }
                if (var6 != null) {
                    if (arg0Hero2._level == null) {
                        var34 = null;
                    } else {
                        var34 = arg0Hero2._level.map;
                    }
                    cx2 = arg0Hero2.cx;
                    var36 = arg0Hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var34.wid || var36 < 0 || var36 >= var34.hei || var34.collisions[cx2 + var36 * var34.wid] & 1 != 0) {
                        yr2 = arg0Hero2.yr;
                        if (arg0Hero2._level == null) {
                            var12 = null;
                        } else {
                            var12 = arg0Hero2._level.map;
                        }
                        groundYr = var12.getGroundYr(arg0Hero2.cx, arg0Hero2.cy, arg0Hero2.xr, arg0Hero2.yr);
                        if (yr2 >= groundYr && arg0Hero2.dy == 0.0) {
                            var22 = true;
                        } else {
                            if (!arg0Hero2.ignoreSlopes && Math.abs(arg0Hero2.dy) < 0.1) {
                                if (arg0Hero2._level == null) {
                                    var59 = null;
                                } else {
                                    var59 = arg0Hero2._level.map;
                                }
                                var61 = arg0Hero2.cx;
                                var62 = arg0Hero2.cy;
                                var22 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!arg0Hero2.ignoreSlopes && Math.abs(arg0Hero2.dy) < 0.1) {
                            if (arg0Hero2._level == null) {
                                var59 = null;
                            } else {
                                var59 = arg0Hero2._level.map;
                            }
                            var61 = arg0Hero2.cx;
                            var62 = arg0Hero2.cy;
                            var22 = var61 >= 0 && var61 < var59.wid && var62 >= 0 && var62 < var59.hei && var59.collisions[var61 + var62 * var59.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    var22 = false;
                }
            } else {
                var22 = false;
            }
            var77 = !var22;
        } else {
            var77 = false;
        }
        return var77 && this.hero.dy > 0.1;
        };
            case 2: () -> this.hero.dx != 0.0 || this.hero.bdx != 0.0;
            default: () -> true;
        }
        return (__anon_34895).bind(__ClosureCtx_21270.Ctx(funcMode, funcState));
    };
        var getStateAnimPrio: ((Int, Int) -> Int) = __anon_34896;
        var atlas: SpriteLib = Assets.fx;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var11 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var11 = this._customHeadInfoCache;
            } else {
                var11 = this.forcedCustomHead;
            }
        }
        if (var11.atlas != null) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var12 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var12 = this._customHeadInfoCache;
                } else {
                    var12 = this.forcedCustomHead;
                }
            }
            var13 = var12.atlas != "";
        } else {
            var13 = false;
        }
        if (var13) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var103 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var103 = this._customHeadInfoCache;
                } else {
                    var103 = this.forcedCustomHead;
                }
            }
            var dynamicLoadAtlas: DynamicLoadAtlas = Assets.getDynamicLoadAtlasEnumFromString(var103.atlas);
            if (dynamicLoadAtlas != DynamicLoadAtlas.Unknow) {
                atlas = Assets.tryGetAtlas(dynamicLoadAtlas);
            }
        }
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var116 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var116 = this._customHeadInfoCache;
            } else {
                var116 = this.forcedCustomHead;
            }
        }
        var glowData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = tool.CdbTypeConverter.getGlowData(cast var116);
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var19 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var19 = this._customHeadInfoCache;
            } else {
                var19 = this.forcedCustomHead;
            }
        }
        for (props in var19.properties) {
            part = props.part;
            baseSpr = props.baseSpr;
            anims = props.anims;
            offsetX = props.offsetX;
            offsetY = props.offsetY;
            scale = props.scale;
            colorDark = props.colorDark;
            colorLight = props.colorLight;
            switch (part) {
                case 0:
                    var33 = 0;
                    var35 = 0.5;
                    var36 = 0.5;
                    parent2 = this.parent;
                    if (var36 == null) {
                        var36 = 0.0;
                    }
                    if (var35 == null) {
                        var35 = 0.0;
                    }
                    if (var33 == null) {
                        var33 = 0;
                    }
                    hSprite = new HSprite(atlas, baseSpr, var33, null);
                    if (parent2 != null) {
                        parent2.addChild(hSprite);
                    }
                    pivot2 = hSprite.pivot;
                    pivot2.centerFactorX = cast(var35, Float);
                    pivot2.centerFactorY = cast(var36, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    if (null != null) {
                        hSprite.smooth = null;
                    }
                    this.customHeadSpr = hSprite;
                    spr = this.customHeadSpr;
                    this.customHeadInf = props;
                    this.alwaysShowHead = props.alwaysShow;
                case 1:
                    var144 = 0;
                    var146 = 0.5;
                    var148 = 0.5;
                    parent3 = this.parent;
                    if (var148 == null) {
                        var148 = 0.0;
                    }
                    if (var146 == null) {
                        var146 = 0.0;
                    }
                    if (var144 == null) {
                        var144 = 0;
                    }
                    hSprite2 = new HSprite(atlas, baseSpr, var144, null);
                    if (parent3 != null) {
                        parent3.addChild(hSprite2);
                    }
                    pivot3 = hSprite2.pivot;
                    pivot3.centerFactorX = cast(var146, Float);
                    pivot3.centerFactorY = cast(var148, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    if (null != null) {
                        hSprite2.smooth = null;
                    }
                    this.eye = hSprite2;
                    spr = this.eye;
                    this.customEyeInf = props;
                    this.alwaysShowEye = props.alwaysShow;
                case 2:
                    var166 = 0;
                    var168 = 0.5;
                    var170 = 0.5;
                    parent4 = this.parent;
                    if (var170 == null) {
                        var170 = 0.0;
                    }
                    if (var168 == null) {
                        var168 = 0.0;
                    }
                    if (var166 == null) {
                        var166 = 0;
                    }
                    hSprite3 = new HSprite(atlas, baseSpr, var166, null);
                    if (parent4 != null) {
                        parent4.addChild(hSprite3);
                    }
                    pivot4 = hSprite3.pivot;
                    pivot4.centerFactorX = cast(var168, Float);
                    pivot4.centerFactorY = cast(var170, Float);
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                    if (null != null) {
                        hSprite3.smooth = null;
                    }
                    this.customBackSpr = hSprite3;
                    spr = this.customBackSpr;
                    this.customBackInf = props;
                    this.customBackSpr.set_visible(false);
                    this.alwaysShowBack = props.alwaysShow;
            }
            if (colorDark != null || colorLight != null) {
                colorD = (colorDark != null ? colorDark : colorLight);
                colorL = (colorLight != null ? colorLight : colorDark);
                (cast spr.addShader(new GradientHiLo(cast(colorD, Int), cast(colorL, Int), null)) : GradientHiLo);
            }
            if (glowData != null && glowData.length > 0) {
                (cast spr.addShader(new GlowKey(glowData)) : GlowKey);
            }
            normalTexture = spr.lib.getNormalMapFromSprite(spr);
            if (normalTexture != null) {
                nrmShader = new NormalMap(normalTexture);
                (cast spr.addShader(nrmShader) : NormalMap);
                spr.onPageChange = (__anon_34897).bind(__ClosureCtx_21273.Ctx(spr, nrmShader));
            }
            for (anim in (cast props.anims : Array<{ var mode: Int; var states: Array<Dynamic>; var transitions: Array<Dynamic>; }>)) {
                for (state in (cast anim.states : Array<{ var animId: String; var animSpd: Float; var state: Int; }>)) {
                    spr.get_anim().registerStateAnim(state.animId, getStateAnimPrio(anim.mode, state.state), state.animSpd, getStateAnimCond(anim.mode, state.state));
                    if (state.state == 0) {
                        spr.get_anim().play(state.animId, null, null).loop(null).onEnd(spr.get_anim().stopWithStateAnims);
                        this.isPlayingInitialAnim = true;
                    }
                }
                for (trans in (cast anim.transitions : Array<{ var animId: String; var animSpd: Float; var from: String; var to: String; }>)) {
                    spr.get_anim().registerTransition(trans.from, trans.to, trans.animId, trans.animSpd, null, null);
                }
            }
            this.headParts.push(spr);
        }
        if (this.customHeadSpr != null && this.parent == null) {
            this.level.scroller.addChildAt(this.customHeadSpr, Const.DP_ROOM_MAIN_HERO);
        }
        if (this.customBackSpr != null && this.parent == null) {
            this.level.scroller.addChildAt(this.customBackSpr, Const.DP_ROOM_MAIN_HERO);
        }
        if (this.eye != null) {
            var eye2: HSprite = this.eye;
            if (this.hero.spr.blendMode == h2d.BlendMode.Add) {
                var257 = h2d.BlendMode.Add;
            } else {
                var257 = h2d.BlendMode.Alpha;
            }
            eye2.blendMode = var257;
        }
    }

    public function dispose(): Void {
        this.pool.dispose();
        this.pool = null;
        this.cd = null;
        var headNormalSb2: HSpriteBatch = this.headNormalSb;
        if (headNormalSb2 != null && headNormalSb2.parent != null) {
            headNormalSb2.parent.removeChild(headNormalSb2);
        }
        this.headNormalSb = null;
        var headAddSb2: HSpriteBatch = this.headAddSb;
        if (headAddSb2 != null && headAddSb2.parent != null) {
            headAddSb2.parent.removeChild(headAddSb2);
        }
        this.headAddSb = null;
        if (this.customHeadSpr != null) {
            var customHeadSpr2: HSprite = this.customHeadSpr;
            if (customHeadSpr2 != null && customHeadSpr2.parent != null) {
                customHeadSpr2.parent.removeChild(customHeadSpr2);
            }
            this.customHeadSpr = null;
        }
        if (this.customBackSpr != null) {
            var customBackSpr2: HSprite = this.customBackSpr;
            if (customBackSpr2 != null && customBackSpr2.parent != null) {
                customBackSpr2.parent.removeChild(customBackSpr2);
            }
            this.customBackSpr = null;
        }
        if (this.eye != null) {
            var eye2: HSprite = this.eye;
            if (eye2 != null && eye2.parent != null) {
                eye2.parent.removeChild(eye2);
            }
        }
        this.eye = null;
        if (this.headParts != null) {
            for (headPart in this.headParts) {
                if (headPart != null && headPart.parent != null) {
                    headPart.parent.removeChild(headPart);
                }
            }
            var headParts2: Array<HSprite> = cast this.headParts;
            headParts2.splice(0, headParts2.length);
            this.headParts = null;
        }
    }

    public function pushHeadMode(mode: tool.HeadMode, durationS: Float, id: Null<Int>): Void {
        this.headModes.push({ id: id, mode: mode, duration: durationS });
    }

    public function stopHeadMode(id: Int): Void {
        var mode: { var duration: Float; var id: Int; var mode: tool.HeadMode; };
        if (this.headModes.length == 0) {
            return;
        }
        while (this.headModes.length > 0) {
            if (this.headModes[this.headModes.length - 1].id != id) {
                break;
            }
            this.resetHeadMode();
        }
        var i: Int = this.headModes.length - 1;
        while (i >= 0) {
            var var25: Int = i;
            i--;
            mode = this.headModes[var25];
            if (mode.id == id) {
                this.headModes.remove(mode);
            }
        }
    }

    public function resetHeadMode(): Void {
        var var24: Bool;
        var var15: Float;
        var hmDuration: Float;
        var lastModeDuration2: Float;
        var var62: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var lastMode: { var duration: Float; var id: Int; var mode: tool.HeadMode; } = this.headModes.pop();
        if (lastMode == null) {
            return;
        }
        if (this.hero != null) {
            var hero2: en.Hero = this.hero;
            var24 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var24 = false;
        }
        if (var24 && this.hero.cd.fastCheck.exists(360710144)) {
            var lastModeDuration: Float = lastMode.duration;
            var get2: tool.Cooldown.CdInst = this.hero.cd.fastCheck.get(360710144);
            if (get2 == null) {
                var15 = 0.0;
            } else {
                var15 = get2.frames;
            }
            lastMode.duration = lastModeDuration - var15 / this.hero.cd.baseFps;
        }
        for (hm in this.headModes) {
            hmDuration = hm.duration;
            lastModeDuration2 = lastMode.duration;
            hm.duration = hmDuration - lastModeDuration2;
        }
        while (this.headModes.length > 0) {
            if (!(0.0 >= this.headModes[this.headModes.length - 1].duration)) {
                break;
            }
            this.headModes.pop();
        }
        if (this.hero != null) {
            var hero3: en.Hero = this.hero;
            var62 = hero3.life > 0 && !hero3.destroyed;
        } else {
            var62 = false;
        }
        if (var62 && this.headModes.length > 0) {
            var heroCd: tool.Cooldown = this.hero.cd;
            var var85: Float = Math.ffloor(this.headModes[this.headModes.length - 1].duration * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(360710144);
            if (get3 == null || !(var85 < get3.frames) || !false) {
                if (var85 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        heroCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        heroCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var85;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(360710144, var85);
                        heroCd.fastCheck.set(360710144, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function setForcedPos(x: Float, y: Float): Void {
        if (this.forcedPos == null) {
            this.forcedPos = new tool.FPoint(x, y);
            return;
        }
        var forcedPos2: tool.FPoint = this.forcedPos;
        forcedPos2.x = x;
        forcedPos2.y = y;
    }

    public function updateHeadFx(ftime: Float): Void {
        var var4: Float;
        var var52: Float;
        var var13: Bool;
        var var15: Int;
        var customEyeInfOffsetX: Int;
        var var19: Int;
        var var108: Int;
        var var133: Int;
        var var142: h2d.BlendMode;
        var var157: Int;
        var var181: Int;
        var customHeadSpr6: HSprite;
        var var214: h2d.BlendMode;
        var eye5: HSprite;
        var var224: Int;
        var hero4: en.Hero;
        var var235: Float;
        var var242: Float;
        var var261: Int;
        var var272: Float;
        var var278: Float;
        var anim: AnimManager;
        var eye8: HSprite;
        var var295: Float;
        var anim2: AnimManager;
        var var36: AnimManager;
        var var324: Bool;
        var eye9: HSprite;
        var rotation2: Float;
        var var328: Int;
        var var341: Float;
        var var344: Float;
        var eye10: HSprite;
        var var353: Float;
        var anim3: AnimManager;
        var eye11: HSprite;
        var rotation3: Float;
        var var373: Int;
        var eye12: HSprite;
        var customBackSpr2: HSprite;
        var customBackSpr3: HSprite;
        var customBackSpr4: HSprite;
        var var410: Int;
        var customBackSpr5: HSprite;
        var var475: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var c1: Int;
        var c0: Int;
        var var46: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var headMode2: tool.HeadMode;
        var heroLastHeadPos2: tool.FPoint;
        var headNormalSb2: HSpriteBatch = this.headNormalSb;
        if (this.forcedPos != null) {
            var4 = this.forcedPos.x;
        } else {
            var4 = this.hero.get_headX();
        }
        headNormalSb2.posChanged = true;
        headNormalSb2.x = var4;
        var headNormalSb3: HSpriteBatch = this.headNormalSb;
        if (this.forcedPos != null) {
            var52 = this.forcedPos.y;
        } else {
            var52 = this.hero.get_headY() - 3.0;
        }
        headNormalSb3.posChanged = true;
        headNormalSb3.y = var52;
        var headAddSb2: HSpriteBatch = this.headAddSb;
        headAddSb2.posChanged = true;
        headAddSb2.x = this.headNormalSb.x;
        headAddSb2.posChanged = true;
        headAddSb2.y = this.headNormalSb.y;
        var hero3: en.Hero = this.hero;
        var var65: Float = hero3.dx + hero3.bdx;
        if (!((var65 < 0.0 ? -var65 : var65) >= 0.05)) {
            var hero2: en.Hero = this.hero;
            var var70: Float = hero2.dy + hero2.bdy;
            var13 = (var70 < 0.0 ? -var70 : var70) >= 0.05;
        } else {
            var13 = true;
        }
        this.isMoving = var13;
        var eyeDir2: Float = this.eyeDir;
        if (this.forcedPos != null) {
            var15 = 1;
        } else {
            var15 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
        }
        var var85: Float = var15 * (this.isMoving ? 0.75 : 0.5) - this.eyeDir;
        this.eyeDir = eyeDir2 + var85 * 0.5;
        if (this.eye != null) {
            var eye2: HSprite = this.eye;
            var var99: Int = Std.int(this.headNormalSb.x + 1.0 + this.eyeDir * 5.0);
            if (this.customHead) {
                customEyeInfOffsetX = this.customEyeInf.offsetX;
                if (this.forcedPos != null) {
                    var19 = 1;
                } else {
                    var19 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
                }
                var108 = customEyeInfOffsetX * var19;
            } else {
                var108 = 0;
            }
            eye2.posChanged = true;
            eye2.x = var99 + var108;
            var eye3: HSprite = this.eye;
            var var118: Int = (this.hero.dy + this.hero.bdy < 0.0 ? -1 : (this.hero.dy + this.hero.bdy > 0.0 ? 1 : 0));
            var var126: Float = this.headNormalSb.y - 1.0;
            var var127: Float = var118;
            var var129: Int = Std.int(var126 + var127);
            eye3.posChanged = true;
            if (this.customHead) {
                var133 = this.customEyeInf.offsetY;
            } else {
                var133 = 0;
            }
            eye3.y = var129 + var133;
            this.eye.alpha = this.hero.sprAlpha;
            var eye4: HSprite = this.eye;
            if (this.hero.spr.blendMode == h2d.BlendMode.Add) {
                var142 = h2d.BlendMode.Add;
            } else {
                var142 = h2d.BlendMode.Alpha;
            }
            eye4.blendMode = var142;
        }
        if (this.customHeadSpr != null) {
            var customHeadSpr2: HSprite = this.customHeadSpr;
            var var153: Int = Std.int(this.headNormalSb.x + 1.0 + this.eyeDir * 5.0);
            var customHeadInfOffsetX: Int = this.customHeadInf.offsetX;
            if (this.forcedPos != null) {
                var157 = 1;
            } else {
                var157 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
            }
            customHeadSpr2.posChanged = true;
            customHeadSpr2.x = var153 + customHeadInfOffsetX * var157;
            var customHeadSpr3: HSprite = this.customHeadSpr;
            var var173: Int = Std.int(this.headNormalSb.y - 1.0);
            var customHeadInfOffsetY: Int = this.customHeadInf.offsetY;
            customHeadSpr3.posChanged = true;
            customHeadSpr3.y = var173 + customHeadInfOffsetY;
            var customHeadSpr4: HSprite = this.customHeadSpr;
            if (this.forcedPos != null) {
                var181 = 1;
            } else {
                var181 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
            }
            customHeadSpr4.posChanged = true;
            customHeadSpr4.scaleX = var181 * this.customHeadInf.scale;
            var customHeadSpr5: HSprite = this.customHeadSpr;
            customHeadSpr5.posChanged = true;
            customHeadSpr5.scaleY = this.customHeadInf.scale;
            this.customHeadSpr.set_visible(this.hero.visible && this.heroHasHead && (this.get_headMode() != tool.HeadMode.None || this.alwaysShowHead));
            this.customHeadSpr.alpha = this.hero.sprAlpha;
            if (this.forcedPos == null) {
                customHeadSpr6 = this.customHeadSpr;
                if (this.hero.spr.blendMode == h2d.BlendMode.Add) {
                    var214 = h2d.BlendMode.Add;
                } else {
                    var214 = h2d.BlendMode.Alpha;
                }
                customHeadSpr6.blendMode = var214;
            }
        }
        if (this.eye != null) {
            if (!this.customHead) {
                eye5 = this.eye;
                if (this.hero.dy + this.hero.bdy != 0.0) {
                    if (this.forcedPos != null) {
                        var224 = 1;
                    } else {
                        var224 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
                    }
                    hero4 = this.hero;
                    var235 = hero4.dy + hero4.bdy;
                    var242 = var224 * (var235 > 0.0 ? 1 : (var235 < 0.0 ? -1 : 0)) * 0.2;
                } else {
                    var242 = 0.0;
                }
                eye5.posChanged = true;
                eye5.rotation = 1.57 + var242;
            }
            this.eye.set_visible(this.hero.visible && this.heroHasHead && (this.get_headMode() != tool.HeadMode.None && this.get_headMode() != tool.HeadMode.NormalNoEye || this.alwaysShowEye));
            var eye6: HSprite = this.eye;
            if (this.customHead) {
                if (this.forcedPos != null) {
                    var261 = 1;
                } else {
                    var261 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
                }
                var272 = var261 * this.customEyeInf.scale;
            } else {
                var272 = 1.0;
            }
            eye6.posChanged = true;
            eye6.scaleX = var272;
            var eye7: HSprite = this.eye;
            eye7.posChanged = true;
            if (this.customHead) {
                var278 = this.customEyeInf.scale;
            } else {
                var278 = 1.0;
            }
            eye7.scaleY = var278;
            if (!this.customHead) {
                anim = this.hero.spr.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    if (anim.stack[0].group == "no") {
                        eye8 = this.eye;
                        var295 = eye8.x + Math.sin(ftime * 0.35) * 2.0;
                        eye8.posChanged = true;
                        eye8.x = var295;
                    }
                }
                anim2 = this.hero.spr.get_anim();
                if (!anim2.destroyed && anim2.stack.length > 0) {
                    if (anim2.stack[0].group != "yes") {
                        var36 = this.hero.spr.get_anim();
                        var324 = !var36.destroyed && var36.stack.length > 0 && var36.stack[0].group == "ohYes";
                    } else {
                        var324 = true;
                    }
                } else {
                    var36 = this.hero.spr.get_anim();
                    var324 = !var36.destroyed && var36.stack.length > 0 && var36.stack[0].group == "ohYes";
                }
                if (var324) {
                    eye9 = this.eye;
                    rotation2 = eye9.rotation;
                    if (this.forcedPos != null) {
                        var328 = 1;
                    } else {
                        var328 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
                    }
                    var341 = Math.sin(ftime * 0.35) * 0.4;
                    var344 = rotation2 + var328 * (-0.2 + var341);
                    eye9.posChanged = true;
                    eye9.rotation = var344;
                    eye10 = this.eye;
                    var353 = eye10.y + Math.sin(ftime * 0.35) * 2.0;
                    eye10.posChanged = true;
                    eye10.y = var353;
                }
                anim3 = this.hero.spr.get_anim();
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    if (anim3.stack[0].group == "carryItem") {
                        eye11 = this.eye;
                        rotation3 = eye11.rotation;
                        if (this.forcedPos != null) {
                            var373 = 1;
                        } else {
                            var373 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
                        }
                        eye11.posChanged = true;
                        eye11.rotation = rotation3 + -0.2 * var373;
                        eye12 = this.eye;
                        eye12.posChanged = true;
                        eye12.y -= 3.0;
                    }
                }
            }
        }
        if (this.lastLookingBackward != Assets.checkBackFrames(this.hero.spr, 0)) {
            var lastLookingBackward2: Bool = this.lastLookingBackward;
            this.lastLookingBackward = !lastLookingBackward2;
            if (this.lastLookingBackward) {
                this.setHeadBackward(ftime);
            } else {
                this.setHeadNormal(ftime);
            }
        }
        if (this.customBackSpr != null) {
            if (this.lastLookingBackward) {
                customBackSpr2 = this.customBackSpr;
                customBackSpr2.posChanged = true;
                customBackSpr2.x = this.customHeadSpr.x;
                customBackSpr3 = this.customBackSpr;
                customBackSpr3.posChanged = true;
                customBackSpr3.y = this.customHeadSpr.y;
                customBackSpr4 = this.customBackSpr;
                if (this.forcedPos != null) {
                    var410 = 1;
                } else {
                    var410 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
                }
                customBackSpr4.posChanged = true;
                customBackSpr4.scaleX = var410 * this.customBackInf.scale;
                customBackSpr5 = this.customBackSpr;
                customBackSpr5.posChanged = true;
                customBackSpr5.scaleY = this.customBackInf.scale;
                this.customBackSpr.alpha = this.customHeadSpr.alpha;
                this.customBackSpr.blendMode = this.customHeadSpr.blendMode;
                this.customBackSpr.set_visible(this.hero.visible && this.heroHasHead && (this.get_headMode() != tool.HeadMode.None || this.alwaysShowBack));
                this.customHeadSpr.set_visible(this.customHeadInf.showBack);
                if (this.eye != null) {
                    this.eye.set_visible(this.customEyeInf.showBack);
                }
            } else {
                this.customBackSpr.set_visible(this.customBackInf.showBack);
            }
        }
        if (this.lastHeadBehind != Assets.checkBackFrames(this.hero.spr, 3)) {
            var lastHeadBehind2: Bool = this.lastHeadBehind;
            this.lastHeadBehind = !lastHeadBehind2;
            if (this.lastHeadBehind) {
                this.setHeadBehind(ftime);
            } else {
                if (!Assets.checkBackFrames(this.hero.spr, 0)) {
                    this.setHeadNormal(ftime);
                }
            }
        }
        if (this.get_headMode() == tool.HeadMode.None || !this.heroHasHead) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var472: Float = 0.04 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1023410176)) {
            var475 = true;
        } else {
            var var480: Float = Math.ffloor(var472 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1023410176);
            if (get2 == null || !(var480 < get2.frames) || !false) {
                if (var480 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var480;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1023410176, var480);
                        cd2.fastCheck.set(1023410176, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var475 = false;
        }
        if (!var475) {
            var headMode: tool.HeadMode = this.get_headMode();
            switch (headMode) {
                case None, EyeOnly:
                case Normal, NormalNoEye:
                    this.mainNormalFx();
                case Fire(enumParam551, enumParam550):
                    c1 = enumParam550;
                    c0 = enumParam551;
                    this.mainFireFx(enumParam551, enumParam550);
                case Electric(enumParam553, enumParam552):
                    c1 = enumParam552;
                    c0 = enumParam553;
                    this.mainElectricFx(enumParam553, enumParam552);
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var503: Float = 0.02 * this.cd.baseFps;
        if (cd3.fastCheck.exists(1029701632)) {
            var46 = true;
        } else {
            var var511: Float = Math.ffloor(var503 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1029701632);
            if (get3 == null || !(var511 < get3.frames) || !false) {
                if (var511 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var511;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1029701632, var511);
                        cd3.fastCheck.set(1029701632, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var46 = false;
        }
        if (!var46) {
            var heroLastHeadPos: tool.FPoint = this.hero.lastHeadPos;
            if (heroLastHeadPos.x != 0.0 || heroLastHeadPos.y != 0.0) {
                headMode2 = this.get_headMode();
                switch (headMode2) {
                    case None:
                    case Normal, EyeOnly:
                        this.tailEyeFx(0);
                    case NormalNoEye:
                        this.tailNoEyeFx(0);
                    case Fire(enumParam555, enumParam554):
                        c1 = enumParam554;
                        c0 = enumParam555;
                        this.tailNoEyeFx(enumParam554);
                    case Electric(enumParam557, enumParam556):
                        c1 = enumParam556;
                        c0 = enumParam557;
                        this.tailNoEyeFx(enumParam556);
                }
            }
            if (this.forcedPos == null) {
                heroLastHeadPos2 = this.hero.lastHeadPos;
                heroLastHeadPos2.x = this.headNormalSb.x;
                heroLastHeadPos2.y = this.headNormalSb.y;
            }
        }
    }

    public function setHeadNormal(ftime: Float): Void {
        this.level.scroller.over(this.headNormalSb);
        this.level.scroller.over(this.headAddSb);
        this.level.scroller.over(this.customHeadSpr);
        this.level.scroller.over(this.eye);
        if (this.eye != null) {
            var var20: Float = 0.1 * Math.cos(ftime * 0.4);
            this.eye.alpha = 0.9 + var20;
        }
    }

    public function setHeadBehind(ftime: Float): Void {
        this.level.scroller.under(this.eye);
        this.level.scroller.under(this.headAddSb);
        this.level.scroller.under(this.headNormalSb);
        this.level.scroller.under(this.customHeadSpr);
        if (this.eye != null) {
            var var20: Float = 0.1 * Math.cos(ftime * 0.4);
            this.eye.alpha = 0.9 + var20;
        }
    }

    public function setHeadBackward(ftime: Float): Void {
        if (this.customBackSpr != null) {
            this.customBackSpr.set_visible(true);
            this.customHeadSpr.set_visible(false);
            this.level.scroller.under(this.customBackSpr);
        } else {
            this.level.scroller.under(this.customHeadSpr);
        }
        this.level.scroller.under(this.headNormalSb);
        this.level.scroller.under(this.headAddSb);
        this.level.scroller.under(this.eye);
        if (this.eye != null) {
            var var30: Float = 0.06 * Math.cos(ftime * 0.4);
            this.eye.alpha = 0.06 + var30;
        }
    }

    public function postUpdate(): Void {
        var var21: LevelMap;
        var var63: LevelMap;
        var cx2: Int;
        var var67: Int;
        var yr2: Float;
        var var24: LevelMap;
        var var31: Bool;
        var var93: LevelMap;
        var var95: Int;
        var var96: Int;
        this.cd.update(pr.Game.ME.tmod);
        this.pool.update(pr.Game.ME.tmod * 0.5, null);
        if (this.hero != null) {
            var headAddSb2: HSpriteBatch = this.headAddSb;
            var alpha2: Float = headAddSb2.alpha;
            var var7: Float = (this.hero.spr.alpha - this.headAddSb.alpha) * 0.35;
            headAddSb2.alpha = alpha2 + var7;
            var headNormalSb2: HSpriteBatch = this.headNormalSb;
            var alpha3: Float = headNormalSb2.alpha;
            if (!Assets.checkBackFrames(this.hero.spr, 2)) {
                if (this.hero.affects[48].length > 0) {
                    var7 = 0.0;
                } else {
                    var7 = this.hero.spr.alpha;
                }
            } else {
                var7 = 0.0;
            }
            var7 -= this.headNormalSb.alpha;
            var7 *= 0.35;
            headNormalSb2.alpha = alpha3 + var7;
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var21 = null;
                } else {
                    var21 = hero2._level.map;
                }
                if (var21 != null) {
                    if (hero2._level == null) {
                        var63 = null;
                    } else {
                        var63 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var67 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var63.wid || var67 < 0 || var67 >= var63.hei || var63.collisions[cx2 + var67 * var63.wid] & 1 != 0) {
                        yr2 = hero2.yr;
                        if (hero2._level == null) {
                            var24 = null;
                        } else {
                            var24 = hero2._level.map;
                        }
                        var7 = var24.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                        if (yr2 >= var7 && hero2.dy == 0.0) {
                            var31 = true;
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var93 = null;
                                } else {
                                    var93 = hero2._level.map;
                                }
                                var95 = hero2.cx;
                                var96 = hero2.cy;
                                var31 = var95 >= 0 && var95 < var93.wid && var96 >= 0 && var96 < var93.hei && var93.collisions[var95 + var96 * var93.wid] & 512 != 0;
                            } else {
                                var31 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var93 = null;
                            } else {
                                var93 = hero2._level.map;
                            }
                            var95 = hero2.cx;
                            var96 = hero2.cy;
                            var31 = var95 >= 0 && var95 < var93.wid && var96 >= 0 && var96 < var93.hei && var93.collisions[var95 + var96 * var93.wid] & 512 != 0;
                        } else {
                            var31 = false;
                        }
                    }
                } else {
                    var31 = false;
                }
            } else {
                var31 = false;
            }
            if (var31 && this.isPlayingInitialAnim == true) {
                this.isPlayingInitialAnim = false;
                for (headPart in this.headParts) {
                    if (headPart != null && headPart.get_anim() != null) {
                        headPart.get_anim().stopWithStateAnims();
                    }
                }
            }
        }
    }

    public function eyeShine(c: Int): Void {
        if (this.get_headMode() == tool.HeadMode.None) {
            return;
        }
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxSmallStar: tool.FxTileCache.FxTile = assetsFxTile._fxSmallStar[Std.random(assetsFxTile._fxSmallStar.length)];
        var color: Int = 13049661;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var p: HParticle = this.pool.alloc(this.headAddSb, fxSmallStar, this.eye.x - this.headAddSb.x, this.eye.y - this.headAddSb.y, false, null, null);
        var var79: Float = 16777215 >>> 16;
        var var84: Float = var79 + ((color >>> 16) - var79) * 1.0;
        p.r = Std.int((var84 > 0.0 ? var84 + 0.5 : (var84 < 0.0 ? var84 - 0.5 : 0.0))) / 255.0;
        var var98: Float = 16777215 >>> 8 & 255;
        var var105: Float = var98 + ((color >>> 8 & 255) - var98) * 1.0;
        p.g = Std.int((var105 > 0.0 ? var105 + 0.5 : (var105 < 0.0 ? var105 - 0.5 : 0.0))) / 255.0;
        var var117: Float = 16777215 & 255;
        var var122: Float = var117 + ((color & 255) - var117) * 1.0;
        p.b = Std.int((var122 > 0.0 ? var122 + 0.5 : (var122 < 0.0 ? var122 - 0.5 : 0.0))) / 255.0;
        p.scaleX = p.scaleY = 0.3;
        p.dr = 0.3;
        p.ds = 0.5;
        p.dsFrict = 0.8;
        p.scaleMul = 0.9;
        p.set_lifeS(1.0);
        p = this.pool.alloc(this.headAddSb, fxSmallStar, this.eye.x - this.headAddSb.x, this.eye.y - this.headAddSb.y, false, null, null);
        var var159: Float = 16777215 >>> 16;
        var var165: Float = var159 + ((color >>> 16) - var159) * 1.0;
        p.r = Std.int((var165 > 0.0 ? var165 + 0.5 : (var165 < 0.0 ? var165 - 0.5 : 0.0))) / 255.0;
        var var180: Float = 16777215 >>> 8 & 255;
        var var188: Float = var180 + ((color >>> 8 & 255) - var180) * 1.0;
        p.g = Std.int((var188 > 0.0 ? var188 + 0.5 : (var188 < 0.0 ? var188 - 0.5 : 0.0))) / 255.0;
        var var201: Float = 16777215 & 255;
        var var207: Float = var201 + ((color & 255) - var201) * 1.0;
        p.b = Std.int((var207 > 0.0 ? var207 + 0.5 : (var207 < 0.0 ? var207 - 0.5 : 0.0))) / 255.0;
        p.scaleX = p.scaleY = 0.3;
        p.dr = -0.1;
        p.ds = 0.4;
        p.dsFrict = 0.8;
        p.scaleMul = 0.9;
        p.set_lifeS(1.0);
    }

    public function _headPartUpdate(p: HParticle): Void {
        var pDx: Float = p.dx;
        var heroDx: Float = this.hero.dx;
        p.dx = pDx + -heroDx * 0.4 * pr.Game.ME.tmod;
        var pDy: Float = p.dy;
        var heroDy: Float = this.hero.dy;
        p.dy = pDy + -heroDy * 0.4 * pr.Game.ME.tmod;
    }

    public function killAllParticles(): Void {
        var pool2: ParticlePool = this.pool;
        var busyList_DontKillEarly2: HParticleList = pool2.busyList_DontKillEarly;
        while (!busyList_DontKillEarly2.isEmpty()) {
            var p2: HParticle = busyList_DontKillEarly2.first().p;
            if (p2.onKill != null) {
                p2.onKill();
            }
            p2.reset(null, null);
            p2.visible = false;
            pool2.free(p2);
        }
        var busyList_Killable2: HParticleList = pool2.busyList_Killable;
        while (!busyList_Killable2.isEmpty()) {
            var p3: HParticle = busyList_Killable2.first().p;
            if (p3.onKill != null) {
                p3.onKill();
            }
            p3.reset(null, null);
            p3.visible = false;
            pool2.free(p3);
        }
    }

    public function customHeadFx(): Void {
        var var7: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var10: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var homuncSkill: tool.mainSkills.Homunculus;
        var cd2: tool.Cooldown;
        var var100: Int;
        var var101: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists2: Bool;
        var var31: Bool;
        var var32: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var sb: HSpriteBatch;
        var j: Int;
        var var116: Int;
        var dirMul: Int;
        var levelFx: Fx;
        var particleConf2: { var alphaProps: { var alphaMax: Float; var alphaMin: Float; var fadeInDuration: Float; var fadeOutDuration: Float; }; var animProps: { @:optional var animSpeedMax: Null<Float>; @:optional var animSpeedMin: Null<Float>; var animated: Bool; @:optional var loop: Null<Bool>; }; var colorProps: { @:optional var colorAnimDurationMax: Null<Float>; @:optional var colorAnimDurationMin: Null<Float>; @:optional var colorEnd: Null<Int>; @:optional var colorStart: Null<Int>; }; var id: String; var lifeProps: { var lifeDurationMax: Float; var lifeDurationMin: Float; }; var physicsProps: { @:optional var awayFromMax: { var x: Float; var y: Float; }; @:optional var awayFromMin: { var x: Float; var y: Float; }; @:optional var awayFromXMirror: Null<Bool>; @:optional var awayFromYMirror: Null<Bool>; @:optional var destMax: { var x: Float; var y: Float; }; @:optional var destMin: { var x: Float; var y: Float; }; @:optional var destXMirror: Null<Bool>; @:optional var destYMirror: Null<Bool>; var frictMax: Float; var frictMin: Float; @:optional var frictMirror: Null<Bool>; @:optional var gravityMax: { var x: Float; var y: Float; }; @:optional var gravityMin: { var x: Float; var y: Float; }; @:optional var gravityXMirror: Null<Bool>; @:optional var gravityYMirror: Null<Bool>; @:optional var speedMax: { var x: Float; var y: Float; }; @:optional var speedMin: { var x: Float; var y: Float; }; @:optional var speedXMirror: Null<Bool>; @:optional var speedYMirror: Null<Bool>; }; var posProps: { @:optional var posMax: { var x: Float; var y: Float; }; @:optional var posMin: { var x: Float; var y: Float; }; @:optional var xMirror: Null<Bool>; @:optional var yMirror: Null<Bool>; }; var rotProps: { var rotMax: Float; var rotMin: Float; var rotSpeedMax: Float; var rotSpeedMin: Float; @:optional var rotSpeedMirror: Null<Bool>; }; var scaleProps: { @:optional var scaleAddSpeedMax: Null<Float>; @:optional var scaleAddSpeedMin: Null<Float>; @:optional var scaleMax: { var x: Float; var y: Float; }; @:optional var scaleMin: { var x: Float; var y: Float; }; @:optional var scaleMulSpeedMax: Null<Float>; @:optional var scaleMulSpeedMin: Null<Float>; @:optional var scaleXMirror: Null<Bool>; @:optional var scaleYMirror: Null<Bool>; var uniformScale: Bool; }; var sprName: String; };
        var heroSpr: HSprite;
        var alpha2: Float;
        var p: HParticle;
        var headBlack2: Int;
        var var53: Float;
        var var54: Float;
        var var155: Float;
        var var162: Float;
        var var174: Float;
        var var179: Float;
        var var209: Float;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var7 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var7 = this._customHeadInfoCache;
            } else {
                var7 = this.forcedCustomHead;
            }
        }
        if (var7 == null) {
            return;
        }
        var i: Int = 0;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var10 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var10 = this._customHeadInfoCache;
            } else {
                var10 = this.forcedCustomHead;
            }
        }
        for (particleEffect in var10.particleEffects) {
            if (particleEffect.fxFlags & 1 << 3 != 0 && (this.eye == null || !this.eye.visible)) {
                continue;
            }
            homuncSkill = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Homunculus) : tool.mainSkills.Homunculus);
            if (particleEffect.fxFlags & 1 << 4 != 0 && homuncSkill != null && homuncSkill.isEnabled() && !homuncSkill.canUse()) {
                continue;
            }
            cd2 = this.cd;
            var100 = 1025507328 | (i & 2097151);
            var101 = particleEffect.tickRate * this.cd.baseFps;
            fastCheck2 = cd2.fastCheck;
            exists2 = cd2.fastCheck.exists(var100);
            if (exists2) {
                var31 = true;
            } else {
                var32 = Math.ffloor(var101 * 1000.0);
                var32 /= 1000.0;
                get2 = cd2.fastCheck.get(var100);
                if (get2 == null || !(var32 < get2.frames) || !false) {
                    if (var32 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var32;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var100, var32);
                            cd2.fastCheck.set(var100, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var31 = false;
            }
            if (!var31) {
                if (particleEffect.blendMode == 1) {
                    sb = this.headAddSb;
                } else {
                    sb = this.headNormalSb;
                }
                j = 0;
                if (this.isMoving) {
                    var116 = particleEffect.movingCount;
                } else {
                    var116 = particleEffect.staticCount;
                }
                while (j < var116) {
                    j++;
                    if (particleEffect.fxFlags & 1 << 0 != 0) {
                        if (this.forcedPos != null) {
                            dirMul = 1;
                        } else {
                            dirMul = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
                        }
                    } else {
                        dirMul = 1;
                    }
                    levelFx = this.level.fx;
                    particleConf2 = (particleEffect : Data.CustomHead_particleEffects).particleConf;
                    heroSpr = this.hero.spr;
                    alpha2 = heroSpr.alpha;
                    p = levelFx.generateParticleFromConf(particleConf2, this.pool, sb, 0.0, 0.0, dirMul, heroSpr.alpha);
                    if (particleEffect.fxFlags & 1 << 2 != 0) {
                        headBlack2 = this.headBlack;
                        var53 = 16777215 >>> 16;
                        var54 = var53 + ((headBlack2 >>> 16) - var53) * 1.0;
                        p.r = Std.int((var54 > 0.0 ? var54 + 0.5 : (var54 < 0.0 ? var54 - 0.5 : 0.0))) / 255.0;
                        var155 = 16777215 >>> 8 & 255;
                        var162 = var155 + ((headBlack2 >>> 8 & 255) - var155) * 1.0;
                        p.g = Std.int((var162 > 0.0 ? var162 + 0.5 : (var162 < 0.0 ? var162 - 0.5 : 0.0))) / 255.0;
                        var174 = 16777215 & 255;
                        var179 = var174 + ((headBlack2 & 255) - var174) * 1.0;
                        p.b = Std.int((var179 > 0.0 ? var179 + 0.5 : (var179 < 0.0 ? var179 - 0.5 : 0.0))) / 255.0;
                    }
                    if (particleEffect.fxFlags & 1 << 1 != 0) {
                        p.onUpdate = this._headPartUpdate;
                    }
                    if (particleEffect.fxFlags & 1 << 5 != 0) {
                        if (particleEffect.particleConf == "BaseHeadEyeCore") {
                            p.x += this.eyeDir * 4.0;
                            if (this.isMoving) {
                                var209 = p.maxAlpha * 0.75;
                                if (var209 < p.a) {
                                    p.a = var209;
                                }
                                p.maxAlpha = var209;
                                p.gy = 0.0;
                                p.mulLife(0.5);
                            }
                        } else {
                            tool.log.LogUtils.logWarning("Unknown custom head particle code: " + particleEffect.particleConf, cast { fileName: "src/tool/HeroHead.hx", lineNumber: 671, className: "tool.HeroHead", methodName: "customHeadFx" });
                        }
                    }
                }
            }
            i++;
        }
    }

    public function mainNormalFx(): Void {
        this.customHeadFx();
    }

    public function mainFireFx(color1: Int, color0: Int): Void {
        var var9: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var10: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var11: Bool;
        var var20: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var79: Int;
        var var257: Int;
        var var373: Int;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var9 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var9 = this._customHeadInfoCache;
            } else {
                var9 = this.forcedCustomHead;
            }
        }
        if (var9 != null) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var10 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var10 = this._customHeadInfoCache;
                } else {
                    var10 = this.forcedCustomHead;
                }
            }
            var11 = var10.item != "BaseFlame";
        } else {
            var11 = false;
        }
        if (var11) {
            this.customHeadFx();
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var119: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1027604480)) {
            var20 = true;
        } else {
            var var123: Float = Math.ffloor(var119 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1027604480);
            if (get2 == null || !(var123 < get2.frames) || !false) {
                if (var123 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var123;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1027604480, var123);
                        cd2.fastCheck.set(1027604480, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var20 = false;
        }
        if (!var20) {
            FlashLight.create(this.level, this.hero.get_headX(), this.hero.get_headY(), color0, 72.0, 0.3, 0.2 + Math.random() * 0.14999999999999997, null);
        }
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxDirt: tool.FxTileCache.FxTile = assetsFxTile._fxDirt[Std.random(assetsFxTile._fxDirt.length)];
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var fxDotWhite: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var pool2: ParticlePool = this.pool;
        var headAddSb2: HSpriteBatch = this.headAddSb;
        if (this.forcedPos != null) {
            var79 = 1;
        } else {
            var79 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
        }
        var var162: Float = rnd(0.0, 3.0);
        var p: HParticle = pool2.alloc(headAddSb2, fxDirt, var79 * var162, rnd(1.0, 3.0, true), false, null, null);
        var var173: Float = 16777215 >>> 16;
        var var178: Float = var173 + ((color1 >>> 16) - var173) * 1.0;
        p.r = Std.int((var178 > 0.0 ? var178 + 0.5 : (var178 < 0.0 ? var178 - 0.5 : 0.0))) / 255.0;
        var var192: Float = 16777215 >>> 8 & 255;
        var var199: Float = var192 + ((color1 >>> 8 & 255) - var192) * 1.0;
        p.g = Std.int((var199 > 0.0 ? var199 + 0.5 : (var199 < 0.0 ? var199 - 0.5 : 0.0))) / 255.0;
        var var211: Float = 16777215 & 255;
        var var216: Float = var211 + ((color1 & 255) - var211) * 1.0;
        p.b = Std.int((var216 > 0.0 ? var216 + 0.5 : (var216 < 0.0 ? var216 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.9), 0.1, 0.5);
        p.scaleX = p.scaleY = rnd(1.0, 2.0);
        p.rotation = rnd(0.0, 6.28);
        p.ds = 0.1;
        p.dsFrict = 0.8;
        p.gy = -rnd(0.03, 0.1);
        p.frictX = p.frictY = 0.9;
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.9;
        p.set_lifeS(rnd(0.5, 1.0));
        var pool3: ParticlePool = this.pool;
        var headAddSb3: HSpriteBatch = this.headAddSb;
        if (this.forcedPos != null) {
            var257 = 1;
        } else {
            var257 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
        }
        var var268: Float = rnd(0.0, 3.0);
        p = pool3.alloc(headAddSb3, fxDirt, var257 * var268, rnd(1.0, 3.0, true), false, null, null);
        var var283: Float = 16777215 >>> 16;
        var var289: Float = var283 + ((color1 >>> 16) - var283) * 1.0;
        p.r = Std.int((var289 > 0.0 ? var289 + 0.5 : (var289 < 0.0 ? var289 - 0.5 : 0.0))) / 255.0;
        var var304: Float = 16777215 >>> 8 & 255;
        var var312: Float = var304 + ((color1 >>> 8 & 255) - var304) * 1.0;
        p.g = Std.int((var312 > 0.0 ? var312 + 0.5 : (var312 < 0.0 ? var312 - 0.5 : 0.0))) / 255.0;
        var var325: Float = 16777215 & 255;
        var var331: Float = var325 + ((color1 & 255) - var325) * 1.0;
        p.b = Std.int((var331 > 0.0 ? var331 + 0.5 : (var331 < 0.0 ? var331 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.9), 0.1, 0.5);
        p.scaleX = p.scaleY = rnd(1.0, 2.0);
        p.rotation = rnd(0.0, 6.28);
        p.ds = 0.1;
        p.dsFrict = 0.8;
        p.gy = -rnd(0.03, 0.1);
        p.frictX = p.frictY = 0.9;
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.9;
        p.set_lifeS(rnd(0.5, 1.0));
        var pool4: ParticlePool = this.pool;
        var headAddSb4: HSpriteBatch = this.headAddSb;
        if (this.forcedPos != null) {
            var373 = 1;
        } else {
            var373 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
        }
        var var384: Float = rnd(0.0, 3.0);
        p = pool4.alloc(headAddSb4, fxDirt, var373 * var384, rnd(1.0, 3.0, true), false, null, null);
        var var399: Float = 16777215 >>> 16;
        var var405: Float = var399 + ((color1 >>> 16) - var399) * 1.0;
        p.r = Std.int((var405 > 0.0 ? var405 + 0.5 : (var405 < 0.0 ? var405 - 0.5 : 0.0))) / 255.0;
        var var420: Float = 16777215 >>> 8 & 255;
        var var428: Float = var420 + ((color1 >>> 8 & 255) - var420) * 1.0;
        p.g = Std.int((var428 > 0.0 ? var428 + 0.5 : (var428 < 0.0 ? var428 - 0.5 : 0.0))) / 255.0;
        var var441: Float = 16777215 & 255;
        var var447: Float = var441 + ((color1 & 255) - var441) * 1.0;
        p.b = Std.int((var447 > 0.0 ? var447 + 0.5 : (var447 < 0.0 ? var447 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.9), 0.1, 0.5);
        p.scaleX = p.scaleY = rnd(1.0, 2.0);
        p.rotation = rnd(0.0, 6.28);
        p.ds = 0.1;
        p.dsFrict = 0.8;
        p.gy = -rnd(0.03, 0.1);
        p.frictX = p.frictY = 0.9;
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.9;
        p.set_lifeS(rnd(0.5, 1.0));
        p = this.pool.alloc(this.headAddSb, fxDotWhite, rnd(0.0, 2.0, true), -rnd(0.0, 2.0), false, null, null);
        var var506: Float = 16777215 >>> 16;
        var var512: Float = var506 + ((color0 >>> 16) - var506) * 1.0;
        p.r = Std.int((var512 > 0.0 ? var512 + 0.5 : (var512 < 0.0 ? var512 - 0.5 : 0.0))) / 255.0;
        var var527: Float = 16777215 >>> 8 & 255;
        var var535: Float = var527 + ((color0 >>> 8 & 255) - var527) * 1.0;
        p.g = Std.int((var535 > 0.0 ? var535 + 0.5 : (var535 < 0.0 ? var535 - 0.5 : 0.0))) / 255.0;
        var var548: Float = 16777215 & 255;
        var var554: Float = var548 + ((color0 & 255) - var548) * 1.0;
        p.b = Std.int((var554 > 0.0 ? var554 + 0.5 : (var554 < 0.0 ? var554 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        var var573: Int = irnd(1, 2);
        p.scaleX = p.scaleY = var573;
        var var578: Float = rnd(0.0, 0.4);
        var var585: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(var585) * var578;
        p.dy = -Math.sin(var585) * var578;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.05, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
        p = this.pool.alloc(this.headAddSb, fxDotWhite, rnd(0.0, 2.0, true), -rnd(0.0, 2.0), false, null, null);
        var var635: Float = 16777215 >>> 16;
        var var641: Float = var635 + ((color0 >>> 16) - var635) * 1.0;
        p.r = Std.int((var641 > 0.0 ? var641 + 0.5 : (var641 < 0.0 ? var641 - 0.5 : 0.0))) / 255.0;
        var var656: Float = 16777215 >>> 8 & 255;
        var var664: Float = var656 + ((color0 >>> 8 & 255) - var656) * 1.0;
        p.g = Std.int((var664 > 0.0 ? var664 + 0.5 : (var664 < 0.0 ? var664 - 0.5 : 0.0))) / 255.0;
        var var677: Float = 16777215 & 255;
        var var683: Float = var677 + ((color0 & 255) - var677) * 1.0;
        p.b = Std.int((var683 > 0.0 ? var683 + 0.5 : (var683 < 0.0 ? var683 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        var var702: Int = irnd(1, 2);
        p.scaleX = p.scaleY = var702;
        var var707: Float = rnd(0.0, 0.4);
        var var714: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(var714) * var707;
        p.dy = -Math.sin(var714) * var707;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.05, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
    }

    public function mainElectricFx(color1: Int, color0: Int): Void {
        var var9: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var10: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var11: Bool;
        var var20: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var77: Int;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var9 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var9 = this._customHeadInfoCache;
            } else {
                var9 = this.forcedCustomHead;
            }
        }
        if (var9 != null) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var10 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var10 = this._customHeadInfoCache;
                } else {
                    var10 = this.forcedCustomHead;
                }
            }
            var11 = var10.item != "BaseFlame";
        } else {
            var11 = false;
        }
        if (var11) {
            this.customHeadFx();
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var122: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1027604480)) {
            var20 = true;
        } else {
            var var126: Float = Math.ffloor(var122 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1027604480);
            if (get2 == null || !(var126 < get2.frames) || !false) {
                if (var126 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var126;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1027604480, var126);
                        cd2.fastCheck.set(1027604480, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var20 = false;
        }
        if (!var20) {
            FlashLight.create(this.level, this.hero.get_headX(), this.hero.get_headY(), color0, 72.0, 0.3, 0.2 + Math.random() * 0.14999999999999997, null);
        }
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxLightning: tool.FxTileCache.FxTile = assetsFxTile._fxLightning[Std.random(assetsFxTile._fxLightning.length)];
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var pool2: ParticlePool = this.pool;
        var headAddSb2: HSpriteBatch = this.headAddSb;
        if (this.forcedPos != null) {
            var77 = 1;
        } else {
            var77 = this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1);
        }
        var var157: Float = rnd(1.0, 3.0);
        var p: HParticle = pool2.alloc(headAddSb2, fxLightning, var77 * var157, rnd(1.0, 3.0, true), false, null, null);
        var var168: Float = 16777215 >>> 16;
        var var173: Float = var168 + ((color1 >>> 16) - var168) * 1.0;
        p.r = Std.int((var173 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0))) / 255.0;
        var var187: Float = 16777215 >>> 8 & 255;
        var var194: Float = var187 + ((color1 >>> 8 & 255) - var187) * 1.0;
        p.g = Std.int((var194 > 0.0 ? var194 + 0.5 : (var194 < 0.0 ? var194 - 0.5 : 0.0))) / 255.0;
        var var206: Float = 16777215 & 255;
        var var211: Float = var206 + ((color1 & 255) - var206) * 1.0;
        p.b = Std.int((var211 > 0.0 ? var211 + 0.5 : (var211 < 0.0 ? var211 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.4, 0.7), 0.1, 0.5);
        p.scaleX = rnd(0.25, 0.7, true);
        p.scaleY = rnd(0.5, 1.0, true);
        p.rotation = -1.57 + rnd(0.0, 0.2, true);
        p.ds = 0.1;
        p.dsFrict = 0.8;
        p.gy = -rnd(0.03, 0.1);
        p.frictX = p.frictY = 0.9;
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.9;
        p.set_lifeS(rnd(0.5, 1.0));
        p = this.pool.alloc(this.headAddSb, fxLightning, rnd(0.0, 1.0, true), -rnd(0.0, 2.0), false, null, null);
        var var275: Float = 16777215 >>> 16;
        var var281: Float = var275 + ((color0 >>> 16) - var275) * 1.0;
        p.r = Std.int((var281 > 0.0 ? var281 + 0.5 : (var281 < 0.0 ? var281 - 0.5 : 0.0))) / 255.0;
        var var296: Float = 16777215 >>> 8 & 255;
        var var304: Float = var296 + ((color0 >>> 8 & 255) - var296) * 1.0;
        p.g = Std.int((var304 > 0.0 ? var304 + 0.5 : (var304 < 0.0 ? var304 - 0.5 : 0.0))) / 255.0;
        var var317: Float = 16777215 & 255;
        var var323: Float = var317 + ((color0 & 255) - var317) * 1.0;
        p.b = Std.int((var323 > 0.0 ? var323 + 0.5 : (var323 < 0.0 ? var323 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.3, 0.5), 0.1, 0.5);
        p.scaleX = rnd(0.5, 1.0, true);
        p.scaleY = rnd(0.75, 1.0, true);
        var var350: Float = rnd(0.0, 0.4);
        var var357: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(var357) * var350;
        p.dy = -Math.sin(var357) * var350;
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.1, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
        p = this.pool.alloc(this.headAddSb, fxLightning, rnd(0.0, 1.0, true), -rnd(0.0, 2.0), false, null, null);
        var var403: Float = 16777215 >>> 16;
        var var409: Float = var403 + ((color0 >>> 16) - var403) * 1.0;
        p.r = Std.int((var409 > 0.0 ? var409 + 0.5 : (var409 < 0.0 ? var409 - 0.5 : 0.0))) / 255.0;
        var var424: Float = 16777215 >>> 8 & 255;
        var var432: Float = var424 + ((color0 >>> 8 & 255) - var424) * 1.0;
        p.g = Std.int((var432 > 0.0 ? var432 + 0.5 : (var432 < 0.0 ? var432 - 0.5 : 0.0))) / 255.0;
        var var445: Float = 16777215 & 255;
        var var451: Float = var445 + ((color0 & 255) - var445) * 1.0;
        p.b = Std.int((var451 > 0.0 ? var451 + 0.5 : (var451 < 0.0 ? var451 - 0.5 : 0.0))) / 255.0;
        p.setFadeS(rnd(0.3, 0.5), 0.1, 0.5);
        p.scaleX = rnd(0.5, 1.0, true);
        p.scaleY = rnd(0.75, 1.0, true);
        var var478: Float = rnd(0.0, 0.4);
        var var485: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(var485) * var478;
        p.dy = -Math.sin(var485) * var478;
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.1, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
    }

    public function tailEyeFx(color: Int): Void {
        var var8: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var9: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var10: Bool;
        var lhp: tool.FPoint;
        var wrap: ((Float, Float, Float) -> Float);
        var sqrt: ((Float) -> Float);
        var sin: ((Float) -> Float);
        var signMod: ((Float, Float) -> Float);
        var sign: ((Float) -> Int);
        var round: ((Float) -> Int);
        var rnd: ((Float, Float, ?Null<Bool>) -> Float);
        var randRange: ((Float, Float, (Void -> Float)) -> Float);
        var rand: ((Null<Int>, (Void -> Float)) -> Int);
        var rad: ((Float) -> Float);
        var mod: ((Float, Float) -> Float);
        var min: ((Float, Float) -> Float);
        var max: ((Float, Float) -> Float);
        var lerpColor: ((Int, Int, Float) -> Int);
        var lerp: ((Float, Float, Float) -> Float);
        var isNaN: ((Float) -> Bool);
        var isEven: ((Int) -> Bool);
        var irnd: ((Int, Int, ?Null<Bool>) -> Int);
        var int: ((Int) -> Int);
        var imin: ((Int, Int) -> Int);
        var floor: ((Float) -> Int);
        var distGx: ((Float, Float, Float, Float) -> Float);
        var distBetween: ((Float, Float, Float, Float) -> Float);
        var dist: ((Float, Float) -> Float);
        var deg: ((Float) -> Float);
        var cos: ((Float) -> Float);
        var fxLineWhite: tool.FxTileCache.FxTile;
        var fx: Float;
        var fy: Float;
        var tx: Float;
        var ty: Float;
        var c: Int;
        var fxClass: Fx;
        var clamp: ((Float, Float, Float) -> Float);
        var ceil: ((Float) -> Int);
        var brightnessInt: ((Int, Float) -> Int);
        var atan2: ((Float, Float) -> Float);
        var abs: ((Float) -> Float);
        var PIHALF: Float;
        var PI2: Float;
        var PI: Float;
        var GRID: Int;
        var d: Float;
        var ang: Float;
        var p: HParticle;
        var pT: h2d.Tile;
        var var147: Float;
        var var152: Float;
        var var166: Float;
        var var173: Float;
        var var185: Float;
        var var190: Float;
        var d1: Float;
        var var352: Float;
        var var355: hl.Ref<Bool>;
        var var357: Float;
        var var360: Float;
        var var95: Bool;
        var var365: hl.Ref<Bool>;
        var var373: Float;
        var var378: Float;
        var var379: Float;
        var var394: Float;
        var var402: Float;
        var var415: Float;
        var var420: Float;
        var var421: Float;
        var var433: Float;
        var var446: Float;
        var heroSpr: HSprite;
        var alpha2: Float;
        var var98: Bool;
        var var457: hl.Ref<Bool>;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var8 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var8 = this._customHeadInfoCache;
            } else {
                var8 = this.forcedCustomHead;
            }
        }
        if (var8 != null) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var9 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var9 = this._customHeadInfoCache;
                } else {
                    var9 = this.forcedCustomHead;
                }
            }
            var10 = var9.item != "BaseFlame";
        } else {
            var10 = false;
        }
        if (var10) {
            return;
        }
        if (this.forcedPos != null) {
            lhp = this.forcedPos;
        } else {
            lhp = this.hero.lastHeadPos;
        }
        if (this.eye != null && this.eye.visible) {
            wrap = MLib.fwrap;
            sqrt = Math.sqrt;
            sin = Math.sin;
            signMod = MLib.hMod;
            sign = MLib.sign;
            round = MLib.round;
            rnd = Lib.rnd;
            randRange = MLib.frandRange;
            rand = MLib.rand;
            rad = MLib.toRad;
            mod = MLib.sMod;
            min = MLib.fmin;
            max = MLib.fmax;
            lerpColor = Color.interpolateInt;
            lerp = MLib.lerp;
            isNaN = Math.isNaN;
            isEven = MLib.isEven;
            irnd = Lib.irnd;
            int = (v) -> v;
            imin = MLib.min;
            floor = MLib.floor;
            distGx = MathEx.dist;
            distBetween = Lib.distance;
            dist = MLib.dist2Sq;
            deg = MLib.toDeg;
            cos = Math.cos;
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            fxLineWhite = assetsFxTile._fxLineWhite[Std.random(assetsFxTile._fxLineWhite.length)];
            fx = lhp.x;
            fy = lhp.y;
            tx = this.headNormalSb.x;
            ty = this.headNormalSb.y;
            var10 = this.hero.eyeShine;
            c = (var10 ? 16760576 : 15073280);
            fxClass = this.hero._level.fx;
            clamp = MLib.fclamp;
            ceil = MLib.ceil;
            brightnessInt = Color.brightnessInt;
            atan2 = Math.atan2;
            abs = MLib.fabs;
            PIHALF = 1.5707963267948966;
            PI2 = 6.283185307179586;
            PI = 3.141592653589793;
            GRID = 24;
            d = sqrt((fx - tx) * (fx - tx) + (fy - ty) * (fy - ty));
            ang = atan2(ty - fy, tx - fx);
            if (d >= 1.0) {
                p = fxClass.allocMid(fxLineWhite, fx + this.eyeDir * 4.0, fy, (null : { var __alloc: Int; }));
                pT = p.t;
                pT.dx = -Std.int(0.0 * pT.width);
                pT.dy = -Std.int(0.5 * pT.height);
                p.animXr = 0.0;
                p.animYr = 0.5;
                var147 = 16777215 >>> 16;
                var152 = var147 + ((c >>> 16) - var147) * 1.0;
                p.r = Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0))) / 255.0;
                var166 = 16777215 >>> 8 & 255;
                var173 = var166 + ((c >>> 8 & 255) - var166) * 1.0;
                p.g = Std.int((var173 > 0.0 ? var173 + 0.5 : (var173 < 0.0 ? var173 - 0.5 : 0.0))) / 255.0;
                var185 = 16777215 & 255;
                var190 = var185 + ((c & 255) - var185) * 1.0;
                p.b = Std.int((var190 > 0.0 ? var190 + 0.5 : (var190 < 0.0 ? var190 - 0.5 : 0.0))) / 255.0;
                p.rotation = ang;
                p.setFadeS(0.35, 0.0, 0.1);
                p.scaleX = 1.8 * d / p.t.width;
                p.scaleY = 1.0;
                p.scaleYMul = 0.75;
                p.set_lifeS(0.0);
            }
        }
        wrap = MLib.fwrap;
        sqrt = Math.sqrt;
        sin = Math.sin;
        signMod = MLib.hMod;
        sign = MLib.sign;
        round = MLib.round;
        rnd = Lib.rnd;
        randRange = MLib.frandRange;
        rand = MLib.rand;
        rad = MLib.toRad;
        mod = MLib.sMod;
        min = MLib.fmin;
        max = MLib.fmax;
        lerpColor = Color.interpolateInt;
        lerp = MLib.lerp;
        isNaN = Math.isNaN;
        isEven = MLib.isEven;
        irnd = Lib.irnd;
        int = (v) -> v;
        imin = MLib.min;
        floor = MLib.floor;
        distGx = MathEx.dist;
        distBetween = Lib.distance;
        dist = MLib.dist2Sq;
        deg = MLib.toDeg;
        cos = Math.cos;
        var assetsFxTile3: tool.FxTileCache = Assets.fxTile;
        fxLineWhite = assetsFxTile3._fxLineWhite[Std.random(assetsFxTile3._fxLineWhite.length)];
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var var68: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
        var lhpX: Float = lhp.x;
        var lhpY: Float = lhp.y;
        tx = this.headNormalSb.x;
        ty = this.headNormalSb.y;
        var fx2: Fx = this.hero._level.fx;
        clamp = MLib.fclamp;
        ceil = MLib.ceil;
        brightnessInt = Color.brightnessInt;
        atan2 = Math.atan2;
        abs = MLib.fabs;
        PIHALF = 1.5707963267948966;
        PI2 = 6.283185307179586;
        PI = 3.141592653589793;
        GRID = 24;
        var heroHead: tool.HeroHead = this;
        var fxDotWhite: tool.FxTileCache.FxTile = var68;
        fx = lhpX;
        fy = lhpY;
        c = color;
        fxClass = fx2;
        d = sqrt((fx - tx) * (fx - tx) + (fy - ty) * (fy - ty));
        ang = atan2(ty - fy, tx - fx);
        if (d >= 1.0) {
            p = fx2.allocBgNormal(fxLineWhite, lhpX, lhpY - 3.0, (null : { var __alloc: Int; }));
            var pT2: h2d.Tile = p.t;
            pT2.dx = -Std.int(0.0 * pT2.width);
            pT2.dy = -Std.int(0.5 * pT2.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            var var267: Float = 16777215 >>> 16;
            var var273: Float = var267 + ((color >>> 16) - var267) * 1.0;
            p.r = Std.int((var273 > 0.0 ? var273 + 0.5 : (var273 < 0.0 ? var273 - 0.5 : 0.0))) / 255.0;
            var var288: Float = 16777215 >>> 8 & 255;
            var var296: Float = var288 + ((color >>> 8 & 255) - var288) * 1.0;
            p.g = Std.int((var296 > 0.0 ? var296 + 0.5 : (var296 < 0.0 ? var296 - 0.5 : 0.0))) / 255.0;
            var var309: Float = 16777215 & 255;
            var var315: Float = var309 + ((color & 255) - var309) * 1.0;
            p.b = Std.int((var315 > 0.0 ? var315 + 0.5 : (var315 < 0.0 ? var315 - 0.5 : 0.0))) / 255.0;
            p.rotation = ang;
            p.setFadeS(0.6 * this.hero.spr.alpha, 0.0, 0.3);
            p.scaleX = 1.5 * d / p.t.width;
            p.scaleY = 1.5;
            p.scaleYMul = 0.95;
            p.set_lifeS(0.0);
        }
        var n: Int = 1 + ceil(d * 0.1);
        for (i in 0...n) {
            d1 = d * i / n;
            var352 = fx + cos(ang) * d1;
            var10 = true;
            var355 = new hl.Ref(var10);
            var357 = var352 + rnd(0.0, 2.0, var10);
            var360 = fy + sin(ang) * d1;
            var95 = true;
            var365 = new hl.Ref(var95);
            p = fxClass.allocBgNormal(fxDotWhite, var357, var360 - 3.0 + rnd(0.0, 2.0, var95), (null : { var __alloc: Int; }));
            var373 = 16777215 >>> 16;
            var378 = ((c >>> 16) - var373) * 1.0;
            var379 = var373 + var378;
            p.r = Std.int((var373 + var378 > 0.0 ? var379 + 0.5 : (var379 < 0.0 ? var379 - 0.5 : 0.0))) / 255.0;
            var394 = 16777215 >>> 8 & 255;
            var402 = var394 + ((c >>> 8 & 255) - var394) * 1.0;
            p.g = Std.int((var402 > 0.0 ? var402 + 0.5 : (var402 < 0.0 ? var402 - 0.5 : 0.0))) / 255.0;
            var415 = 16777215 & 255;
            var420 = ((c & 255) - var415) * 1.0;
            var421 = var415 + var420;
            p.b = Std.int((var415 + var420 > 0.0 ? var421 + 0.5 : (var421 < 0.0 ? var421 - 0.5 : 0.0))) / 255.0;
            var433 = min(3.0, d1 * 0.7);
            p.moveAng(ang, var433);
            p.gy = -rnd(0.05, 0.08);
            var446 = rnd(0.3, 0.7);
            heroSpr = heroHead.hero.spr;
            alpha2 = heroSpr.alpha;
            p.a = var446 * heroSpr.alpha;
            p.scaleX = p.scaleY = rnd(1.5, 2.5);
            var98 = true;
            var457 = new hl.Ref(var98);
            p.dr = rnd(0.0, 0.1, var98);
            p.frictX = p.frictY = 0.97;
            p.rotation = rnd(0.0, 6.28);
            p.scaleMul = 0.98;
            p.set_lifeS(rnd(0.01, 0.05));
        }
    }

    public function tailNoEyeFx(color: Int): Void {
        var var8: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var9: { var atlas: String; var glowData: Array<Dynamic>; var item: String; var particleEffects: Array<Dynamic>; var properties: Array<Dynamic>; };
        var var10: Bool;
        var lhp: tool.FPoint;
        var p: HParticle;
        var var250: Float;
        var var255: Float;
        var var256: Float;
        var var271: Float;
        var var279: Float;
        var var292: Float;
        var var297: Float;
        var var298: Float;
        var var310: Float;
        var var323: Float;
        var heroSpr: HSprite;
        var alpha2: Float;
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            var8 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                var8 = this._customHeadInfoCache;
            } else {
                var8 = this.forcedCustomHead;
            }
        }
        if (var8 != null) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                var9 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    var9 = this._customHeadInfoCache;
                } else {
                    var9 = this.forcedCustomHead;
                }
            }
            var10 = var9.item != "BaseFlame";
        } else {
            var10 = false;
        }
        if (var10) {
            return;
        }
        if (this.forcedPos != null) {
            lhp = this.forcedPos;
        } else {
            lhp = this.hero.lastHeadPos;
        }
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxLineWhite: tool.FxTileCache.FxTile = assetsFxTile._fxLineWhite[Std.random(assetsFxTile._fxLineWhite.length)];
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var var51: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
        var lhpX: Float = lhp.x;
        var lhpY: Float = lhp.y;
        var tx: Float = this.headNormalSb.x;
        var ty: Float = this.headNormalSb.y;
        var fx2: Fx = this.hero._level.fx;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var heroHead: tool.HeroHead = this;
        var fxDotWhite: tool.FxTileCache.FxTile = var51;
        var fx: Float = lhpX;
        var fy: Float = lhpY;
        var c: Int = color;
        var fxClass: Fx = fx2;
        var d: Float = sqrt((fx - tx) * (fx - tx) + (fy - ty) * (fy - ty));
        var ang: Float = atan2(ty - fy, tx - fx);
        if (d >= 1.0) {
            p = fx2.allocBgNormal(fxLineWhite, lhpX, lhpY - 3.0, (null : { var __alloc: Int; }));
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.0 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            var var151: Float = 16777215 >>> 16;
            var var156: Float = var151 + ((color >>> 16) - var151) * 1.0;
            p.r = Std.int((var156 > 0.0 ? var156 + 0.5 : (var156 < 0.0 ? var156 - 0.5 : 0.0))) / 255.0;
            var var170: Float = 16777215 >>> 8 & 255;
            var var177: Float = var170 + ((color >>> 8 & 255) - var170) * 1.0;
            p.g = Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0))) / 255.0;
            var var189: Float = 16777215 & 255;
            var var194: Float = var189 + ((color & 255) - var189) * 1.0;
            p.b = Std.int((var194 > 0.0 ? var194 + 0.5 : (var194 < 0.0 ? var194 - 0.5 : 0.0))) / 255.0;
            p.rotation = ang;
            p.setFadeS(0.6 * this.hero.spr.alpha, 0.0, 0.3);
            p.scaleX = 1.5 * d / p.t.width;
            p.scaleY = 1.5;
            p.scaleYMul = 0.95;
            p.set_lifeS(0.0);
        }
        var n: Int = 1 + ceil(d * 0.1);
        for (i in 0...n) {
            d = d * i / n;
            p = fxClass.allocBgNormal(fxDotWhite, fx + cos(ang) * d + rnd(0.0, 2.0, true), fy + sin(ang) * d - 3.0 + rnd(0.0, 2.0, true), (null : { var __alloc: Int; }));
            var250 = 16777215 >>> 16;
            var255 = ((c >>> 16) - var250) * 1.0;
            var256 = var250 + var255;
            p.r = Std.int((var250 + var255 > 0.0 ? var256 + 0.5 : (var256 < 0.0 ? var256 - 0.5 : 0.0))) / 255.0;
            var271 = 16777215 >>> 8 & 255;
            var279 = var271 + ((c >>> 8 & 255) - var271) * 1.0;
            p.g = Std.int((var279 > 0.0 ? var279 + 0.5 : (var279 < 0.0 ? var279 - 0.5 : 0.0))) / 255.0;
            var292 = 16777215 & 255;
            var297 = ((c & 255) - var292) * 1.0;
            var298 = var292 + var297;
            p.b = Std.int((var292 + var297 > 0.0 ? var298 + 0.5 : (var298 < 0.0 ? var298 - 0.5 : 0.0))) / 255.0;
            var310 = min(3.0, d * 0.7);
            p.moveAng(ang, var310);
            p.gy = -rnd(0.05, 0.08);
            var323 = rnd(0.3, 0.7);
            heroSpr = heroHead.hero.spr;
            alpha2 = heroSpr.alpha;
            p.a = var323 * heroSpr.alpha;
            p.scaleX = p.scaleY = rnd(1.5, 2.5);
            p.dr = rnd(0.0, 0.1, true);
            p.frictX = p.frictY = 0.97;
            p.rotation = rnd(0.0, 6.28);
            p.scaleMul = 0.98;
            p.set_lifeS(rnd(0.01, 0.05));
        }
    }

    public function getCLID(): Int {
        return tool.HeroHead.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        var out4: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out5: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out6: haxe.io.BytesBuffer;
        var out7: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var var93: Int;
        var var97: Int;
        var out8: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out9: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out10: haxe.io.BytesBuffer;
        var duration2: Float;
        var out11: haxe.io.BytesBuffer;
        var bytesAlignBuffer2: hl.Bytes;
        var id2: Int;
        var out12: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var out13: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out14: haxe.io.BytesBuffer;
        var eyeDir2: Float = this.eyeDir;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), eyeDir2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, eyeDir2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        __ctx.addKnownRef(this.cd);
        var headModes2: Array<{ var duration: Float; var id: Int; var mode: tool.HeadMode; }> = cast this.headModes;
        if (headModes2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var51: Int = headModes2.length + 1;
            if (var51 >= 0 && var51 < 128) {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b3 = (@:privateAccess out4.b);
                pos3 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos3 + 1;
                b3[pos3] = var51;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b4 = (@:privateAccess out5.b);
                pos4 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos4 + 1;
                b4[pos4] = 128;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var51);
                @:privateAccess out6.pos += 4;
            }
            for (var16 in headModes2) {
                if (var16 == null) {
                    out7 = __ctx.out;
                    if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                        (@:privateAccess out7.__expand(0));
                    }
                    b5 = (@:privateAccess out7.b);
                    pos5 = (@:privateAccess out7.pos);
                    @:privateAccess out7.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var93 = 0;
                    if (var16.mode != null) {
                        var93 = var93 | 1;
                    }
                    var97 = var93 + 1;
                    if (var93 + 1 >= 0 && var93 + 1 < 128) {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b6 = (@:privateAccess out8.b);
                        pos6 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos6 + 1;
                        b6[pos6] = var97;
                    } else {
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                            (@:privateAccess out9.__expand(0));
                        }
                        b7 = (@:privateAccess out9.b);
                        pos7 = (@:privateAccess out9.pos);
                        @:privateAccess out9.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out10 = __ctx.out;
                        if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                            (@:privateAccess out10.__expand(0));
                        }
                        (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var97);
                        @:privateAccess out10.pos += 4;
                    }
                    duration2 = var16.duration;
                    out11 = __ctx.out;
                    if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                        (@:privateAccess out11.__expand(0));
                    }
                    if ((@:privateAccess out11.pos) & 3 == 0) {
                        (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), duration2);
                    } else {
                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer2.setF32(0, duration2);
                        ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out11.pos += 4;
                    id2 = var16.id;
                    if (id2 >= 0 && id2 < 128) {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b8 = (@:privateAccess out12.b);
                        pos8 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos8 + 1;
                        b8[pos8] = id2;
                    } else {
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
                            (@:privateAccess out13.__expand(0));
                        }
                        b9 = (@:privateAccess out13.b);
                        pos9 = (@:privateAccess out13.pos);
                        @:privateAccess out13.pos = pos9 + 1;
                        b9[pos9] = 128;
                        out14 = __ctx.out;
                        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                            (@:privateAccess out14.__expand(0));
                        }
                        (@:privateAccess out14.b).setI32((@:privateAccess out14.pos), id2);
                        @:privateAccess out14.pos += 4;
                    }
                    if (var93 & 1 != 0) {
                        hxbit.enumSer.Macros.Tool_HeadMode.doSerialize(__ctx, var16.mode);
                    }
                }
            }
        }
        hxbit.enumSer.Macros.Tool_HeadMode.doSerialize(__ctx, this.cineHeadMode);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("eyeDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("cd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Cooldown"));
        schema.fieldsNames.push("headModes");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var8[0] = cast { name: "duration", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[1] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[2] = cast { name: "mode", opt: false, type: hxbit.PropTypeDesc.PEnum("tool.HeadMode") };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)));
        schema.fieldsNames.push("cineHeadMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("tool.HeadMode"));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.HeroHead.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.parent = null;
        this.lastLookingBackward = false;
        this.lastHeadBehind = false;
        this.isMoving = false;
        this.forcedPos = null;
        this.forcedCustomHead = null;
        this.customHead = false;
        this._customHeadInfoCache = null;
        this.headParts = null;
        this.isPlayingInitialAnim = false;
        this.alwaysShowHead = false;
        this.alwaysShowBack = false;
        this.alwaysShowEye = false;
        this.headModes = new Array();
        this.fromUI = false;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        var var14: Array<{ var duration: Float; var id: Int; var mode: tool.HeadMode; }>;
        var input3: haxe.io.Bytes;
        var inPos2: Int;
        var var19: Int;
        var var48: Int;
        var e0: { var duration: Float; var id: Int; var mode: tool.HeadMode; };
        var var23: tool.HeadMode;
        var float2: Float;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var64: Int;
        var var66: Int;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.eyeDir = float;
        this.cd = (cast __ctx.getRef(tool.Cooldown, tool.Cooldown.__clid) : tool.Cooldown);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var32: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var34: Int = input2.get(inPos3);
        if (var34 == 128) {
            var34 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var34 == 0) {
            var14 = null;
        } else {
            var14 = ([] : Array<{ var duration: Float; var id: Int; var mode: tool.HeadMode; }>);
            var var45: Int = var34 - 1;
            for (var17 in 0...var45) {
                input3 = __ctx.input;
                inPos2 = __ctx.inPos;
                var19 = inPos2;
                __ctx.inPos = inPos2 + 1;
                var48 = input3.get(inPos2);
                if (var48 == 128) {
                    var48 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var48 == 0) {
                    e0 = null;
                } else {
                    var23 = null;
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    input4 = __ctx.input;
                    inPos4 = __ctx.inPos;
                    var64 = inPos4;
                    __ctx.inPos = inPos4 + 1;
                    var66 = input4.get(inPos4);
                    if (var66 == 128) {
                        var66 = __ctx.input.getInt32(__ctx.inPos);
                        __ctx.inPos += 4;
                    }
                    if (var48 - 1 & 1 != 0) {
                        var23 = hxbit.enumSer.Macros.Tool_HeadMode.doUnserialize(__ctx);
                    }
                    e0 = { duration: float2, id: var66, mode: var23 };
                }
                var14[var17] = e0;
            }
        }
        this.headModes = var14;
        var __e: tool.HeadMode = hxbit.enumSer.Macros.Tool_HeadMode.doUnserialize(__ctx);
        this.cineHeadMode = __e;
    }

    public static function __anon_34895(funcMode: __ClosureCtx_21270): Bool {
        if ((switch (funcMode) { case __ClosureCtx_21270.Ctx(__param, _): __param; })()) {
            return (switch (funcMode) { case __ClosureCtx_21270.Ctx(_, __param): __param; })();
        }
        return false;
    }

    public static function __anon_34896(mode: Int, state: Int): Int {
        var valMode: Int = switch (mode) {
            case 1: 4;
            case 2: 2;
            case 3: 3;
            default: 1;
        }
        var valState: Int = switch (state) {
            case 1: 3;
            case 2: 2;
            default: 1;
        }
        return valMode * valState;
    }

    public static function __anon_34897(spr: __ClosureCtx_21273): Void {
        if ((switch (spr) { case __ClosureCtx_21273.Ctx(__param, _): __param; }) != null && (switch (spr) { case __ClosureCtx_21273.Ctx(__param, _): __param; }).frameData != null && (switch (spr) { case __ClosureCtx_21273.Ctx(__param, _): __param; }).lib != null) {
            var curPage: Int = (switch (spr) { case __ClosureCtx_21273.Ctx(__param, _): __param; }).frameData.page;
            var normalMapFromSprite: h3d.mat.Texture = (switch (spr) { case __ClosureCtx_21273.Ctx(__param, _): __param; }).lib.getNormalMapFromSprite((switch (spr) { case __ClosureCtx_21273.Ctx(__param, _): __param; }));
            (switch (spr) { case __ClosureCtx_21273.Ctx(_, __param): __param; }).texture__ = normalMapFromSprite;
        }
    }
}
