// This file has been completely decompiled.
package en.ltrap;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import shader.GlowKey;

enum __ClosureCtx_11771 {
    Ctx(arg0: Float, arg1: Float, arg2: en.ltrap.LightningWall);
}

class LightningWall extends en.LevelTrap {
    public static var __eclids: Array<Int> = [27514, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.LightningWall);

    public var isVertical: Bool;
    public var rot: Int;
    public var len: Int;
    public var endBallX: Float;
    public var endBallY: Float;
    public var endBall: HSprite;
    public var lightningMainColor: Int;
    public var lightningSecColor: Int;
    public var soundEvent: Event;

    public function new(lvl: pr.Level, x: Int, y: Int, custId: String) {
        var var10: Int;
        var var16: LevelMap;
        var var19: LevelMap;
        var cx2: Int;
        var var92: Int;
        var var23: LevelMap;
        var var113: Int;
        var cy3: Int;
        this.soundEvent = null;
        this.lightningSecColor = 10114219;
        this.lightningMainColor = 54015;
        super(lvl, x, y);
        this.radius = 14.399999999999999;
        this.hei = 24.0;
        super.disableAllPhysics();
        this.rot = -1;
        if (custId != null) {
            if (custId == null) {
                var10 = -1;
            } else {
                var10 = switch (custId) {
                    case "bottom", "down": 2;
                    case "left": 3;
                    case "right": 1;
                    case "top", "up": 0;
                    default: -1;
                }
            }
            this.rot = var10;
        }
        if (this.rot < 0) {
            this.rot = 0;
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var var71: Int = this.cx - 1;
            var cy2: Int = this.cy;
            if (var71 < 0 || var71 >= var16.wid || cy2 < 0 || cy2 >= var16.hei || var16.collisions[var71 + cy2 * var16.wid] & 1 != 0) {
                this.rot = 1;
            } else {
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                cx2 = this.cx;
                var92 = this.cy - 1;
                if (cx2 < 0 || cx2 >= var19.wid || var92 < 0 || var92 >= var19.hei || var19.collisions[cx2 + var92 * var19.wid] & 1 != 0) {
                    this.rot = 2;
                } else {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    var113 = this.cx + 1;
                    cy3 = this.cy;
                    if (var113 < 0 || var113 >= var23.wid || cy3 < 0 || cy3 >= var23.hei || var23.collisions[var113 + cy3 * var23.wid] & 1 != 0) {
                        this.rot = 3;
                    }
                }
            }
        }
        if (this.rot != 0 && this.rot != 2) {
            this.isVertical = false;
        } else {
            this.isVertical = true;
        }
        this.onRotSet(this.rot);
        this.setLenght();
        this.xr = 0.5;
        this.yr = 1.0;
        this.iterateCells(function(x: Int, y: Int) {
        this.setSpot(x + -1, y + -1, true);
        this.setSpot(x + -1, y, true);
        this.setSpot(x + -1, y + 1, true);
        this.setSpot(x, y + -1, true);
        this.setSpot(x, y, true);
        this.setSpot(x, y + 1, true);
        this.setSpot(x + 1, y + -1, true);
        this.setSpot(x + 1, y, true);
        this.setSpot(x + 1, y + 1, true);
    });
        this.onScreenPadding = (this.len + 1) * 24;
    }

    public function setLenght(): Void {
        var var5: LevelMap;
        var var32: Int;
        this.len = 0;
        var x: Int = this.cx;
        var y: Int = this.cy;
        while (true) {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            if (x < 0 || x >= var5.wid || y < 0 || y >= var5.hei || var5.collisions[x + y * var5.wid] & 1 != 0) {
                break;
            }
            var rot2: Int = this.rot;
            switch (rot2) {
                case 0:
                    y--;
                case 1:
                    x++;
                case 2:
                    y++;
                case 3:
                    x--;
            }
            this.len++;
        }
        var len2: Int = this.len;
        var var31: Int = Std.int(cast 15);
        if (len2 < var31) {
            var32 = len2;
        } else {
            var32 = var31;
        }
        this.len = var32;
    }

    public function setSpot(x: Int, y: Int, active: Bool): Void {
        var var5: LevelMap;
        var var12: LevelMap;
        var var18: LevelMap;
        var var22: LevelMap;
        if (active) {
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            var5.addSpot(28, x, y);
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            var12.addSpot(23, x, y);
        } else {
            if (this._level == null) {
                var18 = null;
            } else {
                var18 = this._level.map;
            }
            var18.removeSpot(28, x, y);
            if (this._level == null) {
                var22 = null;
            } else {
                var22 = this._level.map;
            }
            var22.removeSpot(23, x, y);
        }
    }

