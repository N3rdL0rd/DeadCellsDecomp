// This file has been completely decompiled.
package tool.mainSkills;

import achievements.EAchievement;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib.LibGroup;

class DiveAttack extends tool.Cooldown.HeroMainSkill {
    public static var DEFAULT_HEIGHT_IGNORED: Int = 2;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.DiveAttack);

    public var heightIgnored: Int;
    public var sfxEnabled: Bool;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        this.sfxEnabled = true;
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.heroSignals.touchSignal.add(this.onOwnerTouch, null, null, null);
        this.hero.heroSignals.landSignal.add(this.onOwnerLand, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.touchSignal.remove(this.onOwnerTouch);
        this.hero.heroSignals.landSignal.remove(this.onOwnerLand);
    }

    public override function activeFixedUpdate(): Void {
        var var5: Int;
        this.hero._level.fx.fastFall(this.hero);
        var hero2: en.Hero = this.hero;
        if (this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
            var5 = cast(this.skillInfos.props.color2, Int);
        } else {
            var5 = cast(this.skillInfos.props.color, Int);
        }
        hero2.drawTrail(var5, null, null);
    }

    public override function isUsingInputs(): Bool {
        var parent3: tool.Controller;
        var var78: Int;
        var var86: Bool;
        var var90: Int;
        var var24: Bool;
        var var102: Int;
        var var26: Bool;
        var var112: Bool;
        var heroController2: tool.Controller.ControllerAccess;
        var var121: Int;
        var leftDeadZone2: Null<Float>;
        var parent4: tool.Controller;
        var var140: Int;
        var var149: Bool;
        var var153: Int;
        var var162: Bool;
        var var166: Int;
        var var33: Bool;
        var var137: Float;
        var parent2: tool.Controller;
        var var204: Int;
        var var214: Bool;
        var var218: Int;
        var var35: Bool;
        var var230: Int;
        var var37: Bool;
        var var267: Bool;
        var heroController3: tool.Controller.ControllerAccess;
        var var278: Int;
        var leftDeadZone3: Null<Float>;
        var parent5: tool.Controller;
        var var301: Int;
        var var311: Bool;
        var var315: Int;
        var var325: Bool;
        var var329: Int;
        var var339: Bool;
        var var296: Float;
        var parent6: tool.Controller;
        var var370: Int;
        var var380: Bool;
        var var384: Int;
        var var394: Bool;
        var var398: Int;
        var var408: Bool;
        var heroCd: tool.Cooldown;
        var var452: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var get3: tool.Cooldown.CdInst;
        var var474: Float;
        var heroCd2: tool.Cooldown;
        var var491: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var heroCd3: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var parent7: tool.Controller;
        var var570: Int;
        var var580: Bool;
        var var584: Int;
        var var594: Bool;
        var var598: Int;
        var var608: Bool;
        var var609: Bool;
        var heroCd4: tool.Cooldown;
        var var630: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var parent8: tool.Controller;
        var var692: Int;
        var var702: Bool;
        var var706: Int;
        var var716: Bool;
        var var720: Int;
        var var730: Bool;
        var var731: Bool;
        if (!this.isEnabled()) {
            return false;
        }
        var optionsDiveAttackBind: Int = Main.ME.options.diveAttackBind;
        switch (optionsDiveAttackBind) {
            case 0:
                var heroController: tool.Controller.ControllerAccess = this.hero.controller;
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent3 = heroController.parent;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[0]) && !parent3.padIsPressed(parent3.get_bindings().padB[0]) && !parent3.padIsPressed(parent3.get_bindings().padC[0])) {
                        var78 = parent3.get_bindings().primary[0];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var78 >= 0) {
                            var86 = hxd.Key.isPressed(var78);
                        } else {
                            var86 = false;
                        }
                        if (!var86) {
                            var90 = parent3.get_bindings().secondary[0];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var90 >= 0) {
                                var24 = hxd.Key.isPressed(var90);
                            } else {
                                var24 = false;
                            }
                        } else {
                            var24 = true;
                        }
                        if (!var24) {
                            var102 = parent3.get_bindings().third[0];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var102 >= 0) {
                                var26 = hxd.Key.isPressed(var102);
                            } else {
                                var26 = false;
                            }
                            var112 = var26;
                        } else {
                            var112 = true;
                        }
                    } else {
                        var112 = true;
                    }
                } else {
                    var112 = false;
                }
                if (var112) {
                    heroController2 = this.hero.controller;
                    var121 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController2.getMovementSticks(true);
                    leftDeadZone2 = heroController2.leftDeadZone;
                    if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                        parent4 = heroController2.parent;
                        var140 = parent4.get_bindings().primary[12];
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var140 >= 0) {
                            var149 = hxd.Key.isDown(var140);
                        } else {
                            var149 = false;
                        }
                        if (!var149) {
                            var153 = parent4.get_bindings().secondary[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var153 >= 0) {
                                var162 = hxd.Key.isDown(var153);
                            } else {
                                var162 = false;
                            }
                        } else {
                            var162 = true;
                        }
                        if (!var162) {
                            var166 = parent4.get_bindings().third[12];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var166 >= 0) {
                                var33 = hxd.Key.isDown(var166);
                            } else {
                                var33 = false;
                            }
                        } else {
                            var33 = true;
                        }
                        if (!(!var33 && !parent4.padIsDown(parent4.get_bindings().padA[12]) && !parent4.padIsDown(parent4.get_bindings().padB[12])) || parent4.padIsDown(parent4.get_bindings().padC[12])) {
                            var137 = -1.0 * var121;
                        } else {
                            parent2 = heroController2.parent;
                            var204 = parent2.get_bindings().primary[10];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var204 >= 0) {
                                var214 = hxd.Key.isDown(var204);
                            } else {
                                var214 = false;
                            }
                            if (!var214) {
                                var218 = parent2.get_bindings().secondary[10];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var218 >= 0) {
                                    var35 = hxd.Key.isDown(var218);
                                } else {
                                    var35 = false;
                                }
                            } else {
                                var35 = true;
                            }
                            if (!var35) {
                                var230 = parent2.get_bindings().third[10];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var230 >= 0) {
                                    var37 = hxd.Key.isDown(var230);
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = true;
                            }
                            if (!(!var37 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                                var137 = 1.0 * var121;
                            } else {
                                var137 = 0.0;
                            }
                        }
                    } else {
                        var137 = 0.0;
                    }
                    var267 = var137 < 0.0;
                } else {
                    var267 = false;
                }
                if (var267) {
                    return true;
                }
            case 1:
                if (!this.hero.cd.fastCheck.exists(729808896)) {
                    heroController3 = this.hero.controller;
                    var278 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    heroController3.getMovementSticks(true);
                    leftDeadZone3 = heroController3.leftDeadZone;
                    if (!heroController3.manualLock && !heroController3.parent.isLocked && (heroController3.parent.exclusiveId == null || heroController3.parent.exclusiveId == heroController3.id) && !(Sys.time() < heroController3.parent.suspendTimer)) {
                        parent5 = heroController3.parent;
                        var301 = parent5.get_bindings().primary[12];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var301 >= 0) {
                            var311 = hxd.Key.isDown(var301);
                        } else {
                            var311 = false;
                        }
                        if (!var311) {
                            var315 = parent5.get_bindings().secondary[12];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var315 >= 0) {
                                var325 = hxd.Key.isDown(var315);
                            } else {
                                var325 = false;
                            }
                        } else {
                            var325 = true;
                        }
                        if (!var325) {
                            var329 = parent5.get_bindings().third[12];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var329 >= 0) {
                                var339 = hxd.Key.isDown(var329);
                            } else {
                                var339 = false;
                            }
                        } else {
                            var339 = true;
                        }
                        if (!(!var339 && !parent5.padIsDown(parent5.get_bindings().padA[12]) && !parent5.padIsDown(parent5.get_bindings().padB[12])) || parent5.padIsDown(parent5.get_bindings().padC[12])) {
                            var296 = -1.0 * var278;
                        } else {
                            parent6 = heroController3.parent;
                            var370 = parent6.get_bindings().primary[10];
                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var370 >= 0) {
                                var380 = hxd.Key.isDown(var370);
                            } else {
                                var380 = false;
                            }
                            if (!var380) {
                                var384 = parent6.get_bindings().secondary[10];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var384 >= 0) {
                                    var394 = hxd.Key.isDown(var384);
                                } else {
                                    var394 = false;
                                }
                            } else {
                                var394 = true;
                            }
                            if (!var394) {
                                var398 = parent6.get_bindings().third[10];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var398 >= 0) {
                                    var408 = hxd.Key.isDown(var398);
                                } else {
                                    var408 = false;
                                }
                            } else {
                                var408 = true;
                            }
                            if (!(!var408 && !parent6.padIsDown(parent6.get_bindings().padA[10]) && !parent6.padIsDown(parent6.get_bindings().padB[10])) || parent6.padIsDown(parent6.get_bindings().padC[10])) {
                                var296 = 1.0 * var278;
                            } else {
                                var296 = 0.0;
                            }
                        }
                    } else {
                        var296 = 0.0;
                    }
                    if (var296 < 0.0) {
                        if (!this.hero.cd.fastCheck.exists(731906048)) {
                            heroCd = this.hero.cd;
                            var452 = Math.ffloor((0.1 + 0.1) * this.hero.cd.baseFps * 1000.0) / 1000.0;
                            get2 = heroCd.fastCheck.get(731906048);
                            if (get2 == null || var452 >= get2.frames || !false) {
                                if (var452 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        heroCd.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        heroCd.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var452;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(731906048, var452);
                                        heroCd.fastCheck.set(731906048, cdInst);
                                        heroCd.cdList.push(cdInst);
                                    }
                                }
                            }
                        } else {
                            get3 = this.hero.cd.fastCheck.get(731906048);
                            if (get3 == null) {
                                var474 = 0.0;
                            } else {
                                var474 = get3.frames;
                            }
                            if (var474 / this.hero.cd.baseFps <= 0.1) {
                                heroCd2 = this.hero.cd;
                                var491 = Math.ffloor(0.2 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                                get4 = heroCd2.fastCheck.get(729808896);
                                if (get4 == null || var491 >= get4.frames || !false) {
                                    if (var491 <= 0.0 && get4 != null) {
                                        if (get4 != null) {
                                            heroCd2.cdList.remove(get4);
                                            get4.frames = 0.0;
                                            heroCd2.fastCheck.remove(get4.k);
                                        }
                                    } else {
                                        if (get4 != null) {
                                            get4.frames = var491;
                                        } else {
                                            cdInst2 = new tool.Cooldown.CdInst(729808896, var491);
                                            heroCd2.fastCheck.set(729808896, cdInst2);
                                            heroCd2.cdList.push(cdInst2);
                                        }
                                    }
                                }
                                return true;
                            }
                        }
                    } else {
                        if (this.hero.cd.fastCheck.exists(731906048)) {
                            heroCd3 = this.hero.cd;
                            get5 = heroCd3.fastCheck.get(731906048);
                            if (get5 != null) {
                                heroCd3.cdList.remove(get5);
                                get5.frames = 0.0;
                                heroCd3.fastCheck.remove(get5.k);
                            }
                        }
                    }
                }
            case 2:
                var heroController4: tool.Controller.ControllerAccess = this.hero.controller;
                if (!heroController4.manualLock && !heroController4.parent.isLocked && (heroController4.parent.exclusiveId == null || heroController4.parent.exclusiveId == heroController4.id) && !(Sys.time() < heroController4.parent.suspendTimer)) {
                    parent7 = heroController4.parent;
                    if (!parent7.padIsPressed(parent7.get_bindings().padA[12]) && !parent7.padIsPressed(parent7.get_bindings().padB[12]) && !parent7.padIsPressed(parent7.get_bindings().padC[12])) {
                        var570 = parent7.get_bindings().primary[12];
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var570 >= 0) {
                            var580 = hxd.Key.isPressed(var570);
                        } else {
                            var580 = false;
                        }
                        if (!var580) {
                            var584 = parent7.get_bindings().secondary[12];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var584 >= 0) {
                                var594 = hxd.Key.isPressed(var584);
                            } else {
                                var594 = false;
                            }
                        } else {
                            var594 = true;
                        }
                        if (!var594) {
                            var598 = parent7.get_bindings().third[12];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var598 >= 0) {
                                var608 = hxd.Key.isPressed(var598);
                            } else {
                                var608 = false;
                            }
                            var609 = var608;
                        } else {
                            var609 = true;
                        }
                    } else {
                        var609 = true;
                    }
                } else {
                    var609 = false;
                }
                if (var609) {
                    if (this.hero.cd.fastCheck.exists(725614592)) {
                        return true;
                    }
                    heroCd4 = this.hero.cd;
                    var630 = Math.ffloor(0.25 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                    get6 = heroCd4.fastCheck.get(725614592);
                    if (get6 == null || var630 >= get6.frames || !false) {
                        if (var630 <= 0.0 && get6 != null) {
                            if (get6 != null) {
                                heroCd4.cdList.remove(get6);
                                get6.frames = 0.0;
                                heroCd4.fastCheck.remove(get6.k);
                            }
                        } else {
                            if (get6 != null) {
                                get6.frames = var630;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(725614592, var630);
                                heroCd4.fastCheck.set(725614592, cdInst3);
                                heroCd4.cdList.push(cdInst3);
                            }
                        }
                    }
                }
            case 3:
                var heroController5: tool.Controller.ControllerAccess = this.hero.controller;
                if (!heroController5.manualLock && !heroController5.parent.isLocked && (heroController5.parent.exclusiveId == null || heroController5.parent.exclusiveId == heroController5.id) && !(Sys.time() < heroController5.parent.suspendTimer)) {
                    parent8 = heroController5.parent;
                    if (!parent8.padIsPressed(parent8.get_bindings().padA[36]) && !parent8.padIsPressed(parent8.get_bindings().padB[36]) && !parent8.padIsPressed(parent8.get_bindings().padC[36])) {
                        var692 = parent8.get_bindings().primary[36];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var692 >= 0) {
                            var702 = hxd.Key.isPressed(var692);
                        } else {
                            var702 = false;
                        }
                        if (!var702) {
                            var706 = parent8.get_bindings().secondary[36];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var706 >= 0) {
                                var716 = hxd.Key.isPressed(var706);
                            } else {
                                var716 = false;
                            }
                        } else {
                            var716 = true;
                        }
                        if (!var716) {
                            var720 = parent8.get_bindings().third[36];
                            if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var720 >= 0) {
                                var730 = hxd.Key.isPressed(var720);
                            } else {
                                var730 = false;
                            }
                            var731 = var730;
                        } else {
                            var731 = true;
                        }
                    } else {
                        var731 = true;
                    }
                } else {
                    var731 = false;
                }
                if (var731) {
                    return true;
                }
            default:
                return false;
        }
        return false;
    }

    public override function canUse(): Bool {
        var hero2: en.Hero;
        var var8: LevelMap;
        var var42: LevelMap;
        var cx2: Int;
        var var44: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var68: LevelMap;
        var var70: Int;
        var var71: Int;
        var var86: Bool;
        if (super.canUse() && !this.hero.controlsLocked() && !this.hero.moveBlocked()) {
            var hero3: en.Hero = this.hero;
            if (hero3.collisionMode != CollisionMode.Ladder && hero3.collisionMode != CollisionMode.WallGrab) {
                hero2 = this.hero;
                if (hero2._level != null) {
                    if (hero2._level == null) {
                        var8 = null;
                    } else {
                        var8 = hero2._level.map;
                    }
                    if (var8 != null) {
                        if (hero2._level == null) {
                            var42 = null;
                        } else {
                            var42 = hero2._level.map;
                        }
                        cx2 = hero2.cx;
                        var44 = hero2.cy + 1;
                        if (cx2 < 0 || cx2 >= var42.wid || var44 < 0 || var44 >= var42.hei || var42.collisions[cx2 + var44 * var42.wid] & 1 != 0) {
                            yr2 = hero2.yr;
                            if (hero2._level == null) {
                                var13 = null;
                            } else {
                                var13 = hero2._level.map;
                            }
                            groundYr = var13.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                            if (yr2 >= groundYr && hero2.dy == 0.0) {
                                var23 = true;
                            } else {
                                if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                    if (hero2._level == null) {
                                        var68 = null;
                                    } else {
                                        var68 = hero2._level.map;
                                    }
                                    var70 = hero2.cx;
                                    var71 = hero2.cy;
                                    var23 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                                } else {
                                    var23 = false;
                                }
                            }
                        } else {
                            if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                                if (hero2._level == null) {
                                    var68 = null;
                                } else {
                                    var68 = hero2._level.map;
                                }
                                var70 = hero2.cx;
                                var71 = hero2.cy;
                                var23 = var70 >= 0 && var70 < var68.wid && var71 >= 0 && var71 < var68.hei && var68.collisions[var70 + var71 * var68.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        var23 = false;
                    }
                } else {
                    var23 = false;
                }
                var86 = !var23;
            } else {
                var86 = true;
            }
        } else {
            var86 = false;
        }
        if (var86) {
            if (!(this.hero.distToGroundCase() >= 1.5)) {
                if (this.hero.affects[61].length <= 0 && !this.cd.fastCheck.exists(725614592)) {
                    return this.hero.ignoreGround != null && this.hero.ignoreGround.untilY > this.hero.cy + 1;
                }
            }
            return true;
        }
        return false;
    }

    public override function onStart(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var map2: LevelMap;
        var heroCx: Int;
        var var102: Int;
        var map3: LevelMap;
        var heroCx2: Int;
        var var131: Int;
        var var50: Bool;
        super.onStart();
        var heroCd: tool.Cooldown = this.hero.cd;
        var var56: Float = Math.ffloor(0.2 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(729808896);
        if (get2 == null || var56 >= get2.frames || !false) {
            if (var56 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var56;
                } else {
                    cdInst = new tool.Cooldown.CdInst(729808896, var56);
                    heroCd.fastCheck.set(729808896, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
        this.hero.setAffectS(11, 99999.0, 0.0, null);
        var hero3: en.Hero = this.hero;
        if (hero3.collisionMode == CollisionMode.Ladder || hero3.collisionMode == CollisionMode.WallGrab) {
            this.hero.stopClimbing();
        }
        this.hero.removeAllAffects(61);
        var hero4: en.Hero = this.hero;
        hero4.dy *= 0.3;
        var hero5: en.Hero = this.hero;
        var hero2: en.Hero = this.hero;
        this.hero.bdy = 0.0;
        hero2.bdx = 0.0;
        hero5.dx = 0.0;
        this.hero.removeAllAffects(45);
        this.hero.bump(0.0, 1.0, null);
        this.hero.disableRepellingForS(2.0, null);
        if (this.sfxEnabled) {
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
            var e: Event = this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/stomp_air.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            e.holdWhile(this.isDiving, false, 0.2, null);
        }
        var var97: Int = this.heightIgnored + 1;
        for (i in 0...var97) {
            map2 = this.hero._level.map;
            heroCx = this.hero.cx;
            var102 = this.hero.cy + i;
            if (heroCx >= 0 && heroCx < map2.wid && var102 >= 0 && var102 < map2.hei) {
                if (map2.collisions[heroCx + var102 * map2.wid] & 16 != 0) {
                    this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + i };
                    break;
                }
            }
        }
        var var123: Int = this.heightIgnored + 1;
        for (i in 0...var123) {
            map3 = this.hero._level.map;
            heroCx2 = this.hero.cx;
            var131 = this.hero.cy + i;
            if (heroCx2 >= 0 && heroCx2 < map3.wid && var131 >= 0 && var131 < map3.hei) {
                if (map3.collisions[heroCx2 + var131 * map3.wid] & 8 != 0) {
                    if (heroCx2 < 0 || heroCx2 >= map3.wid || var131 + 1 < 0 || var131 + 1 >= map3.hei || map3.collisions[heroCx2 + (var131 + 1) * map3.wid] & 1 != 0) {
                        var50 = heroCx2 >= 0 && heroCx2 < map3.wid && var131 - 1 >= 0 && var131 - 1 < map3.hei && map3.collisions[heroCx2 + (var131 - 1) * map3.wid] & 512 != 0;
                    } else {
                        var50 = true;
                    }
                } else {
                    var50 = false;
                }
            } else {
                var50 = false;
            }
            if (var50) {
                this.hero.ignoreGround = { cx: this.hero.cx, untilY: this.hero.cy + i };
                break;
            }
        }
    }

    public function onOwnerLand(height: Float): Void {
        var var19: Null<Float>;
        var var152: Float;
        var color: Null<Int>;
        var hero4: en.Hero;
        var heroCx: Int;
        var hero10: en.Hero;
        var var18: Bool;
        var hero11: en.Hero;
        var map2: LevelMap;
        var hero12: en.Hero;
        var var256: Int;
        var hero13: en.Hero;
        var var259: Int;
        var wid2: Int;
        var var52: Bool;
        var hero14: en.Hero;
        var map3: LevelMap;
        var hero15: en.Hero;
        var heroCx2: Int;
        var hero16: en.Hero;
        var hero17: en.Hero;
        var heroDelayer: Delayer;
        var hero18: en.Hero;
        var hero19: en.Hero;
        var hero5: en.Hero;
        var fx2: Fx;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var301: Float;
        var cy2: Int;
        var cy3: Float;
        var var36: Float;
        var var304: Float;
        var var306: Int;
        var var319: Float;
        var dmg: Null<Float>;
        var stomperDmgMult: Float;
        var typeof2: Type.ValueType;
        var var81: String;
        var var75: Array<Float>;
        var var364: Float;
        var var371: Float;
        var var376: Float;
        var var388: Float;
        var var401: Float;
        var var419: Float;
        var var435: Float;
        var var443: Float;
        var hero20: en.Hero;
        var hero21: en.Hero;
        var var521: Bool;
        var var501: LevelMap;
        var elementCx: Int;
        var elementCy: Int;
        var wid5: Int;
        var elementCx2: Int;
        var var524: Int;
        var elementCy2: Int;
        var var536: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var545: Int;
        var cy4: Int;
        var cy5: Float;
        var yr2: Float;
        var var551: Float;
        var hei3: Float;
        var var558: Int;
        var elementCx3: Int;
        var elementCx4: Float;
        var elementXr: Float;
        var var567: Int;
        var elementCy3: Int;
        var elementCy4: Float;
        var elementYr: Float;
        var var573: Float;
        var elementHei: Float;
        var var580: Int;
        var var581: Int;
        var var582: Int;
        var var583: Int;
        var var90: Int;
        var var585: LevelMap;
        var wid3: Int;
        var var604: Bool;
        var wid6: Int;
        var var54: LevelMap;
        var var623: Array<Int>;
        var var624: Int;
        var var626: Int;
        var var628: Int;
        var var96: Bool;
        var var671: LevelMap;
        var var673: Int;
        var wid7: Int;
        var var676: Int;
        var var98: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var99: SpotFlags;
        var var683: Int;
        var var689: LevelMap;
        var wid8: Int;
        var var711: Bool;
        var wid9: Int;
        var var94: LevelMap;
        var var730: Array<Int>;
        var var731: Int;
        var var733: Int;
        var var735: Int;
        var var100: Bool;
        var var780: LevelMap;
        var var782: Int;
        var wid10: Int;
        var var785: Int;
        var var101: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var790: SpotFlags;
        var var794: Int;
        var var799: Bool;
        var var802: Int;
        var var803: Int;
        var var805: Int;
        var var807: Int;
        var var808: Bool;
        var var809: Int;
        var var810: Int;
        var var811: Int;
        var var812: Int;
        var var814: Int;
        var var818: Int;
        var var105: Int;
        var var106: Int;
        var var819: Bool;
        var var108: Int;
        var var822: LevelMap;
        var wid4: Int;
        var var841: Bool;
        var wid11: Int;
        var var855: LevelMap;
        var var861: Array<Int>;
        var var862: Int;
        var var864: Int;
        var var866: Int;
        var var114: Bool;
        var var909: LevelMap;
        var var911: Int;
        var wid12: Int;
        var var914: Int;
        var var116: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var919: SpotFlags;
        var var923: Int;
        var var929: Int;
        var var935: Int;
        var var938: LevelMap;
        var wid13: Int;
        var var960: Bool;
        var wid14: Int;
        var var974: LevelMap;
        var var980: Array<Int>;
        var var981: Int;
        var var983: Int;
        var var985: Int;
        var var1029: Bool;
        var var1031: LevelMap;
        var var1033: Int;
        var wid15: Int;
        var var1036: Int;
        var var1039: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1042: SpotFlags;
        var var1046: Int;
        var var1052: Int;
        var var1056: Int;
        var var1057: Int;
        var var1058: Int;
        var var1059: Int;
        var var117: ((Int, Int) -> Bool);
        var var1063: Int;
        var var1064: Int;
        var var1066: Int;
        var var1068: Int;
        var var1069: Bool;
        var var1070: Int;
        var var1071: Int;
        var var1072: Int;
        var var1073: Int;
        var var1077: Int;
        var var1081: Int;
        var var1082: Int;
        var var1083: Int;
        var var1084: Bool;
        var var1087: Int;
        var var1089: Bool;
        var var1091: Int;
        var var1097: Int;
        var var1099: Bool;
        var var1101: Int;
        var hero22: en.Hero;
        var brutalityTier2: Int;
        var survivalTier2: Int;
        var tacticTier2: Int;
        var var1109: Int;
        var hero23: en.Hero;
        var var1114: Array<Dynamic>;
        var alloc2: Array<Dynamic>;
        var var1116: Int;
        var a: tool.atk.AttackData;
        var e: tool.Team.TeamIterator;
        var var1127: Float;
        var var1129: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var1134: Float;
        var e2Cx: Int;
        var e2Cx2: Float;
        var e2Xr: Float;
        var var1139: Float;
        var cy6: Int;
        var cy7: Float;
        var yr3: Float;
        var var1143: Float;
        var hei2: Float;
        var var1145: Float;
        var e2Cy: Int;
        var e2Cy2: Float;
        var e2Yr: Float;
        var var1149: Float;
        var e2Hei: Float;
        var var1151: Float;
        var var1188: Bool;
        var var1168: LevelMap;
        var e2Cx3: Int;
        var e2Cy3: Int;
        var wid16: Int;
        var e2Cx4: Int;
        var var1191: Int;
        var e2Cy4: Int;
        var var1204: Bool;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var1213: Int;
        var cy8: Int;
        var cy9: Float;
        var yr4: Float;
        var var1219: Float;
        var hei4: Float;
        var var1226: Int;
        var e2Cx5: Int;
        var e2Cx6: Float;
        var e2Xr2: Float;
        var var1235: Int;
        var e2Cy5: Int;
        var e2Cy6: Float;
        var e2Yr2: Float;
        var var1241: Float;
        var e2Hei2: Float;
        var var1248: Int;
        var var1249: Int;
        var var1250: Int;
        var var1251: Int;
        var var1252: Int;
        var var1254: LevelMap;
        var wid17: Int;
        var var1276: Bool;
        var wid18: Int;
        var var1290: LevelMap;
        var var1296: Array<Int>;
        var var1297: Int;
        var var1299: Int;
        var var1301: Int;
        var var1345: Bool;
        var var1347: LevelMap;
        var var1349: Int;
        var wid19: Int;
        var var1352: Int;
        var var1355: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var1358: SpotFlags;
        var var1362: Int;
        var var1368: LevelMap;
        var wid20: Int;
        var var1390: Bool;
        var wid21: Int;
        var var1404: LevelMap;
        var var1410: Array<Int>;
        var var1411: Int;
        var var1413: Int;
        var var1415: Int;
        var var1459: Bool;
        var var1461: LevelMap;
        var var1463: Int;
        var wid22: Int;
        var var1466: Int;
        var var1469: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var1472: SpotFlags;
        var var1476: Int;
        var var1482: Bool;
        var var1485: Int;
        var var1486: Int;
        var var1488: Int;
        var var1490: Int;
        var var1491: Bool;
        var var1492: Int;
        var var1493: Int;
        var var1494: Int;
        var var1495: Int;
        var var1499: Int;
        var var1503: Int;
        var var1504: Int;
        var var1505: Int;
        var var1506: Bool;
        var var1509: Int;
        var var1512: LevelMap;
        var wid23: Int;
        var var1534: Bool;
        var wid24: Int;
        var var1548: LevelMap;
        var var1554: Array<Int>;
        var var1555: Int;
        var var1557: Int;
        var var1559: Int;
        var var1603: Bool;
        var var1605: LevelMap;
        var var1607: Int;
        var wid25: Int;
        var var1610: Int;
        var var126: Bool;
        var fastSpots8: Array<SpotFlags>;
        var var1615: SpotFlags;
        var var1619: Int;
        var var1625: Int;
        var var1631: Int;
        var var1634: LevelMap;
        var wid26: Int;
        var var1656: Bool;
        var wid27: Int;
        var var1670: LevelMap;
        var var1676: Array<Int>;
        var var1677: Int;
        var var1679: Int;
        var var1681: Int;
        var var1725: Bool;
        var var1727: LevelMap;
        var var1729: Int;
        var wid28: Int;
        var var1732: Int;
        var var1735: Bool;
        var fastSpots9: Array<SpotFlags>;
        var var1738: SpotFlags;
        var var1742: Int;
        var var1748: Int;
        var var1752: Int;
        var var1753: Int;
        var var1754: Int;
        var var1755: Int;
        var var1756: ((Int, Int) -> Bool);
        var var1760: Int;
        var var1761: Int;
        var var1763: Int;
        var var1765: Int;
        var var1766: Bool;
        var var1767: Int;
        var var1768: Int;
        var var1769: Int;
        var var1770: Int;
        var var1774: Int;
        var var1778: Int;
        var var1779: Int;
        var var1780: Int;
        var var1781: Bool;
        var var1784: Int;
        var var1786: Bool;
        var var1788: Int;
        var var1794: Int;
        var var1796: Bool;
        var var1798: Int;
        var var1807: Int;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var1811: Float;
        var e2Cx7: Int;
        var e2Cx8: Float;
        var e2Xr3: Float;
        var var1834: Float;
        var var1846: Int;
        var var1854: Int;
        var skillInfos2: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; };
        var skillInfosProps: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; };
        var affect2: Null<Float>;
        var affect3: Float;
        var diminishingFactor: Float;
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var hero30: en.Hero;
        var heroCx3: Int;
        var hero31: en.Hero;
        var hero32: en.Hero;
        var var1892: pr.Level;
        var hero33: en.Hero;
        var heroCx4: Int;
        var hero34: en.Hero;
        var heroCy: Int;
        var var1913: Float;
        var hero35: en.Hero;
        var survivalTier4: Int;
        var var1921: Int;
        var tacticTier4: Int;
        var var1926: Float;
        var infProps: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var1929: Float;
        var infProps2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDuration: Float;
        var infProps3: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hero36: en.Hero;
        var heroCx5: Int;
        var hero37: en.Hero;
        var hero38: en.Hero;
        var var1948: pr.Level;
        var hero39: en.Hero;
        var heroCx6: Int;
        var hero40: en.Hero;
        var heroCy2: Int;
        var var1967: Float;
        var hero41: en.Hero;
        var survivalTier5: Int;
        var var1975: Int;
        var tacticTier5: Int;
        var var1980: Float;
        var infProps4: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var1984: Float;
        var infProps5: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDuration2: Float;
        var infProps6: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hero42: en.Hero;
        var heroCx7: Int;
        var hero43: en.Hero;
        var hero44: en.Hero;
        var var2005: pr.Level;
        var hero45: en.Hero;
        var heroCx8: Int;
        var hero46: en.Hero;
        var heroCy3: Int;
        var var2026: Float;
        var hero47: en.Hero;
        var survivalTier6: Int;
        var var2034: Int;
        var tacticTier6: Int;
        var var2039: Float;
        var infProps7: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var2043: Float;
        var infProps8: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsDuration3: Float;
        var infProps9: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hero48: en.Hero;
        var heroCx9: Int;
        var hero49: en.Hero;
        var hero50: en.Hero;
        var var2074: pr.Level;
        var hero51: en.Hero;
        var heroCx10: Int;
        var hero52: en.Hero;
        var heroCy4: Int;
        var var2095: Float;
        var infProps10: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var2103: Float;
        var infProps11: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hero53: en.Hero;
        var heroCx11: Int;
        var hero54: en.Hero;
        var hero55: en.Hero;
        var var2119: pr.Level;
        var hero56: en.Hero;
        var heroCx12: Int;
        var hero57: en.Hero;
        var heroCy5: Int;
        var var2138: Float;
        var infProps12: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var2146: Float;
        var infProps13: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hero58: en.Hero;
        var heroCx13: Int;
        var hero59: en.Hero;
        var hero60: en.Hero;
        var var2164: pr.Level;
        var hero61: en.Hero;
        var heroCx14: Int;
        var hero62: en.Hero;
        var heroCy6: Int;
        var var2185: Float;
        var infProps14: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var var2193: Float;
        var infProps15: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var hero63: en.Hero;
        var heroRadius: Float;
        var sRadius: Float;
        var r1: Float;
        var hero64: en.Hero;
        var var2245: Float;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var2251: Float;
        var cy10: Int;
        var cy11: Float;
        var yr5: Float;
        var var2257: Float;
        var hei5: Float;
        var var2261: Float;
        var sCx: Int;
        var sCx2: Float;
        var sXr: Float;
        var var2267: Float;
        var sCy: Int;
        var sCy2: Float;
        var sYr: Float;
        var var2273: Float;
        var sHei: Float;
        var var2275: Float;
        var hero65: en.Hero;
        var hero66: en.Hero;
        var heroCx15: Int;
        var e1Cx: Int;
        var var2315: Float;
        if (!super.isActive()) {
            return;
        }
        this.hero.removeAllAffects(11);
        this.hero.setAffectS(63, 99999.0, 0.0, null);
        this.hero.enableRepelling();
        var high: Bool = height >= 1.0;
        var hasMeta: Bool = this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey");
        if (hasMeta) {
            if (high) {
                var19 = this.skillInfos.props.radius2;
            } else {
                var19 = this.skillInfos.props.radius;
            }
            var152 = cast(var19, Float) * 2.0;
        } else {
            if (high) {
                var152 = cast(this.skillInfos.props.radius2, Float);
            } else {
                var152 = cast(this.skillInfos.props.radius, Float);
            }
        }
        var r: Int = Std.int(var152);
        if (high) {
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/stomp_char2.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        } else {
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/stomp_char1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
        if (hasMeta) {
            if (high) {
                color = this.skillInfos.props.color3;
            } else {
                color = this.skillInfos.props.color2;
            }
        } else {
            color = this.skillInfos.props.color;
        }
        if (this.hero.inventory.hasEquipedAffix("DiveAttackFire")) {
            color = 16754176;
        }
        if (high) {
            var var185: Null<Float> = 0.15;
            var var187: Null<Float> = 0.1;
            if (var187 == null) {
                var187 = 0.1;
            }
            if (var185 == null) {
                var185 = 0.35;
            }
            this.hero._level.fx.customMask(cast(color, Int), cast(var185, Float), 0.04, cast(var187, Float), cast(var187, Float) * 1.5, null);
        }
        if (!this.hero._level.map.hasMarker("ReflectWater", this.hero.cx, this.hero.cy)) {
            var hero7: en.Hero = this.hero;
            var hero3: en.Hero = this.hero;
            this.hero._level.fx.landHeavy((hero7.cx + hero7.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0, null, null);
        }
        var hero8: en.Hero = this.hero;
        var hero9: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (hero8.cx + hero8.xr) * 24.0, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, cast(color, Int), 24 * r, 1.5, 1.5, null);
        this.hero._level.viewport.shakeS(0.5, 1.0, 0.3);
        var var246: Int = r + 1;
        for (ox in -r...var246) {
            hero4 = this.hero;
            heroCx = this.hero.cx;
            hero10 = this.hero;
            var18 = this.hero.sightCheckCase(heroCx + ox, this.hero.cy, false, null);
            if (var18) {
                hero11 = this.hero;
                map2 = this.hero._level.map;
                hero12 = this.hero;
                var256 = this.hero.cx + ox;
                hero13 = this.hero;
                var259 = this.hero.cy + 1;
                if (var256 >= 0 && var256 < map2.wid && var259 >= 0 && var259 < map2.hei) {
                    wid2 = map2.wid;
                    var52 = map2.collisions[var256 + var259 * map2.wid] & 1 != 0;
                } else {
                    var52 = true;
                }
            } else {
                var52 = false;
            }
            if (var52) {
                hero14 = this.hero;
                map3 = this.hero._level.map;
                hero15 = this.hero;
                heroCx2 = this.hero.cx;
                hero16 = this.hero;
                var52 = map3.hasMarker("ReflectWater", heroCx2, this.hero.cy);
                if (var52) {
                    if (ox != 0) {
                        hero17 = this.hero;
                        heroDelayer = this.hero.delayer;
                        heroDelayer.addS(null, () -> {
        var hero2: en.Hero = this.hero;
        this.hero._level.fx.waterHeavyHit((hero2.cx + hero2.xr) * 24.0 + ox * 24, this.hero.lastWaterY);
        return;
    }, (ox < 0 ? -ox : ox) * 0.1);
                    }
                } else {
                    hero18 = this.hero;
                    hero19 = this.hero;
                    hero5 = this.hero;
                    fx2 = this.hero._level.fx;
                    cx2 = hero18.cx;
                    cx3 = hero18.cx;
                    xr2 = hero18.xr;
                    var301 = (cx3 + hero18.xr) * 24.0 + ox * 24;
                    cy2 = hero19.cy;
                    cy3 = hero19.cy;
                    var36 = hero19.yr;
                    var304 = cy3 + var36;
                    var306 = cast(color, Int);
                    var36 = (high ? 1.0 : 0.7);
                    var36 *= ((ox < 0 ? -ox : ox) == r ? 0.4 : 0.7);
                    fx2.diveAttack(var301, var304 * 24.0, var306, var36);
                }
            }
        }
        if (hasMeta) {
            if (high) {
                var319 = cast(this.skillInfos.props.power2, Float) + cast(this.skillInfos.props.buff2, Float);
            } else {
                var319 = cast(this.skillInfos.props.power, Float) + cast(this.skillInfos.props.buff, Float);
            }
            dmg = var319;
        } else {
            if (high) {
                dmg = this.skillInfos.props.power2;
            } else {
                dmg = this.skillInfos.props.power;
            }
        }
        if (height >= cast(this.skillInfos.props.threshold, Float)) {
            var var336: Float = cast(dmg, Float);
            dmg = var336 * cast(this.skillInfos.props.pct, Float);
        }
        if (this.hero.inventory.hasItem("ASP_Stomper")) {
            var propsPrct: Null<Float> = (cast Data.item.byId.get("ASP_Stomper") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct;
            if (propsPrct == null) {
                stomperDmgMult = 0.0;
            } else {
                typeof2 = Type.typeof(propsPrct);
                switch (typeof2) {
                    case TInt, TFloat:
                        stomperDmgMult = cast(propsPrct, Float);
                    case TBool:
                        var52 = cast(propsPrct, Bool);
                        stomperDmgMult = (var52 == true ? 1.0 : 0.0);
                    case TClass(var72):
                        if (var72 != hl.types.ArrayBase) {
                            if (var72 != String) {
                                stomperDmgMult = 0.0;
                            } else {
                                if (propsPrct == null) {
                                    var81 = null;
                                } else {
                                    var81 = Std.string(propsPrct);
                                }
                                stomperDmgMult = cast(Std.parseInt("0x" + var81.substr(1, 999)), Int);
                            }
                        } else {
                            var75 = cast cast propsPrct;
                            if (var75.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var364 = var75[0];
                                    if (null == null) {
                                        var371 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var376 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var376;
                                        var371 = 0.9 + ((Std.int(var376) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var388 = var364 * var371;
                                    if (Type.typeof(var75[0]) == Type.ValueType.TInt) {
                                        var401 = Std.int((var388 > 0.0 ? var388 + 0.5 : (var388 < 0.0 ? var388 - 0.5 : 0.0)));
                                    } else {
                                        var401 = var388;
                                    }
                                    stomperDmgMult = var401;
                                } else {
                                    stomperDmgMult = var75[0];
                                }
                            } else {
                                if (false) {
                                    stomperDmgMult = (var75[0] + var75[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var419 = var75[0];
                                        stomperDmgMult = var419 + Math.random() * (var75[1] - var419);
                                    } else {
                                        var435 = var75[0];
                                        var443 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var443;
                                        stomperDmgMult = var435 + ((Std.int(var443) & 1073741823) : Int) % 10007 / 10007.0 * (var75[1] - var435);
                                    }
                                }
                            }
                        }
                    default:
                        stomperDmgMult = 0.0;
                }
            }
        } else {
            stomperDmgMult = 1.0;
        }
        var var471: Float = cast(dmg, Float);
        dmg = var471 * stomperDmgMult;
        for (element in this.hero._level.listCurrentQuadElements) {
            hero20 = this.hero;
            if (this.hero.cx - 2 < element.cx && element.cx < this.hero.cx + 2 && (element.cy == this.hero.cy + 1 || element.cy == this.hero.cy)) {
                var18 = element.isBreakableByHero();
                if (var18) {
                    hero21 = this.hero;
                    var52 = Std.is(element, en.inter.Door);
                    if (!var52 && !Std.is(element, en.active.EtheralDoorSocle)) {
                        var521 = false;
                    } else {
                        if (hero21._level == null) {
                            var501 = null;
                        } else {
                            var501 = hero21._level.map;
                        }
                        elementCx = element.cx;
                        elementCy = element.cy;
                        if (elementCx >= 0 && elementCx < var501.wid && elementCy >= 0 && elementCy < var501.hei) {
                            wid5 = var501.wid;
                            var521 = var501.collisions[elementCx + elementCy * var501.wid] & 1 != 0;
                        } else {
                            var521 = true;
                        }
                    }
                    if (var521) {
                        elementCx2 = element.cx;
                        var524 = (element.cx : Int) - 1;
                        elementCy2 = element.cy;
                        var536 = hero21.sightCheckCase(var524, element.cy, false, null) || hero21.sightCheckCase(element.cx + 1, element.cy, false, null);
                    } else {
                        cx4 = hero21.cx;
                        cx5 = hero21.cx;
                        xr3 = hero21.xr;
                        var545 = Std.int((cx5 + hero21.xr) * 24.0 / 24.0);
                        cy4 = hero21.cy;
                        cy5 = hero21.cy;
                        yr2 = hero21.yr;
                        var551 = (cy5 + hero21.yr) * 24.0;
                        hei3 = hero21.hei;
                        var558 = Std.int((var551 - hero21.hei * 0.5) / 24.0);
                        elementCx3 = element.cx;
                        elementCx4 = element.cx;
                        elementXr = element.xr;
                        var567 = Std.int((elementCx4 + element.xr) * 24.0 / 24.0);
                        elementCy3 = element.cy;
                        elementCy4 = element.cy;
                        elementYr = element.yr;
                        var573 = (elementCy4 + element.yr) * 24.0;
                        elementHei = element.hei;
                        var580 = Std.int((var573 - element.hei * 0.5) / 24.0);
                        if (null != null) {
                            var581 = var545;
                            var582 = var558;
                            var583 = var567;
                            var90 = var580;
                            if (hero21._level == null) {
                                var585 = null;
                            } else {
                                var585 = hero21._level.map;
                            }
                            if (var545 >= 0 && var545 < var585.wid && var558 >= 0 && var558 < var585.hei) {
                                if (var545 >= 0 && var545 < var585.wid && var558 >= 0 && var558 < var585.hei) {
                                    wid3 = var585.wid;
                                    var604 = var585.collisions[var545 + var558 * var585.wid] & 1 != 0;
                                } else {
                                    var604 = true;
                                }
                                if (var604) {
                                    wid6 = var585.wid;
                                    if (var585.collisions[var545 + var558 * var585.wid] & 4 == 0) {
                                        if (false) {
                                            if (hero21._level == null) {
                                                var54 = null;
                                            } else {
                                                var54 = hero21._level.map;
                                            }
                                            if (var545 >= 0 && var545 < var54.wid && var558 >= 0 && var558 < var54.hei) {
                                                var623 = var54.collisions;
                                                var624 = var54.wid;
                                                var626 = var545 + var558 * var624;
                                                var628 = var623[var626];
                                                if (var628 & 8 != 0) {
                                                    if (var545 < 0 || var545 >= var54.wid || var558 + 1 < 0 || var558 + 1 >= var54.hei || var54.collisions[var545 + (var558 + 1) * var54.wid] & 1 != 0) {
                                                        var96 = var545 >= 0 && var545 < var54.wid && var558 - 1 >= 0 && var558 - 1 < var54.hei && var54.collisions[var545 + (var558 - 1) * var54.wid] & 512 != 0;
                                                    } else {
                                                        var96 = true;
                                                    }
                                                } else {
                                                    var96 = false;
                                                }
                                            } else {
                                                var96 = false;
                                            }
                                        } else {
                                            var96 = false;
                                        }
                                    } else {
                                        var96 = true;
                                    }
                                } else {
                                    var96 = true;
                                }
                            } else {
                                if (false) {
                                    if (hero21._level == null) {
                                        var54 = null;
                                    } else {
                                        var54 = hero21._level.map;
                                    }
                                    if (var545 >= 0 && var545 < var54.wid && var558 >= 0 && var558 < var54.hei) {
                                        var623 = var54.collisions;
                                        var624 = var54.wid;
                                        var626 = var545 + var558 * var624;
                                        var628 = var623[var626];
                                        if (var628 & 8 != 0) {
                                            if (var545 < 0 || var545 >= var54.wid || var558 + 1 < 0 || var558 + 1 >= var54.hei || var54.collisions[var545 + (var558 + 1) * var54.wid] & 1 != 0) {
                                                var96 = var545 >= 0 && var545 < var54.wid && var558 - 1 >= 0 && var558 - 1 < var54.hei && var54.collisions[var545 + (var558 - 1) * var54.wid] & 512 != 0;
                                            } else {
                                                var96 = true;
                                            }
                                        } else {
                                            var96 = false;
                                        }
                                    } else {
                                        var96 = false;
                                    }
                                } else {
                                    var96 = false;
                                }
                            }
                            if (!var96) {
                                if (hero21._level == null) {
                                    var671 = null;
                                } else {
                                    var671 = hero21._level.map;
                                }
                                var673 = cast(null, Int);
                                wid7 = var671.wid;
                                var676 = var545 + var558 * var671.wid;
                                if (var676 >= var671.fastSpots.length) {
                                    var98 = false;
                                } else {
                                    fastSpots2 = cast var671.fastSpots;
                                    var99 = var671.fastSpots[var676];
                                    if (var99 != null) {
                                        if (var673 > 31) {
                                            var683 = var99.high;
                                        } else {
                                            var683 = var99.low;
                                        }
                                        var98 = var683 & 1 << var673 != 0;
                                    } else {
                                        var98 = false;
                                    }
                                }
                            } else {
                                var98 = true;
                            }
                            if (var98) {
                                if (hero21._level == null) {
                                    var689 = null;
                                } else {
                                    var689 = hero21._level.map;
                                }
                                if (var567 >= 0 && var567 < var689.wid && var580 >= 0 && var580 < var689.hei) {
                                    if (var567 >= 0 && var567 < var689.wid && var580 >= 0 && var580 < var689.hei) {
                                        wid8 = var689.wid;
                                        var711 = var689.collisions[var567 + var580 * var689.wid] & 1 != 0;
                                    } else {
                                        var711 = true;
                                    }
                                    if (var711) {
                                        wid9 = var689.wid;
                                        if (var689.collisions[var567 + var580 * var689.wid] & 4 == 0) {
                                            if (false) {
                                                if (hero21._level == null) {
                                                    var94 = null;
                                                } else {
                                                    var94 = hero21._level.map;
                                                }
                                                if (var567 >= 0 && var567 < var94.wid && var580 >= 0 && var580 < var94.hei) {
                                                    var730 = var94.collisions;
                                                    var731 = var94.wid;
                                                    var733 = var567 + var580 * var731;
                                                    var735 = var730[var733];
                                                    if (var735 & 8 != 0) {
                                                        if (var567 < 0 || var567 >= var94.wid || var580 + 1 < 0 || var580 + 1 >= var94.hei || var94.collisions[var567 + (var580 + 1) * var94.wid] & 1 != 0) {
                                                            var100 = var567 >= 0 && var567 < var94.wid && var580 - 1 >= 0 && var580 - 1 < var94.hei && var94.collisions[var567 + (var580 - 1) * var94.wid] & 512 != 0;
                                                        } else {
                                                            var100 = true;
                                                        }
                                                    } else {
                                                        var100 = false;
                                                    }
                                                } else {
                                                    var100 = false;
                                                }
                                            } else {
                                                var100 = false;
                                            }
                                        } else {
                                            var100 = true;
                                        }
                                    } else {
                                        var100 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (hero21._level == null) {
                                            var94 = null;
                                        } else {
                                            var94 = hero21._level.map;
                                        }
                                        if (var567 >= 0 && var567 < var94.wid && var580 >= 0 && var580 < var94.hei) {
                                            var730 = var94.collisions;
                                            var731 = var94.wid;
                                            var733 = var567 + var580 * var731;
                                            var735 = var730[var733];
                                            if (var735 & 8 != 0) {
                                                if (var567 < 0 || var567 >= var94.wid || var580 + 1 < 0 || var580 + 1 >= var94.hei || var94.collisions[var567 + (var580 + 1) * var94.wid] & 1 != 0) {
                                                    var100 = var567 >= 0 && var567 < var94.wid && var580 - 1 >= 0 && var580 - 1 < var94.hei && var94.collisions[var567 + (var580 - 1) * var94.wid] & 512 != 0;
                                                } else {
                                                    var100 = true;
                                                }
                                            } else {
                                                var100 = false;
                                            }
                                        } else {
                                            var100 = false;
                                        }
                                    } else {
                                        var100 = false;
                                    }
                                }
                                if (!var100) {
                                    if (hero21._level == null) {
                                        var780 = null;
                                    } else {
                                        var780 = hero21._level.map;
                                    }
                                    var782 = cast(null, Int);
                                    wid10 = var780.wid;
                                    var785 = var567 + var580 * var780.wid;
                                    if (var785 >= var780.fastSpots.length) {
                                        var101 = false;
                                    } else {
                                        fastSpots3 = cast var780.fastSpots;
                                        var790 = var780.fastSpots[var785];
                                        if (var790 != null) {
                                            if (var782 > 31) {
                                                var794 = var790.high;
                                            } else {
                                                var794 = var790.low;
                                            }
                                            var101 = var794 & 1 << var782 != 0;
                                        } else {
                                            var101 = false;
                                        }
                                    }
                                } else {
                                    var101 = true;
                                }
                                var799 = !var101;
                            } else {
                                var799 = true;
                            }
                            if (var799) {
                                var536 = false;
                            } else {
                                var802 = var580 - var558;
                                var803 = var567 - var545;
                                var805 = (var802 < 0 ? -var802 : var802);
                                var807 = (var803 < 0 ? -var803 : var803);
                                var808 = var805 > var807;
                                if (var805 > var807) {
                                    var581 = var558;
                                    var582 = var545;
                                    var583 = var580;
                                    var90 = var567;
                                }
                                if (var583 < var581) {
                                    var809 = var581;
                                    var581 = var583;
                                    var583 = var809;
                                    var810 = var582;
                                    var582 = var90;
                                    var90 = var810;
                                }
                                var811 = var583 - var581;
                                var812 = var90 - var582;
                                var814 = Math.floor((var90 - var582 < 0 ? -var812 : var812));
                                var818 = Math.floor(var811 / 2.0);
                                var105 = var582;
                                var106 = (var582 < var90 ? 1 : -1);
                                var819 = true;
                                if (var808) {
                                    var108 = var583 + 1;
                                    for (var820 in var581...var108) {
                                        if (hero21._level == null) {
                                            var822 = null;
                                        } else {
                                            var822 = hero21._level.map;
                                        }
                                        if (var105 >= 0 && var105 < var822.wid && var820 >= 0 && var820 < var822.hei) {
                                            if (var105 >= 0 && var105 < var822.wid && var820 >= 0 && var820 < var822.hei) {
                                                wid4 = var822.wid;
                                                var841 = var822.collisions[var105 + var820 * var822.wid] & 1 != 0;
                                            } else {
                                                var841 = true;
                                            }
                                            if (var841) {
                                                wid11 = var822.wid;
                                                if (var822.collisions[var105 + var820 * var822.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (hero21._level == null) {
                                                            var855 = null;
                                                        } else {
                                                            var855 = hero21._level.map;
                                                        }
                                                        if (var105 >= 0 && var105 < var855.wid && var820 >= 0 && var820 < var855.hei) {
                                                            var861 = var855.collisions;
                                                            var862 = var855.wid;
                                                            var864 = var105 + var820 * var862;
                                                            var866 = var861[var864];
                                                            if (var866 & 8 != 0) {
                                                                if (var105 < 0 || var105 >= var855.wid || var820 + 1 < 0 || var820 + 1 >= var855.hei || var855.collisions[var105 + (var820 + 1) * var855.wid] & 1 != 0) {
                                                                    var114 = var105 >= 0 && var105 < var855.wid && var820 - 1 >= 0 && var820 - 1 < var855.hei && var855.collisions[var105 + (var820 - 1) * var855.wid] & 512 != 0;
                                                                } else {
                                                                    var114 = true;
                                                                }
                                                            } else {
                                                                var114 = false;
                                                            }
                                                        } else {
                                                            var114 = false;
                                                        }
                                                    } else {
                                                        var114 = false;
                                                    }
                                                } else {
                                                    var114 = true;
                                                }
                                            } else {
                                                var114 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (hero21._level == null) {
                                                    var855 = null;
                                                } else {
                                                    var855 = hero21._level.map;
                                                }
                                                if (var105 >= 0 && var105 < var855.wid && var820 >= 0 && var820 < var855.hei) {
                                                    var861 = var855.collisions;
                                                    var862 = var855.wid;
                                                    var864 = var105 + var820 * var862;
                                                    var866 = var861[var864];
                                                    if (var866 & 8 != 0) {
                                                        if (var105 < 0 || var105 >= var855.wid || var820 + 1 < 0 || var820 + 1 >= var855.hei || var855.collisions[var105 + (var820 + 1) * var855.wid] & 1 != 0) {
                                                            var114 = var105 >= 0 && var105 < var855.wid && var820 - 1 >= 0 && var820 - 1 < var855.hei && var855.collisions[var105 + (var820 - 1) * var855.wid] & 512 != 0;
                                                        } else {
                                                            var114 = true;
                                                        }
                                                    } else {
                                                        var114 = false;
                                                    }
                                                } else {
                                                    var114 = false;
                                                }
                                            } else {
                                                var114 = false;
                                            }
                                        }
                                        if (!var114) {
                                            if (hero21._level == null) {
                                                var909 = null;
                                            } else {
                                                var909 = hero21._level.map;
                                            }
                                            var911 = cast(null, Int);
                                            wid12 = var909.wid;
                                            var914 = var105 + var820 * var909.wid;
                                            if (var914 >= var909.fastSpots.length) {
                                                var116 = false;
                                            } else {
                                                fastSpots4 = cast var909.fastSpots;
                                                var919 = var909.fastSpots[var914];
                                                if (var919 != null) {
                                                    if (var911 > 31) {
                                                        var923 = var919.high;
                                                    } else {
                                                        var923 = var919.low;
                                                    }
                                                    var116 = var923 & 1 << var911 != 0;
                                                } else {
                                                    var116 = false;
                                                }
                                            }
                                        } else {
                                            var116 = true;
                                        }
                                        if (!var116) {
                                            var819 = false;
                                            break;
                                        }
                                        var929 = var818 - var814;
                                        var818 = var929;
                                        if (var929 < 0) {
                                            var105 += var106;
                                            var818 += var811;
                                        }
                                    }
                                } else {
                                    var935 = var583 + 1;
                                    for (var936 in var581...var935) {
                                        if (hero21._level == null) {
                                            var938 = null;
                                        } else {
                                            var938 = hero21._level.map;
                                        }
                                        if (var936 >= 0 && var936 < var938.wid && var105 >= 0 && var105 < var938.hei) {
                                            if (var936 >= 0 && var936 < var938.wid && var105 >= 0 && var105 < var938.hei) {
                                                wid13 = var938.wid;
                                                var960 = var938.collisions[var936 + var105 * var938.wid] & 1 != 0;
                                            } else {
                                                var960 = true;
                                            }
                                            if (var960) {
                                                wid14 = var938.wid;
                                                if (var938.collisions[var936 + var105 * var938.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (hero21._level == null) {
                                                            var974 = null;
                                                        } else {
                                                            var974 = hero21._level.map;
                                                        }
                                                        if (var936 >= 0 && var936 < var974.wid && var105 >= 0 && var105 < var974.hei) {
                                                            var980 = var974.collisions;
                                                            var981 = var974.wid;
                                                            var983 = var936 + var105 * var981;
                                                            var985 = var980[var983];
                                                            if (var985 & 8 != 0) {
                                                                if (var936 < 0 || var936 >= var974.wid || var105 + 1 < 0 || var105 + 1 >= var974.hei || var974.collisions[var936 + (var105 + 1) * var974.wid] & 1 != 0) {
                                                                    var1029 = var936 >= 0 && var936 < var974.wid && var105 - 1 >= 0 && var105 - 1 < var974.hei && var974.collisions[var936 + (var105 - 1) * var974.wid] & 512 != 0;
                                                                } else {
                                                                    var1029 = true;
                                                                }
                                                            } else {
                                                                var1029 = false;
                                                            }
                                                        } else {
                                                            var1029 = false;
                                                        }
                                                    } else {
                                                        var1029 = false;
                                                    }
                                                } else {
                                                    var1029 = true;
                                                }
                                            } else {
                                                var1029 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (hero21._level == null) {
                                                    var974 = null;
                                                } else {
                                                    var974 = hero21._level.map;
                                                }
                                                if (var936 >= 0 && var936 < var974.wid && var105 >= 0 && var105 < var974.hei) {
                                                    var980 = var974.collisions;
                                                    var981 = var974.wid;
                                                    var983 = var936 + var105 * var981;
                                                    var985 = var980[var983];
                                                    if (var985 & 8 != 0) {
                                                        if (var936 < 0 || var936 >= var974.wid || var105 + 1 < 0 || var105 + 1 >= var974.hei || var974.collisions[var936 + (var105 + 1) * var974.wid] & 1 != 0) {
                                                            var1029 = var936 >= 0 && var936 < var974.wid && var105 - 1 >= 0 && var105 - 1 < var974.hei && var974.collisions[var936 + (var105 - 1) * var974.wid] & 512 != 0;
                                                        } else {
                                                            var1029 = true;
                                                        }
                                                    } else {
                                                        var1029 = false;
                                                    }
                                                } else {
                                                    var1029 = false;
                                                }
                                            } else {
                                                var1029 = false;
                                            }
                                        }
                                        if (!var1029) {
                                            if (hero21._level == null) {
                                                var1031 = null;
                                            } else {
                                                var1031 = hero21._level.map;
                                            }
                                            var1033 = cast(null, Int);
                                            wid15 = var1031.wid;
                                            var1036 = var936 + var105 * var1031.wid;
                                            if (var1036 >= var1031.fastSpots.length) {
                                                var1039 = false;
                                            } else {
                                                fastSpots5 = cast var1031.fastSpots;
                                                var1042 = var1031.fastSpots[var1036];
                                                if (var1042 != null) {
                                                    if (var1033 > 31) {
                                                        var1046 = var1042.high;
                                                    } else {
                                                        var1046 = var1042.low;
                                                    }
                                                    var1039 = var1046 & 1 << var1033 != 0;
                                                } else {
                                                    var1039 = false;
                                                }
                                            }
                                        } else {
                                            var1039 = true;
                                        }
                                        if (!var1039) {
                                            var819 = false;
                                            break;
                                        }
                                        var1052 = var818 - var814;
                                        var818 = var1052;
                                        if (var1052 < 0) {
                                            var105 += var106;
                                            var818 += var811;
                                        }
                                    }
                                }
                                var536 = var819;
                            }
                        } else {
                            var1056 = var545;
                            var1057 = var558;
                            var1058 = var567;
                            var1059 = var580;
                            if (false) {
                                var117 = hero21.isPositionEmptyWithoutOneWay;
                            } else {
                                var117 = hero21.isPositionEmpty;
                            }
                            if (var117(var545, var558) && var117(var567, var580)) {
                                var1063 = var580 - var558;
                                var1064 = var567 - var545;
                                var1066 = (var1063 < 0 ? -var1063 : var1063);
                                var1068 = (var1064 < 0 ? -var1064 : var1064);
                                var1069 = var1066 > var1068;
                                if (var1066 > var1068) {
                                    var1056 = var558;
                                    var1057 = var545;
                                    var1058 = var580;
                                    var1059 = var567;
                                }
                                if (var1058 < var1056) {
                                    var1070 = var1056;
                                    var1056 = var1058;
                                    var1058 = var1070;
                                    var1071 = var1057;
                                    var1057 = var1059;
                                    var1059 = var1071;
                                }
                                var1072 = var1058 - var1056;
                                var1073 = var1059 - var1057;
                                var1077 = Math.floor((var1059 - var1057 < 0 ? -var1073 : var1073));
                                var1081 = Math.floor(var1072 / 2.0);
                                var1082 = var1057;
                                var1083 = (var1057 < var1059 ? 1 : -1);
                                var1084 = true;
                                if (var1069) {
                                    var1087 = var1058 + 1;
                                    for (var1088 in var1056...var1087) {
                                        var1089 = var117(var1082, var1088);
                                        if (!var1089) {
                                            var1084 = false;
                                            break;
                                        }
                                        var1091 = var1081 - var1077;
                                        var1081 = var1091;
                                        if (var1091 < 0) {
                                            var1082 += var1083;
                                            var1081 += var1072;
                                        }
                                    }
                                } else {
                                    var1097 = var1058 + 1;
                                    for (var1098 in var1056...var1097) {
                                        var1099 = var117(var1098, var1082);
                                        if (!var1099) {
                                            var1084 = false;
                                            break;
                                        }
                                        var1101 = var1081 - var1077;
                                        var1081 = var1101;
                                        if (var1101 < 0) {
                                            var1082 += var1083;
                                            var1081 += var1072;
                                        }
                                    }
                                }
                                var536 = var1084;
                            } else {
                                var536 = false;
                            }
                        }
                    }
                } else {
                    var536 = false;
                }
                if (var536) {
                    hero22 = this.hero;
                    brutalityTier2 = hero22.brutalityTier;
                    survivalTier2 = hero22.survivalTier;
                    tacticTier2 = hero22.tacticTier;
                    if (tacticTier2 < survivalTier2) {
                        var1109 = survivalTier2;
                    } else {
                        var1109 = tacticTier2;
                    }
                    hero23 = this.hero;
                    var1114 = [dmg];
                    alloc2 = cast hl.types.ArrayDyn.alloc((@:privateAccess (cast var1114 : hl.types.ArrayDyn).array), true);
                    if (var1109 < brutalityTier2) {
                        var1116 = brutalityTier2;
                    } else {
                        var1116 = var1109;
                    }
                    a = tool.atk.AttackUtils.createFromHero(hero23, alloc2, var1116);
                    a.addTag(18);
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, element);
                }
            }
        }
        var hero24: en.Hero = this.hero;
        if (hero24._team == null) {
            e = null;
        } else {
            var var1121: tool.Team = hero24._team;
            e = var1121.opponentsIterator.reset(var1121);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            var hero25: en.Hero = this.hero;
            var18 = e2.canBeHitBy(this.hero);
            if (var18) {
                var hero26: en.Hero = this.hero;
                if (e2 == null) {
                    var1127 = 99999.0;
                } else {
                    if (e2 == null) {
                        var1129 = 99999.0;
                    } else {
                        cx6 = hero26.cx;
                        cx7 = hero26.cx;
                        xr4 = hero26.xr;
                        var1134 = cx7 + hero26.xr;
                        e2Cx = e2.cx;
                        e2Cx2 = e2.cx;
                        e2Xr = e2.xr;
                        var1139 = var1134 - (e2Cx2 + e2.xr);
                        cy6 = hero26.cy;
                        cy7 = hero26.cy;
                        yr3 = hero26.yr;
                        var1143 = cy7 + hero26.yr;
                        hei2 = hero26.hei;
                        var1145 = var1143 - 0.020833333333333332 * hero26.hei;
                        e2Cy = e2.cy;
                        e2Cy2 = e2.cy;
                        e2Yr = e2.yr;
                        var1149 = e2Cy2 + e2.yr;
                        e2Hei = e2.hei;
                        var1151 = var1149 - 0.020833333333333332 * e2.hei;
                        var1129 = var1139 * var1139 + (var1145 - var1151) * (var1145 - var1151);
                    }
                    var1127 = Math.sqrt(var1129);
                }
                var52 = var1127 <= r + 1;
            } else {
                var52 = false;
            }
            if (var52) {
                var hero27: en.Hero = this.hero;
                var52 = false;
                var is2: Bool = Std.is(e2, en.inter.Door);
                if (!is2 && !Std.is(e2, en.active.EtheralDoorSocle)) {
                    var1188 = false;
                } else {
                    if (hero27._level == null) {
                        var1168 = null;
                    } else {
                        var1168 = hero27._level.map;
                    }
                    e2Cx3 = e2.cx;
                    e2Cy3 = e2.cy;
                    if (e2Cx3 >= 0 && e2Cx3 < var1168.wid && e2Cy3 >= 0 && e2Cy3 < var1168.hei) {
                        wid16 = var1168.wid;
                        var1188 = var1168.collisions[e2Cx3 + e2Cy3 * var1168.wid] & 1 != 0;
                    } else {
                        var1188 = true;
                    }
                }
                if (var1188) {
                    e2Cx4 = e2.cx;
                    var1191 = e2.cx - 1;
                    e2Cy4 = e2.cy;
                    var1204 = hero27.sightCheckCase(var1191, e2.cy, false, null) || hero27.sightCheckCase(e2.cx + 1, e2.cy, false, null);
                } else {
                    cx8 = hero27.cx;
                    cx9 = hero27.cx;
                    xr5 = hero27.xr;
                    var1213 = Std.int((cx9 + hero27.xr) * 24.0 / 24.0);
                    cy8 = hero27.cy;
                    cy9 = hero27.cy;
                    yr4 = hero27.yr;
                    var1219 = (cy9 + hero27.yr) * 24.0;
                    hei4 = hero27.hei;
                    var1226 = Std.int((var1219 - hero27.hei * 0.5) / 24.0);
                    e2Cx5 = e2.cx;
                    e2Cx6 = e2.cx;
                    e2Xr2 = e2.xr;
                    var1235 = Std.int((e2Cx6 + e2.xr) * 24.0 / 24.0);
                    e2Cy5 = e2.cy;
                    e2Cy6 = e2.cy;
                    e2Yr2 = e2.yr;
                    var1241 = (e2Cy6 + e2.yr) * 24.0;
                    e2Hei2 = e2.hei;
                    var1248 = Std.int((var1241 - e2.hei * 0.5) / 24.0);
                    if (null != null) {
                        var1249 = var1213;
                        var1250 = var1226;
                        var1251 = var1235;
                        var1252 = var1248;
                        if (hero27._level == null) {
                            var1254 = null;
                        } else {
                            var1254 = hero27._level.map;
                        }
                        if (var1213 >= 0 && var1213 < var1254.wid && var1226 >= 0 && var1226 < var1254.hei) {
                            if (var1213 >= 0 && var1213 < var1254.wid && var1226 >= 0 && var1226 < var1254.hei) {
                                wid17 = var1254.wid;
                                var1276 = var1254.collisions[var1213 + var1226 * var1254.wid] & 1 != 0;
                            } else {
                                var1276 = true;
                            }
                            if (var1276) {
                                wid18 = var1254.wid;
                                if (var1254.collisions[var1213 + var1226 * var1254.wid] & 4 == 0) {
                                    if (false) {
                                        if (hero27._level == null) {
                                            var1290 = null;
                                        } else {
                                            var1290 = hero27._level.map;
                                        }
                                        if (var1213 >= 0 && var1213 < var1290.wid && var1226 >= 0 && var1226 < var1290.hei) {
                                            var1296 = var1290.collisions;
                                            var1297 = var1290.wid;
                                            var1299 = var1213 + var1226 * var1297;
                                            var1301 = var1296[var1299];
                                            if (var1301 & 8 != 0) {
                                                if (var1213 < 0 || var1213 >= var1290.wid || var1226 + 1 < 0 || var1226 + 1 >= var1290.hei || var1290.collisions[var1213 + (var1226 + 1) * var1290.wid] & 1 != 0) {
                                                    var1345 = var1213 >= 0 && var1213 < var1290.wid && var1226 - 1 >= 0 && var1226 - 1 < var1290.hei && var1290.collisions[var1213 + (var1226 - 1) * var1290.wid] & 512 != 0;
                                                } else {
                                                    var1345 = true;
                                                }
                                            } else {
                                                var1345 = false;
                                            }
                                        } else {
                                            var1345 = false;
                                        }
                                    } else {
                                        var1345 = false;
                                    }
                                } else {
                                    var1345 = true;
                                }
                            } else {
                                var1345 = true;
                            }
                        } else {
                            if (false) {
                                if (hero27._level == null) {
                                    var1290 = null;
                                } else {
                                    var1290 = hero27._level.map;
                                }
                                if (var1213 >= 0 && var1213 < var1290.wid && var1226 >= 0 && var1226 < var1290.hei) {
                                    var1296 = var1290.collisions;
                                    var1297 = var1290.wid;
                                    var1299 = var1213 + var1226 * var1297;
                                    var1301 = var1296[var1299];
                                    if (var1301 & 8 != 0) {
                                        if (var1213 < 0 || var1213 >= var1290.wid || var1226 + 1 < 0 || var1226 + 1 >= var1290.hei || var1290.collisions[var1213 + (var1226 + 1) * var1290.wid] & 1 != 0) {
                                            var1345 = var1213 >= 0 && var1213 < var1290.wid && var1226 - 1 >= 0 && var1226 - 1 < var1290.hei && var1290.collisions[var1213 + (var1226 - 1) * var1290.wid] & 512 != 0;
                                        } else {
                                            var1345 = true;
                                        }
                                    } else {
                                        var1345 = false;
                                    }
                                } else {
                                    var1345 = false;
                                }
                            } else {
                                var1345 = false;
                            }
                        }
                        if (!var1345) {
                            if (hero27._level == null) {
                                var1347 = null;
                            } else {
                                var1347 = hero27._level.map;
                            }
                            var1349 = cast(null, Int);
                            wid19 = var1347.wid;
                            var1352 = var1213 + var1226 * var1347.wid;
                            if (var1352 >= var1347.fastSpots.length) {
                                var1355 = false;
                            } else {
                                fastSpots6 = cast var1347.fastSpots;
                                var1358 = var1347.fastSpots[var1352];
                                if (var1358 != null) {
                                    if (var1349 > 31) {
                                        var1362 = var1358.high;
                                    } else {
                                        var1362 = var1358.low;
                                    }
                                    var1355 = var1362 & 1 << var1349 != 0;
                                } else {
                                    var1355 = false;
                                }
                            }
                        } else {
                            var1355 = true;
                        }
                        if (var1355) {
                            if (hero27._level == null) {
                                var1368 = null;
                            } else {
                                var1368 = hero27._level.map;
                            }
                            if (var1235 >= 0 && var1235 < var1368.wid && var1248 >= 0 && var1248 < var1368.hei) {
                                if (var1235 >= 0 && var1235 < var1368.wid && var1248 >= 0 && var1248 < var1368.hei) {
                                    wid20 = var1368.wid;
                                    var1390 = var1368.collisions[var1235 + var1248 * var1368.wid] & 1 != 0;
                                } else {
                                    var1390 = true;
                                }
                                if (var1390) {
                                    wid21 = var1368.wid;
                                    if (var1368.collisions[var1235 + var1248 * var1368.wid] & 4 == 0) {
                                        if (false) {
                                            if (hero27._level == null) {
                                                var1404 = null;
                                            } else {
                                                var1404 = hero27._level.map;
                                            }
                                            if (var1235 >= 0 && var1235 < var1404.wid && var1248 >= 0 && var1248 < var1404.hei) {
                                                var1410 = var1404.collisions;
                                                var1411 = var1404.wid;
                                                var1413 = var1235 + var1248 * var1411;
                                                var1415 = var1410[var1413];
                                                if (var1415 & 8 != 0) {
                                                    if (var1235 < 0 || var1235 >= var1404.wid || var1248 + 1 < 0 || var1248 + 1 >= var1404.hei || var1404.collisions[var1235 + (var1248 + 1) * var1404.wid] & 1 != 0) {
                                                        var1459 = var1235 >= 0 && var1235 < var1404.wid && var1248 - 1 >= 0 && var1248 - 1 < var1404.hei && var1404.collisions[var1235 + (var1248 - 1) * var1404.wid] & 512 != 0;
                                                    } else {
                                                        var1459 = true;
                                                    }
                                                } else {
                                                    var1459 = false;
                                                }
                                            } else {
                                                var1459 = false;
                                            }
                                        } else {
                                            var1459 = false;
                                        }
                                    } else {
                                        var1459 = true;
                                    }
                                } else {
                                    var1459 = true;
                                }
                            } else {
                                if (false) {
                                    if (hero27._level == null) {
                                        var1404 = null;
                                    } else {
                                        var1404 = hero27._level.map;
                                    }
                                    if (var1235 >= 0 && var1235 < var1404.wid && var1248 >= 0 && var1248 < var1404.hei) {
                                        var1410 = var1404.collisions;
                                        var1411 = var1404.wid;
                                        var1413 = var1235 + var1248 * var1411;
                                        var1415 = var1410[var1413];
                                        if (var1415 & 8 != 0) {
                                            if (var1235 < 0 || var1235 >= var1404.wid || var1248 + 1 < 0 || var1248 + 1 >= var1404.hei || var1404.collisions[var1235 + (var1248 + 1) * var1404.wid] & 1 != 0) {
                                                var1459 = var1235 >= 0 && var1235 < var1404.wid && var1248 - 1 >= 0 && var1248 - 1 < var1404.hei && var1404.collisions[var1235 + (var1248 - 1) * var1404.wid] & 512 != 0;
                                            } else {
                                                var1459 = true;
                                            }
                                        } else {
                                            var1459 = false;
                                        }
                                    } else {
                                        var1459 = false;
                                    }
                                } else {
                                    var1459 = false;
                                }
                            }
                            if (!var1459) {
                                if (hero27._level == null) {
                                    var1461 = null;
                                } else {
                                    var1461 = hero27._level.map;
                                }
                                var1463 = cast(null, Int);
                                wid22 = var1461.wid;
                                var1466 = var1235 + var1248 * var1461.wid;
                                if (var1466 >= var1461.fastSpots.length) {
                                    var1469 = false;
                                } else {
                                    fastSpots7 = cast var1461.fastSpots;
                                    var1472 = var1461.fastSpots[var1466];
                                    if (var1472 != null) {
                                        if (var1463 > 31) {
                                            var1476 = var1472.high;
                                        } else {
                                            var1476 = var1472.low;
                                        }
                                        var1469 = var1476 & 1 << var1463 != 0;
                                    } else {
                                        var1469 = false;
                                    }
                                }
                            } else {
                                var1469 = true;
                            }
                            var1482 = !var1469;
                        } else {
                            var1482 = true;
                        }
                        if (var1482) {
                            var1204 = false;
                        } else {
                            var1485 = var1248 - var1226;
                            var1486 = var1235 - var1213;
                            var1488 = (var1485 < 0 ? -var1485 : var1485);
                            var1490 = (var1486 < 0 ? -var1486 : var1486);
                            var1491 = var1488 > var1490;
                            if (var1488 > var1490) {
                                var1249 = var1226;
                                var1250 = var1213;
                                var1251 = var1248;
                                var1252 = var1235;
                            }
                            if (var1251 < var1249) {
                                var1492 = var1249;
                                var1249 = var1251;
                                var1251 = var1492;
                                var1493 = var1250;
                                var1250 = var1252;
                                var1252 = var1493;
                            }
                            var1494 = var1251 - var1249;
                            var1495 = var1252 - var1250;
                            var1499 = Math.floor((var1252 - var1250 < 0 ? -var1495 : var1495));
                            var1503 = Math.floor(var1494 / 2.0);
                            var1504 = var1250;
                            var1505 = (var1250 < var1252 ? 1 : -1);
                            var1506 = true;
                            if (var1491) {
                                var1509 = var1251 + 1;
                                for (var1510 in var1249...var1509) {
                                    if (hero27._level == null) {
                                        var1512 = null;
                                    } else {
                                        var1512 = hero27._level.map;
                                    }
                                    if (var1504 >= 0 && var1504 < var1512.wid && var1510 >= 0 && var1510 < var1512.hei) {
                                        if (var1504 >= 0 && var1504 < var1512.wid && var1510 >= 0 && var1510 < var1512.hei) {
                                            wid23 = var1512.wid;
                                            var1534 = var1512.collisions[var1504 + var1510 * var1512.wid] & 1 != 0;
                                        } else {
                                            var1534 = true;
                                        }
                                        if (var1534) {
                                            wid24 = var1512.wid;
                                            if (var1512.collisions[var1504 + var1510 * var1512.wid] & 4 == 0) {
                                                if (false) {
                                                    if (hero27._level == null) {
                                                        var1548 = null;
                                                    } else {
                                                        var1548 = hero27._level.map;
                                                    }
                                                    if (var1504 >= 0 && var1504 < var1548.wid && var1510 >= 0 && var1510 < var1548.hei) {
                                                        var1554 = var1548.collisions;
                                                        var1555 = var1548.wid;
                                                        var1557 = var1504 + var1510 * var1555;
                                                        var1559 = var1554[var1557];
                                                        if (var1559 & 8 != 0) {
                                                            if (var1504 < 0 || var1504 >= var1548.wid || var1510 + 1 < 0 || var1510 + 1 >= var1548.hei || var1548.collisions[var1504 + (var1510 + 1) * var1548.wid] & 1 != 0) {
                                                                var1603 = var1504 >= 0 && var1504 < var1548.wid && var1510 - 1 >= 0 && var1510 - 1 < var1548.hei && var1548.collisions[var1504 + (var1510 - 1) * var1548.wid] & 512 != 0;
                                                            } else {
                                                                var1603 = true;
                                                            }
                                                        } else {
                                                            var1603 = false;
                                                        }
                                                    } else {
                                                        var1603 = false;
                                                    }
                                                } else {
                                                    var1603 = false;
                                                }
                                            } else {
                                                var1603 = true;
                                            }
                                        } else {
                                            var1603 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (hero27._level == null) {
                                                var1548 = null;
                                            } else {
                                                var1548 = hero27._level.map;
                                            }
                                            if (var1504 >= 0 && var1504 < var1548.wid && var1510 >= 0 && var1510 < var1548.hei) {
                                                var1554 = var1548.collisions;
                                                var1555 = var1548.wid;
                                                var1557 = var1504 + var1510 * var1555;
                                                var1559 = var1554[var1557];
                                                if (var1559 & 8 != 0) {
                                                    if (var1504 < 0 || var1504 >= var1548.wid || var1510 + 1 < 0 || var1510 + 1 >= var1548.hei || var1548.collisions[var1504 + (var1510 + 1) * var1548.wid] & 1 != 0) {
                                                        var1603 = var1504 >= 0 && var1504 < var1548.wid && var1510 - 1 >= 0 && var1510 - 1 < var1548.hei && var1548.collisions[var1504 + (var1510 - 1) * var1548.wid] & 512 != 0;
                                                    } else {
                                                        var1603 = true;
                                                    }
                                                } else {
                                                    var1603 = false;
                                                }
                                            } else {
                                                var1603 = false;
                                            }
                                        } else {
                                            var1603 = false;
                                        }
                                    }
                                    if (!var1603) {
                                        if (hero27._level == null) {
                                            var1605 = null;
                                        } else {
                                            var1605 = hero27._level.map;
                                        }
                                        var1607 = cast(null, Int);
                                        wid25 = var1605.wid;
                                        var1610 = var1504 + var1510 * var1605.wid;
                                        if (var1610 >= var1605.fastSpots.length) {
                                            var126 = false;
                                        } else {
                                            fastSpots8 = cast var1605.fastSpots;
                                            var1615 = var1605.fastSpots[var1610];
                                            if (var1615 != null) {
                                                if (var1607 > 31) {
                                                    var1619 = var1615.high;
                                                } else {
                                                    var1619 = var1615.low;
                                                }
                                                var126 = var1619 & 1 << var1607 != 0;
                                            } else {
                                                var126 = false;
                                            }
                                        }
                                    } else {
                                        var126 = true;
                                    }
                                    if (!var126) {
                                        var1506 = false;
                                        break;
                                    }
                                    var1625 = var1503 - var1499;
                                    var1503 = var1625;
                                    if (var1625 < 0) {
                                        var1504 += var1505;
                                        var1503 += var1494;
                                    }
                                }
                            } else {
                                var1631 = var1251 + 1;
                                for (var1632 in var1249...var1631) {
                                    if (hero27._level == null) {
                                        var1634 = null;
                                    } else {
                                        var1634 = hero27._level.map;
                                    }
                                    if (var1632 >= 0 && var1632 < var1634.wid && var1504 >= 0 && var1504 < var1634.hei) {
                                        if (var1632 >= 0 && var1632 < var1634.wid && var1504 >= 0 && var1504 < var1634.hei) {
                                            wid26 = var1634.wid;
                                            var1656 = var1634.collisions[var1632 + var1504 * var1634.wid] & 1 != 0;
                                        } else {
                                            var1656 = true;
                                        }
                                        if (var1656) {
                                            wid27 = var1634.wid;
                                            if (var1634.collisions[var1632 + var1504 * var1634.wid] & 4 == 0) {
                                                if (false) {
                                                    if (hero27._level == null) {
                                                        var1670 = null;
                                                    } else {
                                                        var1670 = hero27._level.map;
                                                    }
                                                    if (var1632 >= 0 && var1632 < var1670.wid && var1504 >= 0 && var1504 < var1670.hei) {
                                                        var1676 = var1670.collisions;
                                                        var1677 = var1670.wid;
                                                        var1679 = var1632 + var1504 * var1677;
                                                        var1681 = var1676[var1679];
                                                        if (var1681 & 8 != 0) {
                                                            if (var1632 < 0 || var1632 >= var1670.wid || var1504 + 1 < 0 || var1504 + 1 >= var1670.hei || var1670.collisions[var1632 + (var1504 + 1) * var1670.wid] & 1 != 0) {
                                                                var1725 = var1632 >= 0 && var1632 < var1670.wid && var1504 - 1 >= 0 && var1504 - 1 < var1670.hei && var1670.collisions[var1632 + (var1504 - 1) * var1670.wid] & 512 != 0;
                                                            } else {
                                                                var1725 = true;
                                                            }
                                                        } else {
                                                            var1725 = false;
                                                        }
                                                    } else {
                                                        var1725 = false;
                                                    }
                                                } else {
                                                    var1725 = false;
                                                }
                                            } else {
                                                var1725 = true;
                                            }
                                        } else {
                                            var1725 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (hero27._level == null) {
                                                var1670 = null;
                                            } else {
                                                var1670 = hero27._level.map;
                                            }
                                            if (var1632 >= 0 && var1632 < var1670.wid && var1504 >= 0 && var1504 < var1670.hei) {
                                                var1676 = var1670.collisions;
                                                var1677 = var1670.wid;
                                                var1679 = var1632 + var1504 * var1677;
                                                var1681 = var1676[var1679];
                                                if (var1681 & 8 != 0) {
                                                    if (var1632 < 0 || var1632 >= var1670.wid || var1504 + 1 < 0 || var1504 + 1 >= var1670.hei || var1670.collisions[var1632 + (var1504 + 1) * var1670.wid] & 1 != 0) {
                                                        var1725 = var1632 >= 0 && var1632 < var1670.wid && var1504 - 1 >= 0 && var1504 - 1 < var1670.hei && var1670.collisions[var1632 + (var1504 - 1) * var1670.wid] & 512 != 0;
                                                    } else {
                                                        var1725 = true;
                                                    }
                                                } else {
                                                    var1725 = false;
                                                }
                                            } else {
                                                var1725 = false;
                                            }
                                        } else {
                                            var1725 = false;
                                        }
                                    }
                                    if (!var1725) {
                                        if (hero27._level == null) {
                                            var1727 = null;
                                        } else {
                                            var1727 = hero27._level.map;
                                        }
                                        var1729 = cast(null, Int);
                                        wid28 = var1727.wid;
                                        var1732 = var1632 + var1504 * var1727.wid;
                                        if (var1732 >= var1727.fastSpots.length) {
                                            var1735 = false;
                                        } else {
                                            fastSpots9 = cast var1727.fastSpots;
                                            var1738 = var1727.fastSpots[var1732];
                                            if (var1738 != null) {
                                                if (var1729 > 31) {
                                                    var1742 = var1738.high;
                                                } else {
                                                    var1742 = var1738.low;
                                                }
                                                var1735 = var1742 & 1 << var1729 != 0;
                                            } else {
                                                var1735 = false;
                                            }
                                        }
                                    } else {
                                        var1735 = true;
                                    }
                                    if (!var1735) {
                                        var1506 = false;
                                        break;
                                    }
                                    var1748 = var1503 - var1499;
                                    var1503 = var1748;
                                    if (var1748 < 0) {
                                        var1504 += var1505;
                                        var1503 += var1494;
                                    }
                                }
                            }
                            var1204 = var1506;
                        }
                    } else {
                        var1752 = var1213;
                        var1753 = var1226;
                        var1754 = var1235;
                        var1755 = var1248;
                        if (false) {
                            var1756 = hero27.isPositionEmptyWithoutOneWay;
                        } else {
                            var1756 = hero27.isPositionEmpty;
                        }
                        if (var1756(var1213, var1226) && var1756(var1235, var1248)) {
                            var1760 = var1248 - var1226;
                            var1761 = var1235 - var1213;
                            var1763 = (var1760 < 0 ? -var1760 : var1760);
                            var1765 = (var1761 < 0 ? -var1761 : var1761);
                            var1766 = var1763 > var1765;
                            if (var1763 > var1765) {
                                var1752 = var1226;
                                var1753 = var1213;
                                var1754 = var1248;
                                var1755 = var1235;
                            }
                            if (var1754 < var1752) {
                                var1767 = var1752;
                                var1752 = var1754;
                                var1754 = var1767;
                                var1768 = var1753;
                                var1753 = var1755;
                                var1755 = var1768;
                            }
                            var1769 = var1754 - var1752;
                            var1770 = var1755 - var1753;
                            var1774 = Math.floor((var1755 - var1753 < 0 ? -var1770 : var1770));
                            var1778 = Math.floor(var1769 / 2.0);
                            var1779 = var1753;
                            var1780 = (var1753 < var1755 ? 1 : -1);
                            var1781 = true;
                            if (var1766) {
                                var1784 = var1754 + 1;
                                for (var1785 in var1752...var1784) {
                                    var1786 = var1756(var1779, var1785);
                                    if (!var1786) {
                                        var1781 = false;
                                        break;
                                    }
                                    var1788 = var1778 - var1774;
                                    var1778 = var1788;
                                    if (var1788 < 0) {
                                        var1779 += var1780;
                                        var1778 += var1769;
                                    }
                                }
                            } else {
                                var1794 = var1754 + 1;
                                for (var1795 in var1752...var1794) {
                                    var1796 = var1756(var1795, var1779);
                                    if (!var1796) {
                                        var1781 = false;
                                        break;
                                    }
                                    var1798 = var1778 - var1774;
                                    var1778 = var1798;
                                    if (var1798 < 0) {
                                        var1779 += var1780;
                                        var1778 += var1769;
                                    }
                                }
                            }
                            var1204 = var1781;
                        } else {
                            var1204 = false;
                        }
                    }
                }
            } else {
                var52 = false;
                var1204 = false;
            }
            if (var1204) {
                e2.setAffectS(16, 0.7, 0.0, null);
                var hero28: en.Hero = this.hero;
                if (e2 == null) {
                    var1807 = hero28.dir;
                } else {
                    cx10 = hero28.cx;
                    cx11 = hero28.cx;
                    xr6 = hero28.xr;
                    var1811 = cx11 + hero28.xr;
                    e2Cx7 = e2.cx;
                    e2Cx8 = e2.cx;
                    e2Xr3 = e2.xr;
                    var1807 = ((e2Cx8 + e2.xr) * 24.0 < var1811 * 24.0 ? -1 : 1);
                }
                var var1820: Float = var1807;
                var52 = cast(null, Bool);
                if (var52) {
                    var1834 = (0.2 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
                } else {
                    var1834 = 0.2 + Math.random() * 0.09999999999999998;
                }
                e2.bump(var1820 * var1834, 0.0, null);
                var hero29: en.Hero = this.hero;
                var brutalityTier3: Int = hero29.brutalityTier;
                var survivalTier3: Int = hero29.survivalTier;
                var tacticTier3: Int = hero29.tacticTier;
                if (tacticTier3 < survivalTier3) {
                    var1846 = survivalTier3;
                } else {
                    var1846 = tacticTier3;
                }
                var hero6: en.Hero = this.hero;
                var var1851: Array<Dynamic> = [dmg];
                var52 = true;
                var alloc3: Array<Dynamic> = cast hl.types.ArrayDyn.alloc((@:privateAccess (cast var1851 : hl.types.ArrayDyn).array), true);
                if (var1846 < brutalityTier3) {
                    var1854 = brutalityTier3;
                } else {
                    var1854 = var1846;
                }
                a = tool.atk.AttackUtils.createFromHero(hero6, alloc3, var1854);
                a.addTag(18);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e2);
                if (high && a.isSuccess()) {
                    skillInfos2 = this.skillInfos;
                    skillInfosProps = this.skillInfos.props;
                    affect2 = skillInfosProps.affect;
                    affect3 = cast(skillInfosProps.affect, Float);
                    diminishingFactor = e2.getDiminishingFactor(9, 3, 6, null);
                    e2.setAffectS(8, affect3 * diminishingFactor, 0.0, null);
                }
            }
        }
        var18 = this.hero.inventory.hasEquipedAffix("DiveAttackFire");
        if (var18) {
            inf = Data.affix.byId.get("DiveAttackFire");
            for (dx in -4...5) {
                hero30 = this.hero;
                heroCx3 = this.hero.cx;
                hero31 = this.hero;
                var18 = this.hero.sightCheckCase(heroCx3 + dx, this.hero.cy + -1, false, null);
                if (var18) {
                    hero32 = this.hero;
                    var1892 = this.hero._level;
                    hero33 = this.hero;
                    heroCx4 = this.hero.cx;
                    hero34 = this.hero;
                    heroCy = this.hero.cy;
                    var18 = cast(null, Bool);
                    if (var18) {
                        var1913 = (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1);
                    } else {
                        var1913 = 0.8 + Math.random() * 0.3999999999999999;
                    }
                    hero35 = this.hero;
                    survivalTier4 = hero35.survivalTier;
                    var1921 = hero35.brutalityTier + hero35.survivalTier;
                    tacticTier4 = hero35.tacticTier;
                    var1926 = (var1921 + hero35.tacticTier) / 3.0;
                    infProps = inf.props;
                    var1929 = var1913 * cast(inf.props.aoeDuration, Float);
                    infProps2 = inf.props;
                    propsDuration = cast(inf.props.duration, Float);
                    infProps3 = inf.props;
                    var1892.addAreaAffectS(heroCx4 + dx, heroCy + -1, var1929, 88, propsDuration, Const.scaleHeroValueToTier(inf.props.dps, Std.int(var1926)), null);
                }
                hero36 = this.hero;
                heroCx5 = this.hero.cx;
                hero37 = this.hero;
                var18 = this.hero.sightCheckCase(heroCx5 + dx, this.hero.cy, false, null);
                if (var18) {
                    hero38 = this.hero;
                    var1948 = this.hero._level;
                    hero39 = this.hero;
                    heroCx6 = this.hero.cx;
                    hero40 = this.hero;
                    heroCy2 = this.hero.cy;
                    var18 = cast(null, Bool);
                    if (var18) {
                        var1967 = (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1);
                    } else {
                        var1967 = 0.8 + Math.random() * 0.3999999999999999;
                    }
                    hero41 = this.hero;
                    survivalTier5 = hero41.survivalTier;
                    var1975 = hero41.brutalityTier + hero41.survivalTier;
                    tacticTier5 = hero41.tacticTier;
                    var1980 = (var1975 + hero41.tacticTier) / 3.0;
                    infProps4 = inf.props;
                    var1984 = var1967 * cast(inf.props.aoeDuration, Float);
                    infProps5 = inf.props;
                    propsDuration2 = cast(inf.props.duration, Float);
                    infProps6 = inf.props;
                    var1948.addAreaAffectS(heroCx6 + dx, heroCy2, var1984, 88, propsDuration2, Const.scaleHeroValueToTier(inf.props.dps, Std.int(var1980)), null);
                }
                hero42 = this.hero;
                heroCx7 = this.hero.cx;
                hero43 = this.hero;
                var18 = this.hero.sightCheckCase(heroCx7 + dx, this.hero.cy + 1, false, null);
                if (var18) {
                    hero44 = this.hero;
                    var2005 = this.hero._level;
                    hero45 = this.hero;
                    heroCx8 = this.hero.cx;
                    hero46 = this.hero;
                    heroCy3 = this.hero.cy;
                    var18 = cast(null, Bool);
                    if (var18) {
                        var2026 = (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1);
                    } else {
                        var2026 = 0.8 + Math.random() * 0.3999999999999999;
                    }
                    hero47 = this.hero;
                    survivalTier6 = hero47.survivalTier;
                    var2034 = hero47.brutalityTier + hero47.survivalTier;
                    tacticTier6 = hero47.tacticTier;
                    var2039 = (var2034 + hero47.tacticTier) / 3.0;
                    infProps7 = inf.props;
                    var2043 = var2026 * cast(inf.props.aoeDuration, Float);
                    infProps8 = inf.props;
                    propsDuration3 = cast(inf.props.duration, Float);
                    infProps9 = inf.props;
                    var2005.addAreaAffectS(heroCx8 + dx, heroCy3 + 1, var2043, 88, propsDuration3, Const.scaleHeroValueToTier(inf.props.dps, Std.int(var2039)), null);
                }
            }
        }
        var18 = this.hero.inventory.hasEquipedAffix("DiveAttackOil");
        if (var18) {
            inf = Data.affix.byId.get("DiveAttackOil");
            for (dx in -4...5) {
                hero48 = this.hero;
                heroCx9 = this.hero.cx;
                hero49 = this.hero;
                var18 = this.hero.sightCheckCase(heroCx9 + dx, this.hero.cy + -1, false, null);
                if (var18) {
                    hero50 = this.hero;
                    var2074 = this.hero._level;
                    hero51 = this.hero;
                    heroCx10 = this.hero.cx;
                    hero52 = this.hero;
                    heroCy4 = this.hero.cy;
                    var18 = cast(null, Bool);
                    if (var18) {
                        var2095 = (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1);
                    } else {
                        var2095 = 0.8 + Math.random() * 0.3999999999999999;
                    }
                    infProps10 = inf.props;
                    var2103 = var2095 * cast(inf.props.aoeDuration, Float);
                    infProps11 = inf.props;
                    var2074.addAreaAffectS(heroCx10 + dx, heroCy4 + -1, var2103, 94, cast(inf.props.duration, Float), 0.0, null);
                }
                hero53 = this.hero;
                heroCx11 = this.hero.cx;
                hero54 = this.hero;
                var18 = this.hero.sightCheckCase(heroCx11 + dx, this.hero.cy, false, null);
                if (var18) {
                    hero55 = this.hero;
                    var2119 = this.hero._level;
                    hero56 = this.hero;
                    heroCx12 = this.hero.cx;
                    hero57 = this.hero;
                    heroCy5 = this.hero.cy;
                    var18 = cast(null, Bool);
                    if (var18) {
                        var2138 = (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1);
                    } else {
                        var2138 = 0.8 + Math.random() * 0.3999999999999999;
                    }
                    infProps12 = inf.props;
                    var2146 = var2138 * cast(inf.props.aoeDuration, Float);
                    infProps13 = inf.props;
                    var2119.addAreaAffectS(heroCx12 + dx, heroCy5, var2146, 94, cast(inf.props.duration, Float), 0.0, null);
                }
                hero58 = this.hero;
                heroCx13 = this.hero.cx;
                hero59 = this.hero;
                var18 = this.hero.sightCheckCase(heroCx13 + dx, this.hero.cy + 1, false, null);
                if (var18) {
                    hero60 = this.hero;
                    var2164 = this.hero._level;
                    hero61 = this.hero;
                    heroCx14 = this.hero.cx;
                    hero62 = this.hero;
                    heroCy6 = this.hero.cy;
                    var18 = cast(null, Bool);
                    if (var18) {
                        var2185 = (0.8 + Math.random() * 0.3999999999999999) * (Std.random(2) * 2 - 1);
                    } else {
                        var2185 = 0.8 + Math.random() * 0.3999999999999999;
                    }
                    infProps14 = inf.props;
                    var2193 = var2185 * cast(inf.props.aoeDuration, Float);
                    infProps15 = inf.props;
                    var2164.addAreaAffectS(heroCx14 + dx, heroCy6 + 1, var2193, 94, cast(inf.props.duration, Float), 0.0, null);
                }
            }
        }
        var d: Float = 0.35;
        var anim2: AnimManager = this.hero.spr.get_anim();
        var var2210: Float = super.secToFrames(d) - (this.hero.spr.lib.groups.get("rise") : LibGroup).anim.length;
        if (var2210 > 0.0) {
            anim2.play("land", null, null).loop(null);
            if (!anim2.destroyed && anim2.stack.length > 0) {
                anim2.stack[anim2.stack.length - 1].playDuration = var2210;
            }
        }
        this.hero.lockControlsS(d);
        this.hero.onInvisibilityBreakingAction();
        for (s in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 22462) : Array<en.ltrap.Spikes>)) {
            hero63 = this.hero;
            heroRadius = this.hero.radius;
            sRadius = s.radius;
            r1 = heroRadius + s.radius;
            hero64 = this.hero;
            if (s == null) {
                var2245 = 99999.0;
            } else {
                cx12 = hero64.cx;
                cx13 = hero64.cx;
                xr7 = hero64.xr;
                var2251 = (cx13 + hero64.xr) * 24.0;
                cy10 = hero64.cy;
                cy11 = hero64.cy;
                yr5 = hero64.yr;
                var2257 = (cy11 + hero64.yr) * 24.0;
                hei5 = hero64.hei;
                var2261 = var2257 - hero64.hei * 0.5;
                sCx = s.cx;
                sCx2 = s.cx;
                sXr = s.xr;
                var2267 = (sCx2 + s.xr) * 24.0;
                sCy = s.cy;
                sCy2 = s.cy;
                sYr = s.yr;
                var2273 = (sCy2 + s.yr) * 24.0;
                sHei = s.hei;
                var2275 = s.hei * 0.5;
                var2245 = (var2251 - var2267) * (var2251 - var2267) + (var2261 - (var2273 - var2275)) * (var2261 - (var2273 - var2275));
            }
            if (r1 * r1 >= var2245) {
                Achievements.setAchievement(EAchievement.FEAT_DIVE_SPIKES);
            }
        }
        this.hero.breakBreakableGround(this.hero.cx, this.hero.cy);
        this.hero.pushFloatingPlatform(this.hero.cx, this.hero.cy, height);
        for (e1 in (cast pr.Level.inlineL41(this.hero._level.entitiesByClass, 56837) : Array<en.inter.HiddenGroundBlock>)) {
            hero65 = this.hero;
            if (e1.cy == this.hero.cy + 1) {
                hero66 = this.hero;
                heroCx15 = this.hero.cx;
                e1Cx = e1.cx;
                var2315 = heroCx15 - e1.cx;
                var52 = (var2315 < 0.0 ? -var2315 : var2315) > 2.0;
            } else {
                var52 = true;
            }
            if (!var52 && this.hero.sightCheckCase(e1.cx, e1.cy - 1, false, null)) {
                tool.atk.AttackUtils.createFromHeroAndHit(this.hero, 1, null, e1);
            }
        }
        this.hero.setAffectS(67, 0.05, 0.0, null);
        this.hero.heroSignals.diveAttackLandSignal.dispatch();
        super.end();
    }

    public function onOwnerTouch(e: Entity): Void {
        var var8: LevelMap;
        var var56: LevelMap;
        var eCx: Int;
        var var58: Int;
        var eYr: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var82: LevelMap;
        var var84: Int;
        var var85: Int;
        var var100: Bool;
        var var109: Bool;
        var var112: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var125: Bool;
        var var136: Dynamic;
        var var143: Int;
        var var150: Int;
        if (!super.isActive()) {
            return;
        }
        if (Std.is(e, en.Mob) && this.hero.isOpponent(e) && e._targetable) {
            if (e._level != null) {
                if (e._level == null) {
                    var8 = null;
                } else {
                    var8 = e._level.map;
                }
                if (var8 != null) {
                    if (e._level == null) {
                        var56 = null;
                    } else {
                        var56 = e._level.map;
                    }
                    eCx = e.cx;
                    var58 = e.cy + 1;
                    if (eCx < 0 || eCx >= var56.wid || var58 < 0 || var58 >= var56.hei || var56.collisions[eCx + var58 * var56.wid] & 1 != 0) {
                        eYr = e.yr;
                        if (e._level == null) {
                            var13 = null;
                        } else {
                            var13 = e._level.map;
                        }
                        groundYr = var13.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                        if (eYr >= groundYr && e.dy == 0.0) {
                            var23 = true;
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var82 = null;
                                } else {
                                    var82 = e._level.map;
                                }
                                var84 = e.cx;
                                var85 = e.cy;
                                var23 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                            if (e._level == null) {
                                var82 = null;
                            } else {
                                var82 = e._level.map;
                            }
                            var84 = e.cx;
                            var85 = e.cy;
                            var23 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
            var100 = !var23;
        } else {
            var100 = false;
        }
        if (var100) {
            var cd2: tool.Cooldown = this.cd;
            var var106: Int = 727711744 | (e.__uid & 2097151);
            var cdBaseFps: Float = this.cd.baseFps;
            if (cd2.fastCheck.exists(var106)) {
                var109 = true;
            } else {
                var112 = Math.ffloor(cdBaseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(var106);
                if (get2 == null || var112 >= get2.frames || !false) {
                    if (var112 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var112;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var106, var112);
                            cd2.fastCheck.set(var106, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var109 = false;
            }
            var125 = !var109;
        } else {
            var125 = false;
        }
        if (var125) {
            var hero2: en.Hero = this.hero;
            if (this.hero._level.game.user.itemMeta.hasPermanentItem("BreakableGroundKey")) {
                var136 = cast(this.skillInfos.props.power, Float) + cast(this.skillInfos.props.buff, Float);
            } else {
                var136 = this.skillInfos.props.power;
            }
            var hero3: en.Hero = this.hero;
            var brutalityTier2: Int = hero3.brutalityTier;
            var survivalTier2: Int = hero3.survivalTier;
            if (survivalTier2 < brutalityTier2) {
                var143 = brutalityTier2;
            } else {
                var143 = survivalTier2;
            }
            var tacticTier2: Int = hero3.tacticTier;
            var var149: Int = hero3.brutalityTier + hero3.survivalTier + hero3.tacticTier;
            if (tacticTier2 < var143) {
                var150 = var143;
            } else {
                var150 = tacticTier2;
            }
            var var154: Float = (var149 + var150) / 4.0;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(hero2, [var136], Std.int(var154));
            tool.atk.AttackUtils.hit(a, e);
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.removeAllAffects(11);
        this.hero.ignoreGround = null;
    }

    public override function onCancel(): Void {
        super.onCancel();
        this.heightIgnored = tool.mainSkills.DiveAttack.DEFAULT_HEIGHT_IGNORED;
        this.hero.removeAllAffects(11);
        this.hero.ignoreGround = null;
        this.hero.heroSignals.diveCanceledSignal.dispatch();
    }

    public function overrideHeightIgnored(val: Int): Void {
        this.heightIgnored = val;
    }

    public override function canBeInterruptedBy(heroSkill: tool.Cooldown.HeroMainSkill): Bool {
        return Std.is(heroSkill, tool.mainSkills.Dodge);
    }

    public function isDiving(): Bool {
        return this.hero.affects[11].length > 0;
    }

    public override function getCLID(): Int {
        return tool.mainSkills.DiveAttack.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.sfxEnabled = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
