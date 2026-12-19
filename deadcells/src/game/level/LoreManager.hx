// This file has been completely decompiled.
package level;

import level.ItemGen;
import level.LevelDisp;
import level.LevelMap;
import level.LoreEvent;
import level.Room;
import level.RoomLoot;
import level.disp.Cliff;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.Emitter;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Color;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.LightedLayers;
import light.PointLight;
import shader.GlowKey;

enum __ClosureCtx_18120 {
    Ctx(arg0: Float, arg1: Float, arg2: LoreManager);
}

enum __ClosureCtx_18122 {
    Ctx(arg0: Emitter, arg1: LoreManager, arg2: Int, arg3: Int, arg4: Null<Float>, arg5: Null<Float>);
}

enum __ClosureCtx_18144 {
    Ctx(arg0: en.Hero, arg1: Null<Int>, arg2: LoreManager);
}

enum __ClosureCtx_18168 {
    Ctx(arg0: en.Hero, arg1: LoreManager);
}

class LoreManager implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(LoreManager);

    public var sprites: Array<HSprite>;
    public var emitters: Array<Emitter>;
    public var lights: Array<PointLight>;
    public var _dataCache: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; };
    public var cd: tool.Cooldown;
    public var r: Room;
    public var level: pr.Level;
    public var allEvents: haxe.ds.StringMap<Array<Dynamic>>;
    public var blinkers: Array<tool.FPoint>;
    public var pulsing: Array<HSprite>;
    public var visible: Bool;
    public var lastCuveMaster: HSprite;
    public var hero: en.Hero;
    public var gc: GameCinematic;
    public var oldDebug: Bool;
    public var __uid: Int;

    public function new(l: pr.Level, r: Room) {
        var var19: Int = hxbit.Serializer.SEQ << 24;
        this.__uid = var19 | (++hxbit.Serializer.UID);
        this.oldDebug = false;
        this.lastCuveMaster = null;
        this.r = r;
        this.level = l;
        this.level.loreManagers.push(this);
        this.allEvents = new haxe.ds.StringMap<Array<Dynamic>>();
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        this.set_visible(false);
        if (Main.GAME_VERSION < 8) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.init();
    }

    public function get_game(): pr.Game {
        return pr.Game.ME;
    }

    public function get_ftime(): Float {
        return pr.Game.ME.ftime;
    }

    public inline function get_lMap(): LevelMap {
        return this.level.map;
    }

    public inline function get_viewport(): Viewport {
        return this.level.viewport;
    }

    public inline function get_fx(): Fx {
        return this.level.fx;
    }

    public function initGfx(): Void {
        var rFlags: hxbit.EnumFlagsProxy.EnumFlagsData;
        var value2: Int;
        var x: Float;
        var y: Float;
        var fx2: Fx;
        var eInfId: String;
        var var94: Int;
        var var29: String;
        var var95: String;
        var e: Emitter;
        var emitters2: Array<Emitter>;
        var var30: (Void -> Bool);
        var eInfId2: String;
        var width1: Int;
        var height1: Int;
        var offsetX: Null<Float>;
        var offsetY: Null<Float>;
        var width: Null<Float>;
        var height: Null<Float>;
        this.sprites = ([] : Array<HSprite>);
        this.lights = ([] : Array<PointLight>);
        this.blinkers = ([] : Array<tool.FPoint>);
        this.emitters = ([] : Array<Emitter>);
        this.pulsing = ([] : Array<HSprite>);
        for (loreDeco in this.level.lDisp.customDecos) {
            if (loreDeco.room == this.r) {
                this.addLoreDecoSprite(loreDeco.sprite);
            }
        }
        var eid: Int = 0;
        for (eInf in this.get_data().fxEmitters) {
            rFlags = this.r.flags;
            value2 = rFlags.value;
            if (rFlags.value & 4 != 0) {
                x = (this.r.x + this.r.wid - eInf.cx) * 24.0;
            } else {
                x = (this.r.x + eInf.cx) * 24.0;
            }
            y = (this.r.y + eInf.cy) * 24.0;
            fx2 = this.get_fx();
            eInfId = eInf.id;
            var94 = eid;
            eid++;
            var29 = Std.string(var94);
            var95 = eInfId + var29;
            e = new Emitter(var95, 60);
            e.x = x;
            e.y = y;
            e.tickS = 0.06;
            e.padding = 100;
            emitters2 = cast fx2.emitters;
            fx2.emitters.push(e);
            var30 = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx2.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
            e.activeCond = var30;
            eInfId2 = eInf.id;
            switch (eInfId2) {
                case "candle":
                    e.onUpdate = (function(): Void { __anon_32460(x, y, this); });
                case "cuveBubble":
                    width1 = 65;
                    height1 = 104;
                    if (this.r.flags.value & 4 != 0) {
                        offsetX = -cast(eInf.wid, Float) - width1;
                    } else {
                        offsetX = eInf.wid;
                    }
                    offsetY = eInf.hei;
                    e.onUpdate = (function(): Void { __anon_32461(e, this, width1, height1, offsetX, offsetY); });
                case "fire":
                    e.onUpdate = (function(): Void { __anon_32462(x, y, this); });
                case "flies":
                    e.onUpdate = () -> {
        var var33: Float;
        var fx: Fx = this.get_fx();
        var var5: Float = (eInf.wid == null ? 20.0 : cast(eInf.wid, Float) * 0.5 * 24.0);
        var var30: Float = e.x + Math.random() * var5 * (Std.random(2) * 2 - 1);
        if (eInf.hei == null) {
            var33 = 20.0;
        } else {
            var33 = cast(eInf.hei, Float) * 0.5 * 24.0;
        }
        fx.flies(var30, e.y + Math.random() * var33 * (Std.random(2) * 2 - 1), null, null);
        return;
    };
                case "hollowKnightFireflies":
                    e.onUpdate = () -> {
        var var33: Float;
        var fx: Fx = this.get_fx();
        var var5: Float = (eInf.wid == null ? 20.0 : cast(eInf.wid, Float) * 0.5 * 24.0);
        var var30: Float = e.x + Math.random() * var5 * (Std.random(2) * 2 - 1);
        if (eInf.hei == null) {
            var33 = 20.0;
        } else {
            var33 = cast(eInf.hei, Float) * 0.5 * 24.0;
        }
        fx.hollowKnightFireflies(var30, e.y + Math.random() * var33 * (Std.random(2) * 2 - 1), null, null);
        return;
    };
                case "hollowKnightSoulBubbles":
                    width = eInf.wid;
                    height = eInf.hei;
                    e.onUpdate = () -> {
        var emitters2: Bool;
        var cd2: Cooldown = e.cd;
        var cd3: Cooldown = e.cd;
        var var35: Float = (0.3 + Math.random() * 0.5) * cd3.baseFps;
        if (cd2.fastCheck.exists(239075328)) {
            emitters2 = true;
        } else {
            cd2._setCd(239075328, var35, false, null);
            emitters2 = false;
        }
        if (!emitters2) {
            var var72: Float = cast(eInf.wid, Float) * 24.0;
            var offsetX: Float = Math.random() * var72;
            var var77: Float = cast(eInf.hei, Float) * 24.0;
            var offsetY: Float = Math.random() * var77;
            this.get_fx().hollowKnightSoulBubbles(e.x + offsetX, e.y - offsetY);
        }
        return;
    };
                case "riskOfRainTPDots":
                    e.tickS = 0.15;
                    e.onUpdate = () -> this.get_fx().riskOfRainTPDots(e.x, e.y);
                case "smoke":
                    e.onUpdate = () -> {
        var var34: Float;
        var fx: Fx = this.get_fx();
        var var5: Float = (eInf.wid == null ? 40.0 : cast(eInf.wid, Float) * 0.5 * 24.0);
        var var31: Float = e.x + Math.random() * var5 * (Std.random(2) * 2 - 1);
        if (eInf.hei == null) {
            var34 = 20.0;
        } else {
            var34 = cast(eInf.hei, Float) * 0.5 * 24.0;
        }
        fx.smellSmokeXY(var31, e.y + Math.random() * var34 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
        return;
    };
            }
            this.emitters.push(e);
        }
        for (sInf in this.get_data().sprites) {
            this.attachSprite(sInf);
        }
    }

    public function isCliffCuve(sInf: { var blendMode: Int; var cx: Float; var cy: Float; var depth: Int; @:optional var flags: Null<Int>; @:optional var frame: Null<Int>; @:optional var layerConf: String; @:optional var light: String; var offsetX: Float; var offsetY: Float; @:optional var spriteId: String; }): Bool {
        if (!StringTools.startsWith(sInf.spriteId, "cliffLR5RoofCuve") && !StringTools.startsWith(sInf.spriteId, "cliffLR5WallCuve")) {
            return StringTools.startsWith(sInf.spriteId, "cliffLR2Cuve");
        }
        return true;
    }

    public function isCliffCuveMaster(sInf: { var blendMode: Int; var cx: Float; var cy: Float; var depth: Int; @:optional var flags: Null<Int>; @:optional var frame: Null<Int>; @:optional var layerConf: String; @:optional var light: String; var offsetX: Float; var offsetY: Float; @:optional var spriteId: String; }): Bool {
        if (this.isCliffCuve(sInf) && !StringTools.endsWith(sInf.spriteId, "_add")) {
            return !StringTools.endsWith(sInf.spriteId, "_alpha");
        }
        return false;
    }

    public function attachSprite(sInf: { var blendMode: Int; var cx: Float; var cy: Float; var depth: Int; @:optional var flags: Null<Int>; @:optional var frame: Null<Int>; @:optional var layerConf: String; @:optional var light: String; var offsetX: Float; var offsetY: Float; @:optional var spriteId: String; }): Bool {
        var var50: h2d.BlendMode = cast null;
        var var211: String;
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; };
        var normalMapTexture: h3d.mat.Texture;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var glow: GlowKey;
        var s: HSprite;
        var spriteBatch: HSpriteBatch = cast null;
        var fx: HSpriteBE;
        var var39: Float;
        var frameData2: FrameData;
        var var49: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var90: h2d.col.IPoint;
        var rawTileHeight: Float;
        var frameData3: FrameData;
        var realX2: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var427: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight2: Float;
        var glowShader: GlowKey;
        var frameData4: FrameData;
        var realWid4: Float;
        var realHei4: Float;
        var var581: h2d.col.IPoint;
        var var767: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var frame: Null<Int>;
        if (sInf.frame != null) {
            frame = sInf.frame;
        } else {
            frame = 0;
        }
        if ((Main.ME == null || Main.ME.options.noBlood != false) && cast(sInf.flags, Int) & 1 << 0 != 0) {
            return false;
        }
        var spriteIdElements: Array<String> = sInf.spriteId.split("/");
        var customAtlas: String;
        var spriteName: String;
        if (spriteIdElements.length >= 2) {
            customAtlas = spriteIdElements[0];
            spriteName = spriteIdElements[1];
        } else {
            customAtlas = null;
            spriteName = sInf.spriteId;
        }
        var atlas: SpriteLib;
        if (customAtlas != null) {
            atlas = Assets.lib.get("atlas/" + customAtlas + ".atlas");
        } else {
            atlas = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        }
        var var3: Int;
        var var13: Dynamic;
        var var126: Bool;
        if (atlas != null) {
            var3 = cast(frame, Int);
            var var125: Bool;
            if (spriteName != null && var3 >= 0 && atlas.groups.exists(spriteName)) {
                var13 = atlas.groups.get(spriteName);
                var125 = var3 < (var13 : LibGroup).frames.length;
            } else {
                var125 = false;
            }
            var126 = !var125;
        } else {
            var126 = true;
        }
        if (var126) {
            return false;
        }
        var e: HSprite = null;
        var var140: Bool;
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var140 = false;
        } else {
            var var137: String = "" + spriteName + "_noblood";
            var3 = cast(frame, Int);
            if (var137 != null && var3 >= 0 && atlas.groups.exists(var137)) {
                var13 = atlas.groups.get(var137);
                var var142: LibGroup;
                var142 = var13;
                var140 = var3 < var142.frames.length && var142.frames[var3] != null;
            } else {
                var140 = false;
            }
        }
        var var34: HSprite;
        if (var140) {
            var var146: Null<Int> = frame;
            if (frame == null) {
                var146 = 0;
            }
            var34 = new HSprite(atlas, "" + spriteName + "_noblood", var146);
            if (null != null) {
                null.addChild(var34);
            }
            var pivot2: SpritePivot = var34.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                var34.smooth = null;
            }
            e = var34;
        } else {
            var var153: Null<Int> = frame;
            if (frame == null) {
                var153 = 0;
            }
            var34 = new HSprite(atlas, spriteName, var153);
            if (null != null) {
                null.addChild(var34);
            }
            var pivot3: SpritePivot = var34.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                var34.smooth = null;
            }
            e = var34;
        }
        this.sprites.push(e);
        var var12: Int = sInf.depth;
        switch (var12) {
            case 0:
                if (sInf.layerConf == null) {
                    this.level.scroller.addChildAt(var34, Const.DP_ROOM_MAIN_BACK);
                } else {
                    var levelScroller: LightedLayers;
                    levelScroller = this.level.scroller;
                    var sInfLayerConf: String;
                    sInfLayerConf = sInf.layerConf;
                    switch (sInfLayerConf) {
                        case "BackgroundFar":
                            var12 = Const.DP_BACKGROUND;
                        case "BackgroundNear":
                            var12 = Const.DP_BACKGROUND;
                        case "MainAction":
                            var12 = Const.DP_ROOM_MAIN_BACK;
                        case "MainBack":
                            var12 = Const.DP_ROOM_BACK;
                        case "MainBackProps":
                            var12 = Const.DP_ROOM_BACK_DECO;
                        case "MainBackWalls":
                            var12 = Const.DP_ROOM_WALLS;
                        case "MainFrontWalls":
                            var12 = Const.DP_FOREGROUND;
                        case "MainFrontWallsFX":
                            var12 = Const.DP_FOREGROUND_FX;
                        case "MainProps":
                            var12 = Const.DP_ROOM_MAIN_BACK;
                    }
                    levelScroller.addChildAt(var34, var12);
                }
            case 1:
                this.level.scroller.addChildAt(var34, Const.DP_ROOM_BACK_DECO);
            case 2:
                this.level.scroller.addChildAt(var34, Const.DP_ROOM_MAIN_FX);
        }
        var12 = this.r.flags.value & 4;
        if (var12 != 0) {
            var34.posChanged = true;
            var12 = this.r.x + this.r.wid;
            var34.x = (var12 - sInf.cx) * 24.0;
            var34.posChanged = true;
            var34.scaleX = -1.0;
        } else {
            var34.posChanged = true;
            var12 = this.r.x;
            var34.x = (var12 + sInf.cx) * 24.0;
        }
        e.posChanged = true;
        e.y = (this.r.y + sInf.cy) * 24.0;
        var12 = sInf.blendMode;
        switch (var12) {
            case 0:
                var50 = h2d.BlendMode.None;
            case 1:
                var50 = h2d.BlendMode.Add;
            case 2:
                var50 = h2d.BlendMode.Alpha;
        }
        e.blendMode = var50;
        if (e.blendMode == h2d.BlendMode.None) {
            var levelLDisp: LevelDisp = this.level.lDisp;
            if (sInf.layerConf == null) {
                var211 = "MainAction";
            } else {
                var211 = sInf.layerConf;
            }
            levelLDisp.applyLayerConf(var34, var211);
            if (sInf.layerConf != null) {
                cfg = this.level.lDisp.getLayerConf(sInf.layerConf);
                if (cfg != null && cfg.lightType != 0 && atlas != null) {
                    normalMapTexture = atlas.getNormalMapFromSprite(var34);
                    if (normalMapTexture != null) {
                        var34.addOrUpdateNormalMapTexture(normalMapTexture);
                    }
                }
            }
        }
        if (sInf.light != null) {
            var l: PointLight = new PointLight(this.level.scroller);
            this.lights.push(l);
            this.level.scroller.addChildAt(l, Const.DP_ROOM_MAIN_FX);
            this.level.lDisp.applyLightConf(l, sInf.light);
            l.posChanged = true;
            l.x = var34.x + sInf.offsetX * 24.0 * var34.scaleX;
            l.posChanged = true;
            l.y = var34.y + sInf.offsetY * 24.0;
        }
        switch (spriteName) {
            case "archAdd":
                this.pulsing.push(var34);
            case "bodyStackBig", "bodyStackBig_noblood", "corpses":
                var var275: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var275[0] = cast { inner: 16744576, outer: 16711680, animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
                colorsData = cast hl.types.ArrayObj.alloc(var275);
                glow = new GlowKey(colorsData);
                (cast var34.addShader(glow) : GlowKey);
            case "candleLoreA":
                this.blinkers.push(new tool.FPoint(var34.x + 12.0 * var34.scaleX, var34.y + 12.0));
                var var281: Null<Int> = 999999;
                if (var281 == null) {
                    var281 = 99999;
                }
                s = new HSprite(atlas, "fxCandleLoreA");
                if (null != null) {
                    null.addChild(s);
                }
                var sPivot: SpritePivot = s.pivot;
                sPivot.centerFactorX = 0.0;
                sPivot.centerFactorY = 0.0;
                sPivot.usingFactor = true;
                sPivot.isUndefined = false;
                if (null != null) {
                    s.smooth = null;
                }
                s.get_anim().play("fxCandleLoreA", var281, null);
                s.get_anim().genSpeed = 0.25;
                this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN);
                s.blendMode = h2d.BlendMode.Add;
                s.posChanged = true;
                s.scaleX = e.scaleX;
                s.posChanged = true;
                s.x = e.x;
                s.posChanged = true;
                s.y = e.y;
                this.sprites.push(s);
            case "candleLoreB":
                this.blinkers.push(new tool.FPoint(var34.x + 12.0 * var34.scaleX, var34.y + 12.0));
                var var306: Null<Int> = 999999;
                if (var306 == null) {
                    var306 = 99999;
                }
                s = new HSprite(atlas, "fxCandleLoreB");
                if (null != null) {
                    null.addChild(s);
                }
                var sPivot2: SpritePivot = s.pivot;
                sPivot2.centerFactorX = 0.0;
                sPivot2.centerFactorY = 0.0;
                sPivot2.usingFactor = true;
                sPivot2.isUndefined = false;
                if (null != null) {
                    s.smooth = null;
                }
                s.get_anim().play("fxCandleLoreB", var306, null);
                s.get_anim().genSpeed = 0.25;
                this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN);
                s.blendMode = h2d.BlendMode.Add;
                s.posChanged = true;
                s.scaleX = e.scaleX;
                s.posChanged = true;
                s.x = e.x;
                s.posChanged = true;
                s.y = e.y;
                this.sprites.push(s);
            case "cliffLR5Alcove":
                spriteBatch = this.get_fx().bgAddSb;
                try {
                    spriteBatch = (cast this.level.lDisp : Cliff).sbAddWalls;
                } catch (var13:Dynamic) {
                }
                var fxLevelCandle: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelCandle);
                if (spriteBatch.tile.isDisposed() && fxLevelCandle.pages.length == 1) {
                    spriteBatch.tile.setTexture(fxLevelCandle.pages[0].innerTex);
                }
                fx = new HSpriteBE(spriteBatch, fxLevelCandle, "fxCliffAlcoveFlame/fxCliffAlcoveFlame", 0);
                var fxPivot: SpritePivot = fx.pivot;
                fxPivot.centerFactorX = 0.0;
                fxPivot.centerFactorY = 0.0;
                fxPivot.usingFactor = true;
                fxPivot.isUndefined = false;
                fx.updateTile();
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.play("fxCliffAlcoveFlame/fxCliffAlcoveFlame", 99999, null);
                var fxPivot2: SpritePivot = fx.pivot;
                fxPivot2.centerFactorX = 0.5;
                fxPivot2.centerFactorY = 1.0;
                fxPivot2.usingFactor = true;
                fxPivot2.isUndefined = false;
                fx.updateTile();
                var39 = var34.x;
                if (!var34.destroyed && var34.lib != null && var34.groupName != null && var34.frameData != null) {
                    frameData2 = var34.frameData;
                    var34.rawTile.setPosition(frameData2.x, frameData2.y);
                    var34.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var49 = frameData2.realX;
                    realY2 = frameData2.realY;
                    realWid2 = frameData2.realWid;
                    realHei2 = frameData2.realHei;
                    var90 = new h2d.col.IPoint();
                    if (!var34.pivot.isUndefined && !var34.pivot.usingFactor) {
                        var90.x = -Std.int(var34.pivot.coordX + var49);
                        var90.y = -Std.int(var34.pivot.coordY + realY2);
                    } else {
                        if (!var34.pivot.isUndefined && var34.pivot.usingFactor) {
                            var90.x = -Std.int(realWid2 * var34.pivot.centerFactorX + var49);
                            var90.y = -Std.int(realHei2 * var34.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var49 = var34.rawTile.width;
                    rawTileHeight = var34.rawTile.height;
                    var90 = new h2d.col.IPoint();
                    if (!var34.pivot.isUndefined && !var34.pivot.usingFactor) {
                        var90.x = -Std.int(var34.pivot.coordX);
                        var90.y = -Std.int(var34.pivot.coordY);
                    } else {
                        if (!var34.pivot.isUndefined && var34.pivot.usingFactor) {
                            var90.x = -Std.int(var49 * var34.pivot.centerFactorX);
                            var90.y = -Std.int(rawTileHeight * var34.pivot.centerFactorY);
                        }
                    }
                }
                var34.rawTile.dx = var90.x;
                var34.rawTile.dy = var90.y;
                var49 = var39 + var34.rawTile.width * (this.r.flags.value & 4 != 0 ? -0.5 : 0.5);
                var y2: Float = var34.y;
                if (!var34.destroyed && var34.lib != null && var34.groupName != null && var34.frameData != null) {
                    frameData3 = var34.frameData;
                    var34.rawTile.setPosition(frameData3.x, frameData3.y);
                    var34.rawTile.setSize(frameData3.wid, frameData3.hei);
                    realX2 = frameData3.realX;
                    realY3 = frameData3.realY;
                    realWid3 = frameData3.realWid;
                    realHei3 = frameData3.realHei;
                    var427 = new h2d.col.IPoint();
                    if (!var34.pivot.isUndefined && !var34.pivot.usingFactor) {
                        var427.x = -Std.int(var34.pivot.coordX + realX2);
                        var427.y = -Std.int(var34.pivot.coordY + realY3);
                    } else {
                        if (!var34.pivot.isUndefined && var34.pivot.usingFactor) {
                            var427.x = -Std.int(realWid3 * var34.pivot.centerFactorX + realX2);
                            var427.y = -Std.int(realHei3 * var34.pivot.centerFactorY + realY3);
                        }
                    }
                } else {
                    rawTileWidth = var34.rawTile.width;
                    rawTileHeight2 = var34.rawTile.height;
                    var427 = new h2d.col.IPoint();
                    if (!var34.pivot.isUndefined && !var34.pivot.usingFactor) {
                        var427.x = -Std.int(var34.pivot.coordX);
                        var427.y = -Std.int(var34.pivot.coordY);
                    } else {
                        if (!var34.pivot.isUndefined && var34.pivot.usingFactor) {
                            var427.x = -Std.int(rawTileWidth * var34.pivot.centerFactorX);
                            var427.y = -Std.int(rawTileHeight2 * var34.pivot.centerFactorY);
                        }
                    }
                }
                var34.rawTile.dx = var427.x;
                var34.rawTile.dy = var427.y;
                fx.x = var49;
                fx.y = y2 + var34.rawTile.height;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var var484: AnimManager = fx._animManager;
                if (!var484.destroyed && var484.stack.length > 0) {
                    var484.stack[var484.stack.length - 1].speed = 0.5;
                }
            case "drunkHurler":
                var var494: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var494[0] = cast { inner: 16711849, outer: 16737536 };
                colorsData = cast hl.types.ArrayObj.alloc(var494);
                glowShader = new GlowKey(colorsData);
                (cast var34.addShader(glowShader) : GlowKey);
            case "flyingSwordCandles":
                spriteBatch = this.get_fx().bgAddSb;
                var assetsFx: SpriteLib = Assets.fx;
                if (spriteBatch.tile.isDisposed() && assetsFx.pages.length == 1) {
                    spriteBatch.tile.setTexture(assetsFx.pages[0].innerTex);
                }
                fx = new HSpriteBE(spriteBatch, assetsFx, "fxSwordLoreRoomCandles/fxFlyingSwordCandles", 0);
                var fxPivot3: SpritePivot = fx.pivot;
                fxPivot3.centerFactorX = 0.0;
                fxPivot3.centerFactorY = 0.0;
                fxPivot3.usingFactor = true;
                fxPivot3.isUndefined = false;
                fx.updateTile();
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                fx._animManager.play("fxSwordLoreRoomCandles/fxFlyingSwordCandles", 99999, null);
                if (this.r.flags.value & 4 != 0) {
                    fx.scaleX = -1.0;
                }
                fx.x = var34.x;
                fx.y = var34.y;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var var546: AnimManager = fx._animManager;
                if (!var546.destroyed && var546.stack.length > 0) {
                    var546.stack[var546.stack.length - 1].speed = 0.25;
                }
                var offset: Int = 0;
                if (this.r.flags.value & 4 != 0) {
                    if (!var34.destroyed && var34.lib != null && var34.groupName != null && var34.frameData != null) {
                        frameData4 = var34.frameData;
                        var34.rawTile.setPosition(frameData4.x, frameData4.y);
                        var34.rawTile.setSize(frameData4.wid, frameData4.hei);
                        var39 = frameData4.realX;
                        var49 = frameData4.realY;
                        realWid4 = frameData4.realWid;
                        realHei4 = frameData4.realHei;
                        var581 = new h2d.col.IPoint();
                        if (!var34.pivot.isUndefined && !var34.pivot.usingFactor) {
                            var581.x = -Std.int(var34.pivot.coordX + var39);
                            var581.y = -Std.int(var34.pivot.coordY + var49);
                        } else {
                            if (!var34.pivot.isUndefined && var34.pivot.usingFactor) {
                                var581.x = -Std.int(realWid4 * var34.pivot.centerFactorX + var39);
                                var581.y = -Std.int(realHei4 * var34.pivot.centerFactorY + var49);
                            }
                        }
                    } else {
                        var39 = var34.rawTile.width;
                        var49 = var34.rawTile.height;
                        var581 = new h2d.col.IPoint();
                        if (!var34.pivot.isUndefined && !var34.pivot.usingFactor) {
                            var581.x = -Std.int(var34.pivot.coordX);
                            var581.y = -Std.int(var34.pivot.coordY);
                        } else {
                            if (!var34.pivot.isUndefined && var34.pivot.usingFactor) {
                                var581.x = -Std.int(var39 * var34.pivot.centerFactorX);
                                var581.y = -Std.int(var49 * var34.pivot.centerFactorY);
                            }
                        }
                    }
                    var34.rawTile.dx = var581.x;
                    var34.rawTile.dy = var581.y;
                    offset = -var34.rawTile.width;
                }
                this.level.lDisp.addDecoLight(var34.x + 24.0 + offset, var34.y + 24.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 168.0 + offset, var34.y + 24.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 288.0 + offset, var34.y + 24.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 24.0 + offset, var34.y + 72.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 168.0 + offset, var34.y + 72.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 288.0 + offset, var34.y + 72.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 24.0 + offset, var34.y + 120.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 168.0 + offset, var34.y + 120.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 288.0 + offset, var34.y + 120.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 24.0 + offset, var34.y + 192.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(var34.x + 288.0 + offset, var34.y + 192.0, "TumulusCandle");
            case "flyingSwordColoneD", "flyingSwordColoneG":
                var var716: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var716[0] = cast { inner: cast(this.level.map.infos.props.propsInnerGlow, Int), outer: this.level.map.infos.props.propsOuterGlow };
                colorsData = cast hl.types.ArrayObj.alloc(var716);
                glowShader = new GlowKey(colorsData);
                (cast var34.addShader(glowShader) : GlowKey);
            case "loreBrewer_machine":
                var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                var var737: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var737[0] = cast { inner: 1954782, animationTextureMask: glowAnimationMask, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
                colorsData = cast hl.types.ArrayObj.alloc(var737);
                glowShader = new GlowKey(colorsData);
                (cast var34.addShader(glowShader) : GlowKey);
            case "loreDispenser":
                var info: { var active: Bool; @:optional var blueprints: Array<{ var item: String; var minDifficulty: Int; var rarity: String; }>; var canBeElite: Bool; @:optional var colorSwaps: Array<DynElem>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<DynElem>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<{ var tag: String; }>; @:optional var name: String; @:optional var newSkill: Array<{ var area: Array<{ var direction: String; var offsetCase: { var x: Float; var y: Float; }; var shape: String; var size: { var x: Float; var y: Float; }; var triggerParams: { var customId: String; var delay: Float; @:optional var noAttack: Null<Bool>; @:optional var noAutoHit: Null<Bool>; @:optional var noDamage: Null<Bool>; @:optional var noTrigger: Null<Bool>; }; }>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<{ var effects: { var bump: { var x: Float; var y: Float; }; var cautiousBump: { var x: Float; var y: Float; }; @:optional var stun: Null<Float>; }; var target: String; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; var name: String; @:optional var speed: Null<Float>; }; var fx: Array<{ var allocMode: String; var color: { @:optional var alpha: Null<Float>; @:optional var innerColor: Null<Int>; @:optional var outerColor: Null<Int>; }; var id: String; var playParams: { @:optional var loopDur: Null<Float>; @:optional var loopWhileTrigger: Null<Bool>; @:optional var speed: Null<Float>; }; var transform: { var offset: { var x: Float; var y: Float; }; var scale: { var x: Float; var y: Float; }; }; var trigger: String; var triggerParams: { var customId: String; var minMaxRatio: { var x: Float; var y: Float; }; var startFrame: Int; }; }>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<{ var collision: { @:optional var ignoreWalls: Null<Bool>; var pierce: Int; }; var movement: { @:optional var ang: Null<Float>; var rangeCase: Float; var spawnOffsetPixel: { var x: Float; var y: Float; }; var speed: Float; }; var spawnRepeat: { var angOffset: Float; var count: Int; @:optional var tick: Null<Float>; }; var sprite: String; var tail: { @:optional var color: Null<Int>; @:optional var lineAlpha: Null<Float>; @:optional var lineThickness: Null<Float>; var type: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; var type: String; }>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<{ var file: String; var sfxParams: { var fadeInOutDur: { var x: Float; var y: Float; }; @:optional var holdWhileTrigger: Null<Bool>; @:optional var loopWhileHeld: Null<Bool>; @:optional var pitch: Null<Float>; @:optional var spatialized: Null<Bool>; @:optional var volume: Null<Float>; }; var sfxProps: { var alt: String; }; var trigger: String; var triggerParams: { var customId: String; var delay: Float; var minMaxRatio: { var x: Float; var y: Float; }; }; }>; var triggerFlags: Int; }>; @:optional var particles: Array<DynElem>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<{ var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; var execAnim: String; @:optional var execAnimSpd: Null<Float>; var fxId: String; var hitFrame: Int; var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; var power: Dynamic; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; var mob: String; @:optional var move: Null<Float>; var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; var sfxCharge: String; var sfxHit: String; var sfxRelease: String; }>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("Hurler");
                var var751: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var751[0] = cast { inner: cast(info.glowInnerColor, Int), outer: info.glowOuterColor };
                colorsData = cast hl.types.ArrayObj.alloc(var751);
                glowShader = new GlowKey(colorsData);
                (cast var34.addShader(glowShader) : GlowKey);
            case "swLoreRoomAltar", "swLoreRoomCandles", "swLoreRoomChalice", "swLoreRoomMural", "swLoreRoomMural_noblood":
                if (frame == 1 || spriteName == "swLoreRoomCandles" && frame == 2) {
                    var767 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                    var767[0] = cast { inner: 7667712, outer: 13828131, animationTextureMask: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture() };
                    colorsData = cast hl.types.ArrayObj.alloc(var767);
                    glow = new GlowKey(colorsData);
                    (cast var34.addShader(glow) : GlowKey);
                }
            default:
                if (this.isCliffCuve(sInf)) {
                    this.level.scroller.under(var34);
                    if (this.isCliffCuveMaster(sInf)) {
                        this.lastCuveMaster = var34;
                    } else {
                        if (this.lastCuveMaster != null) {
                            this.level.scroller.under(e);
                        }
                    }
                }
        }
        return true;
    }

    public function addLoreDecoSprite(spr: HSprite): Void {
        if (spr != null) {
            this.sprites.push(spr);
        }
    }

    public function onReload(): Void {
        this.cd.init(null);
    }

    public function disposeGfx(): Void {
        for (e in this.sprites) {
            if (e != null && e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.sprites = null;
        for (e1 in this.lights) {
            if (e1 != null && e1.parent != null) {
                e1.parent.removeChild(e1);
            }
        }
        this.lights = null;
        for (e2 in this.emitters) {
            e2.dispose();
        }
        this.emitters = null;
    }

    public function dispose(): Void {
        this.cd.destroy();
        this.level.loreManagers.remove(this);
        if (this.sprites != null) {
            this.disposeGfx();
        }
        this.r = null;
        this.level = null;
    }

    public function get_data(): { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<{ var autoExamOnce: Bool; var customItemDrop: String; var events: Array<DynElem>; var examineFrom: Int; var hideToolTip: Bool; var id: String; var knownLabel: String; var label: String; }>; @:optional var fxEmitters: Array<DynElem>; @:optional var levels: Array<DynElem>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<DynElem>; var status: Int; var structMode: Int; } {
        if (this._dataCache == null) {
            this._dataCache = Cdb.getLoreRoomData(this.r.rTemplate);
        }
        return this._dataCache;
    }

    public function rnd(min: Float, max: Float, sign: Bool = false): Float {
        if (sign) {
            return (min + Math.random() * (max - min)) * (Std.random(2) * 2 - 1);
        }
        return min + Math.random() * (max - min);
    }

    public function irnd(min: Int, max: Int, sign: Bool = false): Int {
        if (sign) {
            return (min + Std.random(max - min + 1)) * (Std.random(2) * 2 - 1);
        }
        return min + Std.random(max - min + 1);
    }

    public inline function onCdbReload(): Void {
        this._dataCache = null;
        this.init();
        this.disposeGfx();
        this.initGfx();
    }

    public function isCdbExaminableEntryActive(id: String, idx: Int): Bool {
        return true;
    }

    public function init(): Void {
        if (this.get_data() != null) {
            var dupEntryIndexes: haxe.ds.StringMap<Int> = new haxe.ds.StringMap<Int>();
            var e: en.inter.Examinable;
            for (eDat in this.get_data().examinables) {
                if (dupEntryIndexes.exists(eDat.id)) {
                    dupEntryIndexes.set(eDat.id, cast(dupEntryIndexes.get(eDat.id), Int) + 1);
                } else {
                    dupEntryIndexes.set(eDat.id, 0);
                }
                var eDatId: String;
                eDatId = eDat.id;
                var get2: Int;
                get2 = cast(dupEntryIndexes.get(eDat.id), Int);
                if (!this.isCdbExaminableEntryActive(eDatId, get2)) {
                    continue;
                }
                e = this.getExaminable(eDat.id);
                if (e == null) {
                    continue;
                }
                e.setTip(eDat.label);
                e.loreMan = this;
                if (this.onCreateExaminable(e.customId, e) == false) {
                    e.destroy();
                } else {
                    e.examineFrom = eDat.examineFrom;
                    if (eDat.autoExamOnce) {
                        e.enableAutoUse();
                    }
                    if (eDat.hideToolTip) {
                        e.hideToolTip();
                    }
                    var events: Array<LoreEvent>;
                    events = ([] : Array<LoreEvent>);
                    this.allEvents.set(eDat.id, events);
                    if (eDat.knownLabel != null) {
                        events.push(LoreEvent.LE_ChangeLabel(eDat.knownLabel));
                    }
                    for (event in (cast eDat.events : Array<{ @:optional var anim: String; @:optional var animMode: Null<Int>; @:optional var color: Null<Int>; @:optional var customEvent: String; var destroyExaminable: Bool; var destroyThisLine: Bool; var dropLoot: Bool; @:optional var gold: Null<Int>; var isNpcSpeech: Bool; @:optional var lookAt: String; var lookOpposite: Bool; @:optional var pauseS: Null<Float>; @:optional var text: String; }>)) {
                        events.push(LoreEvent.LE_CdbLineStart);
                        if (event.customEvent != null) {
                            events.push(LoreEvent.LE_CustomLoreEvent(event.customEvent));
                        }
                        if (event.lookAt != null) {
                            events.push(LoreEvent.LE_Look(event.lookAt, event.lookOpposite));
                        } else {
                            events.push(LoreEvent.LE_Look(null, event.lookOpposite));
                        }
                        if (event.text != null) {
                            if (event.isNpcSpeech) {
                                events.push(LoreEvent.LE_Text(event.text, event.color, true));
                            } else {
                                events.push(LoreEvent.LE_Text(event.text, event.color, false));
                            }
                        }
                        var aid: String;
                        if (event.anim != null) {
                            if (event.anim.indexOf(":", null) < 0) {
                                aid = event.anim;
                            } else {
                                aid = event.anim.split(":")[0];
                            }
                            var spd: Float = (event.anim.indexOf(":", null) < 0 ? 1.0 : Std.parseFloat(event.anim.split(":")[1]));
                            if (event.animMode == null) {
                                events.push(LoreEvent.LE_Anim(aid, spd, false, false));
                            } else {
                                var eventAnimMode: Int;
                                eventAnimMode = cast(event.animMode, Int);
                                switch (eventAnimMode) {
                                    case 0:
                                        events.push(LoreEvent.LE_Anim(aid, spd, true, false));
                                    case 1:
                                        events.push(LoreEvent.LE_Anim(aid, spd, false, true));
                                }
                            }
                        }
                        if (event.pauseS != (cast 0)) {
                            if (event.pauseS != null) {
                                events.push(LoreEvent.LE_Pause(cast(event.pauseS, Float)));
                            } else {
                                if (event.anim != null && event.animMode == null) {
                                    if (event.anim.indexOf(":", null) < 0) {
                                        aid = event.anim;
                                    } else {
                                        aid = event.anim.split(":")[0];
                                    }
                                    var heroLib: SpriteLib;
                                    heroLib = Assets.getHeroLib(pr.Game.ME.hero.getSkinInfo());
                                    var var37: LibGroup = (aid == null ? heroLib.currentGroup : heroLib.groups.get(aid));
                                    events.push(LoreEvent.LE_Pause(var37.anim.length / 30.0));
                                } else {
                                    if (event.anim != null && event.animMode == 0) {
                                        events.push(LoreEvent.LE_Pause(0.35));
                                    }
                                }
                            }
                        }
                        if (event.dropLoot) {
                            if (eDat.customItemDrop == null) {
                                events.push(LoreEvent.LE_GlobalRoomLoot);
                            } else {
                                events.push(LoreEvent.LE_ExaminableLoot(eDat.id));
                            }
                        }
                        if (event.gold != null && cast(event.gold, Int) > 0) {
                            events.push(LoreEvent.LE_Gold(cast(event.gold, Int)));
                        }
                        if (event.destroyThisLine) {
                            events.push(LoreEvent.LE_DisableCdbLine);
                        }
                        if (event.destroyExaminable) {
                            events.push(LoreEvent.LE_DestroyExaminable);
                        }
                    }
                }
            }
            for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 6498) : Array<en.inter.Examinable>)) {
                var var41: Room;
                if (e._level == null) {
                    var41 = null;
                } else {
                    var var42: LevelMap = (e._level == null ? null : e._level.map);
                    var41 = var42.getRoomAt(e.cx, e.cy);
                }
                if (var41 == this.r && !this.allEvents.exists(e.customId)) {
                    e.visible = false;
                }
            }
        }
    }

    public function removeEventLine(eid: String, from: LoreEvent): Void {
        var events = (cast this.allEvents.get(eid) : Array<LoreEvent>);
        var start: Int = 0;
        var i: Int = 0;
        for (e in events) {
            if (e == LoreEvent.LE_CdbLineStart) {
                start = i;
            }
            if (e == from) {
                break;
            } else {
                i++;
            }
        }
        events.splice(start, i - start + 1);
    }

    public function onCreateExaminable(custId: String, exam: en.inter.Examinable): Bool {
        return true;
    }

    public function onExaminableActivation(eid: String, e: en.inter.Examinable, by: en.Hero): Void {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        var var11: Room;
        if (e._level == null) {
            var11 = null;
        } else {
            var var13: LevelMap = (e._level == null ? null : e._level.map);
            var11 = var13.getRoomAt(e.cx, e.cy);
        }
        userStory.markLoreRoomAsVisited(var11.rTemplate);
        this.hero = by;
        var xs: Array<Int> = [e.cx];
        var gy: Int = this.get_lMap().getGroundY(e.cx, e.cy);
        var lMap3: LevelMap = this.get_lMap();
        var var86: Int = e.cx - 1;
        var var24: Bool;
        if (!(lMap3.hasColl(var86, gy))) {
            var lMap: LevelMap = this.get_lMap();
            var var103: Int = e.cx - 1;
            var24 = lMap.hasColl(var103, gy + 1);
        } else {
            var24 = false;
        }
        if (var24) {
            xs.push(e.cx - 1);
        }
        var lMap4: LevelMap = this.get_lMap();
        var var128: Int = e.cx + 1;
        var var145: Bool = (var128 >= 0 && var128 < lMap4.wid && gy >= 0 && gy < lMap4.hei ? lMap4.collisions[var128 + gy * lMap4.wid] & 1 != 0 : true);
        var var28: Bool;
        if (!var145) {
            var lMap2: LevelMap = this.get_lMap();
            var var149: Int = e.cx + 1;
            var28 = lMap2.hasColl(var149, gy + 1);
        } else {
            var28 = false;
        }
        if (var28) {
            xs.push(e.cx + 1);
        }
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast xs : Array<Dynamic>));
        if (e.examineFrom == 2) {
            var dhElementsCount: Int = dh.elementsCount;
            for (var175 in 0...dhElementsCount) {
                if (!dh.all[var175].out) {
                    if (cast(dh.all[var175].item, Int) < e.cx) {
                        dh.all[var175].out = true;
                    }
                }
            }
        } else {
            if (e.examineFrom == 1) {
                var dhElementsCount2: Int;
                dhElementsCount2 = dh.elementsCount;
                for (var196 in 0...dhElementsCount2) {
                    if (!dh.all[var196].out) {
                        if (e.cx < cast(dh.all[var196].item, Int)) {
                            dh.all[var196].out = true;
                        }
                    }
                }
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var219 in 0...dhElementsCount3) {
            if (!dh.all[var219].out) {
                var var36: Float;
                var36 = (cast(dh.all[var219].item, Int) : Int) - by.cx;
                var var237: tool.DecisionHelper.DecisionElement;
                var237 = dh.all[var219];
                var237.score += -(var36 < 0.0 ? -var36 : var36);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var244 in 0...dhElementsCount4) {
            if (!dh.all[var244].out) {
                var var253: tool.DecisionHelper.DecisionElement;
                var253 = dh.all[var244];
                var253.score += (cast(dh.all[var244].item, Int) != e.cx ? 2.0 : 0.0);
            }
        }
        var standX: Null<Int> = dh.getBest();
        var groundY: Int = this.get_lMap().getGroundY(cast(standX, Int), e.cy);
        if (groundY != by.cy) {
            standX = by.cx;
        }
        var events: Array<LoreEvent> = cast this.allEvents.get(eid);
        by.cancelMainSkills(null);
        by.cancelVelocities();
        by.interruptHeroSkills();
        this.gc = new GameCinematic();
        this.gc.cm.__beginNewQueue();
        this.gc.cm.__add(() -> this.get_viewport().track(e, null), 0, null);
        if (by.cx != standX) {
            this.gc.cm.__add((function(): Void { __anon_32501(by, standX, this); }), 0, null);
            this.gc.cm.__add(__anon_32502, 0, "");
        } else {
            this.gc.cm.__add(() -> by.xr = 0.5, 0, null);
        }
        this.gc.cm.__add(() -> by.lookAt(e), 0, null);
        this.gc.cm.__add(__anon_32505, 100, null);
        if (e.cy == gy) {
            this.gc.cm.__add(() -> by.spr.get_anim().play("crouchInteract", null, null).stopOnLastFrame(), 0, null);
        } else {
            this.gc.cm.__add(() -> by.spr.get_anim().play("remain", null, null).loop(null), 0, null);
        }
        for (event in events) {
            this.gc.cm.__add(() -> e.closeAllTexts(), 0, null);
            switch (event) {
                case LE_CdbLineStart:
                case LE_ChangeLabel(l):
                    this.gc.cm.__add(() -> e.setTip(l), 0, null);
                case LE_Look(at, opp):
                    if (at != null) {
                        if (at == "right") {
                            this.gc.cm.__add(function() {
        if (by.onDirChange != null && by.dir != 1) {
            by.onDirChange(1);
        }
        by.dir = 1;
    }, 0, null);
                        } else {
                            if (at == "left") {
                                this.gc.cm.__add(function() {
        if (by.onDirChange != null && by.dir != -1) {
            by.onDirChange(-1);
        }
        by.dir = -1;
    }, 0, null);
                            } else {
                                this.gc.cm.__add(() -> {
        var var8: Int;
        var var1: Int = (opp ? -1 : 1);
        var examinable: en.inter.Examinable = this.getExaminable(at);
        if (examinable == null) {
            var8 = by.dir;
        } else {
            var var17: Float = by.cx + by.xr;
            var8 = ((examinable.cx + examinable.xr) * 24.0 < var17 * 24.0 ? -1 : 1);
        }
        var lMap2: Int = (var1 * var8 >= 0 ? 1 : -1);
        if (by.onDirChange != null && by.dir != lMap2) {
            by.onDirChange(lMap2);
        }
        by.dir = lMap2;
        return;
    }, 0, null);
                            }
                        }
                    } else {
                        this.gc.cm.__add(() -> {
        var var3: Int;
        var var1: Int = (opp ? -1 : 1);
        if (e == null) {
            var3 = by.dir;
        } else {
            var var14: Float = by.cx + by.xr;
            var3 = ((e.cx + e.xr) * 24.0 < var14 * 24.0 ? -1 : 1);
        }
        var lMap2: Int = (var1 * var3 >= 0 ? 1 : -1);
        if (by.onDirChange != null && by.dir != lMap2) {
            by.onDirChange(lMap2);
        }
        by.dir = lMap2;
        return;
    }, 0, null);
                    }
                case LE_Text(s, c, speech):
                    if (speech) {
                        this.gc.cm.__add(() -> this.get_fx().speech(e), 0, null);
                        this.gc.cm.__add(() -> {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var cdInst: tool.Cooldown.CdInst;
        var get4: String = Lang.t.get(s, null);
        var life2: Int = e.life;
        if (life2 > 0 && !e.destroyed) {
            e.say(get4, null, null, null);
            if (e.lastSay != null) {
                cd2 = e.cd;
                cd3 = e.cd;
                get2 = e.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                cd2._setF(226492416, var19 / e.cd.baseFps * 0.7 * cd3.baseFps, false);
                e.lastSay.hideBg();
                e.lastSay.tf.set_textColor(16777215);
            }
        }
        return;
    }, 0, null);
                    } else {
                        this.gc.cm.__add(() -> {
        var get2: String = Lang.t.get(s, null);
        e.narrate(by, get2, c);
        return;
    }, 0, null);
                    }
                    this.gc.cm.__add(__anon_32517, 0, "");
                case LE_InvItem(i):
                    this.gc.cm.__add(() -> {
        var itemDrop: en.inter.ItemDrop = new en.inter.ItemDrop(this.level, by.cx, by.cy, i, true, false);
        itemDrop.init();
        itemDrop.dx = 0.0;
        return;
    }, 0, null);
                    this.gc.cm.__add(() -> events.remove(event), 0, null);
                case LE_Gold(v):
                    this.gc.cm.__add(() -> this.onDropGold(e, v), 0, null);
                    this.gc.cm.__add(() -> events.remove(event), 0, null);
                case LE_GlobalRoomLoot:
                    this.gc.cm.__add(() -> this.onDropLoot(e, by, null), 0, null);
                    this.gc.cm.__add(() -> events.remove(event), 0, null);
                case LE_ExaminableLoot(eid1):
                    this.gc.cm.__add(() -> this.onDropLoot(e, by, eid1), 0, null);
                    this.gc.cm.__add(() -> events.remove(event), 0, null);
                case LE_Anim(id, spd, loop, stop):
                    if (loop) {
                        this.gc.cm.__add(() -> {
        var loop2: AnimManager = by.spr.get_anim().play(id, null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = spd;
        }
        return;
    }, 0, null);
                    } else {
                        if (stop) {
                            this.gc.cm.__add(() -> {
        var play2: AnimManager = by.spr.get_anim().play(id, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        play2.stopOnLastFrame();
        return;
    }, 0, null);
                        } else {
                            this.gc.cm.__add(() -> {
        var play2: AnimManager = by.spr.get_anim().play(id, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = spd;
        }
        return;
    }, 0, null);
                        }
                    }
                    if (id != "knocking") {
                        continue;
                    }
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null), 600, null), 0, null);
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.get_viewport().shakeS(0.0, 0.5, 0.25), 600, null), 0, null);
                    this.gc.cm.__add((function(): Void { __anon_32533(by, this); }), 0, null);
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.6, null, null), 850, null), 0, null);
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.get_viewport().shakeS(0.0, 0.5, 0.25), 850, null), 0, null);
                    this.gc.cm.__add((function(): Void { __anon_32539(by, this); }), 0, null);
                case LE_DisableCdbLine:
                    this.gc.cm.__add(() -> this.removeEventLine(eid, event), 0, null);
                case LE_DestroyExaminable:
                    this.gc.cm.__add(() -> e.destroy(), 0, null);
                    this.gc.cm.__add(() -> events.remove(event), 0, null);
                case LE_Pause(t):
                    this.gc.cm.__add(() -> {
        var var5: (Void -> Void) = () -> __anon_32545(this.gc.signal);
        this.level.delayer.addS(null, var5, t);
        return;
    }, 0, null);
                    this.gc.cm.__add(__anon_32546, 0, "pause");
                case LE_CustomLoreEvent(id1):
                    this.gc.cm.__add(() -> this.onCustomEvent(id1, e), 0, null);
            }
        }
        this.gc.cm.__add(() -> e.closeAllTexts(), 0, null);
        this.gc.cm.__add(() -> this.get_viewport().track(by, null), 0, null);
        this.gc.cm.__add(() -> this.gc.destroyed = true, 0, null);
        this.gc.cm.__add(() -> by.cancelVelocities(), 0, null);
        this.gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
        this.gc.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        by.cd._setS(538968064, 0.15, false);
    }, 0, null);
        this.gc.cm.__add(() -> by.lookAt(e), 0, null);
    }

    public function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        var h: en.Hero = pr.Game.ME.hero;
        var var59: Int;
        
        var var77: ((Float) -> Void);
        var _tween: Tween;
        var bp: en.loot.Blueprint;
        var c: Null<Int>;
        var altar: en.deco.HLDAltar;
        switch (id) {
            case "blasphemousDropEvent":
                h.delayer.addS(null, () -> {
        var item: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "FaceFlask", e.cx, e.cy + 2);
        this.get_fx().impact((item.cx + item.xr) * 24.0, (item.cy + item.yr) * 24.0 - item.hei * 0.5 - 12.0, 20, 16777215, 1.0);
        this.get_fx().impact((item.cx + item.xr) * 24.0, (item.cy + item.yr) * 24.0 - item.hei * 0.5 - 12.0, 20, 16777215, 1.0);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/drop_key.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/pick_spear.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/chain_bottle3.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        return;
    }, 0.5);
            case "blasphemousLightEvent":
                this.get_fx().attackAnnounce(h);
                this.get_fx().impact((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 30, 11723977, 1.0);
                this.get_fx().crush(e.cx * 24 + 12, e.cy * 24 + 24, 11723977, null);
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/crypt_light.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
                var var215: Null<Float> = 0.4;
                var var217: Null<Float> = 0.6;
                if (var217 == null) {
                    var217 = 0.1;
                }
                if (var215 == null) {
                    var215 = 0.35;
                }
                this.get_fx().customMask(16762496, cast(var215, Float), 0.04, cast(var217, Float), cast(var217, Float) * 1.5, null);
                FlashLight.create(h._level, e.cx * 24, ((e.cy + e.yr) * 24.0 - e.hei * 0.5) * 24.0, 16762496, 288.0, cast 2, 0.5, null);
                this.level.lDisp.addDecoLight(e.cx * 24, (e.cy - 1.5) * 24.0, "Candle");
                this.level.lDisp.addDecoLight(e.cx * 24, (e.cy + 1.5) * 24.0, "Candle");
            case "bloodPull":
                this.get_viewport().bumpDir(h.dir, null);
                this.get_viewport().shakeS(0.2, 0.4, 1.0);
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null);
                this.get_fx().bloodHitFree((h.cx + h.xr) * 24.0 + h.dir * 30, h.get_headY() + 5.0, -h.dir);
            case "codgCurseEvent":
                h._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/curse_end.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                this.get_fx().attackAnnounce(h);
                h.bump(-h.dir * 0.15, 0.0, null);
                var friendAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
                var var316: Null<Float> = 0.5;
                var var318: Null<Float> = 0.5;
                if (var318 == null) {
                    var318 = 0.0;
                }
                if (var316 == null) {
                    var316 = 0.0;
                }
                var hSprite: HSprite = new HSprite(friendAtlas, "update26_loreroomCurseofTheDeadGodsEyeGlowV2");
                if (null != null) {
                    null.addChild(hSprite);
                }
                var pivot2: SpritePivot = hSprite.pivot;
                pivot2.centerFactorX = cast(var316, Float);
                pivot2.centerFactorY = cast(var318, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                var var328: Null<Float> = 0.5;
                var var51: Null<Float> = 0.5;
                if (var51 == null) {
                    var51 = 0.0;
                }
                if (var328 == null) {
                    var328 = 0.0;
                }
                var hSprite2: HSprite = new HSprite(friendAtlas, "update26_loreroomCurseofTheDeadGodsEyeGlowV2");
                if (null != null) {
                    null.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = cast(var328, Float);
                pivot3.centerFactorY = cast(var51, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (null != null) {
                    hSprite2.smooth = null;
                }
                var glows: Array<HSprite> = [hSprite, hSprite2];
                var59 = 0;
                while (true) {
                    if (var59 >= glows.length) {
                        break;
                    }
                    var glow: HSprite;
                    glow = glows[var59];
                    var59++;
                    var var341: pr.Level;
                    var341 = h._level;
                    h._level.scroller.addChildAt(glow, Const.DP_ROOM_BACK_FX);
                    glow.blendMode = h2d.BlendMode.Add;
                    var eCx: Int;
                    eCx = e.cx;
                    var var347: Float;
                    var347 = e.cx * 24 + 1;
                    var eCy: Int;
                    eCy = e.cy;
                    var var353: Float;
                    var353 = e.cy * 24 + 1;
                    glow.posChanged = true;
                    glow.x = var347;
                    glow.posChanged = true;
                    glow.y = var353;
                }
                h._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_collector_drop_potion.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                var var363: Null<Float> = 0.4;
                var var365: Null<Float> = 0.6;
                if (var365 == null) {
                    var365 = 0.1;
                }
                if (var363 == null) {
                    var363 = 0.35;
                }
                this.get_fx().customMask(15715583, cast(var363, Float), 0.04, cast(var365, Float), cast(var365, Float) * 1.5, null);
                FlashLight.create(h._level, e.cx * 24, ((e.cy + e.yr) * 24.0 - e.hei * 0.5) * 24.0, 11403519, 288.0, cast 2, 0.5, null);
                var gcTw: Tweenie = this.gc.tw;
                
                
                

                _tween = Tweenie.inlineL357(gcTw, function(): Dynamic { return glows[1].alpha; }, function(_setV: Dynamic): Void { glows[1].alpha = cast(_setV, Float); }, null, 0.0, cast 1000);
                this.level.lDisp.addDecoLight(e.cx * 24 + 1, e.cy * 24 - 2.5, "SkulLightPurple");
                this.level.lDisp.addDecoLight(e.cx * 24 + 1, e.cy * 24 - 3.5, "SkulLightPurple");
                h.curse(1, null, true);
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "MachetePistol", e.cx + h.dir, e.cy + 1);
            case "codgKickEvent":
                h.delayer.addS(null, () -> this.onCustomEvent("hitWood", e), 0.55);
            case "codgPrepareCurseEvent":
                this.get_fx().surprise(h, null);
                h.bump(-h.dir * 0.06, 0.0, null);
                h._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/lore_room_quake.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                this.get_viewport().shakeS(1.0, 1.0, 3.2);
            case "dropGardenerOutfit":
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("PrisonerGardener")) {
                    bp = new en.loot.Blueprint(this.level, e.cx, e.cy, "PrisonerGardener");
                    bp.init();
                }
            case "dropLilStaphy":
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("SpawnLilStaphy")) {
                    pr.Game.ME.hero.pickBlueprint("SpawnLilStaphy");
                }
            case "dropPortableDoor":
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("PortableDoor")) {
                    bp = new en.loot.Blueprint(this.level, e.cx, e.cy, "PortableDoor");
                    bp.init();
                    this.get_fx().activeDeployed((bp.cx + bp.xr) * 24.0, (bp.cy + bp.yr) * 24.0, 12407783);
                    this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_etheral_door_deploy.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5, null, null);
                }
            case "dropSoulKnightBlueprints":
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("MagicBow")) {
                    bp = new en.loot.Blueprint(this.level, e.cx, e.cy, "MagicBow");
                    bp.init();
                }
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("SoulKnight")) {
                    var bp1: en.loot.Blueprint;
                    bp1 = new en.loot.Blueprint(this.level, e.cx + e.dir, e.cy, "SoulKnight");
                    bp1.init();
                }
                var59 = 0;
                var var56: Array<en.inter.npc.SoulKnightBug> = pr.Level.inlineL41(this.level.entitiesByClass, 8961);
                while (true) {
                    if (var59 >= var56.length) {
                        break;
                    }
                    var e1: en.inter.npc.SoulKnightBug;
                    e1 = var56[var59];
                    var59++;
                    e1.onBlueprintsDropped();
                }
            case "dropTrident":
                pr.Game.ME.user.itemMeta.unlockItem("Trident");
                var tridentItem: tool.InventItem = tool.InventItem.fromItem("Trident", this.get_lMap().lootLevel);
                var ig: ItemGen = new ItemGen(Std.random(999999), false);
                ig.generateStats(tridentItem, pr.Game.ME.user, 0, true, true, false, 0, null);
                ig.finalizeLegendary(tridentItem);
                var e2: en.inter.ItemDrop = new en.inter.ItemDrop(this.level, e.cx, e.cy, tridentItem, true, false);
                e2.init();
                e2.onDropAsLoot();
                e2.dx = 0.12 * pr.Game.ME.hero.dir;
            case "guacameleeChickenEvent":
                h.bump(-h.dir * 0.2, 0.0, null);
                this.get_fx().attackAnnounce(h);
                var t: Float = 0.0;
                for (i in 0...25) {
                    if (i < 24) {
                        h.delayer.addS(null, () -> (new en.GuacameleeChicken(h._level, e.cx, e.cy + 2, (Std.random(2) == 0 ? 1 : -1), null)).init(), t);
                        var delay: Float;
                        delay = 0.025 + Math.random() * 0.125;
                        t += delay;
                    } else {
                        h.delayer.addS(null, () -> (new en.GuacameleeChicken(h._level, e.cx, e.cy + 2, -1, true)).init(), t + 0.5);
                    }
                }
            case "guacameleePrepareChickenEvent":
                this.get_fx().knockDoor((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, -h.dir);
                this.get_fx().surprise(h, null);
                h.bump(-h.dir * 0.05, 0.0, null);
                h._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_pollo.wav", hxd.res.Sound); }) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 2.0, null, null);
            case "hit":
                this.get_viewport().bumpDir(h.dir, null);
                this.get_viewport().shakeS(0.2, 0.4, 1.0);
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null);
            case "hitHard":
                this.get_viewport().bumpDir(h.dir, null);
                this.get_viewport().shakeS(0.2, 0.4, 1.0);
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_kick_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null);
            case "hitWood":
                this.get_viewport().bumpDir(h.dir, null);
                this.get_viewport().shakeS(0.5, 0.3, 1.0);
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1, null, null);
                this.get_fx().knockDoor((h.cx + h.xr) * 24.0 + h.dir * 45, (h.cy + h.yr) * 24.0 - 28.0, -h.dir);
            case "hkDropEvent":
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "PureNail", e.cx, e.cy);
            case "hkHealEvent":
                h.heal(h.maxLife);
                h._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/magic_cast1.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, 1.0, null);
                var healSkill: tool.mainSkills.Heal = (cast h.mainSkillsManager.getEnabledMainSkill(tool.mainSkills.Heal) : tool.mainSkills.Heal);
                if (healSkill != null && healSkill.skillInfos.props.color != null) {
                    c = healSkill.skillInfos.props.color;
                } else {
                    c = 13006047;
                }
                FlashLight.create(h._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, cast(c, Int), 288.0, cast 2, 0.5, null);
                var var779: Int = cast(c, Int);
                var hue2: { var b: Int; var g: Int; var r: Int; } = Color.hue({ r: var779 >> 16 & 255, g: var779 >> 8 & 255, b: var779 & 255 }, 0.2);
                h.setHeadMode(tool.HeadMode.Fire(cast(c, Int), hue2.r << 16 | hue2.g << 8 | hue2.b), 0.75, null);
                this.get_fx().multiFlashBangS(cast(c, Int), 0.15, 0.1, 0.6);
                this.get_fx().flaskHeal(h, cast(c, Int));
            case "hldActivateEvent":
                this.get_fx().attackAnnounce(h);
                h.bump(-h.dir * 0.1, 0.0, null);
                var var820: Int = 0;
                var var825: Array<en.deco.HLDAltar> = pr.Level.inlineL41(this.level.entitiesByClass, 36249);
                while (true) {
                    if (var820 >= var825.length) {
                        break;
                    }
                    altar = var825[var820];
                    var820++;
                    altar.playSound = false;
                    altar.startPulse(1.0, 1.0, 0.0, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 15.0, 1.8);
                    var gc2: GameCinematic;
                    gc2 = this.gc;
                    var gcTw2: Tweenie;
                    gcTw2 = this.gc.tw;
                    

                    
                    

                    

                    _tween = gcTw2.create_(function(): Dynamic { return this.level.scroller.glitchAmount; }, function(_setV: Dynamic): Void { this.level.scroller.glitchAmount = cast(_setV, Float); }, cast 0, 1.0, TType.TLoop, 1500.0);
                    var var857: Null<Float>;
                    var857 = 0.4;
                    var var859: Null<Float>;
                    var859 = 0.6;
                    if (var859 == null) {
                        var859 = 0.1;
                    }
                    if (var857 == null) {
                        var857 = 0.35;
                    }
                    var level2: pr.Level;
                    level2 = this.level;
                    this.get_fx().customMask(16744616, cast(var857, Float), 0.04, cast(var859, Float), cast(var859, Float) * 1.5, null);
                    altar.setGlitch(true);
                    var altarCd: tool.Cooldown;
                    altarCd = altar.cd;
                    var altarCd2: tool.Cooldown;
                    altarCd2 = altar.cd;
                    var var882: Float;
                    var882 = Math.ffloor(10.0 * altar.cd.baseFps * 1000.0) / 1000.0;
                    var fastCheck2: haxe.ds.IntMap<Dynamic>;
                    fastCheck2 = altarCd.fastCheck;
                    var get2: Dynamic;
                    get2 = altarCd.fastCheck.get(#if deadcells_windows 849346560 #else 847249408 #end);
                    var var113: tool.Cooldown.CdInst;
                    var113 = get2;
                    if (var113 != null && var882 < var113.frames && false) {
                        continue;
                    }
                    if (var882 <= 0.0 && var113 != null) {
                        if (var113 != null) {
                            var cdList2: Array<tool.Cooldown.CdInst>;
                            cdList2 = cast altarCd.cdList;
                            altarCd.cdList.remove(var113);
                            var113.frames = 0.0;
                            altarCd.fastCheck.remove(var113.k);
                        }
                    } else {
                        if (var113 != null) {
                            var113.frames = var882;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(#if deadcells_windows 849346560 #else 847249408 #end, var882);
                            var fastCheck3: haxe.ds.IntMap<Dynamic>;
                            fastCheck3 = altarCd.fastCheck;
                            altarCd.fastCheck.set(#if deadcells_windows 849346560 #else 847249408 #end, cdInst);
                            altarCd.cdList.push(cdInst);
                        }
                    }
                }
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_giant_glitch2.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_giant_glitch3.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/active_denialwave.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "HardLightSword", e.cx, e.cy - 1);
            case "hldPrepareEvent":
                this.get_fx().surprise(h, null);
                var var944: Int = 0;
                var var949: Array<en.deco.HLDAltar> = pr.Level.inlineL41(this.level.entitiesByClass, 36249);
                while (true) {
                    if (var944 >= var949.length) {
                        break;
                    }
                    altar = var949[var944];
                    var944++;
                    altar.startPulse(0.58325, 0.0, 0.0, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_shielder_loop1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.25, 2.5);
                }
            case "hotlineCarEvent":
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "BaseballBat", e.cx, e.cy - 1);
            case "hotlineKickEvent":
                h.delayer.addS(null, () -> {
        this.get_viewport().bumpDir(h.dir, null);
        this.get_viewport().shakeS(0.2 * h.dir, 0.4, 1.0);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_kick_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/hit_broadsword.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        h.bump(-h.dir * 0.04, 0.0, null);
        return;
    }, 0.55);
            case "hotlinePhoneEvent":
                this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/loreroom_hotlinemiami.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
            case "kzEvent":
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "ThrowableStuff", e.cx, e.cy - 1);
            case "lookLeft":
                if (h.onDirChange != null && h.dir != -1) {
                    h.onDirChange(-1);
                }
                h.dir = -1;
            case "lookRight":
                if (h.onDirChange != null && h.dir != 1) {
                    h.onDirChange(1);
                }
                h.dir = 1;
            case "saveGame":
                Main.ME.writeSave();
                var var1006: Null<Float> = 0.4;
                var var1008: Null<Float> = 0.6;
                if (var1008 == null) {
                    var1008 = 0.1;
                }
                if (var1006 == null) {
                    var1006 = 0.35;
                }
                this.get_fx().customMask(16007990, cast(var1006, Float), 0.04, cast(var1008, Float), cast(var1008, Float) * 1.5, null);
            case "skulDropEvent":
                h.delayer.addS(null, () -> {
        tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "SkulBone", e.cx, e.cy);
        this.get_viewport().bumpDir(h.dir, null);
        this.get_viewport().shakeS(0.2, 0.4, 1.0);
        this.get_fx().stoneHit((h.cx + h.xr) * 24.0 + h.dir * 30, h.get_headY() + 5.0, -h.dir, 14606046);
        this.get_fx().stoneExplosion((h.cx + h.xr) * 24.0 + h.dir * 30, h.get_headY() + 5.0, 24.0, 16777215, null, null);
        for (bonePile in (cast pr.Level.inlineL41(this.level.entitiesByClass, 54953) : Array<en.deco.SkulBonePile>)) {
            bonePile.crumble();
        }
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_wood_hit_floor.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_tombstone_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_bomber_stomp_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        return;
    }, 1.0);
            case "skulKickEvent":
                h.delayer.addS(null, () -> {
        this.get_viewport().bumpDir(h.dir, null);
        this.get_viewport().shakeS(0.2, 0.4, 1.0);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_skull_bone_hit.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/hit_broadsword.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_wood_hit_floor.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0, null, null);
        this.get_fx().stoneHit((h.cx + h.xr) * 24.0 + h.dir * 31, (h.cy + h.yr) * 24.0 - 20.0, h.dir, 14606046);
        this.get_fx().stoneHit((h.cx + h.xr) * 24.0 + h.dir * 31, (h.cy + h.yr) * 24.0 - 20.0, h.dir, 16777215);
        h.bump(-h.dir * 0.04, 0.0, null);
        return;
    }, 0.55);
            case "surprise":
                h.bump(-h.dir * 0.03, -0.18, null);
                this.get_fx().surprise(h, null);
            case "talkedToFisherman":
                pr.Game.ME.user.story.counters.set("talkedToFisherman", 1);
            case "terrariaCorpseSound":
                this.level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/loreroom_terraria_sword.wav", hxd.res.Sound); }) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast 1, null, null);
            case "terrariaDropItem":
                var var1077: Int = 0;
                var var1082: Array<en.deco.TerrariaSoulsEaterCorpse> = pr.Level.inlineL41(this.level.entitiesByClass, 31092);
                while (true) {
                    if (var1077 >= var1082.length) {
                        break;
                    }
                    var corpse: en.deco.TerrariaSoulsEaterCorpse;
                    corpse = var1082[var1077];
                    var1077++;
                    corpse.removeSword();
                }
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "Starfury", e.cx, e.cy + 1);
            case "unlockSyphaSkin":
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("Sypha") && !pr.Game.ME.user.itemMeta.hasUnlockedItem("Sypha")) {
                    bp = new en.loot.Blueprint(this.level, e.cx + e.dir, e.cy, "Sypha");
                    bp.init();
                }
            case "unlockTrevorSkin":
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("Trevor") && !pr.Game.ME.user.itemMeta.hasUnlockedItem("Trevor")) {
                    bp = new en.loot.Blueprint(this.level, e.cx + e.dir, e.cy, "Trevor");
                    bp.init();
                }
        }
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
    }

    public function onDropLoot(e: en.inter.Examinable, by: Entity, examinableId: String): Void {
        for (l in this.r.loots) {
            var i: tool.InventItem;
            var e1: en.inter.ItemDrop;
            var var28: Int;
            var var46: Int;
            switch ((l : RoomLoot)) {
                case LoreEventGlobalDrop(enumParam62):
                    i = enumParam62;
                    if (examinableId != null) {
                        continue;
                    }
                    e1 = new en.inter.ItemDrop(this.level, e.cx, e.cy, enumParam62, true, false);
                    e1.init();
                    if (by == null) {
                        var28 = e1.dir;
                    } else {
                        var28 = ((by.cx + by.xr) * 24.0 < (e1.cx + e1.xr) * 24.0 ? -1 : 1);
                    }
                    e1.dx = 0.12 * var28;
                case LoreEventExaminableDrop(enumParam63, eid):
                    i = enumParam63;
                    if (examinableId == null || eid != examinableId) {
                        continue;
                    }
                    e1 = new en.inter.ItemDrop(this.level, e.cx, e.cy, enumParam63, true, false);
                    e1.init();
                    if (by == null) {
                        var46 = e1.dir;
                    } else {
                        var46 = ((by.cx + by.xr) * 24.0 < (e1.cx + e1.xr) * 24.0 ? -1 : 1);
                    }
                    e1.dx = 0.12 * var46;
                default:
            }
        }
    }

    public function onDropGold(e: en.inter.Examinable, v: Int): Void {
        var stacks: Int = (v < 15 ? v : 15);
        var var18: Float = v / stacks;
        var stack: Int = Const.getIdealMobTier(Std.int((var18 > 0.0 ? var18 + 0.5 : (var18 < 0.0 ? var18 - 0.5 : 0.0))));
        var drops: Array<LootType> = ([] : Array<LootType>);
        while (v > 0) {
            if (v >= stack) {
                drops.push(LootType.MoneyGold(stack));
                v -= stack;
            } else {
                drops.push(LootType.MoneyGold(v));
                v = 0;
            }
        }
        this.level.dropMobLoots(e.cx, e.cy, drops, null);
    }

    public function getMarkerPoint(id: String): tool.CPoint {
        for (m in this.r.markers) {
            if (m.customId == id) {
                return new tool.CPoint(this.r.x + m.cx, this.r.y + m.cy);
            }
        }
        return null;
    }

    public function getExaminable(custId: String): en.inter.Examinable {
        for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 6498) : Array<en.inter.Examinable>)) {
            var var11: Room;
            if (e._level == null) {
                var11 = null;
            } else {
                var var12: LevelMap = (e._level == null ? null : e._level.map);
                var11 = var12.getRoomAt(e.cx, e.cy);
            }
            if (var11 == this.r && e.customId == custId) {
                return e;
            }
        }
        return null;
    }

    public function getSprite(id: String): HSprite {
        if (this.sprites == null) {
            return null;
        }
        for (s in this.sprites) {
            if (s.groupName == id) {
                return s;
            }
        }
        return null;
    }

    public function isOnScreen(): Bool {
        var viewport: Viewport = this.get_viewport();
        var var6: Float = this.r.x * 24;
        var var7: Float = this.r.y * 24;
        this.set_visible(!(viewport.x + (viewport.wid >> 1) + (cast 100) < var6) && !(var6 + this.r.wid * 24 < viewport.x - (viewport.wid >> 1) - (cast 100)) && !(viewport.y + (viewport.hei >> 1) + (cast 100) < var7) && !(var7 + this.r.hei * 24 < viewport.y - (viewport.hei >> 1) - (cast 100)));
        return this.visible;
    }

    public function preUpdate(dt: Float): Void {
        this.cd.update(dt);
    }

    public function postUpdate(dt: Float): Void {
        for (e in this.pulsing) {
            var var10: pr.Game;
            var10 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var10.ftime;
            var q1: Float;
            q1 = (Math.cos(var10.ftime * 0.05) + 1.0) * 0.5;
            e.alpha = 0.1 + q1 * 0.9;
        }
    }

    public function fixedUpdate(): Void {
        var var49: Bool;
        if (!this.cd.fastCheck.exists(-1749024768) && pr.Game.ME.hero != null) {
            var hero2: en.Hero = pr.Game.ME.hero;
            var49 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var49 = false;
        }
        if (var49) {
            for (pt in this.blinkers) {
                var hero3: en.Hero;
                hero3 = pr.Game.ME.hero;
                var var72: Float;
                if (hero3 != null) {
                    var ptX: Float;
                    ptX = pt.x;
                    var ptY: Float;
                    ptY = pt.y;
                    var var58: Float;
                    var58 = (hero3.cx + hero3.xr) * 24.0;
                    var var66: Float;
                    var66 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                    var72 = Math.sqrt((var58 - ptX) * (var58 - ptX) + (var66 - ptY) * (var66 - ptY));
                } else {
                    var ptX2: Float;
                    ptX2 = pt.x;
                    var ptY2: Float;
                    ptY2 = pt.y;
                    var var75: Float;
                    var75 = cast(null, Float);
                    var var77: Float;
                    var77 = cast(null, Float);
                    var72 = Math.sqrt((ptX2 - var75) * (ptX2 - var75) + (ptY2 - var77) * (ptY2 - var77));
                }
                var var126: Bool;
                if (var72 <= 192.0 && pr.Game.ME.hero.sightCheckCase(Std.int(pt.x / 24.0), Std.int(pt.y / 24.0), false, null)) {
                    var var30: Bool;
                    if (pr.Game.ME.hero.dir == 1) {
                        var hero4: en.Hero;
                        hero4 = pr.Game.ME.hero;
                        var30 = pt.x >= (hero4.cx + hero4.xr) * 24.0;
                    } else {
                        var30 = false;
                    }
                    if (!var30) {
                        if (pr.Game.ME.hero.dir == -1) {
                            var hero5: en.Hero;
                            hero5 = pr.Game.ME.hero;
                            var126 = pt.x <= (hero5.cx + hero5.xr) * 24.0;
                        } else {
                            var126 = false;
                        }
                    } else {
                        var126 = true;
                    }
                } else {
                    var126 = false;
                }
                if (var126) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(-1749024768, 99999.0 * this.cd.baseFps, false);
                    this.get_fx().loreHint(pt.x, pt.y, 3117023, 1.0);
                    this.level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/lore_room_ping.wav", hxd.res.Sound); }) : hxd.res.Sound), pt.x, pt.y, null, null, null);
                    break;
                }
            }
        }
    }

    public function set_visible(v: Bool): Bool {
        if (v != this.visible) {
            this.visible = v;
            this.onVisibleChanged();
        }
        return v;
    }

    public function onVisibleChanged(): Void {
        for (sprite in this.sprites) {
            if (sprite != null) {
                sprite.set_visible(this.visible);
            }
        }
        for (emitter in this.emitters) {
            var visible2: Bool;
            visible2 = this.visible;
            if (visible2 != emitter.active && !emitter.destroyed) {
                emitter.active = visible2;
                if (emitter.active) {
                    emitter.onActivate();
                } else {
                    emitter.onDeactivate();
                }
            }
        }
    }

    public function getCLID(): Int {
        return LoreManager.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.cd);
        __ctx.addKnownRef(this.r);
        __ctx.addKnownRef(this.level);
        var allEvents2: haxe.ds.StringMap<Array<Dynamic>> = this.allEvents;
        if (allEvents2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var13: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = allEvents2.keys();
            while (keys2.hasNext()) {
                var13.push(keys2.next());
            }
            var var37: Int = var13.length + 1;
            if (var37 >= 0 && var37 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var37;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var37);
                @:privateAccess out5.pos += 4;
            }
            for (var70 in var13) {
                if (var70 == null) {
                    var out6: haxe.io.BytesBuffer;
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    var b5: hl.Bytes;
                    b5 = (@:privateAccess out6.b);
                    var pos5: Int;
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(var70, null);
                    var var83: Int;
                    var83 = ofString2.length + 1;
                    if (var83 >= 0 && var83 < 128) {
                        var out7: haxe.io.BytesBuffer;
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        var b6: hl.Bytes;
                        b6 = (@:privateAccess out7.b);
                        var pos6: Int;
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var83;
                    } else {
                        var out8: haxe.io.BytesBuffer;
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        var b7: hl.Bytes;
                        b7 = (@:privateAccess out8.b);
                        var pos7: Int;
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        var out9: haxe.io.BytesBuffer;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var83);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var get2: Array<LoreEvent>;
                get2 = cast allEvents2.get(var70);
                if (get2 == null) {
                    var out10: haxe.io.BytesBuffer;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    var b8: hl.Bytes;
                    b8 = (@:privateAccess out10.b);
                    var pos8: Int;
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    var var129: Int;
                    var129 = get2.length + 1;
                    if (var129 >= 0 && var129 < 128) {
                        var out11: haxe.io.BytesBuffer;
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        var b9: hl.Bytes;
                        b9 = (@:privateAccess out11.b);
                        var pos9: Int;
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var129;
                    } else {
                        var out12: haxe.io.BytesBuffer;
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        var b10: hl.Bytes;
                        b10 = (@:privateAccess out12.b);
                        var pos10: Int;
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
                        var out13: haxe.io.BytesBuffer;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var129);
                        @:privateAccess out13.pos += 4;
                    }
                    for (var26 in get2) {
                        hxbit.enumSer.Macros.Level_LoreEvent.doSerialize(__ctx, var26);
                    }
                }
            }
        }
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("cd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Cooldown"));
        schema.fieldsNames.push("r");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.Room"));
        schema.fieldsNames.push("level");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.fieldsNames.push("allEvents");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PEnum("level.LoreEvent") : Dynamic)) : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(LoreManager.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.lastCuveMaster = null;
        this.oldDebug = false;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.cd = (cast __ctx.getRef(tool.Cooldown, tool.Cooldown.__clid) : tool.Cooldown);
        this.r = (cast __ctx.getRef(Room, Room.__clid) : Room);
        this.level = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
        var input2: haxe.io.Bytes = __ctx.input;
        var var38: Int = input2.get(__ctx.inPos++);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var45: Int = var38;
        var var18: haxe.ds.StringMap<Array<LoreEvent>>;
        if (var38 == 0) {
            var18 = null;
        } else {
            var18 = new haxe.ds.StringMap<Array<LoreEvent>>();
            while (true) {
                var45--;
                if (var45 <= 0) {
                    break;
                }
                var input3: haxe.io.Bytes;
                input3 = __ctx.input;
                var var51: Int;
                var51 = input3.get(__ctx.inPos++);
                if (var51 == 128) {
                    var51 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var k0: String;
                if (var51 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var51 - 1, null);
                    __ctx.inPos += var51 - 1;
                }
                var input4: haxe.io.Bytes;
                input4 = __ctx.input;
                var var68: Int;
                var68 = input4.get(__ctx.inPos++);
                if (var68 == 128) {
                    var68 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var v0: Array<LoreEvent>;
                if (var68 == 0) {
                    v0 = null;
                } else {
                    var var76: Int;
                    var76 = var68 - 1;
                    v0 = ([] : Array<LoreEvent>);
                    for (var29 in 0...var76) {
                        var doUnserialize2: LoreEvent;
                        doUnserialize2 = hxbit.enumSer.Macros.Level_LoreEvent.doUnserialize(__ctx);
                        v0[var29] = doUnserialize2;
                    }
                }
                var18.set(k0, v0);
            }
        }
        this.allEvents = var18;
    }

    public static function __anon_32460(x: Float, __cx1: Float, __cx2: LoreManager): Void {
        __cx2.get_fx().candleFire(x, __cx1);
    }

    public static function __anon_32461(e: Emitter, __cx1: LoreManager, __cx2: Int, __cx3: Int, __cx4: Null<Float>, __cx5: Null<Float>): Void {
        var cd2: Cooldown = e.cd;
        var var32: Float = 0.03 * e.cd.baseFps;
        var var10: Bool;
        if (cd2.fastCheck.exists(239075328)) {
            var10 = true;
        } else {
            cd2._setCd(239075328, var32, false, null);
            var10 = false;
        }
        if (!var10) {
            __cx1.get_fx().cliffCuveBubble(e.x + cast(__cx4, Float), e.y + cast(__cx5, Float), __cx2, __cx3, true, __cx1.get_fx().bgAddSb, __cx1.get_fx().bgDisplaceSb);
        }
    }

    public static function __anon_32462(x: Float, __cx1: Float, __cx2: LoreManager): Void {
        __cx2.get_fx().groundFire(x, __cx1);
    }

    public static function __anon_32501(by: en.Hero, __cx1: Null<Int>, __cx2: LoreManager): Void {
        __cx2.gc.heroWalkUntil(by, (cast(__cx1, Int) + 0.5) * 24.0, null, 2.0, null);
    }

    public static function __anon_32502(): Void {
    }

    public static function __anon_32505(): Void {
    }

    public static function __anon_32517(): Void {
    }

    public static function __anon_32533(by: en.Hero, __cx1: LoreManager): Void {
        __cx1.gc.cm.__addParallel(() -> __cx1.get_fx().knockDoor((by.cx + by.xr) * 24.0 + by.dir * 20, (by.cy + by.yr) * 24.0 - 60.0, -by.dir), 600, null);
    }

    public static function __anon_32539(by: en.Hero, __cx1: LoreManager): Void {
        __cx1.gc.cm.__addParallel(() -> __cx1.get_fx().knockDoor((by.cx + by.xr) * 24.0 + by.dir * 20, (by.cy + by.yr) * 24.0 - 60.0, -by.dir), 850, null);
    }

    public static function __anon_32545(f: ((String) -> Void)): Void {
        f("pause");
    }

    public static function __anon_32546(): Void {
    }
}
