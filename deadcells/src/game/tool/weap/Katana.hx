// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class Katana extends tool.Cooldown.Weapon {
    public var currentStart: Int;
    public var currentEnd: Int;
    public var katanaChargeF: Int;
    public var atkTpDmgMul: Float;
    public var mobsToHit: Array<en.Mob>;
    public var hitMobEveryF: Int;
    public var switcher: Int;
    public var nextIsChargeAtk: Bool;
    public var dashKillWithoutHitCount: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.dashKillWithoutHitCount = 0;
        this.nextIsChargeAtk = false;
        this.switcher = -1;
        this.hitMobEveryF = 10;
        this.mobsToHit = ([] : Array<en.Mob>);
        super(o, i);
        for (skill in this.skills) {
            if (skill.hasDynamicCharge) {
                var wasDeclaredReady: Array<Dynamic>;
                wasDeclaredReady = [false];
                skill.dynOnChargeStart = function() {
        this.playChargeSfx(null, null, false, null, null);
        this.owner.spr.get_anim().play("LoadAtkKatanaA", null, null).stopOnLastFrame();
        var anim: AnimManager = this.owner.spr.get_anim();
        var animSpd2: Float = cast(this.get_curSkillInf().animSpd, Float);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = animSpd2;
        }
    };
                skill.dynOnExecute = __anon_36207;
                skill.dynOnCharging = (this_) -> {
        var var24: Array<Dynamic>;
        var var19: Float = this.katanaChargeF / 30.0 / cast(this.get_curSkillInf().props.threshold, Float);
        if ((var19 < 0.0 ? 0.0 : (var19 > 1.0 ? 1.0 : var19)) >= 1.0) {
            var var13: Bool = wasDeclaredReady[0];
            if (!var13) {
                var24 = wasDeclaredReady;
                var24[0] = true;
            }
        }
        return;
    };
                skill.dynOnInterrupt = function(_arg): Void { wasDeclaredReady[0] = false; };
            }
        }
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public override function prepare(attackSpeed: Float): Void {
        super.prepare(attackSpeed);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner.cancelVelocities();
        var tpAtk: Bool = false;
        if (this.nextIsChargeAtk) {
            this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
            this.tryTeleport();
            super.playReleaseSfx(null, null, false, null, null);
            this.katanaChargeF = 0;
            var owner4: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.leavesBurst((owner4.cx + owner4.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0, this.owner.dir);
            if (this.owner.hasSkin(null, "KatanaZero")) {
                var owner5: en.Hero;
                owner5 = this.owner;
                var owner3: en.Hero;
                owner3 = this.owner;
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var var111: Float;
                var111 = (owner5.cx + owner5.xr) * 24.0 + -this.owner.dir * 10 * 24;
                var var120: Float;
                var120 = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
                var ownerDir: Int;
                ownerDir = this.owner.dir;
                var var125: Float;
                if (this.owner.dir == 1) {
                    var125 = 0.0;
                } else {
                    var125 = Math.PI;
                }
                fx2.katanaZeroHitLine(var111, var120, ownerDir, var125);
            }
            this.nextIsChargeAtk = false;
            tpAtk = true;
            this.owner._level.fx.playWeaponFx(this.owner, "fxBeheadedKatanaA", 1.0, null, null, null);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1038090240, cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps, false);
            this.owner.lockControlsS(0.7);
            super.setCritFeedback(0.7);
        } else {
            if (super.get_cycle() == 2) {
                var owner6: en.Hero;
                owner6 = this.owner;
                var owner7: en.Hero;
                owner7 = this.owner;
                this.owner._level.fx.stoneExplosion((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 2 * 24, (owner7.cy + owner7.yr) * 24.0, 19.200000000000003, 4940167, null, null);
                pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/stomp_char3.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
                this.owner._level.viewport.shakeS(0.3, 0.5, 0.3);
            }
            var owner8: en.Hero = this.owner;
            var ownerDir2: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            owner8.bump(ownerDir2 * propsBump, 0.0, null);
        }
        var anyHit: Bool = false;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        if (tpAtk) {
            this.atkTpDmgMul = 0.0;
            var var224: Float = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            if ((var224 < 0.0 ? 0.0 : (var224 > 1.0 ? 1.0 : var224)) >= 1.0) {
                this.owner._level.viewport.shakeS(0.7, 1.0, 0.6);
            }
            var owner9: en.Hero = this.owner;
            if (owner9._team == null) {
                e = null;
            } else {
                var var236: tool.Team;
                var236 = owner9._team;
                e = var236.opponentsIterator.reset(var236);
            }
            while (e.hasNext()) {
                e1 = e.next();
                var var244: Bool;
                if (Std.is(e1, en.inter.Door) && !this.destroyed) {
                    var owner10: en.Hero;
                    owner10 = this.owner;
                    var244 = owner10.life > 0 && !owner10.destroyed;
                } else {
                    var244 = false;
                }
                if (var244 && e1.canBeHit() && super.canHit(e1, null)) {
                    var atkTp: tool.atk.AttackData;
                    atkTp = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    tool.atk.AttackUtils.hit(atkTp, e1);
                }
                var var255: Bool;
                if (!this.destroyed && e1.life > 0 && !e1.destroyed) {
                    var owner11: en.Hero;
                    owner11 = this.owner;
                    var255 = owner11.life > 0 && !owner11.destroyed;
                } else {
                    var255 = false;
                }
                if (var255 && e1.canBeHit()) {
                    var owner12: en.Hero;
                    owner12 = this.owner;
                    var var266: Float;
                    var266 = e1.cy + e1.yr - (owner12.cy + owner12.yr);
                    if ((var266 < 0.0 ? -var266 : var266) < 3.0 && e1.cx >= Math.min(this.currentStart - 1, this.currentEnd - 1)) {
                        var e1Cx: Float;
                        e1Cx = e1.cx;
                        if (Math.max(this.currentEnd + 1, this.currentStart + 1) >= e1Cx) {
                            var atkTpDmgMul2: Float;
                            atkTpDmgMul2 = this.atkTpDmgMul;
                            var var300: Float;
                            var300 = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
                            this.atkTpDmgMul = atkTpDmgMul2 + (var300 < 0.0 ? 0.0 : (var300 > 1.0 ? 1.0 : var300));
                            if (Std.is(e1, en.Mob)) {
                                var var64: en.Mob;
                                var64 = (cast e1 : en.Mob);
                                if (var64._infos == null) {
                                    var64._infos = Data.mob.byId.get(var64.type);
                                }
                                if (var64._infos.genTags & 1 << 2 == 0 && !Std.is(e1, en.mob.AmazonBase)) {
                                    (cast e1 : en.Mob).lockAiS(0.7);
                                    (cast e1 : en.Mob).spr.get_anim().pauseCurrentAnim();
                                }
                                this.mobsToHit.push((cast e1 : en.Mob));
                                this.hitMobEveryF = (this.owner.hasSkin(null, "KatanaZero") ? 0 : 10);
                            }
                            this.owner.setAffectS(5, cast(super.get_curSkillInf().props.duration, Float));
                            anyHit = true;
                        }
                    }
                }
            }
            if (this.owner.dir == 1) {
                var mobsToHit2: Array<en.Mob>;
                mobsToHit2 = cast this.mobsToHit;
                var var73: ((Dynamic, Dynamic) -> Int);
                if (__anon_36210 == null) {
                    var73 = null;
                } else {
                    var73 = __anon_36210;
                }
                mobsToHit2.sort(var73);
            } else {
                var mobsToHit3: Array<en.Mob>;
                mobsToHit3 = cast this.mobsToHit;
                var var341: ((Dynamic, Dynamic) -> Int);
                if (__anon_36212 == null) {
                    var341 = null;
                } else {
                    var341 = __anon_36212;
                }
                mobsToHit3.sort(var341);
            }
            this.katanaChargeF = 0;
        } else {
            var owner13: en.Hero = this.owner;
            if (owner13._team == null) {
                e = null;
            } else {
                var var346: tool.Team;
                var346 = owner13._team;
                e = var346.opponentsIterator.reset(var346);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (super.canHit(e1, null)) {
                    super.playHitSfx(null, null, false, null, null);
                    this.hitFromWeapon(e1);
                    anyHit = true;
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function doAreaEffect(area: tool.Area): Void {
        super.doAreaEffect(area);
        if (this.item.hasAffix("CounterBullet")) {
            this.owner._level.fx.shieldParryStart(this.owner, 4480637, null);
        }
    }

    public override function areaCounterBullet(cBullet: en.Bullet, speedMul: Float = 1.0): Void {
        cBullet.atk.addTag(2);
        super.areaCounterBullet(cBullet, speedMul);
        var var9: Null<Float> = 0.2;
        var var10: Null<Float> = 0.1;
        if (var10 == null) {
            var10 = 0.1;
        }
        if (var9 == null) {
            var9 = 0.35;
        }
        this.owner._level.fx.customMask(9353156, cast(var9, Float), 0.04, cast(var10, Float), cast(var10, Float) * 1.5, null);
        this.owner._level.fx.frontShieldHit(this.owner, 6921449);
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
        var levelAudio: level.LevelAudio = pr.Game.ME.curLevel.lAudio;
        levelAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/hit_crit.wav", hxd.res.Sound) : hxd.res.Sound), 0.8, 1.2 + Math.random() * 0.19999999999999996, null);
    }

    public function tryTeleport(): Void {
        this.currentStart = this.owner.cx;
        var var4: Bool = this.nextIsChargeAtk;
        var range: Int;
        if (var4) {
            var propsRange: Null<Float> = super.get_curSkillInf().props.range;
            var var98: Float = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            range = Std.int(cast(propsRange, Float) * (1.0 + (var98 < 0.0 ? 0.0 : (var98 > 1.0 ? 1.0 : var98)) / 2.0));
        } else {
            range = Std.int(cast(super.get_curSkillInf().props.range, Float));
        }
        var tcx: Int = Std.int(this.owner.cx + range * this.owner.dir);
        var tcy: Int = Std.int(this.owner.cy);
        var txr: Float = this.owner.xr;
        var distMaxOpponents: Float = 0.0;
        var mob: en.Mob = null;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var var120: tool.Team = owner6._team;
            e = var120.opponentsIterator.reset(var120);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var owner2: en.Hero = this.owner;
            var e1Cx: Int = e1.cx;
            var e1Cx2: Float = e1.cx;
            var e1Xr: Float = e1.xr;
            var var125: Float = e1Cx2 + e1.xr;
            var cx2: Int = owner2.cx;
            var cx3: Float = owner2.cx;
            var xr2: Float = owner2.xr;
            var var129: Float = var125 - (cx3 + owner2.xr);
            var distMobX: Float;
            distMobX = (var129 < 0.0 ? -var129 : var129);
            var var29: Bool;
            if (!this.destroyed && Std.is(e1, en.Mob) && e1.life > 0 && !e1.destroyed) {
                var owner3: en.Hero = this.owner;
                var29 = owner3.life > 0 && !owner3.destroyed;
            } else {
                var29 = false;
            }
            var var162: Bool;
            if (var29 && e1.canBeHit()) {
                var owner7: en.Hero = this.owner;
                var29 = false;
                var var37: Bool;
                if (!Std.is(e1, en.inter.Door) && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var37 = false;
                } else {
                    var var35: LevelMap;
                    if (owner7._level == null) {
                        var35 = null;
                    } else {
                        var35 = owner7._level.map;
                    }
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var35.wid && e1Cy >= 0 && e1Cy < var35.hei) {
                        var wid2: Int;
                        wid2 = var35.wid;
                        var37 = var35.collisions[e1Cx3 + e1Cy * var35.wid] & 1 != 0;
                    } else {
                        var37 = true;
                    }
                }
                if (var37) {
                    var e1Cx4: Int;
                    e1Cx4 = e1.cx;
                    var var152: Int;
                    var152 = e1.cx - 1;
                    var e1Cy2: Int;
                    e1Cy2 = e1.cy;
                    var162 = owner7.sightCheckCase(var152, e1.cy, false, null) || owner7.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var cx4: Int;
                    cx4 = owner7.cx;
                    var cx5: Float;
                    cx5 = owner7.cx;
                    var xr3: Float;
                    xr3 = owner7.xr;
                    var var170: Int;
                    var170 = Std.int((cx5 + owner7.xr) * 24.0 / 24.0);
                    var cy2: Int;
                    cy2 = owner7.cy;
                    var cy3: Float;
                    cy3 = owner7.cy;
                    var yr2: Float;
                    yr2 = owner7.yr;
                    var var175: Float;
                    var175 = (cy3 + owner7.yr) * 24.0;
                    var hei2: Float;
                    hei2 = owner7.hei;
                    var var181: Int;
                    var181 = Std.int((var175 - owner7.hei * 0.5) / 24.0);
                    var e1Cx5: Int;
                    e1Cx5 = e1.cx;
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var190: Int;
                    var190 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    var e1Cy4: Float;
                    e1Cy4 = e1.cy;
                    var e1Yr: Float;
                    e1Yr = e1.yr;
                    var var195: Float;
                    var195 = (e1Cy4 + e1.yr) * 24.0;
                    var e1Hei: Float;
                    e1Hei = e1.hei;
                    var var201: Int;
                    var201 = Std.int((var195 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var var202: Int;
                        var202 = var170;
                        var var52: Int;
                        var52 = var181;
                        var var53: Int;
                        var53 = var190;
                        var var54: Int;
                        var54 = var201;
                        var var204: LevelMap;
                        if (owner7._level == null) {
                            var204 = null;
                        } else {
                            var204 = owner7._level.map;
                        }
                        var var40: LevelMap;
                        var var60: Bool;
                        if (var170 >= 0 && var170 < var204.wid && var181 >= 0 && var181 < var204.hei) {
                            var var223: Bool;
                            if (var170 >= 0 && var170 < var204.wid && var181 >= 0 && var181 < var204.hei) {
                                var wid3: Int;
                                wid3 = var204.wid;
                                var223 = var204.collisions[var170 + var181 * var204.wid] & 1 != 0;
                            } else {
                                var223 = true;
                            }
                            if (var223) {
                                var wid5: Int;
                                wid5 = var204.wid;
                                if (var204.collisions[var170 + var181 * var204.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner7._level == null) {
                                            var40 = null;
                                        } else {
                                            var40 = owner7._level.map;
                                        }
                                        if (var170 >= 0 && var170 < var40.wid && var181 >= 0 && var181 < var40.hei) {
                                            if (var40.collisions[var170 + var181 * var40.wid] & 8 != 0) {
                                                if (var170 < 0 || var170 >= var40.wid || var181 + 1 < 0 || var181 + 1 >= var40.hei || var40.collisions[var170 + (var181 + 1) * var40.wid] & 1 != 0) {
                                                    var60 = var170 >= 0 && var170 < var40.wid && var181 - 1 >= 0 && var181 - 1 < var40.hei && var40.collisions[var170 + (var181 - 1) * var40.wid] & 512 != 0;
                                                } else {
                                                    var60 = true;
                                                }
                                            } else {
                                                var60 = false;
                                            }
                                        } else {
                                            var60 = false;
                                        }
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                            } else {
                                var60 = true;
                            }
                        } else {
                            if (false) {
                                if (owner7._level == null) {
                                    var40 = null;
                                } else {
                                    var40 = owner7._level.map;
                                }
                                if (var170 >= 0 && var170 < var40.wid && var181 >= 0 && var181 < var40.hei) {
                                    if (var40.collisions[var170 + var181 * var40.wid] & 8 != 0) {
                                        if (var170 < 0 || var170 >= var40.wid || var181 + 1 < 0 || var181 + 1 >= var40.hei || var40.collisions[var170 + (var181 + 1) * var40.wid] & 1 != 0) {
                                            var60 = var170 >= 0 && var170 < var40.wid && var181 - 1 >= 0 && var181 - 1 < var40.hei && var40.collisions[var170 + (var181 - 1) * var40.wid] & 512 != 0;
                                        } else {
                                            var60 = true;
                                        }
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = false;
                                }
                            } else {
                                var60 = false;
                            }
                        }
                        var var63: Bool;
                        if (!var60) {
                            var var290: LevelMap;
                            if (owner7._level == null) {
                                var290 = null;
                            } else {
                                var290 = owner7._level.map;
                            }
                            var var292: Int;
                            var292 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var290.wid;
                            var var295: Int;
                            var295 = var170 + var181 * var290.wid;
                            if (var295 >= var290.fastSpots.length) {
                                var63 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var290.fastSpots;
                                var var64: SpotFlags;
                                var64 = var290.fastSpots[var295];
                                if (var64 != null) {
                                    var var300: Int;
                                    if (var292 > 31) {
                                        var300 = var64.high;
                                    } else {
                                        var300 = var64.low;
                                    }
                                    var63 = var300 & 1 << var292 != 0;
                                } else {
                                    var63 = false;
                                }
                            }
                        } else {
                            var63 = true;
                        }
                        var var416: Bool;
                        if (var63) {
                            var var306: LevelMap;
                            if (owner7._level == null) {
                                var306 = null;
                            } else {
                                var306 = owner7._level.map;
                            }
                            var var58: LevelMap;
                            var var67: Bool;
                            if (var190 >= 0 && var190 < var306.wid && var201 >= 0 && var201 < var306.hei) {
                                var var328: Bool;
                                if (var190 >= 0 && var190 < var306.wid && var201 >= 0 && var201 < var306.hei) {
                                    var wid7: Int;
                                    wid7 = var306.wid;
                                    var328 = var306.collisions[var190 + var201 * var306.wid] & 1 != 0;
                                } else {
                                    var328 = true;
                                }
                                if (var328) {
                                    var wid8: Int;
                                    wid8 = var306.wid;
                                    if (var306.collisions[var190 + var201 * var306.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var58 = null;
                                            } else {
                                                var58 = owner7._level.map;
                                            }
                                            if (var190 >= 0 && var190 < var58.wid && var201 >= 0 && var201 < var58.hei) {
                                                if (var58.collisions[var190 + var201 * var58.wid] & 8 != 0) {
                                                    if (var190 < 0 || var190 >= var58.wid || var201 + 1 < 0 || var201 + 1 >= var58.hei || var58.collisions[var190 + (var201 + 1) * var58.wid] & 1 != 0) {
                                                        var67 = var190 >= 0 && var190 < var58.wid && var201 - 1 >= 0 && var201 - 1 < var58.hei && var58.collisions[var190 + (var201 - 1) * var58.wid] & 512 != 0;
                                                    } else {
                                                        var67 = true;
                                                    }
                                                } else {
                                                    var67 = false;
                                                }
                                            } else {
                                                var67 = false;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                } else {
                                    var67 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner7._level == null) {
                                        var58 = null;
                                    } else {
                                        var58 = owner7._level.map;
                                    }
                                    if (var190 >= 0 && var190 < var58.wid && var201 >= 0 && var201 < var58.hei) {
                                        if (var58.collisions[var190 + var201 * var58.wid] & 8 != 0) {
                                            if (var190 < 0 || var190 >= var58.wid || var201 + 1 < 0 || var201 + 1 >= var58.hei || var58.collisions[var190 + (var201 + 1) * var58.wid] & 1 != 0) {
                                                var67 = var190 >= 0 && var190 < var58.wid && var201 - 1 >= 0 && var201 - 1 < var58.hei && var58.collisions[var190 + (var201 - 1) * var58.wid] & 512 != 0;
                                            } else {
                                                var67 = true;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = false;
                                    }
                                } else {
                                    var67 = false;
                                }
                            }
                            var var68: Bool;
                            if (!var67) {
                                var var397: LevelMap;
                                if (owner7._level == null) {
                                    var397 = null;
                                } else {
                                    var397 = owner7._level.map;
                                }
                                var var399: Int;
                                var399 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var397.wid;
                                var var402: Int;
                                var402 = var190 + var201 * var397.wid;
                                if (var402 >= var397.fastSpots.length) {
                                    var68 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var397.fastSpots;
                                    var var407: SpotFlags;
                                    var407 = var397.fastSpots[var402];
                                    if (var407 != null) {
                                        var var411: Int;
                                        if (var399 > 31) {
                                            var411 = var407.high;
                                        } else {
                                            var411 = var407.low;
                                        }
                                        var68 = var411 & 1 << var399 != 0;
                                    } else {
                                        var68 = false;
                                    }
                                }
                            } else {
                                var68 = true;
                            }
                            var416 = !var68;
                        } else {
                            var416 = true;
                        }
                        if (var416) {
                            var162 = false;
                        } else {
                            var var419: Int;
                            var419 = var201 - var181;
                            var var420: Int;
                            var420 = var190 - var170;
                            var var422: Int;
                            var422 = (var419 < 0 ? -var419 : var419);
                            var var424: Int;
                            var424 = (var420 < 0 ? -var420 : var420);
                            var var425: Bool;
                            var425 = var422 > var424;
                            if (var422 > var424) {
                                var202 = var181;
                                var52 = var170;
                                var53 = var201;
                                var54 = var190;
                            }
                            if (var53 < var202) {
                                var var426: Int;
                                var426 = var202;
                                var202 = var53;
                                var53 = var426;
                                var var427: Int;
                                var427 = var52;
                                var52 = var54;
                                var54 = var427;
                            }
                            var var428: Int;
                            var428 = var53 - var202;
                            var var429: Int;
                            var429 = var54 - var52;
                            var var431: Int;
                            var431 = Math.floor((var54 - var52 < 0 ? -var429 : var429));
                            var var435: Int;
                            var435 = Math.floor(var428 / 2.0);
                            var var72: Int;
                            var72 = var52;
                            var var73: Int;
                            var73 = (var52 < var54 ? 1 : -1);
                            var var436: Bool;
                            var436 = true;
                            if (var425) {
                                var var75: Int;
                                var75 = var53 + 1;
                                for (var437 in var202...var75) {
                                    var var439: LevelMap;
                                    if (owner7._level == null) {
                                        var439 = null;
                                    } else {
                                        var439 = owner7._level.map;
                                    }
                                    var var472: LevelMap;
                                    var var81: Bool;
                                    if (var72 >= 0 && var72 < var439.wid && var437 >= 0 && var437 < var439.hei) {
                                        var var458: Bool;
                                        if (var72 >= 0 && var72 < var439.wid && var437 >= 0 && var437 < var439.hei) {
                                            var wid4: Int;
                                            wid4 = var439.wid;
                                            var458 = var439.collisions[var72 + var437 * var439.wid] & 1 != 0;
                                        } else {
                                            var458 = true;
                                        }
                                        if (var458) {
                                            var wid10: Int;
                                            wid10 = var439.wid;
                                            if (var439.collisions[var72 + var437 * var439.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner7._level == null) {
                                                        var472 = null;
                                                    } else {
                                                        var472 = owner7._level.map;
                                                    }
                                                    if (var72 >= 0 && var72 < var472.wid && var437 >= 0 && var437 < var472.hei) {
                                                        if (var472.collisions[var72 + var437 * var472.wid] & 8 != 0) {
                                                            if (var72 < 0 || var72 >= var472.wid || var437 + 1 < 0 || var437 + 1 >= var472.hei || var472.collisions[var72 + (var437 + 1) * var472.wid] & 1 != 0) {
                                                                var81 = var72 >= 0 && var72 < var472.wid && var437 - 1 >= 0 && var437 - 1 < var472.hei && var472.collisions[var72 + (var437 - 1) * var472.wid] & 512 != 0;
                                                            } else {
                                                                var81 = true;
                                                            }
                                                        } else {
                                                            var81 = false;
                                                        }
                                                    } else {
                                                        var81 = false;
                                                    }
                                                } else {
                                                    var81 = false;
                                                }
                                            } else {
                                                var81 = true;
                                            }
                                        } else {
                                            var81 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var472 = null;
                                            } else {
                                                var472 = owner7._level.map;
                                            }
                                            if (var72 >= 0 && var72 < var472.wid && var437 >= 0 && var437 < var472.hei) {
                                                if (var472.collisions[var72 + var437 * var472.wid] & 8 != 0) {
                                                    if (var72 < 0 || var72 >= var472.wid || var437 + 1 < 0 || var437 + 1 >= var472.hei || var472.collisions[var72 + (var437 + 1) * var472.wid] & 1 != 0) {
                                                        var81 = var72 >= 0 && var72 < var472.wid && var437 - 1 >= 0 && var437 - 1 < var472.hei && var472.collisions[var72 + (var437 - 1) * var472.wid] & 512 != 0;
                                                    } else {
                                                        var81 = true;
                                                    }
                                                } else {
                                                    var81 = false;
                                                }
                                            } else {
                                                var81 = false;
                                            }
                                        } else {
                                            var81 = false;
                                        }
                                    }
                                    var var83: Bool;
                                    if (!var81) {
                                        var var526: LevelMap;
                                        if (owner7._level == null) {
                                            var526 = null;
                                        } else {
                                            var526 = owner7._level.map;
                                        }
                                        var var528: Int;
                                        var528 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var526.wid;
                                        var var531: Int;
                                        var531 = var72 + var437 * var526.wid;
                                        if (var531 >= var526.fastSpots.length) {
                                            var83 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var526.fastSpots;
                                            var var536: SpotFlags;
                                            var536 = var526.fastSpots[var531];
                                            if (var536 != null) {
                                                var var540: Int;
                                                if (var528 > 31) {
                                                    var540 = var536.high;
                                                } else {
                                                    var540 = var536.low;
                                                }
                                                var83 = var540 & 1 << var528 != 0;
                                            } else {
                                                var83 = false;
                                            }
                                        }
                                    } else {
                                        var83 = true;
                                    }
                                    if (!var83) {
                                        var436 = false;
                                        break;
                                    }
                                    var var546: Int;
                                    var546 = var435 - var431;
                                    var435 = var546;
                                    if (var546 < 0) {
                                        var72 += var73;
                                        var435 += var428;
                                    }
                                }
                            } else {
                                var var552: Int;
                                var552 = var53 + 1;
                                for (var553 in var202...var552) {
                                    var var555: LevelMap;
                                    if (owner7._level == null) {
                                        var555 = null;
                                    } else {
                                        var555 = owner7._level.map;
                                    }
                                    var var591: LevelMap;
                                    var var646: Bool;
                                    if (var553 >= 0 && var553 < var555.wid && var72 >= 0 && var72 < var555.hei) {
                                        var var577: Bool;
                                        if (var553 >= 0 && var553 < var555.wid && var72 >= 0 && var72 < var555.hei) {
                                            var wid12: Int;
                                            wid12 = var555.wid;
                                            var577 = var555.collisions[var553 + var72 * var555.wid] & 1 != 0;
                                        } else {
                                            var577 = true;
                                        }
                                        if (var577) {
                                            var wid13: Int;
                                            wid13 = var555.wid;
                                            if (var555.collisions[var553 + var72 * var555.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner7._level == null) {
                                                        var591 = null;
                                                    } else {
                                                        var591 = owner7._level.map;
                                                    }
                                                    if (var553 >= 0 && var553 < var591.wid && var72 >= 0 && var72 < var591.hei) {
                                                        if (var591.collisions[var553 + var72 * var591.wid] & 8 != 0) {
                                                            if (var553 < 0 || var553 >= var591.wid || var72 + 1 < 0 || var72 + 1 >= var591.hei || var591.collisions[var553 + (var72 + 1) * var591.wid] & 1 != 0) {
                                                                var646 = var553 >= 0 && var553 < var591.wid && var72 - 1 >= 0 && var72 - 1 < var591.hei && var591.collisions[var553 + (var72 - 1) * var591.wid] & 512 != 0;
                                                            } else {
                                                                var646 = true;
                                                            }
                                                        } else {
                                                            var646 = false;
                                                        }
                                                    } else {
                                                        var646 = false;
                                                    }
                                                } else {
                                                    var646 = false;
                                                }
                                            } else {
                                                var646 = true;
                                            }
                                        } else {
                                            var646 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var591 = null;
                                            } else {
                                                var591 = owner7._level.map;
                                            }
                                            if (var553 >= 0 && var553 < var591.wid && var72 >= 0 && var72 < var591.hei) {
                                                if (var591.collisions[var553 + var72 * var591.wid] & 8 != 0) {
                                                    if (var553 < 0 || var553 >= var591.wid || var72 + 1 < 0 || var72 + 1 >= var591.hei || var591.collisions[var553 + (var72 + 1) * var591.wid] & 1 != 0) {
                                                        var646 = var553 >= 0 && var553 < var591.wid && var72 - 1 >= 0 && var72 - 1 < var591.hei && var591.collisions[var553 + (var72 - 1) * var591.wid] & 512 != 0;
                                                    } else {
                                                        var646 = true;
                                                    }
                                                } else {
                                                    var646 = false;
                                                }
                                            } else {
                                                var646 = false;
                                            }
                                        } else {
                                            var646 = false;
                                        }
                                    }
                                    var var656: Bool;
                                    if (!var646) {
                                        var var648: LevelMap;
                                        if (owner7._level == null) {
                                            var648 = null;
                                        } else {
                                            var648 = owner7._level.map;
                                        }
                                        var var650: Int;
                                        var650 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var648.wid;
                                        var var653: Int;
                                        var653 = var553 + var72 * var648.wid;
                                        if (var653 >= var648.fastSpots.length) {
                                            var656 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var648.fastSpots;
                                            var var659: SpotFlags;
                                            var659 = var648.fastSpots[var653];
                                            if (var659 != null) {
                                                var var663: Int;
                                                if (var650 > 31) {
                                                    var663 = var659.high;
                                                } else {
                                                    var663 = var659.low;
                                                }
                                                var656 = var663 & 1 << var650 != 0;
                                            } else {
                                                var656 = false;
                                            }
                                        }
                                    } else {
                                        var656 = true;
                                    }
                                    if (!var656) {
                                        var436 = false;
                                        break;
                                    }
                                    var var669: Int;
                                    var669 = var435 - var431;
                                    var435 = var669;
                                    if (var669 < 0) {
                                        var72 += var73;
                                        var435 += var428;
                                    }
                                }
                            }
                            var162 = var436;
                        }
                    } else {
                        var var673: Int;
                        var673 = var170;
                        var var674: Int;
                        var674 = var181;
                        var var675: Int;
                        var675 = var190;
                        var var676: Int;
                        var676 = var201;
                        var var84: ((Int, Int) -> Bool);
                        if (false) {
                            var84 = owner7.isPositionEmptyWithoutOneWay;
                        } else {
                            var84 = owner7.isPositionEmpty;
                        }
                        if (var84(var170, var181) && var84(var190, var201)) {
                            var var680: Int;
                            var680 = var201 - var181;
                            var var681: Int;
                            var681 = var190 - var170;
                            var var683: Int;
                            var683 = (var680 < 0 ? -var680 : var680);
                            var var685: Int;
                            var685 = (var681 < 0 ? -var681 : var681);
                            var var686: Bool;
                            var686 = var683 > var685;
                            if (var683 > var685) {
                                var673 = var181;
                                var674 = var170;
                                var675 = var201;
                                var676 = var190;
                            }
                            if (var675 < var673) {
                                var var687: Int;
                                var687 = var673;
                                var673 = var675;
                                var675 = var687;
                                var var688: Int;
                                var688 = var674;
                                var674 = var676;
                                var676 = var688;
                            }
                            var var689: Int;
                            var689 = var675 - var673;
                            var var690: Int;
                            var690 = var676 - var674;
                            var var694: Int;
                            var694 = Math.floor((var676 - var674 < 0 ? -var690 : var690));
                            var var698: Int;
                            var698 = Math.floor(var689 / 2.0);
                            var var699: Int;
                            var699 = var674;
                            var var700: Int;
                            var700 = (var674 < var676 ? 1 : -1);
                            var var701: Bool;
                            var701 = true;
                            if (var686) {
                                var var704: Int;
                                var704 = var675 + 1;
                                for (var705 in var673...var704) {
                                    if (!var84(var699, var705)) {
                                        var701 = false;
                                        break;
                                    }
                                    var var708: Int;
                                    var708 = var698 - var694;
                                    var698 = var708;
                                    if (var708 < 0) {
                                        var699 += var700;
                                        var698 += var689;
                                    }
                                }
                            } else {
                                var var714: Int;
                                var714 = var675 + 1;
                                for (var715 in var673...var714) {
                                    if (!var84(var715, var699)) {
                                        var701 = false;
                                        break;
                                    }
                                    var var718: Int;
                                    var718 = var698 - var694;
                                    var698 = var718;
                                    if (var718 < 0) {
                                        var699 += var700;
                                        var698 += var689;
                                    }
                                }
                            }
                            var162 = var701;
                        } else {
                            var162 = false;
                        }
                    }
                }
            } else {
                var29 = false;
                var162 = false;
            }
            if (var162 && distMobX < range && distMaxOpponents < distMobX) {
                distMaxOpponents = distMobX + 2.0;
            }
        }
        if (distMaxOpponents != 0.0) {
            range = Std.int(distMaxOpponents);
        }
        var lastPosCx: Int = this.owner.cx;
        for (i in 0...range) {
            var owner8: en.Hero;
            owner8 = this.owner;
            var ownerCx: Int;
            ownerCx = this.owner.cx;
            var owner9: en.Hero;
            owner9 = this.owner;
            var var736: Float;
            var736 = ownerCx + i * this.owner.dir;
            var posCx: Int;
            posCx = Std.int(var736);
            var owner10: en.Hero;
            owner10 = this.owner;
            var map2: LevelMap;
            map2 = this.owner._level.map;
            if (posCx >= 0 && posCx < map2.wid && tcy >= 0 && tcy < map2.hei) {
                var wid15: Int;
                wid15 = map2.wid;
                var4 = map2.collisions[posCx + tcy * map2.wid] & 1 != 0;
            } else {
                var4 = true;
            }
            if (var4) {
                var owner11: en.Hero;
                owner11 = this.owner;
                var map3: LevelMap;
                map3 = this.owner._level.map;
                var var760: Int;
                var760 = tcy - 1;
                if (posCx >= 0 && posCx < map3.wid && tcy - 1 >= 0 && tcy - 1 < map3.hei) {
                    var wid16: Int;
                    wid16 = map3.wid;
                    var4 = map3.collisions[posCx + var760 * map3.wid] & 1 != 0;
                } else {
                    var4 = true;
                }
                if (var4) {
                    break;
                }
                tcy--;
            }
            lastPosCx = posCx;
        }
        this.currentEnd = lastPosCx;
        this.owner.dy = 0.0;
        this.owner.bdy = 0.0;
        if (this.switcher == -1) {
            this.switcher = 1;
        } else {
            this.switcher = -1;
        }
        var randY: Int = Std.random(8);
        var owner12: en.Hero = this.owner;
        var owner13: en.Hero = this.owner;
        this.owner._level.fx.entityTeleport((owner12.cx + owner12.xr) * 24.0, (owner13.cy + owner13.yr) * 24.0 - owner13.hei * 0.5, (lastPosCx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), false, false);
        var owner14: en.Hero = this.owner;
        var owner4: en.Hero = this.owner;
        this.owner._level.fx.katanaLine((owner14.cx + owner14.xr) * 24.0, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 + randY * this.switcher, (lastPosCx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5 - randY * this.switcher, 16761905, 7020459, null, null);
        var owner15: en.Hero = this.owner;
        var owner5: en.Hero = this.owner;
        this.owner._level.fx.katanaLine((owner15.cx + owner15.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5 + randY * this.switcher, (lastPosCx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5 - randY * this.switcher, 16777215, 16777215, true, null);
        if (!this.owner.safeTpTo(lastPosCx, tcy, txr, 1.0, true)) {
            return;
        }
    }

    public function isWeaponButtonDown(): Bool {
        return this.owner.weaponsManager.hasButtonDownForWeapon(this);
    }

    public override function interrupt(): Void {
        if (this.nextIsChargeAtk) {
            this.dynamicChargeExecute();
        }
        super.interrupt();
    }

    public function dynamicChargeExecute(): Void {
        if (this.nextIsChargeAtk) {
            this.owner.lockControlFromSkill(super.get_curSkillInf().lockCtrlAfter);
            var cd2: Pkg_libs_Cooldown = super.get_curSkill().cd;
            var cd3: Pkg_libs_Cooldown = super.get_curSkill().cd;
            cd2._setCd(524288000, super.get_curSkillInf().hitFrame / 30.0 * cd3.baseFps, null);
            var var66: CdInst = super.get_curSkill().cd._getCdObject(524288000);
            if (var66 == null) {
                throw 'cannot bind onComplete(${524288000}): cooldown ${524288000} isn\'t running';
            }
            var onExecute2: (Void -> Bool) = this.onExecute;
            var var82: (Void -> Void);
            var82 = onExecute2;
            var66.cb = var82;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!super.isCharging() && this.isWeaponButtonDown() && !this.owner.isChargingSkill() && super.get_cycle() != 0) {
            this.nextIsChargeAtk = true;
            super.set_cycle(3);
        }
        if (!super.isCharging() && !this.isWeaponButtonDown() && !this.owner.isChargingSkill() && super.get_cycle() == 3) {
            super.cancelChain();
            this.nextIsChargeAtk = false;
            super.set_cycle(0);
        }
        if (this.nextIsChargeAtk && super.isCharging()) {
            if (super.isCharging()) {
                this.katanaChargeF++;
            }
            var var6: Float = this.katanaChargeF / 30.0 / cast(super.get_curSkillInf().props.threshold, Float);
            if ((var6 < 0.0 ? 0.0 : (var6 > 1.0 ? 1.0 : var6)) >= 1.0) {
                this.onExecute();
                this.katanaChargeF = 0;
                super.cancelChain();
                this.owner.spr.get_anim().play("AtkKatanaA", null, null).stopOnLastFrame();
            }
        }
        var mobsToHitLength: Int = this.mobsToHit.length;
        if (mobsToHitLength > 0) {
            if (this.owner.hasSkin(null, "KatanaZero")) {
                for (m in this.mobsToHit) {
                    this.playHitFx(m);
                    this.tryHitDash(m);
                }
                this.mobsToHit = ([] : Array<en.Mob>);
            } else {
                this.hitMobEveryF--;
                if (this.hitMobEveryF == 2) {
                    this.playHitFx(this.mobsToHit[0]);
                }
                if (this.hitMobEveryF <= 0) {
                    this.hitMobEveryF = 3;
                    this.tryHitDash(this.mobsToHit[0], true);
                    this.mobsToHit.splice(0, 1);
                }
            }
        }
        if (this.owner.cd.fastCheck.exists(1038090240)) {
            this.owner.setAffectS(4, 0.1);
            tool.OnionSkin.fromEntity(this.owner, null, 12851455, cast 1, 0.3, false);
            this.owner._level.fx.tailLine(this.owner, 12851455, 0.6, 2.5, null);
        }
    }

    public function playHitFx(m: en.Mob): Void {
        var offset: Array<Int> = [0, -20];
        var p: HSprite = this.owner._level.fx.playWeaponFx(m, "fxBeheadedKatanaSlash", 1.0, offset, null, null);
        var var16: Float = Math.PI;
        var var28: Float = Math.random() * var16;
        p.posChanged = true;
        p.rotation = var28;
    }

    public function tryHitDash(m: en.Mob, slowMo: Bool = false): Void {
        var atkTp: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, this.wInfos.strikeChain[3]);
        atkTp.dmgMultiplier += this.atkTpDmgMul;
        atkTp.setTag(2, true);
        tool.atk.AttackUtils.hit(atkTp, m);
        if (atkTp.isSuccess()) {
            super.playHitSfx(null, null, false, null, null);
            if (m.life <= 0 || m.destroyed) {
                this.addDashKillWithoutHit();
                if (slowMo) {
                    Boot.ME.slowMo(0.25, 0.2, false, null);
                }
            }
            var owner2: en.Hero = this.owner;
            var var43: Float;
            if (m == null) {
                var43 = 99999.0;
            } else {
                var var44: Float;
                if (m == null) {
                    var44 = 99999.0;
                } else {
                    var var51: Float;
                    var51 = owner2.cx + owner2.xr - (m.cx + m.xr);
                    var var64: Float;
                    var64 = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (m.cy + m.yr - 0.020833333333333332 * m.hei);
                    var44 = var51 * var51 + var64 * var64;
                }
                var43 = Math.sqrt(var44);
            }
            if (var43 >= super.get_curSkillInf().area.width * 0.5) {
                m.bump(-this.owner.dir * 0.2, -0.1, null);
            }
        }
    }

    public function addDashKillWithoutHit(): Void {
        this.dashKillWithoutHitCount++;
        var dashKillWithoutHitCount2: Float = this.dashKillWithoutHitCount;
        var value02: Float = cast((cast Data.truelle.byId.get("KatanaKillWithoutHit") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float);
        if (dashKillWithoutHitCount2 >= value02 && !this.owner._level.game.user.itemMeta.hasRevealedItem("KatanaZero") && !this.owner._level.game.hero.hasBlueprint("KatanaZero")) {
            this.owner._level.game.user.itemMeta.unlockItem("KatanaZero");
            this.owner._level.game.log.blueprint("KatanaZero", "Enigma", true, false);
            this.owner._level.viewport.shakeS(0.4, 0.4, 0.4);
            var owner4: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.dust((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 16777215);
            var var27: Null<Float> = 0.3;
            var var28: Null<Float> = cast 1;
            if (var28 == null) {
                var28 = 0.1;
            }
            if (var27 == null) {
                var27 = 0.35;
            }
            this.owner._level.fx.customMask(16777215, cast(var27, Float), 0.04, cast(var28, Float), cast(var28, Float) * 1.5, null);
            var owner5: en.Hero = this.owner;
            var owner3: en.Hero = this.owner;
            var fx2: Fx = this.owner._level.fx;
            var var117: Float = (owner5.cx + owner5.xr) * 24.0 + -this.owner.dir * 10 * 24;
            var var127: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5;
            var ownerDir: Int = this.owner.dir;
            var var132: Float;
            if (this.owner.dir == 1) {
                var132 = 0.0;
            } else {
                var132 = Math.PI;
            }
            fx2.katanaZeroHitLine(var117, var127, ownerDir, var132);
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        this.dashKillWithoutHitCount = 0;
    }

    public function cancelDashCharge(): Void {
        this.interrupt();
        this.nextIsChargeAtk = false;
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
        this.mobsToHit = ([] : Array<en.Mob>);
    }

    public static function __anon_36207(ratio: Float): Void {
    }

    public static function __anon_36210(a: en.Mob, b: en.Mob): Int {
        var var2: Float;
        if (a.spr != null) {
            var2 = a.spr.x;
        } else {
            var2 = (a.cx + a.xr) * 24.0;
        }
        var var13: Float;
        if (b.spr != null) {
            var13 = b.spr.x;
        } else {
            var13 = (b.cx + b.xr) * 24.0;
        }
        if (var2 < var13) {
            return -1;
        }
        var var21: Float;
        if (a.spr != null) {
            var21 = a.spr.x;
        } else {
            var21 = (a.cx + a.xr) * 24.0;
        }
        var var29: Float;
        if (b.spr != null) {
            var29 = b.spr.x;
        } else {
            var29 = (b.cx + b.xr) * 24.0;
        }
        return (var29 < var21 ? 1 : 0);
    }

    public static function __anon_36212(a: en.Mob, b: en.Mob): Int {
        var var2: Float;
        if (a.spr != null) {
            var2 = a.spr.x;
        } else {
            var2 = (a.cx + a.xr) * 24.0;
        }
        var var13: Float;
        if (b.spr != null) {
            var13 = b.spr.x;
        } else {
            var13 = (b.cx + b.xr) * 24.0;
        }
        if (var13 < var2) {
            return -1;
        }
        var var21: Float;
        if (a.spr != null) {
            var21 = a.spr.x;
        } else {
            var21 = (a.cx + a.xr) * 24.0;
        }
        var var29: Float;
        if (b.spr != null) {
            var29 = b.spr.x;
        } else {
            var29 = (b.cx + b.xr) * 24.0;
        }
        return (var21 < var29 ? 1 : 0);
    }
}
