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
    public var _dataCache: { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<Dynamic>; @:optional var fxEmitters: Array<Dynamic>; @:optional var levels: Array<Dynamic>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<Dynamic>; var status: Int; var structMode: Int; };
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
        var var22: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var22;
        this.__uid = var19 | var22;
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
                    e.onUpdate = (__anon_32460).bind(__ClosureCtx_18120.Ctx(x, y, this));
                case "cuveBubble":
                    width1 = 65;
                    height1 = 104;
                    if (this.r.flags.value & 4 != 0) {
                        offsetX = -cast(eInf.wid, Float) - width1;
                    } else {
                        offsetX = eInf.wid;
                    }
                    offsetY = eInf.hei;
                    e.onUpdate = (__anon_32461).bind(__ClosureCtx_18122.Ctx(e, this, width1, height1, offsetX, offsetY));
                case "fire":
                    e.onUpdate = (__anon_32462).bind(__ClosureCtx_18120.Ctx(x, y, this));
                case "flies":
                    e.onUpdate = () -> {
        var var5: Float;
        var var33: Float;
        var fx: Fx = this.get_fx();
        if (eInf.wid == null) {
            var5 = 20.0;
        } else {
            var5 = cast(eInf.wid, Float) * 0.5 * 24.0;
        }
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
        var var5: Float;
        var var33: Float;
        var fx: Fx = this.get_fx();
        if (eInf.wid == null) {
            var5 = 20.0;
        } else {
            var5 = cast(eInf.wid, Float) * 0.5 * 24.0;
        }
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
        var var58: CdInst;
        var cd2: Cooldown = e.cd;
        var cd3: Cooldown = e.cd;
        var var35: Float = (0.3 + Math.random() * 0.5) * cd3.baseFps;
        if (cd2.fastCheck.exists(239075328)) {
            emitters2 = true;
        } else {
            var var39: Float = Math.ffloor(var35 * 1000.0) / 1000.0;
            var var14: CdInst = cd2._getCdObject(239075328);
            if (var14 == null || var39 >= var14.frames || !false) {
                if (var39 <= 0.0) {
                    if (var14 != null) {
                        cd2.cdList.remove(var14);
                        var14.frames = 0.0;
                        var14.cb = null;
                        cd2.fastCheck.remove(var14.k);
                    }
                } else {
                    cd2.fastCheck.set(239075328, true);
                    if (var14 != null) {
                        var14.frames = var39;
                    } else {
                        cd2.cdList.push(new CdInst(239075328, var39));
                    }
                }
                if (null != null) {
                    if (var39 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var58 = cd2._getCdObject(239075328);
                        if (var58 == null) {
                            throw 'cannot bind onComplete(${239075328}): cooldown ${239075328} isn\'t running';
                        }
                        var58.cb = null;
                    }
                }
            }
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
        var var5: Float;
        var var34: Float;
        var fx: Fx = this.get_fx();
        if (eInf.wid == null) {
            var5 = 40.0;
        } else {
            var5 = cast(eInf.wid, Float) * 0.5 * 24.0;
        }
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
        var frame: Null<Int>;
        var customAtlas: String;
        var spriteName: String;
        var atlas: SpriteLib;
        var var3: Int;
        var var13: Dynamic;
        var var125: Bool;
        var var126: Bool;
        var var140: Bool;
        var var142: LibGroup;
        var var34: HSprite;
        var levelScroller: LightedLayers;
        var sInfLayerConf: String;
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
        if (sInf.frame != null) {
            frame = sInf.frame;
        } else {
            frame = 0;
        }
        if ((Main.ME == null || Main.ME.options.noBlood != false) && cast(sInf.flags, Int) & 1 << 0 != 0) {
            return false;
        }
        var spriteIdElements: Array<String> = sInf.spriteId.split("/");
        if (spriteIdElements.length >= 2) {
            customAtlas = spriteIdElements[0];
            spriteName = spriteIdElements[1];
        } else {
            customAtlas = null;
            spriteName = sInf.spriteId;
        }
        if (customAtlas != null) {
            atlas = Assets.lib.get("atlas/" + customAtlas + ".atlas");
        } else {
            atlas = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
        }
        if (atlas != null) {
            var3 = cast(frame, Int);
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
        if (Main.ME != null && Main.ME.options.noBlood == false) {
            var140 = false;
        } else {
            var var137: String = "" + spriteName + "_noblood";
            var3 = cast(frame, Int);
            if (var137 != null && var3 >= 0 && atlas.groups.exists(var137)) {
                var13 = atlas.groups.get(var137);
                var142 = var13;
                var140 = var3 < var142.frames.length && var142.frames[var3] != null;
            } else {
                var140 = false;
            }
        }
        if (var140) {
            var var146: Null<Int> = frame;
            if (frame == null) {
                var146 = 0;
            }
            var34 = new HSprite(atlas, "" + spriteName + "_noblood", var146, null);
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
            var34 = new HSprite(atlas, spriteName, var153, null);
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
                    levelScroller = this.level.scroller;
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
                var275[0] = cast { inner: 16744576, outer: 16711680, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
                colorsData = cast hl.types.ArrayObj.alloc(var275);
                glow = new GlowKey(colorsData);
                (cast var34.addShader(glow) : GlowKey);
            case "candleLoreA":
                this.blinkers.push(new tool.FPoint(var34.x + 12.0 * var34.scaleX, var34.y + 12.0));
                var var281: Null<Int> = 999999;
                if (var281 == null) {
                    var281 = 99999;
                }
                s = new HSprite(atlas, "fxCandleLoreA", 0, null);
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
                s = new HSprite(atlas, "fxCandleLoreB", 0, null);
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
                var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
                var var737: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var737[0] = cast { inner: 1954782, animationTextureMask: glowAnimationMask, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) };
                colorsData = cast hl.types.ArrayObj.alloc(var737);
                glowShader = new GlowKey(colorsData);
                (cast var34.addShader(glowShader) : GlowKey);
            case "loreDispenser":
                var info: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("Hurler");
                var var751: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var751[0] = cast { inner: cast(info.glowInnerColor, Int), outer: info.glowOuterColor };
                colorsData = cast hl.types.ArrayObj.alloc(var751);
                glowShader = new GlowKey(colorsData);
                (cast var34.addShader(glowShader) : GlowKey);
            case "swLoreRoomAltar", "swLoreRoomCandles", "swLoreRoomChalice", "swLoreRoomMural", "swLoreRoomMural_noblood":
                if (frame == 1 || spriteName == "swLoreRoomCandles" && frame == 2) {
                    var767 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                    var767[0] = cast { inner: 7667712, outer: 13828131, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() };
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

    public function get_data(): { @:optional var Intention: String; var arc: Int; @:optional var examinables: Array<Dynamic>; @:optional var fxEmitters: Array<Dynamic>; @:optional var levels: Array<Dynamic>; var onlyUseOnce: Bool; var rarity: Int; @:optional var requiredLore: String; @:optional var requiredMeta: String; @:optional var room: String; @:optional var roomLoot: Null<Int>; @:optional var sprites: Array<Dynamic>; var status: Int; var structMode: Int; } {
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
        var eDatId: String;
        var get2: Int;
        var e: en.inter.Examinable;
        var events: Array<LoreEvent>;
        var aid: String;
        var spd: Float;
        var eventAnimMode: Int;
        var heroLib: SpriteLib;
        var var37: LibGroup;
        var var41: Room;
        var var42: LevelMap;
        if (this.get_data() != null) {
            var dupEntryIndexes: haxe.ds.StringMap<Int> = new haxe.ds.StringMap<Int>();
            for (eDat in this.get_data().examinables) {
                if (dupEntryIndexes.exists(eDat.id)) {
                    dupEntryIndexes.set(eDat.id, cast(dupEntryIndexes.get(eDat.id), Int) + 1);
                } else {
                    dupEntryIndexes.set(eDat.id, 0);
                }
                eDatId = eDat.id;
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
                        if (event.anim != null) {
                            if (event.anim.indexOf(":", null) < 0) {
                                aid = event.anim;
                            } else {
                                aid = event.anim.split(":")[0];
                            }
                            if (event.anim.indexOf(":", null) < 0) {
                                spd = 1.0;
                            } else {
                                spd = Std.parseFloat(event.anim.split(":")[1]);
                            }
                            if (event.animMode == null) {
                                events.push(LoreEvent.LE_Anim(aid, spd, false, false));
                            } else {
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
                                    heroLib = Assets.getHeroLib(pr.Game.ME.hero.getSkinInfo());
                                    if (aid == null) {
                                        var37 = heroLib.currentGroup;
                                    } else {
                                        var37 = heroLib.groups.get(aid);
                                    }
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
                if (e._level == null) {
                    var41 = null;
                } else {
                    if (e._level == null) {
                        var42 = null;
                    } else {
                        var42 = e._level.map;
                    }
                    var41 = var42.getRoomAt(e.cx, e.cy);
                }
                if (var41 == this.r && !this.allEvents.exists(e.customId)) {
                    e.visible = false;
                }
            }
        }
    }

    public function removeEventLine(eid: String, from: LoreEvent): Void {
        var events: Array<LoreEvent> = cast this.allEvents.get(eid);
        var start: Int = 0;
        var i: Int = 0;
        for (e in events) {
            if (e == LoreEvent.LE_CdbLineStart) {
                start = i;
            }
            if (e == from) {
                break;
            }
            i++;
        }
        events.splice(start, i - start + 1);
    }

    public function onCreateExaminable(custId: String, exam: en.inter.Examinable): Bool {
        return true;
    }

    public function onExaminableActivation(eid: String, e: en.inter.Examinable, by: en.Hero): Void {
        var var11: Room;
        var var13: LevelMap;
        var var24: Bool;
        var var145: Bool;
        var var28: Bool;
        var dhElementsCount2: Int;
        var var36: Float;
        var var237: tool.DecisionHelper.DecisionElement;
        var var253: tool.DecisionHelper.DecisionElement;
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        if (e._level == null) {
            var11 = null;
        } else {
            if (e._level == null) {
                var13 = null;
            } else {
                var13 = e._level.map;
            }
            var11 = var13.getRoomAt(e.cx, e.cy);
        }
        userStory.markLoreRoomAsVisited(var11.rTemplate);
        this.hero = by;
        var xs: Array<Int> = [e.cx];
        var gy: Int = this.get_lMap().getGroundY(e.cx, e.cy);
        var lMap3: LevelMap = this.get_lMap();
        var var86: Int = e.cx - 1;
        if (!(var86 < 0 || var86 >= lMap3.wid || gy < 0 || gy >= lMap3.hei || lMap3.collisions[var86 + gy * lMap3.wid] & 1 != 0)) {
            var lMap: LevelMap = this.get_lMap();
            var var103: Int = e.cx - 1;
            var24 = var103 < 0 || var103 >= lMap.wid || gy + 1 < 0 || gy + 1 >= lMap.hei || lMap.collisions[var103 + (gy + 1) * lMap.wid] & 1 != 0;
        } else {
            var24 = false;
        }
        if (var24) {
            xs.push(e.cx - 1);
        }
        var lMap4: LevelMap = this.get_lMap();
        var var128: Int = e.cx + 1;
        if (var128 >= 0 && var128 < lMap4.wid && gy >= 0 && gy < lMap4.hei) {
            var145 = lMap4.collisions[var128 + gy * lMap4.wid] & 1 != 0;
        } else {
            var145 = true;
        }
        if (!var145) {
            var lMap2: LevelMap = this.get_lMap();
            var var149: Int = e.cx + 1;
            var28 = var149 < 0 || var149 >= lMap2.wid || gy + 1 < 0 || gy + 1 >= lMap2.hei || lMap2.collisions[var149 + (gy + 1) * lMap2.wid] & 1 != 0;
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
                var36 = (cast(dh.all[var219].item, Int) : Int) - by.cx;
                var237 = dh.all[var219];
                var237.score += -(var36 < 0.0 ? -var36 : var36);
            }
        }
        var dhElementsCount4: Int = dh.elementsCount;
        for (var244 in 0...dhElementsCount4) {
            if (!dh.all[var244].out) {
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
            this.gc.cm.__add((__anon_32501).bind(__ClosureCtx_18144.Ctx(by, standX, this)), 0, null);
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
        var var45: Float;
        var get3: tool.Cooldown.CdInst;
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
                var45 = Math.ffloor(var19 / e.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var45 >= get3.frames || !false) {
                    if (var45 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var45;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var45);
                            cd2.fastCheck.set(226492416, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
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
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null), 600, null), 0, null);
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.get_viewport().shakeS(0.0, 0.5, 0.25), 600, null), 0, null);
                    this.gc.cm.__add((__anon_32533).bind(__ClosureCtx_18168.Ctx(by, this)), 0, null);
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), 0.6, null, null), 850, null), 0, null);
                    this.gc.cm.__add(() -> this.gc.cm.__addParallel(() -> this.get_viewport().shakeS(0.0, 0.5, 0.25), 850, null), 0, null);
                    this.gc.cm.__add((__anon_32539).bind(__ClosureCtx_18168.Ctx(by, this)), 0, null);
                case LE_DisableCdbLine:
                    this.gc.cm.__add(() -> this.removeEventLine(eid, event), 0, null);
                case LE_DestroyExaminable:
                    this.gc.cm.__add(() -> e.destroy(), 0, null);
                    this.gc.cm.__add(() -> events.remove(event), 0, null);
                case LE_Pause(t):
                    this.gc.cm.__add(() -> {
        var var5: (Void -> Void) = (__anon_32545).bind(this.gc.signal);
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
        var byCd: tool.Cooldown = by.cd;
        var var18: Float = Math.ffloor(0.15 * by.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = byCd.fastCheck.get(538968064);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    byCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    byCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(538968064, var18);
                    byCd.fastCheck.set(538968064, cdInst);
                    byCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.gc.cm.__add(() -> by.lookAt(e), 0, null);
    }

    public function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        var var59: Int;
        var glow: HSprite;
        var var341: pr.Level;
        var eCx: Int;
        var var347: Float;
        var eCy: Int;
        var var353: Float;
        var var75: (Void -> Float);
        var var77: ((Float) -> Void);
        var _tween: Tween;
        var bp: en.loot.Blueprint;
        var bp1: en.loot.Blueprint;
        var e1: en.inter.npc.SoulKnightBug;
        var delay: Float;
        var c: Null<Int>;
        var altar: en.deco.HLDAltar;
        var gc2: GameCinematic;
        var gcTw2: Tweenie;
        var var844: (Void -> Dynamic);
        var var845: (Void -> Float);
        var var846: ((Dynamic) -> Void);
        var var847: ((Float) -> Void);
        var var857: Null<Float>;
        var var859: Null<Float>;
        var level2: pr.Level;
        var altarCd: tool.Cooldown;
        var altarCd2: tool.Cooldown;
        var var882: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get2: Dynamic;
        var var113: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var corpse: en.deco.TerrariaSoulsEaterCorpse;
        var h: en.Hero = pr.Game.ME.hero;
        switch (id) {
            case "blasphemousDropEvent":
                h.delayer.addS(null, () -> {
        var item: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "FaceFlask", e.cx, e.cy + 2);
        this.get_fx().impact((item.cx + item.xr) * 24.0, (item.cy + item.yr) * 24.0 - item.hei * 0.5 - 12.0, 20, 16777215, 1.0);
        this.get_fx().impact((item.cx + item.xr) * 24.0, (item.cy + item.yr) * 24.0 - item.hei * 0.5 - 12.0, 20, 16777215, 1.0);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_spear.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/chain_bottle3.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        return;
    }, 0.5);
            case "blasphemousLightEvent":
                this.get_fx().attackAnnounce(h);
                this.get_fx().impact((h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, 30, 11723977, 1.0);
                this.get_fx().crush(e.cx * 24 + 12, e.cy * 24 + 24, 11723977, null);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/crypt_light.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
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
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
                this.get_fx().bloodHitFree((h.cx + h.xr) * 24.0 + h.dir * 30, h.get_headY() + 5.0, -h.dir);
            case "codgCurseEvent":
                h._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/curse_end.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
                var hSprite: HSprite = new HSprite(friendAtlas, "update26_loreroomCurseofTheDeadGodsEyeGlowV2", 0, null);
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
                var hSprite2: HSprite = new HSprite(friendAtlas, "update26_loreroomCurseofTheDeadGodsEyeGlowV2", 0, null);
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
                    glow = glows[var59];
                    var59++;
                    var341 = h._level;
                    h._level.scroller.addChildAt(glow, Const.DP_ROOM_BACK_FX);
                    glow.blendMode = h2d.BlendMode.Add;
                    eCx = e.cx;
                    var347 = e.cx * 24 + 1;
                    eCy = e.cy;
                    var353 = e.cy * 24 + 1;
                    glow.posChanged = true;
                    glow.x = var347;
                    glow.posChanged = true;
                    glow.y = var353;
                }
                h._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_drop_potion.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
                var var74: (Void -> Dynamic) = () -> glows[1].alpha;
                if (var74 == null) {
                    var75 = null;
                } else {
                    var75 = () -> cast(var74(), Float);
                }
                var var76: ((Dynamic) -> Void) = (_setV) -> glows[1].alpha = cast(_setV, Float);
                var77 = var76;
                _tween = Tweenie.inlineL357(gcTw, var75, var77, null, 0.0, cast 1000);
                this.level.lDisp.addDecoLight(e.cx * 24 + 1, e.cy * 24 - 2.5, "SkulLightPurple");
                this.level.lDisp.addDecoLight(e.cx * 24 + 1, e.cy * 24 - 3.5, "SkulLightPurple");
                h.curse(1, null, true);
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "MachetePistol", e.cx + h.dir, e.cy + 1);
            case "codgKickEvent":
                h.delayer.addS(null, () -> this.onCustomEvent("hitWood", e), 0.55);
            case "codgPrepareCurseEvent":
                this.get_fx().surprise(h, null);
                h.bump(-h.dir * 0.06, 0.0, null);
                h._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/lore_room_quake.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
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
                    this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/active/active_etheral_door_deploy.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                }
            case "dropSoulKnightBlueprints":
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("MagicBow")) {
                    bp = new en.loot.Blueprint(this.level, e.cx, e.cy, "MagicBow");
                    bp.init();
                }
                if (!pr.Game.ME.user.itemMeta.hasRevealedItem("SoulKnight")) {
                    bp1 = new en.loot.Blueprint(this.level, e.cx + e.dir, e.cy, "SoulKnight");
                    bp1.init();
                }
                var59 = 0;
                var var56: Array<en.inter.npc.SoulKnightBug> = pr.Level.inlineL41(this.level.entitiesByClass, 8961);
                while (true) {
                    if (var59 >= var56.length) {
                        break;
                    }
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
                h._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_pollo.wav", hxd.res.Sound) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 2.0, null, null);
            case "hit":
                this.get_viewport().bumpDir(h.dir, null);
                this.get_viewport().shakeS(0.2, 0.4, 1.0);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
            case "hitHard":
                this.get_viewport().bumpDir(h.dir, null);
                this.get_viewport().shakeS(0.2, 0.4, 1.0);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_kick_hit.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
            case "hitWood":
                this.get_viewport().bumpDir(h.dir, null);
                this.get_viewport().shakeS(0.5, 0.3, 1.0);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/door_knock.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
                this.get_fx().knockDoor((h.cx + h.xr) * 24.0 + h.dir * 45, (h.cy + h.yr) * 24.0 - 28.0, -h.dir);
            case "hkDropEvent":
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "PureNail", e.cx, e.cy);
            case "hkHealEvent":
                h.heal(h.maxLife);
                h._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/magic_cast1.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null);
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
                    altar.startPulse(1.0, 1.0, 0.0, (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_potion_loop.wav", hxd.res.Sound) : hxd.res.Sound), 15.0, 1.8);
                    gc2 = this.gc;
                    gcTw2 = this.gc.tw;
                    var844 = () -> this.level.scroller.glitchAmount;
                    if (var844 == null) {
                        var845 = null;
                    } else {
                        var845 = () -> cast(var844(), Float);
                    }
                    var846 = (_setV) -> this.level.scroller.glitchAmount = cast(_setV, Float);
                    var847 = var846;
                    _tween = gcTw2.create_(var845, var847, cast 0, 1.0, TType.TLoop, 1500.0);
                    var857 = 0.4;
                    var859 = 0.6;
                    if (var859 == null) {
                        var859 = 0.1;
                    }
                    if (var857 == null) {
                        var857 = 0.35;
                    }
                    level2 = this.level;
                    this.get_fx().customMask(16744616, cast(var857, Float), 0.04, cast(var859, Float), cast(var859, Float) * 1.5, null);
                    altar.setGlitch(true);
                    altarCd = altar.cd;
                    altarCd2 = altar.cd;
                    var882 = Math.ffloor(10.0 * altar.cd.baseFps * 1000.0) / 1000.0;
                    fastCheck2 = altarCd.fastCheck;
                    get2 = altarCd.fastCheck.get(847249408);
                    var113 = get2;
                    if (var113 != null && var882 < var113.frames && false) {
                        continue;
                    }
                    if (var882 <= 0.0 && var113 != null) {
                        if (var113 != null) {
                            cdList2 = cast altarCd.cdList;
                            altarCd.cdList.remove(var113);
                            var113.frames = 0.0;
                            altarCd.fastCheck.remove(var113.k);
                        }
                    } else {
                        if (var113 != null) {
                            var113.frames = var882;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(847249408, var882);
                            fastCheck3 = altarCd.fastCheck;
                            altarCd.fastCheck.set(847249408, cdInst);
                            altarCd.cdList.push(cdInst);
                        }
                    }
                }
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_glitch2.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_giant_glitch3.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/active_denialwave.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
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
                    altar.startPulse(0.58325, 0.0, 0.0, (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_shielder_loop1.wav", hxd.res.Sound) : hxd.res.Sound), 0.25, 2.5);
                }
            case "hotlineCarEvent":
                tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "BaseballBat", e.cx, e.cy - 1);
            case "hotlineKickEvent":
                h.delayer.addS(null, () -> {
        this.get_viewport().bumpDir(h.dir, null);
        this.get_viewport().shakeS(0.2 * h.dir, 0.4, 1.0);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_kick_hit.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/hit_broadsword.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        h.bump(-h.dir * 0.04, 0.0, null);
        return;
    }, 0.55);
            case "hotlinePhoneEvent":
                this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_hotlinemiami.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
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
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/hit_flesh.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_metal_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_wood_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_tombstone_hit3.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_bomber_stomp_hit.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        return;
    }, 1.0);
            case "skulKickEvent":
                h.delayer.addS(null, () -> {
        this.get_viewport().bumpDir(h.dir, null);
        this.get_viewport().shakeS(0.2, 0.4, 1.0);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_skull_bone_hit.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/hit_broadsword.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
        this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_wood_hit_floor.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, null, null);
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
                this.level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_terraria_sword.wav", hxd.res.Sound) : hxd.res.Sound), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast 1, null, null);
            case "terrariaDropItem":
                var var1077: Int = 0;
                var var1082: Array<en.deco.TerrariaSoulsEaterCorpse> = pr.Level.inlineL41(this.level.entitiesByClass, 31092);
                while (true) {
                    if (var1077 >= var1082.length) {
                        break;
                    }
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
        var i: tool.InventItem;
        var e1: en.inter.ItemDrop;
        var var28: Int;
        var var46: Int;
        for (l in this.r.loots) {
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
                var var26: LootType = LootType.MoneyGold(v);
                drops.push(var26);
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
        var var11: Room;
        var var12: LevelMap;
        for (e in (cast pr.Level.inlineL41(this.level.entitiesByClass, 6498) : Array<en.inter.Examinable>)) {
            if (e._level == null) {
                var11 = null;
            } else {
                if (e._level == null) {
                    var12 = null;
                } else {
                    var12 = e._level.map;
                }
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
        var var10: pr.Game;
        var ftime2: Float;
        var q1: Float;
        for (e in this.pulsing) {
            var10 = pr.Game.ME;
            ftime2 = var10.ftime;
            q1 = (Math.cos(var10.ftime * 0.05) + 1.0) * 0.5;
            e.alpha = 0.1 + q1 * 0.9;
        }
    }

    public function fixedUpdate(): Void {
        var var49: Bool;
        var hero3: en.Hero;
        var ptX: Float;
        var ptY: Float;
        var var58: Float;
        var var66: Float;
        var var72: Float;
        var ptX2: Float;
        var ptY2: Float;
        var var75: Float;
        var var77: Float;
        var hero4: en.Hero;
        var var30: Bool;
        var hero5: en.Hero;
        var var126: Bool;
        var cd2: tool.Cooldown;
        var var138: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (!this.cd.fastCheck.exists(-1749024768) && pr.Game.ME.hero != null) {
            var hero2: en.Hero = pr.Game.ME.hero;
            var49 = hero2.life > 0 && !hero2.destroyed;
        } else {
            var49 = false;
        }
        if (var49) {
            for (pt in this.blinkers) {
                hero3 = pr.Game.ME.hero;
                if (hero3 != null) {
                    ptX = pt.x;
                    ptY = pt.y;
                    var58 = (hero3.cx + hero3.xr) * 24.0;
                    var66 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                    var72 = Math.sqrt((var58 - ptX) * (var58 - ptX) + (var66 - ptY) * (var66 - ptY));
                } else {
                    ptX2 = pt.x;
                    ptY2 = pt.y;
                    var75 = cast(null, Float);
                    var77 = cast(null, Float);
                    var72 = Math.sqrt((ptX2 - var75) * (ptX2 - var75) + (ptY2 - var77) * (ptY2 - var77));
                }
                if (var72 <= 192.0 && pr.Game.ME.hero.sightCheckCase(Std.int(pt.x / 24.0), Std.int(pt.y / 24.0), false, null)) {
                    if (pr.Game.ME.hero.dir == 1) {
                        hero4 = pr.Game.ME.hero;
                        var30 = pt.x >= (hero4.cx + hero4.xr) * 24.0;
                    } else {
                        var30 = false;
                    }
                    if (!var30) {
                        if (pr.Game.ME.hero.dir == -1) {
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
                    cd2 = this.cd;
                    var138 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1749024768);
                    if (get2 == null || var138 >= get2.frames || !false) {
                        if (var138 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var138;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1749024768, var138);
                                cd2.fastCheck.set(-1749024768, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    this.get_fx().loreHint(pt.x, pt.y, 3117023, 1.0);
                    this.level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/lore_room_ping.wav", hxd.res.Sound) : hxd.res.Sound), pt.x, pt.y, null, null, null);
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
        var visible2: Bool;
        for (sprite in this.sprites) {
            if (sprite != null) {
                sprite.set_visible(this.visible);
            }
        }
        for (emitter in this.emitters) {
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
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var ofString2: haxe.io.Bytes;
        var var83: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var get2: Array<LoreEvent>;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var var129: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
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
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var37;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var37);
                @:privateAccess out5.pos += 4;
            }
            for (var70 in var13) {
                if (var70 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var70, null);
                    var83 = ofString2.length + 1;
                    if (var83 >= 0 && var83 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var83;
                    } else {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var83);
                        @:privateAccess out9.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                get2 = cast allEvents2.get(var70);
                if (get2 == null) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b8 = (@:privateAccess out10.b);
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    var129 = get2.length + 1;
                    if (var129 >= 0 && var129 < 128) {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b9 = (@:privateAccess out11.b);
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var129;
                    } else {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b10 = (@:privateAccess out12.b);
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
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
        var var18: haxe.ds.StringMap<Array<LoreEvent>>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var49: Int;
        var var51: Int;
        var k0: String;
        var input4: haxe.io.Bytes;
        var inPos4: Int;
        var var66: Int;
        var var68: Int;
        var v0: Array<LoreEvent>;
        var var76: Int;
        var doUnserialize2: LoreEvent;
        this.cd = (cast __ctx.getRef(tool.Cooldown, tool.Cooldown.__clid) : tool.Cooldown);
        this.r = (cast __ctx.getRef(Room, Room.__clid) : Room);
        this.level = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var15: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var38: Int = input2.get(inPos2);
        if (var38 == 128) {
            var38 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var45: Int = var38;
        if (var38 == 0) {
            var18 = null;
        } else {
            var18 = new haxe.ds.StringMap<Array<LoreEvent>>();
            while (true) {
                var45--;
                if (var45 <= 0) {
                    break;
                }
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var49 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var51 = input3.get(inPos3);
                if (var51 == 128) {
                    var51 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var51 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var51 - 1, null);
                    __ctx.inPos += var51 - 1;
                }
                input4 = __ctx.input;
                inPos4 = __ctx.inPos;
                var66 = inPos4;
                __ctx.inPos = inPos4 + 1;
                var68 = input4.get(inPos4);
                if (var68 == 128) {
                    var68 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var68 == 0) {
                    v0 = null;
                } else {
                    var76 = var68 - 1;
                    v0 = ([] : Array<LoreEvent>);
                    for (var29 in 0...var76) {
                        doUnserialize2 = hxbit.enumSer.Macros.Level_LoreEvent.doUnserialize(__ctx);
                        v0[var29] = doUnserialize2;
                    }
                }
                var18.set(k0, v0);
            }
        }
        this.allEvents = var18;
    }

    public static function __anon_32460(x: __ClosureCtx_18120): Void {
        (switch (x) { case __ClosureCtx_18120.Ctx(_, _, __param): __param; }).get_fx().candleFire((switch (x) { case __ClosureCtx_18120.Ctx(__param, _, _): __param; }), (switch (x) { case __ClosureCtx_18120.Ctx(_, __param, _): __param; }));
    }

    public static function __anon_32461(e: __ClosureCtx_18122): Void {
        var var10: Bool;
        var var54: CdInst;
        var cd2: Cooldown = (switch (e) { case __ClosureCtx_18122.Ctx(__param, _, _, _, _, _): __param; }).cd;
        var var32: Float = 0.03 * (switch (e) { case __ClosureCtx_18122.Ctx(__param, _, _, _, _, _): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(239075328)) {
            var10 = true;
        } else {
            var var35: Float = Math.ffloor(var32 * 1000.0) / 1000.0;
            var var14: CdInst = cd2._getCdObject(239075328);
            if (var14 == null || var35 >= var14.frames || !false) {
                if (var35 <= 0.0) {
                    if (var14 != null) {
                        cd2.cdList.remove(var14);
                        var14.frames = 0.0;
                        var14.cb = null;
                        cd2.fastCheck.remove(var14.k);
                    }
                } else {
                    cd2.fastCheck.set(239075328, true);
                    if (var14 != null) {
                        var14.frames = var35;
                    } else {
                        cd2.cdList.push(new CdInst(239075328, var35));
                    }
                }
                if (null != null) {
                    if (var35 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var54 = cd2._getCdObject(239075328);
                        if (var54 == null) {
                            throw 'cannot bind onComplete(${239075328}): cooldown ${239075328} isn\'t running';
                        }
                        var54.cb = null;
                    }
                }
            }
            var10 = false;
        }
        if (!var10) {
            (switch (e) { case __ClosureCtx_18122.Ctx(_, __param, _, _, _, _): __param; }).get_fx().cliffCuveBubble((switch (e) { case __ClosureCtx_18122.Ctx(__param, _, _, _, _, _): __param; }).x + cast((switch (e) { case __ClosureCtx_18122.Ctx(_, _, _, _, __param, _): __param; }), Float), (switch (e) { case __ClosureCtx_18122.Ctx(__param, _, _, _, _, _): __param; }).y + cast((switch (e) { case __ClosureCtx_18122.Ctx(_, _, _, _, _, __param): __param; }), Float), (switch (e) { case __ClosureCtx_18122.Ctx(_, _, __param, _, _, _): __param; }), (switch (e) { case __ClosureCtx_18122.Ctx(_, _, _, __param, _, _): __param; }), true, (switch (e) { case __ClosureCtx_18122.Ctx(_, __param, _, _, _, _): __param; }).get_fx().bgAddSb, (switch (e) { case __ClosureCtx_18122.Ctx(_, __param, _, _, _, _): __param; }).get_fx().bgDisplaceSb);
        }
    }

    public static function __anon_32462(x: __ClosureCtx_18120): Void {
        (switch (x) { case __ClosureCtx_18120.Ctx(_, _, __param): __param; }).get_fx().groundFire((switch (x) { case __ClosureCtx_18120.Ctx(__param, _, _): __param; }), (switch (x) { case __ClosureCtx_18120.Ctx(_, __param, _): __param; }));
    }

    public static function __anon_32501(by: __ClosureCtx_18144): Void {
        (switch (by) { case __ClosureCtx_18144.Ctx(_, _, __param): __param; }).gc.heroWalkUntil((switch (by) { case __ClosureCtx_18144.Ctx(__param, _, _): __param; }), (cast((switch (by) { case __ClosureCtx_18144.Ctx(_, __param, _): __param; }), Int) + 0.5) * 24.0, null, 2.0, null);
    }

    public static function __anon_32502(): Void {
    }

    public static function __anon_32505(): Void {
    }

    public static function __anon_32517(): Void {
    }

    public static function __anon_32533(by: __ClosureCtx_18168): Void {
        (switch (by) { case __ClosureCtx_18168.Ctx(_, __param): __param; }).gc.cm.__addParallel(() -> (switch (by) { case __ClosureCtx_18168.Ctx(_, __param): __param; }).get_fx().knockDoor(((switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).cx + (switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).dir * 20, ((switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).cy + (switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).dir), 600, null);
    }

    public static function __anon_32539(by: __ClosureCtx_18168): Void {
        (switch (by) { case __ClosureCtx_18168.Ctx(_, __param): __param; }).gc.cm.__addParallel(() -> (switch (by) { case __ClosureCtx_18168.Ctx(_, __param): __param; }).get_fx().knockDoor(((switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).cx + (switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).xr) * 24.0 + (switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).dir * 20, ((switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).cy + (switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).yr) * 24.0 - 60.0, -(switch (by) { case __ClosureCtx_18168.Ctx(__param, _): __param; }).dir), 850, null);
    }

    public static function __anon_32545(f: ((String) -> Void)): Void {
        f("pause");
    }

    public static function __anon_32546(): Void {
    }
}
