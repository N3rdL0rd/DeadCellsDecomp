// This file has been completely decompiled.
package en.inter.exit;

import cine.ExitLevelStairs;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;
import shader.NormalMap;
class BgDoor extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.BgDoor);
    public static var __eclids: Array<Int> = [20446, 52268, 47977, 38538];

    public var fxLockFactor: Float;
    public var lockFactor: Float;
    public var shouldServeAsTp: Bool;
    public var grid: HSprite;
    public var sprBg: HSprite;
    public var gadd: HSpriteBE;
    public var slib: SpriteLib;
    public var norm: h3d.mat.Texture;
    public var disableDust: Bool;
    public var runes: Array<HSpriteBE>;
    public var hasGlowLight: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>, shouldServeAsTp: Null<Bool> = false) {
        this.disableDust = false;
        super(lvl, x, y, destLevel, _destName, _destColor);
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 96.0;
        this.shouldServeAsTp = cast(shouldServeAsTp, Bool);
        if (cast(shouldServeAsTp, Bool)) {
            var var10: pr.Level = this._level;
            var10.nbTeleportOpened++;
        }
    }

    public function open(delayMs: Int = 600): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        this.lockFactor = 0.0;
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.fxLockFactor;
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.fxLockFactor = cast(_setV, Float);
        var10 = var9;
        var _tween: Tween = tw2.create_(var8, var10, null, this.lockFactor, TType.TLinear, (delayMs : Float));
    }

    public override function close(delayMs: Int = 1200, offsetMs: Int = 0): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        this.lockFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var9: (Void -> Dynamic) = () -> this.fxLockFactor;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = (_setV) -> this.fxLockFactor = cast(_setV, Float);
        var12 = var11;
        var _tween: Tween = tw2.create_(var10, var12, null, this.lockFactor, TType.TElasticEnd, (delayMs : Float));
        var closeTw: Tween = _tween;
        _tween.delayMs(offsetMs);
        _tween.start(() -> this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_fence_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null));
    }

    public override function initGfx(): Void {
        var var29: h2d.col.IPoint;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var187: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight2: Float;
        var t: String;
        var assetsFx: SpriteLib;
        var lDispSbAddProps: HSpriteBatch;
        var var325: Null<Int>;
        var var327: Null<Float>;
        var var70: Null<Float>;
        var tile2: h2d.Tile;
        var r: HSpriteBE;
        var rPivot: SpritePivot;
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        this.getSlibAndNorm();
        this.fxLockFactor = this.lockFactor;
        var tname: String = this.getDoorName();
        if (tname == "exitDoorCollector") {
            super.initSprite(Assets.common, tname, 0.5, cast 1, layer, true, 0.85, this.norm);
        } else {
            super.initSprite(this.slib, tname, 0.5, cast 1, layer, true, 0.85, this.norm);
        }
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var29 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var29.x = -Std.int(spr2.pivot.coordX + realX2);
                var29.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var29.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var29.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var29 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var29.x = -Std.int(spr2.pivot.coordX);
                var29.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var29.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    var29.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var29.x;
        spr2.rawTile.dy = var29.y;
        if (this.onScreenPadding < spr2.rawTile.width) {
            var spr3: HSprite = this.spr;
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
                frameData3 = spr3.frameData;
                spr3.rawTile.setPosition(frameData3.x, frameData3.y);
                spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
                realX3 = frameData3.realX;
                realY3 = frameData3.realY;
                realWid3 = frameData3.realWid;
                realHei3 = frameData3.realHei;
                var187 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var187.x = -Std.int(spr3.pivot.coordX + realX3);
                    var187.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var187.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                        var187.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                rawTileWidth2 = spr3.rawTile.width;
                rawTileHeight2 = spr3.rawTile.height;
                var187 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var187.x = -Std.int(spr3.pivot.coordX);
                    var187.y = -Std.int(spr3.pivot.coordY);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var187.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                        var187.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                    }
                }
            }
            spr3.rawTile.dx = var187.x;
            spr3.rawTile.dy = var187.y;
            this.onScreenPadding = spr3.rawTile.width;
        }
        this.spr.blendMode = h2d.BlendMode.None;
        this.applyGlowLight();
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var slib2: SpriteLib = this.slib;
        var var261: String = tname + "Background";
        if (var261 != null && 0 >= 0 && slib2.groups.exists(var261) && (slib2.groups.get(var261) : LibGroup).frames.length > 0) {
            this.initBackgroundGfx(tname);
        }
        var gridOffsetX: Float = (this._level.map.id == "Tumulus" ? 0.55 : 0.5);
        var var267: Null<Float> = gridOffsetX;
        var var269: Null<Float> = cast 1;
        if (var269 == null) {
            var269 = 0.0;
        }
        if (var267 == null) {
            var267 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "exitGrid", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var267, Float);
        pivot2.centerFactorY = cast(var269, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.grid = hSprite;
        this._level.scroller.addChildAt(this.grid, layer);
        this.grid.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.grid, "MainBackWalls");
        (cast this.grid.addShader(new NormalMap(this.norm)) : NormalMap);
        var slib3: SpriteLib = this.slib;
        var var298: String = tname + "Background";
        if (var298 != null && 0 >= 0 && slib3.groups.exists(var298) && (slib3.groups.get(var298) : LibGroup).frames.length > 0) {
            this.initBackgroundGfx(tname);
        }
        if (this.shouldServeAsTp) {
            this.runes = ([] : Array<HSpriteBE>);
            var p: Array<Int> = [6, -60];
            var n: Int = 1;
            for (i in 0...n) {
                t = "teleportRune" + String.fromCharCode(65 + i);
                assetsFx = Assets.fx;
                lDispSbAddProps = this._level.lDisp.sbAddProps;
                var325 = 0;
                var327 = 0.5;
                var70 = 0.5;
                if (var70 == null) {
                    var70 = 0.0;
                }
                if (var327 == null) {
                    var327 = 0.0;
                }
                if (var325 == null) {
                    var325 = 0;
                }
                tile2 = lDispSbAddProps.tile;
                if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                    lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
                }
                r = new HSpriteBE(lDispSbAddProps, assetsFx, t, var325);
                rPivot = r.pivot;
                rPivot.centerFactorX = cast(var327, Float);
                rPivot.centerFactorY = cast(var70, Float);
                rPivot.usingFactor = true;
                rPivot.isUndefined = false;
                r.updateTile();
                r.x = (this.cx + this.xr) * 24.0 + p[i << 1];
                r.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + p[(i << 1) + 1];
                this.runes.push(r);
            }
        }
    }

    public override function onApplyOptions(): Void {
        super.onApplyOptions();
        this.disposeGfx();
        this.initGfx();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            if (grid2 != null && grid2.parent != null) {
                grid2.parent.removeChild(grid2);
            }
            this.grid = null;
        }
        this.disableGlowLight();
        if (this.sprBg != null) {
            var sprBg2: HSprite = this.sprBg;
            if (sprBg2 != null && sprBg2.parent != null) {
                sprBg2.parent.removeChild(sprBg2);
            }
            this.sprBg = null;
        }
    }

    public function getSlibAndNorm(): Void {
        this.slib = this._level.slib;
        this.norm = this._level.norm;
    }

    public function getDoorName(): String {
        var dest: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var23: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var tname: String = "exitDoor";
        if (this.destLevel != null) {
            if (this.destLevel == null) {
                dest = null;
            } else {
                get2 = Data.level.byId.get(this.destLevel);
                if ((get2 : Data.Level).transitionTo != null) {
                    var23 = (get2 : Data.Level).transitionTo;
                } else {
                    var23 = get2;
                }
                dest = var23;
            }
            var var24: String = tname + dest.id;
            tname = var24;
            if (var24 == null || 0 < 0 || !this.slib.groups.exists(var24) || (this.slib.groups.get(var24) : LibGroup).frames.length <= 0) {
                tname = "exitDoor";
            }
        } else {
            if (this._level.map.infos.group == 1) {
                tname = "exitDoorCollector";
            }
        }
        return tname;
    }

    public function initBackgroundGfx(tname: String): Void {
        var var3: Null<Float> = 0.5;
        var var6: Null<Float> = cast 1;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var3 == null) {
            var3 = 0.0;
        }
        var hSprite: HSprite = new HSprite(this.slib, tname + "Background", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var3, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.sprBg = hSprite;
        this._level.scroller.addChildAt(this.sprBg, Const.DP_ROOM_WALLS);
        this.sprBg.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.sprBg, "MainBackWalls");
        (cast this.sprBg.addShader(new NormalMap(this.norm)) : NormalMap);
        var sprBg2: HSprite = this.sprBg;
        sprBg2.posChanged = true;
        sprBg2.x = this.spr.x;
        sprBg2.posChanged = true;
        sprBg2.y = this.spr.y;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.grid != null) {
            this.grid.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.gadd != null) {
            this.gadd.visible = !this.isOutOfGame && this.visible;
        }
    }

    public function applyGlowLight(): Void {
        var var18: Float;
        var var22: Float;
        var var28: Float;
        var var33: Float;
        if (this.hasGlowLight) {
            return;
        }
        var light_: tool.EntityLight = super.createConfLight("Exit");
        if (this.destColor != null) {
            var destColor2: Int = cast(this.destColor, Int);
            var var75: Float = (destColor2 >> 16 & 255) * 0.00392156862745098;
            var var80: Float = (destColor2 >> 8 & 255) * 0.00392156862745098;
            var var83: Float = (destColor2 & 255) * 0.00392156862745098;
            var var86: Float = (destColor2 >>> 24) * 0.00392156862745098;
            var var87: Float = var75 * 0.3;
            var var90: Float = var80 * 0.3;
            var var93: Float = var83 * 0.3;
            if (var86 < 0.0) {
                var18 = 0.0;
            } else {
                if (var86 > 1.0) {
                    var18 = 1.0;
                } else {
                    var18 = var86;
                }
            }
            var var100: Int = Std.int(var18 * 255.0 + 0.499) << 24;
            if (var87 < 0.0) {
                var22 = 0.0;
            } else {
                if (var87 > 1.0) {
                    var22 = 1.0;
                } else {
                    var22 = var87;
                }
            }
            var var105: Int = var100 | Std.int(var22 * 255.0 + 0.499) << 16;
            if (var90 < 0.0) {
                var28 = 0.0;
            } else {
                if (var90 > 1.0) {
                    var28 = 1.0;
                } else {
                    var28 = var90;
                }
            }
            var var111: Int = var105 | Std.int(var28 * 255.0 + 0.499) << 8;
            if (var93 < 0.0) {
                var33 = 0.0;
            } else {
                if (var93 > 1.0) {
                    var33 = 1.0;
                } else {
                    var33 = var93;
                }
            }
            var var36: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var36[0] = cast { inner: var111 | Std.int(var33 * 255.0 + 0.499) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var36);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast this.spr.addShader(glow) : GlowKey);
            var destColor3: Int = cast(this.destColor, Int);
            light_.invalidateDebug = true;
            light_.l.setColor(destColor3);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var var123: Null<Int> = 0;
            var var51: Null<Float> = 0.5;
            var var52: Null<Float> = 1.0;
            if (var52 == null) {
                var52 = 0.0;
            }
            if (var51 == null) {
                var51 = 0.0;
            }
            if (var123 == null) {
                var123 = 0;
            }
            if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitDoorLight", var123);
            var pivot2: SpritePivot = hSpriteBE.pivot;
            pivot2.centerFactorX = cast(var51, Float);
            pivot2.centerFactorY = cast(var52, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            hSpriteBE.updateTile();
            this.gadd = hSpriteBE;
            var gadd2: HSpriteBE = this.gadd;
            gadd2.x = (this.cx + this.xr) * 24.0;
            gadd2.y = (this.cy + this.yr) * 24.0;
            var gadd3: HSpriteBE = this.gadd;
            var destColor4: Int = cast(this.destColor, Int);
            var var160: Float = 16777215 >>> 16;
            var var65: Float = var160 + ((destColor4 >>> 16) - var160) * 1.0;
            gadd3.r = Std.int((var65 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0))) / 255.0;
            var var178: Float = 16777215 >>> 8 & 255;
            var var185: Float = var178 + ((destColor4 >>> 8 & 255) - var178) * 1.0;
            gadd3.g = Std.int((var185 > 0.0 ? var185 + 0.5 : (var185 < 0.0 ? var185 - 0.5 : 0.0))) / 255.0;
            var var197: Float = 16777215 & 255;
            var var202: Float = var197 + ((destColor4 & 255) - var197) * 1.0;
            gadd3.b = Std.int((var202 > 0.0 ? var202 + 0.5 : (var202 < 0.0 ? var202 - 0.5 : 0.0))) / 255.0;
            this.gadd.a = 1.0;
        }
        this.hasGlowLight = true;
    }

    public function disableGlowLight(): Void {
        if (this.spr != null) {
            this.spr.removeShader((cast this.spr.getShader(GlowKey) : GlowKey));
        }
        if (this.gadd != null) {
            this.gadd.remove();
        }
        this.hasGlowLight = false;
    }

    public override function fixedUpdate(): Void {
        var var11: Float;
        var var41: Float;
        var var47: Float;
        var var60: Float;
        var var20: Bool;
        super.fixedUpdate();
        if (!this.locked && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo") && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null))) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var11 = 99999.0;
            } else {
                if (gameHero == null) {
                    var41 = 99999.0;
                } else {
                    var47 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var60 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var41 = var47 * var47 + var60 * var60;
                }
                var11 = Math.sqrt(var41);
            }
            var20 = var11 <= 10.0;
        } else {
            var20 = false;
        }
        if (var20 && this.cd.fastCheck.exists(901775360)) {
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(901775360);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.open();
        }
    }

    public override function postUpdate(): Void {
        var f: Int;
        super.postUpdate();
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            grid2.posChanged = true;
            grid2.x = this.spr.x;
            grid2.posChanged = true;
            grid2.y = this.spr.y;
            var l: Int = this.grid.group.anim.length;
            var var9: Int = Math.round(l * (1.0 - this.fxLockFactor));
            var var12: Int = l - 1;
            if (var9 < 0) {
                f = 0;
            } else {
                if (var12 < var9) {
                    f = var12;
                } else {
                    f = var9;
                }
            }
            if (f != this.grid.frame) {
                this.grid.setFrame(f);
            }
        }
        if (this.sprBg != null) {
            var sprBg2: HSprite = this.sprBg;
            sprBg2.posChanged = true;
            sprBg2.x = this.spr.x;
            sprBg2.posChanged = true;
            sprBg2.y = this.spr.y;
        }
        if (this.runes != null && this.runes.length > 0) {
            var diff: Float = this.runes[0].x - this.spr.x;
            for (r in this.runes) {
                r.x -= diff;
            }
        }
        if (this.locked && this.gadd != null) {
            var gadd2: HSpriteBE = this.gadd;
            var a2: Float = gadd2.a;
            var var67: Float = (0.2 - this.gadd.a) * 0.06;
            gadd2.a = a2 + var67;
        }
        if (this.destColor != null && !this.disableDust && !this.locked) {
            this._level.fx.exitDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.destColor, Int));
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            if (grid2 != null && grid2.parent != null) {
                grid2.parent.removeChild(grid2);
            }
        }
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        new ExitLevelStairs(this._level.game, hero, this, this.destLevel);
    }

    public override function getCLID(): Int {
        return en.inter.exit.BgDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var lockFactor2: Float = this.lockFactor;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), lockFactor2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, lockFactor2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var var31: Int = (this.shouldServeAsTp ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out3.b);
        var pos2: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos2 + 1;
        b2[pos2] = var31;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("lockFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("shouldServeAsTp");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.exit.BgDoor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.disableDust = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lockFactor = float;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.shouldServeAsTp = input2.get(inPos2) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.BgDoor.__eclids;
    }
}
