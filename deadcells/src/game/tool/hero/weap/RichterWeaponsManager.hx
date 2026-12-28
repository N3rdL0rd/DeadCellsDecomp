// This file has been completely decompiled.
package tool.hero.weap;

import libs.data.GetText;
import libs.heaps.GamePad;

class RichterWeaponsManager extends tool.hero.weap.BeheadedWeaponsManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.weap.RichterWeaponsManager);

    public function new(h: en.Hero) {
        super(h);
    }

    public override function init(): Void {
        super.init();
        var weaponItem0: tool.InventItem = tool.InventItem.fromItem("RichterVampireKiller", null);
        weaponItem0.addAffix("Colorless");
        this.hero.inventory.add(weaponItem0);
    }

    public override function initWeapons(): Void {
        var var1: Array<tool.Cooldown.Weapon> = ([] : Array<tool.Cooldown.Weapon>);
        var1[0] = cast null;
        this.mainWeapons = var1;
        this.backpackWeapons = ([] : Array<tool.Cooldown.Weapon>);
        var var10: Array<Int> = ([] : Array<Int>);
        var10[0] = cast(null, Int);
        this.weaponInputs = var10;
        this.weaponInputs[0] = 2;
    }

    public override function onWeaponUse(w: tool.Cooldown.Weapon, slot: Int): Void {
        super.onWeaponUse(w, slot);
        if (slot == 0) {
            var hero2: en.Hero = this.hero;
            var var9: User;
            if (hero2._level == null) {
                var9 = null;
            } else {
                var9 = hero2._level.game.user;
            }
            if (var9.tutorial.complete("attackRichter") && hero2.tutoTip != null) {
                hero2.tutoTip.hide();
            }
        }
        if (this.hero.moveControlled()) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var var4: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController.getMovementSticks(null);
            var rtAxis11_656 = 11;
            var rtAxis13_656 = 13;
            var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
            var var77: Float;
            if (heroController.manualLock || heroController.parent.isLocked || (heroController.parent.exclusiveId != null && heroController.parent.exclusiveId != heroController.id) || Sys.time() < heroController.parent.suspendTimer) {
                var77 = 0.0;
            } else {
                var parent3: tool.Controller;
                parent3 = heroController.parent;
                var var31: Int;
                var31 = parent3.get_bindings().primary[rtAxis11_656];
                var var85: Bool;
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var31 < 0) {
                    var85 = false;
                } else {
                    var85 = hxd.Key.isDown(var31);
                }
                var var36: Bool;
                if (!var85) {
                    var var89: Int;
                    var89 = parent3.get_bindings().secondary[rtAxis11_656];
                    if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var89 < 0) {
                        var36 = false;
                    } else {
                        var36 = hxd.Key.isDown(var89);
                    }
                } else {
                    var36 = true;
                }
                var var38: Bool;
                if (!var36) {
                    var var101: Int;
                    var101 = parent3.get_bindings().third[rtAxis11_656];
                    if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || var101 < 0) {
                        var38 = false;
                    } else {
                        var38 = hxd.Key.isDown(var101);
                    }
                } else {
                    var38 = true;
                }
                if (!(!var38 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis11_656]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis11_656])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis11_656])) {
                    var77 = -1.0 * var4;
                } else {
                    var parent2: tool.Controller;
                    parent2 = heroController.parent;
                    var var140: Int;
                    var140 = parent2.get_bindings().primary[rtAxis13_656];
                    var var150: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var140 < 0) {
                        var150 = false;
                    } else {
                        var150 = hxd.Key.isDown(var140);
                    }
                    var var41: Bool;
                    if (!var150) {
                        var var154: Int;
                        var154 = parent2.get_bindings().secondary[rtAxis13_656];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var154 < 0) {
                            var41 = false;
                        } else {
                            var41 = hxd.Key.isDown(var154);
                        }
                    } else {
                        var41 = true;
                    }
                    var var43: Bool;
                    if (!var41) {
                        var var166: Int;
                        var166 = parent2.get_bindings().third[rtAxis13_656];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || var166 < 0) {
                            var43 = false;
                        } else {
                            var43 = hxd.Key.isDown(var166);
                        }
                    } else {
                        var43 = true;
                    }
                    if (!(!var43 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis13_656]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis13_656])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis13_656])) {
                        var77 = 1.0 * var4;
                    } else {
                        if (heroController.parent.gc == null) {
                            var77 = 0.0;
                        } else {
                            var var204: Float;
                            var204 = 0.0;
                            for (var208 in movementSticks) {
                                var parentGc: GamePad;
                                parentGc = heroController.parent.gc;
                                var var214: Float;
                                if (leftDeadZone2 == null) {
                                    var214 = -1.0;
                                } else {
                                    var var215: Float;
                                    var215 = cast(leftDeadZone2, Float);
                                    var214 = (var215 < 0.0 ? 0.0 : (var215 > 1.0 ? 1.0 : var215));
                                }
                                var var233: Float;
                                if (parentGc.device != null) {
                                    var var218: Int;
                                    var218 = GamePad.MAPPING[var208];
                                    var var227: Float = (var218 > -1 && var218 < parentGc.device.values.length ? parentGc.device.values[var218] : 0.0);
                                    var var232: Float = (var214 < 0.0 ? parentGc.deadZone : var214);
                                    var233 = (-var232 < var227 && var227 < var232 ? 0.0 : var227);
                                } else {
                                    var233 = 0.0;
                                }
                                var204 += var233;
                            }
                            var77 = var204 * var4;
                        }
                    }
                }
            }
            if (var77 < 0.0) {
                var hero3: en.Hero;
                hero3 = this.hero;
                var rtBatchDir = -1;
                if (hero3.onDirChange != null && hero3.dir != rtBatchDir) {
                    hero3.onDirChange(rtBatchDir);
                }
                hero3.dir = rtBatchDir;
            } else {
                var heroController2: tool.Controller.ControllerAccess;
                heroController2 = this.hero.controller;
                var var248: Int;
                var248 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks2: Array<Int>;
                movementSticks2 = heroController2.getMovementSticks(null);
                var rtAxis11_6905 = 11;
                var rtAxis13_6905 = 13;
                var leftDeadZone3: Null<Float>;
                leftDeadZone3 = heroController2.leftDeadZone;
                var var265: Float;
                if (heroController2.manualLock || heroController2.parent.isLocked || (heroController2.parent.exclusiveId != null && heroController2.parent.exclusiveId != heroController2.id) || Sys.time() < heroController2.parent.suspendTimer) {
                    var265 = 0.0;
                } else {
                    var parent4: tool.Controller;
                    parent4 = heroController2.parent;
                    var var269: Int;
                    var269 = parent4.get_bindings().primary[rtAxis11_6905];
                    var var279: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var269 < 0) {
                        var279 = false;
                    } else {
                        var279 = hxd.Key.isDown(var269);
                    }
                    var var293: Bool;
                    if (!var279) {
                        var var283: Int;
                        var283 = parent4.get_bindings().secondary[rtAxis11_6905];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var283 < 0) {
                            var293 = false;
                        } else {
                            var293 = hxd.Key.isDown(var283);
                        }
                    } else {
                        var293 = true;
                    }
                    var var307: Bool;
                    if (!var293) {
                        var var297: Int;
                        var297 = parent4.get_bindings().third[rtAxis11_6905];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || var297 < 0) {
                            var307 = false;
                        } else {
                            var307 = hxd.Key.isDown(var297);
                        }
                    } else {
                        var307 = true;
                    }
                    if (!(!var307 && !parent4.padIsDown(parent4.get_bindings().padA[rtAxis11_6905]) && !parent4.padIsDown(parent4.get_bindings().padB[rtAxis11_6905])) || parent4.padIsDown(parent4.get_bindings().padC[rtAxis11_6905])) {
                        var265 = -1.0 * var248;
                    } else {
                        var parent5: tool.Controller;
                        parent5 = heroController2.parent;
                        var var339: Int;
                        var339 = parent5.get_bindings().primary[rtAxis13_6905];
                        var var349: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || var339 < 0) {
                            var349 = false;
                        } else {
                            var349 = hxd.Key.isDown(var339);
                        }
                        var var362: Bool;
                        if (!var349) {
                            var var353: Int;
                            var353 = parent5.get_bindings().secondary[rtAxis13_6905];
                            if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || var353 < 0) {
                                var362 = false;
                            } else {
                                var362 = hxd.Key.isDown(var353);
                            }
                        } else {
                            var362 = true;
                        }
                        var var376: Bool;
                        if (!var362) {
                            var var366: Int;
                            var366 = parent5.get_bindings().third[rtAxis13_6905];
                            if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || var366 < 0) {
                                var376 = false;
                            } else {
                                var376 = hxd.Key.isDown(var366);
                            }
                        } else {
                            var376 = true;
                        }
                        if (!(!var376 && !parent5.padIsDown(parent5.get_bindings().padA[rtAxis13_6905]) && !parent5.padIsDown(parent5.get_bindings().padB[rtAxis13_6905])) || parent5.padIsDown(parent5.get_bindings().padC[rtAxis13_6905])) {
                            var265 = 1.0 * var248;
                        } else {
                            if (heroController2.parent.gc == null) {
                                var265 = 0.0;
                            } else {
                                var var407: Float;
                                var407 = 0.0;
                                for (var411 in movementSticks2) {
                                    var parentGc2: GamePad;
                                    parentGc2 = heroController2.parent.gc;
                                    var var418: Float;
                                    if (leftDeadZone3 == null) {
                                        var418 = -1.0;
                                    } else {
                                        var var419: Float;
                                        var419 = cast(leftDeadZone3, Float);
                                        var418 = (var419 < 0.0 ? 0.0 : (var419 > 1.0 ? 1.0 : var419));
                                    }
                                    var var443: Float;
                                    if (parentGc2.device != null) {
                                        var var426: Int;
                                        var426 = GamePad.MAPPING[var411];
                                        var var436: Float = (var426 > -1 && var426 < parentGc2.device.values.length ? parentGc2.device.values[var426] : 0.0);
                                        var var441: Float = (var418 < 0.0 ? parentGc2.deadZone : var418);
                                        var443 = (-var441 < var436 && var436 < var441 ? 0.0 : var436);
                                    } else {
                                        var443 = 0.0;
                                    }
                                    var407 += var443;
                                }
                                var265 = var407 * var248;
                            }
                        }
                    }
                }
                if (var265 > 0.0) {
                    var hero4: en.Hero;
                    hero4 = this.hero;
                    var rtBatchDir = 1;
                    if (hero4.onDirChange != null && hero4.dir != rtBatchDir) {
                        hero4.onDirChange(rtBatchDir);
                    }
                    hero4.dir = rtBatchDir;
                }
            }
        }
    }

    public override function updateTutorials(): Void {
        super.updateTutorials();
        if (!this.hero._level.game.hasCinematic() && !this.hero.controlsLocked() && !this.hero._level.game.isScoring()) {
            if (this.mainWeapons[0] != null && this.hero._level.game.user.tutorial.tryToStart("attackRichter")) {
                this.hero.createTutoControlTip(this.weaponInputs[0], GetText.inlineL113(Lang.t, "Arme", null));
            }
        }
    }

    public override function getCLID(): Int {
        return tool.hero.weap.RichterWeaponsManager.__clid;
    }
}
