// This file has been completely decompiled.
package critter;

import level.LevelMap;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpritePivot;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import Critter;
class Bat extends Critter {
    public static var flySounds: Array<hxd.res.Sound>;

    public var spd: Float;
    public var fleeing: Bool;
    public var ang: Float;
    public var tang: Float;
    public var accel: Float;
    public var delayF: Float;
    public var foe: Entity;
    public var sndSpace: hxd.snd.effect.Spatialization;

    public function new(c: pr.Level, x: Int, y: Int) {
        super(c, x, y);
    }

    public override function init(): Void {
        super.init();
        this.spd = 0.3 + Math.random() * 0.10000000000000003;
        this.scale = 0.25 + Math.random() * 0.2;
        this.xr = 0.1 + Math.random() * 0.8;
        this.yr = 0.05 + Math.random() * 0.15000000000000002;
        this.invalidateBounds = true;
        this.radius = 4.800000000000001;
        this.ang = 0.0;
        this.tang = 0.0;
        this.accel = 0.0;
        this.delayF = 0.0;
        this.fleeing = false;
        this.foe = null;
        var d: Int = 0;
        while (true) {
            var levelMap: LevelMap;
            levelMap = this.level.map;
            var cx2: Int;
            cx2 = this.cx;
            var var75: Int;
            var75 = this.cy - d - 1;
            if (cx2 < 0 || cx2 >= levelMap.wid || var75 < 0 || var75 >= levelMap.hei || levelMap.collisions[cx2 + var75 * levelMap.wid] & 1 != 0 || d >= 10) {
                break;
            }
            d++;
        }
        var levelMap2: LevelMap = this.level.map;
        var cx3: Int = this.cx;
        var var96: Int = this.cy - d - 1;
        if (cx3 < 0 || cx3 >= levelMap2.wid || var96 < 0 || var96 >= levelMap2.hei || levelMap2.collisions[cx3 + var96 * levelMap2.wid] & 1 != 0) {
            this.cy -= d;
        }
        var spr2: HSpriteBE = this.spr;
        var pivot2: SpritePivot = spr2.pivot;
        pivot2.centerFactorX = 0.5;
        pivot2.centerFactorY = 0.5;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        spr2.updateTile();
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
        spr6._animManager.registerStateAnim("bat", 1, 0.25 + Math.random() * 0.13, () -> this.fleeing);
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
        spr3._animManager.registerStateAnim("batSleep", 0, null, null);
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
        spr4._animManager.stopWithStateAnims();
        var spr5: HSpriteBE = this.spr;
        var var163: Float = 16777215 >>> 16;
        var var169: Float = var163 + ((0 >>> 16) - var163) * 1.0;
        spr5.r = Std.int((var169 > 0.0 ? var169 + 0.5 : (var169 < 0.0 ? var169 - 0.5 : 0.0))) / 255.0;
        var var183: Float = 16777215 >>> 8 & 255;
        var var191: Float = var183 + ((0 >>> 8 & 255) - var183) * 1.0;
        spr5.g = Std.int((var191 > 0.0 ? var191 + 0.5 : (var191 < 0.0 ? var191 - 0.5 : 0.0))) / 255.0;
        var var203: Float = 16777215 & 255;
        var var209: Float = var203 + ((0 & 255) - var203) * 1.0;
        spr5.b = Std.int((var209 > 0.0 ? var209 + 0.5 : (var209 < 0.0 ? var209 - 0.5 : 0.0))) / 255.0;
        if (Bat.flySounds == null) {
            Bat.flySounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/bat_fly1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/bat_fly2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/bat_fly3.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
    }

    public override function onLeaveScreen(): Void {
        super.onLeaveScreen();
        if (this.fleeing) {
            this.reset();
        }
    }

    public override function reset(): Void {
        super.reset();
        this.sndSpace = null;
    }

    public function flee(e: Entity): Void {
        if (this.fleeing) {
            return;
        }
        this.fleeing = true;
        this.foe = e;
        var foe2: Entity = this.foe;
        var var51: Int = ((this.cx + this.xr) * 24.0 < (foe2.cx + foe2.xr) * 24.0 ? 1 : -1);
        var var54: Float = Math.random() * 0.4;
        this.ang = (var51 == -1 ? 2.64 : 0.5) + var54 * (Std.random(2) * 2 - 1);
        var foe3: Entity = this.foe;
        var var75: Int = ((this.cx + this.xr) * 24.0 < (foe3.cx + foe3.xr) * 24.0 ? 1 : -1);
        var var78: Float = Math.random() * 0.7;
        this.tang = (var75 == -1 ? -2.35 : -0.7) + var78 * (Std.random(2) * 2 - 1);
        this.delayF = 60.0 * (Math.random() * 0.3);
        var cd2: Cooldown = this.cd;
        var var104: Float = Math.ffloor((0.3 + Math.random() * 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
        var var19: CdInst = cd2._getCdObject(905969664);
        if (var19 != null && var104 < var19.frames && false) {
        } else {
            if (var104 <= 0.0) {
                if (var19 != null) {
                    cd2.cdList.remove(var19);
                    var19.frames = 0.0;
                    var19.cb = null;
                    cd2.fastCheck.remove(var19.k);
                }
            } else {
                cd2.fastCheck.set(905969664, true);
                if (var19 != null) {
                    var19.frames = var104;
                } else {
                    cd2.cdList.push(new CdInst(905969664, var104));
                }
            }
            if (null != null) {
                if (var104 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var var122: CdInst;
                    var122 = cd2._getCdObject(905969664);
                    if (var122 == null) {
                        throw 'cannot bind onComplete(${905969664}): cooldown ${905969664} isn\'t running';
                    }
                    var122.cb = null;
                }
            }
        }
        if (!this.level.cd.fastCheck.exists(910163968)) {
            this.sndSpace = new hxd.snd.effect.Spatialization();
            this.sndSpace.referenceDistance = 16.0;
            this.sndSpace.rollOffFactor = 4.0;
            var c: hxd.snd.Channel = Bat.flySounds[Std.random(Bat.flySounds.length)].play(null, null, Audio.ME.ambientChanGroup, Audio.ME.ambientSoundGroup);
            (cast c.addEffect(this.sndSpace) : hxd.snd.effect.Spatialization);
            var levelCd: Cooldown = this.level.cd;
            var var164: Float = Math.ffloor(0.5 * this.level.cd.baseFps * 1000.0) / 1000.0;
            var var167: CdInst = levelCd._getCdObject(910163968);
            if (var167 != null && var164 < var167.frames && false) {
            } else {
                if (var164 <= 0.0) {
                    if (var167 != null) {
                        levelCd.cdList.remove(var167);
                        var167.frames = 0.0;
                        var167.cb = null;
                        levelCd.fastCheck.remove(var167.k);
                    }
                } else {
                    levelCd.fastCheck.set(910163968, true);
                    if (var167 != null) {
                        var167.frames = var164;
                    } else {
                        levelCd.cdList.push(new CdInst(910163968, var164));
                    }
                }
                if (null != null) {
                    if (var164 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var188: CdInst;
                        var188 = levelCd._getCdObject(910163968);
                        if (var188 == null) {
                            throw 'cannot bind onComplete(${910163968}): cooldown ${910163968} isn\'t running';
                        }
                        var188.cb = null;
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.fleeing) {
            if (!this.cd.fastCheck.exists(905969664) && !this.cd.fastCheck.exists(914358272)) {
                var cd2: Cooldown;
                cd2 = this.cd;
                var var52: Float;
                var52 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                var var11: CdInst;
                var11 = cd2._getCdObject(914358272);
                if (var11 != null && var52 < var11.frames && false) {
                } else {
                    if (var52 <= 0.0) {
                        if (var11 != null) {
                            cd2.cdList.remove(var11);
                            var11.frames = 0.0;
                            var11.cb = null;
                            cd2.fastCheck.remove(var11.k);
                        }
                    } else {
                        cd2.fastCheck.set(914358272, true);
                        if (var11 != null) {
                            var11.frames = var52;
                        } else {
                            cd2.cdList.push(new CdInst(914358272, var52));
                        }
                    }
                    if (null != null) {
                        if (var52 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var71: CdInst;
                            var71 = cd2._getCdObject(914358272);
                            if (var71 == null) {
                                throw 'cannot bind onComplete(${914358272}): cooldown ${914358272} isn\'t running';
                            }
                            var71.cb = null;
                        }
                    }
                }
                for (e in this.level.critters) {
                    var var29: Bool;
                    if (Std.is(e, Bat) && e != this) {
                        var var90: Float;
                        var90 = this.cx + this.xr;
                        var var97: Float;
                        var97 = this.cy + this.yr - this.radius / 24.0;
                        var var101: Float;
                        var101 = e.cx + e.xr;
                        var var107: Float;
                        var107 = e.cy + e.yr - e.radius / 24.0;
                        var29 = (var90 - var101) * (var90 - var101) + (var97 - var107) * (var97 - var107) <= 100.0;
                    } else {
                        var29 = false;
                    }
                    if (var29) {
                        (cast e : Bat).flee(this.foe);
                    }
                }
            }
            var delayF2: Float = this.delayF;
            var var116: Float = delayF2;
            this.delayF = delayF2 - 1.0;
            if (delayF2 > 0.0) {
                this.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                this.dy = 0.05 + Math.random() * 0.020000000000000004 + 0.1;
            } else {
                var s: Float;
                s = this.spd * this.accel;
                this.dx = Math.cos(this.ang) * s;
                this.dy = Math.sin(this.ang) * s;
                var ang2: Float;
                ang2 = this.ang;
                var ang3: Float;
                ang3 = this.ang;
                var var150: Float;
                var150 = this.tang;
                while (var150 < -3.141592653589793) {
                    var150 += 6.283185307179586;
                }
                while (var150 > 3.141592653589793) {
                    var150 -= 6.283185307179586;
                }
                var var158: Float;
                var158 = ang3;
                while (var158 < -3.141592653589793) {
                    var158 += 6.283185307179586;
                }
                while (var158 > 3.141592653589793) {
                    var158 -= 6.283185307179586;
                }
                var var164: Float;
                var164 = var150 - var158;
                while (var164 < -3.141592653589793) {
                    var164 += 6.283185307179586;
                }
                while (var164 > 3.141592653589793) {
                    var164 -= 6.283185307179586;
                }
                this.ang = ang2 + var164 * 0.02;
                var var174: Float;
                var174 = this.accel + 0.15;
                this.accel = (var174 > 1.0 ? 1.0 : var174);
            }
        } else {
            if (!this.cd.fastCheck.exists(339738624)) {
                var d2: Int;
                d2 = 49;
                var cd3: Cooldown;
                cd3 = this.cd;
                var var195: Float;
                var195 = Math.ffloor((0.15 + Math.random() * 0.1) * this.cd.baseFps * 1000.0) / 1000.0;
                var var198: CdInst;
                var198 = cd3._getCdObject(339738624);
                if (var198 != null && var195 < var198.frames && false) {
                } else {
                    if (var195 <= 0.0) {
                        if (var198 != null) {
                            cd3.cdList.remove(var198);
                            var198.frames = 0.0;
                            var198.cb = null;
                            cd3.fastCheck.remove(var198.k);
                        }
                    } else {
                        cd3.fastCheck.set(339738624, true);
                        if (var198 != null) {
                            var198.frames = var195;
                        } else {
                            cd3.cdList.push(new CdInst(339738624, var195));
                        }
                    }
                    if (null != null) {
                        if (var195 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var219: CdInst;
                            var219 = cd3._getCdObject(339738624);
                            if (var219 == null) {
                                throw 'cannot bind onComplete(${339738624}): cooldown ${339738624} isn\'t running';
                            }
                            var219.cb = null;
                        }
                    }
                }
                for (e1 in this.level.teamHero.members) {
                    var var244: Float;
                    var244 = this.cx + this.xr;
                    var var252: Float;
                    var252 = this.cy + this.yr - this.radius / 24.0;
                    var var256: Float;
                    var256 = e1.cx + e1.xr;
                    var var266: Float;
                    var266 = e1.cy + e1.yr - 0.5 * e1.hei / 24.0;
                    if (d2 >= (var244 - var256) * (var244 - var256) + (var252 - var266) * (var252 - var266) && e1.sightCheckCase(this.cx, this.cy, false, null)) {
                        this.flee(e1);
                        break;
                    }
                }
            }
        }
        if (this.sndSpace != null) {
            var sndSpacePosition: h3d.Vector = this.sndSpace.position;
            sndSpacePosition.x = (this.cx + this.xr) * 24.0 / 24.0;
            sndSpacePosition.y = ((this.cy + this.yr) * 24.0 - this.radius) / 24.0;
            sndSpacePosition.z = 8.0;
            sndSpacePosition.w = 1.0;
        }
    }
}
