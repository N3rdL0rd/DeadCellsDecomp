// This file has been completely decompiled.
package en.deco;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.BiomeDisp;
import libs.heaps.Emitter;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpritePivot;

enum __ClosureCtx_9109 {
    Ctx(arg0: ((Float, Float, Int) -> Void), arg1: Float, arg2: Float);
}

class TriggerTorch extends en.Deco {
    public static var __eclids: Array<Int> = [53202, 56110, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.deco.TriggerTorch);

    public var activated: Bool;
    public var haveBack: Bool;
    public var audioChannel: hxd.snd.Channel;
    public var bd: BiomeDisp;

    public function new(lvl: pr.Level, x: Int, y: Int, haveBack: Bool = false) {
        this.haveBack = false;
        this.activated = false;
        this.haveBack = haveBack;
        super(lvl, x, y);
    }

    public override function init(): Void {
        this.bd = (cast this._level.lDisp : BiomeDisp);
        super.init();
        if (this.activated) {
            this.activateTorch();
        }
    }

    public function activateTorch(): Void {
        this.activated = true;
        this._level.lDisp.addDecoLight((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, "DookuArenaTorch");
        var var12: Null<Int> = 0;
        var var13: Null<Float> = 0.5;
        var var14: Null<Float> = 0.5;
        if (var14 == null) {
            var14 = 0.0;
        }
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var12 == null) {
            var12 = 0;
        }
        var torchStartFx: HSprite = new HSprite(Assets.fx, "fxTorchBlueDouble_start", var12, null);
        if (null != null) {
            null.addChild(torchStartFx);
        }
        var torchStartFxPivot: SpritePivot = torchStartFx.pivot;
        torchStartFxPivot.centerFactorX = cast(var13, Float);
        torchStartFxPivot.centerFactorY = cast(var14, Float);
        torchStartFxPivot.usingFactor = true;
        torchStartFxPivot.isUndefined = false;
        if (null != null) {
            torchStartFx.smooth = null;
        }
        torchStartFx.get_anim().play("fxTorchBlueDouble_start", 1, null);
        torchStartFx.get_anim().killAfterPlay();
        var anim: AnimManager = torchStartFx.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = 0.5;
        }
        torchStartFx.get_anim().onEnd(function() {
        var light_: HSpriteBE = this.bd.addLightFX(this.bd.fxTorch);
        var light_Pivot: SpritePivot = light_.pivot;
        light_Pivot.centerFactorX = 0.5;
        light_Pivot.centerFactorY = 0.5;
        light_Pivot.usingFactor = true;
        light_Pivot.isUndefined = false;
        light_.updateTile();
        var var33: Float = this.cy + this.yr;
        light_.x = (this.cx + this.xr) * 24.0;
        light_.y = var33 * 24.0;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        var var46: AnimManager = light_._animManager;
        if (!var46.destroyed && var46.stack.length > 0) {
            var46.stack[var46.stack.length - 1].speed = 0.5;
        }
        light_.a = 0.5;
        if (light_._animManager == null) {
            light_._animManager = new AnimManager(light_);
            if (light_.batch != null) {
                light_.batch.hasUpdate = true;
            }
            if (light_.onAnimManAlloc != null) {
                light_.onAnimManAlloc(light_._animManager);
            }
        }
        light_._animManager.unsync();
        this.audioChannel = this._level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/env/torch_loop1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.1);
    });
        torchStartFx.posChanged = true;
        torchStartFx.x = (this.cx + this.xr) * 24.0;
        torchStartFx.posChanged = true;
        torchStartFx.y = (this.cy + this.yr) * 24.0;
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/purpleDLC_candlesLighting.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.scroller.addChildAt(torchStartFx, Const.DP_ROOM_BACK_FX);
        var fx: Fx = this._level.fx;
        var e: Emitter = new Emitter("torch", 60);
        if (null != null) {
            e.x = cast(null, Float);
        }
        if (null != null) {
            e.y = cast(null, Float);
        }
        if (null != null) {
            e.tickS = cast(null, Float);
        }
        e.padding = 100;
        fx.emitters.push(e);
        e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
        e.x = (this.cx + this.xr) * 24.0;
        e.y = (this.cy + this.yr) * 24.0 - 2.0;
        if (null != null) {
            e.wid = cast(null, Float);
        }
        if (null != null) {
            e.hei = cast(null, Float);
        }
        if (null == null && null != null) {
            e.hei = cast(null, Float);
        }
        e.padding = 50;
        e.tickS = 0.3;
        e.onUpdate = () -> __anon_22619(__ClosureCtx_9109.Ctx(fx.torchFlame, e.x, e.y));
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        if (this.haveBack) {
            var back: h2d.Tile = Assets.common.getTile("sculptureTorch", 0, 0.5, 0.5, null);
            this.bd.addPixelTile(this.bd.groupBackWallProps, back, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null, null, null, null);
        }
        var t: h2d.Tile = Assets.common.getTile("torch", 0, 0.5, 0.0, null);
        this.bd.addPixelTile(this.bd.groupBackWallProps, t, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null, null, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var16: Bool;
        if (!this.activated && this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var var7: Float;
            if (gameHero == null) {
                var7 = 99999.0;
            } else {
                var var69: Float;
                if (gameHero == null) {
                    var69 = 99999.0;
                } else {
                    var var75: Float;
                    var75 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var88: Float;
                    var88 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var69 = var75 * var75 + var88 * var88;
                }
                var7 = Math.sqrt(var69);
            }
            var16 = var7 < 8.0;
        } else {
            var16 = false;
        }
        var var125: Bool;
        if (var16) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var23: Bool;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                var var21: LevelMap;
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                var cx2: Int;
                cx2 = gameHero2.cx;
                var cy2: Int;
                cy2 = gameHero2.cy;
                var23 = cx2 < 0 || cx2 >= var21.wid || cy2 < 0 || cy2 >= var21.hei || var21.collisions[cx2 + cy2 * var21.wid] & 1 != 0;
            }
            if (var23) {
                var125 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var var134: Int;
                var134 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var147: Int;
                var147 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var156: Int;
                var156 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var var169: Int;
                var169 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var var170: Int;
                    var170 = var134;
                    var var33: Int;
                    var33 = var147;
                    var var34: Int;
                    var34 = var156;
                    var var35: Int;
                    var35 = var169;
                    var var172: LevelMap;
                    if (this._level == null) {
                        var172 = null;
                    } else {
                        var172 = this._level.map;
                    }
                    var var26: LevelMap;
                    var var41: Bool;
                    if (var134 >= 0 && var134 < var172.wid && var147 >= 0 && var147 < var172.hei) {
                        if (var134 < 0 || var134 >= var172.wid || var147 < 0 || var147 >= var172.hei || var172.collisions[var134 + var147 * var172.wid] & 1 != 0 && var172.collisions[var134 + var147 * var172.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = this._level.map;
                                }
                                if (var134 >= 0 && var134 < var26.wid && var147 >= 0 && var147 < var26.hei) {
                                    if (var26.collisions[var134 + var147 * var26.wid] & 8 != 0) {
                                        if (var134 < 0 || var134 >= var26.wid || var147 + 1 < 0 || var147 + 1 >= var26.hei || var26.collisions[var134 + (var147 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var134 >= 0 && var134 < var26.wid && var147 - 1 >= 0 && var147 - 1 < var26.hei && var26.collisions[var134 + (var147 - 1) * var26.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var26 = null;
                            } else {
                                var26 = this._level.map;
                            }
                            if (var134 >= 0 && var134 < var26.wid && var147 >= 0 && var147 < var26.hei) {
                                if (var26.collisions[var134 + var147 * var26.wid] & 8 != 0) {
                                    if (var134 < 0 || var134 >= var26.wid || var147 + 1 < 0 || var147 + 1 >= var26.hei || var26.collisions[var134 + (var147 + 1) * var26.wid] & 1 != 0) {
                                        var41 = var134 >= 0 && var134 < var26.wid && var147 - 1 >= 0 && var147 - 1 < var26.hei && var26.collisions[var134 + (var147 - 1) * var26.wid] & 512 != 0;
                                    } else {
                                        var41 = true;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    }
                    var var44: Bool;
                    if (!var41) {
                        var var258: LevelMap;
                        if (this._level == null) {
                            var258 = null;
                        } else {
                            var258 = this._level.map;
                        }
                        var var260: Int;
                        var260 = cast(null, Int);
                        var var263: Int;
                        var263 = var134 + var147 * var258.wid;
                        if (var263 >= var258.fastSpots.length) {
                            var44 = false;
                        } else {
                            var var45: SpotFlags;
                            var45 = var258.fastSpots[var263];
                            if (var45 != null) {
                                var var268: Int;
                                if (var260 > 31) {
                                    var268 = var45.high;
                                } else {
                                    var268 = var45.low;
                                }
                                var44 = var268 & 1 << var260 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    var var384: Bool;
                    if (var44) {
                        var var274: LevelMap;
                        if (this._level == null) {
                            var274 = null;
                        } else {
                            var274 = this._level.map;
                        }
                        var var39: LevelMap;
                        var var48: Bool;
                        if (var156 >= 0 && var156 < var274.wid && var169 >= 0 && var169 < var274.hei) {
                            if (var156 < 0 || var156 >= var274.wid || var169 < 0 || var169 >= var274.hei || var274.collisions[var156 + var169 * var274.wid] & 1 != 0 && var274.collisions[var156 + var169 * var274.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = this._level.map;
                                    }
                                    if (var156 >= 0 && var156 < var39.wid && var169 >= 0 && var169 < var39.hei) {
                                        if (var39.collisions[var156 + var169 * var39.wid] & 8 != 0) {
                                            if (var156 < 0 || var156 >= var39.wid || var169 + 1 < 0 || var169 + 1 >= var39.hei || var39.collisions[var156 + (var169 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var156 >= 0 && var156 < var39.wid && var169 - 1 >= 0 && var169 - 1 < var39.hei && var39.collisions[var156 + (var169 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = this._level.map;
                                }
                                if (var156 >= 0 && var156 < var39.wid && var169 >= 0 && var169 < var39.hei) {
                                    if (var39.collisions[var156 + var169 * var39.wid] & 8 != 0) {
                                        if (var156 < 0 || var156 >= var39.wid || var169 + 1 < 0 || var169 + 1 >= var39.hei || var39.collisions[var156 + (var169 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var156 >= 0 && var156 < var39.wid && var169 - 1 >= 0 && var169 - 1 < var39.hei && var39.collisions[var156 + (var169 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        var var49: Bool;
                        if (!var48) {
                            var var365: LevelMap;
                            if (this._level == null) {
                                var365 = null;
                            } else {
                                var365 = this._level.map;
                            }
                            var var367: Int;
                            var367 = cast(null, Int);
                            var var370: Int;
                            var370 = var156 + var169 * var365.wid;
                            if (var370 >= var365.fastSpots.length) {
                                var49 = false;
                            } else {
                                var var375: SpotFlags;
                                var375 = var365.fastSpots[var370];
                                if (var375 != null) {
                                    var var379: Int;
                                    if (var367 > 31) {
                                        var379 = var375.high;
                                    } else {
                                        var379 = var375.low;
                                    }
                                    var49 = var379 & 1 << var367 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var384 = !var49;
                    } else {
                        var384 = true;
                    }
                    if (var384) {
                        var125 = false;
                    } else {
                        var var387: Int;
                        var387 = var169 - var147;
                        var var388: Int;
                        var388 = var156 - var134;
                        var var390: Int;
                        var390 = (var387 < 0 ? -var387 : var387);
                        var var392: Int;
                        var392 = (var388 < 0 ? -var388 : var388);
                        var var393: Bool;
                        var393 = var390 > var392;
                        if (var390 > var392) {
                            var170 = var147;
                            var33 = var134;
                            var34 = var169;
                            var35 = var156;
                        }
                        if (var34 < var170) {
                            var var394: Int;
                            var394 = var170;
                            var170 = var34;
                            var34 = var394;
                            var var395: Int;
                            var395 = var33;
                            var33 = var35;
                            var35 = var395;
                        }
                        var var396: Int;
                        var396 = var34 - var170;
                        var var397: Int;
                        var397 = var35 - var33;
                        var var399: Int;
                        var399 = Math.floor((var35 - var33 < 0 ? -var397 : var397));
                        var var403: Int;
                        var403 = Math.floor(var396 / 2.0);
                        var var53: Int;
                        var53 = var33;
                        var var54: Int;
                        var54 = (var33 < var35 ? 1 : -1);
                        var var404: Bool;
                        var404 = true;
                        if (var393) {
                            var var56: Int;
                            var56 = var34 + 1;
                            for (var405 in var170...var56) {
                                var var407: LevelMap;
                                if (this._level == null) {
                                    var407 = null;
                                } else {
                                    var407 = this._level.map;
                                }
                                var var440: LevelMap;
                                var var62: Bool;
                                if (var53 >= 0 && var53 < var407.wid && var405 >= 0 && var405 < var407.hei) {
                                    var var426: Bool;
                                    if (var53 >= 0 && var53 < var407.wid && var405 >= 0 && var405 < var407.hei) {
                                        var wid2: Int;
                                        wid2 = var407.wid;
                                        var426 = var407.collisions[var53 + var405 * var407.wid] & 1 != 0;
                                    } else {
                                        var426 = true;
                                    }
                                    if (var426) {
                                        var wid3: Int;
                                        wid3 = var407.wid;
                                        if (var407.collisions[var53 + var405 * var407.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var440 = null;
                                                } else {
                                                    var440 = this._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var440.wid && var405 >= 0 && var405 < var440.hei) {
                                                    if (var440.collisions[var53 + var405 * var440.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var440.wid || var405 + 1 < 0 || var405 + 1 >= var440.hei || var440.collisions[var53 + (var405 + 1) * var440.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var440.wid && var405 - 1 >= 0 && var405 - 1 < var440.hei && var440.collisions[var53 + (var405 - 1) * var440.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var440 = null;
                                        } else {
                                            var440 = this._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var440.wid && var405 >= 0 && var405 < var440.hei) {
                                            if (var440.collisions[var53 + var405 * var440.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var440.wid || var405 + 1 < 0 || var405 + 1 >= var440.hei || var440.collisions[var53 + (var405 + 1) * var440.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var440.wid && var405 - 1 >= 0 && var405 - 1 < var440.hei && var440.collisions[var53 + (var405 - 1) * var440.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                var var64: Bool;
                                if (!var62) {
                                    var var494: LevelMap;
                                    if (this._level == null) {
                                        var494 = null;
                                    } else {
                                        var494 = this._level.map;
                                    }
                                    var var496: Int;
                                    var496 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var494.wid;
                                    var var499: Int;
                                    var499 = var53 + var405 * var494.wid;
                                    if (var499 >= var494.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var var504: SpotFlags;
                                        var504 = var494.fastSpots[var499];
                                        if (var504 != null) {
                                            var var508: Int;
                                            if (var496 > 31) {
                                                var508 = var504.high;
                                            } else {
                                                var508 = var504.low;
                                            }
                                            var64 = var508 & 1 << var496 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var404 = false;
                                    break;
                                }
                                var var514: Int;
                                var514 = var403 - var399;
                                var403 = var514;
                                if (var514 < 0) {
                                    var53 += var54;
                                    var403 += var396;
                                }
                            }
                        } else {
                            var var520: Int;
                            var520 = var34 + 1;
                            for (var521 in var170...var520) {
                                var var523: LevelMap;
                                if (this._level == null) {
                                    var523 = null;
                                } else {
                                    var523 = this._level.map;
                                }
                                var var559: LevelMap;
                                var var614: Bool;
                                if (var521 >= 0 && var521 < var523.wid && var53 >= 0 && var53 < var523.hei) {
                                    var var545: Bool;
                                    if (var521 >= 0 && var521 < var523.wid && var53 >= 0 && var53 < var523.hei) {
                                        var wid5: Int;
                                        wid5 = var523.wid;
                                        var545 = var523.collisions[var521 + var53 * var523.wid] & 1 != 0;
                                    } else {
                                        var545 = true;
                                    }
                                    if (var545) {
                                        var wid6: Int;
                                        wid6 = var523.wid;
                                        if (var523.collisions[var521 + var53 * var523.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var559 = null;
                                                } else {
                                                    var559 = this._level.map;
                                                }
                                                if (var521 >= 0 && var521 < var559.wid && var53 >= 0 && var53 < var559.hei) {
                                                    if (var559.collisions[var521 + var53 * var559.wid] & 8 != 0) {
                                                        if (var521 < 0 || var521 >= var559.wid || var53 + 1 < 0 || var53 + 1 >= var559.hei || var559.collisions[var521 + (var53 + 1) * var559.wid] & 1 != 0) {
                                                            var614 = var521 >= 0 && var521 < var559.wid && var53 - 1 >= 0 && var53 - 1 < var559.hei && var559.collisions[var521 + (var53 - 1) * var559.wid] & 512 != 0;
                                                        } else {
                                                            var614 = true;
                                                        }
                                                    } else {
                                                        var614 = false;
                                                    }
                                                } else {
                                                    var614 = false;
                                                }
                                            } else {
                                                var614 = false;
                                            }
                                        } else {
                                            var614 = true;
                                        }
                                    } else {
                                        var614 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var559 = null;
                                        } else {
                                            var559 = this._level.map;
                                        }
                                        if (var521 >= 0 && var521 < var559.wid && var53 >= 0 && var53 < var559.hei) {
                                            if (var559.collisions[var521 + var53 * var559.wid] & 8 != 0) {
                                                if (var521 < 0 || var521 >= var559.wid || var53 + 1 < 0 || var53 + 1 >= var559.hei || var559.collisions[var521 + (var53 + 1) * var559.wid] & 1 != 0) {
                                                    var614 = var521 >= 0 && var521 < var559.wid && var53 - 1 >= 0 && var53 - 1 < var559.hei && var559.collisions[var521 + (var53 - 1) * var559.wid] & 512 != 0;
                                                } else {
                                                    var614 = true;
                                                }
                                            } else {
                                                var614 = false;
                                            }
                                        } else {
                                            var614 = false;
                                        }
                                    } else {
                                        var614 = false;
                                    }
                                }
                                var var624: Bool;
                                if (!var614) {
                                    var var616: LevelMap;
                                    if (this._level == null) {
                                        var616 = null;
                                    } else {
                                        var616 = this._level.map;
                                    }
                                    var var618: Int;
                                    var618 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var616.wid;
                                    var var621: Int;
                                    var621 = var521 + var53 * var616.wid;
                                    if (var621 >= var616.fastSpots.length) {
                                        var624 = false;
                                    } else {
                                        var var627: SpotFlags;
                                        var627 = var616.fastSpots[var621];
                                        if (var627 != null) {
                                            var var631: Int;
                                            if (var618 > 31) {
                                                var631 = var627.high;
                                            } else {
                                                var631 = var627.low;
                                            }
                                            var624 = var631 & 1 << var618 != 0;
                                        } else {
                                            var624 = false;
                                        }
                                    }
                                } else {
                                    var624 = true;
                                }
                                if (!var624) {
                                    var404 = false;
                                    break;
                                }
                                var var637: Int;
                                var637 = var403 - var399;
                                var403 = var637;
                                if (var637 < 0) {
                                    var53 += var54;
                                    var403 += var396;
                                }
                            }
                        }
                        var125 = var404;
                    }
                } else {
                    var var641: Int;
                    var641 = var134;
                    var var642: Int;
                    var642 = var147;
                    var var643: Int;
                    var643 = var156;
                    var var644: Int;
                    var644 = var169;
                    var var65: ((Int, Int) -> Bool);
                    if (false) {
                        var65 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = this.isPositionEmpty;
                    }
                    if (var65(var134, var147) && var65(var156, var169)) {
                        var var648: Int;
                        var648 = var169 - var147;
                        var var649: Int;
                        var649 = var156 - var134;
                        var var651: Int;
                        var651 = (var648 < 0 ? -var648 : var648);
                        var var653: Int;
                        var653 = (var649 < 0 ? -var649 : var649);
                        var var654: Bool;
                        var654 = var651 > var653;
                        if (var651 > var653) {
                            var641 = var147;
                            var642 = var134;
                            var643 = var169;
                            var644 = var156;
                        }
                        if (var643 < var641) {
                            var var655: Int;
                            var655 = var641;
                            var641 = var643;
                            var643 = var655;
                            var var656: Int;
                            var656 = var642;
                            var642 = var644;
                            var644 = var656;
                        }
                        var var657: Int;
                        var657 = var643 - var641;
                        var var658: Int;
                        var658 = var644 - var642;
                        var var662: Int;
                        var662 = Math.floor((var644 - var642 < 0 ? -var658 : var658));
                        var var666: Int;
                        var666 = Math.floor(var657 / 2.0);
                        var var667: Int;
                        var667 = var642;
                        var var668: Int;
                        var668 = (var642 < var644 ? 1 : -1);
                        var var669: Bool;
                        var669 = true;
                        if (var654) {
                            var var672: Int;
                            var672 = var643 + 1;
                            for (var673 in var641...var672) {
                                if (!var65(var667, var673)) {
                                    var669 = false;
                                    break;
                                }
                                var var676: Int;
                                var676 = var666 - var662;
                                var666 = var676;
                                if (var676 < 0) {
                                    var667 += var668;
                                    var666 += var657;
                                }
                            }
                        } else {
                            var var682: Int;
                            var682 = var643 + 1;
                            for (var683 in var641...var682) {
                                if (!var65(var683, var667)) {
                                    var669 = false;
                                    break;
                                }
                                var var686: Int;
                                var686 = var666 - var662;
                                var666 = var686;
                                if (var686 < 0) {
                                    var667 += var668;
                                    var666 += var657;
                                }
                            }
                        }
                        var125 = var669;
                    } else {
                        var125 = false;
                    }
                }
            }
        } else {
            var125 = false;
        }
        if (var125) {
            this.activateTorch();
        }
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.deco.TriggerTorch.__eclids;
    }

    public override function getCLID(): Int {
        return en.deco.TriggerTorch.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.activated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.haveBack ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("haveBack");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.deco.TriggerTorch.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.activated = false;
        this.haveBack = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.activated = __ctx.input.get(__ctx.inPos++) != 0;
        this.haveBack = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_22619(f: __ClosureCtx_9109): Void {
        (switch (f) { case __ClosureCtx_9109.Ctx(__param, _, _): __param; })((switch (f) { case __ClosureCtx_9109.Ctx(_, __param, _): __param; }), (switch (f) { case __ClosureCtx_9109.Ctx(_, _, __param): __param; }), 16731392);
    }
}
