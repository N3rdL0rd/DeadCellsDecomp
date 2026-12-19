// This file has been completely decompiled.
package en.inter.zdoor;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import level.ZDoorType;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;

class TumulusAntichamberZDoor extends en.inter.ZDoor {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.zdoor.TumulusAntichamberZDoor);
    public static var __eclids: Array<Int> = [48490, 3929, 47977, 38538];

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    public var state: Int;
    public var type: ZDoorType;
    public var frozenLabelValue: String;
    public var currentNumberOfDefenders: Int;
    public var fxLockFactor: Float;
    public var lockFactor: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isArrival: Bool, type: ZDoorType, nbOfDefenders: Int) {
        super(lvl, x, y, destMap, linkId);
        this.type = type;
        this.state = 0;
        this.xr = 0.5;
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
        this.currentNumberOfDefenders = nbOfDefenders;
        this.fxLockFactor = this.lockFactor = 1.0;
    }

    public function decrementNbOfDefenders(): Void {
        this.currentNumberOfDefenders = --this.currentNumberOfDefenders;
        this.checkChallengeCondition();
    }

    public function checkChallengeCondition(): Void {
        if (this.type != ZDoorType.TumulusAntichamber) {
            ui.Console.ME.logError("Unexpected ZDoor with " + Std.string(this.type) + " type");
            return;
        }
        var var8: Bool = this.currentNumberOfDefenders == 0;
        if (var8) {
            this.open(null);
        } else {
            this.close(0);
        }
    }

    public function close(delayMs: Null<Int> = 2000): Void {
        this.state = 2;
        this.lockFactor = 1.0;
        var tw2: Tweenie = this.tw;
        var var7: (Void -> Dynamic) = () -> this.fxLockFactor;
        var var8: (Void -> Float);
        if (var7 == null) {
            var8 = null;
        } else {
            var8 = () -> cast(var7(), Float);
        }
        var var9: ((Dynamic) -> Void) = (_setV) -> this.fxLockFactor = cast(_setV, Float);
        var var10: ((Float) -> Void);
        var10 = var9;
        var lockFactor2: Float = this.lockFactor;
        var var12: TType = TType.TLinear;
        var var14: Null<Float>;
        if (delayMs != null) {
            var14 = (cast(delayMs, Int) : Float);
        } else {
            var14 = null;
        }
        var _tween: Tween = tw2.create_(var8, var10, null, lockFactor2, var12, var14);
        var openTw: Tween = _tween;
        if (cast(delayMs, Int) > 0) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/env/tumulus_statue_door_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function init(): Void {
        super.init();
        this.type = ZDoorType.TumulusAntichamber;
        var var3: Bool = this.currentNumberOfDefenders == 0;
        if (var3) {
            this.open(cast 0);
        } else {
            this.close(0);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var arrow2: HSprite = this.arrow;
        if (arrow2 != null && arrow2.parent != null) {
            arrow2.parent.removeChild(arrow2);
        }
        this.arrow = null;
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, this.backLayer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var50: Null<Int> = 0;
        var var52: Null<Float> = 0.5;
        var var54: Null<Float> = cast 1;
        if (var54 == null) {
            var54 = 0.0;
        }
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var50 == null) {
            var50 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "statuePorteContour", var50, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var52, Float);
        pivot2.centerFactorY = cast(var54, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.hsFront = hSprite;
        super.setGlowColor(this.getGlowColorAccordingCurrentRoom(), null, null, this.hsFront);
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var var90: Null<Int> = 0;
        var var92: Null<Float> = cast 1;
        var var34: Null<Float> = cast 1;
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var92 == null) {
            var92 = 0.0;
        }
        if (var90 == null) {
            var90 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "fxTumulusTresorDoor", var90, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var92, Float);
        pivot3.centerFactorY = cast(var34, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.hsDoor = hSprite2;
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        if (this.frozenLabelValue != null) {
            this.pText.set_text(this.frozenLabelValue);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsDoor != null) {
            var hsDoor2: HSprite = this.hsDoor;
            if (hsDoor2 != null && hsDoor2.parent != null) {
                hsDoor2.parent.removeChild(hsDoor2);
            }
            this.hsDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront2: HSprite = this.hsFront;
            if (hsFront2 != null && hsFront2.parent != null) {
                hsFront2.parent.removeChild(hsFront2);
            }
            this.hsFront = null;
        }
    }

    public function getGlowColorAccordingCurrentRoom(): Int {
        var var2: Room;
        if (this._level == null) {
            var2 = null;
        } else {
            var var4: LevelMap;
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var2 = var4.getRoomAt(this.cx, this.cy);
        }
        if (var2.rGroup != 88) {
            var var13: Room;
            if (this._level == null) {
                var13 = null;
            } else {
                var var15: LevelMap;
                if (this._level == null) {
                    var15 = null;
                } else {
                    var15 = this._level.map;
                }
                var13 = var15.getRoomAt(this.cx, this.cy);
            }
            if (var13.rGroup != 90) {
                var var22: Room;
                if (this._level == null) {
                    var22 = null;
                } else {
                    var var24: LevelMap;
                    if (this._level == null) {
                        var24 = null;
                    } else {
                        var24 = this._level.map;
                    }
                    var22 = var24.getRoomAt(this.cx, this.cy);
                }
                if (var22.rTemplate != "TumulusSalleTresor") {
                    var var29: Room;
                    if (this._level == null) {
                        var29 = null;
                    } else {
                        var var31: LevelMap;
                        if (this._level == null) {
                            var31 = null;
                        } else {
                            var31 = this._level.map;
                        }
                        var29 = var31.getRoomAt(this.cx, this.cy);
                    }
                    if (var29.rTemplate != "TumulusSalleTresorLoot") {
                        var var38: Room;
                        if (this._level == null) {
                            var38 = null;
                        } else {
                            var var40: LevelMap;
                            if (this._level == null) {
                                var40 = null;
                            } else {
                                var40 = this._level.map;
                            }
                            var38 = var40.getRoomAt(this.cx, this.cy);
                        }
                        if (var38.rTemplate != "TumulusPlantsBlood") {
                            var var48: Room;
                            if (this._level == null) {
                                var48 = null;
                            } else {
                                var var50: LevelMap;
                                if (this._level == null) {
                                    var50 = null;
                                } else {
                                    var50 = this._level.map;
                                }
                                var48 = var50.getRoomAt(this.cx, this.cy);
                            }
                            if (var48.rTemplate != "FlyingSword") {
                                var var57: Room;
                                if (this._level == null) {
                                    var57 = null;
                                } else {
                                    var var59: LevelMap;
                                    if (this._level == null) {
                                        var59 = null;
                                    } else {
                                        var59 = this._level.map;
                                    }
                                    var57 = var59.getRoomAt(this.cx, this.cy);
                                }
                                if (var57.rTemplate != "TU_SwordArena") {
                                    return 0;
                                }
                            }
                            return 9053710;
                        }
                    }
                }
            }
        }
        return 16529682;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.hsFront != null) {
            this.hsFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDoor != null) {
            this.hsDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDarkDoor != null) {
            this.hsDarkDoor.set_visible(this.state == 1 && !this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        var map2: LevelMap = this._level.map;
        var var14: Int = this.cx + this.cy * map2.wid;
        var var9: Bool;
        if (var14 >= map2.fastSpots.length) {
            var9 = false;
        } else {
            var var10: SpotFlags = map2.fastSpots[var14];
            if (var10 != null) {
                var var19: Int;
                if (31 < 24) {
                    var19 = var10.high;
                } else {
                    var19 = var10.low;
                }
                var9 = var19 & 1 << 24 != 0;
            } else {
                var9 = false;
            }
        }
        if (var9) {
            return;
        }
        super.minimapTracking();
    }

    public override function enter(h: en.Hero): Void {
        if (this.state == 1) {
            cine.LevelTransition.gotoSub(this.destMap, this.linkId);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
    }

    public function open(delayMs: Null<Float> = 2000.0): Void {
        this.lockFactor = 0.0;
        var tween = this.tw.create_(
            function(): Dynamic { return this.fxLockFactor; },
            function(value: Dynamic): Void { this.fxLockFactor = cast(value, Float); },
            null, this.lockFactor, TType.TLinear, delayMs
        );
        tween.onEnd = function(): Void { this.state = 1; };
        if (cast(delayMs, Float) > 0.0) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/env/tumulus_statue_door_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.state == 1) {
            e.addActivate(GetText.inlineL113(Lang.t, "Entrer", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hsFront2: HSprite = this.hsFront;
        hsFront2.posChanged = true;
        var var4: Float;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        hsFront2.x = var4;
        hsFront2.posChanged = true;
        var var23: Float;
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        hsFront2.y = var23;
        var hsFront3: HSprite = this.hsFront;
        hsFront3.posChanged = true;
        hsFront3.scaleX = this.dir;
        if (this.hsDoor != null) {
            var hsDoor2: HSprite = this.hsDoor;
            hsDoor2.posChanged = true;
            var var38: Float;
            if (this.spr != null) {
                var38 = this.spr.x;
            } else {
                var38 = (this.cx + this.xr) * 24.0;
            }
            hsDoor2.x = var38 + 131.0;
            hsDoor2.posChanged = true;
            var var49: Float;
            if (this.spr != null) {
                var49 = this.spr.y;
            } else {
                var49 = (this.cy + this.yr) * 24.0;
            }
            hsDoor2.y = var49 - 1.0;
            var animLength: Int = this.hsDoor.group.anim.length;
            var var10: Int = Math.round(animLength * (1.0 - this.fxLockFactor));
            var var12: Int = animLength - 1;
            var frame: Int;
            if (var10 < 0) {
                frame = 0;
            } else {
                if (var12 < var10) {
                    frame = var12;
                } else {
                    frame = var10;
                }
            }
            if (frame != this.hsDoor.frame) {
                this.hsDoor.setFrame(frame);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var var96: Bool;
        if (h != null && h.life > 0 && !h.destroyed && this.state == 0) {
            var var14: Bool;
            if (!Std.is(h, en.inter.Door) && !Std.is(h, en.active.EtheralDoorSocle)) {
                var14 = false;
            } else {
                var var13: LevelMap;
                if (this._level == null) {
                    var13 = null;
                } else {
                    var13 = this._level.map;
                }
                var hCx: Int;
                hCx = h.cx;
                var hCy: Int;
                hCy = h.cy;
                var14 = hCx < 0 || hCx >= var13.wid || hCy < 0 || hCy >= var13.hei || var13.collisions[hCx + hCy * var13.wid] & 1 != 0;
            }
            if (var14) {
                var96 = super.sightCheckCase(h.cx - 1, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
            } else {
                var var103: Int;
                var103 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var114: Int;
                var114 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var123: Int;
                var123 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var var134: Int;
                var134 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (null != null) {
                    var var135: Int;
                    var135 = var103;
                    var var30: Int;
                    var30 = var114;
                    var var31: Int;
                    var31 = var123;
                    var var32: Int;
                    var32 = var134;
                    var var137: LevelMap;
                    if (this._level == null) {
                        var137 = null;
                    } else {
                        var137 = this._level.map;
                    }
                    var var17: LevelMap;
                    var var38: Bool;
                    if (var103 >= 0 && var103 < var137.wid && var114 >= 0 && var114 < var137.hei) {
                        if (var103 < 0 || var103 >= var137.wid || var114 < 0 || var114 >= var137.hei || var137.collisions[var103 + var114 * var137.wid] & 1 != 0 && var137.collisions[var103 + var114 * var137.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var17 = null;
                                } else {
                                    var17 = this._level.map;
                                }
                                if (var103 >= 0 && var103 < var17.wid && var114 >= 0 && var114 < var17.hei) {
                                    if (var17.collisions[var103 + var114 * var17.wid] & 8 != 0) {
                                        if (var103 < 0 || var103 >= var17.wid || var114 + 1 < 0 || var114 + 1 >= var17.hei || var17.collisions[var103 + (var114 + 1) * var17.wid] & 1 != 0) {
                                            var38 = var103 >= 0 && var103 < var17.wid && var114 - 1 >= 0 && var114 - 1 < var17.hei && var17.collisions[var103 + (var114 - 1) * var17.wid] & 512 != 0;
                                        } else {
                                            var38 = true;
                                        }
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var17 = null;
                            } else {
                                var17 = this._level.map;
                            }
                            if (var103 >= 0 && var103 < var17.wid && var114 >= 0 && var114 < var17.hei) {
                                if (var17.collisions[var103 + var114 * var17.wid] & 8 != 0) {
                                    if (var103 < 0 || var103 >= var17.wid || var114 + 1 < 0 || var114 + 1 >= var17.hei || var17.collisions[var103 + (var114 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var103 >= 0 && var103 < var17.wid && var114 - 1 >= 0 && var114 - 1 < var17.hei && var17.collisions[var103 + (var114 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    var var41: Bool;
                    if (!var38) {
                        var var223: LevelMap;
                        if (this._level == null) {
                            var223 = null;
                        } else {
                            var223 = this._level.map;
                        }
                        var var225: Int;
                        var225 = cast(null, Int);
                        var var228: Int;
                        var228 = var103 + var114 * var223.wid;
                        if (var228 >= var223.fastSpots.length) {
                            var41 = false;
                        } else {
                            var var42: SpotFlags;
                            var42 = var223.fastSpots[var228];
                            if (var42 != null) {
                                var var233: Int;
                                if (var225 > 31) {
                                    var233 = var42.high;
                                } else {
                                    var233 = var42.low;
                                }
                                var41 = var233 & 1 << var225 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = true;
                    }
                    var var349: Bool;
                    if (var41) {
                        var var239: LevelMap;
                        if (this._level == null) {
                            var239 = null;
                        } else {
                            var239 = this._level.map;
                        }
                        var var36: LevelMap;
                        var var45: Bool;
                        if (var123 >= 0 && var123 < var239.wid && var134 >= 0 && var134 < var239.hei) {
                            if (var123 < 0 || var123 >= var239.wid || var134 < 0 || var134 >= var239.hei || var239.collisions[var123 + var134 * var239.wid] & 1 != 0 && var239.collisions[var123 + var134 * var239.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var36 = null;
                                    } else {
                                        var36 = this._level.map;
                                    }
                                    if (var123 >= 0 && var123 < var36.wid && var134 >= 0 && var134 < var36.hei) {
                                        if (var36.collisions[var123 + var134 * var36.wid] & 8 != 0) {
                                            if (var123 < 0 || var123 >= var36.wid || var134 + 1 < 0 || var134 + 1 >= var36.hei || var36.collisions[var123 + (var134 + 1) * var36.wid] & 1 != 0) {
                                                var45 = var123 >= 0 && var123 < var36.wid && var134 - 1 >= 0 && var134 - 1 < var36.hei && var36.collisions[var123 + (var134 - 1) * var36.wid] & 512 != 0;
                                            } else {
                                                var45 = true;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var123 >= 0 && var123 < var36.wid && var134 >= 0 && var134 < var36.hei) {
                                    if (var36.collisions[var123 + var134 * var36.wid] & 8 != 0) {
                                        if (var123 < 0 || var123 >= var36.wid || var134 + 1 < 0 || var134 + 1 >= var36.hei || var36.collisions[var123 + (var134 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var123 >= 0 && var123 < var36.wid && var134 - 1 >= 0 && var134 - 1 < var36.hei && var36.collisions[var123 + (var134 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        var var46: Bool;
                        if (!var45) {
                            var var330: LevelMap;
                            if (this._level == null) {
                                var330 = null;
                            } else {
                                var330 = this._level.map;
                            }
                            var var332: Int;
                            var332 = cast(null, Int);
                            var var335: Int;
                            var335 = var123 + var134 * var330.wid;
                            if (var335 >= var330.fastSpots.length) {
                                var46 = false;
                            } else {
                                var var340: SpotFlags;
                                var340 = var330.fastSpots[var335];
                                if (var340 != null) {
                                    var var344: Int;
                                    if (var332 > 31) {
                                        var344 = var340.high;
                                    } else {
                                        var344 = var340.low;
                                    }
                                    var46 = var344 & 1 << var332 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var349 = !var46;
                    } else {
                        var349 = true;
                    }
                    if (var349) {
                        var96 = false;
                    } else {
                        var var352: Int;
                        var352 = var134 - var114;
                        var var353: Int;
                        var353 = var123 - var103;
                        var var355: Int;
                        var355 = (var352 < 0 ? -var352 : var352);
                        var var357: Int;
                        var357 = (var353 < 0 ? -var353 : var353);
                        var var358: Bool;
                        var358 = var355 > var357;
                        if (var355 > var357) {
                            var135 = var114;
                            var30 = var103;
                            var31 = var134;
                            var32 = var123;
                        }
                        if (var31 < var135) {
                            var var359: Int;
                            var359 = var135;
                            var135 = var31;
                            var31 = var359;
                            var var360: Int;
                            var360 = var30;
                            var30 = var32;
                            var32 = var360;
                        }
                        var var361: Int;
                        var361 = var31 - var135;
                        var var362: Int;
                        var362 = var32 - var30;
                        var var364: Int;
                        var364 = Math.floor((var32 - var30 < 0 ? -var362 : var362));
                        var var368: Int;
                        var368 = Math.floor(var361 / 2.0);
                        var var50: Int;
                        var50 = var30;
                        var var51: Int;
                        var51 = (var30 < var32 ? 1 : -1);
                        var var369: Bool;
                        var369 = true;
                        if (var358) {
                            var var53: Int;
                            var53 = var31 + 1;
                            for (var370 in var135...var53) {
                                var var372: LevelMap;
                                if (this._level == null) {
                                    var372 = null;
                                } else {
                                    var372 = this._level.map;
                                }
                                var var405: LevelMap;
                                var var59: Bool;
                                if (var50 >= 0 && var50 < var372.wid && var370 >= 0 && var370 < var372.hei) {
                                    var var391: Bool;
                                    if (var50 >= 0 && var50 < var372.wid && var370 >= 0 && var370 < var372.hei) {
                                        var wid2: Int;
                                        wid2 = var372.wid;
                                        var391 = var372.collisions[var50 + var370 * var372.wid] & 1 != 0;
                                    } else {
                                        var391 = true;
                                    }
                                    if (var391) {
                                        var wid3: Int;
                                        wid3 = var372.wid;
                                        if (var372.collisions[var50 + var370 * var372.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var405 = null;
                                                } else {
                                                    var405 = this._level.map;
                                                }
                                                if (var50 >= 0 && var50 < var405.wid && var370 >= 0 && var370 < var405.hei) {
                                                    if (var405.collisions[var50 + var370 * var405.wid] & 8 != 0) {
                                                        if (var50 < 0 || var50 >= var405.wid || var370 + 1 < 0 || var370 + 1 >= var405.hei || var405.collisions[var50 + (var370 + 1) * var405.wid] & 1 != 0) {
                                                            var59 = var50 >= 0 && var50 < var405.wid && var370 - 1 >= 0 && var370 - 1 < var405.hei && var405.collisions[var50 + (var370 - 1) * var405.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var405 = null;
                                        } else {
                                            var405 = this._level.map;
                                        }
                                        if (var50 >= 0 && var50 < var405.wid && var370 >= 0 && var370 < var405.hei) {
                                            if (var405.collisions[var50 + var370 * var405.wid] & 8 != 0) {
                                                if (var50 < 0 || var50 >= var405.wid || var370 + 1 < 0 || var370 + 1 >= var405.hei || var405.collisions[var50 + (var370 + 1) * var405.wid] & 1 != 0) {
                                                    var59 = var50 >= 0 && var50 < var405.wid && var370 - 1 >= 0 && var370 - 1 < var405.hei && var405.collisions[var50 + (var370 - 1) * var405.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                var var61: Bool;
                                if (!var59) {
                                    var var459: LevelMap;
                                    if (this._level == null) {
                                        var459 = null;
                                    } else {
                                        var459 = this._level.map;
                                    }
                                    var var461: Int;
                                    var461 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var459.wid;
                                    var var464: Int;
                                    var464 = var50 + var370 * var459.wid;
                                    if (var464 >= var459.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var var469: SpotFlags;
                                        var469 = var459.fastSpots[var464];
                                        if (var469 != null) {
                                            var var473: Int;
                                            if (var461 > 31) {
                                                var473 = var469.high;
                                            } else {
                                                var473 = var469.low;
                                            }
                                            var61 = var473 & 1 << var461 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var369 = false;
                                    break;
                                }
                                var var479: Int;
                                var479 = var368 - var364;
                                var368 = var479;
                                if (var479 < 0) {
                                    var50 += var51;
                                    var368 += var361;
                                }
                            }
                        } else {
                            var var485: Int;
                            var485 = var31 + 1;
                            for (var486 in var135...var485) {
                                var var488: LevelMap;
                                if (this._level == null) {
                                    var488 = null;
                                } else {
                                    var488 = this._level.map;
                                }
                                var var524: LevelMap;
                                var var579: Bool;
                                if (var486 >= 0 && var486 < var488.wid && var50 >= 0 && var50 < var488.hei) {
                                    var var510: Bool;
                                    if (var486 >= 0 && var486 < var488.wid && var50 >= 0 && var50 < var488.hei) {
                                        var wid5: Int;
                                        wid5 = var488.wid;
                                        var510 = var488.collisions[var486 + var50 * var488.wid] & 1 != 0;
                                    } else {
                                        var510 = true;
                                    }
                                    if (var510) {
                                        var wid6: Int;
                                        wid6 = var488.wid;
                                        if (var488.collisions[var486 + var50 * var488.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var524 = null;
                                                } else {
                                                    var524 = this._level.map;
                                                }
                                                if (var486 >= 0 && var486 < var524.wid && var50 >= 0 && var50 < var524.hei) {
                                                    if (var524.collisions[var486 + var50 * var524.wid] & 8 != 0) {
                                                        if (var486 < 0 || var486 >= var524.wid || var50 + 1 < 0 || var50 + 1 >= var524.hei || var524.collisions[var486 + (var50 + 1) * var524.wid] & 1 != 0) {
                                                            var579 = var486 >= 0 && var486 < var524.wid && var50 - 1 >= 0 && var50 - 1 < var524.hei && var524.collisions[var486 + (var50 - 1) * var524.wid] & 512 != 0;
                                                        } else {
                                                            var579 = true;
                                                        }
                                                    } else {
                                                        var579 = false;
                                                    }
                                                } else {
                                                    var579 = false;
                                                }
                                            } else {
                                                var579 = false;
                                            }
                                        } else {
                                            var579 = true;
                                        }
                                    } else {
                                        var579 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var524 = null;
                                        } else {
                                            var524 = this._level.map;
                                        }
                                        if (var486 >= 0 && var486 < var524.wid && var50 >= 0 && var50 < var524.hei) {
                                            if (var524.collisions[var486 + var50 * var524.wid] & 8 != 0) {
                                                if (var486 < 0 || var486 >= var524.wid || var50 + 1 < 0 || var50 + 1 >= var524.hei || var524.collisions[var486 + (var50 + 1) * var524.wid] & 1 != 0) {
                                                    var579 = var486 >= 0 && var486 < var524.wid && var50 - 1 >= 0 && var50 - 1 < var524.hei && var524.collisions[var486 + (var50 - 1) * var524.wid] & 512 != 0;
                                                } else {
                                                    var579 = true;
                                                }
                                            } else {
                                                var579 = false;
                                            }
                                        } else {
                                            var579 = false;
                                        }
                                    } else {
                                        var579 = false;
                                    }
                                }
                                var var589: Bool;
                                if (!var579) {
                                    var var581: LevelMap;
                                    if (this._level == null) {
                                        var581 = null;
                                    } else {
                                        var581 = this._level.map;
                                    }
                                    var var583: Int;
                                    var583 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var581.wid;
                                    var var586: Int;
                                    var586 = var486 + var50 * var581.wid;
                                    if (var586 >= var581.fastSpots.length) {
                                        var589 = false;
                                    } else {
                                        var var592: SpotFlags;
                                        var592 = var581.fastSpots[var586];
                                        if (var592 != null) {
                                            var var596: Int;
                                            if (var583 > 31) {
                                                var596 = var592.high;
                                            } else {
                                                var596 = var592.low;
                                            }
                                            var589 = var596 & 1 << var583 != 0;
                                        } else {
                                            var589 = false;
                                        }
                                    }
                                } else {
                                    var589 = true;
                                }
                                if (!var589) {
                                    var369 = false;
                                    break;
                                }
                                var var602: Int;
                                var602 = var368 - var364;
                                var368 = var602;
                                if (var602 < 0) {
                                    var50 += var51;
                                    var368 += var361;
                                }
                            }
                        }
                        var96 = var369;
                    }
                } else {
                    var var606: Int;
                    var606 = var103;
                    var var607: Int;
                    var607 = var114;
                    var var608: Int;
                    var608 = var123;
                    var var609: Int;
                    var609 = var134;
                    var var62: ((Int, Int) -> Bool);
                    if (false) {
                        var62 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var62 = this.isPositionEmpty;
                    }
                    if (var62(var103, var114) && var62(var123, var134)) {
                        var var613: Int;
                        var613 = var134 - var114;
                        var var614: Int;
                        var614 = var123 - var103;
                        var var616: Int;
                        var616 = (var613 < 0 ? -var613 : var613);
                        var var618: Int;
                        var618 = (var614 < 0 ? -var614 : var614);
                        var var619: Bool;
                        var619 = var616 > var618;
                        if (var616 > var618) {
                            var606 = var114;
                            var607 = var103;
                            var608 = var134;
                            var609 = var123;
                        }
                        if (var608 < var606) {
                            var var620: Int;
                            var620 = var606;
                            var606 = var608;
                            var608 = var620;
                            var var621: Int;
                            var621 = var607;
                            var607 = var609;
                            var609 = var621;
                        }
                        var var622: Int;
                        var622 = var608 - var606;
                        var var623: Int;
                        var623 = var609 - var607;
                        var var627: Int;
                        var627 = Math.floor((var609 - var607 < 0 ? -var623 : var623));
                        var var631: Int;
                        var631 = Math.floor(var622 / 2.0);
                        var var632: Int;
                        var632 = var607;
                        var var633: Int;
                        var633 = (var607 < var609 ? 1 : -1);
                        var var634: Bool;
                        var634 = true;
                        if (var619) {
                            var var637: Int;
                            var637 = var608 + 1;
                            for (var638 in var606...var637) {
                                if (!var62(var632, var638)) {
                                    var634 = false;
                                    break;
                                }
                                var var641: Int;
                                var641 = var631 - var627;
                                var631 = var641;
                                if (var641 < 0) {
                                    var632 += var633;
                                    var631 += var622;
                                }
                            }
                        } else {
                            var var647: Int;
                            var647 = var608 + 1;
                            for (var648 in var606...var647) {
                                if (!var62(var648, var632)) {
                                    var634 = false;
                                    break;
                                }
                                var var651: Int;
                                var651 = var631 - var627;
                                var631 = var651;
                                if (var651 < 0) {
                                    var632 += var633;
                                    var631 += var622;
                                }
                            }
                        }
                        var96 = var634;
                    } else {
                        var96 = false;
                    }
                }
            }
        } else {
            var96 = false;
        }
        var var688: Bool;
        if (var96) {
            var var657: Float;
            if (h == null) {
                var657 = 99999.0;
            } else {
                var var659: Float;
                if (h == null) {
                    var659 = 99999.0;
                } else {
                    var var669: Float;
                    var669 = this.cx + this.xr - (h.cx + h.xr);
                    var var682: Float;
                    var682 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var659 = var669 * var669 + var682 * var682;
                }
                var657 = Math.sqrt(var659);
            }
            var688 = var657 <= 4.5;
        } else {
            var688 = false;
        }
        if (var688) {
            this.checkChallengeCondition();
        }
    }

    public override function getCLID(): Int {
        return en.inter.zdoor.TumulusAntichamberZDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var state2: Int = this.state;
        if (state2 >= 0 && state2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = state2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), state2);
            @:privateAccess out4.pos += 4;
        }
        var frozenLabelValue2: String = this.frozenLabelValue;
        if (frozenLabelValue2 == null) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(frozenLabelValue2, null);
            var var52: Int = ofString2.length + 1;
            if (var52 >= 0 && var52 < 128) {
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
                b5[pos5] = var52;
            } else {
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
                b6[pos6] = 128;
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                    (@:privateAccess out8.__expand(0));
                }
                (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), var52);
                @:privateAccess out8.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var currentNumberOfDefenders2: Int = this.currentNumberOfDefenders;
        if (currentNumberOfDefenders2 >= 0 && currentNumberOfDefenders2 < 128) {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = currentNumberOfDefenders2;
        } else {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 128;
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                (@:privateAccess out11.__expand(0));
            }
            (@:privateAccess out11.b).setI32((@:privateAccess out11.pos), currentNumberOfDefenders2);
            @:privateAccess out11.pos += 4;
        }
        var fxLockFactor2: Float = this.fxLockFactor;
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
            (@:privateAccess out12.__expand(0));
        }
        if ((@:privateAccess out12.pos) & 3 == 0) {
            (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), fxLockFactor2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, fxLockFactor2);
            ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out12.pos += 4;
        var lockFactor2: Float = this.lockFactor;
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
            (@:privateAccess out13.__expand(0));
        }
        if ((@:privateAccess out13.pos) & 3 == 0) {
            (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), lockFactor2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, lockFactor2);
            ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out13.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("state");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("frozenLabelValue");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("currentNumberOfDefenders");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("fxLockFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("lockFactor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.zdoor.TumulusAntichamberZDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var15: Int = __ctx.input.get(__ctx.inPos++);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.state = var15;
        var var26: Int = __ctx.input.get(__ctx.inPos++);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var9: String;
        if (var26 == 0) {
            var9 = null;
        } else {
            var9 = __ctx.input.getString(__ctx.inPos, var26 - 1, null);
            __ctx.inPos += var26 - 1;
        }
        this.frozenLabelValue = var9;
        var v0: Int = __ctx.input.get(__ctx.inPos++);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.currentNumberOfDefenders = v0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.fxLockFactor = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lockFactor = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.TumulusAntichamberZDoor.__eclids;
    }
}
