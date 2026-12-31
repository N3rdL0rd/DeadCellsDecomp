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
            var prevDiff: Int;
            prevDiff = this.cy - d - 1;
            if (levelMap.hasColl(cx2, prevDiff) || d >= 10) {
                break;
            }
            d++;
        }
        var levelMap2: LevelMap = this.level.map;
        var cx3: Int = this.cx;
        var prevDiff: Int = this.cy - d - 1;
        if (levelMap2.hasColl(cx3, prevDiff)) {
            this.cy -= d;
        }
        var spr2: HSpriteBE = this.spr;
        var pivot: SpritePivot = spr2.pivot;
        pivot.centerFactorX = 0.5;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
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
        var rtRgbMix: Float = 1.0;
        var red: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed: Float = red + (((0 >>> 16) : UInt) - red) * rtRgbMix;
        spr5.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
        var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen: Float = green + (((0 >>> 8 & 255) : UInt) - green) * rtRgbMix;
        spr5.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
        var blue: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue: Float = blue + (((0 & 255) : UInt) - blue) * rtRgbMix;
        spr5.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
        if (Bat.flySounds == null) {
            Bat.flySounds = [hxd.Res.sfx.env.bat_fly1, hxd.Res.sfx.env.bat_fly2, hxd.Res.sfx.env.bat_fly3];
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
        var n: Int = ((foe2.cx + foe2.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? 1 : -1);
        var value: Float = Math.random() * 0.4;
        this.ang = (n == -1 ? 2.64 : 0.5) + value * (Std.random(2) * 2 - 1);
        var foe3: Entity = this.foe;
        var n2: Int = ((foe3.cx + foe3.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? 1 : -1);
        var value2: Float = Math.random() * 0.7;
        this.tang = (n2 == -1 ? -2.35 : -0.7) + value2 * (Std.random(2) * 2 - 1);
        this.delayF = 60.0 * (Math.random() * 0.3);
        var cd2: Cooldown = this.cd;
        var cd3: Cooldown = this.cd;
        cd2.setF("emitFlee", (0.3 + Math.random() * 0.2) * cd3.baseFps, true, null);
        var levelCd: Cooldown = this.level.cd;
        if (!levelCd.has("fleeSound")) {
            this.sndSpace = new hxd.snd.effect.Spatialization();
            this.sndSpace.referenceDistance = 16.0;
            this.sndSpace.rollOffFactor = 4.0;
            var c: hxd.snd.Channel = Bat.flySounds[Std.random(Bat.flySounds.length)].play(null, null, Audio.ME.ambientChanGroup, Audio.ME.ambientSoundGroup);
            (cast c.addEffect(this.sndSpace) : hxd.snd.Effect);
            var levelCd2: Cooldown = this.level.cd;
            levelCd2.setF("fleeSound", 0.5 * this.level.cd.baseFps, true, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.fleeing) {
            if (!this.cd.has("emitFlee") && !this.cd.has("emitFleeLock")) {
                var cd2: Cooldown;
                cd2 = this.cd;
                var value: Float;
                cd2.setF("emitFleeLock", 99999.0 * this.cd.baseFps, true, null);
                for (e in this.level.critters) {
                    var flag: Bool;
                    if (Std.is(e, Bat) && e != this) {
                        var cellX: Float;
                        cellX = this.cx + this.xr;
                        var value3: Float;
                        value3 = this.cy + this.yr - this.radius / 24.0;
                        var eCellX: Float;
                        eCellX = e.cx + e.xr;
                        var value5: Float;
                        value5 = e.cy + e.yr - e.radius / 24.0;
                        flag = (cellX - eCellX) * (cellX - eCellX) + (value3 - value5) * (value3 - value5) <= 100.0;
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        (cast e : Bat).flee(this.foe);
                    }
                }
            }
            if (this.delayF-- > 0.0) {
                this.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
                this.dy = 0.05 + Math.random() * 0.020000000000000004 + 0.1;
            } else {
                var s: Float;
                s = this.spd * this.accel;
                this.dx = Math.cos(this.ang) * s;
                this.dy = Math.sin(this.ang) * s;
                this.ang += {
                var tang: Float;
                tang = this.tang;
                var ang: Float;
                ang = this.ang;
                while (tang < -3.141592653589793) {
                    tang += 6.283185307179586;
                }
                while (tang > 3.141592653589793) {
                    tang -= 6.283185307179586;
                }
                var ang2: Float;
                ang2 = ang;
                while (ang2 < -3.141592653589793) {
                    ang2 += 6.283185307179586;
                }
                while (ang2 > 3.141592653589793) {
                    ang2 -= 6.283185307179586;
                }
                var value6: Float;
                value6 = tang - ang2;
                while (value6 < -3.141592653589793) {
                    value6 += 6.283185307179586;
                }
                while (value6 > 3.141592653589793) {
                    value6 -= 6.283185307179586;
                }
                value6 * 0.02;
                };
                var value7: Float;
                value7 = this.accel + 0.15;
                this.accel = (value7 > 1.0 ? 1.0 : value7);
            }
        } else {
            if (!this.cd.has("proxCheck")) {
                var d2: Int;
                d2 = 49;
                var cd3: Cooldown;
                cd3 = this.cd;
                var value8: Float;
                var owner: Cooldown = this.cd;
                cd3.setF("proxCheck", (0.15 + Math.random() * 0.1) * owner.baseFps, true, null);
                for (e in this.level.teamHero.members) {
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var value10: Float;
                    value10 = this.cy + this.yr - this.radius / 24.0;
                    var eCellX: Float;
                    eCellX = e.cx + e.xr;
                    var eCenterY: Float;
                    eCenterY = e.cy + e.yr - 0.5 * e.hei / 24.0;
                    if (d2 >= (cellX - eCellX) * (cellX - eCellX) + (value10 - eCenterY) * (value10 - eCenterY) && e.sightCheckCase(this.cx, this.cy, (null : Null<Int>))) {
                        this.flee(e);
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
