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

class RockDoor extends en.inter.Exit {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.exit.RockDoor);
    public static var __eclids: Array<Int> = [11313, 52268, 47977, 38538];

    public var fxLockFactor: Float;
    public var lockFactor: Float;
    public var shouldServeAsTp: Bool;
    public var grid: HSprite;
    public var sprBg: HSprite;
    public var gadd: HSpriteBE;
    public var disableDust: Bool;
    public var isExit: Bool;
    public var runes: Array<HSpriteBE>;
    public var gridXOffset: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>, shouldServeAsTp: Null<Bool> = false, _isExit: Null<Bool> = true) {
        this.gridXOffset = 10.0;
        this.disableDust = false;
        super(lvl, x, y, destLevel, _destName, _destColor);
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 96.0;
        this.isExit = cast(_isExit, Bool);
        this.shouldServeAsTp = cast(shouldServeAsTp, Bool);
        if (cast(shouldServeAsTp, Bool)) {
            var var12: pr.Level = this._level;
            var12.nbTeleportOpened++;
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
        _tween.start(() -> this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_rock.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null));
    }

    public override function initGfx(): Void {
        var var28: h2d.col.IPoint;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var144: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight2: Float;
        var t: String;
        var assetsFx: SpriteLib;
        var lDispSbAddProps: HSpriteBatch;
        var var304: Null<Int>;
        var var306: Null<Float>;
        var var308: Null<Float>;
        var tile2: h2d.Tile;
        var r: HSpriteBE;
        var rPivot: SpritePivot;
        super.initGfx();
        this.fxLockFactor = this.lockFactor;
        var tname: String = this.getDoorName();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        super.initSprite(this._level.slib, tname, 0.5, cast 1, layer, true, 0.85, this._level.norm);
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var28 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var28.x = -Std.int(spr2.pivot.coordX + realX2);
                var28.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var28.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    var28.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth2: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            var28 = new h2d.col.IPoint();
            if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                var28.x = -Std.int(spr2.pivot.coordX);
                var28.y = -Std.int(spr2.pivot.coordY);
            } else {
                if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                    var28.x = -Std.int(rawTileWidth2 * spr2.pivot.centerFactorX);
                    var28.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = var28.x;
        spr2.rawTile.dy = var28.y;
        var rawTileWidth: Int = spr2.rawTile.width;
        if (this.onScreenPadding < rawTileWidth) {
            var spr3: HSprite = this.spr;
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
                frameData3 = spr3.frameData;
                spr3.rawTile.setPosition(frameData3.x, frameData3.y);
                spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
                realX3 = frameData3.realX;
                realY3 = frameData3.realY;
                realWid3 = frameData3.realWid;
                realHei3 = frameData3.realHei;
                var144 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var144.x = -Std.int(spr3.pivot.coordX + realX3);
                    var144.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var144.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                        var144.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                rawTileWidth3 = spr3.rawTile.width;
                rawTileHeight2 = spr3.rawTile.height;
                var144 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var144.x = -Std.int(spr3.pivot.coordX);
                    var144.y = -Std.int(spr3.pivot.coordY);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var144.x = -Std.int(rawTileWidth3 * spr3.pivot.centerFactorX);
                        var144.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                    }
                }
            }
            spr3.rawTile.dx = var144.x;
            spr3.rawTile.dy = var144.y;
            this.onScreenPadding = spr3.rawTile.width;
        }
        this.spr.blendMode = h2d.BlendMode.None;
        this.applyGlowLight();
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        if (this._level.map.infos.id != "Lighthouse" && this._level.map.infos.id != "T_Queen") {
            var var204: Null<Float> = 0.5;
            var var206: Null<Float> = cast 1;
            if (var206 == null) {
                var206 = 0.0;
            }
            if (var204 == null) {
                var204 = 0.0;
            }
            var hSprite: HSprite = new HSprite(this._level.slib, "tumulusDoorFx", 0, null);
            if (null != null) {
                null.addChild(hSprite);
            }
            var pivot2: SpritePivot = hSprite.pivot;
            pivot2.centerFactorX = cast(var204, Float);
            pivot2.centerFactorY = cast(var206, Float);
            pivot2.usingFactor = true;
            pivot2.isUndefined = false;
            if (null != null) {
                hSprite.smooth = null;
            }
            this.grid = hSprite;
            this._level.scroller.addChildAt(this.grid, layer);
            this.grid.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.grid, "MainBackWalls");
            (cast this.grid.addShader(new NormalMap(this._level.norm)) : NormalMap);
        }
        var slib2: SpriteLib = this._level.slib;
        var var238: String = tname + "Background";
        if (var238 != null && 0 >= 0 && slib2.groups.exists(var238) && (slib2.groups.get(var238) : LibGroup).frames.length > 0) {
            var var243: Null<Float> = 0.5;
            var var245: Null<Float> = cast 1;
            if (var245 == null) {
                var245 = 0.0;
            }
            if (var243 == null) {
                var243 = 0.0;
            }
            var hSprite2: HSprite = new HSprite(this._level.slib, tname + "Background", 0, null);
            if (null != null) {
                null.addChild(hSprite2);
            }
            var pivot3: SpritePivot = hSprite2.pivot;
            pivot3.centerFactorX = cast(var243, Float);
            pivot3.centerFactorY = cast(var245, Float);
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            if (null != null) {
                hSprite2.smooth = null;
            }
            this.sprBg = hSprite2;
            this._level.scroller.addChildAt(this.sprBg, layer);
            this.sprBg.blendMode = h2d.BlendMode.None;
            this._level.lDisp.applyLayerConf(this.sprBg, "MainBackWalls");
            (cast this.sprBg.addShader(new NormalMap(this._level.norm)) : NormalMap);
            var sprBg2: HSprite = this.sprBg;
            sprBg2.posChanged = true;
            sprBg2.x = this.spr.x;
            sprBg2.posChanged = true;
            sprBg2.y = this.spr.y;
        }
        if (this.shouldServeAsTp) {
            this.runes = ([] : Array<HSpriteBE>);
            var p: Array<Int> = [6, -60];
            var n: Int = 1;
            for (i in 0...n) {
                t = "teleportRune" + String.fromCharCode(65 + i);
                assetsFx = Assets.fx;
                lDispSbAddProps = this._level.lDisp.sbAddProps;
                var304 = 0;
                var306 = 0.5;
                var308 = 0.5;
                if (var308 == null) {
                    var308 = 0.0;
                }
                if (var306 == null) {
                    var306 = 0.0;
                }
                if (var304 == null) {
                    var304 = 0;
                }
                tile2 = lDispSbAddProps.tile;
                if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                    lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
                }
                r = new HSpriteBE(lDispSbAddProps, assetsFx, t, var304);
                rPivot = r.pivot;
                rPivot.centerFactorX = cast(var306, Float);
                rPivot.centerFactorY = cast(var308, Float);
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
        this.disableGlowLight();
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            if (grid2 != null && grid2.parent != null) {
                grid2.parent.removeChild(grid2);
            }
            this.grid = null;
        }
        if (this.sprBg != null) {
            var sprBg2: HSprite = this.sprBg;
            if (sprBg2 != null && sprBg2.parent != null) {
                sprBg2.parent.removeChild(sprBg2);
            }
            this.sprBg = null;
        }
    }

    public function getDoorName(): String {
        var dest: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var get2: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var var24: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var index: Int; var loreDescriptions: Array<Dynamic>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<Dynamic>; var name: String; var nextLevels: Array<Dynamic>; var parallax: Array<Dynamic>; var props: { var biomeType: Int; @:optional var brutalityTier: Null<Int>; @:optional var chromaColor: Null<Int>; @:optional var defaultShopMusic: String; @:optional var doorColor: Null<Int>; @:optional var droneMusic: String; @:optional var flaskRefills: Null<Int>; @:optional var fogColor: Null<Int>; @:optional var glowTextureScale: Null<Float>; @:optional var glowTextureSpeed: Null<Float>; @:optional var healShopMusic: String; @:optional var horizon: Null<Float>; @:optional var levelSpecificTrap: Null<Int>; @:optional var levelTrapFrequency: Null<Float>; @:optional var loadingColor: Null<Int>; @:optional var loadingDescColor: Null<Int>; @:optional var minPerfectKillsMobCount: Null<Float>; @:optional var musicIntro: String; @:optional var musicLoop: String; @:optional var noAdditionalElite: Null<Bool>; @:optional var numHallway: Null<Int>; @:optional var perfectKillsBetterReward: Null<Bool>; @:optional var perfectKillsDoor: Null<Float>; @:optional var propsInnerGlow: Null<Int>; @:optional var propsOuterGlow: Null<Int>; @:optional var survivalTier: Null<Int>; @:optional var timedBlueprint: String; @:optional var timedDoor: Null<Float>; @:optional var timedGoldMul: Null<Float>; @:optional var timedScrolls: Null<Int>; @:optional var viewerColor: Null<Int>; @:optional var viewerOffsetX: Null<Float>; @:optional var viewerY: Null<Float>; @:optional var weaponShopMusic: String; @:optional var wind: Null<Float>; @:optional var zDoorColor: Null<Int>; }; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<Dynamic>; var specificSubBiome: Array<Dynamic>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; };
        var tname: String = "exitDoor";
        tname = "exitDoor";
        if (this.destLevel != null) {
            if (this.destLevel == null) {
                dest = null;
            } else {
                get2 = Data.level.byId.get(this.destLevel);
                if ((get2 : Data.Level).transitionTo != null) {
                    var24 = (get2 : Data.Level).transitionTo;
                } else {
                    var24 = get2;
                }
                dest = var24;
            }
            var var25: String = tname + dest.id;
            tname = var25;
            var slib2: SpriteLib = this._level.slib;
            if (var25 == null || 0 < 0 || !slib2.groups.exists(var25) || (slib2.groups.get(var25) : LibGroup).frames.length <= 0) {
                tname = "exitDoor";
            }
        } else {
            if (!this.isExit) {
                tname = "exitDoorCliff";
            } else {
                if (this._level.map.infos.group == 1) {
                    tname = "exitDoor";
                }
            }
        }
        return tname;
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
        var var16: Float;
        var var20: Float;
        var var26: Float;
        var var31: Float;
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
                var16 = 0.0;
            } else {
                if (var86 > 1.0) {
                    var16 = 1.0;
                } else {
                    var16 = var86;
                }
            }
            var var100: Int = Std.int(var16 * 255.0 + 0.499) << 24;
            if (var87 < 0.0) {
                var20 = 0.0;
            } else {
                if (var87 > 1.0) {
                    var20 = 1.0;
                } else {
                    var20 = var87;
                }
            }
            var var105: Int = var100 | Std.int(var20 * 255.0 + 0.499) << 16;
            if (var90 < 0.0) {
                var26 = 0.0;
            } else {
                if (var90 > 1.0) {
                    var26 = 1.0;
                } else {
                    var26 = var90;
                }
            }
            var var111: Int = var105 | Std.int(var26 * 255.0 + 0.499) << 8;
            if (var93 < 0.0) {
                var31 = 0.0;
            } else {
                if (var93 > 1.0) {
                    var31 = 1.0;
                } else {
                    var31 = var93;
                }
            }
            var var34: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            var34[0] = cast { inner: var111 | Std.int(var31 * 255.0 + 0.499) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var34);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast this.spr.addShader(glow) : GlowKey);
            var destColor3: Int = cast(this.destColor, Int);
            light_.invalidateDebug = true;
            light_.l.setColor(destColor3);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var var122: Null<Int> = 0;
            var var51: Null<Float> = 0.5;
            var var52: Null<Float> = 1.0;
            if (var52 == null) {
                var52 = 0.0;
            }
            if (var51 == null) {
                var51 = 0.0;
            }
            if (var122 == null) {
                var122 = 0;
            }
            if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitDoorLight", var122);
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
            var var159: Float = 16777215 >>> 16;
            var var65: Float = var159 + ((destColor4 >>> 16) - var159) * 1.0;
            gadd3.r = Std.int((var65 > 0.0 ? var65 + 0.5 : (var65 < 0.0 ? var65 - 0.5 : 0.0))) / 255.0;
            var var177: Float = 16777215 >>> 8 & 255;
            var var184: Float = var177 + ((destColor4 >>> 8 & 255) - var177) * 1.0;
            gadd3.g = Std.int((var184 > 0.0 ? var184 + 0.5 : (var184 < 0.0 ? var184 - 0.5 : 0.0))) / 255.0;
            var var196: Float = 16777215 & 255;
            var var201: Float = var196 + ((destColor4 & 255) - var196) * 1.0;
            gadd3.b = Std.int((var201 > 0.0 ? var201 + 0.5 : (var201 < 0.0 ? var201 - 0.5 : 0.0))) / 255.0;
            this.gadd.a = 1.0;
        }
    }

    public function disableGlowLight(): Void {
        if (this.spr != null) {
            this.spr.removeShader((cast this.spr.getShader(GlowKey) : GlowKey));
        }
        if (this.gadd != null) {
            this.gadd.remove();
        }
    }

    public override function postUpdate(): Void {
        var f: Int;
        super.postUpdate();
        if (this.grid != null) {
            var grid2: HSprite = this.grid;
            grid2.posChanged = true;
            grid2.x = this.spr.x + this.gridXOffset;
            grid2.posChanged = true;
            grid2.y = this.spr.y;
            var l: Int = this.grid.group.anim.length;
            var var10: Int = Math.round(l * (1.0 - this.fxLockFactor));
            var var12: Int = l - 1;
            if (var10 < 0) {
                f = 0;
            } else {
                if (var12 < var10) {
                    f = var12;
                } else {
                    f = var10;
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
            var var69: Float = (0.2 - this.gadd.a) * 0.06;
            gadd2.a = a2 + var69;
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
        return en.inter.exit.RockDoor.__clid;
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
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.exit.RockDoor.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.disableDust = false;
        this.gridXOffset = 10.0;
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
        return en.inter.exit.RockDoor.__eclids;
    }
}