    public override function initGfx(): Void {
        var var13: Null<Float>;
        var var45: Null<Float>;
        super.initGfx();
        var invert: Bool = this.rot == 0 || this.rot == 3;
        var rot2: Int = this.rot;
        var ang: Float = switch (rot2) {
            case 0, 2: Math.PI * 0.5;
            default: 0.0;
        }
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var11: String = (invert ? "trapWall_Right" : "trapWall_Left");
        if (invert) {
            var13 = cast 0;
        } else {
            var13 = cast 1;
        }
        super.initSprite(assetsGameElements, var11, var13, 0.5, Const.DP_FOREGROUND, null, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = ang;
        var var43: Null<Int> = 0;
        if (invert) {
            var45 = 1.0;
        } else {
            var45 = 0.0;
        }
        var var48: Null<Float> = 0.5;
        if (var48 == null) {
            var48 = 0.0;
        }
        if (var45 == null) {
            var45 = 0.0;
        }
        if (var43 == null) {
            var43 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, (invert ? "trapWall_Left" : "trapWall_Right"), var43, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var45, Float);
        pivot2.centerFactorY = cast(var48, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.endBall = hSprite;
        var endBall2: HSprite = this.endBall;
        endBall2.posChanged = true;
        endBall2.rotation = ang;
        this._level.scroller.addChildAt(this.endBall, this.curLayer);
        var var30: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var30[0] = cast { inner: -7540481 };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var30);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.spr.addShader(glowShader) : GlowKey);
        (cast this.endBall.addShader(glowShader) : GlowKey);
    }

