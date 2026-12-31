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
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.GlowKey;
import shader.NormalMap;

class BgDoor extends en.inter.Exit {
    @:generated public static var __eclids: Array<Int> = [20446, 52268, 47977, 38538];

    public var fxLockFactor: Float;
    @:s public var lockFactor: Float;
    @:s public var shouldServeAsTp: Bool;
    public var grid: HSprite;
    public var sprBg: HSprite;
    public var gadd: HSpriteBE;
    public var slib: SpriteLib;
    public var norm: h3d.mat.Texture;
    public var disableDust: Bool = false;
    public var runes: Array<HSpriteBE>;
    public var hasGlowLight: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>, shouldServeAsTp: Null<Bool> = false) {
        super(lvl, x, y, destLevel, _destName, _destColor);
        this.fxLockFactor = this.lockFactor = 0.0;
        this.hei = 96.0;
        this.shouldServeAsTp = cast(shouldServeAsTp, Bool);
        if (cast(shouldServeAsTp, Bool)) {
            var level2: pr.Level = this._level;
            level2.nbTeleportOpened++;
        }
    }

    public function open(delayMs: Int = 600): Void {
        this.lockFactor = 0.0;
        var _tween: Tween = this.tw.create_(function():Dynamic { return this.fxLockFactor; }, function(_setV:Dynamic):Void { this.fxLockFactor = cast(_setV, Float); }, null, this.lockFactor, TType.TLinear, (delayMs : Float));
    }

    public override function close(delayMs: Int = 1200, offsetMs: Int = 0): Void {
        this.lockFactor = 1.0;
        var _tween = this.tw.create_(function():Dynamic { return this.fxLockFactor; },
            function(value:Dynamic):Void { this.fxLockFactor = cast(value, Float); },
            null, this.lockFactor, TType.TElasticEnd, delayMs);
        _tween.delayMs(offsetMs);
        _tween.start(function(): Void { this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_fence_close.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.75, null, null); });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var layer: Int = Const.DP_ROOM_WALLS;
        if (Main.ME.options.backgroundDarkenerShow && Main.ME.options.backgroundDarkenerAlpha > 0.0) {
            layer = Const.DP_ROOM_BACK;
        }
        this.getSlibAndNorm();
        this.fxLockFactor = this.lockFactor;
        var tname: String = this.getDoorName();
        if (tname == "exitDoorCollector") {
            super.initSprite(Assets.common, tname, 0.5, (1 : Float), layer, true, 0.85, this.norm);
        } else {
            super.initSprite(this.slib, tname, 0.5, (1 : Float), layer, true, 0.85, this.norm);
        }
        var spr2: libs.heaps.slib.HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot2: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot2.isUndefined && !pivot2.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot3: libs.heaps.slib.SpritePivot;
                pivot3 = spr2.pivot;
                if (!pivot3.isUndefined && pivot3.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot4: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot4.isUndefined && !pivot4.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX);
                iPoint.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot5: libs.heaps.slib.SpritePivot;
                pivot5 = spr2.pivot;
                if (!pivot5.isUndefined && pivot5.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = iPoint.x;
        spr2.rawTile.dy = iPoint.y;
        if (this.onScreenPadding < spr2.rawTile.width) {
            var spr3: libs.heaps.slib.HSprite = this.spr;
            var iPoint2: h2d.col.IPoint;
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
                var frameData3: libs.heaps.slib.FrameData;
                frameData3 = spr3.frameData;
                spr3.rawTile.setPosition(frameData3.x, frameData3.y);
                spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
                var realX3: Float;
                realX3 = frameData3.realX;
                var realY3: Float;
                realY3 = frameData3.realY;
                var realWid3: Float;
                realWid3 = frameData3.realWid;
                var realHei3: Float;
                realHei3 = frameData3.realHei;
                iPoint2 = new h2d.col.IPoint();
                var pivot6: libs.heaps.slib.SpritePivot;
                pivot6 = spr3.pivot;
                if (!pivot6.isUndefined && !pivot6.usingFactor) {
                    iPoint2.x = -Std.int(spr3.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    var pivot7: libs.heaps.slib.SpritePivot;
                    pivot7 = spr3.pivot;
                    if (!pivot7.isUndefined && pivot7.usingFactor) {
                        iPoint2.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = spr3.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = spr3.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                var pivot8: libs.heaps.slib.SpritePivot;
                pivot8 = spr3.pivot;
                if (!pivot8.isUndefined && !pivot8.usingFactor) {
                    iPoint2.x = -Std.int(spr3.pivot.coordX);
                    iPoint2.y = -Std.int(spr3.pivot.coordY);
                } else {
                    var pivot9: libs.heaps.slib.SpritePivot;
                    pivot9 = spr3.pivot;
                    if (!pivot9.isUndefined && pivot9.usingFactor) {
                        iPoint2.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                    }
                }
            }
            spr3.rawTile.dx = iPoint2.x;
            spr3.rawTile.dy = iPoint2.y;
            this.onScreenPadding = spr3.rawTile.width;
        }
        this.spr.blendMode = h2d.BlendMode.None;
        this.applyGlowLight();
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var slib2: libs.heaps.slib.SpriteLib = this.slib;
        var str: String = tname + "Background";
        var n2: Int = 0;
        if (str != null && n2 >= 0 && slib2.groups.exists(str) && n2 < (slib2.groups.get(str) : libs.heaps.slib.LibGroup).frames.length) {
            this.initBackgroundGfx(tname);
        }
        var gridOffsetX: Float = (this._level.map.id == "Tumulus" ? 0.55 : 0.5);
        var gridOffsetX2: Null<Float> = gridOffsetX;
        var centerFactorY: Null<Float> = (1 : Float);
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (gridOffsetX2 == null) {
            gridOffsetX2 = 0.0;
        }
        var hSprite: libs.heaps.slib.HSprite = new libs.heaps.slib.HSprite(Assets.common, "exitGrid", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot10: libs.heaps.slib.SpritePivot = hSprite.pivot;
        pivot10.centerFactorX = cast(gridOffsetX2, Float);
        pivot10.centerFactorY = cast(centerFactorY, Float);
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.grid = hSprite;
        this._level.scroller.addChildAt(this.grid, layer);
        this.grid.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.grid, "MainBackWalls");
        (cast this.grid.addShader(new shader.NormalMap(this.norm)) : shader.NormalMap);
        var slib3: libs.heaps.slib.SpriteLib = this.slib;
        var str2: String = tname + "Background";
        var n3: Int = 0;
        if (str2 != null && n3 >= 0 && slib3.groups.exists(str2) && n3 < (slib3.groups.get(str2) : libs.heaps.slib.LibGroup).frames.length) {
            this.initBackgroundGfx(tname);
        }
        if (this.shouldServeAsTp) {
            this.runes = ([] : Array<libs.heaps.slib.HSpriteBE>);
            var p: Array<Int> = [6, -60];
            var n: Int = 1;
            var n4: Int = n;
            for (i in 0...n4) {
                var t: String;
                t = "teleportRune" + String.fromCharCode(65 + i);
                var assetsFx: libs.heaps.slib.SpriteLib;
                assetsFx = Assets.fx;
                var lDispSbAddProps: libs.heaps.slib.HSpriteBatch;
                lDispSbAddProps = this._level.lDisp.sbAddProps;
                var n5: Null<Int>;
                n5 = 0;
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY2: Null<Float>;
                centerFactorY2 = 0.5;
                if (centerFactorY2 == null) {
                    centerFactorY2 = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                if (n5 == null) {
                    n5 = 0;
                }
                var tile: h2d.Tile;
                tile = lDispSbAddProps.tile;
                if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                    lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
                }
                var r: libs.heaps.slib.HSpriteBE;
                r = new libs.heaps.slib.HSpriteBE(lDispSbAddProps, assetsFx, t, n5);
                var rPivot: libs.heaps.slib.SpritePivot;
                rPivot = r.pivot;
                rPivot.centerFactorX = cast(centerFactorX, Float);
                rPivot.centerFactorY = cast(centerFactorY2, Float);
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
            var grid: HSprite = this.grid;
            if (grid != null && grid.parent != null) {
                grid.parent.removeChild(grid);
            }
            this.grid = null;
        }
        this.disableGlowLight();
        if (this.sprBg != null) {
            var sprBg: HSprite = this.sprBg;
            if (sprBg != null && sprBg.parent != null) {
                sprBg.parent.removeChild(sprBg);
            }
            this.sprBg = null;
        }
    }

    public function getSlibAndNorm(): Void {
        this.slib = this._level.slib;
        this.norm = this._level.norm;
    }

    public function getDoorName(): String {
        var tname: String = "exitDoor";
        if (this.destLevel != null) {
            var dest: Rows.LevelRow2;
            if (this.destLevel == null) {
                dest = null;
            } else {
                var get2: Rows.LevelRow2;
                get2 = Data.level.byId.get(this.destLevel);
                var transitionTo: Rows.LevelRow2 = ((cast get2 : Data.Level).transitionTo != null ? (cast ((cast get2 : Data.Level).transitionTo)) : get2);
                dest = transitionTo;
            }
            var str: String = tname + dest.id;
            tname = str;
            var slib: SpriteLib = this.slib;
            var zero: Int = 0;
            if (!(str != null && zero >= 0 && slib.groups.exists(str) && (slib.groups.get(str) : LibGroup).frames.length > zero)) {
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
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(this.slib, tname + "Background", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.sprBg = hSprite;
        this._level.scroller.addChildAt(this.sprBg, Const.DP_ROOM_WALLS);
        this.sprBg.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.sprBg, "MainBackWalls");
        (cast this.sprBg.addShader(new NormalMap(this.norm)) : NormalMap);
        var sprBg: HSprite = this.sprBg;
        sprBg.x = this.spr.x;
        sprBg.y = this.spr.y;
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
        if (this.hasGlowLight) {
            return;
        }
        var light_: tool.EntityLight = super.createConfLight("Exit");
        if (this.destColor != null) {
            var destColor2: Int = cast(this.destColor, Int);
            var rtChannelScale: Float = 0.00392156862745098;
            var value: Float = (destColor2 >> 16 & 255) * rtChannelScale;
            var value2: Float = (destColor2 >> 8 & 255) * rtChannelScale;
            var value3: Float = (destColor2 & 255) * rtChannelScale;
            var value4: Float = (destColor2 >>> 24) * rtChannelScale;
            var value5: Float = value * 0.3;
            var value6: Float = value2 * 0.3;
            var value7: Float = value3 * 0.3;
            var value8: Float;
            if (!(value4 < 0.0)) {
                if (value4 > 1.0) {
                    value8 = 1.0;
                } else {
                    value8 = value4;
                }
            } else {
                value8 = 0.0;
            }
            var n: Int = Std.int(value8 * 255.0 + 0.499) << 24;
            var value9: Float;
            if (!(value5 < 0.0)) {
                if (value5 > 1.0) {
                    value9 = 1.0;
                } else {
                    value9 = value5;
                }
            } else {
                value9 = 0.0;
            }
            var n2: Int = n | Std.int(value9 * 255.0 + 0.499) << 16;
            var value10: Float;
            if (value6 < 0.0) {
                value10 = 0.0;
            } else {
                if (value6 > 1.0) {
                    value10 = 1.0;
                } else {
                    value10 = value6;
                }
            }
            var n3: Int = n2 | Std.int(value10 * 255.0 + 0.499) << 8;
            var value11: Float;
            if (value7 < 0.0) {
                value11 = 0.0;
            } else {
                if (value7 > 1.0) {
                    value11 = 1.0;
                } else {
                    value11 = value7;
                }
            }
            var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
            nativeArray[0] = cast { inner: n3 | Std.int(value11 * 255.0 + 0.499) };
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
            var glow: GlowKey = new GlowKey(colorsData);
            (cast this.spr.addShader(glow) : GlowKey);
            var destColor3: Int = cast(this.destColor, Int);
            light_.invalidateDebug = true;
            light_.l.setColor(destColor3);
            var assetsFx: SpriteLib = Assets.fx;
            var lDispSbAddProps: HSpriteBatch = this._level.lDisp.sbAddProps;
            var n4: Null<Int> = 0;
            var centerFactorX: Null<Float> = 0.5;
            var centerFactorY: Null<Float> = 1.0;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            if (lDispSbAddProps.tile.isDisposed() && assetsFx.pages.length == 1) {
                lDispSbAddProps.tile.setTexture(assetsFx.pages[0].innerTex);
            }
            var hSpriteBE: HSpriteBE = new HSpriteBE(lDispSbAddProps, assetsFx, "exitDoorLight", n4);
            var pivot: SpritePivot = hSpriteBE.pivot;
            pivot.centerFactorX = cast(centerFactorX, Float);
            pivot.centerFactorY = cast(centerFactorY, Float);
            pivot.usingFactor = true;
            pivot.isUndefined = false;
            hSpriteBE.updateTile();
            this.gadd = hSpriteBE;
            var gadd2: HSpriteBE = this.gadd;
            gadd2.x = (this.cx + this.xr) * 24.0;
            gadd2.y = (this.cy + this.yr) * 24.0;
            var gadd3: HSpriteBE = this.gadd;
            var destColor4: Int = cast(this.destColor, Int);
            var rtChannelWeight: Float = 1.0;
            var value12: Float = (((16777215 : UInt) >>> 16) : UInt);
            gadd3.r = libs.MLib.round(value12 + (((destColor4 >>> 16) : UInt) - value12) * rtChannelWeight) / 255.0;
            var value13: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            gadd3.g = libs.MLib.round(value13 + (((destColor4 >>> 8 & 255) : UInt) - value13) * rtChannelWeight) / 255.0;
            var value14: Float = (((16777215 : UInt) & 255) : UInt);
            gadd3.b = libs.MLib.round(value14 + (((destColor4 & 255) : UInt) - value14) * rtChannelWeight) / 255.0;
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
        super.fixedUpdate();
        var flag: Bool;
        if (!this.locked && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo") && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null))) {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (gameHero == null) {
                    value2 = 99999.0;
                } else {
                    var value3: Float;
                    value3 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag = value <= 10.0;
        } else {
            flag = false;
        }
        if (flag && this.cd.fastCheck.exists(901775360)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(901775360);
            this.open();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.grid != null) {
            var grid: HSprite = this.grid;
            grid.x = this.spr.x;
            grid.y = this.spr.y;
            var l: Int = this.grid.group.anim.length;
            var n: Int = Math.round(l * (1.0 - this.fxLockFactor));
            var n2: Int = l - 1;
            var f: Int;
            if (n < 0) {
                f = 0;
            } else {
                if (n2 < n) {
                    f = n2;
                } else {
                    f = n;
                }
            }
            if (f != this.grid.frame) {
                this.grid.setFrame(f);
            }
        }
        if (this.sprBg != null) {
            var sprBg: HSprite = this.sprBg;
            sprBg.x = this.spr.x;
            sprBg.y = this.spr.y;
        }
        if (this.runes != null && this.runes.length > 0) {
            var diff: Float = this.runes[0].x - this.spr.x;
            for (r in this.runes) {
                r.x -= diff;
            }
        }
        if (this.locked && this.gadd != null) {
            var gadd: HSpriteBE = this.gadd;
            var a2: Float = gadd.a;
            var value: Float = (0.2 - this.gadd.a) * 0.06;
            gadd.a = a2 + value;
        }
        if (this.destColor != null && !this.disableDust && !this.locked) {
            this._level.fx.exitDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.destColor, Int));
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.grid != null) {
            var grid: HSprite = this.grid;
            if (grid != null && grid.parent != null) {
                grid.parent.removeChild(grid);
            }
        }
    }

    public override function startExitCinematic(hero: en.Hero): Void {
        new ExitLevelStairs(this._level.game, hero, this, this.destLevel);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.exit.BgDoor.__eclids;
    }
}
