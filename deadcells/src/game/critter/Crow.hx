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
        this.fleeDist2 *= this.fleeDist2;
        this.spd = 1.0 + Math.random() * 0.3999999999999999;
        this.fleeSpd = 0.0;
        this.scale = 0.75 + Math.random() * 0.25;
        this.xr = 0.1 + Math.random() * 0.8;
        this.jumps = 0;
        this.fleeing = false;
        var cd2: Cooldown = this.cd;
        var owner585 = this.cd;
        cd2._setCd(331350016, Math.random() * owner585.baseFps, false, null);
        var cd3: Cooldown = this.cd;
        var owner586: Cooldown = this.cd;
        cd3._setCd(335544320, (2.0 + Math.random() * 8.0) * owner586.baseFps, false, null);
        var cd4: Cooldown = this.cd;
        var owner587: Cooldown = this.cd;
        cd4._setCd(339738624, Math.random() * 0.3 * owner587.baseFps, false, null);
        var spr2: HSpriteBE = this.spr;
        var pivot: SpritePivot = spr2.pivot;
        pivot.centerFactorX = 0.5;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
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
        var rtChannelWeight: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        spr7.r = libs.MLib.round(value + ((((0 : UInt) >>> 16) : UInt) - value) * rtChannelWeight) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        spr7.g = libs.MLib.round(value2 + ((((0 : UInt) >>> 8 & 255) : UInt) - value2) * rtChannelWeight) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        spr7.b = libs.MLib.round(value3 + ((((0 : UInt) & 255) : UInt) - value3) * rtChannelWeight) / 255.0;
        if (Crow.flySounds == null) {
            Crow.flySounds = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/bird_fly1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/bird_fly2.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
    }

    public override function onStepY(): Void {
        super.onStepY();
        var hasColl: Bool;
        if (this.dy >= 0.0 && this.yr >= 1.0) {
            var levelMap: LevelMap = this.level.map;
            var cx2: Int = this.cx;
            var n: Int = this.cy + 1;
            hasColl = levelMap.hasColl(cx2, n);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            this.yr = 1.0;
            this.dy = 0.0;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.fleeing) {
            var value: Float = this.scale - 0.003 * pr.Game.ME.tmod;
            this.scale = (value < 0.0 ? 0.0 : value);
            var value2: Float = this.spr.a - 0.002 * pr.Game.ME.tmod;
            this.spr.a = (value2 < 0.0 ? 0.0 : value2);
            var ta: Float = (this.dir == 1 ? -0.4 : 0.4);
            var spr: HSpriteBE = this.spr;
            var rotation: Float = spr.rotation;
            var sprRotation: Float = this.spr.rotation;
            var ta2: Float = ta;
            while (ta2 < -3.141592653589793) {
                ta2 += 6.283185307179586;
            }
            while (ta2 > 3.141592653589793) {
                ta2 -= 6.283185307179586;
            }
            var sprRotation2: Float = sprRotation;
            while (sprRotation2 < -3.141592653589793) {
                sprRotation2 += 6.283185307179586;
            }
            while (sprRotation2 > 3.141592653589793) {
                sprRotation2 -= 6.283185307179586;
            }
            var value3: Float = ta2 - sprRotation2;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            spr.rotation = rotation + value3 * 0.35;
        }
    }

    public function flee(d: Int): Void {
        if (this.fleeing || this.fixed) {
            return;
        }
        var dir: Int;
        if (d > 0) {
            dir = 1;
        } else {
            if (d < 0) {
                dir = -1;
            } else {
                dir = this.dir;
            }
        }
        @:bypassAccessor this.dir = dir;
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
            var value: Float = this.fleeSpd + 0.07;
            this.fleeSpd = (value > 1.0 ? 1.0 : value);
        } else {
            if (this.fixed || this.cd.fastCheck.exists(331350016)) {
                if (!this.cd.fastCheck.exists(360710144)) {
                    var cd2: Cooldown = this.cd;
                    var value2: Float;
                    var rpFpscd2 = this.cd;
                    cd2._setCd(348127232, (0.3 + Math.random() * 0.3) * rpFpscd2.baseFps, false, null);
                    var cd3: Cooldown = this.cd;
                    var cd4: Cooldown = this.cd;
                    var getCdObject: CdInst = this.cd._getCdObject(348127232);
                    var frames: Float = (getCdObject == null ? 0.0 : getCdObject.frames);
                    var value3: Float;
                    cd3._setCd(360710144, (frames / this.cd.baseFps + (0.5 + Math.random() * 2.0)) * cd4.baseFps, false, null);
                }
                if (!this.cd.fastCheck.exists(348127232) && !this.cd.fastCheck.exists(364904448)) {
                    var cd5: Cooldown = this.cd;
                    var value4: Float;
                    var rpFpscd5 = this.cd;
                    cd5._setCd(343932928, (0.15 + Math.random() * 0.25) * rpFpscd5.baseFps, false, null);
                    if (Std.random(100) < 15) {
                        var cd6: Cooldown = this.cd;
                        var value5: Float;
                        var rpFpscd6 = this.cd;
                        cd6._setCd(364904448, (3.0 + Math.random() * 3.0) * rpFpscd6.baseFps, false, null);
                    } else {
                        var cd7: Cooldown = this.cd;
                        var cd8: Cooldown = this.cd;
                        var getCdObject2: CdInst = this.cd._getCdObject(343932928);
                        var frames2: Float = (getCdObject2 == null ? 0.0 : getCdObject2.frames);
                        var value6: Float;
                        cd7._setCd(364904448, (frames2 / this.cd.baseFps + (0.2 + Math.random() * 1.8)) * cd8.baseFps, false, null);
                    }
                }
            } else {
                var flag: Bool;
                if (this.pf != null) {
                    var pf2: Platform = this.pf;
                    var cx2: Int = this.cx;
                    var n: Int = (this.dir == -1 ? cx2 - pf2.left : pf2.left + pf2.wid - 1 - cx2);
                    flag = n <= 1;
                } else {
                    flag = false;
                }
                if (flag) {
                    this.jumps = 0;
                    { var rpCrow356 = this;
                    var n2: Int = rpCrow356.dir * -1;
                    @:bypassAccessor rpCrow356.dir = n2 > 0 ? 1 : n2 < 0 ? -1 : rpCrow356.dir;
                    }
                    var cd9: Cooldown = this.cd;
                    var value7: Float;
                    var rpFpscd9 = this.cd;
                    cd9._setCd(335544320, (3.0 + Math.random() * 5.0) * rpFpscd9.baseFps, false, null);
                }
                if (!this.cd.fastCheck.exists(335544320)) {
                    var cd10: Cooldown = this.cd;
                    var value8: Float;
                    var rpFpscd10 = this.cd;
                    cd10._setCd(335544320, (3.0 + Math.random() * 5.0) * rpFpscd10.baseFps, false, null);
                    var rpCrow474 = this;
                    var n3: Int = rpCrow474.dir * -1;
                    @:bypassAccessor rpCrow474.dir = n3 > 0 ? 1 : n3 < 0 ? -1 : rpCrow474.dir;
                }
                var flag2: Bool;
                if (this.jumps > 0) {
                    var hasColl: Bool;
                    if (this.yr == 1.0) {
                        var levelMap: LevelMap = this.level.map;
                        var cx3: Int = this.cx;
                        var n4: Int = this.cy + 1;
                        hasColl = levelMap.hasColl(cx3, n4);
                    } else {
                        hasColl = false;
                    }
                    flag2 = hasColl && this.dy == 0.0;
                } else {
                    flag2 = false;
                }
                if (flag2 && !this.cd.fastCheck.exists(369098752)) {
                    this.jumps--;
                    this.dx = (0.1 + Math.random() * 0.1) * this.dir * this.spd;
                    this.dy = -(0.1 + Math.random() * 0.06);
                    var cd11: Cooldown = this.cd;
                    var value9: Float;
                    var rpFpscd11 = this.cd;
                    cd11._setCd(369098752, (0.3 + Math.random() * 0.3) * rpFpscd11.baseFps, false, null);
                }
                var hasColl2: Bool;
                if (this.yr == 1.0) {
                    var levelMap2: LevelMap = this.level.map;
                    var cx4: Int = this.cx;
                    var n5: Int = this.cy + 1;
                    hasColl2 = levelMap2.hasColl(cx4, n5);
                } else {
                    hasColl2 = false;
                }
                if (hasColl2 && this.dy == 0.0 && this.jumps <= 0) {
                    this.jumps = 1 + Std.random(4);
                    var cd12: Cooldown = this.cd;
                    var value10: Float;
                    var rpFpscd12 = this.cd;
                    cd12._setCd(331350016, (1.0 + Math.random() * 2.0) * rpFpscd12.baseFps, false, null);
                }
            }
            var hasColl3: Bool;
            if (this.yr == 1.0) {
                var levelMap3: LevelMap = this.level.map;
                var cx5: Int = this.cx;
                var n6: Int = this.cy + 1;
                hasColl3 = levelMap3.hasColl(cx5, n6);
            } else {
                hasColl3 = false;
            }
            if (hasColl3 && this.dy == 0.0 || this.fixed) {
                this.dx *= 0.6;
            } else {
                this.dy += 0.04;
            }
            if (!this.cd.fastCheck.exists(339738624)) {
                var cd13: Cooldown = this.cd;
                var value11: Float;

                cd13._setCd(339738624, 0.3 * this.cd.baseFps, false, null);
                for (e in this.level.teamHero.members) {
                    var value12: Float = this.cx + this.xr;
                    var value13: Float = this.cy + this.yr - this.radius / 24.0;
                    var value14: Float = e.cx + e.xr;
                    var value15: Float = e.cy + e.yr - 0.5 * e.hei / 24.0;
                    var rpDist = (value12 - value14) * (value12 - value14) + (value13 - value15) * (value13 - value15);
                if (this.fleeDist2 >= rpDist && e.canBeDetected()) {
                        var dir: Int = (Std.random(100) < 70 ? { var rpEx = (e.cx + e.xr) * 24.0; -((this.cx + this.xr) * 24.0 < rpEx ? 1 : -1); } : this.dir);
                        this.flee(dir);
                        break;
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
}
