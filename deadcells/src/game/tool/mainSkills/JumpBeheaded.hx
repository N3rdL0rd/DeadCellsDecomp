// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import libs.heaps.GamePad;
class JumpBeheaded extends tool.mainSkills.Jump {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.JumpBeheaded);

    public var jumpExtra: Int;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        this.jumpExtra = 0;
        super(hero, game, skillInfos);
    }

    public override function passiveFixedUpdate(): Void {
        var parent2: tool.Controller;
        var var64: Int;
        var var72: Bool;
        var var76: Int;
        var var19: Bool;
        var var88: Int;
        var var21: Bool;
        var jumpKeyDown: Bool;
        var var26: LevelMap;
        var var115: LevelMap;
        var cx2: Int;
        var var120: Int;
        var yr2: Float;
        var var27: LevelMap;
        var groundYr: Float;
        var var167: Bool;
        var var149: LevelMap;
        var var151: Int;
        var var152: Int;
        super.passiveFixedUpdate();
        if (!this.hero.controlsLocked()) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                parent2 = heroController.parent;
                if (!parent2.padIsDown(parent2.get_bindings().padA[0]) && !parent2.padIsDown(parent2.get_bindings().padB[0]) && !parent2.padIsDown(parent2.get_bindings().padC[0])) {
                    var64 = parent2.get_bindings().primary[0];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var64 >= 0) {
                        var72 = hxd.Key.isDown(var64);
                    } else {
                        var72 = false;
                    }
                    if (!var72) {
                        var76 = parent2.get_bindings().secondary[0];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var76 >= 0) {
                            var19 = hxd.Key.isDown(var76);
                        } else {
                            var19 = false;
                        }
                    } else {
                        var19 = true;
                    }
                    if (!var19) {
                        var88 = parent2.get_bindings().third[0];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var88 >= 0) {
                            var21 = hxd.Key.isDown(var88);
                        } else {
                            var21 = false;
                        }
                        jumpKeyDown = var21;
                    } else {
                        jumpKeyDown = true;
                    }
                } else {
                    jumpKeyDown = true;
                }
            } else {
                jumpKeyDown = false;
            }
        } else {
            jumpKeyDown = false;
        }
        if (jumpKeyDown && this.jumpExtra > 0) {
            this.jumpExtra--;
            var hero2: en.Hero = this.hero;
            hero2.dy -= cast(this.skillInfos.props.buff, Float);
        }
        if (this.jumpExtra > 0) {
            var hero3: en.Hero = this.hero;
            if (hero3._level != null) {
                if (hero3._level == null) {
                    var26 = null;
                } else {
                    var26 = hero3._level.map;
                }
                if (var26 != null) {
                    if (hero3._level == null) {
                        var115 = null;
                    } else {
                        var115 = hero3._level.map;
                    }
                    cx2 = hero3.cx;
                    var120 = hero3.cy + 1;
                    if (cx2 < 0 || cx2 >= var115.wid || var120 < 0 || var120 >= var115.hei || var115.collisions[cx2 + var120 * var115.wid] & 1 != 0) {
                        yr2 = hero3.yr;
                        if (hero3._level == null) {
                            var27 = null;
                        } else {
                            var27 = hero3._level.map;
                        }
                        groundYr = var27.getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr);
                        if (yr2 >= groundYr && hero3.dy == 0.0) {
                            var167 = true;
                        } else {
                            if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                                if (hero3._level == null) {
                                    var149 = null;
                                } else {
                                    var149 = hero3._level.map;
                                }
                                var151 = hero3.cx;
                                var152 = hero3.cy;
                                var167 = var151 >= 0 && var151 < var149.wid && var152 >= 0 && var152 < var149.hei && var149.collisions[var151 + var152 * var149.wid] & 512 != 0;
                            } else {
                                var167 = false;
                            }
                        }
                    } else {
                        if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                            if (hero3._level == null) {
                                var149 = null;
                            } else {
                                var149 = hero3._level.map;
                            }
                            var151 = hero3.cx;
                            var152 = hero3.cy;
                            var167 = var151 >= 0 && var151 < var149.wid && var152 >= 0 && var152 < var149.hei && var149.collisions[var151 + var152 * var149.wid] & 512 != 0;
                        } else {
                            var167 = false;
                        }
                    }
                } else {
                    var167 = false;
                }
            } else {
                var167 = false;
            }
        } else {
            var167 = false;
        }
        if (var167) {
            this.jumpExtra = 0;
        }
    }

    public override function normalJump(): Void {
        var hero3: en.Hero;
        var dy2: Float;
        var eDy: Float;
        var parent3: tool.Controller;
        var var50: Int;
        var var210: Bool;
        var var214: Int;
        var var55: Bool;
        var var226: Int;
        var var57: Bool;
        var var202: Float;
        var parent2: tool.Controller;
        var var264: Int;
        var var274: Bool;
        var var278: Int;
        var var60: Bool;
        var var290: Int;
        var var62: Bool;
        var heroCd: tool.Cooldown;
        var var335: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var parent4: tool.Controller;
        var var380: Int;
        var var389: Bool;
        var var393: Int;
        var var402: Bool;
        var var406: Int;
        var var416: Bool;
        var var376: Float;
        var parent5: tool.Controller;
        var var447: Int;
        var var457: Bool;
        var var461: Int;
        var var470: Bool;
        var var474: Int;
        var var484: Bool;
        var heroCd2: tool.Cooldown;
        var var524: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var parent6: tool.Controller;
        var var570: Int;
        var var579: Bool;
        var var583: Int;
        var var592: Bool;
        var var596: Int;
        var var606: Bool;
        var var566: Float;
        var parent7: tool.Controller;
        var var638: Int;
        var var648: Bool;
        var var652: Int;
        var var661: Bool;
        var var665: Int;
        var var675: Bool;
        var var704: Float;
        var parent8: tool.Controller;
        var parentGc: GamePad;
        var var714: Float;
        var var715: Float;
        var var718: Int;
        var device2: hxd.Pad;
        var var727: Float;
        var var732: Float;
        var var733: Float;
        var hero4: en.Hero;
        var heroCd3: tool.Cooldown;
        var var754: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var parent9: tool.Controller;
        var var800: Int;
        var var810: Bool;
        var var814: Int;
        var var824: Bool;
        var var828: Int;
        var var838: Bool;
        var var796: Float;
        var parent10: tool.Controller;
        var var870: Int;
        var var880: Bool;
        var var884: Int;
        var var893: Bool;
        var var897: Int;
        var var907: Bool;
        var var938: Float;
        var parent11: tool.Controller;
        var parentGc2: GamePad;
        var var949: Float;
        var var950: Float;
        var var957: Int;
        var device3: hxd.Pad;
        var var967: Float;
        var var972: Float;
        var var974: Float;
        var hero5: en.Hero;
        var heroCd4: tool.Cooldown;
        var var995: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        super.normalJump();
        var wasClimbingLadder: Bool = this.hero.collisionMode == CollisionMode.Ladder;
        var wasClimbingWall: Bool = this.hero.collisionMode == CollisionMode.WallGrab;
        var hero2: en.Hero = this.hero;
        if (hero2.collisionMode == CollisionMode.Ladder || hero2.collisionMode == CollisionMode.WallGrab) {
            this.hero.stopClimbing();
        }
        this.jumpExtra = cast(this.skillInfos.props.count, Int);
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        this.hero.dy = -cast(this.skillInfos.props.power, Float);
        if (this.hero.affects[61].length > 0) {
            var var125: Float = this.hero.dy - cast((cast Data.item.byId.get("Wings") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.bonus, Float);
            this.hero.dy = var125;
        }
        if (this.hero.affects[62].length > 0) {
            var var147: Float = this.hero.dy - cast((cast Data.item.byId.get("CollectorSpin") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.speed2, Float);
            this.hero.dy = var147;
        }
        for (e in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 63654) : Array<en.inter.Elevator>)) {
            if (e.dy < 0.0 && e.isSnapping(this.hero)) {
                hero3 = this.hero;
                dy2 = hero3.dy;
                eDy = e.dy;
                hero3.dy = dy2 + eDy;
            }
        }
        var consoleCmdId2: String = this.hero.getSkinInfo().consoleCmdId;
        if (consoleCmdId2 == "sklaus") {
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/xmas_jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        }
        if (wasClimbingLadder) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var var187: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController.getMovementSticks(true);
            var leftDeadZone4: Null<Float> = heroController.leftDeadZone;
            if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                parent3 = heroController.parent;
                var50 = parent3.get_bindings().primary[12];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var50 >= 0) {
                    var210 = hxd.Key.isDown(var50);
                } else {
                    var210 = false;
                }
                if (!var210) {
                    var214 = parent3.get_bindings().secondary[12];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var214 >= 0) {
                        var55 = hxd.Key.isDown(var214);
                    } else {
                        var55 = false;
                    }
                } else {
                    var55 = true;
                }
                if (!var55) {
                    var226 = parent3.get_bindings().third[12];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var226 >= 0) {
                        var57 = hxd.Key.isDown(var226);
                    } else {
                        var57 = false;
                    }
                } else {
                    var57 = true;
                }
                if (!(!var57 && !parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12])) || parent3.padIsDown(parent3.get_bindings().padC[12])) {
                    var202 = -1.0 * var187;
                } else {
                    parent2 = heroController.parent;
                    var264 = parent2.get_bindings().primary[10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var264 >= 0) {
                        var274 = hxd.Key.isDown(var264);
                    } else {
                        var274 = false;
                    }
                    if (!var274) {
                        var278 = parent2.get_bindings().secondary[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var278 >= 0) {
                            var60 = hxd.Key.isDown(var278);
                        } else {
                            var60 = false;
                        }
                    } else {
                        var60 = true;
                    }
                    if (!var60) {
                        var290 = parent2.get_bindings().third[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var290 >= 0) {
                            var62 = hxd.Key.isDown(var290);
                        } else {
                            var62 = false;
                        }
                    } else {
                        var62 = true;
                    }
                    if (!(!var62 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                        var202 = 1.0 * var187;
                    } else {
                        var202 = 0.0;
                    }
                }
            } else {
                var202 = 0.0;
            }
            if (var202 > 0.0) {
                heroCd = this.hero.cd;
                var335 = Math.ffloor(0.25 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                get2 = heroCd.fastCheck.get(736100352);
                if (get2 == null || !(var335 < get2.frames) || !false) {
                    if (var335 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            heroCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            heroCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var335;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(736100352, var335);
                            heroCd.fastCheck.set(736100352, cdInst);
                            heroCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var358: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            heroController2.getMovementSticks(true);
            var leftDeadZone5: Null<Float> = heroController2.leftDeadZone;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                parent4 = heroController2.parent;
                var380 = parent4.get_bindings().primary[12];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var380 >= 0) {
                    var389 = hxd.Key.isDown(var380);
                } else {
                    var389 = false;
                }
                if (!var389) {
                    var393 = parent4.get_bindings().secondary[12];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var393 >= 0) {
                        var402 = hxd.Key.isDown(var393);
                    } else {
                        var402 = false;
                    }
                } else {
                    var402 = true;
                }
                if (!var402) {
                    var406 = parent4.get_bindings().third[12];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var406 >= 0) {
                        var416 = hxd.Key.isDown(var406);
                    } else {
                        var416 = false;
                    }
                } else {
                    var416 = true;
                }
                if (!(!var416 && !parent4.padIsDown(parent4.get_bindings().padA[12]) && !parent4.padIsDown(parent4.get_bindings().padB[12])) || parent4.padIsDown(parent4.get_bindings().padC[12])) {
                    var376 = -1.0 * var358;
                } else {
                    parent5 = heroController2.parent;
                    var447 = parent5.get_bindings().primary[10];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var447 >= 0) {
                        var457 = hxd.Key.isDown(var447);
                    } else {
                        var457 = false;
                    }
                    if (!var457) {
                        var461 = parent5.get_bindings().secondary[10];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var461 >= 0) {
                            var470 = hxd.Key.isDown(var461);
                        } else {
                            var470 = false;
                        }
                    } else {
                        var470 = true;
                    }
                    if (!var470) {
                        var474 = parent5.get_bindings().third[10];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var474 >= 0) {
                            var484 = hxd.Key.isDown(var474);
                        } else {
                            var484 = false;
                        }
                    } else {
                        var484 = true;
                    }
                    if (!(!var484 && !parent5.padIsDown(parent5.get_bindings().padA[10]) && !parent5.padIsDown(parent5.get_bindings().padB[10])) || parent5.padIsDown(parent5.get_bindings().padC[10])) {
                        var376 = 1.0 * var358;
                    } else {
                        var376 = 0.0;
                    }
                }
            } else {
                var376 = 0.0;
            }
            if (var376 < 0.0) {
                this.hero.dy = 0.5;
                heroCd2 = this.hero.cd;
                var524 = Math.ffloor(0.35 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                get3 = heroCd2.fastCheck.get(736100352);
                if (get3 == null || !(var524 < get3.frames) || !false) {
                    if (var524 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var524;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(736100352, var524);
                            heroCd2.fastCheck.set(736100352, cdInst2);
                            heroCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
            var heroController3: tool.Controller.ControllerAccess = this.hero.controller;
            var var549: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController3.getMovementSticks(null);
            var leftDeadZone2: Null<Float> = heroController3.leftDeadZone;
            if (!heroController3.manualLock && !heroController3.parent.isLocked && (heroController3.parent.exclusiveId == null || heroController3.parent.exclusiveId == heroController3.id) && !(Sys.time() < heroController3.parent.suspendTimer)) {
                parent6 = heroController3.parent;
                var570 = parent6.get_bindings().primary[11];
                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var570 >= 0) {
                    var579 = hxd.Key.isDown(var570);
                } else {
                    var579 = false;
                }
                if (!var579) {
                    var583 = parent6.get_bindings().secondary[11];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var583 >= 0) {
                        var592 = hxd.Key.isDown(var583);
                    } else {
                        var592 = false;
                    }
                } else {
                    var592 = true;
                }
                if (!var592) {
                    var596 = parent6.get_bindings().third[11];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var596 >= 0) {
                        var606 = hxd.Key.isDown(var596);
                    } else {
                        var606 = false;
                    }
                } else {
                    var606 = true;
                }
                if (!(!var606 && !parent6.padIsDown(parent6.get_bindings().padA[11]) && !parent6.padIsDown(parent6.get_bindings().padB[11])) || parent6.padIsDown(parent6.get_bindings().padC[11])) {
                    var566 = -1.0 * var549;
                } else {
                    parent7 = heroController3.parent;
                    var638 = parent7.get_bindings().primary[13];
                    if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var638 >= 0) {
                        var648 = hxd.Key.isDown(var638);
                    } else {
                        var648 = false;
                    }
                    if (!var648) {
                        var652 = parent7.get_bindings().secondary[13];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var652 >= 0) {
                            var661 = hxd.Key.isDown(var652);
                        } else {
                            var661 = false;
                        }
                    } else {
                        var661 = true;
                    }
                    if (!var661) {
                        var665 = parent7.get_bindings().third[13];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var665 >= 0) {
                            var675 = hxd.Key.isDown(var665);
                        } else {
                            var675 = false;
                        }
                    } else {
                        var675 = true;
                    }
                    if (!(!var675 && !parent7.padIsDown(parent7.get_bindings().padA[13]) && !parent7.padIsDown(parent7.get_bindings().padB[13])) || parent7.padIsDown(parent7.get_bindings().padC[13])) {
                        var566 = 1.0 * var549;
                    } else {
                        if (heroController3.parent.gc == null) {
                            var566 = 0.0;
                        } else {
                            var704 = 0.0;
                            for (var708 in movementSticks) {
                                parent8 = heroController3.parent;
                                parentGc = heroController3.parent.gc;
                                if (leftDeadZone2 == null) {
                                    var714 = -1.0;
                                } else {
                                    var715 = cast(leftDeadZone2, Float);
                                    var714 = (var715 < 0.0 ? 0.0 : (var715 > 1.0 ? 1.0 : var715));
                                }
                                if (parentGc.device != null) {
                                    var718 = GamePad.MAPPING[var708];
                                    if (var718 > -1 && var718 < parentGc.device.values.length) {
                                        device2 = parentGc.device;
                                        var727 = parentGc.device.values[var718];
                                    } else {
                                        var727 = 0.0;
                                    }
                                    if (var714 < 0.0) {
                                        var732 = parentGc.deadZone;
                                    } else {
                                        var732 = var714;
                                    }
                                    var733 = (-var732 < var727 && var727 < var732 ? 0.0 : var727);
                                } else {
                                    var733 = 0.0;
                                }
                                var704 += var733;
                            }
                            var566 = var704 * var549;
                        }
                    }
                }
            } else {
                var566 = 0.0;
            }
            if (var566 < 0.0) {
                hero4 = this.hero;
                hero4.dx -= 0.3;
                heroCd3 = this.hero.cd;
                var754 = Math.ffloor(0.4 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                get4 = heroCd3.fastCheck.get(736100352);
                if (get4 == null || !(var754 < get4.frames) || !false) {
                    if (var754 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            heroCd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            heroCd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var754;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(736100352, var754);
                            heroCd3.fastCheck.set(736100352, cdInst3);
                            heroCd3.cdList.push(cdInst3);
                        }
                    }
                }
            }
            var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
            var var779: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController4.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = heroController4.leftDeadZone;
            if (!heroController4.manualLock && !heroController4.parent.isLocked && (heroController4.parent.exclusiveId == null || heroController4.parent.exclusiveId == heroController4.id) && !(Sys.time() < heroController4.parent.suspendTimer)) {
                parent9 = heroController4.parent;
                var800 = parent9.get_bindings().primary[11];
                if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var800 >= 0) {
                    var810 = hxd.Key.isDown(var800);
                } else {
                    var810 = false;
                }
                if (!var810) {
                    var814 = parent9.get_bindings().secondary[11];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var814 >= 0) {
                        var824 = hxd.Key.isDown(var814);
                    } else {
                        var824 = false;
                    }
                } else {
                    var824 = true;
                }
                if (!var824) {
                    var828 = parent9.get_bindings().third[11];
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var828 >= 0) {
                        var838 = hxd.Key.isDown(var828);
                    } else {
                        var838 = false;
                    }
                } else {
                    var838 = true;
                }
                if (!(!var838 && !parent9.padIsDown(parent9.get_bindings().padA[11]) && !parent9.padIsDown(parent9.get_bindings().padB[11])) || parent9.padIsDown(parent9.get_bindings().padC[11])) {
                    var796 = -1.0 * var779;
                } else {
                    parent10 = heroController4.parent;
                    var870 = parent10.get_bindings().primary[13];
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var870 >= 0) {
                        var880 = hxd.Key.isDown(var870);
                    } else {
                        var880 = false;
                    }
                    if (!var880) {
                        var884 = parent10.get_bindings().secondary[13];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var884 >= 0) {
                            var893 = hxd.Key.isDown(var884);
                        } else {
                            var893 = false;
                        }
                    } else {
                        var893 = true;
                    }
                    if (!var893) {
                        var897 = parent10.get_bindings().third[13];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var897 >= 0) {
                            var907 = hxd.Key.isDown(var897);
                        } else {
                            var907 = false;
                        }
                    } else {
                        var907 = true;
                    }
                    if (!(!var907 && !parent10.padIsDown(parent10.get_bindings().padA[13]) && !parent10.padIsDown(parent10.get_bindings().padB[13])) || parent10.padIsDown(parent10.get_bindings().padC[13])) {
                        var796 = 1.0 * var779;
                    } else {
                        if (heroController4.parent.gc == null) {
                            var796 = 0.0;
                        } else {
                            var938 = 0.0;
                            for (var942 in movementSticks2) {
                                parent11 = heroController4.parent;
                                parentGc2 = heroController4.parent.gc;
                                if (leftDeadZone3 == null) {
                                    var949 = -1.0;
                                } else {
                                    var950 = cast(leftDeadZone3, Float);
                                    var949 = (var950 < 0.0 ? 0.0 : (var950 > 1.0 ? 1.0 : var950));
                                }
                                if (parentGc2.device != null) {
                                    var957 = GamePad.MAPPING[var942];
                                    if (var957 > -1 && var957 < parentGc2.device.values.length) {
                                        device3 = parentGc2.device;
                                        var967 = parentGc2.device.values[var957];
                                    } else {
                                        var967 = 0.0;
                                    }
                                    if (var949 < 0.0) {
                                        var972 = parentGc2.deadZone;
                                    } else {
                                        var972 = var949;
                                    }
                                    var974 = (-var972 < var967 && var967 < var972 ? 0.0 : var967);
                                } else {
                                    var974 = 0.0;
                                }
                                var938 += var974;
                            }
                            var796 = var938 * var779;
                        }
                    }
                }
            } else {
                var796 = 0.0;
            }
            if (var796 > 0.0) {
                hero5 = this.hero;
                hero5.dx += 0.3;
                heroCd4 = this.hero.cd;
                var995 = Math.ffloor(0.4 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                get5 = heroCd4.fastCheck.get(736100352);
                if (get5 == null || !(var995 < get5.frames) || !false) {
                    if (var995 <= 0.0 && get5 != null) {
                        if (get5 != null) {
                            heroCd4.cdList.remove(get5);
                            get5.frames = 0.0;
                            heroCd4.fastCheck.remove(get5.k);
                        }
                    } else {
                        if (get5 != null) {
                            get5.frames = var995;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(736100352, var995);
                            heroCd4.fastCheck.set(736100352, cdInst4);
                            heroCd4.cdList.push(cdInst4);
                        }
                    }
                }
            }
        }
        if (wasClimbingWall) {
            var heroCd5: tool.Cooldown = this.hero.cd;
            var get6: tool.Cooldown.CdInst = heroCd5.fastCheck.get(1256194048 | (-this.hero.dir & 2097151));
            if (get6 != null) {
                heroCd5.cdList.remove(get6);
                get6.frames = 0.0;
                heroCd5.fastCheck.remove(get6.k);
            }
            var heroCd6: tool.Cooldown = this.hero.cd;
            var var1040: Int = 1256194048 | (this.hero.dir & 2097151);
            var var1050: Float = Math.ffloor(0.7 * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get7: tool.Cooldown.CdInst = heroCd6.fastCheck.get(var1040);
            if (get7 == null || !(var1050 < get7.frames) || !false) {
                if (var1050 <= 0.0 && get7 != null) {
                    if (get7 != null) {
                        heroCd6.cdList.remove(get7);
                        get7.frames = 0.0;
                        heroCd6.fastCheck.remove(get7.k);
                    }
                } else {
                    if (get7 != null) {
                        get7.frames = var1050;
                    } else {
                        cdInst5 = new tool.Cooldown.CdInst(var1040, var1050);
                        heroCd6.fastCheck.set(var1040, cdInst5);
                        heroCd6.cdList.push(cdInst5);
                    }
                }
            }
            this.hero.bump(-this.hero.dir * 0.6, -0.2 * this.hero.cd._getRatio(1258291200), null);
            var hero6: en.Hero = this.hero;
            var var1086: Int = (this.hero.dir * -1 >= 0 ? 1 : -1);
            if (hero6.onDirChange != null && hero6.dir != var1086) {
                hero6.onDirChange(var1086);
            }
            hero6.dir = var1086;
            var heroCd7: tool.Cooldown = this.hero.cd;
            var var1100: Float = Math.ffloor(0.3 * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get8: tool.Cooldown.CdInst = heroCd7.fastCheck.get(1260388352);
            if (get8 == null || !(var1100 < get8.frames) || !false) {
                if (var1100 <= 0.0 && get8 != null) {
                    if (get8 != null) {
                        heroCd7.cdList.remove(get8);
                        get8.frames = 0.0;
                        heroCd7.fastCheck.remove(get8.k);
                    }
                } else {
                    if (get8 != null) {
                        get8.frames = var1100;
                    } else {
                        cdInst6 = new tool.Cooldown.CdInst(1260388352, var1100);
                        heroCd7.fastCheck.set(1260388352, cdInst6);
                        heroCd7.cdList.push(cdInst6);
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return tool.mainSkills.JumpBeheaded.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var jumpExtra2: Int = this.jumpExtra;
        if (jumpExtra2 >= 0 && jumpExtra2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = jumpExtra2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), jumpExtra2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("jumpExtra");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mainSkills.JumpBeheaded.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.jumpExtra = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.jumpExtra = var8;
    }
}
