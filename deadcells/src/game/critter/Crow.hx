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
        cd2._setCd(331350016, Math.random() * this.cd.baseFps, false, null);
        var cd3: Cooldown = this.cd;
        cd3._setCd(335544320, (2.0 + Math.random() * 8.0) * this.cd.baseFps, false, null);
        var cd4: Cooldown = this.cd;
        cd4._setCd(339738624, Math.random() * 0.3 * this.cd.baseFps, false, null);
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
            Crow.flySounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/bird_fly1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/bird_fly2.wav", hxd.res.Sound); }) : hxd.res.Sound)];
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
            levelCd._setCd(352321536, 0.66 * this.level.cd.baseFps, false, null);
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
                    var var346: Int = (this.dir == -1 ? cx2 - pf2.left : pf2.left + pf2.wid - 1 - cx2);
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
                    cd9._setCd(335544320, (3.0 + Math.random() * 5.0) * this.cd.baseFps, false, null);
                }
                if (!this.cd.fastCheck.exists(335544320)) {
                    var cd10: Cooldown;
                    cd10 = this.cd;
                    var var432: Float;
                    cd10._setCd(335544320, (3.0 + Math.random() * 5.0) * this.cd.baseFps, false, null);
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
                    cd11._setCd(369098752, (0.3 + Math.random() * 0.3) * this.cd.baseFps, false, null);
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
                    cd12._setCd(331350016, (1.0 + Math.random() * 2.0) * this.cd.baseFps, false, null);
                }
            } else {
                if (!this.cd.fastCheck.exists(360710144)) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    var var72: Float;
                    cd2._setCd(348127232, (0.3 + Math.random() * 0.3) * this.cd.baseFps, false, null);
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var cd4: Cooldown;
                    cd4 = this.cd;
                    var var106: CdInst;
                    var106 = this.cd._getCdObject(348127232);
                    var var107: Float = (var106 == null ? 0.0 : var106.frames);
                    var var123: Float;
                    cd3._setCd(360710144, (var107 / this.cd.baseFps + (0.5 + Math.random() * 2.0)) * cd4.baseFps, false, null);
                }
                if (!this.cd.fastCheck.exists(348127232) && !this.cd.fastCheck.exists(364904448)) {
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    var var184: Float;
                    cd5._setCd(343932928, (0.15 + Math.random() * 0.25) * this.cd.baseFps, false, null);
                    if (Std.random(100) < 15) {
                        var cd6: Cooldown;
                        cd6 = this.cd;
                        var var240: Float;
                        cd6._setCd(364904448, (3.0 + Math.random() * 3.0) * this.cd.baseFps, false, null);
                    } else {
                        var cd7: Cooldown;
                        cd7 = this.cd;
                        var cd8: Cooldown;
                        cd8 = this.cd;
                        var var284: CdInst;
                        var284 = this.cd._getCdObject(343932928);
                        var var285: Float = (var284 == null ? 0.0 : var284.frames);
                        var var302: Float;
                        cd7._setCd(364904448, (var285 / this.cd.baseFps + (0.2 + Math.random() * 1.8)) * cd8.baseFps, false, null);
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
                cd13._setCd(339738624, 0.3 * this.cd.baseFps, false, null);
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
                        var var808: Int = (Std.random(100) < 70 ? -((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? 1 : -1) : this.dir);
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
