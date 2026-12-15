// This file has been completely decompiled.
package tool.skill;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
class MobSkill extends tool.skill.Skill {
    public var infos: { var area: Array<Dynamic>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<Dynamic>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<Dynamic>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Dynamic>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<Dynamic>; var triggerFlags: Int; };
    public var index: Int;
    public var hasAnnounceFx: Bool;
    public var announced: Bool;
    public var manual: Bool;
    public var allowInAir: Bool;
    public var allowSameSkillNearby: Bool;
    public var ignoreGlobalCD: Bool;
    public var canCancelOtherSkills: Bool;
    public var canTriggerThroughWalls: Bool;
    public var interruptIfCannotUseAnymore: Bool;
    public var PREVENT_SAME_SKILL_RANGE: Int;

    public dynamic function getSameSkillLockDuration(chargeF: Float, cooldownF: Float): Float {
        return (chargeF + cooldownF) * 0.6;
    }

    public var interruptOnNoTarget: Bool;

    public function new(id: String, ownerMob: en.Mob, autoGetInf: Bool = true) {
        this.interruptOnNoTarget = true;
        this.PREVENT_SAME_SKILL_RANGE = 5;
        this.interruptIfCannotUseAnymore = false;
        this.canTriggerThroughWalls = false;
        this.canCancelOtherSkills = false;
        this.ignoreGlobalCD = false;
        this.allowSameSkillNearby = false;
        this.allowInAir = false;
        this.manual = false;
        this.announced = false;
        this.hasAnnounceFx = true;
        super(id, ownerMob);
        this.index = 0;
        while (true) {
            var index2: Int = this.index;
            if (ownerMob._infos == null) {
                ownerMob._infos = Data.mob.byId.get(ownerMob.type);
            }
            if (index2 >= ownerMob._infos.newSkill.length) {
                break;
            }
            if (ownerMob._infos == null) {
                ownerMob._infos = Data.mob.byId.get(ownerMob.type);
            }
            if (ownerMob._infos.newSkill[this.index].id == id) {
                break;
            }
            this.index++;
        }
        if (autoGetInf) {
            this.infos = ownerMob.getSkillInfos(id);
            this.useMobSkillInfos(this.infos);
            ownerMob.skills.push(this);
        }
    }

    public override function createAttackData(): tool.atk.AttackData {
        return tool.atk.AttackUtils.createFromMob(this.owner, this.damage, null);
    }

    public function canUse(): Bool {
        return true;
    }

    public function canUseOn(e: Entity): Bool {
        return this.canUse();
    }

    public override function useMobSkillInfos(inf: { var area: Array<Dynamic>; var autoInit: Bool; var breachResistance: Float; var charge: Float; var chargeAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var commonEffects: Array<Dynamic>; var cooldown: Float; var execAnim: { @:optional var duration: Null<Float>; var loop: Bool; @:optional var name: String; @:optional var speed: Null<Float>; }; var fx: Array<Dynamic>; var hitFrame: Int; var id: String; var lockAiAfter: Float; var power: Dynamic; var projectile: Array<Dynamic>; var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var sfx: Array<Dynamic>; var triggerFlags: Int; }): Void {
        super.useMobSkillInfos(inf);
        this.hasAnnounceFx = inf.triggerFlags & 1 << 0 == 0;
        this.manual = inf.triggerFlags & 1 << 1 != 0;
        this.allowInAir = inf.triggerFlags & 1 << 2 != 0;
        this.allowSameSkillNearby = inf.triggerFlags & 1 << 3 != 0;
        this.ignoreGlobalCD = inf.triggerFlags & 1 << 4 != 0;
        this.canCancelOtherSkills = inf.triggerFlags & 1 << 5 != 0;
        this.canTriggerThroughWalls = inf.triggerFlags & 1 << 6 != 0;
    }

