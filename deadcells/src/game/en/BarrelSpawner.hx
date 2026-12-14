// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.slib.HSprite;

class BarrelSpawner extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.BarrelSpawner);
    public static var __eclids: Array<Int> = [24487, 38538];

    public var cooldown: Float;
    public var lifeSpan: Float;
    public var elapsedTime: Float;
    public var launchDir: Int;
    public var announced: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, cooldown: Float, lifeSpan: Float = -1.0, delay: Float = 0.0) {
        this.announced = false;
        super(lvl, x, y);
        super.disableAllPhysics();
        this.cooldown = cooldown;
        this.lifeSpan = lifeSpan;
        var var12: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var12) {
            this.onDirChange(var12);
        }
        this.dir = var12;
        this.launchDir = dir;
        this.elapsedTime += cooldown - delay;
        this.isOutOfGame = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "barrelPipe", 0.5, 0.5, Const.DP_FOREGROUND_BG, null, null, null);
        var mobInfo: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("ExplosiveBarrel");
        super.setGlowColor(cast(mobInfo.glowInnerColor, Int), mobInfo.glowOuterColor, null, null);
        if (this.launchDir == 0) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.rotation = Math.PI * 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        var var92: Float;
        var barrelSpr: HSprite;
        var viewport2: Viewport;
        var var129: Float;
        var var148: Float;
        var var22: Bool;
        var hero2: en.Hero;
        var var34: Bool;
        var var33: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var214: Bool;
        var var223: Int;
        var var236: Int;
        var var245: Int;
        var var256: Int;
        var var257: Int;
        var var44: Int;
        var var45: Int;
        var var46: Int;
        var var259: LevelMap;
        var var36: LevelMap;
        var var52: Bool;
        var var345: LevelMap;
        var var347: Int;
        var var350: Int;
        var var55: Bool;
        var var56: SpotFlags;
        var var355: Int;
        var var361: LevelMap;
        var var50: LevelMap;
        var var59: Bool;
        var var452: LevelMap;
        var var454: Int;
        var var457: Int;
        var var60: Bool;
        var var462: SpotFlags;
        var var466: Int;
        var var471: Bool;
        var var474: Int;
        var var475: Int;
        var var477: Int;
        var var479: Int;
        var var480: Bool;
        var var481: Int;
        var var482: Int;
        var var483: Int;
        var var484: Int;
        var var486: Int;
        var var490: Int;
        var var64: Int;
        var var65: Int;
        var var491: Bool;
        var var67: Int;
        var var494: LevelMap;
        var wid2: Int;
        var var513: Bool;
        var wid3: Int;
        var var527: LevelMap;
        var var73: Bool;
        var var581: LevelMap;
        var var583: Int;
        var wid4: Int;
        var var586: Int;
        var var75: Bool;
        var var591: SpotFlags;
        var var595: Int;
        var var601: Int;
        var var607: Int;
        var var610: LevelMap;
        var wid5: Int;
        var var632: Bool;
        var wid6: Int;
        var var646: LevelMap;
        var var701: Bool;
        var var703: LevelMap;
        var var705: Int;
        var wid7: Int;
        var var708: Int;
        var var711: Bool;
        var var714: SpotFlags;
        var var718: Int;
        var var724: Int;
        var var728: Int;
        var var729: Int;
        var var730: Int;
        var var731: Int;
        var var76: ((Int, Int) -> Bool);
        var var735: Int;
        var var736: Int;
        var var738: Int;
        var var740: Int;
        var var741: Bool;
        var var742: Int;
        var var743: Int;
        var var744: Int;
        var var745: Int;
        var var749: Int;
        var var753: Int;
        var var754: Int;
        var var755: Int;
        var var756: Bool;
        var var759: Int;
        var var763: Int;
        var var769: Int;
        var var773: Int;
        super.fixedUpdate();
        if (this.elapsedTime >= this.cooldown) {
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, this.cx, this.cy, false, false);
            barrel.init();
            barrel.setPosPixel((this.cx + 0.5) * 24.0, (this.cy + 1.5) * 24.0);
            if (this.lifeSpan >= 0.0) {
                var92 = this.lifeSpan;
            } else {
                var92 = 99999.0;
            }
            barrel.duration = var92;
            barrel.durationOverriden = true;
            var var95: Int = (this.launchDir >= 0 ? 1 : -1);
            if (barrel.onDirChange != null && barrel.dir != var95) {
                barrel.onDirChange(var95);
            }
            barrel.dir = var95;
            barrel.activate();
            barrel.bounce(true);
            barrel.bdy = 0.0;
            if (this.launchDir == 0) {
                barrel.bdx = 0.0;
            } else {
                barrel.bump(this.launchDir * 0.3, 0.0, null);
                barrelSpr = barrel.spr;
                barrelSpr.posChanged = true;
                barrelSpr.rotation = Math.PI * 0.5;
            }
            this.elapsedTime = 0.0;
            this.announced = false;
        } else {
            if (!this.announced && this.elapsedTime >= this.cooldown - 0.32) {
                if (this._level.viewport != null) {
                    viewport2 = this._level.viewport;
                    var129 = (this.cx + this.xr) * 24.0 - viewport2.x;
                    if (((viewport2.wid >> 1) + -25 : Float) >= (var129 < 0.0 ? -var129 : var129)) {
                        var148 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
                        var22 = (var148 < 0.0 ? -var148 : var148) <= ((viewport2.hei >> 1) + -25 : Float);
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = true;
                }
                if (var22) {
                    this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0 + this.launchDir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
                } else {
                    if (pr.Game.ME != null && pr.Game.ME.hero != null) {
                        hero2 = pr.Game.ME.hero;
                        if (!Std.is(hero2, en.inter.Door) && !Std.is(hero2, en.active.EtheralDoorSocle)) {
                            var34 = false;
                        } else {
                            if (this._level == null) {
                                var33 = null;
                            } else {
                                var33 = this._level.map;
                            }
                            cx2 = hero2.cx;
                            cy2 = hero2.cy;
                            var34 = cx2 < 0 || cx2 >= var33.wid || cy2 < 0 || cy2 >= var33.hei || var33.collisions[cx2 + cy2 * var33.wid] & 1 != 0;
                        }
                        if (var34) {
                            var214 = super.sightCheckCase(hero2.cx - 1, hero2.cy, false, null) || super.sightCheckCase(hero2.cx + 1, hero2.cy, false, null);
                        } else {
                            var223 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var236 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var245 = Std.int((hero2.cx + hero2.xr) * 24.0 / 24.0);
                            var256 = Std.int(((hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5) / 24.0);
                            if (null != null) {
                                var257 = var223;
                                var44 = var236;
                                var45 = var245;
                                var46 = var256;
                                if (this._level == null) {
                                    var259 = null;
                                } else {
                                    var259 = this._level.map;
                                }
                                if (var223 >= 0 && var223 < var259.wid && var236 >= 0 && var236 < var259.hei) {
                                    if (var223 < 0 || var223 >= var259.wid || var236 < 0 || var236 >= var259.hei || var259.collisions[var223 + var236 * var259.wid] & 1 != 0 && var259.collisions[var223 + var236 * var259.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var36 = null;
                                            } else {
                                                var36 = this._level.map;
                                            }
                                            if (var223 >= 0 && var223 < var36.wid && var236 >= 0 && var236 < var36.hei) {
                                                if (var36.collisions[var223 + var236 * var36.wid] & 8 != 0) {
                                                    if (var223 < 0 || var223 >= var36.wid || var236 + 1 < 0 || var236 + 1 >= var36.hei || var36.collisions[var223 + (var236 + 1) * var36.wid] & 1 != 0) {
                                                        var52 = var223 >= 0 && var223 < var36.wid && var236 - 1 >= 0 && var236 - 1 < var36.hei && var36.collisions[var223 + (var236 - 1) * var36.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var36 = null;
                                        } else {
                                            var36 = this._level.map;
                                        }
                                        if (var223 >= 0 && var223 < var36.wid && var236 >= 0 && var236 < var36.hei) {
                                            if (var36.collisions[var223 + var236 * var36.wid] & 8 != 0) {
                                                if (var223 < 0 || var223 >= var36.wid || var236 + 1 < 0 || var236 + 1 >= var36.hei || var36.collisions[var223 + (var236 + 1) * var36.wid] & 1 != 0) {
                                                    var52 = var223 >= 0 && var223 < var36.wid && var236 - 1 >= 0 && var236 - 1 < var36.hei && var36.collisions[var223 + (var236 - 1) * var36.wid] & 512 != 0;
                                                } else {
                                                    var52 = true;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    } else {
                                        var52 = false;
                                    }
                                }
                                if (!var52) {
                                    if (this._level == null) {
                                        var345 = null;
                                    } else {
                                        var345 = this._level.map;
                                    }
                                    var347 = cast(null, Int);
                                    var350 = var223 + var236 * var345.wid;
                                    if (var350 >= var345.fastSpots.length) {
                                        var55 = false;
                                    } else {
                                        var56 = var345.fastSpots[var350];
                                        if (var56 != null) {
                                            if (var347 > 31) {
                                                var355 = var56.high;
                                            } else {
                                                var355 = var56.low;
                                            }
                                            var55 = var355 & 1 << var347 != 0;
                                        } else {
                                            var55 = false;
                                        }
                                    }
                                } else {
                                    var55 = true;
                                }
                                if (var55) {
                                    if (this._level == null) {
                                        var361 = null;
                                    } else {
                                        var361 = this._level.map;
                                    }
                                    if (var245 >= 0 && var245 < var361.wid && var256 >= 0 && var256 < var361.hei) {
                                        if (var245 < 0 || var245 >= var361.wid || var256 < 0 || var256 >= var361.hei || var361.collisions[var245 + var256 * var361.wid] & 1 != 0 && var361.collisions[var245 + var256 * var361.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var50 = null;
                                                } else {
                                                    var50 = this._level.map;
                                                }
                                                if (var245 >= 0 && var245 < var50.wid && var256 >= 0 && var256 < var50.hei) {
                                                    if (var50.collisions[var245 + var256 * var50.wid] & 8 != 0) {
                                                        if (var245 < 0 || var245 >= var50.wid || var256 + 1 < 0 || var256 + 1 >= var50.hei || var50.collisions[var245 + (var256 + 1) * var50.wid] & 1 != 0) {
                                                            var59 = var245 >= 0 && var245 < var50.wid && var256 - 1 >= 0 && var256 - 1 < var50.hei && var50.collisions[var245 + (var256 - 1) * var50.wid] & 512 != 0;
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
                                        if (false) {
                                            if (this._level == null) {
                                                var50 = null;
                                            } else {
                                                var50 = this._level.map;
                                            }
                                            if (var245 >= 0 && var245 < var50.wid && var256 >= 0 && var256 < var50.hei) {
                                                if (var50.collisions[var245 + var256 * var50.wid] & 8 != 0) {
                                                    if (var245 < 0 || var245 >= var50.wid || var256 + 1 < 0 || var256 + 1 >= var50.hei || var50.collisions[var245 + (var256 + 1) * var50.wid] & 1 != 0) {
                                                        var59 = var245 >= 0 && var245 < var50.wid && var256 - 1 >= 0 && var256 - 1 < var50.hei && var50.collisions[var245 + (var256 - 1) * var50.wid] & 512 != 0;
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
                                    if (!var59) {
                                        if (this._level == null) {
                                            var452 = null;
                                        } else {
                                            var452 = this._level.map;
                                        }
                                        var454 = cast(null, Int);
                                        var457 = var245 + var256 * var452.wid;
                                        if (var457 >= var452.fastSpots.length) {
                                            var60 = false;
                                        } else {
                                            var462 = var452.fastSpots[var457];
                                            if (var462 != null) {
                                                if (var454 > 31) {
                                                    var466 = var462.high;
                                                } else {
                                                    var466 = var462.low;
                                                }
                                                var60 = var466 & 1 << var454 != 0;
                                            } else {
                                                var60 = false;
                                            }
                                        }
                                    } else {
                                        var60 = true;
                                    }
                                    var471 = !var60;
                                } else {
                                    var471 = true;
                                }
                                if (var471) {
                                    var214 = false;
                                } else {
                                    var474 = var256 - var236;
                                    var475 = var245 - var223;
                                    var477 = (var474 < 0 ? -var474 : var474);
                                    var479 = (var475 < 0 ? -var475 : var475);
                                    var480 = var477 > var479;
                                    if (var477 > var479) {
                                        var257 = var236;
                                        var44 = var223;
                                        var45 = var256;
                                        var46 = var245;
                                    }
                                    if (var45 < var257) {
                                        var481 = var257;
                                        var257 = var45;
                                        var45 = var481;
                                        var482 = var44;
                                        var44 = var46;
                                        var46 = var482;
                                    }
                                    var483 = var45 - var257;
                                    var484 = var46 - var44;
                                    var486 = Math.floor((var46 - var44 < 0 ? -var484 : var484));
                                    var490 = Math.floor(var483 / 2.0);
                                    var64 = var44;
                                    var65 = (var44 < var46 ? 1 : -1);
                                    var491 = true;
                                    if (var480) {
                                        var67 = var45 + 1;
                                        for (var492 in var257...var67) {
                                            if (this._level == null) {
                                                var494 = null;
                                            } else {
                                                var494 = this._level.map;
                                            }
                                            if (var64 >= 0 && var64 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                                if (var64 >= 0 && var64 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                                    wid2 = var494.wid;
                                                    var513 = var494.collisions[var64 + var492 * var494.wid] & 1 != 0;
                                                } else {
                                                    var513 = true;
                                                }
                                                if (var513) {
                                                    wid3 = var494.wid;
                                                    if (var494.collisions[var64 + var492 * var494.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var527 = null;
                                                            } else {
                                                                var527 = this._level.map;
                                                            }
                                                            if (var64 >= 0 && var64 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                                                if (var527.collisions[var64 + var492 * var527.wid] & 8 != 0) {
                                                                    if (var64 < 0 || var64 >= var527.wid || var492 + 1 < 0 || var492 + 1 >= var527.hei || var527.collisions[var64 + (var492 + 1) * var527.wid] & 1 != 0) {
                                                                        var73 = var64 >= 0 && var64 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var64 + (var492 - 1) * var527.wid] & 512 != 0;
                                                                    } else {
                                                                        var73 = true;
                                                                    }
                                                                } else {
                                                                    var73 = false;
                                                                }
                                                            } else {
                                                                var73 = false;
                                                            }
                                                        } else {
                                                            var73 = false;
                                                        }
                                                    } else {
                                                        var73 = true;
                                                    }
                                                } else {
                                                    var73 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var527 = null;
                                                    } else {
                                                        var527 = this._level.map;
                                                    }
                                                    if (var64 >= 0 && var64 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                                        if (var527.collisions[var64 + var492 * var527.wid] & 8 != 0) {
                                                            if (var64 < 0 || var64 >= var527.wid || var492 + 1 < 0 || var492 + 1 >= var527.hei || var527.collisions[var64 + (var492 + 1) * var527.wid] & 1 != 0) {
                                                                var73 = var64 >= 0 && var64 < var527.wid && var492 - 1 >= 0 && var492 - 1 < var527.hei && var527.collisions[var64 + (var492 - 1) * var527.wid] & 512 != 0;
                                                            } else {
                                                                var73 = true;
                                                            }
                                                        } else {
                                                            var73 = false;
                                                        }
                                                    } else {
                                                        var73 = false;
                                                    }
                                                } else {
                                                    var73 = false;
                                                }
                                            }
                                            if (!var73) {
                                                if (this._level == null) {
                                                    var581 = null;
                                                } else {
                                                    var581 = this._level.map;
                                                }
                                                var583 = cast(null, Int);
                                                wid4 = var581.wid;
                                                var586 = var64 + var492 * var581.wid;
                                                if (var586 >= var581.fastSpots.length) {
                                                    var75 = false;
                                                } else {
                                                    var591 = var581.fastSpots[var586];
                                                    if (var591 != null) {
                                                        if (var583 > 31) {
                                                            var595 = var591.high;
                                                        } else {
                                                            var595 = var591.low;
                                                        }
                                                        var75 = var595 & 1 << var583 != 0;
                                                    } else {
                                                        var75 = false;
                                                    }
                                                }
                                            } else {
                                                var75 = true;
                                            }
                                            if (!var75) {
                                                var491 = false;
                                                break;
                                            }
                                            var601 = var490 - var486;
                                            var490 = var601;
                                            if (var601 < 0) {
                                                var64 += var65;
                                                var490 += var483;
                                            }
                                        }
                                    } else {
                                        var607 = var45 + 1;
                                        for (var608 in var257...var607) {
                                            if (this._level == null) {
                                                var610 = null;
                                            } else {
                                                var610 = this._level.map;
                                            }
                                            if (var608 >= 0 && var608 < var610.wid && var64 >= 0 && var64 < var610.hei) {
                                                if (var608 >= 0 && var608 < var610.wid && var64 >= 0 && var64 < var610.hei) {
                                                    wid5 = var610.wid;
                                                    var632 = var610.collisions[var608 + var64 * var610.wid] & 1 != 0;
                                                } else {
                                                    var632 = true;
                                                }
                                                if (var632) {
                                                    wid6 = var610.wid;
                                                    if (var610.collisions[var608 + var64 * var610.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var646 = null;
                                                            } else {
                                                                var646 = this._level.map;
                                                            }
                                                            if (var608 >= 0 && var608 < var646.wid && var64 >= 0 && var64 < var646.hei) {
                                                                if (var646.collisions[var608 + var64 * var646.wid] & 8 != 0) {
                                                                    if (var608 < 0 || var608 >= var646.wid || var64 + 1 < 0 || var64 + 1 >= var646.hei || var646.collisions[var608 + (var64 + 1) * var646.wid] & 1 != 0) {
                                                                        var701 = var608 >= 0 && var608 < var646.wid && var64 - 1 >= 0 && var64 - 1 < var646.hei && var646.collisions[var608 + (var64 - 1) * var646.wid] & 512 != 0;
                                                                    } else {
                                                                        var701 = true;
                                                                    }
                                                                } else {
                                                                    var701 = false;
                                                                }
                                                            } else {
                                                                var701 = false;
                                                            }
                                                        } else {
                                                            var701 = false;
                                                        }
                                                    } else {
                                                        var701 = true;
                                                    }
                                                } else {
                                                    var701 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var646 = null;
                                                    } else {
                                                        var646 = this._level.map;
                                                    }
                                                    if (var608 >= 0 && var608 < var646.wid && var64 >= 0 && var64 < var646.hei) {
                                                        if (var646.collisions[var608 + var64 * var646.wid] & 8 != 0) {
                                                            if (var608 < 0 || var608 >= var646.wid || var64 + 1 < 0 || var64 + 1 >= var646.hei || var646.collisions[var608 + (var64 + 1) * var646.wid] & 1 != 0) {
                                                                var701 = var608 >= 0 && var608 < var646.wid && var64 - 1 >= 0 && var64 - 1 < var646.hei && var646.collisions[var608 + (var64 - 1) * var646.wid] & 512 != 0;
                                                            } else {
                                                                var701 = true;
                                                            }
                                                        } else {
                                                            var701 = false;
                                                        }
                                                    } else {
                                                        var701 = false;
                                                    }
                                                } else {
                                                    var701 = false;
                                                }
                                            }
                                            if (!var701) {
                                                if (this._level == null) {
                                                    var703 = null;
                                                } else {
                                                    var703 = this._level.map;
                                                }
                                                var705 = cast(null, Int);
                                                wid7 = var703.wid;
                                                var708 = var608 + var64 * var703.wid;
                                                if (var708 >= var703.fastSpots.length) {
                                                    var711 = false;
                                                } else {
                                                    var714 = var703.fastSpots[var708];
                                                    if (var714 != null) {
                                                        if (var705 > 31) {
                                                            var718 = var714.high;
                                                        } else {
                                                            var718 = var714.low;
                                                        }
                                                        var711 = var718 & 1 << var705 != 0;
                                                    } else {
                                                        var711 = false;
                                                    }
                                                }
                                            } else {
                                                var711 = true;
                                            }
                                            if (!var711) {
                                                var491 = false;
                                                break;
                                            }
                                            var724 = var490 - var486;
                                            var490 = var724;
                                            if (var724 < 0) {
                                                var64 += var65;
                                                var490 += var483;
                                            }
                                        }
                                    }
                                    var214 = var491;
                                }
                            } else {
                                var728 = var223;
                                var729 = var236;
                                var730 = var245;
                                var731 = var256;
                                if (false) {
                                    var76 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var76 = this.isPositionEmpty;
                                }
                                if (var76(var223, var236) && var76(var245, var256)) {
                                    var735 = var256 - var236;
                                    var736 = var245 - var223;
                                    var738 = (var735 < 0 ? -var735 : var735);
                                    var740 = (var736 < 0 ? -var736 : var736);
                                    var741 = var738 > var740;
                                    if (var738 > var740) {
                                        var728 = var236;
                                        var729 = var223;
                                        var730 = var256;
                                        var731 = var245;
                                    }
                                    if (var730 < var728) {
                                        var742 = var728;
                                        var728 = var730;
                                        var730 = var742;
                                        var743 = var729;
                                        var729 = var731;
                                        var731 = var743;
                                    }
                                    var744 = var730 - var728;
                                    var745 = var731 - var729;
                                    var749 = Math.floor((var731 - var729 < 0 ? -var745 : var745));
                                    var753 = Math.floor(var744 / 2.0);
                                    var754 = var729;
                                    var755 = (var729 < var731 ? 1 : -1);
                                    var756 = true;
                                    if (var741) {
                                        var759 = var730 + 1;
                                        for (var760 in var728...var759) {
                                            if (!var76(var754, var760)) {
                                                var756 = false;
                                                break;
                                            }
                                            var763 = var753 - var749;
                                            var753 = var763;
                                            if (var763 < 0) {
                                                var754 += var755;
                                                var753 += var744;
                                            }
                                        }
                                    } else {
                                        var769 = var730 + 1;
                                        for (var770 in var728...var769) {
                                            if (!var76(var770, var754)) {
                                                var756 = false;
                                                break;
                                            }
                                            var773 = var753 - var749;
                                            var753 = var773;
                                            if (var773 < 0) {
                                                var754 += var755;
                                                var753 += var744;
                                            }
                                        }
                                    }
                                    var214 = var756;
                                } else {
                                    var214 = false;
                                }
                            }
                        }
                    } else {
                        var214 = false;
                    }
                    if (var214) {
                        this._level.fx.attackAnnounceOutOfScreen(this, null, null, this._level.viewport);
                    }
                }
                this.announced = true;
            }
            this.elapsedTime += 0.03333333333333333;
        }
    }

    public override function _isOutOfGame(): Bool {
        var var5: Room;
        var var7: LevelMap;
        var var10: Room;
        var var21: LevelMap;
        var var26: Room;
        var var28: LevelMap;
        var var33: Room;
        var var35: LevelMap;
        var var41: Room;
        var var43: LevelMap;
        var parent2: Room;
        var var49: Room;
        var var51: LevelMap;
        var var56: Room;
        var var58: LevelMap;
        var var63: Room;
        var var65: LevelMap;
        var var69: Array<Dynamic>;
        var var71: Room;
        var var73: LevelMap;
        if (pr.Game.ME == null || pr.Game.ME.hero == null) {
            return true;
        }
        var hero: en.Hero = pr.Game.ME.hero;
        if (this._level == null) {
            var5 = null;
        } else {
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            var5 = var7.getRoomAt(this.cx, this.cy);
        }
        if (hero._level == null) {
            var10 = null;
        } else {
            if (hero._level == null) {
                var21 = null;
            } else {
                var21 = hero._level.map;
            }
            var10 = var21.getRoomAt(hero.cx, hero.cy);
        }
        if (var5 != var10) {
            if (hero._level == null) {
                var26 = null;
            } else {
                if (hero._level == null) {
                    var28 = null;
                } else {
                    var28 = hero._level.map;
                }
                var26 = var28.getRoomAt(hero.cx, hero.cy);
            }
            if (var26 != null) {
                if (hero._level == null) {
                    var33 = null;
                } else {
                    if (hero._level == null) {
                        var35 = null;
                    } else {
                        var35 = hero._level.map;
                    }
                    var33 = var35.getRoomAt(hero.cx, hero.cy);
                }
                if (var33.parent != null) {
                    if (hero._level == null) {
                        var41 = null;
                    } else {
                        if (hero._level == null) {
                            var43 = null;
                        } else {
                            var43 = hero._level.map;
                        }
                        var41 = var43.getRoomAt(hero.cx, hero.cy);
                    }
                    parent2 = var41.parent;
                    if (this._level == null) {
                        var49 = null;
                    } else {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var49 = var51.getRoomAt(this.cx, this.cy);
                    }
                    if (parent2 != var49) {
                        if (hero._level == null) {
                            var56 = null;
                        } else {
                            if (hero._level == null) {
                                var58 = null;
                            } else {
                                var58 = hero._level.map;
                            }
                            var56 = var58.getRoomAt(hero.cx, hero.cy);
                        }
                        if (var56.children != null) {
                            if (hero._level == null) {
                                var63 = null;
                            } else {
                                if (hero._level == null) {
                                    var65 = null;
                                } else {
                                    var65 = hero._level.map;
                                }
                                var63 = var65.getRoomAt(hero.cx, hero.cy);
                            }
                        } else {
                            return true;
                        }
                        var69 = var63.children;
                        if (this._level == null) {
                            var71 = null;
                        } else {
                            if (this._level == null) {
                                var73 = null;
                            } else {
                                var73 = this._level.map;
                            }
                            var71 = var73.getRoomAt(this.cx, this.cy);
                        }
                        return var69.indexOf(var71, null) == -1;
                    }
                } else {
                    if (hero._level == null) {
                        var56 = null;
                    } else {
                        if (hero._level == null) {
                            var58 = null;
                        } else {
                            var58 = hero._level.map;
                        }
                        var56 = var58.getRoomAt(hero.cx, hero.cy);
                    }
                    if (var56.children != null) {
                        if (hero._level == null) {
                            var63 = null;
                        } else {
                            if (hero._level == null) {
                                var65 = null;
                            } else {
                                var65 = hero._level.map;
                            }
                            var63 = var65.getRoomAt(hero.cx, hero.cy);
                        }
                    } else {
                        return true;
                    }
                    var69 = var63.children;
                    if (this._level == null) {
                        var71 = null;
                    } else {
                        if (this._level == null) {
                            var73 = null;
                        } else {
                            var73 = this._level.map;
                        }
                        var71 = var73.getRoomAt(this.cx, this.cy);
                    }
                    return var69.indexOf(var71, null) == -1;
                }
            }
        }
        return false;
    }

    public override function getCLID(): Int {
        return en.BarrelSpawner.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var cooldown2: Float = this.cooldown;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), cooldown2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, cooldown2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var lifeSpan2: Float = this.lifeSpan;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), lifeSpan2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, lifeSpan2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var elapsedTime2: Float = this.elapsedTime;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), elapsedTime2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, elapsedTime2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var launchDir2: Int = this.launchDir;
        if (launchDir2 >= 0 && launchDir2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = launchDir2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), launchDir2);
            @:privateAccess out7.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("cooldown");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("lifeSpan");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("elapsedTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("launchDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.BarrelSpawner.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.announced = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.cooldown = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lifeSpan = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.elapsedTime = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var24: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var26: Int = input2.get(inPos2);
        if (var26 == 128) {
            var26 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.launchDir = var26;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.BarrelSpawner.__eclids;
    }
}