    public function iterateCells(cb: ((Int, Int) -> Void)): Void {
        var left: Int;
        var right: Int;
        var top: Int;
        var bottom: Int;
        var var11: Int;
        if (this.rot != 3) {
            left = this.cx;
        } else {
            left = this.cx - this.len + 1;
        }
        if (this.rot != 1) {
            right = this.cx;
        } else {
            right = this.cx + this.len - 1;
        }
        if (this.rot != 0) {
            top = this.cy;
        } else {
            top = this.cy - this.len + 1;
        }
        if (this.rot != 2) {
            bottom = this.cy;
        } else {
            bottom = this.cy + this.len - 1;
        }
        var var8: Int = right + 1;
        for (x in left...var8) {
            var11 = bottom + 1;
            for (y in top...var11) {
                cb(x, y);
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.endBallX = this.getEndX();
        this.endBallY = this.getEndY();
        var endBall2: HSprite = this.endBall;
        endBall2.posChanged = true;
        endBall2.x = this.endBallX;
        endBall2.posChanged = true;
        endBall2.y = this.endBallY;
        this.initSfx();
    }

    public function initSfx(): Void {
        var soundX: Float = (this.cx + this.xr) * 24.0 + (this.endBallX - (this.cx + this.xr) * 24.0) * 0.5;
        var soundY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (this.endBallY - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) * 0.5;
        this.soundEvent = this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/trap_electric_loop.wav", hxd.res.Sound) : hxd.res.Sound), soundX, soundY, 0.25, null, null);
        this.soundEvent.holdWhile(() -> this.canBeActive(), true, 0.25, (__anon_26767).bind(__ClosureCtx_11771.Ctx(soundX, soundY, this), _));
    }

    public function canBeActive(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        var endBall2: HSprite = this.endBall;
        if (endBall2 != null && endBall2.parent != null) {
            endBall2.parent.removeChild(endBall2);
        }
        this.endBall = null;
    }

    public function getEndX(): Float {
        var var7: Float = this.cx + this.xr;
        var rot2: Int = this.rot;
        var var4: Int = switch (rot2) {
            case 1: (this.len - 1) * 24;
            case 3: -(this.len - 1) * 24;
            default: 0;
        }
        return var7 * 24.0 + var4;
    }

    public function getEndY(): Float {
        var var12: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var rot2: Int = this.rot;
        var var5: Int = switch (rot2) {
            case 0: -(this.len - 1) * 24;
            case 2: (this.len - 1) * 24;
            default: 0;
        }
        return var12 + var5;
    }

    public function getWallAng(): Float {
        var rot2: Int = this.rot;
        switch (rot2) {
            case 0:
                return -1.57;
            case 1:
                return 0.0;
            case 2:
                return 1.57;
            default:
                return 3.14;
        }
    }

    public function hitHero(e: en.Hero, from: tool.FPoint): Void {
        var item2: h2d.col.IPoint;
        var var19: LevelMap;
        var x2: Int;
        var var59: Int;
        var var23: LevelMap;
        var x4: Int;
        var y3: Int;
        var var91: Bool;
        var var93: LevelMap;
        var var100: Int;
        var var30: Bool;
        var var31: SpotFlags;
        var var108: Int;
        var var113: Bool;
        var var116: Bool;
        var var135: tool.DecisionHelper.DecisionElement;
        var score2: Float;
        var item3: h2d.col.IPoint;
        var eLastStablePt: tool.CPoint;
        var x3: Null<Float>;
        var y2: Null<Float>;
        var cx3: Float;
        var cy2: Float;
        var cx2: Float;
        var cy3: Float;
        var var157: Float;
        var cx4: Float;
        var cy4: Float;
        var var162: Float;
        var var163: Float;
        var item4: h2d.col.IPoint;
        var var192: Float;
        var var200: Float;
        var var204: Float;
        var var208: Float;
        var var211: tool.DecisionHelper.DecisionElement;
        var item6: h2d.col.IPoint;
        var var282: tool.DecisionHelper.DecisionElement;
        var item5: h2d.col.IPoint;
        var var248: tool.DecisionHelper.DecisionElement;
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast Bresenham.getDisc(e.lastStablePt.cx, e.lastStablePt.cy, 10) : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var49 in 0...dhElementsCount) {
            if (!dh.all[var49].out) {
                item2 = dh.all[var49].item;
                if (this._level == null) {
                    var19 = null;
                } else {
                    var19 = this._level.map;
                }
                x2 = item2.x;
                var59 = item2.y + 1;
                if (x2 < 0 || x2 >= var19.wid || var59 < 0 || var59 >= var19.hei || var19.collisions[x2 + var59 * var19.wid] & 1 != 0) {
                    if (this._level == null) {
                        var23 = null;
                    } else {
                        var23 = this._level.map;
                    }
                    x4 = item2.x;
                    y3 = item2.y;
                    var91 = !(x4 < 0 || x4 >= var23.wid || y3 < 0 || y3 >= var23.hei || var23.collisions[x4 + y3 * var23.wid] & 1 != 0);
                } else {
                    var91 = false;
                }
                if (var91) {
                    if (this._level == null) {
                        var93 = null;
                    } else {
                        var93 = this._level.map;
                    }
                    var100 = item2.x + item2.y * var93.wid;
                    if (var100 >= var93.fastSpots.length) {
                        var30 = false;
                    } else {
                        var31 = var93.fastSpots[var100];
                        if (var31 != null) {
                            if (31 < 28) {
                                var108 = var31.high;
                            } else {
                                var108 = var31.low;
                            }
                            var30 = var108 & 1 << 28 != 0;
                        } else {
                            var30 = false;
                        }
                    }
                    var113 = !var30;
                } else {
                    var113 = false;
                }
                var116 = !var113;
            } else {
                var116 = false;
            }
            if (var116) {
                dh.all[var49].out = true;
            }
        }
        var dhElementsCount2: Int = dh.elementsCount;
        for (var126 in 0...dhElementsCount2) {
            if (!dh.all[var126].out) {
                var135 = dh.all[var126];
                score2 = var135.score;
                item3 = dh.all[var126].item;
                eLastStablePt = e.lastStablePt;
                x3 = (item3.x : Float);
                y2 = (item3.y : Float);
                if (null != null) {
                    cx3 = eLastStablePt.cx;
                    cy2 = eLastStablePt.cy;
                    cx2 = null.cx;
                    cy3 = null.cy;
                    var157 = Math.sqrt((cx3 - cx2) * (cx3 - cx2) + (cy2 - cy3) * (cy2 - cy3));
                } else {
                    cx4 = eLastStablePt.cx;
                    cy4 = eLastStablePt.cy;
                    var162 = cast(x3, Float);
                    var163 = cast(y2, Float);
                    var157 = Math.sqrt((cx4 - var162) * (cx4 - var162) + (cy4 - var163) * (cy4 - var163));
                }
                var135.score = score2 + -var157;
            }
        }
        var dhElementsCount3: Int = dh.elementsCount;
        for (var175 in 0...dhElementsCount3) {
            if (!dh.all[var175].out) {
                item4 = dh.all[var175].item;
                var192 = e.cx + e.xr;
                var200 = e.cy + e.yr - 0.020833333333333332 * e.hei;
                var204 = item4.x + 0.5;
                var208 = item4.y + 0.5;
                var211 = dh.all[var175];
                var211.score += -Math.sqrt((var192 - var204) * (var192 - var204) + (var200 - var208) * (var200 - var208)) * 0.2;
            }
        }
        if (this.rot != 1 && this.rot != 3) {
            var dhElementsCount5: Int = dh.elementsCount;
            for (var266 in 0...dhElementsCount5) {
                if (!dh.all[var266].out) {
                    item6 = dh.all[var266].item;
                    var282 = dh.all[var266];
                    var282.score += (this.lastStablePt.cx < this.cx && item6.x < this.cx || this.cx < this.lastStablePt.cx && this.cx < item6.x ? 50.0 : 0.0);
                }
            }
        } else {
            var dhElementsCount4: Int = dh.elementsCount;
            for (var232 in 0...dhElementsCount4) {
                if (!dh.all[var232].out) {
                    item5 = dh.all[var232].item;
                    var248 = dh.all[var232];
                    var248.score += (this.cy >= e.lastStablePt.cy && this.cy >= item5.y || this.cy < e.lastStablePt.cy && this.cy < item5.y ? 50.0 : 0.0);
                }
            }
        }
        var to: h2d.col.IPoint = dh.getBest();
        if (to != null) {
            var eLastStablePt2: tool.CPoint = e.lastStablePt;
            eLastStablePt2.cx = to.x;
            eLastStablePt2.cy = to.y;
        }
        e.respawnOnLastStable(false, 0.75);
        this.tpFeedback(e, from);
    }

    public function tpFeedback(e: en.Hero, from: tool.FPoint): Void {
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/trap_electric_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.fx.entityTeleport(from.x, from.y, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 16711680);
        this._level.fx.heroRespawnArrival((e.cx + e.xr) * 24.0 + e.dir * 5, (e.cy + e.yr) * 24.0, 13796397);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, subIndex);
        if (k == "charging") {
            var cd2: tool.Cooldown = this.cd;
            var var21: Float = Math.ffloor((cast 99999) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(721420288);
            if (get2 == null || var21 >= get2.frames || !false) {
                if (var21 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var21;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(721420288, var21);
                        cd2.fastCheck.set(721420288, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        this.updateLightning();
    }

    public function updateLightning(): Void {
        var var9: Bool;
        var var40: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var56: Bool;
        var var81: Int;
        var var85: Int;
        var var25: LevelMap;
        var var124: Float;
        var var132: Bool;
        var var31: Bool;
        var var145: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var165: Bool;
        if (this.cd.fastCheck.exists(721420288)) {
            var cd2: tool.Cooldown = this.cd;
            var var34: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(954204160)) {
                var9 = true;
            } else {
                var40 = Math.ffloor(var34 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(954204160);
                if (get2 == null || var40 >= get2.frames || !false) {
                    if (var40 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var40;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(954204160, var40);
                            cd2.fastCheck.set(954204160, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var56 = !var9;
        } else {
            var56 = false;
        }
        if (var56 && this.canBeActive()) {
            var fx2: Fx = this._level.fx;
            var var62: Float = this.cx + this.xr;
            var var74: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var endBallX2: Float = this.endBallX;
            var endBallY2: Float = this.endBallY;
            if (this.cd.fastCheck.exists(952107008)) {
                var81 = 16776960;
            } else {
                var81 = this.lightningMainColor;
            }
            if (this.cd.fastCheck.exists(952107008)) {
                var85 = 16721408;
            } else {
                var85 = this.lightningSecColor;
            }
            fx2.lightningWall(var62 * 24.0, var74, endBallX2, endBallY2, 0.0, 0.0, var81, var85, true, null);
            if (this._level == null) {
                var25 = null;
            } else {
                var25 = this._level.map;
            }
            var var92: Int = Std.int(this.endBallX / 24.0);
            var var96: Int = Std.int(this.endBallY / 24.0);
            if (var92 < 0 || var92 >= var25.wid || var96 < 0 || var96 >= var25.hei || var25.collisions[var92 + var96 * var25.wid] & 1 != 0) {
                this._level.fx.lightningWallEnd(this.endBallX, this.endBallY, this.getWallAng(), 7169732);
            }
        }
        if (this.cd.fastCheck.exists(134217728)) {
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(134217728);
            if (get3 == null) {
                var124 = 0.0;
            } else {
                var124 = get3.frames;
            }
            var132 = var124 / this.cd.baseFps <= (cast 0) * 0.5;
        } else {
            var132 = false;
        }
        if (var132) {
            var cd3: tool.Cooldown = this.cd;
            var var137: Float = 0.03 * this.cd.baseFps;
            if (cd3.fastCheck.exists(987758592)) {
                var31 = true;
            } else {
                var145 = Math.ffloor(var137 * 1000.0) / 1000.0;
                get4 = cd3.fastCheck.get(987758592);
                if (get4 == null || var145 >= get4.frames || !false) {
                    if (var145 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var145;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(987758592, var145);
                            cd3.fastCheck.set(987758592, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var31 = false;
            }
            var165 = !var31;
        } else {
            var165 = false;
        }
        if (var165) {
            this._level.fx.lightningWallPreview((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.getWallAng(), (this.len - 0.5) * 24.0, 16711680);
        }
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var20: Bool;
        var var101: Float;
        var var21: Bool;
        var var112: Float;
        var pLen: Int;
        var rot2: Int;
        var var139: Float;
        var var23: Bool;
        var var180: Float;
        var var236: Float;
        var var277: Float;
        var a: tool.atk.AttackData;
        var f: Float;
        var rot3: Int;
        var var370: tool.Cooldown;
        var var379: Float;
        var var383: tool.Cooldown.CdInst;
        var var393: tool.Cooldown.CdInst;
        var var399: tool.Cooldown;
        var var408: Float;
        var var412: tool.Cooldown.CdInst;
        var var422: tool.Cooldown.CdInst;
        var r: Float;
        var var431: Int;
        var hero: en.Hero;
        var from: tool.FPoint;
        var from1: tool.FPoint;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(721420288) && !this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            var var52: Float = Math.ffloor((cast 0) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(134217728);
            if (get2 == null || var52 >= get2.frames || !false) {
                if (var52 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var52;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(134217728, var52);
                        cd2.fastCheck.set(134217728, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(721420288) && !this.isOutOfGame) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
                if (e != this && e.life > 0 && !e.destroyed && e.canBeHitBy(this) && !e.cd.fastCheck.exists(981467136)) {
                    if (e.affects[73].length > 0) {
                        continue;
                    }
                    if (this.rot != 0 && this.rot != 2) {
                        var20 = false;
                    } else {
                        var101 = this.cx - e.cx;
                        var20 = (var101 < 0.0 ? -var101 : var101) > 2.0;
                    }
                    if (!var20) {
                        if (this.rot != 1 && this.rot != 3) {
                            var21 = false;
                        } else {
                            var112 = this.cy - e.cy;
                            var21 = (var112 < 0.0 ? -var112 : var112) > 2.0;
                        }
                    } else {
                        var21 = true;
                    }
                    if (var21) {
                        continue;
                    }
                    pLen = this.len * 24;
                    if (this.canBeActive()) {
                        rot2 = this.rot;
                        switch (rot2) {
                            case 0:
                                var180 = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                                var23 = this.radius + e.radius >= (var180 < 0.0 ? -var180 : var180) && this.endBallY < (e.cy + e.yr) * 24.0 - e.hei * 0.5 && (this.cy + this.yr) * 24.0 - this.hei * 0.5 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            case 1:
                                var236 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
                                var23 = this.radius + e.radius >= (var236 < 0.0 ? -var236 : var236) && (e.cx + e.xr) * 24.0 >= (this.cx + this.xr) * 24.0 - 15.0 && (e.cx + e.xr) * 24.0 < this.endBallX + 15.0;
                            case 2:
                                var277 = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                                var23 = this.radius + e.radius >= (var277 < 0.0 ? -var277 : var277) && (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= (this.cy + this.yr) * 24.0 - this.hei * 0.5 && (e.cy + e.yr) * 24.0 - e.hei * 0.5 < this.endBallY;
                            default:
                                var139 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
                                var23 = this.radius + e.radius >= (var139 < 0.0 ? -var139 : var139) && this.endBallX - 15.0 < (e.cx + e.xr) * 24.0 && (this.cx + this.xr) * 24.0 + 15.0 >= (e.cx + e.xr) * 24.0;
                        }
                    } else {
                        var23 = false;
                    }
                    if (var23) {
                        a = tool.atk.AttackUtils.createFromMob(this, cast 10, null);
                        a.addTag(7);
                        a.addTag(9);
                        tool.atk.AttackUtils.hit(a, e);
                        if (a.isSuccess()) {
                            f = e.getDiminishingFactor(64, 1, 5, null);
                            e.setAffectS(8, 0.2 * f, 0.0, null);
                            if (Std.is(e, en.Hero)) {
                                (cast e : en.Hero).cancelMainSkills(null);
                                (cast e : en.Hero).stopClimbing();
                            }
                        }
                        e.cancelVelocities();
                        rot3 = this.rot;
                        switch (rot3) {
                            case 0, 2:
                            default:
                                e.bump(0.0, 0.45 * ((this.cy + this.yr) * 24.0 - this.hei * 0.5 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 ? 1 : -1), null);
                                var370 = e.cd;
                                var379 = Math.ffloor(0.1 * e.cd.baseFps * 1000.0) / 1000.0;
                                var383 = var370.fastCheck.get(981467136);
                                if (var383 == null || var379 >= var383.frames || !false) {
                                    if (var379 <= 0.0 && var383 != null) {
                                        if (var383 != null) {
                                            var370.cdList.remove(var383);
                                            var383.frames = 0.0;
                                            var370.fastCheck.remove(var383.k);
                                        }
                                    } else {
                                        if (var383 != null) {
                                            var383.frames = var379;
                                        } else {
                                            var393 = new tool.Cooldown.CdInst(981467136, var379);
                                            var370.fastCheck.set(981467136, var393);
                                            var370.cdList.push(var393);
                                        }
                                    }
                                }
                                var399 = this.cd;
                                var408 = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
                                var412 = var399.fastCheck.get(952107008);
                                if (var412 == null || var408 >= var412.frames || !false) {
                                    if (var408 <= 0.0 && var412 != null) {
                                        if (var412 != null) {
                                            var399.cdList.remove(var412);
                                            var412.frames = 0.0;
                                            var399.fastCheck.remove(var412.k);
                                        }
                                    } else {
                                        if (var412 != null) {
                                            var412.frames = var408;
                                        } else {
                                            var422 = new tool.Cooldown.CdInst(952107008, var408);
                                            var399.fastCheck.set(952107008, var422);
                                            var399.cdList.push(var422);
                                        }
                                    }
                                }
                                r = (!Std.is(e, en.Mob) && !Std.is(e, en.Hero) ? 0.1 : 1.0);
                                var431 = this.rot;
                                switch (var431) {
                                    case 0, 2:
                                    default:
                                        this._level.fx.lightningWallHit((e.cx + e.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.getWallAng(), r, this.lightningSecColor);
                                        this._level.fx.disintegrate(e, this.lightningMainColor, r);
                                        if (!Std.is(e, en.Hero) && !Std.is(e, pow.PolloPower)) {
                                            e.kill();
                                            continue;
                                        }
                                        if (Std.is(e, pow.PolloPower)) {
                                            hero = (cast e : pow.PolloPower).pHero;
                                        } else {
                                            hero = (cast e : en.Hero);
                                        }
                                        from = new tool.FPoint((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5);
                                        this.hitHero(hero, from);
                                        continue;
                                }
                                this._level.fx.lightningWallHit((this.cx + this.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.getWallAng(), r, this.lightningSecColor);
                                this._level.fx.disintegrate(e, this.lightningMainColor, r);
                                if (!Std.is(e, en.Hero) && !Std.is(e, pow.PolloPower)) {
                                    e.kill();
                                    continue;
                                }
                                if (Std.is(e, pow.PolloPower)) {
                                    hero = (cast e : pow.PolloPower).pHero;
                                } else {
                                    hero = (cast e : en.Hero);
                                }
                                from1 = new tool.FPoint((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5);
                                this.hitHero(hero, from1);
                                continue;
                        }
                        e.bump(0.45 * ((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? 1 : -1), 0.0, null);
                        var370 = e.cd;
                        var379 = Math.ffloor(0.1 * e.cd.baseFps * 1000.0) / 1000.0;
                        var383 = var370.fastCheck.get(981467136);
                        if (var383 == null || var379 >= var383.frames || !false) {
                            if (var379 <= 0.0 && var383 != null) {
                                if (var383 != null) {
                                    var370.cdList.remove(var383);
                                    var383.frames = 0.0;
                                    var370.fastCheck.remove(var383.k);
                                }
                            } else {
                                if (var383 != null) {
                                    var383.frames = var379;
                                } else {
                                    var393 = new tool.Cooldown.CdInst(981467136, var379);
                                    var370.fastCheck.set(981467136, var393);
                                    var370.cdList.push(var393);
                                }
                            }
                        }
                        var399 = this.cd;
                        var408 = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
                        var412 = var399.fastCheck.get(952107008);
                        if (var412 == null || var408 >= var412.frames || !false) {
                            if (var408 <= 0.0 && var412 != null) {
                                if (var412 != null) {
                                    var399.cdList.remove(var412);
                                    var412.frames = 0.0;
                                    var399.fastCheck.remove(var412.k);
                                }
                            } else {
                                if (var412 != null) {
                                    var412.frames = var408;
                                } else {
                                    var422 = new tool.Cooldown.CdInst(952107008, var408);
                                    var399.fastCheck.set(952107008, var422);
                                    var399.cdList.push(var422);
                                }
                            }
                        }
                        r = (!Std.is(e, en.Mob) && !Std.is(e, en.Hero) ? 0.1 : 1.0);
                        var431 = this.rot;
                        switch (var431) {
                            case 0, 2:
                            default:
                                this._level.fx.lightningWallHit((e.cx + e.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.getWallAng(), r, this.lightningSecColor);
                                this._level.fx.disintegrate(e, this.lightningMainColor, r);
                                if (!Std.is(e, en.Hero) && !Std.is(e, pow.PolloPower)) {
                                    e.kill();
                                    continue;
                                }
                                if (Std.is(e, pow.PolloPower)) {
                                    hero = (cast e : pow.PolloPower).pHero;
                                } else {
                                    hero = (cast e : en.Hero);
                                }
                                from1 = new tool.FPoint((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5);
                                this.hitHero(hero, from1);
                                continue;
                        }
                        this._level.fx.lightningWallHit((this.cx + this.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, this.getWallAng(), r, this.lightningSecColor);
                        this._level.fx.disintegrate(e, this.lightningMainColor, r);
                        if (!Std.is(e, en.Hero) && !Std.is(e, pow.PolloPower)) {
                            e.kill();
                        } else {
                            if (Std.is(e, pow.PolloPower)) {
                                hero = (cast e : pow.PolloPower).pHero;
                            } else {
                                hero = (cast e : en.Hero);
                            }
                            from1 = new tool.FPoint((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5);
                            this.hitHero(hero, from1);
                        }
                    }
                }
            }
        }
    }

    public override function _isOnScreen(): Bool {
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var20: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var var123: Float;
        var frameData3: FrameData;
        var realX3: Float;
        var realY3: Float;
        var realWid3: Float;
        var realHei3: Float;
        var var143: h2d.col.IPoint;
        var rawTileWidth2: Float;
        var rawTileHeight2: Float;
        var var231: Float;
        var frameData4: FrameData;
        var realX4: Float;
        var realY4: Float;
        var realWid4: Float;
        var realHei4: Float;
        var var262: h2d.col.IPoint;
        var rawTileWidth3: Float;
        var rawTileHeight3: Float;
        var frameData5: FrameData;
        var realX5: Float;
        var realY5: Float;
        var realWid5: Float;
        var realHei5: Float;
        var var365: h2d.col.IPoint;
        var rawTileWidth4: Float;
        var rawTileHeight4: Float;
        var x: Float = 0.0;
        var y: Float = 0.0;
        var w: Float = 0.0;
        var h: Float = 0.0;
        if (this.isVertical) {
            var var34: Float = this.cx + this.xr;
            var spr2: HSprite = this.spr;
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
                frameData2 = spr2.frameData;
                spr2.rawTile.setPosition(frameData2.x, frameData2.y);
                spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
                realX2 = frameData2.realX;
                realY2 = frameData2.realY;
                realWid2 = frameData2.realWid;
                realHei2 = frameData2.realHei;
                var20 = new h2d.col.IPoint();
                if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                    var20.x = -Std.int(spr2.pivot.coordX + realX2);
                    var20.y = -Std.int(spr2.pivot.coordY + realY2);
                } else {
                    if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                        var20.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                        var20.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = spr2.rawTile.width;
                rawTileHeight = spr2.rawTile.height;
                var20 = new h2d.col.IPoint();
                if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                    var20.x = -Std.int(spr2.pivot.coordX);
                    var20.y = -Std.int(spr2.pivot.coordY);
                } else {
                    if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                        var20.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                        var20.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                    }
                }
            }
            spr2.rawTile.dx = var20.x;
            spr2.rawTile.dy = var20.y;
            x = var34 * 24.0 - spr2.rawTile.width / 2.0;
            var var121: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var endBallY2: Float = this.endBallY;
            if (var121 < endBallY2) {
                var123 = var121;
            } else {
                var123 = endBallY2;
            }
            y = var123;
            var spr3: HSprite = this.spr;
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
                frameData3 = spr3.frameData;
                spr3.rawTile.setPosition(frameData3.x, frameData3.y);
                spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
                realX3 = frameData3.realX;
                realY3 = frameData3.realY;
                realWid3 = frameData3.realWid;
                realHei3 = frameData3.realHei;
                var143 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var143.x = -Std.int(spr3.pivot.coordX + realX3);
                    var143.y = -Std.int(spr3.pivot.coordY + realY3);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var143.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                        var143.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                    }
                }
            } else {
                rawTileWidth2 = spr3.rawTile.width;
                rawTileHeight2 = spr3.rawTile.height;
                var143 = new h2d.col.IPoint();
                if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                    var143.x = -Std.int(spr3.pivot.coordX);
                    var143.y = -Std.int(spr3.pivot.coordY);
                } else {
                    if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                        var143.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                        var143.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                    }
                }
            }
            spr3.rawTile.dx = var143.x;
            spr3.rawTile.dy = var143.y;
            w = spr3.rawTile.width;
            var var222: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - this.endBallY;
            h = (var222 < 0.0 ? -var222 : var222);
        } else {
            var var229: Float = (this.cx + this.xr) * 24.0;
            var endBallX2: Float = this.endBallX;
            if (var229 < endBallX2) {
                var231 = var229;
            } else {
                var231 = endBallX2;
            }
            x = var231;
            var var241: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var spr4: HSprite = this.spr;
            if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null && spr4.frameData != null) {
                frameData4 = spr4.frameData;
                spr4.rawTile.setPosition(frameData4.x, frameData4.y);
                spr4.rawTile.setSize(frameData4.wid, frameData4.hei);
                realX4 = frameData4.realX;
                realY4 = frameData4.realY;
                realWid4 = frameData4.realWid;
                realHei4 = frameData4.realHei;
                var262 = new h2d.col.IPoint();
                if (!spr4.pivot.isUndefined && !spr4.pivot.usingFactor) {
                    var262.x = -Std.int(spr4.pivot.coordX + realX4);
                    var262.y = -Std.int(spr4.pivot.coordY + realY4);
                } else {
                    if (!spr4.pivot.isUndefined && spr4.pivot.usingFactor) {
                        var262.x = -Std.int(realWid4 * spr4.pivot.centerFactorX + realX4);
                        var262.y = -Std.int(realHei4 * spr4.pivot.centerFactorY + realY4);
                    }
                }
            } else {
                rawTileWidth3 = spr4.rawTile.width;
                rawTileHeight3 = spr4.rawTile.height;
                var262 = new h2d.col.IPoint();
                if (!spr4.pivot.isUndefined && !spr4.pivot.usingFactor) {
                    var262.x = -Std.int(spr4.pivot.coordX);
                    var262.y = -Std.int(spr4.pivot.coordY);
                } else {
                    if (!spr4.pivot.isUndefined && spr4.pivot.usingFactor) {
                        var262.x = -Std.int(rawTileWidth3 * spr4.pivot.centerFactorX);
                        var262.y = -Std.int(rawTileHeight3 * spr4.pivot.centerFactorY);
                    }
                }
            }
            spr4.rawTile.dx = var262.x;
            spr4.rawTile.dy = var262.y;
            y = var241 - spr4.rawTile.height / 2.0;
            var var342: Float = (this.cx + this.xr) * 24.0 - this.endBallX;
            w = (var342 < 0.0 ? -var342 : var342);
            var spr5: HSprite = this.spr;
            if (!spr5.destroyed && spr5.lib != null && spr5.groupName != null && spr5.frameData != null) {
                frameData5 = spr5.frameData;
                spr5.rawTile.setPosition(frameData5.x, frameData5.y);
                spr5.rawTile.setSize(frameData5.wid, frameData5.hei);
                realX5 = frameData5.realX;
                realY5 = frameData5.realY;
                realWid5 = frameData5.realWid;
                realHei5 = frameData5.realHei;
                var365 = new h2d.col.IPoint();
                if (!spr5.pivot.isUndefined && !spr5.pivot.usingFactor) {
                    var365.x = -Std.int(spr5.pivot.coordX + realX5);
                    var365.y = -Std.int(spr5.pivot.coordY + realY5);
                } else {
                    if (!spr5.pivot.isUndefined && spr5.pivot.usingFactor) {
                        var365.x = -Std.int(realWid5 * spr5.pivot.centerFactorX + realX5);
                        var365.y = -Std.int(realHei5 * spr5.pivot.centerFactorY + realY5);
                    }
                }
            } else {
                rawTileWidth4 = spr5.rawTile.width;
                rawTileHeight4 = spr5.rawTile.height;
                var365 = new h2d.col.IPoint();
                if (!spr5.pivot.isUndefined && !spr5.pivot.usingFactor) {
                    var365.x = -Std.int(spr5.pivot.coordX);
                    var365.y = -Std.int(spr5.pivot.coordY);
                } else {
                    if (!spr5.pivot.isUndefined && spr5.pivot.usingFactor) {
                        var365.x = -Std.int(rawTileWidth4 * spr5.pivot.centerFactorX);
                        var365.y = -Std.int(rawTileHeight4 * spr5.pivot.centerFactorY);
                    }
                }
            }
            spr5.rawTile.dx = var365.x;
            spr5.rawTile.dy = var365.y;
            h = spr5.rawTile.height;
        }
        var viewport2: Viewport = this._level.viewport;
        if (!(viewport2.x + (viewport2.wid >> 1) + 24.0 < x) && !(x + w < viewport2.x - (viewport2.wid >> 1) - 24.0)) {
            if (!(viewport2.y + (viewport2.hei >> 1) + 24.0 < y) && !(y + h < viewport2.y - (viewport2.hei >> 1) - 24.0)) {
                return true;
            }
            return false;
        }
        return false;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.endBall.set_visible(!this.isOutOfGame && this.visible);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.LightningWall.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.LightningWall.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isVertical ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var rot2: Int = this.rot;
        if (rot2 >= 0 && rot2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = rot2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), rot2);
            @:privateAccess out5.pos += 4;
        }
        var len2: Int = this.len;
        if (len2 >= 0 && len2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = len2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), len2);
            @:privateAccess out8.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isVertical");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("rot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("len");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.LightningWall.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.lightningMainColor = 54015;
        this.lightningSecColor = 10114219;
        this.soundEvent = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isVertical = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var14: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var16: Int = input3.get(inPos3);
        if (var16 == 128) {
            var16 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rot = var16;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var25: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var27: Int = input4.get(inPos4);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.len = var27;
    }

    public dynamic function onRotSet(lastRot: Int): Void {
    }

    public static function __anon_26767(soundX: __ClosureCtx_11771, soundY: hxd.snd.Channel): Void {
        var gameHero: en.Hero = (switch (soundX) { case __ClosureCtx_11771.Ctx(_, _, __param): __param; })._level.game.hero;
        var var20: Float = (gameHero.cx + gameHero.xr) * 24.0;
        var gameHero2: en.Hero = (switch (soundX) { case __ClosureCtx_11771.Ctx(_, _, __param): __param; })._level.game.hero;
        var var31: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
        var dist: Float = Math.sqrt(((switch (soundX) { case __ClosureCtx_11771.Ctx(__param, _, _): __param; }) - var20) * ((switch (soundX) { case __ClosureCtx_11771.Ctx(__param, _, _): __param; }) - var20) + ((switch (soundX) { case __ClosureCtx_11771.Ctx(_, __param, _): __param; }) - var31) * ((switch (soundX) { case __ClosureCtx_11771.Ctx(_, __param, _): __param; }) - var31));
        var var47: Float = dist / (24 * (10 + (switch (soundX) { case __ClosureCtx_11771.Ctx(_, _, __param): __param; }).len));
        soundY.set_volume(1.0 - (var47 < 0.0 ? 0.0 : (var47 > 1.0 ? 1.0 : var47)));
    }
}
