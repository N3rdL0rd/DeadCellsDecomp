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
        super.fixedUpdate();
        if (this.elapsedTime >= this.cooldown) {
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, this.cx, this.cy, false, false);
            barrel.init();
            barrel.setPosPixel((this.cx + 0.5) * 24.0, (this.cy + 1.5) * 24.0);
            var var92: Float;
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
                var barrelSpr: HSprite;
                barrelSpr = barrel.spr;
                barrelSpr.posChanged = true;
                barrelSpr.rotation = Math.PI * 0.5;
            }
            this.elapsedTime = 0.0;
            this.announced = false;
        } else {
            if (!this.announced && this.elapsedTime >= this.cooldown - 0.32) {
                var var22: Bool;
                if (this._level.viewport != null) {
                    var viewport2: Viewport;
                    viewport2 = this._level.viewport;
                    var var129: Float;
                    var129 = (this.cx + this.xr) * 24.0 - viewport2.x;
                    if (((viewport2.wid >> 1) + -25 : Float) >= (var129 < 0.0 ? -var129 : var129)) {
                        var var148: Float;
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
                    var var214: Bool;
                    if (pr.Game.ME != null && pr.Game.ME.hero != null) {
                        var hero2: en.Hero;
                        hero2 = pr.Game.ME.hero;
                        var var34: Bool;
                        if (!Std.is(hero2, en.inter.Door) && !Std.is(hero2, en.active.EtheralDoorSocle)) {
                            var34 = false;
                        } else {
                            var var33: LevelMap;
                            if (this._level == null) {
                                var33 = null;
                            } else {
                                var33 = this._level.map;
                            }
                            var cx2: Int;
                            cx2 = hero2.cx;
                            var cy2: Int;
                            cy2 = hero2.cy;
                            var34 = cx2 < 0 || cx2 >= var33.wid || cy2 < 0 || cy2 >= var33.hei || var33.collisions[cx2 + cy2 * var33.wid] & 1 != 0;
                        }
                        if (var34) {
                            var214 = super.sightCheckCase(hero2.cx - 1, hero2.cy, false, null) || super.sightCheckCase(hero2.cx + 1, hero2.cy, false, null);
                        } else {
                            var var223: Int;
                            var223 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var var236: Int;
                            var236 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var var245: Int;
                            var245 = Std.int((hero2.cx + hero2.xr) * 24.0 / 24.0);
                            var var256: Int;
                            var256 = Std.int(((hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5) / 24.0);
                            if (null != null) {
                                var var257: Int;
                                var257 = var223;
                                var var44: Int;
                                var44 = var236;
                                var var45: Int;
                                var45 = var245;
                                var var46: Int;
                                var46 = var256;
                                var var259: LevelMap;
                                if (this._level == null) {
                                    var259 = null;
                                } else {
                                    var259 = this._level.map;
                                }
                                var var36: LevelMap;
                                var var52: Bool;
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
                                var var55: Bool;
                                if (!var52) {
                                    var var345: LevelMap;
                                    if (this._level == null) {
                                        var345 = null;
                                    } else {
                                        var345 = this._level.map;
                                    }
                                    var var347: Int;
                                    var347 = cast(null, Int);
                                    var var350: Int;
                                    var350 = var223 + var236 * var345.wid;
                                    if (var350 >= var345.fastSpots.length) {
                                        var55 = false;
                                    } else {
                                        var var56: SpotFlags;
                                        var56 = var345.fastSpots[var350];
                                        if (var56 != null) {
                                            var var355: Int;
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
                                var var471: Bool;
                                if (var55) {
                                    var var361: LevelMap;
                                    if (this._level == null) {
                                        var361 = null;
                                    } else {
                                        var361 = this._level.map;
                                    }
                                    var var50: LevelMap;
                                    var var59: Bool;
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
                                    var var60: Bool;
                                    if (!var59) {
                                        var var452: LevelMap;
                                        if (this._level == null) {
                                            var452 = null;
                                        } else {
                                            var452 = this._level.map;
                                        }
                                        var var454: Int;
                                        var454 = cast(null, Int);
                                        var var457: Int;
                                        var457 = var245 + var256 * var452.wid;
                                        if (var457 >= var452.fastSpots.length) {
                                            var60 = false;
                                        } else {
                                            var var462: SpotFlags;
                                            var462 = var452.fastSpots[var457];
                                            if (var462 != null) {
                                                var var466: Int;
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
                                    var var474: Int;
                                    var474 = var256 - var236;
                                    var var475: Int;
                                    var475 = var245 - var223;
                                    var var477: Int;
                                    var477 = (var474 < 0 ? -var474 : var474);
                                    var var479: Int;
                                    var479 = (var475 < 0 ? -var475 : var475);
                                    var var480: Bool;
                                    var480 = var477 > var479;
                                    if (var477 > var479) {
                                        var257 = var236;
                                        var44 = var223;
                                        var45 = var256;
                                        var46 = var245;
                                    }
                                    if (var45 < var257) {
                                        var var481: Int;
                                        var481 = var257;
                                        var257 = var45;
                                        var45 = var481;
                                        var var482: Int;
                                        var482 = var44;
                                        var44 = var46;
                                        var46 = var482;
                                    }
                                    var var483: Int;
                                    var483 = var45 - var257;
                                    var var484: Int;
                                    var484 = var46 - var44;
                                    var var486: Int;
                                    var486 = Math.floor((var46 - var44 < 0 ? -var484 : var484));
                                    var var490: Int;
                                    var490 = Math.floor(var483 / 2.0);
                                    var var64: Int;
                                    var64 = var44;
                                    var var65: Int;
                                    var65 = (var44 < var46 ? 1 : -1);
                                    var var491: Bool;
                                    var491 = true;
                                    if (var480) {
                                        var var67: Int;
                                        var67 = var45 + 1;
                                        for (var492 in var257...var67) {
                                            var var494: LevelMap;
                                            if (this._level == null) {
                                                var494 = null;
                                            } else {
                                                var494 = this._level.map;
                                            }
                                            var var527: LevelMap;
                                            var var73: Bool;
                                            if (var64 >= 0 && var64 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                                var var513: Bool;
                                                if (var64 >= 0 && var64 < var494.wid && var492 >= 0 && var492 < var494.hei) {
                                                    var wid2: Int;
                                                    wid2 = var494.wid;
                                                    var513 = var494.collisions[var64 + var492 * var494.wid] & 1 != 0;
                                                } else {
                                                    var513 = true;
                                                }
                                                if (var513) {
                                                    var wid3: Int;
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
                                            var var75: Bool;
                                            if (!var73) {
                                                var var581: LevelMap;
                                                if (this._level == null) {
                                                    var581 = null;
                                                } else {
                                                    var581 = this._level.map;
                                                }
                                                var var583: Int;
                                                var583 = cast(null, Int);
                                                var wid4: Int;
                                                wid4 = var581.wid;
                                                var var586: Int;
                                                var586 = var64 + var492 * var581.wid;
                                                if (var586 >= var581.fastSpots.length) {
                                                    var75 = false;
                                                } else {
                                                    var var591: SpotFlags;
                                                    var591 = var581.fastSpots[var586];
                                                    if (var591 != null) {
                                                        var var595: Int;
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
                                            var var601: Int;
                                            var601 = var490 - var486;
                                            var490 = var601;
                                            if (var601 < 0) {
                                                var64 += var65;
                                                var490 += var483;
                                            }
                                        }
                                    } else {
                                        var var607: Int;
                                        var607 = var45 + 1;
                                        for (var608 in var257...var607) {
                                            var var610: LevelMap;
                                            if (this._level == null) {
                                                var610 = null;
                                            } else {
                                                var610 = this._level.map;
                                            }
                                            var var646: LevelMap;
                                            var var701: Bool;
                                            if (var608 >= 0 && var608 < var610.wid && var64 >= 0 && var64 < var610.hei) {
                                                var var632: Bool;
                                                if (var608 >= 0 && var608 < var610.wid && var64 >= 0 && var64 < var610.hei) {
                                                    var wid5: Int;
                                                    wid5 = var610.wid;
                                                    var632 = var610.collisions[var608 + var64 * var610.wid] & 1 != 0;
                                                } else {
                                                    var632 = true;
                                                }
                                                if (var632) {
                                                    var wid6: Int;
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
                                            var var711: Bool;
                                            if (!var701) {
                                                var var703: LevelMap;
                                                if (this._level == null) {
                                                    var703 = null;
                                                } else {
                                                    var703 = this._level.map;
                                                }
                                                var var705: Int;
                                                var705 = cast(null, Int);
                                                var wid7: Int;
                                                wid7 = var703.wid;
                                                var var708: Int;
                                                var708 = var608 + var64 * var703.wid;
                                                if (var708 >= var703.fastSpots.length) {
                                                    var711 = false;
                                                } else {
                                                    var var714: SpotFlags;
                                                    var714 = var703.fastSpots[var708];
                                                    if (var714 != null) {
                                                        var var718: Int;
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
                                            var var724: Int;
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
                                var var728: Int;
                                var728 = var223;
                                var var729: Int;
                                var729 = var236;
                                var var730: Int;
                                var730 = var245;
                                var var731: Int;
                                var731 = var256;
                                var var76: ((Int, Int) -> Bool);
                                if (false) {
                                    var76 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var76 = this.isPositionEmpty;
                                }
                                if (var76(var223, var236) && var76(var245, var256)) {
                                    var var735: Int;
                                    var735 = var256 - var236;
                                    var var736: Int;
                                    var736 = var245 - var223;
                                    var var738: Int;
                                    var738 = (var735 < 0 ? -var735 : var735);
                                    var var740: Int;
                                    var740 = (var736 < 0 ? -var736 : var736);
                                    var var741: Bool;
                                    var741 = var738 > var740;
                                    if (var738 > var740) {
                                        var728 = var236;
                                        var729 = var223;
                                        var730 = var256;
                                        var731 = var245;
                                    }
                                    if (var730 < var728) {
                                        var var742: Int;
                                        var742 = var728;
                                        var728 = var730;
                                        var730 = var742;
                                        var var743: Int;
                                        var743 = var729;
                                        var729 = var731;
                                        var731 = var743;
                                    }
                                    var var744: Int;
                                    var744 = var730 - var728;
                                    var var745: Int;
                                    var745 = var731 - var729;
                                    var var749: Int;
                                    var749 = Math.floor((var731 - var729 < 0 ? -var745 : var745));
                                    var var753: Int;
                                    var753 = Math.floor(var744 / 2.0);
                                    var var754: Int;
                                    var754 = var729;
                                    var var755: Int;
                                    var755 = (var729 < var731 ? 1 : -1);
                                    var var756: Bool;
                                    var756 = true;
                                    if (var741) {
                                        var var759: Int;
                                        var759 = var730 + 1;
                                        for (var760 in var728...var759) {
                                            if (!var76(var754, var760)) {
                                                var756 = false;
                                                break;
                                            }
                                            var var763: Int;
                                            var763 = var753 - var749;
                                            var753 = var763;
                                            if (var763 < 0) {
                                                var754 += var755;
                                                var753 += var744;
                                            }
                                        }
                                    } else {
                                        var var769: Int;
                                        var769 = var730 + 1;
                                        for (var770 in var728...var769) {
                                            if (!var76(var770, var754)) {
                                                var756 = false;
                                                break;
                                            }
                                            var var773: Int;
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
        if (pr.Game.ME == null || pr.Game.ME.hero == null) {
            return true;
        }
        var hero: en.Hero = pr.Game.ME.hero;
        var var5: Room;
        if (this._level == null) {
            var5 = null;
        } else {
            var var7: LevelMap;
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            var5 = var7.getRoomAt(this.cx, this.cy);
        }
        var var10: Room;
        if (hero._level == null) {
            var10 = null;
        } else {
            var var21: LevelMap;
            if (hero._level == null) {
                var21 = null;
            } else {
                var21 = hero._level.map;
            }
            var10 = var21.getRoomAt(hero.cx, hero.cy);
        }
        if (var5 != var10) {
            var var26: Room;
            if (hero._level == null) {
                var26 = null;
            } else {
                var var28: LevelMap;
                if (hero._level == null) {
                    var28 = null;
                } else {
                    var28 = hero._level.map;
                }
                var26 = var28.getRoomAt(hero.cx, hero.cy);
            }
            if (var26 != null) {
                var var33: Room;
                if (hero._level == null) {
                    var33 = null;
                } else {
                    var var35: LevelMap;
                    if (hero._level == null) {
                        var35 = null;
                    } else {
                        var35 = hero._level.map;
                    }
                    var33 = var35.getRoomAt(hero.cx, hero.cy);
                }
                var var56: Room;
                var var58: LevelMap;
                var var63: Room;
                var var65: LevelMap;
                var var69: Array<Dynamic>;
                var var71: Room;
                var var73: LevelMap;
                if (var33.parent != null) {
                    var var41: Room;
                    if (hero._level == null) {
                        var41 = null;
                    } else {
                        var var43: LevelMap;
                        if (hero._level == null) {
                            var43 = null;
                        } else {
                            var43 = hero._level.map;
                        }
                        var41 = var43.getRoomAt(hero.cx, hero.cy);
                    }
                    var parent2: Room;
                    parent2 = var41.parent;
                    var var49: Room;
                    if (this._level == null) {
                        var49 = null;
                    } else {
                        var var51: LevelMap;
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
        var var26: Int = __ctx.input.get(__ctx.inPos++);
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
