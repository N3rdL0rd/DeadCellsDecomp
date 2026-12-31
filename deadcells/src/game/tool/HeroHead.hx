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

class HeroHead implements hxbit.Serializable {
    public var level: pr.Level;
    public var hero: en.Hero;
    public var parent: h2d.Object = null;
    public var lastLookingBackward: Bool = false;
    public var lastHeadBehind: Bool = false;
    public var isMoving: Bool = false;
    public var heroHasHead: Bool;
    public var forcedPos: tool.FPoint = null;
    public var forcedCustomHead: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; } = null;
    public var customHead: Bool = false;
    public var customHeadSpr: HSprite;
    public var _customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; } = null;
    public var headParts: Array<HSprite> = null;
    public var isPlayingInitialAnim: Bool = false;
    public var alwaysShowHead: Bool = false;
    public var customHeadInf: { var alwaysShow: Bool; @:optional var anims: Array<DynElem>; @:optional var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; };
    public var customEyeInf: { var alwaysShow: Bool; @:optional var anims: Array<DynElem>; @:optional var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; };
    public var customBackInf: { var alwaysShow: Bool; @:optional var anims: Array<DynElem>; @:optional var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; };
    public var customBackSpr: HSprite;
    public var alwaysShowBack: Bool = false;
    public var pool: ParticlePool;
    public var headNormalSb: HSpriteBatch;
    public var headAddSb: HSpriteBatch;
    public var headBlack: Int;
    public var eye: HSprite;
    public var alwaysShowEye: Bool = false;
    @:s public var eyeDir: Float;
    @:s public var cd: tool.Cooldown;
    @:s public var headModes: Array<{ var duration: Float; var id: Int; var mode: tool.HeadMode; }> = new Array();
    @:s public var cineHeadMode: tool.HeadMode;
    public var fromUI: Bool = false;

    public function new() {
        this.eyeDir = 0.0;
    }

    public function get_headMode(): tool.HeadMode {
        if (this.cineHeadMode != null) {
            return this.cineHeadMode;
        }
        var headMode: { var duration: Float; var id: Int; var mode: tool.HeadMode; };
        if (this.headModes.length > 0) {
            headMode = this.headModes[this.headModes.length - 1];
        } else {
            return tool.HeadMode.Normal;
        }
        return headMode.mode;
    }

    public function init(level_: pr.Level, parent: h2d.Object, fromUI: Bool = false): Void {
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
        var value: Float = scrollerFogColor.w < 0.0 ? 0.0 : (scrollerFogColor.w > 1.0 ? 1.0 : scrollerFogColor.w);
        var n: Int = Std.int(value * 255.0 + 0.499) << 24;
        var value2: Float = scrollerFogColor.x < 0.0 ? 0.0 : (scrollerFogColor.x > 1.0 ? 1.0 : scrollerFogColor.x);
        var n2: Int = n | Std.int(value2 * 255.0 + 0.499) << 16;
        var value3: Float = scrollerFogColor.y < 0.0 ? 0.0 : (scrollerFogColor.y > 1.0 ? 1.0 : scrollerFogColor.y);
        var n3: Int = n2 | Std.int(value3 * 255.0 + 0.499) << 8;
        var value4: Float = scrollerFogColor.z < 0.0 ? 0.0 : (scrollerFogColor.z > 1.0 ? 1.0 : scrollerFogColor.z);
        var n4: Int = n3 | Std.int(value4 * 255.0 + 0.499) & 16777215;
        var value5: Float = (n4 >> 16 & 255) / 255.0;
        var value6: Float = (n4 >> 8 & 255) / 255.0;
        var value7: Float = (n4 & 255) / 255.0;
        var value8: Float;
        if (value6 >= value5 && value7 >= value5) {
            value8 = value5;
        } else {
            if (value7 >= value6) {
                value8 = value6;
            } else {
                value8 = value7;
            }
        }
        var value9: Float;
        if (value5 >= value6 && value5 >= value7) {
            value9 = value5;
        } else {
            if (value6 >= value7) {
                value9 = value6;
            } else {
                value9 = value7;
            }
        }
        var value10: Float = value9 - value8;
        var value11: Float = 0.0;
        var value12: Float = 0.0;
        if (value10 != 0.0) {
            value12 = value10 / value9;
            var value13: Float = ((value9 - value5) / 6.0 + value10 / 2.0) / value10;
            var value14: Float = ((value9 - value6) / 6.0 + value10 / 2.0) / value10;
            var value15: Float = ((value9 - value7) / 6.0 + value10 / 2.0) / value10;
            if (value5 == value9) {
                value11 = value15 - value14;
            } else {
                if (value6 == value9) {
                    value11 = 0.3333333333333333 + value13 - value15;
                } else {
                    if (value7 == value9) {
                        value11 = 0.6666666666666666 + value14 - value13;
                    }
                }
            }
            if (value11 < 0.0) {
                value11 += 1.0;
            }
            if (value11 > 1.0) {
                value11 -= 1.0;
            }
        }
        var n5: Int;
        var n6: Int;
        var n7: Int;
        if (value12 == 0.0) {
            var n8: Int = Math.round(0.1 * 255.0);
            n5 = n8;
            n6 = n8;
            n7 = n8;
        } else {
            var value16: Float = value11 * 6.0;
            var value17: Int = Math.floor(value16);
            var value18: Float = 0.1 * (1.0 - value12);
            var value19: Float = 0.1 * (1.0 - value12 * (value16 - value17));
            var value20: Float = 0.1 * (1.0 - value12 * (1.0 - (value16 - value17)));
            var value21: Float;
            var value22: Float;
            var value23: Float;
            if (value17 != 0 && value17 != 6) {
                if (value17 == 1) {
                    value21 = value19;
                    value22 = 0.1;
                    value23 = value18;
                } else if (value17 == 2) {
                    value21 = value18;
                    value22 = 0.1;
                    value23 = value20;
                } else if (value17 == 3) {
                    value21 = value18;
                    value22 = value19;
                    value23 = 0.1;
                } else if (value17 == 4) {
                    value21 = value20;
                    value22 = value18;
                    value23 = 0.1;
                } else {
                    value21 = 0.1;
                    value22 = value18;
                    value23 = value19;
                }
            } else {
                value21 = 0.1;
                value22 = value20;
                value23 = value18;
            }
            n7 = Math.round(value21 * 255.0);
            n6 = Math.round(value22 * 255.0);
            n5 = Math.round(value23 * 255.0);
        }
        this.headBlack = n7 << 16 | n6 << 8 | n5;
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                customHeadInfoCache = this._customHeadInfoCache;
            } else {
                customHeadInfoCache = this.forcedCustomHead;
            }
        }
        var dynamicLoadAtlas: DynamicLoadAtlas = Assets.getDynamicLoadAtlasEnumFromString(customHeadInfoCache.atlas);
        if (dynamicLoadAtlas != DynamicLoadAtlas.Unknow) {
            Assets.loadAtlas(dynamicLoadAtlas);
        }
        this.initHead(level_, Const.DP_ROOM_MAIN_HERO);
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
    }

    public inline function getHeroHeadInfo(): { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; } {
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            return null;
        }
        if (this._customHeadInfoCache == null) {
            this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
        }
        return this.forcedCustomHead == null ? this._customHeadInfoCache : this.forcedCustomHead;
    }

    public function initHead(level_: pr.Level, layer: Int): Void {
        if (this.pool != null) {
            this.pool.dispose();
        }
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pool = new ParticlePool(assetsFx.pages[0], 100, 30);
        if (this.headNormalSb != null) {
            var headNormalSb: HSpriteBatch = this.headNormalSb;
            if (headNormalSb != null && headNormalSb.parent != null) {
                headNormalSb.parent.removeChild(headNormalSb);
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
            var headAddSb: HSpriteBatch = this.headAddSb;
            if (headAddSb != null && headAddSb.parent != null) {
                headAddSb.parent.removeChild(headAddSb);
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
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                customHeadInfoCache = this._customHeadInfoCache;
            } else {
                customHeadInfoCache = this.forcedCustomHead;
            }
        }
        var flag: Bool;
        if (customHeadInfoCache != null) {
            var customHeadInfoCache2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                customHeadInfoCache2 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    customHeadInfoCache2 = this._customHeadInfoCache;
                } else {
                    customHeadInfoCache2 = this.forcedCustomHead;
                }
            }
            flag = customHeadInfoCache2.properties.length > 0;
        } else {
            flag = false;
        }
        if (flag) {
            if (this.customHeadSpr != null) {
                var customHeadSpr: HSprite;
                customHeadSpr = this.customHeadSpr;
                if (customHeadSpr != null && customHeadSpr.parent != null) {
                    customHeadSpr.parent.removeChild(customHeadSpr);
                }
                this.customHeadSpr = null;
            }
            if (this.customBackSpr != null) {
                var customBackSpr: HSprite;
                customBackSpr = this.customBackSpr;
                if (customBackSpr != null && customBackSpr.parent != null) {
                    customBackSpr.parent.removeChild(customBackSpr);
                }
                this.customBackSpr = null;
            }
            this.initCustomHead();
            this.customHead = true;
        } else {
            var n: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 0.5;
            var smooth: Null<Bool> = null;
            var parent: h2d.Object = this.parent;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", n);
            if (parent != null) {
                parent.addChild(hSprite);
            }
            var pivot: SpritePivot = hSprite.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            if (smooth != null) {
                hSprite.smooth = smooth;
            }
            this.eye = hSprite;
            var eye2: HSprite = this.eye;
            eye2.rotation = 1.57;
            this.customHead = false;
            this.eye.blendMode = h2d.BlendMode.Add;
        }
        if (this.eye != null && this.parent == null) {
            level_.scroller.addChildAt(this.eye, Const.DP_ROOM_MAIN_HERO);
        }
    }

    public function initCustomHead(): Void {
        var heroHeadInfo: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        var heroHeadInfo2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        var flag: Bool;
        var heroHeadInfo3: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        var heroHeadInfo4: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        var heroHeadInfo5: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        var centerFactorY: Null<Float>;
        var spr: HSprite;
        var add: h2d.BlendMode;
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
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var collision: Int;
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero._level != null) {
            if (arg0Hero._level == null) {
                levelMap = null;
            } else {
                levelMap = arg0Hero._level.map;
            }
            if (levelMap != null) {
                if (arg0Hero._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = arg0Hero._level.map;
                }
                var cx2: Int = arg0Hero.cx;
                var n: Int = arg0Hero.cy + 1;
                if (levelMap2.hasColl(cx2, n)) {
                    var yr2: Float = arg0Hero.yr;
                    if (arg0Hero._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = arg0Hero._level.map;
                    }
                    if (yr2 >= levelMap3.getGroundYr(arg0Hero.cx, arg0Hero.cy, arg0Hero.xr, arg0Hero.yr) && arg0Hero.dy == 0.0) {
                        return true;
                    }
                }
                if (!arg0Hero.ignoreSlopes && Math.abs(arg0Hero.dy) < 0.1) {
                    if (arg0Hero._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = arg0Hero._level.map;
                    }
                } else {
                    return false;
                }
                var cx3: Int = arg0Hero.cx;
                var cy2: Int = arg0Hero.cy;
                if (cx3 >= 0 && cx3 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei) {
                    collision = levelMap4.collisions[cx3 + cy2 * levelMap4.wid];
                } else {
                    return false;
                }
                return collision & 512 != 0;
            }
        }
        return false;
        };
            case 1: function(): Bool {
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var heroHeadInfo2: LevelMap;
        var flag2: Bool;
        var levelMap7: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag3: Bool;
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.collisionMode != CollisionMode.Ladder && arg0Hero.collisionMode != CollisionMode.WallGrab && this.hero.collisionMode != CollisionMode.Pully) {
            var arg0Hero2: en.Hero = this.hero;
            flag2 = arg0Hero2._level != null && (arg0Hero2._level == null ? null : arg0Hero2._level.map) != null && ((arg0Hero2._level == null ? null : arg0Hero2._level.map).hasColl(arg0Hero2.cx, arg0Hero2.cy + 1) && arg0Hero2.yr >= (arg0Hero2._level == null ? null : arg0Hero2._level.map).getGroundYr(arg0Hero2.cx, arg0Hero2.cy, arg0Hero2.xr, arg0Hero2.yr) && arg0Hero2.dy == 0.0 || !arg0Hero2.ignoreSlopes && Math.abs(arg0Hero2.dy) < 0.1 && ({ var levelMap7: LevelMap = (arg0Hero2._level == null ? null : arg0Hero2._level.map); var cx: Int = arg0Hero2.cx; var cy: Int = arg0Hero2.cy; cx >= 0 && cx < levelMap7.wid && cy >= 0 && cy < levelMap7.hei && levelMap7.collisions[cx + cy * levelMap7.wid] & 512 != 0; }));
            flag3 = !flag2;
        } else {
            flag3 = false;
        }
        return flag3 && this.hero.dy > 0.1;
        };
            case 2: () -> this.hero.dx != 0.0 || this.hero.bdx != 0.0;
            default: () -> true;
        }
        return function(): Bool {
            if (funcMode()) {
                return funcState();
            }
            return false;
        };
    };
        var getStateAnimPrio: ((Int, Int) -> Int) = function(mode: Int, state: Int): Int {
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
        };
        var atlas: SpriteLib = Assets.fx;
        var heroHeadInfo: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; } = this.getHeroHeadInfo();
        if (heroHeadInfo.atlas != null) {
            heroHeadInfo2 = this.getHeroHeadInfo();
            flag = heroHeadInfo2.atlas != "";
        } else {
            flag = false;
        }
        if (flag) {
            heroHeadInfo3 = this.getHeroHeadInfo();
            var dynamicLoadAtlas: DynamicLoadAtlas = Assets.getDynamicLoadAtlasEnumFromString(heroHeadInfo3.atlas);
            if (dynamicLoadAtlas != DynamicLoadAtlas.Unknow) {
                atlas = Assets.tryGetAtlas(dynamicLoadAtlas);
            }
        }
        var heroHeadInfo4: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; } = this.getHeroHeadInfo();
        var glowData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = tool.CdbTypeConverter.getGlowData(cast heroHeadInfo4);
        var heroHeadInfo5: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; } = this.getHeroHeadInfo();
        var rows = heroHeadInfo5.properties;
        var rowIdx: Int = 0;
        while (rowIdx < rows.length) {
            var props = rows[rowIdx++];
            var part: Int = props.part;
            var baseSpr: String = props.baseSpr;
            var anims = props.anims;
            var offsetX: Int = props.offsetX;
            var offsetY: Int = props.offsetY;
            var scale: Float = props.scale;
            var colorDark: Null<Int> = props.colorDark;
            var colorLight: Null<Int> = props.colorLight;
            switch ((part : SwitchCases.PartCase)) {
                case 0:
                    var n2: Null<Int> = 0;
                    var centerFactorX: Null<Float> = 0.5;
                    centerFactorY = 0.5;
                    var rtSpriteSmooth243: Null<Bool> = null;
                    var parent2: h2d.Object = this.parent;
                    if (centerFactorY == null) {
                        centerFactorY = 0.0;
                    }
                    if (centerFactorX == null) {
                        centerFactorX = 0.0;
                    }
                    if (n2 == null) {
                        n2 = 0;
                    }
                    var hSprite: HSprite = new HSprite(atlas, baseSpr, n2);
                    if (parent2 != null) {
                        parent2.addChild(hSprite);
                    }
                    var pivot2: SpritePivot = hSprite.pivot;
                    pivot2.centerFactorX = cast(centerFactorX, Float);
                    pivot2.centerFactorY = cast(centerFactorY, Float);
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    if (rtSpriteSmooth243 != null) {
                        hSprite.smooth = rtSpriteSmooth243;
                    }
                    this.customHeadSpr = hSprite;
                    spr = this.customHeadSpr;
                    this.customHeadInf = props;
                    this.alwaysShowHead = props.alwaysShow;
                case 1:
                    var n3: Null<Int> = 0;
                    var centerFactorX2: Null<Float> = 0.5;
                    var centerFactorY2: Null<Float> = 0.5;
                    var rtSpriteSmooth273: Null<Bool> = null;
                    var parent3: h2d.Object = this.parent;
                    if (centerFactorY2 == null) {
                        centerFactorY2 = 0.0;
                    }
                    if (centerFactorX2 == null) {
                        centerFactorX2 = 0.0;
                    }
                    if (n3 == null) {
                        n3 = 0;
                    }
                    var hSprite2: HSprite = new HSprite(atlas, baseSpr, n3);
                    if (parent3 != null) {
                        parent3.addChild(hSprite2);
                    }
                    var pivot3: SpritePivot = hSprite2.pivot;
                    pivot3.centerFactorX = cast(centerFactorX2, Float);
                    pivot3.centerFactorY = cast(centerFactorY2, Float);
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    if (rtSpriteSmooth273 != null) {
                        hSprite2.smooth = rtSpriteSmooth273;
                    }
                    this.eye = hSprite2;
                    spr = this.eye;
                    this.customEyeInf = props;
                    this.alwaysShowEye = props.alwaysShow;
                case 2:
                    var n4: Null<Int> = 0;
                    var centerFactorX3: Null<Float> = 0.5;
                    var centerFactorY3: Null<Float> = 0.5;
                    var rtSpriteSmooth303: Null<Bool> = null;
                    var parent4: h2d.Object = this.parent;
                    if (centerFactorY3 == null) {
                        centerFactorY3 = 0.0;
                    }
                    if (centerFactorX3 == null) {
                        centerFactorX3 = 0.0;
                    }
                    if (n4 == null) {
                        n4 = 0;
                    }
                    var hSprite3: HSprite = new HSprite(atlas, baseSpr, n4);
                    if (parent4 != null) {
                        parent4.addChild(hSprite3);
                    }
                    var pivot4: SpritePivot = hSprite3.pivot;
                    pivot4.centerFactorX = cast(centerFactorX3, Float);
                    pivot4.centerFactorY = cast(centerFactorY3, Float);
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                    if (rtSpriteSmooth303 != null) {
                        hSprite3.smooth = rtSpriteSmooth303;
                    }
                    this.customBackSpr = hSprite3;
                    spr = this.customBackSpr;
                    this.customBackInf = props;
                    this.customBackSpr.set_visible(false);
                    this.alwaysShowBack = props.alwaysShow;
            }
            if (colorDark != null || colorLight != null) {
                var colorD: Null<Int> = (colorDark != null ? colorDark : colorLight);
                var colorL: Null<Int> = (colorLight != null ? colorLight : colorDark);
                (cast spr.addShader(new GradientHiLo(cast(colorD, Int), cast(colorL, Int), null)) : GradientHiLo);
            }
            if (glowData != null && glowData.length > 0) {
                (cast spr.addShader(new GlowKey(glowData)) : GlowKey);
            }
            var normalTexture: h3d.mat.Texture = spr.lib.getNormalMapFromSprite(spr);
            if (normalTexture != null) {
                var nrmShader: NormalMap = new NormalMap(normalTexture);
                (cast spr.addShader(nrmShader) : NormalMap);
                spr.onPageChange = function(): Void {
                    if (spr != null && spr.frameData != null && spr.lib != null) {
                        var curPage: Int = spr.frameData.page;
                        var normalMapFromSprite: h3d.mat.Texture = spr.lib.getNormalMapFromSprite(spr);
                        nrmShader.texture = normalMapFromSprite;
                    }
                };
            }
            var rtIterator18556Rows = (cast props.anims : Array<{ var mode: Int; var states: Array<DynElem>; var transitions: Array<DynElem>; }>);
            var rtIterator18556Index: Int = 0;
            while (rtIterator18556Index < rtIterator18556Rows.length) {
                var anim = rtIterator18556Rows[rtIterator18556Index++];
                var rtIterator18692Rows = (cast anim.states : Array<{ var animId: String; var animSpd: Float; var state: Int; }>);
                var rtIterator18692Index: Int = 0;
                while (rtIterator18692Index < rtIterator18692Rows.length) {
                    var state = rtIterator18692Rows[rtIterator18692Index++];
                    spr.get_anim().registerStateAnim(state.animId, getStateAnimPrio(anim.mode, state.state), state.animSpd, getStateAnimCond(anim.mode, state.state));
                    if (state.state == 0) {
                        spr.get_anim().play(state.animId, null, null).loop(null).onEnd(spr.get_anim().stopWithStateAnims);
                        this.isPlayingInitialAnim = true;
                    }
                }
                var rtIterator19245Rows = (cast anim.transitions : Array<{ var animId: String; var animSpd: Float; var from: String; var to: String; }>);
                var rtIterator19245Index: Int = 0;
                while (rtIterator19245Index < rtIterator19245Rows.length) {
                    var trans = rtIterator19245Rows[rtIterator19245Index++];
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
            var eye: HSprite = this.eye;
            if (this.hero.spr.blendMode == h2d.BlendMode.Add) {
                add = h2d.BlendMode.Add;
            } else {
                add = h2d.BlendMode.Alpha;
            }
            eye.blendMode = add;
        }
    }

    public function dispose(): Void {
        this.pool.dispose();
        this.pool = null;
        this.cd = null;
        var headNormalSb: HSpriteBatch = this.headNormalSb;
        if (headNormalSb != null && headNormalSb.parent != null) {
            headNormalSb.parent.removeChild(headNormalSb);
        }
        this.headNormalSb = null;
        var headAddSb: HSpriteBatch = this.headAddSb;
        if (headAddSb != null && headAddSb.parent != null) {
            headAddSb.parent.removeChild(headAddSb);
        }
        this.headAddSb = null;
        if (this.customHeadSpr != null) {
            var customHeadSpr: HSprite = this.customHeadSpr;
            if (customHeadSpr != null && customHeadSpr.parent != null) {
                customHeadSpr.parent.removeChild(customHeadSpr);
            }
            this.customHeadSpr = null;
        }
        if (this.customBackSpr != null) {
            var customBackSpr: HSprite = this.customBackSpr;
            if (customBackSpr != null && customBackSpr.parent != null) {
                customBackSpr.parent.removeChild(customBackSpr);
            }
            this.customBackSpr = null;
        }
        if (this.eye != null) {
            var eye: HSprite = this.eye;
            if (eye != null && eye.parent != null) {
                eye.parent.removeChild(eye);
            }
        }
        this.eye = null;
        if (this.headParts != null) {
            for (headPart in this.headParts) {
                if (headPart != null && headPart.parent != null) {
                    headPart.parent.removeChild(headPart);
                }
            }
            var headParts: Array<HSprite> = cast this.headParts;
            headParts.splice(0, headParts.length);
            this.headParts = null;
        }
    }

    public function pushHeadMode(mode: tool.HeadMode, durationS: Float, id: Null<Int>): Void {
        this.headModes.push({ id: id, mode: mode, duration: durationS });
    }

    public function stopHeadMode(id: Int): Void {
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
            var n: Int = i;
            i--;
            var mode: { var duration: Float; var id: Int; var mode: tool.HeadMode; };
            mode = this.headModes[n];
            if (mode.id == id) {
                this.headModes.remove(mode);
            }
        }
    }

    public function resetHeadMode(): Void {
        var lastMode: { var duration: Float; var id: Int; var mode: tool.HeadMode; } = this.headModes.pop();
        if (lastMode == null) {
            return;
        }
        var flag: Bool;
        if (this.hero != null) {
            var hero2: en.Hero = this.hero;
            flag = hero2.life > 0 && !hero2.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.hero.cd.fastCheck.exists(360710144)) {
            var lastModeDuration: Float = lastMode.duration;
            var get2: tool.Cooldown.ToolCdInst = this.hero.cd.fastCheck.get(360710144);
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            lastMode.duration = lastModeDuration - frames / this.hero.cd.baseFps;
        }
        for (hm in this.headModes) {
            var hmDuration: Float;
            hmDuration = hm.duration;
            var lastModeDuration2: Float;
            lastModeDuration2 = lastMode.duration;
            hm.duration = hmDuration - lastModeDuration2;
        }
        while (this.headModes.length > 0 && this.headModes[this.headModes.length - 1].duration <= 0.0) {
            this.headModes.pop();
        }
        var flag2: Bool;
        if (this.hero != null) {
            var hero3: en.Hero = this.hero;
            flag2 = hero3.life > 0 && !hero3.destroyed;
        } else {
            flag2 = false;
        }
        if (flag2 && this.headModes.length > 0) {
            this.hero.cd._setF(360710144, this.headModes[this.headModes.length - 1].duration * this.hero.cd.baseFps, false);
        }
    }

    public function setForcedPos(x: Float, y: Float): Void {
        if (this.forcedPos == null) {
            this.forcedPos = new tool.FPoint(x, y);
            return;
        }
        var forcedPos: tool.FPoint = this.forcedPos;
        forcedPos.x = x;
        forcedPos.y = y;
    }

    public function updateHeadFx(ftime: Float): Void {
        var headNormalSb2: HSpriteBatch = this.headNormalSb;
        var posX: Float = ((this.forcedPos != null ? this.forcedPos.x : this.hero.get_headX()));
        headNormalSb2.x = posX;
        var headNormalSb3: HSpriteBatch = this.headNormalSb;
        var moved: Float = ((this.forcedPos != null ? this.forcedPos.y : this.hero.get_headY() - 3.0));
        var posY: Float = moved;
        headNormalSb3.y = posY;
        var headAddSb: HSpriteBatch = this.headAddSb;
        headAddSb.x = this.headNormalSb.x;
        headAddSb.y = this.headNormalSb.y;
        var hero3: en.Hero = this.hero;
        var value: Float = hero3.dx + hero3.bdx;
        var isMoving: Bool;
        if (!((value < 0.0 ? -value : value) >= 0.05)) {
            var hero2: en.Hero = this.hero;
            var value2: Float = hero2.dy + hero2.bdy;
            isMoving = (value2 < 0.0 ? -value2 : value2) >= 0.05;
        } else {
            isMoving = true;
        }
        this.isMoving = isMoving;
        this.eyeDir += (((this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1))) * (this.isMoving ? 0.75 : 0.5) - this.eyeDir) * 0.5;
        if (this.eye != null) {
            var eye2: HSprite = this.eye;
            var n: Int;
            var baseX: Int = Std.int(this.headNormalSb.x + 1.0 + this.eyeDir * 5.0);
            n = (this.customHead ? this.customEyeInf.offsetX * ((this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1))) : 0);
            eye2.x = baseX + n;
            var eye3: HSprite = this.eye;
            var h1: en.Hero = this.hero;
            var sgnY: Int;
            if (h1.dy + h1.bdy < 0.0) {
                sgnY = -1;
            } else {
                var h2: en.Hero = this.hero;
                sgnY = (h2.dy + h2.bdy > 0.0 ? 1 : 0);
            }
            var baseY: Int = Std.int(this.headNormalSb.y - 1.0 + sgnY);
            eye3.y = baseY + (this.customHead ? this.customEyeInf.offsetY : 0);
            this.eye.alpha = this.hero.sprAlpha;
            this.eye.blendMode = ((this.hero.spr.blendMode == h2d.BlendMode.Add ? h2d.BlendMode.Add : h2d.BlendMode.Alpha));
        }
        if (this.customHeadSpr != null) {
            var customHeadSpr2: HSprite = this.customHeadSpr;
            var headX: Int = Std.int(this.headNormalSb.x + 1.0 + this.eyeDir * 5.0);
            var headOffX: Int = this.customHeadInf.offsetX;
            var headDir: Int = (this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1));
            customHeadSpr2.x = headX + headOffX * headDir;
            var customHeadSpr3: HSprite = this.customHeadSpr;
            var headY: Float = Std.int(this.headNormalSb.y - 1.0) + this.customHeadInf.offsetY;
            customHeadSpr3.y = headY;
            var customHeadSpr4: HSprite = this.customHeadSpr;
            var headSign: Int = (this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1));
            customHeadSpr4.scaleX = headSign * this.customHeadInf.scale;
            var customHeadSpr5: HSprite = this.customHeadSpr;
            customHeadSpr5.scaleY = this.customHeadInf.scale;
            this.customHeadSpr.set_visible(this.hero.visible && this.heroHasHead && (this.get_headMode() != tool.HeadMode.None || this.alwaysShowHead));
            this.customHeadSpr.alpha = this.hero.sprAlpha;
            if (this.forcedPos == null) {
                this.customHeadSpr.blendMode = ((this.hero.spr.blendMode == h2d.BlendMode.Add ? h2d.BlendMode.Add : h2d.BlendMode.Alpha));
            }
        }
        if (this.eye != null) {
            if (!this.customHead) {
                var eye5: HSprite;
                eye5 = this.eye;
                var value3: Float;
                var h3: en.Hero = this.hero;
                if (h3.dy + h3.bdy != 0.0) {
                    var rotDir: Int = (this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1));
                    var hero4: en.Hero;
                    hero4 = this.hero;
                    var value4: Float;
                    value4 = hero4.dy + hero4.bdy;
                    value3 = rotDir * (value4 > 0.0 ? 1 : (value4 < 0.0 ? -1 : 0)) * 0.2;
                } else {
                    value3 = 0.0;
                }
                eye5.rotation = 1.57 + value3;
            }
            this.eye.set_visible(this.hero.visible && this.heroHasHead && (this.get_headMode() != tool.HeadMode.None && this.get_headMode() != tool.HeadMode.NormalNoEye || this.alwaysShowEye));
            var eye6: HSprite = this.eye;
            var scaleX: Float;
            scaleX = (this.customHead ? ((this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1))) * this.customEyeInf.scale : 1.0);
            eye6.scaleX = scaleX;
            var eye7: HSprite = this.eye;
            eye7.scaleY = ((this.customHead ? this.customEyeInf.scale : 1.0));
            if (!this.customHead) {
                var anim: AnimManager;
                anim = this.hero.spr.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    if (anim.stack[0].group == "no") {
                        var eye8: HSprite;
                        eye8 = this.eye;
                        var eyeX: Float = eye8.x + Math.sin(ftime * 0.35) * 2.0;
                        eye8.x = eyeX;
                    }
                }
                var anim2: AnimManager;
                anim2 = this.hero.spr.get_anim();
                if ((!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "yes") || {
                    var anim4: AnimManager = this.hero.spr.get_anim();
                    !anim4.destroyed && anim4.stack.length > 0 && anim4.stack[0].group == "ohYes";
                }) {
                    var eye9: HSprite;
                    eye9 = this.eye;
                    var rot9: Float = eye9.rotation + (this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1)) * (-0.2 + (Math.sin(ftime * 0.35) * 0.4));
                    eye9.rotation = rot9;
                    var eye10: HSprite;
                    eye10 = this.eye;
                    var y10: Float = eye10.y + Math.sin(ftime * 0.35) * 2.0;
                    eye10.y = y10;
                }
                var anim3: AnimManager;
                anim3 = this.hero.spr.get_anim();
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    if (anim3.stack[0].group == "carryItem") {
                        var eye11: HSprite;
                        eye11 = this.eye;
                        var rot11: Float = eye11.rotation;
                        var dir: Int = (this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1));
                        eye11.rotation = rot11 + -0.2 * dir;
                        var eye12: HSprite;
                        eye12 = this.eye;
                        eye12.y -= 3.0;
                    }
                }
            }
        }
        if (this.lastLookingBackward != Assets.checkBackFrames(this.hero.spr, 0)) {
            this.lastLookingBackward = !this.lastLookingBackward;
            if (this.lastLookingBackward) {
                this.setHeadBackward(ftime);
            } else {
                this.setHeadNormal(ftime);
            }
        }
        if (this.customBackSpr != null) {
            if (this.lastLookingBackward) {
                var customBackSpr2: HSprite;
                customBackSpr2 = this.customBackSpr;
                customBackSpr2.x = this.customHeadSpr.x;
                var customBackSpr3: HSprite;
                customBackSpr3 = this.customBackSpr;
                customBackSpr3.y = this.customHeadSpr.y;
                var customBackSpr4: HSprite;
                customBackSpr4 = this.customBackSpr;
                var backSign: Int = (this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1));
                customBackSpr4.scaleX = backSign * this.customBackInf.scale;
                var customBackSpr5: HSprite;
                customBackSpr5 = this.customBackSpr;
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
            this.lastHeadBehind = !this.lastHeadBehind;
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
        var c1: Int;
        var c0: Int;
        if (!this.cd._hasSetF(1023410176, 0.04 * this.cd.baseFps, false)) {
            switch (this.get_headMode()) {
                case None:
                case Normal, NormalNoEye:
                this.mainNormalFx();
                case EyeOnly:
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
        if (!this.cd._hasSetF(1029701632, 0.02 * this.cd.baseFps, false)) {
            var heroLastHeadPos: tool.FPoint = this.hero.lastHeadPos;
            if (heroLastHeadPos.x != 0.0 || heroLastHeadPos.y != 0.0) {
                switch (this.get_headMode()) {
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
                var heroLastHeadPos2: tool.FPoint;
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
            var value: Float = 0.1 * Math.cos(ftime * 0.4);
            this.eye.alpha = 0.9 + value;
        }
    }

    public function setHeadBehind(ftime: Float): Void {
        this.level.scroller.under(this.eye);
        this.level.scroller.under(this.headAddSb);
        this.level.scroller.under(this.headNormalSb);
        this.level.scroller.under(this.customHeadSpr);
        if (this.eye != null) {
            var value: Float = 0.1 * Math.cos(ftime * 0.4);
            this.eye.alpha = 0.9 + value;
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
            var value: Float = 0.06 * Math.cos(ftime * 0.4);
            this.eye.alpha = 0.06 + value;
        }
    }

    public function postUpdate(): Void {
        this.cd.update(pr.Game.ME.tmod);
        this.pool.update(pr.Game.ME.tmod * 0.5, null);
        if (this.hero != null) {
            this.headAddSb.alpha += (this.hero.spr.alpha - this.headAddSb.alpha) * 0.35;
            this.headNormalSb.alpha += ((Assets.checkBackFrames(this.hero.spr, 2) || this.hero.affects[48].length > 0 ? 0.0 : this.hero.spr.alpha) - this.headNormalSb.alpha) * 0.35;
            var hero: en.Hero = this.hero;
            var flag: Bool;
            if (hero._level != null && (hero._level == null ? null : hero._level.map) != null) {
                var groundMap: LevelMap = (hero._level == null ? null : hero._level.map);
                var groundX: Int = hero.cx;
                var groundY: Int = hero.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0)) {
                    if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                        var slopeMap: LevelMap = (hero._level == null ? null : hero._level.map);
                        var slopeX: Int = hero.cx;
                        var slopeY: Int = hero.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
            if (flag && this.isPlayingInitialAnim == true) {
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
        var rnd = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var pow: ((Float, Float) -> Float) = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd = Lib.irnd;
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
        var rtOwner = this;
        var p: HParticle = rtOwner.pool.alloc(rtOwner.headAddSb, fxSmallStar, rtOwner.eye.x - rtOwner.headAddSb.x, rtOwner.eye.y - rtOwner.headAddSb.y, (null:{var __alloc:Int;}), null);
        var rtMix = 1.0;
        var rtWhitevar79 = 16777215;
        var value: Float = (rtWhitevar79 >>> 16 : UInt);
        var value2: Float = value + ((((color >>> 16 : UInt))) - value) * rtMix;
        p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar98 = 16777215;
        var value3: Float = (rtWhitevar98 >>> 8 & 255 : UInt);
        var value4: Float = value3 + ((((color >>> 8 & 255 : UInt))) - value3) * rtMix;
        p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar117 = 16777215;
        var value5: Float = (rtWhitevar117 & 255 : UInt);
        var value6: Float = value5 + (((color & 255 : UInt)) - value5) * rtMix;
        p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
        p.scaleX = p.scaleY = 0.3;
        p.dr = 0.3;
        p.ds = 0.5;
        p.dsFrict = 0.8;
        p.scaleMul = 0.9;
        p.set_lifeS(1.0);
        p = rtOwner.pool.alloc(rtOwner.headAddSb, fxSmallStar, rtOwner.eye.x - rtOwner.headAddSb.x, rtOwner.eye.y - rtOwner.headAddSb.y, (null:{var __alloc:Int;}), null);
        var rtMix = 1.0;
        var rtWhitevar159 = 16777215;
        var value7: Float = (rtWhitevar159 >>> 16 : UInt);
        var value8: Float = value7 + ((((color >>> 16 : UInt))) - value7) * rtMix;
        p.r = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar180 = 16777215;
        var value9: Float = (rtWhitevar180 >>> 8 & 255 : UInt);
        var value10: Float = value9 + ((((color >>> 8 & 255 : UInt))) - value9) * rtMix;
        p.g = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
        var rtWhitevar201 = 16777215;
        var value11: Float = (rtWhitevar201 & 255 : UInt);
        var value12: Float = value11 + (((color & 255 : UInt)) - value11) * rtMix;
        p.b = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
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
        var pool: ParticlePool = this.pool;
        var busyList_DontKillEarly: HParticleList = pool.busyList_DontKillEarly;
        while (!busyList_DontKillEarly.isEmpty()) {
            var p2: HParticle = busyList_DontKillEarly.first().p;
            if (p2.onKill != null) {
                p2.onKill();
            }
            p2.reset(null, null);
            p2.visible = false;
            pool.free(p2);
        }
        var busyList_Killable: HParticleList = pool.busyList_Killable;
        while (!busyList_Killable.isEmpty()) {
            var p3: HParticle = busyList_Killable.first().p;
            if (p3.onKill != null) {
                p3.onKill();
            }
            p3.reset(null, null);
            p3.visible = false;
            pool.free(p3);
        }
    }

    public function customHeadFx(): Void {
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            customHeadInfoCache = (this.forcedCustomHead == null ? this._customHeadInfoCache : this.forcedCustomHead);
        }
        if (customHeadInfoCache == null) {
            return;
        }
        var i: Int = 0;
        var customHeadInfoCache2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache2 = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            customHeadInfoCache2 = (this.forcedCustomHead == null ? this._customHeadInfoCache : this.forcedCustomHead);
        }
        var effects = customHeadInfoCache2.particleEffects;
        for (particleEffect in effects) {
            if (particleEffect.fxFlags & 1 << (3 : Int) != 0 && (this.eye == null || !this.eye.visible)) {
                continue;
            }
            var homuncSkill: tool.mainSkills.Homunculus = (cast this.hero.mainSkillsManager.getMainSkill(tool.mainSkills.Homunculus) : tool.mainSkills.Homunculus);
            if (particleEffect.fxFlags & 1 << (4 : Int) != 0 && homuncSkill != null && homuncSkill.isEnabled() && !homuncSkill.canUse()) {
                continue;
            }
            var cd2: tool.Cooldown = this.cd;
            var n: Int = 1025507328 | (i & 2097151);
            var frames: Float = particleEffect.tickRate * this.cd.baseFps;
            var flag: Bool;
            if (cd2.fastCheck.exists(n)) {
                flag = true;
            } else {
                cd2._setF(n, frames, false);
                flag = false;
            }
            if (!flag) {
                var sb: HSpriteBatch = (particleEffect.blendMode == 1 ? this.headAddSb : this.headNormalSb);
                for (j in 0...(this.isMoving ? particleEffect.movingCount : particleEffect.staticCount)) {
                    var dirMul: Int = (particleEffect.fxFlags & 1 << (0 : Int) != 0 ? (this.forcedPos != null ? 1 : this.hero.dir * (Assets.checkBackFrames(this.hero.spr, 1) ? -1 : 1)) : 1);
                    var p: HParticle = this.level.fx.generateParticleFromConf(((cast particleEffect : Data.CustomHead_particleEffects).particleConf), this.pool, sb, 0.0, 0.0, dirMul, this.hero.spr.alpha);
                    if (particleEffect.fxFlags & 1 << (2 : Int) != 0) {
                        var headBlack: Int = this.headBlack;
                        {
                        var ratio: Float = 1.0;
                        var rBase: Float = (cast(16777215, UInt)) >>> 16;
                        var r: Float = rBase + ((cast(headBlack, UInt) >>> 16) - rBase) * ratio;
                        p.r = Std.int((r > 0.0 ? r + 0.5 : (r < 0.0 ? r - 0.5 : 0.0))) / 255.0;
                        var gBase: Float = (cast(16777215, UInt)) >>> 8 & 255;
                        var g: Float = gBase + ((cast(headBlack, UInt) >>> 8 & 255) - gBase) * ratio;
                        p.g = Std.int((g > 0.0 ? g + 0.5 : (g < 0.0 ? g - 0.5 : 0.0))) / 255.0;
                        var bBase: Float = (cast(16777215, UInt)) & 255;
                        var b: Float = bBase + ((cast(headBlack, UInt) & 255) - bBase) * ratio;
                        p.b = Std.int((b > 0.0 ? b + 0.5 : (b < 0.0 ? b - 0.5 : 0.0))) / 255.0;
                        }
                    }
                    if (particleEffect.fxFlags & 1 << (1 : Int) != 0) {
                        p.onUpdate = this._headPartUpdate;
                    }
                    if (particleEffect.fxFlags & 1 << (5 : Int) != 0) {
                        if (particleEffect.particleConf == "BaseHeadEyeCore") {
                            p.x += this.eyeDir * 4.0;
                            if (this.isMoving) {
                                var a: Float = p.maxAlpha * 0.75;
                                if (a < p.a) {
                                    p.a = a;
                                }
                                p.maxAlpha = a;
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

    public function mainFireFx(color: Int, color0: Int): Void {
        var self = this;
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                customHeadInfoCache = this._customHeadInfoCache;
            } else {
                customHeadInfoCache = this.forcedCustomHead;
            }
        }
        var flag: Bool;
        if (customHeadInfoCache != null) {
            var customHeadInfoCache2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                customHeadInfoCache2 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    customHeadInfoCache2 = this._customHeadInfoCache;
                } else {
                    customHeadInfoCache2 = this.forcedCustomHead;
                }
            }
            flag = customHeadInfoCache2.item != "BaseFlame";
        } else {
            flag = false;
        }
        if (flag) {
            this.customHeadFx();
            return;
        }
        if (!this.cd._hasSetF(1027604480, 0.2 * this.cd.baseFps, false)) {
            FlashLight.create(this.level, this.hero.get_headX(), this.hero.get_headY(), color0, 72.0, 0.3, 0.2 + Math.random() * 0.14999999999999997, null);
        }
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var rtParticlePow = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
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
        var p: HParticle = self.pool.alloc(self.headAddSb, fxDirt, ((self.forcedPos != null ? 1 : self.hero.dir * (Assets.checkBackFrames(self.hero.spr, 1) ? -1 : 1))) * rnd(0.0, 3.0), rnd(1.0, 3.0, true), (null : { var __alloc: Int; }), null);
        var rtChannelWeight83: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        p.r = libs.MLib.round(value + (((color >>> 16) : UInt) - value) * rtChannelWeight83) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        p.g = libs.MLib.round(value2 + (((color >>> 8 & 255) : UInt) - value2) * rtChannelWeight83) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        p.b = libs.MLib.round(value3 + (((color & 255) : UInt) - value3) * rtChannelWeight83) / 255.0;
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
        p = self.pool.alloc(self.headAddSb, fxDirt, ((self.forcedPos != null ? 1 : self.hero.dir * (Assets.checkBackFrames(self.hero.spr, 1) ? -1 : 1))) * rnd(0.0, 3.0), rnd(1.0, 3.0, true), (null : { var __alloc: Int; }), null);
        var rtChannelWeight107: Float = 1.0;
        var value4: Float = (((16777215 : UInt) >>> 16) : UInt);
        p.r = libs.MLib.round(value4 + (((color >>> 16) : UInt) - value4) * rtChannelWeight107) / 255.0;
        var value5: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        p.g = libs.MLib.round(value5 + (((color >>> 8 & 255) : UInt) - value5) * rtChannelWeight107) / 255.0;
        var value6: Float = (((16777215 : UInt) & 255) : UInt);
        p.b = libs.MLib.round(value6 + (((color & 255) : UInt) - value6) * rtChannelWeight107) / 255.0;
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
        p = self.pool.alloc(self.headAddSb, fxDirt, ((self.forcedPos != null ? 1 : self.hero.dir * (Assets.checkBackFrames(self.hero.spr, 1) ? -1 : 1))) * rnd(0.0, 3.0), rnd(1.0, 3.0, true), (null : { var __alloc: Int; }), null);
        var rtChannelWeight131: Float = 1.0;
        var value7: Float = (((16777215 : UInt) >>> 16) : UInt);
        p.r = libs.MLib.round(value7 + (((color >>> 16) : UInt) - value7) * rtChannelWeight131) / 255.0;
        var value8: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        p.g = libs.MLib.round(value8 + (((color >>> 8 & 255) : UInt) - value8) * rtChannelWeight131) / 255.0;
        var value9: Float = (((16777215 : UInt) & 255) : UInt);
        p.b = libs.MLib.round(value9 + (((color & 255) : UInt) - value9) * rtChannelWeight131) / 255.0;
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
        p = self.pool.alloc(self.headAddSb, fxDotWhite, rnd(0.0, 2.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
        var rtChannelWeight151: Float = 1.0;
        var value10: Float = (((16777215 : UInt) >>> 16) : UInt);
        p.r = libs.MLib.round(value10 + (((color0 >>> 16) : UInt) - value10) * rtChannelWeight151) / 255.0;
        var value11: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        p.g = libs.MLib.round(value11 + (((color0 >>> 8 & 255) : UInt) - value11) * rtChannelWeight151) / 255.0;
        var value12: Float = (((16777215 : UInt) & 255) : UInt);
        p.b = libs.MLib.round(value12 + (((color0 & 255) : UInt) - value12) * rtChannelWeight151) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        p.scaleX = p.scaleY = irnd(1, 2);
        var rnd2: Float = rnd(0.0, 0.4);
        var value13: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(value13) * rnd2;
        p.dy = -Math.sin(value13) * rnd2;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.05, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = self._headPartUpdate;
        p = self.pool.alloc(self.headAddSb, fxDotWhite, rnd(0.0, 2.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
        var rtChannelWeight176: Float = 1.0;
        var value14: Float = (((16777215 : UInt) >>> 16) : UInt);
        p.r = libs.MLib.round(value14 + (((color0 >>> 16) : UInt) - value14) * rtChannelWeight176) / 255.0;
        var value15: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        p.g = libs.MLib.round(value15 + (((color0 >>> 8 & 255) : UInt) - value15) * rtChannelWeight176) / 255.0;
        var value16: Float = (((16777215 : UInt) & 255) : UInt);
        p.b = libs.MLib.round(value16 + (((color0 & 255) : UInt) - value16) * rtChannelWeight176) / 255.0;
        p.setFadeS(rnd(0.5, 0.7), 0.1, 0.5);
        p.scaleX = p.scaleY = irnd(1, 2);
        var rnd3: Float = rnd(0.0, 0.4);
        var value17: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(value17) * rnd3;
        p.dy = -Math.sin(value17) * rnd3;
        p.gx = rnd(0.0, 0.1);
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.05, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = self._headPartUpdate;
    }

    public function mainElectricFx(color: Int, color0: Int): Void {
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                customHeadInfoCache = this._customHeadInfoCache;
            } else {
                customHeadInfoCache = this.forcedCustomHead;
            }
        }
        var flag: Bool;
        if (customHeadInfoCache != null) {
            var customHeadInfoCache2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                customHeadInfoCache2 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    customHeadInfoCache2 = this._customHeadInfoCache;
                } else {
                    customHeadInfoCache2 = this.forcedCustomHead;
                }
            }
            flag = customHeadInfoCache2.item != "BaseFlame";
        } else {
            flag = false;
        }
        if (flag) {
            this.customHeadFx();
            return;
        }
        if (!this.cd._hasSetF(1027604480, 0.2 * this.cd.baseFps, false)) {
            FlashLight.create(this.level, this.hero.get_headX(), this.hero.get_headY(), color0, 72.0, 0.3, 0.2 + Math.random() * 0.14999999999999997, null);
        }
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var rtParticlePow = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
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
        var self: tool.HeroHead = this;
        var p: HParticle = self.pool.alloc(self.headAddSb, fxLightning, (self.forcedPos != null ? 1 : self.hero.dir * (Assets.checkBackFrames(self.hero.spr, 1) ? -1 : 1)) * rnd(1.0, 3.0), rnd(1.0, 3.0, true), (null : { var __alloc: Int; }), null);
        p.colorize(color);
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
        p = self.pool.alloc(self.headAddSb, fxLightning, rnd(0.0, 1.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
        p.colorize(color0);
        p.setFadeS(rnd(0.3, 0.5), 0.1, 0.5);
        p.scaleX = rnd(0.5, 1.0, true);
        p.scaleY = rnd(0.75, 1.0, true);
        var rnd2: Float = rnd(0.0, 0.4);
        var value: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(value) * rnd2;
        p.dy = -Math.sin(value) * rnd2;
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.1, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
        p = self.pool.alloc(self.headAddSb, fxLightning, rnd(0.0, 1.0, true), -rnd(0.0, 2.0), (null : { var __alloc: Int; }), null);
        p.colorize(color0);
        p.setFadeS(rnd(0.3, 0.5), 0.1, 0.5);
        p.scaleX = rnd(0.5, 1.0, true);
        p.scaleY = rnd(0.75, 1.0, true);
        var rnd3: Float = rnd(0.0, 0.4);
        var value2: Float = Math.atan2(0.0 - p.y, 0.0 - p.x);
        p.dx = -Math.cos(value2) * rnd3;
        p.dy = -Math.sin(value2) * rnd3;
        p.gy = -rnd(0.2, 0.26);
        p.frictX = p.frictY = 0.9;
        p.rotation = -1.57 + rnd(0.0, 0.1, true);
        p.alphaFlicker = 0.4;
        p.scaleMul = 0.92;
        p.set_lifeS(rnd(0.4, 0.6));
        p.onUpdate = this._headPartUpdate;
    }

    public function tailEyeFx(color: Int): Void {
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        var customHeadInfoCache2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        var wrap: ((Float, Float, Float) -> Float);
        var sqrt: ((Float) -> Float);
        var sin: ((Float) -> Float);
        var signMod: ((Float, Float) -> Float);
        var sign: ((Float) -> Int);
        var round: ((Float) -> Int);
        var rnd: ((Float, Float, ?Bool) -> Float);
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
        var irnd: ((Int, Int, ?Bool) -> Int);
        var int: ((Int) -> Int);
        var imin: ((Int, Int) -> Int);
        var floor: ((Float) -> Int);
        var distGx: ((Float, Float, Float, Float) -> Float);
        var distBetween: ((Float, Float, Float, Float) -> Float);
        var dist: ((Float, Float) -> Float);
        var deg: ((Float) -> Float);
        var cos: ((Float) -> Float);
        var clamp: ((Float, Float, Float) -> Float);
        var ceil: ((Float) -> Int);
        var brightnessInt: ((Int, Float) -> Int);
        var atan2: ((Float, Float) -> Float);
        var abs: ((Float) -> Float);
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                customHeadInfoCache = this._customHeadInfoCache;
            } else {
                customHeadInfoCache = this.forcedCustomHead;
            }
        }
        var eyeShine: Bool;
        if (customHeadInfoCache != null) {
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                customHeadInfoCache2 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    customHeadInfoCache2 = this._customHeadInfoCache;
                } else {
                    customHeadInfoCache2 = this.forcedCustomHead;
                }
            }
            eyeShine = customHeadInfoCache2.item != "BaseFlame";
        } else {
            eyeShine = false;
        }
        if (eyeShine) {
            return;
        }
        var lhp: tool.FPoint;
        if (this.forcedPos != null) {
            lhp = this.forcedPos;
        } else {
            lhp = this.hero.lastHeadPos;
        }
        var fxLineWhite: tool.FxTileCache.FxTile;
        var fx: Float;
        var fy: Float;
        var tx: Float;
        var ty: Float;
        var c: Int;
        var fxClass: Fx;
        var PIHALF: Float;
        var PI2: Float;
        var PI: Float;
        var GRID: Int;
        var d: Float;
        var ang: Float;
        var p: HParticle;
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
            var rpPower = Math.pow;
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
            eyeShine = this.hero.eyeShine;
            c = (eyeShine ? 16760576 : 15073280);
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
                p = fxClass.allocMid(fxLineWhite, fx + (this : tool.HeroHead).eyeDir * 4.0, fy, (null : { var __alloc: Int; }));
                var pT: h2d.Tile = p.t;
                pT.dx = -Std.int(0.0 * pT.width);
                pT.dy = -Std.int(0.5 * pT.height);
                p.animXr = 0.0;
                p.animYr = 0.5;
                var rtChannelWeight169: Float = 1.0;
                var value: Float = (((16777215 : UInt) >>> 16) : UInt);
                var value2: Float = value + (((c >>> 16) : UInt) - value) * rtChannelWeight169;
                p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
                var value3: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                var value4: Float = value3 + (((c >>> 8 & 255) : UInt) - value3) * rtChannelWeight169;
                p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
                var value5: Float = (((16777215 : UInt) & 255) : UInt);
                var value6: Float = value5 + (((c & 255) : UInt) - value5) * rtChannelWeight169;
                p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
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
        var rpPower2 = Math.pow;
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
        var fxDotWhite2: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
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
        var fxDotWhite: tool.FxTileCache.FxTile = fxDotWhite2;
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
            var rtChannelWeight245: Float = 1.0;
            var value7: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value8: Float = value7 + (((color >>> 16) : UInt) - value7) * rtChannelWeight245;
            p.r = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
            var value9: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value10: Float = value9 + (((color >>> 8 & 255) : UInt) - value9) * rtChannelWeight245;
            p.g = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
            var value11: Float = (((16777215 : UInt) & 255) : UInt);
            var value12: Float = value11 + (((color & 255) : UInt) - value11) * rtChannelWeight245;
            p.b = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
            p.rotation = ang;
            p.setFadeS(0.6 * (this : tool.HeroHead).hero.spr.alpha, 0.0, 0.3);
            p.scaleX = 1.5 * d / p.t.width;
            p.scaleY = 1.5;
            p.scaleYMul = 0.95;
            p.set_lifeS(0.0);
        }
        var n: Int = 1 + ceil(d * 0.1);
        for (i in 0...n) {
            var d1: Float = d * i / n;
            p = fxClass.allocBgNormal(fxDotWhite, fx + cos(ang) * d1 + rnd(0.0, 2.0, true), fy + sin(ang) * d1 - 3.0 + rnd(0.0, 2.0, true), (null : { var __alloc: Int; }));
            var rtChannelWeight272: Float = 1.0;
            var value13: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value14: Float = (((c >>> 16) : UInt) - value13) * rtChannelWeight272;
            var value15: Float = value13 + value14;
            p.r = Std.int((value15 > 0.0 ? value15 + 0.5 : (value15 < 0.0 ? value15 - 0.5 : 0.0))) / 255.0;
            var value16: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value17: Float = value16 + (((c >>> 8 & 255) : UInt) - value16) * rtChannelWeight272;
            p.g = Std.int((value17 > 0.0 ? value17 + 0.5 : (value17 < 0.0 ? value17 - 0.5 : 0.0))) / 255.0;
            var value18: Float = (((16777215 : UInt) & 255) : UInt);
            var value19: Float = (((c & 255) : UInt) - value18) * rtChannelWeight272;
            var value20: Float = value18 + value19;
            p.b = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) / 255.0;
            var value21: Float = min(3.0, d1 * 0.7);
            p.moveAng(ang, value21);
            p.gy = -rnd(0.05, 0.08);
            var rnd2: Float = rnd(0.3, 0.7);
            var heroSpr: HSprite = heroHead.hero.spr;
            var alpha: Float = heroSpr.alpha;
            p.a = rnd2 * alpha;
            p.scaleX = p.scaleY = rnd(1.5, 2.5);
            p.dr = rnd(0.0, 0.1, true);
            p.frictX = p.frictY = 0.97;
            p.rotation = rnd(0.0, 6.28);
            p.scaleMul = 0.98;
            p.set_lifeS(rnd(0.01, 0.05));
        }
    }

    public function tailNoEyeFx(color: Int): Void {
        var customHeadInfoCache: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
        if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
            customHeadInfoCache = null;
        } else {
            if (this._customHeadInfoCache == null) {
                this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
            }
            if (this.forcedCustomHead == null) {
                customHeadInfoCache = this._customHeadInfoCache;
            } else {
                customHeadInfoCache = this.forcedCustomHead;
            }
        }
        var flag: Bool;
        if (customHeadInfoCache != null) {
            var customHeadInfoCache2: { var atlas: String; var glowData: Array<DynElem>; var item: String; var particleEffects: Array<Rows.CustomHeadParticleEffectsRow>; var properties: Array<{ var alwaysShow: Bool; var anims: Array<DynElem>; var baseSpr: String; @:optional var colorDark: Null<Int>; @:optional var colorLight: Null<Int>; var offsetX: Int; var offsetY: Int; var part: Int; var scale: Float; var showBack: Bool; }>; };
            if (Main.ME.user.heroHeadSkin == null && this.forcedCustomHead == null) {
                customHeadInfoCache2 = null;
            } else {
                if (this._customHeadInfoCache == null) {
                    this._customHeadInfoCache = Main.ME.user.getHeroHeadSkinInfos();
                }
                if (this.forcedCustomHead == null) {
                    customHeadInfoCache2 = this._customHeadInfoCache;
                } else {
                    customHeadInfoCache2 = this.forcedCustomHead;
                }
            }
            flag = customHeadInfoCache2.item != "BaseFlame";
        } else {
            flag = false;
        }
        if (flag) {
            return;
        }
        var lhp: tool.FPoint = (this.forcedPos != null ? this.forcedPos : this.hero.lastHeadPos);
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var rtParticlePow = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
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
        var fxDotWhite2: tool.FxTileCache.FxTile = assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)];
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
        var fxDotWhite: tool.FxTileCache.FxTile = fxDotWhite2;
        var fx: Float = lhpX;
        var fy: Float = lhpY;
        var c: Int = color;
        var fxClass: Fx = fx2;
        var d: Float = sqrt((fx - tx) * (fx - tx) + (fy - ty) * (fy - ty));
        var ang: Float = atan2(ty - fy, tx - fx);
        if (d >= 1.0) {
            var p: HParticle = fx2.allocBgNormal(fxLineWhite, lhpX, lhpY - 3.0, (null : { var __alloc: Int; }));
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.0 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            var rtChannelWeight97: Float = 1.0;
            var value: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value2: Float = value + (((color >>> 16) : UInt) - value) * rtChannelWeight97;
            p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
            var value3: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value4: Float = value3 + (((color >>> 8 & 255) : UInt) - value3) * rtChannelWeight97;
            p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
            var value5: Float = (((16777215 : UInt) & 255) : UInt);
            var value6: Float = value5 + (((color & 255) : UInt) - value5) * rtChannelWeight97;
            p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
            p.rotation = ang;
            p.setFadeS(0.6 * heroHead.hero.spr.alpha, 0.0, 0.3);
            p.scaleX = 1.5 * d / p.t.width;
            p.scaleY = 1.5;
            p.scaleYMul = 0.95;
            p.set_lifeS(0.0);
        }
        var n: Int = 1 + ceil(d * 0.1);
        for (i in 0...n) {
            var di: Float = d * i / n;
            var rtParticleValue: HParticle = fxClass.allocBgNormal(fxDotWhite, fx + cos(ang) * di + rnd(0.0, 2.0, true), fy + sin(ang) * di - 3.0 + rnd(0.0, 2.0, true), (null : { var __alloc: Int; }));
            var rtChannelWeight117: Float = 1.0;
            var value7: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value8: Float = (((c >>> 16) : UInt) - value7) * rtChannelWeight117;
            var value9: Float = value7 + value8;
            rtParticleValue.r = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
            var value10: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value11: Float = value10 + (((c >>> 8 & 255) : UInt) - value10) * rtChannelWeight117;
            rtParticleValue.g = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
            var value12: Float = (((16777215 : UInt) & 255) : UInt);
            var value13: Float = (((c & 255) : UInt) - value12) * rtChannelWeight117;
            var value14: Float = value12 + value13;
            rtParticleValue.b = Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) / 255.0;
            var value15: Float = min(3.0, di * 0.7);
            rtParticleValue.moveAng(ang, value15);
            rtParticleValue.gy = -rnd(0.05, 0.08);
            var rnd2: Float = rnd(0.3, 0.7);
            var heroSpr: HSprite;
            heroSpr = heroHead.hero.spr;
            var alpha: Float;
            alpha = heroSpr.alpha;
            rtParticleValue.a = rnd2 * heroSpr.alpha;
            rtParticleValue.scaleX = rtParticleValue.scaleY = rnd(1.5, 2.5);
            rtParticleValue.dr = rnd(0.0, 0.1, true);
            rtParticleValue.frictX = rtParticleValue.frictY = 0.97;
            rtParticleValue.rotation = rnd(0.0, 6.28);
            rtParticleValue.scaleMul = 0.98;
            rtParticleValue.set_lifeS(rnd(0.01, 0.05));
        }
    }
}
