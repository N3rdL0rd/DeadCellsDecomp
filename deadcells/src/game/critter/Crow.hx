// This file has been completely decompiled.
package critter;

import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpritePivot;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import Critter;
class Crow extends Critter {
    public static var flySounds: Array<hxd.res.Sound>;

    public var tang: Float;
    public var spd: Float;
    public var fleeDist2: Float;
    public var fleeSpd: Float;
    public var jumps: Int;
    public var fleeing: Bool;
    public var sndSpace: hxd.snd.effect.Spatialization;
    public var fixed: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.fixed = false;
        super(lvl, x, y);
    }

    public override function init(): Void {
        super.init();
        this.fleeDist2 = 5.0 + Math.random() * 3.0;
        var fleeDist22: Float = this.fleeDist2;
        var fleeDist23: Float = this.fleeDist2;
        this.fleeDist2 = fleeDist22 * fleeDist23;
        this.spd = 1.0 + Math.random() * 0.3999999999999999;
        this.fleeSpd = 0.0;
        this.scale = 0.75 + Math.random() * 0.25;
        this.xr = 0.1 + Math.random() * 0.8;
        this.jumps = 0;
        this.fleeing = false;
        var cd2: Cooldown = this.cd;
        var var78: Float = Math.ffloor(Math.random() * this.cd.baseFps * 1000.0) / 1000.0;
        var var10: CdInst = cd2._getCdObject(331350016);
        if (var10 != null && var78 < var10.frames && false) {
        } else {
            if (var78 <= 0.0) {
                if (var10 != null) {
                    cd2.cdList.remove(var10);
                    var10.frames = 0.0;
                    var10.cb = null;
                    cd2.fastCheck.remove(var10.k);
                }
            } else {
                cd2.fastCheck.set(331350016, true);
                if (var10 != null) {
                    var10.frames = var78;
                } else {
                    cd2.cdList.push(new CdInst(331350016, var78));
                }
            }
            if (null != null) {
                if (var78 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var96: CdInst;
                    var96 = cd2._getCdObject(331350016);
                    if (var96 == null) {
                        throw 'cannot bind onComplete(${331350016}): cooldown ${331350016} isn\'t running';
                    }
                    var96.cb = null;
                }
            }
        }
        var cd3: Cooldown = this.cd;
        var var122: Float = Math.ffloor((2.0 + Math.random() * 8.0) * this.cd.baseFps * 1000.0) / 1000.0;
        var var125: CdInst = cd3._getCdObject(335544320);
        if (var125 != null && var122 < var125.frames && false) {
        } else {
            if (var122 <= 0.0) {
                if (var125 != null) {
                    cd3.cdList.remove(var125);
                    var125.frames = 0.0;
                    var125.cb = null;
                    cd3.fastCheck.remove(var125.k);
                }
            } else {
                cd3.fastCheck.set(335544320, true);
                if (var125 != null) {
                    var125.frames = var122;
                } else {
                    cd3.cdList.push(new CdInst(335544320, var122));
                }
            }
            if (null != null) {
                if (var122 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var146: CdInst;
                    var146 = cd3._getCdObject(335544320);
                    if (var146 == null) {
                        throw 'cannot bind onComplete(${335544320}): cooldown ${335544320} isn\'t running';
                    }
                    var146.cb = null;
                }
            }
        }
        var cd4: Cooldown = this.cd;
        var var174: Float = Math.ffloor(Math.random() * 0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var177: CdInst = cd4._getCdObject(339738624);
        if (var177 != null && var174 < var177.frames && false) {
        } else {
            if (var174 <= 0.0) {
                if (var177 != null) {
                    cd4.cdList.remove(var177);
                    var177.frames = 0.0;
                    var177.cb = null;
                    cd4.fastCheck.remove(var177.k);
                }
            } else {
                cd4.fastCheck.set(339738624, true);
                if (var177 != null) {
                    var177.frames = var174;
                } else {
                    cd4.cdList.push(new CdInst(339738624, var174));
                }
            }
            if (null != null) {
                if (var174 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var198: CdInst;
                    var198 = cd4._getCdObject(339738624);
                    if (var198 == null) {
                        throw 'cannot bind onComplete(${339738624}): cooldown ${339738624} isn\'t running';
                    }
                    var198.cb = null;
                }
            }
        }
        var spr2: HSpriteBE = this.spr;
        var pivot2: SpritePivot = spr2.pivot;
        pivot2.centerFactorX = 0.5;
        pivot2.centerFactorY = 0.5;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        spr2.updateTile();
        var spr8: HSpriteBE = this.spr;
        if (spr8._animManager == null) {
            spr8._animManager = new AnimManager(spr8);
            if (spr8.batch != null) {
                spr8.batch.hasUpdate = true;
            }
            if (spr8.onAnimManAlloc != null) {
                spr8.onAnimManAlloc(spr8._animManager);
            }
        }
        spr8._animManager.registerStateAnim("critterCrowFly", 3, 0.4 * this.spd, () -> this.fleeing);
        var spr3: HSpriteBE = this.spr;
        if (spr3._animManager == null) {
            spr3._animManager = new AnimManager(spr3);
            if (spr3.batch != null) {
                spr3.batch.hasUpdate = true;
            }
            if (spr3.onAnimManAlloc != null) {
                spr3.onAnimManAlloc(spr3._animManager);
            }
        }
        spr3._animManager.registerStateAnim("critterCrowPick", 2, null, () -> this.cd.fastCheck.exists(343932928));
        var spr4: HSpriteBE = this.spr;
        if (spr4._animManager == null) {
            spr4._animManager = new AnimManager(spr4);
            if (spr4.batch != null) {
                spr4.batch.hasUpdate = true;
            }
            if (spr4.onAnimManAlloc != null) {
                spr4.onAnimManAlloc(spr4._animManager);
            }
        }
        spr4._animManager.registerStateAnim("critterCrowIdleBack", 1, null, () -> this.cd.fastCheck.exists(348127232));
        var spr5: HSpriteBE = this.spr;
        if (spr5._animManager == null) {
            spr5._animManager = new AnimManager(spr5);
            if (spr5.batch != null) {
                spr5.batch.hasUpdate = true;
            }
            if (spr5.onAnimManAlloc != null) {
                spr5.onAnimManAlloc(spr5._animManager);
            }
        }
        spr5._animManager.registerStateAnim("critterCrowIdle", 0, null, null);
        var spr6: HSpriteBE = this.spr;
        if (spr6._animManager == null) {
            spr6._animManager = new AnimManager(spr6);
            if (spr6.batch != null) {
                spr6.batch.hasUpdate = true;
            }
            if (spr6.onAnimManAlloc != null) {
                spr6.onAnimManAlloc(spr6._animManager);
            }
        }
        spr6._animManager.stopWithStateAnims();
        var spr7: HSpriteBE = this.spr;
        var var292: Float = 16777215 >>> 16;
        var var298: Float = var292 + ((0 >>> 16) - var292) * 1.0;
        spr7.r = Std.int((var298 > 0.0 ? var298 + 0.5 : (var298 < 0.0 ? var298 - 0.5 : 0.0))) / 255.0;
        var var312: Float = 16777215 >>> 8 & 255;
        var var320: Float = var312 + ((0 >>> 8 & 255) - var312) * 1.0;
        spr7.g = Std.int((var320 > 0.0 ? var320 + 0.5 : (var320 < 0.0 ? var320 - 0.5 : 0.0))) / 255.0;
        var var332: Float = 16777215 & 255;
        var var338: Float = var332 + ((0 & 255) - var332) * 1.0;
        spr7.b = Std.int((var338 > 0.0 ? var338 + 0.5 : (var338 < 0.0 ? var338 - 0.5 : 0.0))) / 255.0;
        if (Crow.flySounds == null) {
            Crow.flySounds = [(cast hxd.Res.get_loader().loadCache("sfx/env/bird_fly1.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/env/bird_fly2.wav", hxd.res.Sound) : hxd.res.Sound)];
        }
    }

    public override function onStepY(): Void {
        super.onStepY();
        var var9: Bool;
        if (this.dy >= 0.0 && this.yr >= 1.0) {
            var levelMap: LevelMap = this.level.map;
            var cx2: Int = this.cx;
            var var16: Int = this.cy + 1;
            var9 = cx2 < 0 || cx2 >= levelMap.wid || var16 < 0 || var16 >= levelMap.hei || levelMap.collisions[cx2 + var16 * levelMap.wid] & 1 != 0;
        } else {
            var9 = false;
        }
        if (var9) {
            this.yr = 1.0;
            this.dy = 0.0;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.fleeing) {
            var var21: Float = this.scale - 0.003 * pr.Game.ME.tmod;
            this.scale = (var21 < 0.0 ? 0.0 : var21);
            var var29: Float = this.spr.a - 0.002 * pr.Game.ME.tmod;
            this.spr.a = (var29 < 0.0 ? 0.0 : var29);
            var ta: Float = (this.dir == 1 ? -0.4 : 0.4);
            var spr2: HSpriteBE = this.spr;
            var rotation2: Float = spr2.rotation;
            var sprRotation: Float = this.spr.rotation;
            var var14: Float = ta;
            while (var14 < -3.141592653589793) {
                var14 += 6.283185307179586;
            }
            while (var14 > 3.141592653589793) {
                var14 -= 6.283185307179586;
            }
            var var40: Float = sprRotation;
            while (var40 < -3.141592653589793) {
                var40 += 6.283185307179586;
            }
            while (var40 > 3.141592653589793) {
                var40 -= 6.283185307179586;
            }
            var var46: Float = var14 - var40;
            while (var46 < -3.141592653589793) {
                var46 += 6.283185307179586;
            }
            while (var46 > 3.141592653589793) {
                var46 -= 6.283185307179586;
            }
            spr2.rotation = rotation2 + var46 * 0.35;
        }
    }

    public function flee(d: Int): Void {
        if (this.fleeing || this.fixed) {
            return;
        }
        var var5: Int;
        if (d > 0) {
            var5 = 1;
        } else {
            if (d < 0) {
                var5 = -1;
            } else {
                var5 = this.dir;
            }
        }
        this.dir = var5;
        this.fleeing = true;
        this.fleeSpd = 0.2;
        var a: Float = 0.15 + Math.random() * 1.05;
        this.tang = (this.dir == 1 ? -a : -3.14 + a);
        this.dx = this.dy = 0.0;
        this.yr = 0.7 + Math.random() * 0.10000000000000009;
        this.onScreenPersistenceS = 1.0;
        if (!this.level.cd.fastCheck.exists(352321536)) {
            this.sndSpace = new hxd.snd.effect.Spatialization();
            this.sndSpace.referenceDistance = 16.0;
            this.sndSpace.rollOffFactor = 4.0;
            var c: hxd.snd.Channel = Crow.flySounds[Std.random(Crow.flySounds.length)].play(null, null, Audio.ME.ambientChanGroup, Audio.ME.ambientSoundGroup);
            c.set_volume(0.0);
            c.fadeTo(0.5, 0.25, null);
            (cast c.addEffect(this.sndSpace) : hxd.snd.effect.Spatialization);
            var levelCd: Cooldown = this.level.cd;
            var var82: Float = Math.ffloor(0.66 * this.level.cd.baseFps * 1000.0) / 1000.0;
            var var30: CdInst = levelCd._getCdObject(352321536);
            if (var30 != null && var82 < var30.frames && false) {
            } else {
                if (var82 <= 0.0) {
                    if (var30 != null) {
                        levelCd.cdList.remove(var30);
                        var30.frames = 0.0;
                        var30.cb = null;
                        levelCd.fastCheck.remove(var30.k);
                    }
                } else {
                    levelCd.fastCheck.set(352321536, true);
                    if (var30 != null) {
                        var30.frames = var82;
                    } else {
                        levelCd.cdList.push(new CdInst(352321536, var82));
                    }
                }
                if (null != null) {
                    if (var82 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var103: CdInst;
                        var103 = levelCd._getCdObject(352321536);
                        if (var103 == null) {
                            throw 'cannot bind onComplete(${352321536}): cooldown ${352321536} isn\'t running';
                        }
                        var103.cb = null;
                    }
                }
            }
        }
    }

    public override function onLeaveScreen(): Void {
        super.onLeaveScreen();
        if (this.fleeing) {
            super.reset();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.fleeing) {
            var s: Float = 0.4 * this.spd * this.fleeSpd;
            this.dx = Math.cos(this.tang) * s;
            this.dy = Math.sin(this.tang) * s;
            var var51: Float = this.fleeSpd + 0.07;
            this.fleeSpd = (var51 > 1.0 ? 1.0 : var51);
        } else {
            if (!this.fixed && !this.cd.fastCheck.exists(331350016)) {
                var var25: Bool;
                if (this.pf != null) {
                    var pf2: Platform;
                    pf2 = this.pf;
                    var cx2: Int;
                    cx2 = this.cx;
                    var var346: Int;
                    if (this.dir == -1) {
                        var346 = cx2 - pf2.left;
                    } else {
                        var346 = pf2.left + pf2.wid - 1 - cx2;
                    }
                    var25 = var346 <= 1;
                } else {
                    var25 = false;
                }
                if (var25) {
                    this.jumps = 0;
                    var var356: Int;
                    var356 = this.dir * -1;
                    var var358: Int;
                    if (var356 > 0) {
                        var358 = 1;
                    } else {
                        if (var356 < 0) {
                            var358 = -1;
                        } else {
                            var358 = this.dir;
                        }
                    }
                    this.dir = var358;
                    var cd9: Cooldown;
                    cd9 = this.cd;
                    var var374: Float;
                    var374 = Math.ffloor((3.0 + Math.random() * 5.0) * this.cd.baseFps * 1000.0) / 1000.0;
                    var var377: CdInst;
                    var377 = cd9._getCdObject(335544320);
                    if (var377 != null && var374 < var377.frames && false) {
                    } else {
                        if (var374 <= 0.0) {
                            if (var377 != null) {
                                cd9.cdList.remove(var377);
                                var377.frames = 0.0;
                                var377.cb = null;
                                cd9.fastCheck.remove(var377.k);
                            }
                        } else {
                            cd9.fastCheck.set(335544320, true);
                            if (var377 != null) {
                                var377.frames = var374;
                            } else {
                                cd9.cdList.push(new CdInst(335544320, var374));
                            }
                        }
                        if (null != null) {
                            if (var374 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var398: CdInst;
                                var398 = cd9._getCdObject(335544320);
                                if (var398 == null) {
                                    throw 'cannot bind onComplete(${335544320}): cooldown ${335544320} isn\'t running';
                                }
                                var398.cb = null;
                            }
                        }
                    }
                }
                if (!this.cd.fastCheck.exists(335544320)) {
                    var cd10: Cooldown;
                    cd10 = this.cd;
                    var var432: Float;
                    var432 = Math.ffloor((3.0 + Math.random() * 5.0) * this.cd.baseFps * 1000.0) / 1000.0;
                    var var435: CdInst;
                    var435 = cd10._getCdObject(335544320);
                    if (var435 != null && var432 < var435.frames && false) {
                    } else {
                        if (var432 <= 0.0) {
                            if (var435 != null) {
                                cd10.cdList.remove(var435);
                                var435.frames = 0.0;
                                var435.cb = null;
                                cd10.fastCheck.remove(var435.k);
                            }
                        } else {
                            cd10.fastCheck.set(335544320, true);
                            if (var435 != null) {
                                var435.frames = var432;
                            } else {
                                cd10.cdList.push(new CdInst(335544320, var432));
                            }
                        }
                        if (null != null) {
                            if (var432 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var456: CdInst;
                                var456 = cd10._getCdObject(335544320);
                                if (var456 == null) {
                                    throw 'cannot bind onComplete(${335544320}): cooldown ${335544320} isn\'t running';
                                }
                                var456.cb = null;
                            }
                        }
                    }
                    var var474: Int;
                    var474 = this.dir * -1;
                    var var476: Int;
                    if (var474 > 0) {
                        var476 = 1;
                    } else {
                        if (var474 < 0) {
                            var476 = -1;
                        } else {
                            var476 = this.dir;
                        }
                    }
                    this.dir = var476;
                }
                var var501: Bool;
                if (this.jumps > 0) {
                    var var29: Bool;
                    if (this.yr == 1.0) {
                        var levelMap: LevelMap;
                        levelMap = this.level.map;
                        var cx3: Int;
                        cx3 = this.cx;
                        var var485: Int;
                        var485 = this.cy + 1;
                        var29 = cx3 < 0 || cx3 >= levelMap.wid || var485 < 0 || var485 >= levelMap.hei || levelMap.collisions[cx3 + var485 * levelMap.wid] & 1 != 0;
                    } else {
                        var29 = false;
                    }
                    var501 = var29 && this.dy == 0.0;
                } else {
                    var501 = false;
                }
                if (var501 && !this.cd.fastCheck.exists(369098752)) {
                    this.jumps--;
                    this.dx = (0.1 + Math.random() * 0.1) * this.dir * this.spd;
                    this.dy = -(0.1 + Math.random() * 0.06);
                    var cd11: Cooldown;
                    cd11 = this.cd;
                    var var539: Float;
                    var539 = Math.ffloor((0.3 + Math.random() * 0.3) * this.cd.baseFps * 1000.0) / 1000.0;
                    var var542: CdInst;
                    var542 = cd11._getCdObject(369098752);
                    if (var542 != null && var539 < var542.frames && false) {
                    } else {
                        if (var539 <= 0.0) {
                            if (var542 != null) {
                                cd11.cdList.remove(var542);
                                var542.frames = 0.0;
                                var542.cb = null;
                                cd11.fastCheck.remove(var542.k);
                            }
                        } else {
                            cd11.fastCheck.set(369098752, true);
                            if (var542 != null) {
                                var542.frames = var539;
                            } else {
                                cd11.cdList.push(new CdInst(369098752, var539));
                            }
                        }
                        if (null != null) {
                            if (var539 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var563: CdInst;
                                var563 = cd11._getCdObject(369098752);
                                if (var563 == null) {
                                    throw 'cannot bind onComplete(${369098752}): cooldown ${369098752} isn\'t running';
                                }
                                var563.cb = null;
                            }
                        }
                    }
                }
                var var603: Bool;
                if (this.yr == 1.0) {
                    var levelMap2: LevelMap;
                    levelMap2 = this.level.map;
                    var cx4: Int;
                    cx4 = this.cx;
                    var var586: Int;
                    var586 = this.cy + 1;
                    var603 = cx4 < 0 || cx4 >= levelMap2.wid || var586 < 0 || var586 >= levelMap2.hei || levelMap2.collisions[cx4 + var586 * levelMap2.wid] & 1 != 0;
                } else {
                    var603 = false;
                }
                if (var603 && this.dy == 0.0 && this.jumps <= 0) {
                    this.jumps = 1 + Std.random(4);
                    var cd12: Cooldown;
                    cd12 = this.cd;
                    var var626: Float;
                    var626 = Math.ffloor((1.0 + Math.random() * 2.0) * this.cd.baseFps * 1000.0) / 1000.0;
                    var var629: CdInst;
                    var629 = cd12._getCdObject(331350016);
                    if (var629 != null && var626 < var629.frames && false) {
                    } else {
                        if (var626 <= 0.0) {
                            if (var629 != null) {
                                cd12.cdList.remove(var629);
                                var629.frames = 0.0;
                                var629.cb = null;
                                cd12.fastCheck.remove(var629.k);
                            }
                        } else {
                            cd12.fastCheck.set(331350016, true);
                            if (var629 != null) {
                                var629.frames = var626;
                            } else {
                                cd12.cdList.push(new CdInst(331350016, var626));
                            }
                        }
                        if (null != null) {
                            if (var626 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var650: CdInst;
                                var650 = cd12._getCdObject(331350016);
                                if (var650 == null) {
                                    throw 'cannot bind onComplete(${331350016}): cooldown ${331350016} isn\'t running';
                                }
                                var650.cb = null;
                            }
                        }
                    }
                }
            } else {
                if (!this.cd.fastCheck.exists(360710144)) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    var var72: Float;
                    var72 = Math.ffloor((0.3 + Math.random() * 0.3) * this.cd.baseFps * 1000.0) / 1000.0;
                    var var13: CdInst;
                    var13 = cd2._getCdObject(348127232);
                    if (var13 != null && var72 < var13.frames && false) {
                    } else {
                        if (var72 <= 0.0) {
                            if (var13 != null) {
                                cd2.cdList.remove(var13);
                                var13.frames = 0.0;
                                var13.cb = null;
                                cd2.fastCheck.remove(var13.k);
                            }
                        } else {
                            cd2.fastCheck.set(348127232, true);
                            if (var13 != null) {
                                var13.frames = var72;
                            } else {
                                cd2.cdList.push(new CdInst(348127232, var72));
                            }
                        }
                        if (null != null) {
                            if (var72 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var91: CdInst;
                                var91 = cd2._getCdObject(348127232);
                                if (var91 == null) {
                                    throw 'cannot bind onComplete(${348127232}): cooldown ${348127232} isn\'t running';
                                }
                                var91.cb = null;
                            }
                        }
                    }
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var cd4: Cooldown;
                    cd4 = this.cd;
                    var var106: CdInst;
                    var106 = this.cd._getCdObject(348127232);
                    var var107: Float;
                    if (var106 == null) {
                        var107 = 0.0;
                    } else {
                        var107 = var106.frames;
                    }
                    var var123: Float;
                    var123 = Math.ffloor((var107 / this.cd.baseFps + (0.5 + Math.random() * 2.0)) * cd4.baseFps * 1000.0) / 1000.0;
                    var var126: CdInst;
                    var126 = cd3._getCdObject(360710144);
                    if (var126 != null && var123 < var126.frames && false) {
                    } else {
                        if (var123 <= 0.0) {
                            if (var126 != null) {
                                cd3.cdList.remove(var126);
                                var126.frames = 0.0;
                                var126.cb = null;
                                cd3.fastCheck.remove(var126.k);
                            }
                        } else {
                            cd3.fastCheck.set(360710144, true);
                            if (var126 != null) {
                                var126.frames = var123;
                            } else {
                                cd3.cdList.push(new CdInst(360710144, var123));
                            }
                        }
                        if (null != null) {
                            if (var123 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var146: CdInst;
                                var146 = cd3._getCdObject(360710144);
                                if (var146 == null) {
                                    throw 'cannot bind onComplete(${360710144}): cooldown ${360710144} isn\'t running';
                                }
                                var146.cb = null;
                            }
                        }
                    }
                }
                if (!this.cd.fastCheck.exists(348127232) && !this.cd.fastCheck.exists(364904448)) {
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    var var184: Float;
                    var184 = Math.ffloor((0.15 + Math.random() * 0.25) * this.cd.baseFps * 1000.0) / 1000.0;
                    var var187: CdInst;
                    var187 = cd5._getCdObject(343932928);
                    if (var187 != null && var184 < var187.frames && false) {
                    } else {
                        if (var184 <= 0.0) {
                            if (var187 != null) {
                                cd5.cdList.remove(var187);
                                var187.frames = 0.0;
                                var187.cb = null;
                                cd5.fastCheck.remove(var187.k);
                            }
                        } else {
                            cd5.fastCheck.set(343932928, true);
                            if (var187 != null) {
                                var187.frames = var184;
                            } else {
                                cd5.cdList.push(new CdInst(343932928, var184));
                            }
                        }
                        if (null != null) {
                            if (var184 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var var208: CdInst;
                                var208 = cd5._getCdObject(343932928);
                                if (var208 == null) {
                                    throw 'cannot bind onComplete(${343932928}): cooldown ${343932928} isn\'t running';
                                }
                                var208.cb = null;
                            }
                        }
                    }
                    if (Std.random(100) < 15) {
                        var cd6: Cooldown;
                        cd6 = this.cd;
                        var var240: Float;
                        var240 = Math.ffloor((3.0 + Math.random() * 3.0) * this.cd.baseFps * 1000.0) / 1000.0;
                        var var243: CdInst;
                        var243 = cd6._getCdObject(364904448);
                        if (var243 != null && var240 < var243.frames && false) {
                        } else {
                            if (var240 <= 0.0) {
                                if (var243 != null) {
                                    cd6.cdList.remove(var243);
                                    var243.frames = 0.0;
                                    var243.cb = null;
                                    cd6.fastCheck.remove(var243.k);
                                }
                            } else {
                                cd6.fastCheck.set(364904448, true);
                                if (var243 != null) {
                                    var243.frames = var240;
                                } else {
                                    cd6.cdList.push(new CdInst(364904448, var240));
                                }
                            }
                            if (null != null) {
                                if (var240 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var var264: CdInst;
                                    var264 = cd6._getCdObject(364904448);
                                    if (var264 == null) {
                                        throw 'cannot bind onComplete(${364904448}): cooldown ${364904448} isn\'t running';
                                    }
                                    var264.cb = null;
                                }
                            }
                        }
                    } else {
                        var cd7: Cooldown;
                        cd7 = this.cd;
                        var cd8: Cooldown;
                        cd8 = this.cd;
                        var var284: CdInst;
                        var284 = this.cd._getCdObject(343932928);
                        var var285: Float;
                        if (var284 == null) {
                            var285 = 0.0;
                        } else {
                            var285 = var284.frames;
                        }
                        var var302: Float;
                        var302 = Math.ffloor((var285 / this.cd.baseFps + (0.2 + Math.random() * 1.8)) * cd8.baseFps * 1000.0) / 1000.0;
                        var var305: CdInst;
                        var305 = cd7._getCdObject(364904448);
                        if (var305 != null && var302 < var305.frames && false) {
                        } else {
                            if (var302 <= 0.0) {
                                if (var305 != null) {
                                    cd7.cdList.remove(var305);
                                    var305.frames = 0.0;
                                    var305.cb = null;
                                    cd7.fastCheck.remove(var305.k);
                                }
                            } else {
                                cd7.fastCheck.set(364904448, true);
                                if (var305 != null) {
                                    var305.frames = var302;
                                } else {
                                    cd7.cdList.push(new CdInst(364904448, var302));
                                }
                            }
                            if (null != null) {
                                if (var302 <= 0.0) {
                                    (null : () -> Dynamic)();
                                } else {
                                    var var326: CdInst;
                                    var326 = cd7._getCdObject(364904448);
                                    if (var326 == null) {
                                        throw 'cannot bind onComplete(${364904448}): cooldown ${364904448} isn\'t running';
                                    }
                                    var326.cb = null;
                                }
                            }
                        }
                    }
                }
            }
            var var690: Bool;
            if (this.yr == 1.0) {
                var levelMap3: LevelMap;
                levelMap3 = this.level.map;
                var cx5: Int;
                cx5 = this.cx;
                var var673: Int;
                var673 = this.cy + 1;
                var690 = cx5 < 0 || cx5 >= levelMap3.wid || var673 < 0 || var673 >= levelMap3.hei || levelMap3.collisions[cx5 + var673 * levelMap3.wid] & 1 != 0;
            } else {
                var690 = false;
            }
            if (var690 && this.dy == 0.0 || this.fixed) {
                this.dx *= 0.6;
            } else {
                this.dy += 0.04;
            }
            if (!this.cd.fastCheck.exists(339738624)) {
                var cd13: Cooldown;
                cd13 = this.cd;
                var var714: Float;
                var714 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                var var717: CdInst;
                var717 = cd13._getCdObject(339738624);
                if (var717 != null && var714 < var717.frames && false) {
                } else {
                    if (var714 <= 0.0) {
                        if (var717 != null) {
                            cd13.cdList.remove(var717);
                            var717.frames = 0.0;
                            var717.cb = null;
                            cd13.fastCheck.remove(var717.k);
                        }
                    } else {
                        cd13.fastCheck.set(339738624, true);
                        if (var717 != null) {
                            var717.frames = var714;
                        } else {
                            cd13.cdList.push(new CdInst(339738624, var714));
                        }
                    }
                    if (null != null) {
                        if (var714 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var738: CdInst;
                            var738 = cd13._getCdObject(339738624);
                            if (var738 == null) {
                                throw 'cannot bind onComplete(${339738624}): cooldown ${339738624} isn\'t running';
                            }
                            var738.cb = null;
                        }
                    }
                }
                for (e in this.level.teamHero.members) {
                    var var763: Float;
                    var763 = this.cx + this.xr;
                    var var771: Float;
                    var771 = this.cy + this.yr - this.radius / 24.0;
                    var var775: Float;
                    var775 = e.cx + e.xr;
                    var var783: Float;
                    var783 = e.cy + e.yr - 0.5 * e.hei / 24.0;
                    if (this.fleeDist2 >= (var763 - var775) * (var763 - var775) + (var771 - var783) * (var771 - var783) && e.canBeDetected()) {
                        var var808: Int;
                        if (Std.random(100) < 70) {
                            var808 = -((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? 1 : -1);
                        } else {
                            var808 = this.dir;
                        }
                        this.flee(var808);
                        break;
                    }
                }
            }
            if (this.sndSpace != null) {
                var sndSpacePosition: h3d.Vector;
                sndSpacePosition = this.sndSpace.position;
                sndSpacePosition.x = (this.cx + this.xr) * 24.0 / 24.0;
                sndSpacePosition.y = ((this.cy + this.yr) * 24.0 - this.radius) / 24.0;
                sndSpacePosition.z = 8.0;
                sndSpacePosition.w = 1.0;
            }
        }
    }
}
