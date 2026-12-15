// This file has been completely decompiled.
package en.ltrap;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class RotatingBall extends en.LevelTrap {
    public static var __eclids: Array<Int> = [21092, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.RotatingBall);

    public var ang: Float;
    public var angOffset: Float;
    public var bRadius: Float;
    public var syncGroup: Int;
    public var speed: Float;
    public var ball: HSprite;
    public var chains: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int, syncGroup: Int, radiusCase: Null<Float> = 3.5) {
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
        this.radius = 24.0 * cast(radiusCase, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "fixation", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        this.setChainSprite();
        this.setBallSprite();
        this._level.scroller.over(this.spr);
    }

    public function setChainSprite(): Void {
        var var14: Int;
        var var57: Int;
        var var24: Null<Int>;
        var var25: Null<Float>;
        var var26: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var85: Float;
        var eFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var41: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var eRawTile: h2d.Tile;
        var eRawTile2: h2d.Tile;
        var eRawTile3: h2d.Tile;
        var var163: Float;
        var var49: Float = this.radius / Assets.gameElements.getTile("chain", 0, (null : libs.heaps.slib.TileFlipMode)).width;
        if (var49 > 0.0) {
            var var52: Int = Std.int(var49 + 0.5);
            var14 = (var52 < var49 ? var52 + 1 : var52);
        } else {
            if (var49 < 0.0) {
                var57 = Std.int(var49 - 0.5);
                var14 = (var57 < var49 ? var57 + 1 : var57);
            } else {
                var14 = 0;
            }
        }
        var var17: Array<HSprite> = ([] : Array<HSprite>);
        if (var14 > 0) {
            var17[var14 - 1] = cast null;
        }
        this.chains = var17;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            var24 = 0;
            var25 = cast 0;
            var26 = 0.5;
            if (var26 == null) {
                var26 = 0.0;
            }
            if (var25 == null) {
                var25 = 0.0;
            }
            if (var24 == null) {
                var24 = 0;
            }
            e = new HSprite(Assets.gameElements, "chain", var24, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var25, Float);
            ePivot.centerFactorY = cast(var26, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var85 = this.radius / this.chains.length;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                realX2 = eFrameData.realX;
                realY2 = eFrameData.realY;
                realWid2 = eFrameData.realWid;
                realHei2 = eFrameData.realHei;
                var41 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var41.x = -Std.int(e.pivot.coordX + realX2);
                    var41.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var41.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        var41.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = e.rawTile.width;
                rawTileHeight = e.rawTile.height;
                var41 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var41.x = -Std.int(e.pivot.coordX);
                    var41.y = -Std.int(e.pivot.coordY);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var41.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        var41.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            eRawTile = e.rawTile;
            e.rawTile.dx = var41.x;
            eRawTile2 = e.rawTile;
            e.rawTile.dy = var41.y;
            eRawTile3 = e.rawTile;
            var163 = var85 / e.rawTile.width;
            e.posChanged = true;
            e.scaleX = var163;
            e.posChanged = true;
            e.scaleY = var163;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains[i] = e;
        }
    }

    public function setBallSprite(): Void {
        var var36: h2d.col.IPoint;
        var var2: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (Main.ME != null && Main.ME.options.noBlood == false ? "spikeBall" : "spikeBall_noblood"), var2, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.ball = hSprite;
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        var ball3: HSprite = this.ball;
        var var54: Float = this.bRadius * 2.0;
        var ball2: HSprite = this.ball;
        if (!ball2.destroyed && ball2.lib != null && ball2.groupName != null && ball2.frameData != null) {
            var frameData2: FrameData = ball2.frameData;
            ball2.rawTile.setPosition(frameData2.x, frameData2.y);
            ball2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var36 = new h2d.col.IPoint();
            if (!ball2.pivot.isUndefined && !ball2.pivot.usingFactor) {
                var36.x = -Std.int(ball2.pivot.coordX + realX2);
                var36.y = -Std.int(ball2.pivot.coordY + realY2);
            } else {
                if (!ball2.pivot.isUndefined && ball2.pivot.usingFactor) {
                    var36.x = -Std.int(realWid2 * ball2.pivot.centerFactorX + realX2);
                    var36.y = -Std.int(realHei2 * ball2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ball2.rawTile.width;
            var rawTileHeight: Float = ball2.rawTile.height;
            var36 = new h2d.col.IPoint();
            if (!ball2.pivot.isUndefined && !ball2.pivot.usingFactor) {
                var36.x = -Std.int(ball2.pivot.coordX);
                var36.y = -Std.int(ball2.pivot.coordY);
            } else {
                if (!ball2.pivot.isUndefined && ball2.pivot.usingFactor) {
                    var36.x = -Std.int(rawTileWidth * ball2.pivot.centerFactorX);
                    var36.y = -Std.int(rawTileHeight * ball2.pivot.centerFactorY);
                }
            }
        }
        ball2.rawTile.dx = var36.x;
        ball2.rawTile.dy = var36.y;
        var var131: Float = var54 / ball2.rawTile.width;
        ball3.posChanged = true;
        ball3.scaleX = var131;
        ball3.posChanged = true;
        ball3.scaleY = var131;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.ball != null) {
            this.ball.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.chains != null) {
            for (s in this.chains) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var ball2: HSprite = this.ball;
        if (ball2 != null && ball2.parent != null) {
            ball2.parent.removeChild(ball2);
        }
        for (e in this.chains) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var94: Float;
        var var19: Bool;
        var var107: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var123: Bool;
        var var140: Float;
        var var143: Float;
        var var150: Float;
        var var155: Float;
        var var167: Float;
        var var181: Float;
        var var184: Float;
        var var200: Float;
        var var208: Float;
        var hero: en.Hero;
        var var235: Int;
        var cd2: tool.Cooldown;
        var var265: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var289: Float;
        var var293: Bool;
        var var298: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this._team == null) {
            e = null;
        } else {
            var var50: tool.Team = this._team;
            e = var50.opponentsIterator.reset(var50);
        }
        while (e.hasNext()) {
            e1 = e.next();
            var var59: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
            var var73: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
            var var79: Float = (e1.cx + e1.xr) * 24.0;
            var var87: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
            var94 = Math.sqrt((var79 - var59) * (var79 - var59) + (var87 - var73) * (var87 - var73));
            if (this.bRadius + e1.radius >= var94) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var101: Float = (cast 1) * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(926941184)) {
                    var19 = true;
                } else {
                    var107 = Math.ffloor(var101 * 1000.0) / 1000.0;
                    get2 = e1Cd.fastCheck.get(926941184);
                    if (get2 == null || var107 >= get2.frames || !false) {
                        if (var107 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                e1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                e1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var107;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(926941184, var107);
                                e1Cd.fastCheck.set(926941184, cdInst);
                                e1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var19 = false;
                }
                var123 = !var19;
            } else {
                var123 = false;
            }
            if (var123) {
                var var25: Array<Float> = [15.0];
                if (var25.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        var140 = var25[0];
                    } else {
                        var143 = var25[0];
                        if (null == null) {
                            var150 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var155 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var155;
                            var150 = 0.9 + ((Std.int(var155) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var167 = var143 * var150;
                        if (Type.typeof(var25[0]) == Type.ValueType.TInt) {
                            var181 = Std.int((var167 > 0.0 ? var167 + 0.5 : (var167 < 0.0 ? var167 - 0.5 : 0.0)));
                        } else {
                            var181 = var167;
                        }
                        var140 = var181;
                    }
                } else {
                    if (null == null) {
                        var184 = var25[0];
                        var140 = var184 + Math.random() * (var25[1] - var184);
                    } else {
                        var200 = var25[0];
                        var208 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var208;
                        var140 = var200 + ((Std.int(var208) & 1073741823) : Int) % 10007 / 10007.0 * (var25[1] - var200);
                    }
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, var140, null);
                a.addTag(19);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    e1.cancelVelocities();
                    if (Std.is(e1, en.Hero) || Std.is(e1, pow.PolloPower)) {
                        if (Std.is(e1, pow.PolloPower)) {
                            hero = (cast e1 : pow.PolloPower).pHero;
                        } else {
                            hero = (cast e1 : en.Hero);
                        }
                        this.onHitHero(hero);
                    }
                    e1.setAffectS(8, 0.15);
                    if (e1 == null) {
                        var235 = this.dir;
                    } else {
                        var235 = ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    e1.bump(var235 * 0.35, -0.15, null);
                    if (Std.is(e1, en.Hero)) {
                        Boot.ME.slowMo(0.4, 0.3, null, null);
                        cd2 = this.cd;
                        var265 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(931135488);
                        if (get3 == null || var265 >= get3.frames || !false) {
                            if (var265 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var265;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(931135488, var265);
                                    cd2.fastCheck.set(931135488, cdInst2);
                                    cd2.cdList.push(cdInst2);
                                }
                            }
                        }
                        cd3 = this.cd;
                        var289 = 99999.0 * this.cd.baseFps;
                        if (cd3.fastCheck.exists(1000341504)) {
                            var293 = true;
                        } else {
                            var298 = Math.ffloor(var289 * 1000.0) / 1000.0;
                            get4 = cd3.fastCheck.get(1000341504);
                            if (get4 == null || var298 >= get4.frames || !false) {
                                if (var298 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        cd3.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        cd3.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var298;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(1000341504, var298);
                                        cd3.fastCheck.set(1000341504, cdInst3);
                                        cd3.cdList.push(cdInst3);
                                    }
                                }
                            }
                            var293 = false;
                        }
                        if (!var293 && Main.ME != null && Main.ME.options.noBlood == false) {
                            this.setBloodSprite();
                        }
                    }
                }
            }
        }
    }

    public function setBloodSprite(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        var ball2: HSprite = this.ball;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (ball2.allocated && ball2.lib != null) {
                ball2.lib.removeChild(ball2);
            }
            ball2.lib = null;
            if (ball2.allocated) {
                ball2.lib.addChild(ball2);
            }
            if (ball2.pivot.isUndefined) {
                pivot2 = ball2.pivot;
                pivot2.centerFactorX = ball2.lib.defaultCenterX;
                pivot2.centerFactorY = ball2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (ball2.groupName != "spikeBallBlood") {
            ball2.groupName = "spikeBallBlood";
        }
        if (!ball2.destroyed && ball2.lib != null && ball2.groupName != null) {
            var lib3: SpriteLib = ball2.lib;
            var groupName2: String = ball2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            ball2.group = var16;
            var lib2: SpriteLib = ball2.lib;
            var groupName3: String = ball2.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            ball2.frameData = var21;
            if (ball2.frameData == null) {
                throw 'Unknown frame: ${ball2.groupName}(${0})';
            }
            if (ball2.rawTile == null) {
                ball2.rawTile = ball2.lib.pages[ball2.frameData.page].clone();
            } else {
                ball2.rawTile.setTexture(ball2.lib.pages[ball2.frameData.page].innerTex);
            }
            if (ball2.lastPage != ball2.frameData.page && ball2.onPageChange != null) {
                ball2.onPageChange();
            }
            ball2.lastPage = ball2.frameData.page;
            ball2.setFrame(0);
        } else {
            ball2.setEmptyTexture();
        }
    }

    public function onHitHero(h: en.Hero): Void {
        h.cancelMainSkills(null);
    }

    public override function postUpdate(): Void {
        var e: HSprite;
        var var70: Float;
        var var81: Float;
        var var93: Float;
        var var103: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = (this.cx + this.xr) * 24.0;
        spr2.posChanged = true;
        spr2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var var59: Float = this.dir * pr.Game.ME.ftime * 0.035 * (this.speed * (Main.ME.options.assistMode.easyTrap ? 0.75 : 1.0)) + this.syncGroup * 1.57 + this.angOffset;
        while (var59 < -3.141592653589793) {
            var59 += 6.283185307179586;
        }
        while (var59 > 3.141592653589793) {
            var59 -= 6.283185307179586;
        }
        this.ang = var59;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            e = this.chains[i];
            var70 = this.cx + this.xr;
            var81 = Math.cos(this.ang) * i * this.radius / this.chains.length;
            e.posChanged = true;
            e.x = var70 * 24.0 + var81;
            var93 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var103 = Math.sin(this.ang) * i * this.radius / this.chains.length;
            e.posChanged = true;
            e.y = var93 + var103;
            e.posChanged = true;
            e.rotation = this.ang;
        }
        var ball2: HSprite = this.ball;
        var var119: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
        ball2.posChanged = true;
        ball2.x = var119;
        var ball3: HSprite = this.ball;
        var var136: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
        ball3.posChanged = true;
        ball3.y = var136;
        var ball4: HSprite = this.ball;
        var var149: Float = 1.57 + this.ang + 0.1 * Math.cos(pr.Game.ME.ftime * 0.1);
        ball4.posChanged = true;
        ball4.rotation = var149;
        this._level.fx.tailBall(this, (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, 16711680, this.cd.fastCheck.exists(931135488), 0.4, null);
    }

    public override function _isOnScreen(): Bool {
        var var16: h2d.col.IPoint;
        var var144: h2d.col.IPoint;
        var var234: h2d.col.IPoint;
        var var326: h2d.col.IPoint;
        var var39: Float = (this.cx + this.xr) * 24.0 - this.radius;
        var ball2: HSprite = this.ball;
        if (!ball2.destroyed && ball2.lib != null && ball2.groupName != null && ball2.frameData != null) {
            var frameData2: FrameData = ball2.frameData;
            ball2.rawTile.setPosition(frameData2.x, frameData2.y);
            ball2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var16 = new h2d.col.IPoint();
            if (!ball2.pivot.isUndefined && !ball2.pivot.usingFactor) {
                var16.x = -Std.int(ball2.pivot.coordX + realX2);
                var16.y = -Std.int(ball2.pivot.coordY + realY2);
            } else {
                if (!ball2.pivot.isUndefined && ball2.pivot.usingFactor) {
                    var16.x = -Std.int(realWid2 * ball2.pivot.centerFactorX + realX2);
                    var16.y = -Std.int(realHei2 * ball2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = ball2.rawTile.width;
            var rawTileHeight: Float = ball2.rawTile.height;
            var16 = new h2d.col.IPoint();
            if (!ball2.pivot.isUndefined && !ball2.pivot.usingFactor) {
                var16.x = -Std.int(ball2.pivot.coordX);
                var16.y = -Std.int(ball2.pivot.coordY);
            } else {
                if (!ball2.pivot.isUndefined && ball2.pivot.usingFactor) {
                    var16.x = -Std.int(rawTileWidth * ball2.pivot.centerFactorX);
                    var16.y = -Std.int(rawTileHeight * ball2.pivot.centerFactorY);
                }
            }
        }
        ball2.rawTile.dx = var16.x;
        ball2.rawTile.dy = var16.y;
        var x: Float = var39 - ball2.rawTile.width / 2.0;
        var var124: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.radius;
        var ball3: HSprite = this.ball;
        if (!ball3.destroyed && ball3.lib != null && ball3.groupName != null && ball3.frameData != null) {
            var frameData3: FrameData = ball3.frameData;
            ball3.rawTile.setPosition(frameData3.x, frameData3.y);
            ball3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            var144 = new h2d.col.IPoint();
            if (!ball3.pivot.isUndefined && !ball3.pivot.usingFactor) {
                var144.x = -Std.int(ball3.pivot.coordX + realX3);
                var144.y = -Std.int(ball3.pivot.coordY + realY3);
            } else {
                if (!ball3.pivot.isUndefined && ball3.pivot.usingFactor) {
                    var144.x = -Std.int(realWid3 * ball3.pivot.centerFactorX + realX3);
                    var144.y = -Std.int(realHei3 * ball3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = ball3.rawTile.width;
            var rawTileHeight2: Float = ball3.rawTile.height;
            var144 = new h2d.col.IPoint();
            if (!ball3.pivot.isUndefined && !ball3.pivot.usingFactor) {
                var144.x = -Std.int(ball3.pivot.coordX);
                var144.y = -Std.int(ball3.pivot.coordY);
            } else {
                if (!ball3.pivot.isUndefined && ball3.pivot.usingFactor) {
                    var144.x = -Std.int(rawTileWidth2 * ball3.pivot.centerFactorX);
                    var144.y = -Std.int(rawTileHeight2 * ball3.pivot.centerFactorY);
                }
            }
        }
        ball3.rawTile.dx = var144.x;
        ball3.rawTile.dy = var144.y;
        var y: Float = var124 - ball3.rawTile.height / 2.0;
        var radius2: Float = this.radius;
        var ball4: HSprite = this.ball;
        if (!ball4.destroyed && ball4.lib != null && ball4.groupName != null && ball4.frameData != null) {
            var frameData4: FrameData = ball4.frameData;
            ball4.rawTile.setPosition(frameData4.x, frameData4.y);
            ball4.rawTile.setSize(frameData4.wid, frameData4.hei);
            var realX4: Float = frameData4.realX;
            var realY4: Float = frameData4.realY;
            var realWid4: Float = frameData4.realWid;
            var realHei4: Float = frameData4.realHei;
            var234 = new h2d.col.IPoint();
            if (!ball4.pivot.isUndefined && !ball4.pivot.usingFactor) {
                var234.x = -Std.int(ball4.pivot.coordX + realX4);
                var234.y = -Std.int(ball4.pivot.coordY + realY4);
            } else {
                if (!ball4.pivot.isUndefined && ball4.pivot.usingFactor) {
                    var234.x = -Std.int(realWid4 * ball4.pivot.centerFactorX + realX4);
                    var234.y = -Std.int(realHei4 * ball4.pivot.centerFactorY + realY4);
                }
            }
        } else {
            var rawTileWidth3: Float = ball4.rawTile.width;
            var rawTileHeight3: Float = ball4.rawTile.height;
            var234 = new h2d.col.IPoint();
            if (!ball4.pivot.isUndefined && !ball4.pivot.usingFactor) {
                var234.x = -Std.int(ball4.pivot.coordX);
                var234.y = -Std.int(ball4.pivot.coordY);
            } else {
                if (!ball4.pivot.isUndefined && ball4.pivot.usingFactor) {
                    var234.x = -Std.int(rawTileWidth3 * ball4.pivot.centerFactorX);
                    var234.y = -Std.int(rawTileHeight3 * ball4.pivot.centerFactorY);
                }
            }
        }
        ball4.rawTile.dx = var234.x;
        ball4.rawTile.dy = var234.y;
        var w: Float = (radius2 + ball4.rawTile.width / 2.0) * 2.0;
        var radius3: Float = this.radius;
        var ball5: HSprite = this.ball;
        if (!ball5.destroyed && ball5.lib != null && ball5.groupName != null && ball5.frameData != null) {
            var frameData5: FrameData = ball5.frameData;
            ball5.rawTile.setPosition(frameData5.x, frameData5.y);
            ball5.rawTile.setSize(frameData5.wid, frameData5.hei);
            var realX5: Float = frameData5.realX;
            var realY5: Float = frameData5.realY;
            var realWid5: Float = frameData5.realWid;
            var realHei5: Float = frameData5.realHei;
            var326 = new h2d.col.IPoint();
            if (!ball5.pivot.isUndefined && !ball5.pivot.usingFactor) {
                var326.x = -Std.int(ball5.pivot.coordX + realX5);
                var326.y = -Std.int(ball5.pivot.coordY + realY5);
            } else {
                if (!ball5.pivot.isUndefined && ball5.pivot.usingFactor) {
                    var326.x = -Std.int(realWid5 * ball5.pivot.centerFactorX + realX5);
                    var326.y = -Std.int(realHei5 * ball5.pivot.centerFactorY + realY5);
                }
            }
        } else {
            var rawTileWidth4: Float = ball5.rawTile.width;
            var rawTileHeight4: Float = ball5.rawTile.height;
            var326 = new h2d.col.IPoint();
            if (!ball5.pivot.isUndefined && !ball5.pivot.usingFactor) {
                var326.x = -Std.int(ball5.pivot.coordX);
                var326.y = -Std.int(ball5.pivot.coordY);
            } else {
                if (!ball5.pivot.isUndefined && ball5.pivot.usingFactor) {
                    var326.x = -Std.int(rawTileWidth4 * ball5.pivot.centerFactorX);
                    var326.y = -Std.int(rawTileHeight4 * ball5.pivot.centerFactorY);
                }
            }
        }
        ball5.rawTile.dx = var326.x;
        ball5.rawTile.dy = var326.y;
        var h: Float = (radius3 + ball5.rawTile.height / 2.0) * 2.0;
        var viewport2: Viewport = this._level.viewport;
        if (!(viewport2.x + (viewport2.wid >> 1) + 24.0 < x) && !(x + w < viewport2.x - (viewport2.wid >> 1) - 24.0)) {
            if (!(viewport2.y + (viewport2.hei >> 1) + 24.0 < y) && !(y + h < viewport2.y - (viewport2.hei >> 1) - 24.0)) {
                return true;
            }
            return false;
        }
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.RotatingBall.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.RotatingBall.__clid;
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
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.RotatingBall.__clid);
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var25: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var27: Int = input2.get(inPos2);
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
