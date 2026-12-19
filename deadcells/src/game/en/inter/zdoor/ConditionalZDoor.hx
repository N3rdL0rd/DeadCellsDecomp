// This file has been completely decompiled.
package en.inter.zdoor;

import cine.ClassicDiscreetDoor;
import cine.UseZDoor;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;
class ConditionalZDoor extends en.inter.ZDoor {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.zdoor.ConditionalZDoor);
    public static var __eclids: Array<Int> = [54209, 3929, 47977, 38538];

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    public var isArrival: Bool;
    public var isOpen: Bool;
    public var willOpen: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isArrival: Bool, willOpen: Bool) {
        super(lvl, x, y, destMap, linkId);
        this.isArrival = isArrival;
        this.isOpen = isArrival;
        this.willOpen = willOpen;
        this.xr = 0.5;
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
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
        var var57: Null<Int> = 0;
        var var59: Null<Float> = cast 1;
        var var61: Null<Float> = cast 1;
        if (var61 == null) {
            var61 = 0.0;
        }
        if (var59 == null) {
            var59 = 0.0;
        }
        if (var57 == null) {
            var57 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "smallDoorMetaNoCell", var57, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var59, Float);
        pivot2.centerFactorY = cast(var61, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.hsDoor = hSprite;
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsDoor.addShader(new NormalMap(this.hsDoor.lib.getNormalMapFromSprite(this.hsDoor))) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        var var95: Null<Int> = 0;
        var var97: Null<Float> = cast 1;
        var var35: Null<Float> = cast 1;
        if (var35 == null) {
            var35 = 0.0;
        }
        if (var97 == null) {
            var97 = 0.0;
        }
        if (var95 == null) {
            var95 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "smallDoorMetaGradient", var95, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var97, Float);
        pivot3.centerFactorY = cast(var35, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.hsDarkDoor = hSprite2;
        this.hsDarkDoor.set_visible(false);
        var hsDarkDoor2: HSprite = this.hsDarkDoor;
        hsDarkDoor2.posChanged = true;
        hsDarkDoor2.x = -1.0;
        this.hsDarkDoor.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.hsDarkDoor, "MainBackWalls");
        this.hsDoor.addChild(this.hsDarkDoor);
        var var128: Null<Int> = 0;
        var var130: Null<Float> = 0.5;
        var var42: Null<Float> = cast 1;
        if (var42 == null) {
            var42 = 0.0;
        }
        if (var130 == null) {
            var130 = 0.0;
        }
        if (var128 == null) {
            var128 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "smallDoorMetaFront", var128, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var130, Float);
        pivot4.centerFactorY = cast(var42, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.hsFront = hSprite3;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        if (this.isOpen) {
            this.hsDarkDoor.set_visible(true);
            var hsDoor2: HSprite = this.hsDoor;
            hsDoor2.posChanged = true;
            hsDoor2.scaleX = 0.25 * (this.isArrival ? -1 : 1);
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
        if (this.hsDarkDoor != null) {
            var hsDarkDoor2: HSprite = this.hsDarkDoor;
            if (hsDarkDoor2 != null && hsDarkDoor2.parent != null) {
                hsDarkDoor2.parent.removeChild(hsDarkDoor2);
            }
            this.hsDarkDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront2: HSprite = this.hsFront;
            if (hsFront2 != null && hsFront2.parent != null) {
                hsFront2.parent.removeChild(hsFront2);
            }
            this.hsFront = null;
        }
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
            this.hsDarkDoor.set_visible(this.isOpen && !this.isOutOfGame && this.visible);
        }
    }

    public override function enter(h: en.Hero): Void {
        if (this.isOpen) {
            new UseZDoor(h, this, () -> {
        if (h.onDirChange != null && h.dir != 1) {
            h.onDirChange(1);
        }
        h.dir = 1;
        cine.LevelTransition.gotoSub(this.destMap, this.linkId);
        return;
    });
        } else {
            new ClassicDiscreetDoor(h, this, null);
        }
    }

    public function open(): Void {
        this.isOpen = true;
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_iron2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.hsDarkDoor.set_visible(true);
        var _tween: Tween = this.tw.create_(function():Dynamic { return this.hsDoor.scaleX; }, function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
    }, null, 0.2 * (this.isArrival ? -1 : 1), TType.TEaseIn, 400.0);
        _tween.end(function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.hsDoor.scaleX;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0HsDoor: HSprite = this.hsDoor;
        arg0HsDoor.posChanged = true;
        arg0HsDoor.scaleX = cast(_setV, Float);
        };
        var6 = var5;
        var _tween: Tween = arg0Tw.create_(var4, var6, null, 0.3 * (this.isArrival ? -1 : 1), TType.TEaseOut, 1700.0);
    });
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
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
        var var28: Float;
        if (this.spr != null) {
            var28 = this.spr.y;
        } else {
            var28 = (this.cy + this.yr) * 24.0;
        }
        hsFront2.y = var28;
        var hsFront3: HSprite = this.hsFront;
        hsFront3.posChanged = true;
        hsFront3.scaleX = this.dir;
        var hsDoor2: HSprite = this.hsDoor;
        hsDoor2.posChanged = true;
        var var42: Float;
        if (this.spr != null) {
            var42 = this.spr.x;
        } else {
            var42 = (this.cx + this.xr) * 24.0;
        }
        hsDoor2.x = var42 + 27 * (this.isArrival ? -1 : 1);
        hsDoor2.posChanged = true;
        var var56: Float;
        if (this.spr != null) {
            var56 = this.spr.y;
        } else {
            var56 = (this.cy + this.yr) * 24.0;
        }
        hsDoor2.y = var56;
        if (!this.cd._hasSetF(918552576, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.challengeDoorBrasero((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 6650264);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var var96: Bool;
        if (this.willOpen && !this.isOpen && h != null && h.life > 0 && !h.destroyed) {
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
            this.open();
        }
    }

    public override function getCLID(): Int {
        return en.inter.zdoor.ConditionalZDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isArrival ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.isOpen ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
        var var24: Int = (this.willOpen ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out4.b);
        var pos4: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos4 + 1;
        b4[pos4] = var24;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isArrival");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("willOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.zdoor.ConditionalZDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isArrival = __ctx.input.get(__ctx.inPos++) != 0;
        this.isOpen = __ctx.input.get(__ctx.inPos++) != 0;
        this.willOpen = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.ConditionalZDoor.__eclids;
    }
}
