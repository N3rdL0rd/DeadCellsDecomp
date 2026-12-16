// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class BackShield extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.BackShield {
        var e: en.mob.BackShield = new en.mob.BackShield(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [7178, 32068, 38538];
    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "BackShield", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        this.baseWeight = 10.0;
        super.setAffectS(97, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.BackShield);

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/goat.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/goat_n.png", hxd.res.Image) : hxd.res.Image)));
        var spr2: HSprite = this.spr;
        var var41: Float = 0.9 + Math.random() * 0.09999999999999998;
        spr2.posChanged = true;
        spr2.scaleX = var41;
        spr2.posChanged = true;
        spr2.scaleY = var41;
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("defend", 4, null, function(): Bool {
        if (this.cd.fastCheck.exists(2134900736)) {
            return !this.hasSkillCharging();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fall", 3, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("land", 2, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var21: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                arg0Cx = this.cx;
                var28 = this.cy + 1;
                if (arg0Cx < 0 || arg0Cx >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[arg0Cx + var28 * var26.wid] & 1 != 0) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var53 = this.cx;
                            var54 = this.cy;
                            var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var53 = this.cx;
                        var54 = this.cy;
                        var18 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            var arg0Dx: Float = this.dx;
            var21 = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            var21 = false;
        }
        if (var21 && !this.isUnconscious() && !this.moveBlocked()) {
            return !this.aiLocked();
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var var101_src = ["land"];
        var var30: Array<String> = ["idle", "walk"];
        for (var101 in var101_src) {
            for (var104 in var30) {
                anim.registerTransition(var101, var104, "rise", 1.0, false, null);
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(6.0, 2.5, null, null, null);
        atk.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play("atkLoad", null, null).loop(null);
};
        atk.dynOnExecute = function(_arg: Float) {
        var var74: Float;
        var var78: Float;
        var var80: Int;
        var pf: Platform;
        var var88: Float;
        this.spr.get_anim().play("atk", null, null);
        var d: Int = this.dir * 3;
        this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + d * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16742656);
        var var58: Float = this.dir * 0.33;
        if (this.life > 0 && !this.destroyed) {
            var var62: Int = (var58 > 0.0 ? 1 : -1);
            var var72: Float = 0.5 + (this.dx + this.bdx + (var58 < 0.0 ? -var58 : var58)) * 5.0;
            if (this.get_pf() == null) {
                var74 = 0.0;
            } else {
                var78 = this.cx + this.xr;
                if (var62 == -1) {
                    var80 = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    var80 = pf.left + pf.wid - 1 + 1;
                }
                var88 = var78 - var80;
                var74 = (var88 < 0.0 ? -var88 : var88);
            }
            if (var72 < var74) {
                this.bump(var58, 0.0, true);
            }
        }
    };
        atk.dynOnTouchEntity = function(this_: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("cc2");
        atk = super.createOldMobSkill(inf1);
        atk.dynOnChargeStart = function(): Void {
            this.spr.get_anim().play("atkLoad", null, null).loop(null);
        };
        atk.dynOnExecute = function(_arg: Float) {
        this.spr.get_anim().play("atk", null, null);
        var d: Int = this.dir * 3;
        this._level.fx.entityHorizontalTeleport(this, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.cx + this.xr) * 24.0 + d * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16711680);
        this.setPosCase(this.cx + d, this.cy, null, null);
    };
        atk.dynOnTouchEntity = function(inf: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
        };
    }

    public override function setDirDelayed(d: Int): Bool {
        if (this.cd.fastCheck.exists(2134900736) && d != this.dir) {
            return false;
        }
        return super.setDirDelayed(d);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var var12: Bool;
        var var46: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var111: Null<Float>;
        var cd3: tool.Cooldown;
        var var142: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            var cd2: tool.Cooldown = this.cd;
            var var43: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(515899392)) {
                var12 = true;
            } else {
                var46 = Math.ffloor(var43 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(515899392);
                if (get2 == null || !(var46 < get2.frames) || !false) {
                    if (var46 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var46;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(515899392, var46);
                            cd2.fastCheck.set(515899392, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, 16777215, null);
            }
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.6 + Math.random() * 0.20000000000000007, null, null);
            if (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                var111 = 0.1;
                if (var111 == null) {
                    var111 = 0.35;
                }
                this._level.fx.customMask(2142719, cast(var111, Float), 0.04, 0.1, 0.15000000000000002, null);
                a.source.bump(-a.source.dir * 0.1, -0.3, null);
                a.source.setAffectS(8, 0.5);
            }
            if (!this.elite) {
                this.move.stop();
                if (this.delayedVolte != null) {
                    super.onDelayedVolteCancel();
                    this.delayedVolte = null;
                }
                cd3 = this.cd;
                var142 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(2134900736);
                if (get3 == null || !(var142 < get3.frames) || !false) {
                    if (var142 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var142;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(2134900736, var142);
                            cd3.fastCheck.set(2134900736, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                super.lockAiS(0.3);
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (!super.isFacing(e)) {
            this.ccRepel(e);
        } else {
            super.contactAttack(e);
        }
    }

    public function ccRepel(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        e.removeAllAffects(3);
        e.cancelVelocities();
        e.bump(-e.dir * 0.3, 0.0, null);
        var cd2: tool.Cooldown = this.cd;
        var var26: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(591396864);
        if (get2 == null || !(var26 < get2.frames) || !false) {
            if (var26 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var26;
                } else {
                    cdInst = new tool.Cooldown.CdInst(591396864, var26);
                    cd2.fastCheck.set(591396864, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        var var3: LevelMap;
        var var47: LevelMap;
        var cx2: Int;
        var var49: Int;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var72: LevelMap;
        var var74: Int;
        var var75: Int;
        var var97: Float;
        var minDist: Int;
        var aTarget3: Entity;
        var var101: Int;
        var var115: Float;
        var var119: Float;
        var var122: Int;
        var pf: Platform;
        var var130: Float;
        var d: Int;
        var cd2: tool.Cooldown;
        var var134: Float;
        var var35: Bool;
        var var141: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var157: Bool;
        var mvWalk: tool.mv.MobWalk;
        var aTarget2: Entity;
        var var160: Int;
        var move2: tool.AutoMove;
        var pf2: Platform;
        var aTarget4: Entity;
        var var41: Null<Int>;
        var var185: Int;
        var var201: Int;
        var pf3: Platform;
        var aTarget5: Entity;
        var var213: Float;
        var var223: Float;
        var var237: Float;
        if (this._level != null) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (var3 != null) {
                if (this._level == null) {
                    var47 = null;
                } else {
                    var47 = this._level.map;
                }
                cx2 = this.cx;
                var49 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var47.wid || var49 < 0 || var49 >= var47.hei || var47.collisions[cx2 + var49 * var47.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var72 = null;
                            } else {
                                var72 = this._level.map;
                            }
                            var74 = this.cx;
                            var75 = this.cy;
                            var19 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var72 = null;
                        } else {
                            var72 = this._level.map;
                        }
                        var74 = this.cx;
                        var75 = this.cy;
                        var19 = var74 >= 0 && var74 < var72.wid && var75 >= 0 && var75 < var72.hei && var72.collisions[var74 + var75 * var72.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (!var19) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (super.lookAtDelayed(this.aTarget)) {
                if (super.get_pf() != this.aTarget.get_pf()) {
                    var97 = this.cx - this.aTarget.cx;
                    if ((var97 < 0.0 ? -var97 : var97) <= 1.0) {
                        this.move.stop();
                    } else {
                        minDist = 3;
                        aTarget3 = this.aTarget;
                        if (aTarget3 == null) {
                            var101 = this.dir;
                        } else {
                            var101 = ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                        }
                        if (super.get_pf() == null) {
                            var115 = 0.0;
                        } else {
                            var119 = this.cx + this.xr;
                            if (var101 == -1) {
                                var122 = super.get_pf().left;
                            } else {
                                pf = super.get_pf();
                                var122 = pf.left + pf.wid - 1 + 1;
                            }
                            var130 = var119 - var122;
                            var115 = (var130 < 0.0 ? -var130 : var130);
                        }
                        d = Std.int(var115);
                        if (d < minDist) {
                            cd2 = this.cd;
                            var134 = 1.2 * this.cd.baseFps;
                            if (cd2.fastCheck.exists(2136997888)) {
                                var35 = true;
                            } else {
                                var141 = Math.ffloor(var134 * 1000.0) / 1000.0;
                                get2 = cd2.fastCheck.get(2136997888);
                                if (get2 == null || !(var141 < get2.frames) || !false) {
                                    if (var141 <= 0.0 && get2 != null) {
                                        if (get2 != null) {
                                            cd2.cdList.remove(get2);
                                            get2.frames = 0.0;
                                            cd2.fastCheck.remove(get2.k);
                                        }
                                    } else {
                                        if (get2 != null) {
                                            get2.frames = var141;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(2136997888, var141);
                                            cd2.fastCheck.set(2136997888, cdInst);
                                            cd2.cdList.push(cdInst);
                                        }
                                    }
                                }
                                var35 = false;
                            }
                            var157 = !var35;
                        } else {
                            var157 = false;
                        }
                        if (var157 && !super.hasSkillCharging()) {
                            mvWalk = super.get_mvWalk();
                            aTarget2 = this.aTarget;
                            if (aTarget2 == null) {
                                var160 = this.dir;
                            } else {
                                var160 = ((aTarget2.cx + aTarget2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                            }
                            mvWalk.hJump(-var160 * (minDist - d), 0.2, 0.8, false);
                        } else {
                            if (minDist < d) {
                                move2 = this.move;
                                pf2 = super.get_pf();
                                aTarget4 = this.aTarget;
                                var41 = minDist;
                                if (var41 == null) {
                                    var41 = 0;
                                }
                                if (aTarget4 == null) {
                                    var185 = this.dir;
                                } else {
                                    var185 = ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                                }
                                if (var185 == -1) {
                                    var201 = pf2.left + cast(var41, Int);
                                } else {
                                    var201 = pf2.left + pf2.wid - 1 - cast(var41, Int);
                                }
                                pf3 = super.get_pf();
                                move2.goto(var201, pf3.walkY);
                            }
                        }
                    }
                } else {
                    aTarget5 = this.aTarget;
                    if (aTarget5 == null) {
                        var213 = 99999.0;
                    } else {
                        var223 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var237 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei);
                        var213 = var223 * var223 + var237 * var237;
                    }
                    if (var213 >= 49.0) {
                        this.move.goto(this.aTarget.cx, this.aTarget.cy);
                    } else {
                        this.move.stop();
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BackShield.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.BackShield.__clid;
    }
}
