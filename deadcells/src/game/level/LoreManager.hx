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

class LoreManager implements hxbit.Serializable {
    public var sprites: Array<HSprite>;
    public var emitters: Array<Emitter>;
    public var lights: Array<PointLight>;
    public var _dataCache: Rows.LoreRoomRow;
    @:s public var cd: tool.Cooldown;
    @:s public var r: LoreManagerRoom;
    @:s public var level: pr.Level;
    @:s public var allEvents: haxe.ds.StringMap<Array<level.LoreEvent>>;
    public var blinkers: Array<tool.FPoint>;
    public var pulsing: Array<HSprite>;
    public var visible: Bool;
    public var lastCuveMaster: HSprite = null;
    public var hero: en.Hero;
    public var gc: GameCinematic;
    public var oldDebug: Bool = false;

    public function new(l: pr.Level, r: Room) {
        this.r = r;
        this.level = l;
        this.level.loreManagers.push(this);
        this.allEvents = new haxe.ds.StringMap();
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
        var activeCond: (Void -> Bool);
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
        var rpListeInf: Array<{ var cx:Float; var cy:Float; var wid:Null<Float>; var hei:Null<Float>; var id:String; }> = cast this.get_data().fxEmitters;
        for (eInf in rpListeInf) {
            var rFlags: hxbit.EnumFlagsProxy<level.RoomFlag> = this.r.flags;
            var value: Int = rFlags.toInt();
            var x: Float = if (value & 4 != 0) (this.r.x + this.r.wid - eInf.cx) * 24.0 else (this.r.x + eInf.cx) * 24.0;
            var y: Float = (this.r.y + eInf.cy) * 24.0;
            var fx2: Fx = this.get_fx();
            var e = new Emitter(eInf.id + eid++, 60);
            e.x = x;
            e.y = y;
            e.tickS = 0.06;
            e.padding = 100;
            fx2.emitters.push(e);
            activeCond = () -> {
        var viewport: Viewport = fx2.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding: Int = e.padding;
                if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) { return false; }
                if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) { return false; }
                return true;
    };
            e.activeCond = activeCond;
            var eInfId: String = eInf.id;
            switch (eInfId) {
                case "candle":
                    e.onUpdate = (function(): Void {
                        this.get_fx().candleFire(x, y);
                    });
                case "cuveBubble":
                    var width1: Int = 65;
                    var height1: Int = 104;
                    var offsetX: Null<Float> = if (this.r.flags.toInt() & 4 != 0) -cast(eInf.wid, Float) - width1 else eInf.wid;
                    var offsetY: Null<Float> = eInf.hei;
                    e.onUpdate = (function(): Void {
                        var cd2: Cooldown = e.cd;
                        var value3: Float = 0.03 * e.cd.baseFps;
                        var flag: Bool;
                        if (cd2.fastCheck.exists(239075328)) {
                            flag = true;
                        } else {
                            cd2._setCd(239075328, value3, false, null);
                            flag = false;
                        }
                        if (!flag) {
                            this.get_fx().cliffCuveBubble(e.x + cast(offsetX, Float), e.y + cast(offsetY, Float), width1, height1, true, this.get_fx().bgAddSb, this.get_fx().bgDisplaceSb);
                        }
                    });
                case "fire":
                    e.onUpdate = (function(): Void {
                        this.get_fx().groundFire(x, y);
                    });
                case "flies":
                    e.onUpdate = () -> {
        var fx: Fx = this.get_fx();
        var value4: Float = (eInf.wid == null ? 20.0 : cast(eInf.wid, Float) * 0.5 * 24.0);
        var activeCond: Float = e.x + Math.random() * value4 * (Std.random(2) * 2 - 1);
                    var rpHeight = eInf.hei == null ? 20.0 : cast(eInf.hei, Float) * 0.5 * 24.0;
        fx.flies(activeCond, e.y + Math.random() * rpHeight * (Std.random(2) * 2 - 1), null, null);
        return;
    };
                case "hollowKnightFireflies":
                    e.onUpdate = () -> {
        var fx: Fx = this.get_fx();
        var value4: Float = (eInf.wid == null ? 20.0 : cast(eInf.wid, Float) * 0.5 * 24.0);
        var activeCond: Float = e.x + Math.random() * value4 * (Std.random(2) * 2 - 1);
                    var rpHeight = eInf.hei == null ? 20.0 : cast(eInf.hei, Float) * 0.5 * 24.0;
        fx.hollowKnightFireflies(activeCond, e.y + Math.random() * rpHeight * (Std.random(2) * 2 - 1), null, null);
        return;
    };
                case "hollowKnightSoulBubbles":
                    var width: Null<Float> = eInf.wid;
                    var height: Null<Float> = eInf.hei;
                    e.onUpdate = () -> {
        var emitters: Bool;
        var cd2: Cooldown = e.cd;
        var cd3: Cooldown = e.cd;
        var value5: Float = (0.3 + Math.random() * 0.5) * cd3.baseFps;
        if (cd2.fastCheck.exists(239075328)) {
            emitters = true;
        } else {
            cd2._setCd(239075328, value5, false, null);
            emitters = false;
        }
        if (!emitters) {
            var value6: Float = cast(eInf.wid, Float) * 24.0;
            var offsetX: Float = Math.random() * value6;
            var value7: Float = cast(eInf.hei, Float) * 24.0;
            var offsetY: Float = Math.random() * value7;
            this.get_fx().hollowKnightSoulBubbles(e.x + offsetX, e.y - offsetY);
        }
        return;
    };
                case "riskOfRainTPDots":
                    e.tickS = 0.15;
                    e.onUpdate = function(): Void { this.get_fx().riskOfRainTPDots(e.x, e.y); };
                case "smoke":
                    e.onUpdate = () -> {
        var fx: Fx = this.get_fx();
        var value4: Float = (eInf.wid == null ? 40.0 : cast(eInf.wid, Float) * 0.5 * 24.0);
        var value8: Float = e.x + Math.random() * value4 * (Std.random(2) * 2 - 1);
                    var rpHeight = eInf.hei == null ? 20.0 : cast(eInf.hei, Float) * 0.5 * 24.0;
        fx.smellSmokeXY(value8, e.y + Math.random() * rpHeight * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 9874783, cast -1);
        return;
    };
            }
            this.emitters.push(e);
        }
        var rpListsInf: Array<{ var blendMode: Int; var cx: Float; var cy: Float; var depth: Int; @:optional var flags: Null<Int>; @:optional var frame: Null<Int>; @:optional var layerConf: String; @:optional var light: String; var offsetX: Float; var offsetY: Float; @:optional var spriteId: String; }> = cast this.get_data().sprites;
        for (sInf in rpListsInf) {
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
        var none: h2d.BlendMode;
        var cfg: { @:optional var gradientName: String; @:optional var gradientScale: Null<Float>; @:optional var layer: String; @:optional var lightDepth: Null<Float>; var lightType: Int; };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var glow: GlowKey;
        var s: HSprite;
        var fx: HSpriteBE;
        var glowShader: GlowKey;
        var list: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var frame: Null<Int> = sInf.frame != null ? sInf.frame : 0;
        if ((Main.ME == null || Main.ME.options.noBlood != false) && cast(sInf.flags, Int) & 1 << (0 : Int) != 0) {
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
        var obj: Dynamic;
        var flag: Bool;
        if (atlas != null) {
            var frame2 = cast(frame, Int);
            flag = !(spriteName != null && frame2 >= 0 && atlas.groups.exists(spriteName) && (atlas.groups.get(spriteName) : LibGroup).frames.length > frame2);
        } else {
            flag = true;
        }
        if (flag) {
            return false;
        }
        var e: HSprite = null;
        var flag2: Bool;
        flag2 = (Main.ME == null || Main.ME.options.noBlood != false) && {
            var str: String = "" + spriteName + "_noblood";
            var frame2 = cast(frame, Int);
            if (!(str != null && frame2 >= 0 && atlas.groups.exists(str))) {
                false;
            } else {
                var group: LibGroup = atlas.groups.get(str);
                group.frames.length > frame2 && group.frames[frame2] != null;
            }
        };
        var sprite: HSprite;
        if (flag2) {
            var frame3: Null<Int> = frame;
            var rpSmooth: Null<Bool> = null;
            var rpParent: h2d.Object = null;
            if (frame == null) {
                frame3 = 0;
            }
            sprite = new HSprite(atlas, "" + spriteName + "_noblood", frame3);
            if (rpParent != null) {
                rpParent.addChild(sprite);
            }
            var pivot2: SpritePivot = sprite.pivot;
            pivot2.centerFactorX = 0.0;
            pivot2.centerFactorY = 0.0;
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (rpSmooth != null) {
                sprite.smooth = rpSmooth;
            }
            e = sprite;
        } else {
            var frame4: Null<Int> = frame;
            var rpSmooth: Null<Bool> = null;
            var rpParent: h2d.Object = null;
            if (frame == null) {
                frame4 = 0;
            }
            sprite = new HSprite(atlas, spriteName, frame4);
            if (rpParent != null) {
                rpParent.addChild(sprite);
            }
            var pivot3: SpritePivot = sprite.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (rpSmooth != null) {
                sprite.smooth = rpSmooth;
            }
            e = sprite;
        }
        this.sprites.push(e);
        switch (sInf.depth) {
            case 0:
                if (sInf.layerConf == null) {
                    this.level.scroller.addChildAt(sprite, Const.DP_ROOM_MAIN_BACK);
                } else {
                    var levelScroller: h2d.Layers = this.level.scroller;
                    var sInfLayerConf: String = sInf.layerConf;
                    var layer:Int = switch ((sInfLayerConf : RecoveryCases.LoreLayer)) {
                        case "BackgroundFar":
                            Const.DP_BACKGROUND;
                        case "BackgroundNear":
                            Const.DP_BACKGROUND;
                        case "MainAction":
                            Const.DP_ROOM_MAIN_BACK;
                        case "MainBack":
                            Const.DP_ROOM_BACK;
                        case "MainBackProps":
                            Const.DP_ROOM_BACK_DECO;
                        case "MainBackWalls":
                            Const.DP_ROOM_WALLS;
                        case "MainFrontWalls":
                            Const.DP_FOREGROUND;
                        case "MainFrontWallsFX":
                            Const.DP_FOREGROUND_FX;
                        case "MainProps":
                            Const.DP_ROOM_MAIN_BACK;
                    };
                    levelScroller.addChildAt(sprite, layer);
                }
            case 1:
                this.level.scroller.addChildAt(sprite, Const.DP_ROOM_BACK_DECO);
            case 2:
                this.level.scroller.addChildAt(sprite, Const.DP_ROOM_MAIN_FX);
        }
        if ((this.r.flags.toInt() & 4) != 0) {
            sprite.posChanged = true;
            var value = this.r.x + this.r.wid;
            @:bypassAccessor sprite.x = (value - sInf.cx) * 24.0;
            sprite.posChanged = true;
            @:bypassAccessor sprite.scaleX = -1.0;
        } else {
            sprite.posChanged = true;
            var value = this.r.x;
            @:bypassAccessor sprite.x = (value + sInf.cx) * 24.0;
        }
        e.posChanged = true;
        @:bypassAccessor e.y = (this.r.y + sInf.cy) * 24.0;
        switch ((sInf.blendMode : SwitchCases.PartCase)) {
            case 0:
                none = h2d.BlendMode.None;
            case 1:
                none = h2d.BlendMode.Add;
            case 2:
                none = h2d.BlendMode.Alpha;
        }
        e.blendMode = none;
        if (e.blendMode == h2d.BlendMode.None) {
            var levelLDisp: LevelDisp = this.level.lDisp;
            levelLDisp.applyLayerConf(sprite, sInf.layerConf == null ? "MainAction" : sInf.layerConf);
            if (sInf.layerConf != null) {
                cfg = this.level.lDisp.getLayerConf(sInf.layerConf);
                if (cfg != null && cfg.lightType != 0 && atlas != null) {
                    var normalMapTexture: h3d.mat.Texture = atlas.getNormalMapFromSprite(sprite);
                    if (normalMapTexture != null) {
                        sprite.addOrUpdateNormalMapTexture(normalMapTexture);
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
            @:bypassAccessor l.x = sprite.x + sInf.offsetX * 24.0 * sprite.scaleX;
            l.posChanged = true;
            @:bypassAccessor l.y = sprite.y + sInf.offsetY * 24.0;
        }
        switch (spriteName) {
            case "archAdd":
                this.pulsing.push(sprite);
            case "bodyStackBig", "bodyStackBig_noblood", "corpses":
                colorsData = [{ inner: 16744576, outer: 16711680, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() }];
                glow = new GlowKey(colorsData);
                (cast sprite.addShader(glow) : GlowKey);
            case "candleLoreA":
                this.blinkers.push(new tool.FPoint(sprite.x + 12.0 * sprite.scaleX, sprite.y + 12.0));
                var n: Null<Int> = 999999;
                var rpParent: h2d.Object = null;
                if (n == null) {
                    n = 99999;
                }
                var rpSmooth:Null<Bool> = null;
                s = new HSprite(atlas, "fxCandleLoreA", 0);
                if (rpParent != null) {
                    rpParent.addChild(s);
                }
                var sPivot: SpritePivot = s.pivot;
                sPivot.centerFactorX = 0.0;
                sPivot.centerFactorY = 0.0;
                sPivot.usingFactor = true;
                sPivot.isUndefined = false;
                if (rpSmooth != null) {
                    s.smooth = rpSmooth;
                }
                s.get_anim().play("fxCandleLoreA", n, null);
                s.get_anim().genSpeed = 0.25;
                this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN);
                s.blendMode = h2d.BlendMode.Add;
                s.posChanged = true;
                @:bypassAccessor s.scaleX = e.scaleX;
                s.posChanged = true;
                @:bypassAccessor s.x = e.x;
                s.posChanged = true;
                @:bypassAccessor s.y = e.y;
                this.sprites.push(s);
            case "candleLoreB":
                this.blinkers.push(new tool.FPoint(sprite.x + 12.0 * sprite.scaleX, sprite.y + 12.0));
                var n2: Null<Int> = 999999;
                var rpParent: h2d.Object = null;
                if (n2 == null) {
                    n2 = 99999;
                }
                var rpSmooth:Null<Bool> = null;
                s = new HSprite(atlas, "fxCandleLoreB", 0);
                if (rpParent != null) {
                    rpParent.addChild(s);
                }
                var sPivot2: SpritePivot = s.pivot;
                sPivot2.centerFactorX = 0.0;
                sPivot2.centerFactorY = 0.0;
                sPivot2.usingFactor = true;
                sPivot2.isUndefined = false;
                if (rpSmooth != null) {
                    s.smooth = rpSmooth;
                }
                s.get_anim().play("fxCandleLoreB", n2, null);
                s.get_anim().genSpeed = 0.25;
                this.level.scroller.addChildAt(s, Const.DP_ROOM_MAIN);
                s.blendMode = h2d.BlendMode.Add;
                s.posChanged = true;
                @:bypassAccessor s.scaleX = e.scaleX;
                s.posChanged = true;
                @:bypassAccessor s.x = e.x;
                s.posChanged = true;
                @:bypassAccessor s.y = e.y;
                this.sprites.push(s);
            case "cliffLR5Alcove":
                var spriteBatch = this.get_fx().bgAddSb;
                try {
                    spriteBatch = cast(this.level.lDisp, Cliff).sbAddWalls;
                } catch (obj:Dynamic) {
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
                {
                    var x = sprite.x;
                    var iPoint: h2d.col.IPoint;
                    if (!sprite.destroyed && sprite.lib != null && sprite.groupName != null && sprite.frameData != null) {
                        var frameData2: FrameData = sprite.frameData;
                        sprite.rawTile.setPosition(frameData2.x, frameData2.y);
                        sprite.rawTile.setSize(frameData2.wid, frameData2.hei);
                        var realX:Float = frameData2.realX;
                        var realY2: Float = frameData2.realY;
                        var realWid2: Float = frameData2.realWid;
                        var realHei2: Float = frameData2.realHei;
                        iPoint = new h2d.col.IPoint();
                        var rpPivot = sprite.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            @:bypassAccessor iPoint.x = -Std.int(sprite.pivot.coordX + realX);
                            @:bypassAccessor iPoint.y = -Std.int(sprite.pivot.coordY + realY2);
                        } else {
                            var rpPivot = sprite.pivot;
                            if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                                @:bypassAccessor iPoint.x = -Std.int(realWid2 * sprite.pivot.centerFactorX + realX);
                                @:bypassAccessor iPoint.y = -Std.int(realHei2 * sprite.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var realX:Float = sprite.rawTile.width;
                        var rawTileHeight: Float = sprite.rawTile.height;
                        iPoint = new h2d.col.IPoint();
                        var rpPivot = sprite.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            @:bypassAccessor iPoint.x = -Std.int(sprite.pivot.coordX);
                            @:bypassAccessor iPoint.y = -Std.int(sprite.pivot.coordY);
                        } else {
                            var rpPivot = sprite.pivot;
                            if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                                @:bypassAccessor iPoint.x = -Std.int(realX * sprite.pivot.centerFactorX);
                                @:bypassAccessor iPoint.y = -Std.int(rawTileHeight * sprite.pivot.centerFactorY);
                            }
                        }
                    }
                    sprite.rawTile.dx = iPoint.x;
                    sprite.rawTile.dy = iPoint.y;
                    var realX = x + sprite.rawTile.width * (this.r.flags.toInt() & 4 != 0 ? -0.5 : 0.5);
                    var y2: Float = sprite.y;
                    var iPoint2: h2d.col.IPoint;
                    if (!sprite.destroyed && sprite.lib != null && sprite.groupName != null && sprite.frameData != null) {
                        var frameData3: FrameData = sprite.frameData;
                        sprite.rawTile.setPosition(frameData3.x, frameData3.y);
                        sprite.rawTile.setSize(frameData3.wid, frameData3.hei);
                        var realX2: Float = frameData3.realX;
                        var realY3: Float = frameData3.realY;
                        var realWid3: Float = frameData3.realWid;
                        var realHei3: Float = frameData3.realHei;
                        iPoint2 = new h2d.col.IPoint();
                        var rpPivot = sprite.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            @:bypassAccessor iPoint2.x = -Std.int(sprite.pivot.coordX + realX2);
                            @:bypassAccessor iPoint2.y = -Std.int(sprite.pivot.coordY + realY3);
                        } else {
                            var rpPivot = sprite.pivot;
                            if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                                @:bypassAccessor iPoint2.x = -Std.int(realWid3 * sprite.pivot.centerFactorX + realX2);
                                @:bypassAccessor iPoint2.y = -Std.int(realHei3 * sprite.pivot.centerFactorY + realY3);
                            }
                        }
                    } else {
                        var rawTileWidth: Float = sprite.rawTile.width;
                        var rawTileHeight2: Float = sprite.rawTile.height;
                        iPoint2 = new h2d.col.IPoint();
                        var rpPivot = sprite.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            @:bypassAccessor iPoint2.x = -Std.int(sprite.pivot.coordX);
                            @:bypassAccessor iPoint2.y = -Std.int(sprite.pivot.coordY);
                        } else {
                            var rpPivot = sprite.pivot;
                            if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                                @:bypassAccessor iPoint2.x = -Std.int(rawTileWidth * sprite.pivot.centerFactorX);
                                @:bypassAccessor iPoint2.y = -Std.int(rawTileHeight2 * sprite.pivot.centerFactorY);
                            }
                        }
                    }
                    sprite.rawTile.dx = iPoint2.x;
                    sprite.rawTile.dy = iPoint2.y;
                    @:bypassAccessor fx.x = realX;
                    @:bypassAccessor fx.y = y2 + sprite.rawTile.height;
                }
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var animManager: AnimManager = fx._animManager;
                if (!animManager.destroyed && animManager.stack.length > 0) {
                    animManager.stack[animManager.stack.length - 1].speed = 0.5;
                }
            case "drunkHurler":
                colorsData = [{ inner: 16711849, outer: 16737536 }];
                glowShader = new GlowKey(colorsData);
                (cast sprite.addShader(glowShader) : GlowKey);
            case "flyingSwordCandles":
                var spriteBatch = this.get_fx().bgAddSb;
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
                if (this.r.flags.toInt() & 4 != 0) {
                    @:bypassAccessor fx.scaleX = -1.0;
                }
                @:bypassAccessor fx.x = sprite.x;
                @:bypassAccessor fx.y = sprite.y;
                if (fx._animManager == null) {
                    fx._animManager = new AnimManager(fx);
                    if (fx.batch != null) {
                        fx.batch.hasUpdate = true;
                    }
                    if (fx.onAnimManAlloc != null) {
                        fx.onAnimManAlloc(fx._animManager);
                    }
                }
                var animManager2: AnimManager = fx._animManager;
                if (!animManager2.destroyed && animManager2.stack.length > 0) {
                    animManager2.stack[animManager2.stack.length - 1].speed = 0.25;
                }
                var offset: Int = 0;
                if (this.r.flags.toInt() & 4 != 0) {
                    var iPoint3: h2d.col.IPoint;
                    if (!sprite.destroyed && sprite.lib != null && sprite.groupName != null && sprite.frameData != null) {
                        var frameData4: FrameData = sprite.frameData;
                        sprite.rawTile.setPosition(frameData4.x, frameData4.y);
                        sprite.rawTile.setSize(frameData4.wid, frameData4.hei);
                        var x:Float = frameData4.realX;
                        var realX:Float = frameData4.realY;
                        var realWid4: Float = frameData4.realWid;
                        var realHei4: Float = frameData4.realHei;
                        iPoint3 = new h2d.col.IPoint();
                        var rpPivot = sprite.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            @:bypassAccessor iPoint3.x = -Std.int(sprite.pivot.coordX + x);
                            @:bypassAccessor iPoint3.y = -Std.int(sprite.pivot.coordY + realX);
                        } else {
                            var rpPivot = sprite.pivot;
                            if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                                @:bypassAccessor iPoint3.x = -Std.int(realWid4 * sprite.pivot.centerFactorX + x);
                                @:bypassAccessor iPoint3.y = -Std.int(realHei4 * sprite.pivot.centerFactorY + realX);
                            }
                        }
                    } else {
                        var x:Float = sprite.rawTile.width;
                        var realX:Float = sprite.rawTile.height;
                        iPoint3 = new h2d.col.IPoint();
                        var rpPivot = sprite.pivot;
                        if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                            @:bypassAccessor iPoint3.x = -Std.int(sprite.pivot.coordX);
                            @:bypassAccessor iPoint3.y = -Std.int(sprite.pivot.coordY);
                        } else {
                            var rpPivot = sprite.pivot;
                            if (!rpPivot.isUndefined && rpPivot.usingFactor) {
                                @:bypassAccessor iPoint3.x = -Std.int(x * sprite.pivot.centerFactorX);
                                @:bypassAccessor iPoint3.y = -Std.int(realX * sprite.pivot.centerFactorY);
                            }
                        }
                    }
                    sprite.rawTile.dx = iPoint3.x;
                    sprite.rawTile.dy = iPoint3.y;
                    offset = -sprite.rawTile.width;
                }
                this.level.lDisp.addDecoLight(sprite.x + 24.0 + offset, sprite.y + 24.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 168.0 + offset, sprite.y + 24.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 288.0 + offset, sprite.y + 24.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 24.0 + offset, sprite.y + 72.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 168.0 + offset, sprite.y + 72.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 288.0 + offset, sprite.y + 72.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 24.0 + offset, sprite.y + 120.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 168.0 + offset, sprite.y + 120.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 288.0 + offset, sprite.y + 120.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 24.0 + offset, sprite.y + 192.0, "TumulusCandle");
                this.level.lDisp.addDecoLight(sprite.x + 288.0 + offset, sprite.y + 192.0, "TumulusCandle");
            case "flyingSwordColoneD", "flyingSwordColoneG":
                colorsData = [{ inner: cast(this.level.map.infos.props.propsInnerGlow, Int), outer: this.level.map.infos.props.propsOuterGlow }];
                glowShader = new GlowKey(colorsData);
                (cast sprite.addShader(glowShader) : GlowKey);
            case "loreBrewer_machine":
                var glowAnimationMask: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("rgbCloud.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
                colorsData = [{ inner: 1954782, animationTextureMask: glowAnimationMask, animationScale: new h3d.Vector(5.0 / glowAnimationMask.width, 5.0 / glowAnimationMask.height) }];
                glowShader = new GlowKey(colorsData);
                (cast sprite.addShader(glowShader) : GlowKey);
            case "loreDispenser":
                var info: Rows.MobRow = Data.mob.byId.get("Hurler");
                colorsData = [{ inner: cast(info.glowInnerColor, Int), outer: info.glowOuterColor }];
                glowShader = new GlowKey(colorsData);
                (cast sprite.addShader(glowShader) : GlowKey);
            case "swLoreRoomAltar", "swLoreRoomCandles", "swLoreRoomChalice", "swLoreRoomMural", "swLoreRoomMural_noblood":
                if (frame == 1 || spriteName == "swLoreRoomCandles" && frame == 2) {
                    colorsData = [{ inner: 7667712, outer: 13828131, animationTextureMask: (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture() }];
                    glow = new GlowKey(colorsData);
                    (cast sprite.addShader(glow) : GlowKey);
                }
            default:
                if (this.isCliffCuve(sInf)) {
                    this.level.scroller.under(sprite);
                    if (this.isCliffCuveMaster(sInf)) {
                        this.lastCuveMaster = sprite;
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

    public function get_data(): Rows.LoreRoomRow {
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
                            aid = (event.anim.indexOf(":", null) < 0 ? event.anim : event.anim.split(":")[0]);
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
                                    aid = (event.anim.indexOf(":", null) < 0 ? event.anim : event.anim.split(":")[0]);
                                    var heroLib: SpriteLib;
                                    heroLib = Assets.getHeroLib(pr.Game.ME.hero.getSkinInfo());
                                    var currentGroup: LibGroup = (aid == null ? heroLib.currentGroup : heroLib.groups.get(aid));
                                    events.push(LoreEvent.LE_Pause(currentGroup.anim.length / 30.0));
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
                var roomAt: Room;
                if (e._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                    roomAt = levelMap.getRoomAt(e.cx, e.cy);
                }
                if (roomAt == this.r && !this.allEvents.exists(e.customId)) {
                    e.visible = false;
                }
            }
        }
    }

    public function removeEventLine(eid: String, from: LoreEvent): Void {
        var events = (cast this.allEvents : haxe.ds.StringMap<Array<LoreEvent>>).get(eid);
        var start: Int = 0;
        var i: Int = 0;
        for (e in events) {
            if (e == LoreEvent.LE_CdbLineStart) {
                start = i;
            }
            if (e != from) {
                i++;
            } else {
                break;
            }
        }
        events.splice(start, i - start + 1);
    }

    public function onCreateExaminable(custId: String, exam: en.inter.Examinable): Bool {
        return true;
    }

    public function onExaminableActivation(eid: String, e: en.inter.Examinable, by: en.Hero): Void {
        var userStory: tool.StoryManager = pr.Game.ME.user.story;
        userStory.markLoreRoomAsVisited((e._level == null ? null : (e._level == null ? null : e._level.map).getRoomAt(e.cx, e.cy)).rTemplate);
        this.hero = by;
        var xs: Array<Int> = [e.cx];
        var gy: Int = this.get_lMap().getGroundY(e.cx, e.cy);
        var lMap3: LevelMap = this.get_lMap();
        var n: Int = e.cx - 1;
        var hasColl: Bool;
        if (!(lMap3.hasColl(n, gy))) {
            var lMap: LevelMap = this.get_lMap();
            var n2: Int = e.cx - 1;
            hasColl = lMap.hasColl(n2, gy + 1);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            xs.push(e.cx - 1);
        }
        var lMap4: LevelMap = this.get_lMap();
        var n4: Int = e.cx + 1;
        var flag: Bool = (n4 >= 0 && n4 < lMap4.wid && gy >= 0 && gy < lMap4.hei ? lMap4.collisions[n4 + gy * lMap4.wid] & 1 != 0 : true);
        var hasColl2: Bool;
        if (!flag) {
            var lMap2: LevelMap = this.get_lMap();
            var n5: Int = e.cx + 1;
            hasColl2 = lMap2.hasColl(n5, gy + 1);
        } else {
            hasColl2 = false;
        }
        if (hasColl2) {
            xs.push(e.cx + 1);
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast xs : Array<Dynamic>));
        if (e.examineFrom == 2) {
            for (i2 in 0...dh.elementsCount) {
                if (!dh.all[i2].out) {
                    if (cast(dh.all[i2].item, Int) < e.cx) {
                        dh.all[i2].out = true;
                    }
                }
            }
        } else {
            if (e.examineFrom == 1) {
                for (i3 in 0...dh.elementsCount) {
                    if (!dh.all[i3].out) {
                        var rpDecision = cast(dh.all[i3].item, Int);
                        if (e.cx < rpDecision) {
                            dh.all[i3].out = true;
                        }
                    }
                }
            }
        }
        for (i4 in 0...dh.elementsCount) {
            if (!dh.all[i4].out) {
                var value: Float = (cast(dh.all[i4].item, Int) : Int) - by.cx;
                var all: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i4];
                all.score += -(value < 0.0 ? -value : value);
            }
        }
        for (i5 in 0...dh.elementsCount) {
            if (!dh.all[i5].out) {
                var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i5];
                all2.score += (cast(dh.all[i5].item, Int) != e.cx ? 2.0 : 0.0);
            }
        }
        var standX: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
        var groundY: Int = this.get_lMap().getGroundY(cast(standX, Int), e.cy);
        if (groundY != by.cy) {
            standX = by.cx;
        }
        var events:Array<LoreEvent> = (cast this.allEvents : haxe.ds.StringMap<Array<LoreEvent>>).get(eid);
        by.cancelMainSkills(null);
        by.cancelVelocities();
        by.interruptHeroSkills();
        this.gc = new GameCinematic();
        this.gc.cm.__beginNewQueue();
        this.gc.cm.__add(function(): Void { this.get_viewport().track(e, null); }, 0, null);
        if (by.cx != standX) {
            this.gc.cm.__add((function(): Void { this.gc.heroWalkUntil(by, (cast(standX, Int) + 0.5) * 24.0, null, (null : (Void -> Void))); }), 0, null);
            this.gc.cm.__add(function(): Void {
            }, 0, "");
        } else {
            this.gc.cm.__add(function(): Void { by.xr = 0.5; }, 0, null);
        }
        this.gc.cm.__add(function(): Void { by.lookAt(e); }, 0, null);
        this.gc.cm.__add(function(): Void {
        }, 100, null);
        if (e.cy == gy) {
            this.gc.cm.__add(function(): Void { by.spr.get_anim().play("crouchInteract", null, null).stopOnLastFrame(); }, 0, null);
        } else {
            this.gc.cm.__add(function(): Void { by.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
        }
        for (event in events) {
            this.gc.cm.__add(function(): Void { e.closeAllTexts(); }, 0, null);
            switch (event) {
                case LE_CdbLineStart:
                case LE_ChangeLabel(l):
                    this.gc.cm.__add(function(): Void { e.setTip(l); }, 0, null);
                case LE_Look(at, opp):
                    if (at != null) {
                        if (at == "right") {
                            this.gc.cm.__add(function() {
                        var rpDir = 1;
        if (by.onDirChange != null && by.dir != rpDir) {
            by.onDirChange(rpDir);
        }
        @:bypassAccessor by.dir = rpDir;
    }, 0, null);
                        } else {
                            if (at == "left") {
                                this.gc.cm.__add(function() {
                        var rpDir = -1;
        if (by.onDirChange != null && by.dir != rpDir) {
            by.onDirChange(rpDir);
        }
        @:bypassAccessor by.dir = rpDir;
    }, 0, null);
                            } else {
                                this.gc.cm.__add(() -> {
        var n3: Int = (opp ? -1 : 1);
        var examinable: en.inter.Examinable = this.getExaminable(at);
        var dir = examinable == null ? by.dir : ((by.cx + by.xr) * 24.0 > (examinable.cx + examinable.xr) * 24.0 ? -1 : 1);
        var lMap2: Int = (n3 * dir >= 0 ? 1 : -1);
        if (by.onDirChange != null && by.dir != lMap2) {
            by.onDirChange(lMap2);
        }
        @:bypassAccessor by.dir = lMap2;
        return;
    }, 0, null);
                            }
                        }
                    } else {
                        this.gc.cm.__add(() -> {
        var n3: Int = (opp ? -1 : 1);
        var dir2 = e == null ? by.dir : ((by.cx + by.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
        var lMap2: Int = (n3 * dir2 >= 0 ? 1 : -1);
        if (by.onDirChange != null && by.dir != lMap2) {
            by.onDirChange(lMap2);
        }
        @:bypassAccessor by.dir = lMap2;
        return;
    }, 0, null);
                    }
                case LE_Text(s, c, speech):
                    if (speech) {
                        this.gc.cm.__add(function(): Void { this.get_fx().speech(e); }, 0, null);
                        this.gc.cm.__add(() -> {
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var get4: String = Lang.t.get(s, null);
        var life: Int = e.life;
        if (life > 0 && !e.destroyed) {
            e.say(get4, null, null, null);
            if (e.lastSay != null) {
                var cd2: tool.Cooldown = e.cd;
                var cd3: tool.Cooldown = e.cd;
                get2 = e.cd.fastCheck.get(226492416);
                var frames: Float;
                if (get2 == null) {
                    frames = 0.0;
                } else {
                    frames = get2.frames;
                }
                cd2._setF(226492416, frames / e.cd.baseFps * 0.7 * cd3.baseFps, false);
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
                    this.gc.cm.__add(function(): Void {
                    }, 0, "");
                case LE_InvItem(i):
                    this.gc.cm.__add(() -> {
        var itemDrop: en.inter.ItemDrop = new en.inter.ItemDrop(this.level, by.cx, by.cy, i, true, false);
        itemDrop.init();
        itemDrop.dx = 0.0;
        return;
    }, 0, null);
                    this.gc.cm.__add(function(): Void { events.remove(event); }, 0, null);
                case LE_Gold(v):
                    this.gc.cm.__add(function(): Void { this.onDropGold(e, v); }, 0, null);
                    this.gc.cm.__add(function(): Void { events.remove(event); }, 0, null);
                case LE_GlobalRoomLoot:
                    this.gc.cm.__add(function(): Void { this.onDropLoot(e, by, null); }, 0, null);
                    this.gc.cm.__add(function(): Void { events.remove(event); }, 0, null);
                case LE_ExaminableLoot(eid1):
                    this.gc.cm.__add(function(): Void { this.onDropLoot(e, by, eid1); }, 0, null);
                    this.gc.cm.__add(function(): Void { events.remove(event); }, 0, null);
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
        var play: AnimManager = by.spr.get_anim().play(id, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        return;
    }, 0, null);
                        } else {
                            this.gc.cm.__add(() -> {
        var play: AnimManager = by.spr.get_anim().play(id, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        return;
    }, 0, null);
                        }
                    }
                    if (id == "knocking") {
                    this.gc.cm.__add(function(): Void { this.gc.cm.__addParallel(function(): Void { this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.8, null, null); }, 600, null); }, 0, null);
                    this.gc.cm.__add(function(): Void { this.gc.cm.__addParallel(() -> this.get_viewport().shakeS(0.0, 0.5, 0.25), 600, null); }, 0, null);
                    this.gc.cm.__add((function(): Void { this.gc.cm.__addParallel(() -> this.get_fx().knockDoor((by.cx + by.xr) * 24.0 + by.dir * 20, (by.cy + by.yr) * 24.0 - 60.0, -by.dir), 600, null); }), 0, null);
                    this.gc.cm.__add(function(): Void { this.gc.cm.__addParallel(function(): Void { this.level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_knock.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.6, null, null); }, 850, null); }, 0, null);
                    this.gc.cm.__add(function(): Void { this.gc.cm.__addParallel(() -> this.get_viewport().shakeS(0.0, 0.5, 0.25), 850, null); }, 0, null);
                    this.gc.cm.__add((function(): Void { this.gc.cm.__addParallel(() -> this.get_fx().knockDoor((by.cx + by.xr) * 24.0 + by.dir * 20, (by.cy + by.yr) * 24.0 - 60.0, -by.dir), 850, null); }), 0, null);
                    }
                case LE_DisableCdbLine:
                    this.gc.cm.__add(function(): Void { this.removeEventLine(eid, event); }, 0, null);
                case LE_DestroyExaminable:
                    this.gc.cm.__add(function(): Void { e.destroy(); }, 0, null);
                    this.gc.cm.__add(function(): Void { events.remove(event); }, 0, null);
                case LE_Pause(t):
                    this.gc.cm.__add(() -> {
                        var rpSignal = this.gc.signal;
                        var rpSignal2: (Void -> Void) = () -> rpSignal("pause");
        this.level.delayer.addS(null, rpSignal2, t);
        return;
    }, 0, null);
                    this.gc.cm.__add(function(): Void {
                    }, 0, "pause");
                case LE_CustomLoreEvent(id1):
                    this.gc.cm.__add(function(): Void { this.onCustomEvent(id1, e); }, 0, null);
            }
        }
        this.gc.cm.__add(function(): Void { e.closeAllTexts(); }, 0, null);
        this.gc.cm.__add(function(): Void { this.get_viewport().track(by, null); }, 0, null);
        this.gc.cm.__add(function(): Void { this.gc.destroyed = true; }, 0, null);
        this.gc.cm.__add(function(): Void { by.cancelVelocities(); }, 0, null);
        this.gc.cm.__add(function(): Void { by.spr.get_anim().stopWithStateAnims(); }, 0, null);
        this.gc.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        by.cd._setF(538968064, 0.15 * by.cd.baseFps, false);
    }, 0, null);
        this.gc.cm.__add(function(): Void { by.lookAt(e); }, 0, null);
    }

    public function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        var h: en.Hero = pr.Game.ME.hero;

        var fn: ((Float) -> Void);
        var _tween: Tween;
        var bp: en.loot.Blueprint;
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
                var value: Null<Float> = 0.4;
                var value2: Null<Float> = 0.6;
                if (value2 == null) {
                    value2 = 0.1;
                }
                if (value == null) {
                    value = 0.35;
                }
                this.get_fx().customMask(16762496, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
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
                var centerFactorX: Null<Float> = 0.5;
                var centerFactorY: Null<Float> = 0.5;
                var rtSpriteSmooth54: Null<Bool> = null;
                var rtSpriteParent54: h2d.Object = null;
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                var hSprite: HSprite = new HSprite(friendAtlas, "update26_loreroomCurseofTheDeadGodsEyeGlowV2", 0);
                if (rtSpriteParent54 != null) {
                    rtSpriteParent54.addChild(hSprite);
                }
                var pivot2: SpritePivot = hSprite.pivot;
                pivot2.centerFactorX = cast(centerFactorX, Float);
                pivot2.centerFactorY = cast(centerFactorY, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (rtSpriteSmooth54 != null) {
                    hSprite.smooth = rtSpriteSmooth54;
                }
                var centerFactorX2: Null<Float> = 0.5;
                var centerFactorY2: Null<Float> = 0.5;
                var rtSpriteSmooth74: Null<Bool> = null;
                var rtSpriteParent74: h2d.Object = null;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX2 == null) {
                    centerFactorX2 = 0.0;
                }
                var hSprite2: HSprite = new HSprite(friendAtlas, "update26_loreroomCurseofTheDeadGodsEyeGlowV2", 0);
                if (rtSpriteParent74 != null) {
                    rtSpriteParent74.addChild(hSprite2);
                }
                var pivot3: SpritePivot = hSprite2.pivot;
                pivot3.centerFactorX = cast(centerFactorX2, Float);
                pivot3.centerFactorY = cast(centerFactorY2, Float);
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                if (rtSpriteSmooth74 != null) {
                    hSprite2.smooth = rtSpriteSmooth74;
                }
                var glows: Array<HSprite> = [hSprite, hSprite2];
                for (glow in glows) {
                    h._level.scroller.addChildAt(glow, Const.DP_ROOM_BACK_FX);
                    glow.blendMode = h2d.BlendMode.Add;
                    var x: Float;
                    x = e.cx * 24 + 1;
                    var y: Float;
                    y = e.cy * 24 + 1;
                    glow.x = x;
                    glow.y = y;
                }
                h._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_collector_drop_potion.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                var value3: Null<Float> = 0.4;
                var value4: Null<Float> = 0.6;
                if (value4 == null) {
                    value4 = 0.1;
                }
                if (value3 == null) {
                    value3 = 0.35;
                }
                this.get_fx().customMask(15715583, cast(value3, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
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
                var inlineL41: Array<en.inter.npc.SoulKnightBug> = pr.Level.inlineL41(this.level.entitiesByClass, 8961);
                for (e1 in inlineL41) {
                    e1.onBlueprintsDropped();
                }
            case "dropTrident":
                pr.Game.ME.user.itemMeta.unlockItem("Trident");
                var tridentItem: tool.InventItem = tool.InventItem.fromItem("Trident", this.get_lMap().lootLevel);
                var ig: ItemGen = new ItemGen(Std.random(999999), false);
                ig.generateStats(tridentItem, pr.Game.ME.user, 0, true, true, (null : Array<String>));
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
                var c: Null<Int> = (healSkill != null && healSkill.skillInfos.props.color != null ? healSkill.skillInfos.props.color : 13006047);
                FlashLight.create(h._level, (h.cx + h.xr) * 24.0, (h.cy + h.yr) * 24.0 - h.hei * 0.5, cast(c, Int), 288.0, cast 2, 0.5, null);
                var n: Int = cast(c, Int);
                var hue: { var b: Int; var g: Int; var r: Int; } = Color.hue({ r: n >> 16 & 255, g: n >> 8 & 255, b: n & 255 }, 0.2);
                h.setHeadMode(tool.HeadMode.Fire(cast(c, Int), hue.r << 16 | hue.g << 8 | hue.b), 0.75, null);
                this.get_fx().multiFlashBangS(cast(c, Int), 0.15, 0.1, 0.6);
                this.get_fx().flaskHeal(h, cast(c, Int));
            case "hldActivateEvent":
                this.get_fx().attackAnnounce(h);
                h.bump(-h.dir * 0.1, 0.0, null);
                var inlineL41_2: Array<en.deco.HLDAltar> = pr.Level.inlineL41(this.level.entitiesByClass, 36249);
                for (altar in inlineL41_2) {
                    altar.playSound = false;
                    altar.startPulse(1.0, 1.0, 0.0, (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/rtc_collector_potion_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), 15.0, 1.8);

                    _tween = this.gc.tw.create_(function(): Dynamic { return this.level.scroller.glitchAmount; }, function(_setV: Dynamic): Void { this.level.scroller.glitchAmount = cast(_setV, Float); }, cast 0, 1.0, TType.TLoop, 1500.0);
                    var value5: Null<Float>;
                    value5 = 0.4;
                    var value6: Null<Float>;
                    value6 = 0.6;
                    if (value6 == null) {
                        value6 = 0.1;
                    }
                    if (value5 == null) {
                        value5 = 0.35;
                    }
                    this.get_fx().customMask(16744616, cast(value5, Float), 0.04, cast(value6, Float), cast(value6, Float) * 1.5, null);
                    altar.setGlitch(true);
                    var altarCd: tool.Cooldown;
                    altarCd = altar.cd;
                    var frames: Float;
                    frames = Math.ffloor(10.0 * altar.cd.baseFps * 1000.0) / 1000.0;
                    var get2: Dynamic;
                    get2 = altarCd.fastCheck.get(#if deadcells_windows 849346560 #else 847249408 #end);
                    var get3: tool.Cooldown.ToolCdInst;
                    get3 = get2;
                    if (get3 != null && frames < get3.frames && false) {
                        continue;
                    }
                    if (frames <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            altarCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            altarCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(#if deadcells_windows 849346560 #else 847249408 #end, frames);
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
                var inlineL41_3: Array<en.deco.HLDAltar> = pr.Level.inlineL41(this.level.entitiesByClass, 36249);
                for (altar in inlineL41_3) {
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
                var newDir: Int = -1;
                if (h.onDirChange != null && h.dir != newDir) {
                    h.onDirChange(newDir);
                }
                @:bypassAccessor h.dir = newDir;
            case "lookRight":
                var newDir: Int = 1;
                if (h.onDirChange != null && h.dir != newDir) {
                    h.onDirChange(newDir);
                }
                @:bypassAccessor h.dir = newDir;
            case "saveGame":
                Main.ME.writeSave();
                var value7: Null<Float> = 0.4;
                var value8: Null<Float> = 0.6;
                if (value8 == null) {
                    value8 = 0.1;
                }
                if (value7 == null) {
                    value7 = 0.35;
                }
                this.get_fx().customMask(16007990, cast(value7, Float), 0.04, cast(value8, Float), cast(value8, Float) * 1.5, null);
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
                var n2: Int = 0;
                var inlineL41_4: Array<en.deco.TerrariaSoulsEaterCorpse> = pr.Level.inlineL41(this.level.entitiesByClass, 31092);
                while (true) {
                    if (n2 >= inlineL41_4.length) {
                        break;
                    }
                    var corpse: en.deco.TerrariaSoulsEaterCorpse;
                    corpse = inlineL41_4[n2];
                    n2++;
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
            switch ((l : RoomLoot)) {
                case LoreEventGlobalDrop(i):
                    if (examinableId != null) {
                        continue;
                    }
                    var e1 = new en.inter.ItemDrop(this.level, e.cx, e.cy, i, true, false);
                    e1.init();
                    e1.dx = 0.12 * (by == null ? e1.dir : ((e1.cx + e1.xr) * 24.0 > (by.cx + by.xr) * 24.0 ? -1 : 1));
                case LoreEventExaminableDrop(i, eid):
                    if (examinableId == null || eid != examinableId) {
                        continue;
                    }
                    var e1 = new en.inter.ItemDrop(this.level, e.cx, e.cy, i, true, false);
                    e1.init();
                    e1.dx = 0.12 * (by == null ? e1.dir : ((e1.cx + e1.xr) * 24.0 > (by.cx + by.xr) * 24.0 ? -1 : 1));
                default:
            }
        }
    }

    public function onDropGold(e: en.inter.Examinable, v: Int): Void {
        var stacks: Int = (v < 15 ? v : 15);
        var value: Float = v / stacks;
        var stack: Int = Const.getIdealMobTier(Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))));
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
            var roomAt: Room;
            if (e._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                roomAt = levelMap.getRoomAt(e.cx, e.cy);
            }
            if (roomAt == this.r && e.customId == custId) {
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
        var value: Float = this.r.x * 24;
        var value2: Float = this.r.y * 24;
        this.set_visible(!(viewport.x + (viewport.wid >> 1) + (cast 100) < value) && !(value + this.r.wid * 24 < viewport.x - (viewport.wid >> 1) - (cast 100)) && !(viewport.y + (viewport.hei >> 1) + (cast 100) < value2) && !(value2 + this.r.hei * 24 < viewport.y - (viewport.hei >> 1) - (cast 100)));
        return this.visible;
    }

    public function preUpdate(dt: Float): Void {
        this.cd.update(dt);
    }

    public function postUpdate(dt: Float): Void {
        for (e in this.pulsing) {
            var me: pr.Game;
            me = pr.Game.ME;
            var ftime: Float;
            ftime = me.ftime;
            var q1: Float;
            q1 = (Math.cos(me.ftime * 0.05) + 1.0) * 0.5;
            e.alpha = 0.1 + q1 * 0.9;
        }
    }

    public function fixedUpdate(): Void {
        var flag: Bool;
        if (!this.cd.fastCheck.exists(-1749024768) && pr.Game.ME.hero != null) {
            var hero2: en.Hero = pr.Game.ME.hero;
            flag = hero2.life > 0 && !hero2.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            for (pt in this.blinkers) {
                var hero3: en.Hero;
                hero3 = pr.Game.ME.hero;
                var value: Float;
                if (hero3 != null) {
                    var ptX: Float;
                    ptX = pt.x;
                    var ptY: Float;
                    ptY = pt.y;
                    var value2: Float;
                    value2 = (hero3.cx + hero3.xr) * 24.0;
                    var value3: Float;
                    value3 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                    value = Math.sqrt((value2 - ptX) * (value2 - ptX) + (value3 - ptY) * (value3 - ptY));
                } else {
                    var ptX2: Float;
                    ptX2 = pt.x;
                    var ptY2: Float;
                    ptY2 = pt.y;
                    var value4: Null<Float> = null;
                    var value5: Null<Float> = null;
                    value = Math.sqrt((ptX2 - value4) * (ptX2 - value4) + (ptY2 - value5) * (ptY2 - value5));
                }
                var flag2: Bool;
                if (value <= 192.0 && pr.Game.ME.hero.sightCheckCase(Std.int(pt.x / 24.0), Std.int(pt.y / 24.0), (null : Null<Int>))) {
                    var flag3: Bool;
                    if (pr.Game.ME.hero.dir == 1) {
                        var hero4: en.Hero;
                        hero4 = pr.Game.ME.hero;
                        flag3 = pt.x >= (hero4.cx + hero4.xr) * 24.0;
                    } else {
                        flag3 = false;
                    }
                    if (!flag3) {
                        if (pr.Game.ME.hero.dir == -1) {
                            var hero5: en.Hero;
                            hero5 = pr.Game.ME.hero;
                            flag2 = pt.x <= (hero5.cx + hero5.xr) * 24.0;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                } else {
                    flag2 = false;
                }
                if (flag2) {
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
            var visible: Bool;
            visible = this.visible;
            if (visible != emitter.active && !emitter.destroyed) {
                emitter.active = visible;
                if (emitter.active) {
                    emitter.onActivate();
                } else {
                    emitter.onDeactivate();
                }
            }
        }
    }
}
