// This file has been completely decompiled.
package en.ltrap;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class RotatingAxes extends en.LevelTrap {
    public static var __eclids: Array<Int> = [18034, 41441, 38538];

    @:s public var ang: Float;
    @:s public var angOffset: Float;
    @:s public var bRadius: Float;
    @:s public var syncGroup: Int;
    @:s public var speed: Float;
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
        var dir: Int = ((syncGroup % 2 == 0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.bRadius = 16.799999999999997;
        this.ang = 0.0;
        this.angOffset = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.radius = 24 * cast(radiusCase, Int);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.secondLastTail = { tailX: 0.0, tailY: 0.0, tailTime: 0.0 };
        var time: Float = Sys.time();
        this.secondLastTail.tailTime = time - 99.0;
        super.initSprite(Assets.gameElements, "fixation", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var value: Float = this.radius / Assets.gameElements.getTile("stick").width;
        var n: Int;
        if (value > 0.0) {
            var n2: Int = Std.int(value + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value < 0.0) {
                var n3: Int = Std.int(value - 0.5);
                n = (n3 < value ? n3 + 1 : n3);
            } else {
                n = 0;
            }
        }
        var chains: Array<HSprite> = ([] : Array<HSprite>);
        if (n > 0) {
            chains[n - 1] = cast null;
        }
        this.chains0 = chains;
        for (i in 0...this.chains0.length) {
            var n4: Null<Int> = 0;
            var centerFactorX: Null<Float> = cast 0;
            var centerFactorY: Null<Float> = 0.5;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object> = null;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "stick", n4);
            if (__dcNp != null) {
                __dcNp.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (__dcNs != null) {
                e.smooth = __dcNs;
            }
            var value2: Float;
            value2 = this.radius / this.chains0.length;
            var iPoint: h2d.col.IPoint;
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
                iPoint = new h2d.col.IPoint();
                if (e.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(e.pivot.coordX + realX2);
                    iPoint.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (e.pivot.isUsingFactor()) {
                        iPoint.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = e.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = e.rawTile.height;
                iPoint = new h2d.col.IPoint();
                if (e.pivot.isUsingCoord()) {
                    iPoint.x = -Std.int(e.pivot.coordX);
                    iPoint.y = -Std.int(e.pivot.coordY);
                } else {
                    if (e.pivot.isUsingFactor()) {
                        iPoint.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            e.rawTile.dx = iPoint.x;
            e.rawTile.dy = iPoint.y;
            var scaleX: Float;
            scaleX = value2 / e.rawTile.width;
            e.scaleX = scaleX;
            e.scaleY = scaleX;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains0[i] = e;
        }
        var value3: Float = this.radius / Assets.gameElements.getTile("stick").width;
        var n5: Int;
        if (value3 > 0.0) {
            var n6: Int = Std.int(value3 + 0.5);
            n5 = (n6 < value3 ? n6 + 1 : n6);
        } else {
            if (value3 < 0.0) {
                var n7: Int = Std.int(value3 - 0.5);
                n5 = (n7 < value3 ? n7 + 1 : n7);
            } else {
                n5 = 0;
            }
        }
        var chains2: Array<HSprite> = ([] : Array<HSprite>);
        if (n5 > 0) {
            chains2[n5 - 1] = cast null;
        }
        this.chains1 = chains2;
        for (i in 0...this.chains1.length) {
            var n8: Null<Int> = 0;
            var centerFactorX2: Null<Float> = cast 0;
            var centerFactorY2: Null<Float> = 0.5;
            var __dcNs2: Null<Bool> = null;
            var __dcNp2: Null<h2d.Object> = null;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n8 == null) {
                n8 = 0;
            }
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "stick", n8);
            if (__dcNp2 != null) {
                __dcNp2.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(centerFactorX2, Float);
            e1Pivot.centerFactorY = cast(centerFactorY2, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (__dcNs2 != null) {
                e1.smooth = __dcNs2;
            }
            var value4: Float;
            value4 = this.radius / this.chains1.length;
            var iPoint2: h2d.col.IPoint;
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
                iPoint2 = new h2d.col.IPoint();
                if (e1.pivot.isUsingCoord()) {
                    iPoint2.x = -Std.int(e1.pivot.coordX + realX3);
                    iPoint2.y = -Std.int(e1.pivot.coordY + realY3);
                } else {
                    if (e1.pivot.isUsingFactor()) {
                        iPoint2.x = -Std.int(realWid3 * e1.pivot.centerFactorX + realX3);
                        iPoint2.y = -Std.int(realHei3 * e1.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                var rawTileWidth2: Float;
                rawTileWidth2 = e1.rawTile.width;
                var rawTileHeight2: Float;
                rawTileHeight2 = e1.rawTile.height;
                iPoint2 = new h2d.col.IPoint();
                if (e1.pivot.isUsingCoord()) {
                    iPoint2.x = -Std.int(e1.pivot.coordX);
                    iPoint2.y = -Std.int(e1.pivot.coordY);
                } else {
                    if (e1.pivot.isUsingFactor()) {
                        iPoint2.x = -Std.int(rawTileWidth2 * e1.pivot.centerFactorX);
                        iPoint2.y = -Std.int(rawTileHeight2 * e1.pivot.centerFactorY);
                    }
                }
            }
            e1.rawTile.dx = iPoint2.x;
            e1.rawTile.dy = iPoint2.y;
            var scaleX2: Float;
            scaleX2 = value4 / e1.rawTile.width;
            e1.scaleX = scaleX2;
            e1.scaleY = scaleX2;
            this._level.scroller.addChildAt(e1, this.curLayer);
            this.chains1[i] = e1;
        }
        var n9: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        var __dcNs3: Null<Bool> = null;
        var __dcNp3: Null<h2d.Object> = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n9 == null) {
            n9 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "axeBall", n9);
        if (__dcNp3 != null) {
            __dcNp3.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX3, Float);
        pivot2.centerFactorY = cast(centerFactorY3, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs3 != null) {
            hSprite.smooth = __dcNs3;
        }
        this.axe0 = hSprite;
        this._level.scroller.addChildAt(this.axe0, this.curLayer);
        var axe03: HSprite = this.axe0;
        var value5: Float = this.bRadius * 2.0;
        var axe02: HSprite = this.axe0;
        var iPoint3: h2d.col.IPoint;
        if (!axe02.destroyed && axe02.lib != null && axe02.groupName != null && axe02.frameData != null) {
            var frameData2: FrameData = axe02.frameData;
            axe02.rawTile.setPosition(frameData2.x, frameData2.y);
            axe02.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX4: Float = frameData2.realX;
            var realY4: Float = frameData2.realY;
            var realWid4: Float = frameData2.realWid;
            var realHei4: Float = frameData2.realHei;
            iPoint3 = new h2d.col.IPoint();
            if (axe02.pivot.isUsingCoord()) {
                iPoint3.x = -Std.int(axe02.pivot.coordX + realX4);
                iPoint3.y = -Std.int(axe02.pivot.coordY + realY4);
            } else {
                if (axe02.pivot.isUsingFactor()) {
                    iPoint3.x = -Std.int(realWid4 * axe02.pivot.centerFactorX + realX4);
                    iPoint3.y = -Std.int(realHei4 * axe02.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = axe02.rawTile.width;
            var rawTileHeight3: Float = axe02.rawTile.height;
            iPoint3 = new h2d.col.IPoint();
            if (axe02.pivot.isUsingCoord()) {
                iPoint3.x = -Std.int(axe02.pivot.coordX);
                iPoint3.y = -Std.int(axe02.pivot.coordY);
            } else {
                if (axe02.pivot.isUsingFactor()) {
                    iPoint3.x = -Std.int(rawTileWidth3 * axe02.pivot.centerFactorX);
                    iPoint3.y = -Std.int(rawTileHeight3 * axe02.pivot.centerFactorY);
                }
            }
        }
        axe02.rawTile.dx = iPoint3.x;
        axe02.rawTile.dy = iPoint3.y;
        var scaleX3: Float = value5 / axe02.rawTile.width + 0.2;
        axe03.scaleX = scaleX3;
        axe03.scaleY = scaleX3;
        var n10: Null<Int> = 0;
        var centerFactorX4: Null<Float> = 0.5;
        var centerFactorY4: Null<Float> = 0.5;
        var __dcNs4: Null<Bool> = null;
        var __dcNp4: Null<h2d.Object> = null;
        if (centerFactorY4 == null) {
            centerFactorY4 = 0.0;
        }
        if (centerFactorX4 == null) {
            centerFactorX4 = 0.0;
        }
        if (n10 == null) {
            n10 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "axeBall", n10);
        if (__dcNp4 != null) {
            __dcNp4.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX4, Float);
        pivot3.centerFactorY = cast(centerFactorY4, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs4 != null) {
            hSprite2.smooth = __dcNs4;
        }
        this.axe1 = hSprite2;
        this._level.scroller.addChildAt(this.axe1, this.curLayer);
        var axe13: HSprite = this.axe1;
        var value6: Float = this.bRadius * 2.0;
        var axe12: HSprite = this.axe1;
        var iPoint4: h2d.col.IPoint;
        if (!axe12.destroyed && axe12.lib != null && axe12.groupName != null && axe12.frameData != null) {
            var frameData3: FrameData = axe12.frameData;
            axe12.rawTile.setPosition(frameData3.x, frameData3.y);
            axe12.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX5: Float = frameData3.realX;
            var realY5: Float = frameData3.realY;
            var realWid5: Float = frameData3.realWid;
            var realHei5: Float = frameData3.realHei;
            iPoint4 = new h2d.col.IPoint();
            if (axe12.pivot.isUsingCoord()) {
                iPoint4.x = -Std.int(axe12.pivot.coordX + realX5);
                iPoint4.y = -Std.int(axe12.pivot.coordY + realY5);
            } else {
                if (axe12.pivot.isUsingFactor()) {
                    iPoint4.x = -Std.int(realWid5 * axe12.pivot.centerFactorX + realX5);
                    iPoint4.y = -Std.int(realHei5 * axe12.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = axe12.rawTile.width;
            var rawTileHeight4: Float = axe12.rawTile.height;
            iPoint4 = new h2d.col.IPoint();
            if (axe12.pivot.isUsingCoord()) {
                iPoint4.x = -Std.int(axe12.pivot.coordX);
                iPoint4.y = -Std.int(axe12.pivot.coordY);
            } else {
                if (axe12.pivot.isUsingFactor()) {
                    iPoint4.x = -Std.int(rawTileWidth4 * axe12.pivot.centerFactorX);
                    iPoint4.y = -Std.int(rawTileHeight4 * axe12.pivot.centerFactorY);
                }
            }
        }
        axe12.rawTile.dx = iPoint4.x;
        axe12.rawTile.dy = iPoint4.y;
        var scaleX4: Float = value6 / axe12.rawTile.width + 0.2;
        axe13.scaleX = scaleX4;
        axe13.scaleY = scaleX4;
        this._level.scroller.over(this.spr);
        this._level.lAudio.addAmbientPoint((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/trap_axe_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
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
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var value: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
            var value3: Float = (e1.cx + e1.xr) * 24.0;
            var value4: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var value5: Float = Math.sqrt((value3 - value) * (value3 - value) + (value4 - value2) * (value4 - value2));
            if (this.bRadius + e1.radius >= value5 && !e1.cd._hasSetF(926941184, (cast 1) * e1.cd.baseFps, false)) {
                this.hitHero(e1, 0);
            }
            var value6: Float = (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * this.radius;
            var value7: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * this.radius;
            var value8: Float = (e1.cx + e1.xr) * 24.0;
            var value9: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var value10: Float;
            value10 = Math.sqrt((value8 - value6) * (value8 - value6) + (value9 - value7) * (value9 - value7));
            if (this.bRadius + e1.radius >= value10 && !e1.cd._hasSetF(926941184, (cast 1) * e1.cd.baseFps, false)) {
                this.hitHero(e1, 1);
            }
        }
    }

    public function hitHero(e: Entity, axeID: Int): Void {
        var values: Array<Float> = [15.0];
        var rand: libs.Rand = null;
        var value: Float;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value = values[0];
            } else {
                var value2: Float;
                value2 = values[0];
                var value3: Float;
                if (rand == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    value3 = 0.9 + rand.rand() * 0.20000000000000007;
                }
                var value4: Float;
                value4 = value2 * value3;
                var value5: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                value = value5;
            }
        } else {
            if (rand == null) {
                var value6: Float;
                value6 = values[0];
                var value7: Float;
                value7 = values[1];
                value = value6 + Math.random() * (value7 - value6);
            } else {
                var value8: Float;
                value8 = values[0];
                value = value8 + rand.rand() * (values[1] - value8);
            }
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, value, null);
        a.addTag(19);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            e.cancelVelocities();
            if (Std.is(e, en.Hero)) {
                (cast e : en.Hero).cancelMainSkills(null);
            }
            e.setAffectS(8, 0.15);
            var dir: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
            e.bump(dir * 0.35, -0.15, null);
            if (Std.is(e, en.Hero)) {
                Boot.ME.slowMo(0.4, 0.3, null, null);
                if (axeID == 0) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(991952896, this.cd.baseFps, false);
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var value9: Float;
                    value9 = 99999.0 * this.cd.baseFps;
                    var flag: Bool;
                    if (cd3.fastCheck.exists(994050048)) {
                        flag = true;
                    } else {
                        cd3._setF(994050048, value9, false);
                        flag = false;
                    }
                    if (!flag && Main.ME != null && Main.ME.options.noBlood == false) {
                        var axe02: HSprite;
                        axe02 = this.axe0;
                        var rtVisualLibrary71:SpriteLib = null;
                        var rtVisualFrame71:Int = 0;
                        if (rtVisualLibrary71 != null) {
                            if (rtVisualLibrary71.pages == null || rtVisualLibrary71.pages.length == 0) {
                                throw "sprite sheet has no backing texture, please generate one";
                            }
                            if (axe02.allocated && axe02.lib != null) {
                                axe02.lib.removeChild(axe02);
                            }
                            axe02.lib = rtVisualLibrary71;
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
                        if ("axeBallBlood" != axe02.groupName) {
                            axe02.groupName = "axeBallBlood";
                        }
                        if (!axe02.destroyed && axe02.lib != null && axe02.groupName != null) {
                            var lib3: SpriteLib;
                            lib3 = axe02.lib;
                            var groupName2: String;
                            groupName2 = axe02.groupName;
                            var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                            axe02.group = currentGroup;
                            var lib2: SpriteLib;
                            lib2 = axe02.lib;
                            var groupName3: String;
                            groupName3 = axe02.groupName;
                            var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                            var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame71]);
                            axe02.frameData = frame;
                            if (axe02.frameData == null) {
                                throw 'Unknown frame: ${axe02.groupName}(${rtVisualFrame71})';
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
                            axe02.setFrame(rtVisualFrame71);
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
                    var value10: Float;
                    value10 = 99999.0 * this.cd.baseFps;
                    var flag2: Bool;
                    if (cd5.fastCheck.exists(998244352)) {
                        flag2 = true;
                    } else {
                        cd5._setF(998244352, value10, false);
                        flag2 = false;
                    }
                    if (!flag2 && Main.ME != null && Main.ME.options.noBlood == false) {
                        var axe12: HSprite;
                        axe12 = this.axe1;
                        var rtVisualLibrary143:SpriteLib = null;
                        var rtVisualFrame143:Int = 0;
                        if (rtVisualLibrary143 != null) {
                            if (rtVisualLibrary143.pages == null || rtVisualLibrary143.pages.length == 0) {
                                throw "sprite sheet has no backing texture, please generate one";
                            }
                            if (axe12.allocated && axe12.lib != null) {
                                axe12.lib.removeChild(axe12);
                            }
                            axe12.lib = rtVisualLibrary143;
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
                        if ("axeBallBlood" != axe12.groupName) {
                            axe12.groupName = "axeBallBlood";
                        }
                        if (!axe12.destroyed && axe12.lib != null && axe12.groupName != null) {
                            var lib4: SpriteLib;
                            lib4 = axe12.lib;
                            var groupName4: String;
                            groupName4 = axe12.groupName;
                            var currentGroup3: LibGroup = (groupName4 == null ? lib4.currentGroup : lib4.groups.get(groupName4));
                            axe12.group = currentGroup3;
                            var lib5: SpriteLib;
                            lib5 = axe12.lib;
                            var groupName5: String;
                            groupName5 = axe12.groupName;
                            var currentGroup4: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                            var frame2: FrameData = (currentGroup4 == null ? null : currentGroup4.frames[rtVisualFrame143]);
                            axe12.frameData = frame2;
                            if (axe12.frameData == null) {
                                throw 'Unknown frame: ${axe12.groupName}(${rtVisualFrame143})';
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
                            axe12.setFrame(rtVisualFrame143);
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
        var spr: HSprite = this.spr;
        spr.x = (this.cx + this.xr) * 24.0;
        spr.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var ang: Float = this.dir * pr.Game.ME.ftime * 0.035 * this.speed + this.syncGroup * 1.57 + this.angOffset;
        while (ang < -3.141592653589793) {
            ang += 6.283185307179586;
        }
        while (ang > 3.141592653589793) {
            ang -= 6.283185307179586;
        }
        this.ang = ang;
        var chains0Length: Int = this.chains0.length;
        var e: HSprite;
        for (i in 0...chains0Length) {
            e = this.chains0[i];
            var value: Float;
            value = this.cx + this.xr;
            var value2: Float;
            value2 = Math.cos(this.ang) * i * this.radius / this.chains0.length;
            e.x = value * 24.0 + value2;
            var value3: Float;
            value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value4: Float;
            value4 = Math.sin(this.ang) * i * this.radius / this.chains0.length;
            e.y = value3 + value4;
            e.rotation = this.ang;
        }
        var chains1Length: Int = this.chains1.length;
        for (i in 0...chains1Length) {
            e = this.chains1[i];
            var value5: Float;
            value5 = this.cx + this.xr;
            var value6: Float;
            value6 = Math.cos(this.ang) * (i + 1) * this.radius / this.chains1.length;
            e.x = value5 * 24.0 - value6;
            var value7: Float;
            value7 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var value8: Float;
            value8 = Math.sin(this.ang) * (i + 1) * this.radius / this.chains1.length;
            e.y = value7 - value8;
            e.rotation = this.ang;
        }
        var axe02: HSprite = this.axe0;
        var x: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
        axe02.x = x;
        var axe03: HSprite = this.axe0;
        var y: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
        axe03.y = y;
        var axe04: HSprite = this.axe0;
        var rotation: Float = 1.57 + this.ang + 0.1 * Math.cos(pr.Game.ME.ftime * 0.1);
        axe04.rotation = rotation;
        var axe12: HSprite = this.axe1;
        var x2: Float = (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * this.radius;
        axe12.x = x2;
        var axe13: HSprite = this.axe1;
        var y2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * this.radius;
        axe13.y = y2;
        var axe14: HSprite = this.axe1;
        var rotation2: Float = 1.57 + this.ang + 0.1 * Math.cos(pr.Game.ME.ftime * 0.1);
        axe14.rotation = rotation2;
        this._level.fx.tailBall(this, (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, 16711680, this.cd.fastCheck.exists(991952896), 0.4, null);
        this._level.fx.tailBall(this, (this.cx + this.xr) * 24.0 - Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - Math.sin(this.ang) * this.radius, 16711680, this.cd.fastCheck.exists(996147200), this.secondLastTail);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RotatingAxes.__eclids;
    }
}