    public function getTouchingAreaFor(e: Entity, ignoreNoTrigger: Bool = false): tool.skill.SkillArea {
        var var74: Bool;
        var var17: Bool;
        var var15: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var107: Bool;
        var var114: Int;
        var var125: Int;
        var var134: Int;
        var var145: Int;
        var var146: Int;
        var var32: Int;
        var var33: Int;
        var var34: Int;
        var var148: LevelMap;
        var var20: LevelMap;
        var var40: Bool;
        var var234: LevelMap;
        var var236: Int;
        var var239: Int;
        var var43: Bool;
        var var44: SpotFlags;
        var var244: Int;
        var var250: LevelMap;
        var var38: LevelMap;
        var var46: Bool;
        var var341: LevelMap;
        var var343: Int;
        var var346: Int;
        var var47: Bool;
        var var351: SpotFlags;
        var var355: Int;
        var var360: Bool;
        var var363: Int;
        var var364: Int;
        var var366: Int;
        var var368: Int;
        var var369: Bool;
        var var370: Int;
        var var371: Int;
        var var372: Int;
        var var373: Int;
        var var375: Int;
        var var379: Int;
        var var51: Int;
        var var52: Int;
        var var380: Bool;
        var var54: Int;
        var var383: LevelMap;
        var wid2: Int;
        var var402: Bool;
        var wid3: Int;
        var var416: LevelMap;
        var var60: Bool;
        var var470: LevelMap;
        var var472: Int;
        var wid4: Int;
        var var475: Int;
        var var62: Bool;
        var var480: SpotFlags;
        var var484: Int;
        var var490: Int;
        var var496: Int;
        var var499: LevelMap;
        var wid5: Int;
        var var521: Bool;
        var wid6: Int;
        var var535: LevelMap;
        var var590: Bool;
        var var592: LevelMap;
        var var594: Int;
        var wid7: Int;
        var var597: Int;
        var var600: Bool;
        var var603: SpotFlags;
        var var607: Int;
        var var613: Int;
        var var617: Int;
        var var618: Int;
        var var619: Int;
        var var620: Int;
        var var63: ((Int, Int) -> Bool);
        var var624: Int;
        var var625: Int;
        var var627: Int;
        var var629: Int;
        var var630: Bool;
        var var631: Int;
        var var632: Int;
        var var633: Int;
        var var634: Int;
        var var638: Int;
        var var642: Int;
        var var643: Int;
        var var644: Int;
        var var645: Bool;
        var var648: Int;
        var var652: Int;
        var var658: Int;
        var var662: Int;
        var var667: Bool;
        var owner5: Entity;
        var owner6: Entity;
        var owner2: en.Mob;
        var mobById: haxe.ds.StringMap<Dynamic>;
        var type2: String;
        var var691: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; };
        var var698: Bool;
        if (this.owner != null) {
            var owner3: Entity = this.owner;
            var74 = !(owner3.life > 0 && !owner3.destroyed);
        } else {
            var74 = true;
        }
        if (var74 || e == null || e.life <= 0 || e.destroyed) {
            return null;
        }
        if (!this.canTriggerThroughWalls) {
            var owner4: Entity = this.owner;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var17 = false;
            } else {
                if (owner4._level == null) {
                    var15 = null;
                } else {
                    var15 = owner4._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var17 = eCx < 0 || eCx >= var15.wid || eCy < 0 || eCy >= var15.hei || var15.collisions[eCx + eCy * var15.wid] & 1 != 0;
            }
            if (var17) {
                var107 = owner4.sightCheckCase(e.cx - 1, e.cy, false, null) || owner4.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var114 = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var125 = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var134 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var145 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var146 = var114;
                    var32 = var125;
                    var33 = var134;
                    var34 = var145;
                    if (owner4._level == null) {
                        var148 = null;
                    } else {
                        var148 = owner4._level.map;
                    }
                    if (var114 >= 0 && var114 < var148.wid && var125 >= 0 && var125 < var148.hei) {
                        if (var114 < 0 || var114 >= var148.wid || var125 < 0 || var125 >= var148.hei || var148.collisions[var114 + var125 * var148.wid] & 1 != 0 && var148.collisions[var114 + var125 * var148.wid] & 4 == 0) {
                            if (false) {
                                if (owner4._level == null) {
                                    var20 = null;
                                } else {
                                    var20 = owner4._level.map;
                                }
                                if (var114 >= 0 && var114 < var20.wid && var125 >= 0 && var125 < var20.hei) {
                                    if (var20.collisions[var114 + var125 * var20.wid] & 8 != 0) {
                                        if (var114 < 0 || var114 >= var20.wid || var125 + 1 < 0 || var125 + 1 >= var20.hei || var20.collisions[var114 + (var125 + 1) * var20.wid] & 1 != 0) {
                                            var40 = var114 >= 0 && var114 < var20.wid && var125 - 1 >= 0 && var125 - 1 < var20.hei && var20.collisions[var114 + (var125 - 1) * var20.wid] & 512 != 0;
                                        } else {
                                            var40 = true;
                                        }
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = true;
                        }
                    } else {
                        if (false) {
                            if (owner4._level == null) {
                                var20 = null;
                            } else {
                                var20 = owner4._level.map;
                            }
                            if (var114 >= 0 && var114 < var20.wid && var125 >= 0 && var125 < var20.hei) {
                                if (var20.collisions[var114 + var125 * var20.wid] & 8 != 0) {
                                    if (var114 < 0 || var114 >= var20.wid || var125 + 1 < 0 || var125 + 1 >= var20.hei || var20.collisions[var114 + (var125 + 1) * var20.wid] & 1 != 0) {
                                        var40 = var114 >= 0 && var114 < var20.wid && var125 - 1 >= 0 && var125 - 1 < var20.hei && var20.collisions[var114 + (var125 - 1) * var20.wid] & 512 != 0;
                                    } else {
                                        var40 = true;
                                    }
                                } else {
                                    var40 = false;
                                }
                            } else {
                                var40 = false;
                            }
                        } else {
                            var40 = false;
                        }
                    }
                    if (!var40) {
                        if (owner4._level == null) {
                            var234 = null;
                        } else {
                            var234 = owner4._level.map;
                        }
                        var236 = cast(null, Int);
                        var239 = var114 + var125 * var234.wid;
                        if (var239 >= var234.fastSpots.length) {
                            var43 = false;
                        } else {
                            var44 = var234.fastSpots[var239];
                            if (var44 != null) {
                                if (var236 > 31) {
                                    var244 = var44.high;
                                } else {
                                    var244 = var44.low;
                                }
                                var43 = var244 & 1 << var236 != 0;
                            } else {
                                var43 = false;
                            }
                        }
                    } else {
                        var43 = true;
                    }
                    if (var43) {
                        if (owner4._level == null) {
                            var250 = null;
                        } else {
                            var250 = owner4._level.map;
                        }
                        if (var134 >= 0 && var134 < var250.wid && var145 >= 0 && var145 < var250.hei) {
                            if (var134 < 0 || var134 >= var250.wid || var145 < 0 || var145 >= var250.hei || var250.collisions[var134 + var145 * var250.wid] & 1 != 0 && var250.collisions[var134 + var145 * var250.wid] & 4 == 0) {
                                if (false) {
                                    if (owner4._level == null) {
                                        var38 = null;
                                    } else {
                                        var38 = owner4._level.map;
                                    }
                                    if (var134 >= 0 && var134 < var38.wid && var145 >= 0 && var145 < var38.hei) {
                                        if (var38.collisions[var134 + var145 * var38.wid] & 8 != 0) {
                                            if (var134 < 0 || var134 >= var38.wid || var145 + 1 < 0 || var145 + 1 >= var38.hei || var38.collisions[var134 + (var145 + 1) * var38.wid] & 1 != 0) {
                                                var46 = var134 >= 0 && var134 < var38.wid && var145 - 1 >= 0 && var145 - 1 < var38.hei && var38.collisions[var134 + (var145 - 1) * var38.wid] & 512 != 0;
                                            } else {
                                                var46 = true;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = true;
                            }
                        } else {
                            if (false) {
                                if (owner4._level == null) {
                                    var38 = null;
                                } else {
                                    var38 = owner4._level.map;
                                }
                                if (var134 >= 0 && var134 < var38.wid && var145 >= 0 && var145 < var38.hei) {
                                    if (var38.collisions[var134 + var145 * var38.wid] & 8 != 0) {
                                        if (var134 < 0 || var134 >= var38.wid || var145 + 1 < 0 || var145 + 1 >= var38.hei || var38.collisions[var134 + (var145 + 1) * var38.wid] & 1 != 0) {
                                            var46 = var134 >= 0 && var134 < var38.wid && var145 - 1 >= 0 && var145 - 1 < var38.hei && var38.collisions[var134 + (var145 - 1) * var38.wid] & 512 != 0;
                                        } else {
                                            var46 = true;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = false;
                                }
                            } else {
                                var46 = false;
                            }
                        }
                        if (!var46) {
                            if (owner4._level == null) {
                                var341 = null;
                            } else {
                                var341 = owner4._level.map;
                            }
                            var343 = cast(null, Int);
                            var346 = var134 + var145 * var341.wid;
                            if (var346 >= var341.fastSpots.length) {
                                var47 = false;
                            } else {
                                var351 = var341.fastSpots[var346];
                                if (var351 != null) {
                                    if (var343 > 31) {
                                        var355 = var351.high;
                                    } else {
                                        var355 = var351.low;
                                    }
                                    var47 = var355 & 1 << var343 != 0;
                                } else {
                                    var47 = false;
                                }
                            }
                        } else {
                            var47 = true;
                        }
                        var360 = !var47;
                    } else {
                        var360 = true;
                    }
                    if (var360) {
                        var107 = false;
                    } else {
                        var363 = var145 - var125;
                        var364 = var134 - var114;
                        var366 = (var363 < 0 ? -var363 : var363);
                        var368 = (var364 < 0 ? -var364 : var364);
                        var369 = var366 > var368;
                        if (var366 > var368) {
                            var146 = var125;
                            var32 = var114;
                            var33 = var145;
                            var34 = var134;
                        }
                        if (var33 < var146) {
                            var370 = var146;
                            var146 = var33;
                            var33 = var370;
                            var371 = var32;
                            var32 = var34;
                            var34 = var371;
                        }
                        var372 = var33 - var146;
                        var373 = var34 - var32;
                        var375 = Math.floor((var34 - var32 < 0 ? -var373 : var373));
                        var379 = Math.floor(var372 / 2.0);
                        var51 = var32;
                        var52 = (var32 < var34 ? 1 : -1);
                        var380 = true;
                        if (var369) {
                            var54 = var33 + 1;
                            for (var381 in var146...var54) {
                                if (owner4._level == null) {
                                    var383 = null;
                                } else {
                                    var383 = owner4._level.map;
                                }
                                if (var51 >= 0 && var51 < var383.wid && var381 >= 0 && var381 < var383.hei) {
                                    if (var51 >= 0 && var51 < var383.wid && var381 >= 0 && var381 < var383.hei) {
                                        wid2 = var383.wid;
                                        var402 = var383.collisions[var51 + var381 * var383.wid] & 1 != 0;
                                    } else {
                                        var402 = true;
                                    }
                                    if (var402) {
                                        wid3 = var383.wid;
                                        if (var383.collisions[var51 + var381 * var383.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var416 = null;
                                                } else {
                                                    var416 = owner4._level.map;
                                                }
                                                if (var51 >= 0 && var51 < var416.wid && var381 >= 0 && var381 < var416.hei) {
                                                    if (var416.collisions[var51 + var381 * var416.wid] & 8 != 0) {
                                                        if (var51 < 0 || var51 >= var416.wid || var381 + 1 < 0 || var381 + 1 >= var416.hei || var416.collisions[var51 + (var381 + 1) * var416.wid] & 1 != 0) {
                                                            var60 = var51 >= 0 && var51 < var416.wid && var381 - 1 >= 0 && var381 - 1 < var416.hei && var416.collisions[var51 + (var381 - 1) * var416.wid] & 512 != 0;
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
                                        if (owner4._level == null) {
                                            var416 = null;
                                        } else {
                                            var416 = owner4._level.map;
                                        }
                                        if (var51 >= 0 && var51 < var416.wid && var381 >= 0 && var381 < var416.hei) {
                                            if (var416.collisions[var51 + var381 * var416.wid] & 8 != 0) {
                                                if (var51 < 0 || var51 >= var416.wid || var381 + 1 < 0 || var381 + 1 >= var416.hei || var416.collisions[var51 + (var381 + 1) * var416.wid] & 1 != 0) {
                                                    var60 = var51 >= 0 && var51 < var416.wid && var381 - 1 >= 0 && var381 - 1 < var416.hei && var416.collisions[var51 + (var381 - 1) * var416.wid] & 512 != 0;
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
                                if (!var60) {
                                    if (owner4._level == null) {
                                        var470 = null;
                                    } else {
                                        var470 = owner4._level.map;
                                    }
                                    var472 = cast(null, Int);
                                    wid4 = var470.wid;
                                    var475 = var51 + var381 * var470.wid;
                                    if (var475 >= var470.fastSpots.length) {
                                        var62 = false;
                                    } else {
                                        var480 = var470.fastSpots[var475];
                                        if (var480 != null) {
                                            if (var472 > 31) {
                                                var484 = var480.high;
                                            } else {
                                                var484 = var480.low;
                                            }
                                            var62 = var484 & 1 << var472 != 0;
                                        } else {
                                            var62 = false;
                                        }
                                    }
                                } else {
                                    var62 = true;
                                }
                                if (!var62) {
                                    var380 = false;
                                    break;
                                }
                                var490 = var379 - var375;
                                var379 = var490;
                                if (var490 < 0) {
                                    var51 += var52;
                                    var379 += var372;
                                }
                            }
                        } else {
                            var496 = var33 + 1;
                            for (var497 in var146...var496) {
                                if (owner4._level == null) {
                                    var499 = null;
                                } else {
                                    var499 = owner4._level.map;
                                }
                                if (var497 >= 0 && var497 < var499.wid && var51 >= 0 && var51 < var499.hei) {
                                    if (var497 >= 0 && var497 < var499.wid && var51 >= 0 && var51 < var499.hei) {
                                        wid5 = var499.wid;
                                        var521 = var499.collisions[var497 + var51 * var499.wid] & 1 != 0;
                                    } else {
                                        var521 = true;
                                    }
                                    if (var521) {
                                        wid6 = var499.wid;
                                        if (var499.collisions[var497 + var51 * var499.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner4._level == null) {
                                                    var535 = null;
                                                } else {
                                                    var535 = owner4._level.map;
                                                }
                                                if (var497 >= 0 && var497 < var535.wid && var51 >= 0 && var51 < var535.hei) {
                                                    if (var535.collisions[var497 + var51 * var535.wid] & 8 != 0) {
                                                        if (var497 < 0 || var497 >= var535.wid || var51 + 1 < 0 || var51 + 1 >= var535.hei || var535.collisions[var497 + (var51 + 1) * var535.wid] & 1 != 0) {
                                                            var590 = var497 >= 0 && var497 < var535.wid && var51 - 1 >= 0 && var51 - 1 < var535.hei && var535.collisions[var497 + (var51 - 1) * var535.wid] & 512 != 0;
                                                        } else {
                                                            var590 = true;
                                                        }
                                                    } else {
                                                        var590 = false;
                                                    }
                                                } else {
                                                    var590 = false;
                                                }
                                            } else {
                                                var590 = false;
                                            }
                                        } else {
                                            var590 = true;
                                        }
                                    } else {
                                        var590 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner4._level == null) {
                                            var535 = null;
                                        } else {
                                            var535 = owner4._level.map;
                                        }
                                        if (var497 >= 0 && var497 < var535.wid && var51 >= 0 && var51 < var535.hei) {
                                            if (var535.collisions[var497 + var51 * var535.wid] & 8 != 0) {
                                                if (var497 < 0 || var497 >= var535.wid || var51 + 1 < 0 || var51 + 1 >= var535.hei || var535.collisions[var497 + (var51 + 1) * var535.wid] & 1 != 0) {
                                                    var590 = var497 >= 0 && var497 < var535.wid && var51 - 1 >= 0 && var51 - 1 < var535.hei && var535.collisions[var497 + (var51 - 1) * var535.wid] & 512 != 0;
                                                } else {
                                                    var590 = true;
                                                }
                                            } else {
                                                var590 = false;
                                            }
                                        } else {
                                            var590 = false;
                                        }
                                    } else {
                                        var590 = false;
                                    }
                                }
                                if (!var590) {
                                    if (owner4._level == null) {
                                        var592 = null;
                                    } else {
                                        var592 = owner4._level.map;
                                    }
                                    var594 = cast(null, Int);
                                    wid7 = var592.wid;
                                    var597 = var497 + var51 * var592.wid;
                                    if (var597 >= var592.fastSpots.length) {
                                        var600 = false;
                                    } else {
                                        var603 = var592.fastSpots[var597];
                                        if (var603 != null) {
                                            if (var594 > 31) {
                                                var607 = var603.high;
                                            } else {
                                                var607 = var603.low;
                                            }
                                            var600 = var607 & 1 << var594 != 0;
                                        } else {
                                            var600 = false;
                                        }
                                    }
                                } else {
                                    var600 = true;
                                }
                                if (!var600) {
                                    var380 = false;
                                    break;
                                }
                                var613 = var379 - var375;
                                var379 = var613;
                                if (var613 < 0) {
                                    var51 += var52;
                                    var379 += var372;
                                }
                            }
                        }
                        var107 = var380;
                    }
                } else {
                    var617 = var114;
                    var618 = var125;
                    var619 = var134;
                    var620 = var145;
                    if (false) {
                        var63 = owner4.isPositionEmptyWithoutOneWay;
                    } else {
                        var63 = owner4.isPositionEmpty;
                    }
                    if (var63(var114, var125) && var63(var134, var145)) {
                        var624 = var145 - var125;
                        var625 = var134 - var114;
                        var627 = (var624 < 0 ? -var624 : var624);
                        var629 = (var625 < 0 ? -var625 : var625);
                        var630 = var627 > var629;
                        if (var627 > var629) {
                            var617 = var125;
                            var618 = var114;
                            var619 = var145;
                            var620 = var134;
                        }
                        if (var619 < var617) {
                            var631 = var617;
                            var617 = var619;
                            var619 = var631;
                            var632 = var618;
                            var618 = var620;
                            var620 = var632;
                        }
                        var633 = var619 - var617;
                        var634 = var620 - var618;
                        var638 = Math.floor((var620 - var618 < 0 ? -var634 : var634));
                        var642 = Math.floor(var633 / 2.0);
                        var643 = var618;
                        var644 = (var618 < var620 ? 1 : -1);
                        var645 = true;
                        if (var630) {
                            var648 = var619 + 1;
                            for (var649 in var617...var648) {
                                if (!var63(var643, var649)) {
                                    var645 = false;
                                    break;
                                }
                                var652 = var642 - var638;
                                var642 = var652;
                                if (var652 < 0) {
                                    var643 += var644;
                                    var642 += var633;
                                }
                            }
                        } else {
                            var658 = var619 + 1;
                            for (var659 in var617...var658) {
                                if (!var63(var659, var643)) {
                                    var645 = false;
                                    break;
                                }
                                var662 = var642 - var638;
                                var642 = var662;
                                if (var662 < 0) {
                                    var643 += var644;
                                    var642 += var633;
                                }
                            }
                        }
                        var107 = var645;
                    } else {
                        var107 = false;
                    }
                }
            }
            var667 = !var107;
        } else {
            var667 = false;
        }
        if (var667) {
            return null;
        }
        for (area in this.areas) {
            if (ignoreNoTrigger && area.noTrigger) {
                continue;
            }
            if (area.touches(e)) {
                if (e.affects[48].length > 0 && !e.invisibilitySuspended()) {
                    owner5 = this.owner;
                    if (Std.is(this.owner, en.Mob)) {
                        owner6 = this.owner;
                        owner2 = (cast this.owner : en.Mob);
                        if (owner2._infos == null) {
                            mobById = Data.mob.byId;
                            type2 = owner2.type;
                            owner2._infos = mobById.get(owner2.type);
                        }
                        var691 = owner2._infos;
                        var698 = owner2._infos.genTags & 1 << 2 != 0;
                    } else {
                        var698 = false;
                    }
                } else {
                    var698 = true;
                }
            } else {
                var698 = false;
            }
            if (var698) {
                return area;
            }
        }
        return null;
    }

    public override function prepare(data: Null<Int>): Bool {
        var var33: Bool;
        var owner3: Entity;
        var var16: Float;
        var var59: Float;
        var var72: Float;
        var var23: Bool;
        var otherSkill: tool.skill.Skill;
        var sameSkillLock: Float;
        if ((cast this.owner : en.Mob) != null) {
            var owner2: en.Mob = (cast this.owner : en.Mob);
            var33 = !(owner2.life > 0 && !owner2.destroyed);
        } else {
            var33 = true;
        }
        if (var33 || (cast this.owner : en.Mob).aTarget == null) {
            return false;
        }
        this.onBeforePrepare();
        if (this.canCancelOtherSkills && (cast this.owner : en.Mob).hasSkillCharging()) {
            (cast this.owner : en.Mob).interruptSkills();
        }
        if (!this.allowSameSkillNearby) {
            for (e in this.owner._team.asMobs) {
                if (e != this.owner && e.type == (cast this.owner : en.Mob).type && e.life > 0) {
                    owner3 = this.owner;
                    if (e == null) {
                        var16 = 99999.0;
                    } else {
                        var59 = owner3.cx + owner3.xr - (e.cx + e.xr);
                        var72 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var16 = var59 * var59 + var72 * var72;
                    }
                    var23 = var16 <= this.PREVENT_SAME_SKILL_RANGE * this.PREVENT_SAME_SKILL_RANGE;
                } else {
                    var23 = true;
                }
                if (var23) {
                    continue;
                }
                otherSkill = e.getSkill(this.id);
                if (otherSkill.chargeF > 0.0) {
                    continue;
                }
                sameSkillLock = this.getSameSkillLockDuration(otherSkill.chargeMaxF, otherSkill.cooldownMaxF);
                otherSkill.cooldownF = sameSkillLock;
            }
        }
        var owner4: en.Mob = (cast this.owner : en.Mob);
        if (owner4.delayedVolte != null) {
            owner4.onDelayedVolteCancel();
            owner4.delayedVolte = null;
        }
        if (ui.Console.ME.flags.exists("area")) {
            this.debugAreas();
        }
        this.announced = false;
        return super.prepare(data);
    }

    public function debugAreas(): Void {
        var var11: pr.Game;
        var curLevel2: pr.Level;
        var curLevelFx: Fx;
        var aArea: tool.Area;
        var owner2: en.Mob;
        var aTarget2: Entity;
        var var14: Null<Int>;
        for (a in this.areas) {
            var11 = pr.Game.ME;
            curLevel2 = var11.curLevel;
            curLevelFx = var11.curLevel.fx;
            aArea = a.area;
            owner2 = (cast this.owner : en.Mob);
            aTarget2 = owner2.aTarget;
            if (a.touches(owner2.aTarget)) {
                var14 = 65280;
            } else {
                var14 = 16711680;
            }
            curLevelFx.debugArea(aArea, var14);
        }
    }

    public override function onTouchAllies(skillArea: tool.skill.SkillArea, allies: Array<Dynamic>): Void {
        for (ally in (cast allies : Array<Entity>)) {
            this.onTouchOtherMob(ally);
        }
    }

    public function onTouchOtherMob(mob: Entity): Void {
    }

    public override function execute(ratio: Null<Float> = 1.0): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (this.interruptIfCannotUseAnymore && !this.canUseOn((cast this.owner : en.Mob).aTarget)) {
            return;
        }
        super.execute(ratio);
        this.announced = false;
        if (!this.ignoreGlobalCD) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var32: Float = Math.ffloor((cast 1) * (cast this.owner : en.Mob).multGlobalCD * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(329252864);
            if (get2 == null || var32 >= get2.frames || !false) {
                if (var32 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var32;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(329252864, var32);
                        ownerCd.fastCheck.set(329252864, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function executeAreas(): Void {
        super.executeAreas();
        if (ui.Console.ME.flags.exists("area")) {
            this.debugAreas();
        }
    }

    public function announce(): Void {
        var viewport2: Viewport;
        var headX: Float;
        var headY: Float;
        var var8: Float;
        var var31: Float;
        var var13: Bool;
        this.announced = true;
        if (this.hasAnnounceFx) {
            if (this.owner._level.viewport != null) {
                viewport2 = this.owner._level.viewport;
                headX = this.owner.get_headX();
                headY = this.owner.get_headY();
                var8 = headX - viewport2.x;
                if (((viewport2.wid >> 1) + -25 : Float) >= (var8 < 0.0 ? -var8 : var8)) {
                    var31 = headY - viewport2.y;
                    var13 = (var31 < 0.0 ? -var31 : var31) <= ((viewport2.hei >> 1) + -25 : Float);
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
            if (var13) {
                this.owner._level.fx.attackAnnounce(this.owner);
            } else {
                this.owner._level.fx.attackAnnounceOutOfScreen(this.owner, null, null, this.owner._level.viewport);
            }
        }
        this.onAnnounce();
    }

    public function onBeforePrepare(): Void {
    }

    public function needFacing(): Bool {
        return true;
    }

    public function onAnnounce(): Void {
    }

    public override function update(): Void {
        if (this.owner.life <= 0) {
            return;
        }
        var ownerAsMob: en.Mob = (cast this.owner : en.Mob);
        if (this.chargeF > 0.0) {
            var noTargetInterrupt: Bool = this.interruptOnNoTarget && ownerAsMob.aTarget == null;
            var inAirInterrupt: Bool = !this.allowInAir && !this.owner.cd.fastCheck.exists(39845888);
            var ownerCanUpdate: Bool = this.owner.canUpdate();
            if (noTargetInterrupt || inAirInterrupt || !ownerCanUpdate) {
                super.interrupt();
            }
        }
        super.update();
        this.checkForPrepare();
    }

    public function checkForPrepare(): Void {
        var hasRestrictingStatusEffect: Bool;
        var var73: Int;
        var var28: Bool;
        var ownerAsMob: en.Mob = (cast this.owner : en.Mob);
        var isReady: Bool = !this.manual && super.isReady() && this.owner.canUpdate();
        if (!isReady) {
            return;
        }
        var hasTarget: Bool = ownerAsMob.aTarget != null && !ownerAsMob.aTarget.destroyed;
        if (!hasTarget) {
            return;
        }
        var hasQueuedSkill: Bool = ownerAsMob.queuedSkill != null;
        if (hasQueuedSkill) {
            return;
        }
        var hasOtherSkillCharging: Bool = ownerAsMob.hasSkillCharging() && !this.canCancelOtherSkills;
        if (hasOtherSkillCharging) {
            return;
        }
        var isAiLocked: Bool = ownerAsMob.aiLocked() && (!ownerAsMob.hasSkillCharging() || !this.canCancelOtherSkills);
        if (isAiLocked) {
            return;
        }
        var isInGlobalCD: Bool = this.owner.cd.fastCheck.exists(329252864) && !this.ignoreGlobalCD;
        if (isInGlobalCD) {
            return;
        }
        if (!this.owner.isUnconscious()) {
            hasRestrictingStatusEffect = this.owner.affects[23].length > 0 || this.owner.affects[9].length > 0;
        } else {
            hasRestrictingStatusEffect = true;
        }
        if (hasRestrictingStatusEffect) {
            return;
        }
        var isWalkBounceJumping: Bool = this.owner.cd.fastCheck.exists(715128832) && !this.allowInAir && !this.owner.cd.fastCheck.exists(39845888);
        if (isWalkBounceJumping) {
            return;
        }
        var targetHasSanctuaryProtection: Bool = this.hasSanctuaryProtection(ownerAsMob.aTarget);
        if (targetHasSanctuaryProtection) {
            return;
        }
        var canUseOnTarget: Bool = this.getTouchingAreaFor(ownerAsMob.aTarget, true) != null && this.canUseOn(ownerAsMob.aTarget);
        if (!canUseOnTarget) {
            return;
        }
        if (this.needFacing()) {
            var owner2: Entity = this.owner;
            var ownerAsMobATarget: Entity = ownerAsMob.aTarget;
            var dir2: Int = owner2.dir;
            if (ownerAsMobATarget == null) {
                var73 = owner2.dir;
            } else {
                var73 = ((ownerAsMobATarget.cx + ownerAsMobATarget.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
            }
            var28 = dir2 != var73;
        } else {
            var28 = false;
        }
        if (var28) {
            ownerAsMob.lookAtDelayed(ownerAsMob.aTarget);
        } else {
            this.prepare(null);
        }
    }

    public override function chargeUpdate(): Void {
        var var18: Float;
        var var24: Float;
        var var32: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.chargeUpdate();
        if (this.chargeF < 0.0) {
            return;
        }
        if (!this.announced) {
            if (this.chargeF > 0.0) {
                var18 = super.framesToSec(this.chargeF);
            } else {
                var18 = 0.0;
            }
            if (0.32 * super.getCastSpeed() >= var18) {
                this.announce();
            }
        }
        if (this.chargeF > 0.0) {
            var24 = super.framesToSec(this.chargeF);
        } else {
            var24 = 0.0;
        }
        if (0.32 + 0.2 >= var24) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            if (this.chargeF > 0.0) {
                var32 = super.framesToSec(this.chargeF);
            } else {
                var32 = 0.0;
            }
            var var41: Float = Math.ffloor((var32 + 0.2) * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(580911104);
            if (get2 == null || var41 >= get2.frames || !false) {
                if (var41 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var41;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(580911104, var41);
                        ownerCd.fastCheck.set(580911104, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function hasSanctuaryProtection(e: Entity): Bool {
        var var6: Room;
        var var8: LevelMap;
        var var11: Room;
        var var17: LevelMap;
        if (e.inSanctuaryRoom((cast this.owner : en.Mob))) {
            var owner2: en.Mob = (cast this.owner : en.Mob);
            if (owner2._level == null) {
                var6 = null;
            } else {
                if (owner2._level == null) {
                    var8 = null;
                } else {
                    var8 = owner2._level.map;
                }
                var6 = var8.getRoomAt(owner2.cx, owner2.cy);
            }
        } else {
            return false;
        }
        if (e._level == null) {
            var11 = null;
        } else {
            if (e._level == null) {
                var17 = null;
            } else {
                var17 = e._level.map;
            }
            var11 = var17.getRoomAt(e.cx, e.cy);
        }
        return var6 != var11;
    }

}
