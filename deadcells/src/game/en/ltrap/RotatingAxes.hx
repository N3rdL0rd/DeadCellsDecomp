// This file has been completely decompiled.
package en.ltrap;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class RotatingAxes extends en.LevelTrap {
    public static var __eclids: Array<Int> = [18034, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.RotatingAxes);

    public var ang: Float;
    public var angOffset: Float;
    public var bRadius: Float;
    public var syncGroup: Int;
    public var speed: Float;
    public var axe0: HSprite;
    public var axe1: HSprite;
    public var chains0: Array<HSprite>;
    public var chains1: Array<HSprite>;
    public var secondLastTail: { var tailTime: Float; var tailX: Float; var tailY: Float; };

    public function new(lvl: pr.Level, x: Int, y: Int, syncGroup: Int, radiusCase: Null<Int> = 4) {
        super(lvl, x, y);
        if (Math.isFinite(syncGroup)) {
            this.syncGroup = syncGroup;
        }
        this.speed = 1.0;
        var var18: Int = ((syncGroup % 2 == 0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var18) {
            this.onDirChange(var18);
        }
        this.dir = var18;
        this.bRadius = 16.799999999999997;
        this.ang = 0.0;
        this.angOffset = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.radius = 24 * cast(radiusCase, Int);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.secondLastTail = { tailX: 0.0, tailY: 0.0, tailTime: 0.0 };
        var var73: Float = Sys.time();
        this.secondLastTail.tailTime = var73 - 99.0;
        super.initSprite(Assets.gameElements, "fixation", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var var82: Float = this.radius / Assets.gameElements.getTile("stick", 0, (null : libs.heaps.slib.TileFlipMode)).width;
        var var11: Int;
        var var23: Int;
        if (var82 > 0.0) {
            var11 = Std.int(var82 + 0.5);
            var23 = (var11 < var82 ? var11 + 1 : var11);
        } else {
            if (var82 < 0.0) {
                var11 = Std.int(var82 - 0.5);
                var23 = (var11 < var82 ? var11 + 1 : var11);
            } else {
                var23 = 0;
            }
        }
        var var26: Array<HSprite> = ([] : Array<HSprite>);
        if (var23 > 0) {
            var26[var23 - 1] = cast null;
        }
        this.chains0 = var26;
        var chains0Length: Int = this.chains0.length;
        for (i in 0...chains0Length) {
            var var96: Null<Int>;
            var96 = 0;
            var var98: Null<Float>;
            var98 = cast 0;
            var var100: Null<Float>;
            var100 = 0.5;
            if (var100 == null) {
                var100 = 0.0;
            }
            if (var98 == null) {
                var98 = 0.0;
            }
            if (var96 == null) {
                var96 = 0;
            }
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "stick", var96, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var98, Float);
            ePivot.centerFactorY = cast(var100, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var var116: Float;
            var116 = this.radius / this.chains0.length;
            var var48: h2d.col.IPoint;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                var eFrameData: FrameData;
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                var realX2: Float;
                realX2 = eFrameData.realX;
                var realY2: Float;
                realY2 = eFrameData.realY;
                var realWid2: Float;
                realWid2 = eFrameData.realWid;
                var realHei2: Float;
                realHei2 = eFrameData.realHei;
                var48 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var48.x = -Std.int(e.pivot.coordX + realX2);
                    var48.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var48.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        var48.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = e.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = e.rawTile.height;
                var48 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var48.x = -Std.int(e.pivot.coordX);
                    var48.y = -Std.int(e.pivot.coordY);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var48.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        var48.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            var eRawTile: h2d.Tile;
            eRawTile = e.rawTile;
            e.rawTile.dx = var48.x;
            var eRawTile2: h2d.Tile;
            eRawTile2 = e.rawTile;
            e.rawTile.dy = var48.y;
            var eRawTile3: h2d.Tile;
            eRawTile3 = e.rawTile;
            var var193: Float;
            var193 = var116 / e.rawTile.width;
            e.posChanged = true;
            e.scaleX = var193;
            e.posChanged = true;
            e.scaleY = var193;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains0[i] = e;
        }
        var var209: Float = this.radius / Assets.gameElements.getTile("stick", 0, (null : libs.heaps.slib.TileFlipMode)).width;
        var var215: Int;
        if (var209 > 0.0) {
            var11 = Std.int(var209 + 0.5);
            var215 = (var11 < var209 ? var11 + 1 : var11);
        } else {
            if (var209 < 0.0) {
                var11 = Std.int(var209 - 0.5);
                var215 = (var11 < var209 ? var11 + 1 : var11);
            } else {
                var215 = 0;
            }
        }
        var var223: Array<HSprite> = ([] : Array<HSprite>);
        if (var215 > 0) {
            var223[var215 - 1] = cast null;
        }
        this.chains1 = var223;
        var chains1Length: Int = this.chains1.length;
        for (i in 0...chains1Length) {
            var var227: Null<Int>;
            var227 = 0;
            var var229: Null<Float>;
            var229 = cast 0;
            var var231: Null<Float>;
            var231 = 0.5;
            if (var231 == null) {
                var231 = 0.0;
            }
            if (var229 == null) {
                var229 = 0.0;
            }
            if (var227 == null) {
                var227 = 0;
            }
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "stick", var227, null);
            if (null != null) {
                null.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(var229, Float);
            e1Pivot.centerFactorY = cast(var231, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (null != null) {
                e1.smooth = null;
            }
            var var252: Float;
            var252 = this.radius / this.chains1.length;
            var var271: h2d.col.IPoint;
            if (!e1.destroyed && e1.lib != null && e1.groupName != null && e1.frameData != null) {
                var e1FrameData: FrameData;
                e1FrameData = e1.frameData;
                e1.rawTile.setPosition(e1FrameData.x, e1FrameData.y);
                e1.rawTile.setSize(e1FrameData.wid, e1FrameData.hei);
                var realX3: Float;
                realX3 = e1FrameData.realX;
                var realY3: Float;
                realY3 = e1FrameData.realY;
                var realWid3: Float;
                realWid3 = e1FrameData.realWid;
                var realHei3: Float;
                realHei3 = e1FrameData.realHei;
                var271 = new h2d.col.IPoint();
                if (!e1.pivot.isUndefined && !e1.pivot.usingFactor) {
                    var271.x = -Std.int(e1.pivot.coordX + realX3);
                    var271.y = -Std.int(e1.pivot.coordY + realY3);
                } else {
                    if (!e1.pivot.isUndefined && e1.pivot.usingFactor) {
                        var271.x = -Std.int(realWid3 * e1.pivot.centerFactorX + realX3);
                        var271.y = -Std.int(realHei3 * e1.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = e1.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = e1.rawTile.height;
                var271 = new h2d.col.IPoint();
                if (!e1.pivot.isUndefined && !e1.pivot.usingFactor) {
                    var271.x = -Std.int(e1.pivot.coordX);
                    var271.y = -Std.int(e1.pivot.coordY);
                } else {
                    if (!e1.pivot.isUndefined && e1.pivot.usingFactor) {
                        var271.x = -Std.int(rawTileWidth2 * e1.pivot.centerFactorX);
                        var271.y = -Std.int(rawTileHeight2 * e1.pivot.centerFactorY);
                    }
                }
            }
            var e1RawTile: h2d.Tile;
            e1RawTile = e1.rawTile;
            e1.rawTile.dx = var271.x;
            var e1RawTile2: h2d.Tile;
            e1RawTile2 = e1.rawTile;
            e1.rawTile.dy = var271.y;
            var e1RawTile3: h2d.Tile;
            e1RawTile3 = e1.rawTile;
            var var340: Float;
            var340 = var252 / e1.rawTile.width;
            e1.posChanged = true;
            e1.scaleX = var340;
            e1.posChanged = true;
            e1.scaleY = var340;
            this._level.scroller.addChildAt(e1, this.curLayer);
            this.chains1[i] = e1;
        }
        var var349: Null<Int> = 0;
        var var351: Null<Float> = 0.5;
        var var353: Null<Float> = 0.5;
        if (var353 == null) {
            var353 = 0.0;
        }
        if (var351 == null) {
            var351 = 0.0;
        }
        if (var349 == null) {
            var349 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "axeBall", var349, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var351, Float);
        pivot2.centerFactorY = cast(var353, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.axe0 = hSprite;
        this._level.scroller.addChildAt(this.axe0, this.curLayer);
        var axe03: HSprite = this.axe0;
        var var377: Float = this.bRadius * 2.0;
        var axe02: HSprite = this.axe0;
        var var391: h2d.col.IPoint;
        if (!axe02.destroyed && axe02.lib != null && axe02.groupName != null && axe02.frameData != null) {
            var frameData2: FrameData = axe02.frameData;
            axe02.rawTile.setPosition(frameData2.x, frameData2.y);
            axe02.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX4: Float = frameData2.realX;
            var realY4: Float = frameData2.realY;
            var realWid4: Float = frameData2.realWid;
            var realHei4: Float = frameData2.realHei;
            var391 = new h2d.col.IPoint();
            if (!axe02.pivot.isUndefined && !axe02.pivot.usingFactor) {
                var391.x = -Std.int(axe02.pivot.coordX + realX4);
                var391.y = -Std.int(axe02.pivot.coordY + realY4);
            } else {
                if (!axe02.pivot.isUndefined && axe02.pivot.usingFactor) {
                    var391.x = -Std.int(realWid4 * axe02.pivot.centerFactorX + realX4);
                    var391.y = -Std.int(realHei4 * axe02.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = axe02.rawTile.width;
            var rawTileHeight3: Float = axe02.rawTile.height;
            var391 = new h2d.col.IPoint();
            if (!axe02.pivot.isUndefined && !axe02.pivot.usingFactor) {
                var391.x = -Std.int(axe02.pivot.coordX);
                var391.y = -Std.int(axe02.pivot.coordY);
            } else {
                if (!axe02.pivot.isUndefined && axe02.pivot.usingFactor) {
                    var391.x = -Std.int(rawTileWidth3 * axe02.pivot.centerFactorX);
                    var391.y = -Std.int(rawTileHeight3 * axe02.pivot.centerFactorY);
                }
            }
        }
        axe02.rawTile.dx = var391.x;
        axe02.rawTile.dy = var391.y;
        var var442: Float = var377 / axe02.rawTile.width + 0.2;
        axe03.posChanged = true;
        axe03.scaleX = var442;
        axe03.posChanged = true;
        axe03.scaleY = var442;
        var var445: Null<Int> = 0;
        var var447: Null<Float> = 0.5;
        var var61: Null<Float> = 0.5;
        if (var61 == null) {
            var61 = 0.0;
        }
        if (var447 == null) {
            var447 = 0.0;
        }
        if (var445 == null) {
            var445 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "axeBall", var445, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var447, Float);
        pivot3.centerFactorY = cast(var61, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.axe1 = hSprite2;
        this._level.scroller.addChildAt(this.axe1, this.curLayer);
        var axe13: HSprite = this.axe1;
        var var470: Float = this.bRadius * 2.0;
        var axe12: HSprite = this.axe1;
        var var490: h2d.col.IPoint;
        if (!axe12.destroyed && axe12.lib != null && axe12.groupName != null && axe12.frameData != null) {
            var frameData3: FrameData = axe12.frameData;
            axe12.rawTile.setPosition(frameData3.x, frameData3.y);
            axe12.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX5: Float = frameData3.realX;
            var realY5: Float = frameData3.realY;
            var realWid5: Float = frameData3.realWid;
            var realHei5: Float = frameData3.realHei;
            var490 = new h2d.col.IPoint();
            if (!axe12.pivot.isUndefined && !axe12.pivot.usingFactor) {
                var490.x = -Std.int(axe12.pivot.coordX + realX5);
                var490.y = -Std.int(axe12.pivot.coordY + realY5);
            } else {
                if (!axe12.pivot.isUndefined && axe12.pivot.usingFactor) {
                    var490.x = -Std.int(realWid5 * axe12.pivot.centerFactorX + realX5);
                    var490.y = -Std.int(realHei5 * axe12.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = axe12.rawTile.width;
            var rawTileHeight4: Float = axe12.rawTile.height;
            var490 = new h2d.col.IPoint();
            if (!axe12.pivot.isUndefined && !axe12.pivot.usingFactor) {
                var490.x = -Std.int(axe12.pivot.coordX);
                var490.y = -Std.int(axe12.pivot.coordY);
            } else {
                if (!axe12.pivot.isUndefined && axe12.pivot.usingFactor) {
                    var490.x = -Std.int(rawTileWidth4 * axe12.pivot.centerFactorX);
                    var490.y = -Std.int(rawTileHeight4 * axe12.pivot.centerFactorY);
                }
            }
        }
        axe12.rawTile.dx = var490.x;
        axe12.rawTile.dy = var490.y;
        var var562: Float = var470 / axe12.rawTile.width + 0.2;
        axe13.posChanged = true;
        axe13.scaleX = var562;
        axe13.posChanged = true;
        axe13.scaleY = var562;
        this._level.scroller.over(this.spr);
        this._level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/trap_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.axe0 != null) {
            this.axe0.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.axe1 != null) {
            this.axe1.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.chains0 != null) {
            for (s in this.chains0) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
        if (this.chains1 != null) {
            for (s in this.chains1) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var axe02: HSprite = this.axe0;
        if (axe02 != null && axe02.parent != null) {
            axe02.parent.removeChild(axe02);
        }
        var axe12: HSprite = this.axe1;
        if (axe12 != null && axe12.parent != null) {
            axe12.parent.removeChild(axe12);
        }
        var e: HSprite = null;
        for (e_it in this.chains0) {
            e = e_it;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        for (e in this.chains1) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var30: tool.Team = this._team;
            e = var30.opponentsIterator.reset(var30);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var39: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
            var var53: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
            var var59: Float = (e1.cx + e1.xr) * 24.0;
            var var67: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var var74: Float = Math.sqrt((var59 - var39) * (var59 - var39) + (var67 - var53) * (var67 - var53));
            if (this.bRadius + e1.radius >= var74 && !e1.cd._hasSetF(926941184, (cast 1) * e1.cd.baseFps, false)) {
                this.hitHero(e1, 0);
            }
            var var116: Float = (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * this.radius;
            var var131: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * this.radius;
            var var137: Float = (e1.cx + e1.xr) * 24.0;
            var var145: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var var152: Float;
            var152 = Math.sqrt((var137 - var116) * (var137 - var116) + (var145 - var131) * (var145 - var131));
            if (this.bRadius + e1.radius >= var152 && !e1.cd._hasSetF(926941184, (cast 1) * e1.cd.baseFps, false)) {
                this.hitHero(e1, 1);
            }
        }
    }

    public function hitHero(e: Entity, axeID: Int): Void {
        var var3: Array<Float> = [15.0];
        var var74: Float;
        if (var3.length == 1) {
            if (Cdb.NO_RANDOM) {
                var74 = var3[0];
            } else {
                var var77: Float;
                var77 = var3[0];
                var var13: Float;
                if (null == null) {
                    var13 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var87: Float;
                    var87 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var87;
                    var13 = 0.9 + ((Std.int(var87) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var99: Float;
                var99 = var77 * var13;
                var var112: Float;
                if (Type.typeof(var3[0]) == Type.ValueType.TInt) {
                    var112 = Std.int((var99 > 0.0 ? var99 + 0.5 : (var99 < 0.0 ? var99 - 0.5 : 0.0)));
                } else {
                    var112 = var99;
                }
                var74 = var112;
            }
        } else {
            if (null == null) {
                var var115: Float;
                var115 = var3[0];
                var74 = var115 + Math.random() * (var3[1] - var115);
            } else {
                var var131: Float;
                var131 = var3[0];
                var var139: Float;
                var139 = (null.seed * 16807.0) % 2147483647.0;
                null.seed = var139;
                var74 = var131 + ((Std.int(var139) & 1073741823) : Int) % 10007 / 10007.0 * (var3[1] - var131);
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var74, null);
        a.addTag(19);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            e.cancelVelocities();
            if (Std.is(e, en.Hero)) {
                (cast e : en.Hero).cancelMainSkills(null);
            }
            e.setAffectS(8, 0.15);
            var var163: Int;
            if (e == null) {
                var163 = this.dir;
            } else {
                var163 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            e.bump(var163 * 0.35, -0.15, null);
            if (Std.is(e, en.Hero)) {
                Boot.ME.slowMo(0.4, 0.3, null, null);
                if (axeID == 0) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(991952896, this.cd.baseFps, false);
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var var212: Float;
                    var212 = 99999.0 * this.cd.baseFps;
                    var var37: Bool;
                    if (cd3.fastCheck.exists(994050048)) {
                        var37 = true;
                    } else {
                        cd3._setF(994050048, var212, false);
                        var37 = false;
                    }
                    if (!var37 && Main.ME != null && Main.ME.options.noBlood == false) {
                        var axe02: HSprite;
                        axe02 = this.axe0;
                        if (null != null) {
                            if (null.pages == null || null.pages.length == 0) {
                                throw "sprite sheet has no backing texture, please generate one";
                            }
                            if (axe02.allocated && axe02.lib != null) {
                                axe02.lib.removeChild(axe02);
                            }
                            axe02.lib = null;
                            if (axe02.allocated) {
                                axe02.lib.addChild(axe02);
                            }
                            if (axe02.pivot.isUndefined) {
                                var pivot2: SpritePivot;
                                pivot2 = axe02.pivot;
                                pivot2.centerFactorX = axe02.lib.defaultCenterX;
                                pivot2.centerFactorY = axe02.lib.defaultCenterY;
                                pivot2.usingFactor = true;
                                pivot2.isUndefined = false;
                            }
                        }
                        if (axe02.groupName != "axeBallBlood") {
                            axe02.groupName = "axeBallBlood";
                        }
                        if (!axe02.destroyed && axe02.lib != null && axe02.groupName != null) {
                            var lib3: SpriteLib;
                            lib3 = axe02.lib;
                            var groupName2: String;
                            groupName2 = axe02.groupName;
                            var var50: LibGroup;
                            if (groupName2 == null) {
                                var50 = lib3.currentGroup;
                            } else {
                                var50 = lib3.groups.get(groupName2);
                            }
                            axe02.group = var50;
                            var lib2: SpriteLib;
                            lib2 = axe02.lib;
                            var groupName3: String;
                            groupName3 = axe02.groupName;
                            var var269: LibGroup;
                            if (groupName3 == null) {
                                var269 = lib2.currentGroup;
                            } else {
                                var269 = lib2.groups.get(groupName3);
                            }
                            var var55: FrameData;
                            if (var269 == null) {
                                var55 = null;
                            } else {
                                var55 = var269.frames[0];
                            }
                            axe02.frameData = var55;
                            if (axe02.frameData == null) {
                                throw 'Unknown frame: ${axe02.groupName}(${0})';
                            }
                            if (axe02.rawTile == null) {
                                axe02.rawTile = axe02.lib.pages[axe02.frameData.page].clone();
                            } else {
                                axe02.rawTile.setTexture(axe02.lib.pages[axe02.frameData.page].innerTex);
                            }
                            if (axe02.lastPage != axe02.frameData.page && axe02.onPageChange != null) {
                                axe02.onPageChange();
                            }
                            axe02.lastPage = axe02.frameData.page;
                            axe02.setFrame(0);
                        } else {
                            axe02.setEmptyTexture();
                        }
                    }
                } else {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(996147200, this.cd.baseFps, false);
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    var var338: Float;
                    var338 = 99999.0 * this.cd.baseFps;
                    var var342: Bool;
                    if (cd5.fastCheck.exists(998244352)) {
                        var342 = true;
                    } else {
                        cd5._setF(998244352, var338, false);
                        var342 = false;
                    }
                    if (!var342 && Main.ME != null && Main.ME.options.noBlood == false) {
                        var axe12: HSprite;
                        axe12 = this.axe1;
                        if (null != null) {
                            if (null.pages == null || null.pages.length == 0) {
                                throw "sprite sheet has no backing texture, please generate one";
                            }
                            if (axe12.allocated && axe12.lib != null) {
                                axe12.lib.removeChild(axe12);
                            }
                            axe12.lib = null;
                            if (axe12.allocated) {
                                axe12.lib.addChild(axe12);
                            }
                            if (axe12.pivot.isUndefined) {
                                var pivot3: SpritePivot;
                                pivot3 = axe12.pivot;
                                pivot3.centerFactorX = axe12.lib.defaultCenterX;
                                pivot3.centerFactorY = axe12.lib.defaultCenterY;
                                pivot3.usingFactor = true;
                                pivot3.isUndefined = false;
                            }
                        }
                        if (axe12.groupName != "axeBallBlood") {
                            axe12.groupName = "axeBallBlood";
                        }
                        if (!axe12.destroyed && axe12.lib != null && axe12.groupName != null) {
                            var lib4: SpriteLib;
                            lib4 = axe12.lib;
                            var groupName4: String;
                            groupName4 = axe12.groupName;
                            var var406: LibGroup;
                            if (groupName4 == null) {
                                var406 = lib4.currentGroup;
                            } else {
                                var406 = lib4.groups.get(groupName4);
                            }
                            axe12.group = var406;
                            var lib5: SpriteLib;
                            lib5 = axe12.lib;
                            var groupName5: String;
                            groupName5 = axe12.groupName;
                            var var411: LibGroup;
                            if (groupName5 == null) {
                                var411 = lib5.currentGroup;
                            } else {
                                var411 = lib5.groups.get(groupName5);
                            }
                            var var414: FrameData;
                            if (var411 == null) {
                                var414 = null;
                            } else {
                                var414 = var411.frames[0];
                            }
                            axe12.frameData = var414;
                            if (axe12.frameData == null) {
                                throw 'Unknown frame: ${axe12.groupName}(${0})';
                            }
                            if (axe12.rawTile == null) {
                                axe12.rawTile = axe12.lib.pages[axe12.frameData.page].clone();
                            } else {
                                axe12.rawTile.setTexture(axe12.lib.pages[axe12.frameData.page].innerTex);
                            }
                            if (axe12.lastPage != axe12.frameData.page && axe12.onPageChange != null) {
                                axe12.onPageChange();
                            }
                            axe12.lastPage = axe12.frameData.page;
                            axe12.setFrame(0);
                        } else {
                            axe12.setEmptyTexture();
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = (this.cx + this.xr) * 24.0;
        spr2.posChanged = true;
        spr2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var52: Float = this.dir * pr.Game.ME.ftime * 0.035 * this.speed + this.syncGroup * 1.57 + this.angOffset;
        while (var52 < -3.141592653589793) {
            var52 += 6.283185307179586;
        }
        while (var52 > 3.141592653589793) {
            var52 -= 6.283185307179586;
        }
        this.ang = var52;
        var chains0Length: Int = this.chains0.length;
        var e: HSprite;
        for (i in 0...chains0Length) {
            e = this.chains0[i];
            var var63: Float;
            var63 = this.cx + this.xr;
            var var74: Float;
            var74 = Math.cos(this.ang) * i * this.radius / this.chains0.length;
            e.posChanged = true;
            e.x = var63 * 24.0 + var74;
            var var86: Float;
            var86 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var96: Float;
            var96 = Math.sin(this.ang) * i * this.radius / this.chains0.length;
            e.posChanged = true;
            e.y = var86 + var96;
            e.posChanged = true;
            e.rotation = this.ang;
        }
        var chains1Length: Int = this.chains1.length;
        for (i in 0...chains1Length) {
            e = this.chains1[i];
            var var111: Float;
            var111 = this.cx + this.xr;
            var var125: Float;
            var125 = Math.cos(this.ang) * (i + 1) * this.radius / this.chains1.length;
            e.posChanged = true;
            e.x = var111 * 24.0 - var125;
            var var137: Float;
            var137 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var var149: Float;
            var149 = Math.sin(this.ang) * (i + 1) * this.radius / this.chains1.length;
            e.posChanged = true;
            e.y = var137 - var149;
            e.posChanged = true;
            e.rotation = this.ang;
        }
        var axe02: HSprite = this.axe0;
        var var165: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
        axe02.posChanged = true;
        axe02.x = var165;
        var axe03: HSprite = this.axe0;
        var var182: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
        axe03.posChanged = true;
        axe03.y = var182;
        var axe04: HSprite = this.axe0;
        var var195: Float = 1.57 + this.ang + 0.1 * Math.cos(pr.Game.ME.ftime * 0.1);
        axe04.posChanged = true;
        axe04.rotation = var195;
        var axe12: HSprite = this.axe1;
        var var208: Float = (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * this.radius;
        axe12.posChanged = true;
        axe12.x = var208;
        var axe13: HSprite = this.axe1;
        var var225: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * this.radius;
        axe13.posChanged = true;
        axe13.y = var225;
        var axe14: HSprite = this.axe1;
        var var239: Float = 1.57 + this.ang + 0.1 * Math.cos(pr.Game.ME.ftime * 0.1);
        axe14.posChanged = true;
        axe14.rotation = var239;
        this._level.fx.tailBall(this, (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, 16711680, this.cd.fastCheck.exists(991952896), 0.4, null);
        this._level.fx.tailBall(this, (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * this.radius, 16711680, this.cd.fastCheck.exists(996147200), this.secondLastTail);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RotatingAxes.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.RotatingAxes.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var ang2: Float = this.ang;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), ang2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, ang2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var angOffset2: Float = this.angOffset;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), angOffset2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, angOffset2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var bRadius2: Float = this.bRadius;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), bRadius2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, bRadius2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var syncGroup2: Int = this.syncGroup;
        if (syncGroup2 >= 0 && syncGroup2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = syncGroup2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), syncGroup2);
            @:privateAccess out7.pos += 4;
        }
        var speed2: Float = this.speed;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), speed2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, speed2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("angOffset");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bRadius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("syncGroup");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.RotatingAxes.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.angOffset = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bRadius = float3;
        var var27: Int = __ctx.input.get(__ctx.inPos++);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.syncGroup = var27;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float4;
    }
}
