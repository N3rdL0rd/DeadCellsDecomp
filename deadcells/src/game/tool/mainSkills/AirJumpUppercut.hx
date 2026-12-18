// This file has been completely decompiled.
package tool.mainSkills;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import shader.ColorBlend;
import shader.ColorMap;
class AirJumpUppercut extends tool.mainSkills.AirJump {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.AirJumpUppercut);

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
    }

    public override function passiveFixedUpdate(): Void {
        super.passiveFixedUpdate();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && !this.hero._level.game.isScoring() && this.hero._level.game.user.tutorial.tryToStart("RichterUppercut")) {
            var tutoTip: LightTip = this.hero.createTutoTip();
            tutoTip.addControl(0);
            tutoTip.addText("+", null);
            tutoTip.addControl(10);
            tutoTip.addControl(0);
            tutoTip.addText(GetText.inlineL113(Lang.t, "DLCP_UPPERCUT_RUNE_NAME", null), null);
        }
    }

    public override function passivePostUpdate(): Void {
        var heroDy: Float;
        var cd2: tool.Cooldown;
        var var21: Bool;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var67: Bool;
        super.passivePostUpdate();
        if (this.cd.fastCheck.exists(1226833920) && super.get_airJumps() > 0) {
            var anim: AnimManager = this.hero.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "richterMode_upercut_loop") {
                    heroDy = this.hero.dy;
                    if (heroDy >= 0.0) {
                        this.hero.spr.get_anim().play("richterMode_upercut_end", null, null);
                    } else {
                        if (this.hero.dy < -0.3) {
                            cd2 = this.cd;
                            if (cd2.fastCheck.exists(1228931072)) {
                                var21 = true;
                            } else {
                                var49 = Math.ffloor(3.0 * 1000.0) / 1000.0;
                                get2 = cd2.fastCheck.get(1228931072);
                                if (get2 != null && var49 < get2.frames && false) {
                                } else {
                                    if (var49 <= 0.0 && get2 != null) {
                                        if (get2 != null) {
                                            cd2.cdList.remove(get2);
                                            get2.frames = 0.0;
                                            cd2.fastCheck.remove(get2.k);
                                        }
                                    } else {
                                        if (get2 != null) {
                                            get2.frames = var49;
                                        } else {
                                            cdInst = new tool.Cooldown.CdInst(1228931072, var49);
                                            cd2.fastCheck.set(1228931072, cdInst);
                                            cd2.cdList.push(cdInst);
                                        }
                                    }
                                }
                                var21 = false;
                            }
                            var67 = !var21;
                        } else {
                            var67 = false;
                        }
                        if (var67) {
                            this.createOnionSkin(0.3, 0.3);
                        }
                    }
                }
            }
        }
    }

    public override function isUsingInputs(): Bool {
        var heroController: tool.Controller.ControllerAccess;
        var var4: Int;
        var var62: Bool;
        var var66: Int;
        var var26: Bool;
        var var78: Int;
        var var28: Bool;
        var var54: Float;
        var parent2: tool.Controller;
        var var117: Int;
        var var127: Bool;
        var var131: Int;
        var var31: Bool;
        var var143: Int;
        var var33: Bool;
        var var181: Float;
        var parentGc: GamePad;
        var var191: Float;
        var var192: Float;
        var var195: Int;
        var var204: Float;
        var var209: Float;
        var var210: Float;
        if (super.isUsingInputs()) {
            heroController = this.hero.controller;
            var4 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        } else {
            return false;
        }
        var movementSticks: Array<Int> = heroController.getMovementSticks(true);
        var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent3: tool.Controller = heroController.parent;
            var var21: Int = parent3.get_bindings().primary[12];
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var21 >= 0) {
                var62 = hxd.Key.isDown(var21);
            } else {
                var62 = false;
            }
            if (!var62) {
                var66 = parent3.get_bindings().secondary[12];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var66 >= 0) {
                    var26 = hxd.Key.isDown(var66);
                } else {
                    var26 = false;
                }
            } else {
                var26 = true;
            }
            if (!var26) {
                var78 = parent3.get_bindings().third[12];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var78 >= 0) {
                    var28 = hxd.Key.isDown(var78);
                } else {
                    var28 = false;
                }
            } else {
                var28 = true;
            }
            if (!(!var28 && !parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12])) || parent3.padIsDown(parent3.get_bindings().padC[12])) {
                var54 = -1.0 * var4;
            } else {
                parent2 = heroController.parent;
                var117 = parent2.get_bindings().primary[10];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var117 >= 0) {
                    var127 = hxd.Key.isDown(var117);
                } else {
                    var127 = false;
                }
                if (!var127) {
                    var131 = parent2.get_bindings().secondary[10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var131 >= 0) {
                        var31 = hxd.Key.isDown(var131);
                    } else {
                        var31 = false;
                    }
                } else {
                    var31 = true;
                }
                if (!var31) {
                    var143 = parent2.get_bindings().third[10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var143 >= 0) {
                        var33 = hxd.Key.isDown(var143);
                    } else {
                        var33 = false;
                    }
                } else {
                    var33 = true;
                }
                if (!(!var33 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                    var54 = 1.0 * var4;
                } else {
                    if (heroController.parent.gc == null) {
                        var54 = 0.0;
                    } else {
                        var181 = 0.0;
                        for (var185 in movementSticks) {
                            parentGc = heroController.parent.gc;
                            if (leftDeadZone2 == null) {
                                var191 = -1.0;
                            } else {
                                var192 = cast(leftDeadZone2, Float);
                                var191 = (var192 < 0.0 ? 0.0 : (var192 > 1.0 ? 1.0 : var192));
                            }
                            if (parentGc.device != null) {
                                var195 = GamePad.MAPPING[var185];
                                if (var195 > -1 && var195 < parentGc.device.values.length) {
                                    var204 = parentGc.device.values[var195];
                                } else {
                                    var204 = 0.0;
                                }
                                if (var191 < 0.0) {
                                    var209 = parentGc.deadZone;
                                } else {
                                    var209 = var191;
                                }
                                var210 = (-var209 < var204 && var204 < var209 ? 0.0 : var204);
                            } else {
                                var210 = 0.0;
                            }
                            var181 += var210;
                        }
                        var54 = var181 * var4;
                    }
                }
            }
        } else {
            var54 = 0.0;
        }
        return var54 > 0.0;
    }

    public override function onStart(): Void {
        var var5: User;
        var var113: Bool;
        var var117: Int;
        var var35: Bool;
        var var129: Int;
        var var37: Bool;
        var var105: Float;
        var parent2: tool.Controller;
        var var168: Int;
        var var178: Bool;
        var var182: Int;
        var var40: Bool;
        var var194: Int;
        var var42: Bool;
        var var232: Float;
        var parentGc: GamePad;
        var var242: Float;
        var var243: Float;
        var var246: Int;
        var var255: Float;
        var var260: Float;
        var var261: Float;
        var parent4: tool.Controller;
        var var297: Int;
        var var307: Bool;
        var var311: Int;
        var var321: Bool;
        var var325: Int;
        var var335: Bool;
        var var293: Float;
        var parent5: tool.Controller;
        var var367: Int;
        var var377: Bool;
        var var381: Int;
        var var390: Bool;
        var var394: Int;
        var var404: Bool;
        var var435: Float;
        var parentGc2: GamePad;
        var var446: Float;
        var var447: Float;
        var var454: Int;
        var var464: Float;
        var var469: Float;
        var var471: Float;
        var hero5: en.Hero;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var599: User;
        var cdInst4: tool.Cooldown.CdInst;
        var hero9: en.Hero;
        var var822: Bool;
        super.onStart();
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var5 = null;
        } else {
            var5 = hero2._level.game.user;
        }
        if (var5.tutorial.complete("RichterUppercut") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var var13: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = heroController.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent3: tool.Controller = heroController.parent;
            var var30: Int = parent3.get_bindings().primary[11];
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var30 >= 0) {
                var113 = hxd.Key.isDown(var30);
            } else {
                var113 = false;
            }
            if (!var113) {
                var117 = parent3.get_bindings().secondary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var117 >= 0) {
                    var35 = hxd.Key.isDown(var117);
                } else {
                    var35 = false;
                }
            } else {
                var35 = true;
            }
            if (!var35) {
                var129 = parent3.get_bindings().third[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var129 >= 0) {
                    var37 = hxd.Key.isDown(var129);
                } else {
                    var37 = false;
                }
            } else {
                var37 = true;
            }
            if (!(!var37 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                var105 = -1.0 * var13;
            } else {
                parent2 = heroController.parent;
                var168 = parent2.get_bindings().primary[13];
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var168 >= 0) {
                    var178 = hxd.Key.isDown(var168);
                } else {
                    var178 = false;
                }
                if (!var178) {
                    var182 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var182 >= 0) {
                        var40 = hxd.Key.isDown(var182);
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = true;
                }
                if (!var40) {
                    var194 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var194 >= 0) {
                        var42 = hxd.Key.isDown(var194);
                    } else {
                        var42 = false;
                    }
                } else {
                    var42 = true;
                }
                if (!(!var42 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var105 = 1.0 * var13;
                } else {
                    if (heroController.parent.gc == null) {
                        var105 = 0.0;
                    } else {
                        var232 = 0.0;
                        for (var236 in movementSticks) {
                            parentGc = heroController.parent.gc;
                            if (leftDeadZone2 == null) {
                                var242 = -1.0;
                            } else {
                                var243 = cast(leftDeadZone2, Float);
                                var242 = (var243 < 0.0 ? 0.0 : (var243 > 1.0 ? 1.0 : var243));
                            }
                            if (parentGc.device != null) {
                                var246 = GamePad.MAPPING[var236];
                                if (var246 > -1 && var246 < parentGc.device.values.length) {
                                    var255 = parentGc.device.values[var246];
                                } else {
                                    var255 = 0.0;
                                }
                                if (var242 < 0.0) {
                                    var260 = parentGc.deadZone;
                                } else {
                                    var260 = var242;
                                }
                                var261 = (-var260 < var255 && var255 < var260 ? 0.0 : var255);
                            } else {
                                var261 = 0.0;
                            }
                            var232 += var261;
                        }
                        var105 = var232 * var13;
                    }
                }
            }
        } else {
            var105 = 0.0;
        }
        if (var105 < 0.0) {
            var hero4: en.Hero = this.hero;
            if (hero4.onDirChange != null && hero4.dir != -1) {
                hero4.onDirChange(-1);
            }
            hero4.dir = -1;
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var276: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController2.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = heroController2.leftDeadZone;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                parent4 = heroController2.parent;
                var297 = parent4.get_bindings().primary[11];
                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var297 >= 0) {
                    var307 = hxd.Key.isDown(var297);
                } else {
                    var307 = false;
                }
                if (!var307) {
                    var311 = parent4.get_bindings().secondary[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var311 >= 0) {
                        var321 = hxd.Key.isDown(var311);
                    } else {
                        var321 = false;
                    }
                } else {
                    var321 = true;
                }
                if (!var321) {
                    var325 = parent4.get_bindings().third[11];
                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var325 >= 0) {
                        var335 = hxd.Key.isDown(var325);
                    } else {
                        var335 = false;
                    }
                } else {
                    var335 = true;
                }
                if (!(!var335 && !parent4.padIsDown(parent4.get_bindings().padA[11]) && !parent4.padIsDown(parent4.get_bindings().padB[11])) || parent4.padIsDown(parent4.get_bindings().padC[11])) {
                    var293 = -1.0 * var276;
                } else {
                    parent5 = heroController2.parent;
                    var367 = parent5.get_bindings().primary[13];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var367 >= 0) {
                        var377 = hxd.Key.isDown(var367);
                    } else {
                        var377 = false;
                    }
                    if (!var377) {
                        var381 = parent5.get_bindings().secondary[13];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var381 >= 0) {
                            var390 = hxd.Key.isDown(var381);
                        } else {
                            var390 = false;
                        }
                    } else {
                        var390 = true;
                    }
                    if (!var390) {
                        var394 = parent5.get_bindings().third[13];
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var394 >= 0) {
                            var404 = hxd.Key.isDown(var394);
                        } else {
                            var404 = false;
                        }
                    } else {
                        var404 = true;
                    }
                    if (!(!var404 && !parent5.padIsDown(parent5.get_bindings().padA[13]) && !parent5.padIsDown(parent5.get_bindings().padB[13])) || parent5.padIsDown(parent5.get_bindings().padC[13])) {
                        var293 = 1.0 * var276;
                    } else {
                        if (heroController2.parent.gc == null) {
                            var293 = 0.0;
                        } else {
                            var435 = 0.0;
                            for (var439 in movementSticks2) {
                                parentGc2 = heroController2.parent.gc;
                                if (leftDeadZone3 == null) {
                                    var446 = -1.0;
                                } else {
                                    var447 = cast(leftDeadZone3, Float);
                                    var446 = (var447 < 0.0 ? 0.0 : (var447 > 1.0 ? 1.0 : var447));
                                }
                                if (parentGc2.device != null) {
                                    var454 = GamePad.MAPPING[var439];
                                    if (var454 > -1 && var454 < parentGc2.device.values.length) {
                                        var464 = parentGc2.device.values[var454];
                                    } else {
                                        var464 = 0.0;
                                    }
                                    if (var446 < 0.0) {
                                        var469 = parentGc2.deadZone;
                                    } else {
                                        var469 = var446;
                                    }
                                    var471 = (-var469 < var464 && var464 < var469 ? 0.0 : var464);
                                } else {
                                    var471 = 0.0;
                                }
                                var435 += var471;
                            }
                            var293 = var435 * var276;
                        }
                    }
                }
            } else {
                var293 = 0.0;
            }
            if (var293 > 0.0) {
                hero5 = this.hero;
                if (hero5.onDirChange != null && hero5.dir != 1) {
                    hero5.onDirChange(1);
                }
                hero5.dir = 1;
            }
        }
        this.hero.dy = -cast(this.skillInfos.props.power, Float);
        this.hero.dx = this.hero.dir * cast(this.skillInfos.props.power, Float) * cast(this.skillInfos.props.pct, Float);
        var cd2: tool.Cooldown = this.cd;
        var var506: Float = Math.ffloor(0.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 == null || !(var506 < get2.frames) || !false) {
            if (var506 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var506;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1226833920, var506);
                    cd2.fastCheck.set(1226833920, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.hero.tempFrict = 1.0;
        var heroCd: tool.Cooldown = this.hero.cd;
        var var534: Float = Math.ffloor(0.6 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(1231028224);
        if (get3 == null || !(var534 < get3.frames) || !false) {
            if (var534 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    heroCd.cdList.remove(get3);
                    get3.frames = 0.0;
                    heroCd.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var534;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1231028224, var534);
                    heroCd.fastCheck.set(1231028224, cdInst2);
                    heroCd.cdList.push(cdInst2);
                }
            }
        }
        var heroCd2: tool.Cooldown = this.hero.cd;
        var var565: Float = Math.ffloor(0.6 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = heroCd2.fastCheck.get(1233125376);
        if (get4 == null || !(var565 < get4.frames) || !false) {
            if (var565 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    heroCd2.cdList.remove(get4);
                    get4.frames = 0.0;
                    heroCd2.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var565;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(1233125376, var565);
                    heroCd2.fastCheck.set(1233125376, cdInst3);
                    heroCd2.cdList.push(cdInst3);
                }
            }
        }
        this.hero.spr.get_anim().play("richterMode_upercut_start", null, null).play("richterMode_upercut_loop", 99999, true);
        this.hero.heroSignals.jumpSignal.dispatch(true);
        var hero6: en.Hero = this.hero;
        if (hero6._level == null) {
            var599 = null;
        } else {
            var599 = hero6._level.game.user;
        }
        if (var599.tutorial.complete("doubleJump") && hero6.tutoTip != null) {
            hero6.tutoTip.hide();
        }
        super.set_airJumps(super.get_airJumps() + 1);
        if (Main.ME.options.holdToJump && super.get_airJumps() != 0) {
            this.blackboard.isHoldJumpLock = true;
            var cd3: tool.Cooldown = this.cd;
            var var628: Float = Math.ffloor(this.holdDoubleJumpLock * this.cd.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd3.fastCheck.get(1174405120);
            if (get5 == null || !(var628 < get5.frames) || !false) {
                if (var628 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd3.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd3.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var628;
                    } else {
                        cdInst4 = new tool.Cooldown.CdInst(1174405120, var628);
                        cd3.fastCheck.set(1174405120, cdInst4);
                        cd3.cdList.push(cdInst4);
                    }
                }
            }
        }
        this.hero.ignoreGround = null;
        var hero7: en.Hero = this.hero;
        this.hero.fallStartY = (hero7.cy + hero7.yr) * 24.0;
        var heroBdy: Float = this.hero.bdy;
        if (heroBdy < 0.0) {
            this.hero.bdy = 0.0;
        }
        if (this.hero.affects[4].length > 0) {
            this.hero.removeAllAffects(4);
        }
        var hero8: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        var p: HParticle = this.hero._level.fx.playAnimOld("fxAirDash", (hero8.cx + hero8.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0, 1, 0.5, cast 1, true);
        if (super.get_airJumps() >= 2) {
            var var701: Float = 16777215 >>> 16;
            var var708: Float = var701 + ((65535 >>> 16) - var701) * 1.0;
            p.r = Std.int((var708 > 0.0 ? var708 + 0.5 : (var708 < 0.0 ? var708 - 0.5 : 0.0))) / 255.0;
            var var723: Float = 16777215 >>> 8 & 255;
            var var732: Float = var723 + ((65535 >>> 8 & 255) - var723) * 1.0;
            p.g = Std.int((var732 > 0.0 ? var732 + 0.5 : (var732 < 0.0 ? var732 - 0.5 : 0.0))) / 255.0;
            var var745: Float = 16777215 & 255;
            var var752: Float = var745 + ((65535 & 255) - var745) * 1.0;
            p.b = Std.int((var752 > 0.0 ? var752 + 0.5 : (var752 < 0.0 ? var752 - 0.5 : 0.0))) / 255.0;
        }
        p.a = 0.4;
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.7 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.7;
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/jump.wav", hxd.res.Sound) : hxd.res.Sound), 0.5, null, null);
        var plants: Array<en.ltrap.CarnivorousPlant> = pr.Level.inlineL41(this.hero._level.entitiesByClass, 4550);
        for (plant in plants) {
            if (plant.cd.fastCheck.exists(201326592) && Math.abs(plant.cx - this.hero.cx) <= 2.0 && plant.cy >= this.hero.cy) {
                hero9 = this.hero;
                var822 = (plant.cy + plant.yr) * 24.0 <= (hero9.cy + hero9.yr) * 24.0 + 48.0;
            } else {
                var822 = false;
            }
            if (var822) {
                plant.bumpEntity(this.hero);
                break;
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "jumping") {
            this.onEndJump();
        } else {
            if (k == "holdJumpLock") {
                this.blackboard.isHoldJumpLock = false;
            }
        }
    }

    public function onEndJump(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1226833920);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.hero.tempFrict = -1.0;
        var heroCd: tool.Cooldown = this.hero.cd;
        var get3: tool.Cooldown.CdInst = heroCd.fastCheck.get(1231028224);
        if (get3 != null) {
            heroCd.cdList.remove(get3);
            get3.frames = 0.0;
            heroCd.fastCheck.remove(get3.k);
        }
        var heroCd2: tool.Cooldown = this.hero.cd;
        var get4: tool.Cooldown.CdInst = heroCd2.fastCheck.get(1233125376);
        if (get4 != null) {
            heroCd2.cdList.remove(get4);
            get4.frames = 0.0;
            heroCd2.fastCheck.remove(get4.k);
        }
        if (this.hero.spr != null) {
            var anim: AnimManager = this.hero.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group == "richterMode_upercut_loop") {
                    this.hero.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public function createOnionSkin(alpha: Float = 0.3, sec: Float = 1.0): Void {
        var onionSkin: tool.OnionSkin = tool.OnionSkin.fromEntity(this.hero, null, null, alpha, sec);
        onionSkin.blendMode = h2d.BlendMode.Alpha;
        onionSkin.ds = 0.0;
        var s: ColorMap = (cast this.hero.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            onionSkin.addAdditionnalShader(s);
        }
        onionSkin.addAdditionnalShader(new ColorBlend(0, 0.5));
    }

    public override function getCLID(): Int {
        return tool.mainSkills.AirJumpUppercut.__clid;
    }
}
