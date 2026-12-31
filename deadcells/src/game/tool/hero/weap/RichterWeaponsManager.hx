// This file has been completely decompiled.
package tool.hero.weap;

import libs.data.GetText;
import libs.heaps.GamePad;

class RichterWeaponsManager extends tool.hero.weap.BeheadedWeaponsManager {
    public function new(h: en.Hero) {
        super(h);
    }

    public override function init(): Void {
        super.init();
        var weaponItem: tool.InventItem = tool.InventItem.fromItem("RichterVampireKiller", null);
        weaponItem.addAffix("Colorless");
        this.hero.inventory.add(weaponItem);
    }

    public override function initWeapons(): Void {
        var mainWeapons: Array<tool.Cooldown.Weapon> = ([] : Array<tool.Cooldown.Weapon>);
        mainWeapons[0] = cast null;
        this.mainWeapons = mainWeapons;
        this.backpackWeapons = ([] : Array<tool.Cooldown.Weapon>);
        var weaponInputs: Array<Int> = ([] : Array<Int>);
        weaponInputs[0] = cast(null, Int);
        this.weaponInputs = weaponInputs;
        this.weaponInputs[0] = 2;
    }

    public override function onWeaponUse(w: tool.Cooldown.Weapon, slot: Int): Void {
        super.onWeaponUse(w, slot);
        if (slot == 0) {
            var hero2: en.Hero = this.hero;
            var user: User;
            if (hero2._level == null) {
                user = null;
            } else {
                user = hero2._level.game.user;
            }
            if (user.tutorial.complete("attackRichter") && hero2.tutoTip != null) {
                hero2.tutoTip.hide();
            }
        }
        if (this.hero.moveControlled()) {
            var heroController: tool.Controller.ControllerAccess = this.hero.controller;
            var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks: Array<Int> = heroController.getMovementSticks(null);
            var rtAxis11_656 = 11;
            var rtAxis13_656 = 13;
            var leftDeadZone2: Null<Float> = heroController.leftDeadZone;
            var value: Float;
            if (heroController.manualLock || heroController.parent.isLocked || (heroController.parent.exclusiveId != null && heroController.parent.exclusiveId != heroController.id) || Sys.time() < heroController.parent.suspendTimer) {
                value = 0.0;
            } else {
                var parent3: tool.Controller;
                parent3 = heroController.parent;
                var primary: Int;
                primary = parent3.get_bindings().primary[rtAxis11_656];
                var isDown: Bool;
                if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                    isDown = false;
                } else {
                    isDown = hxd.Key.isDown(primary);
                }
                var isDown2: Bool;
                if (!isDown) {
                    var secondary: Int;
                    secondary = parent3.get_bindings().secondary[rtAxis11_656];
                    if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                        isDown2 = false;
                    } else {
                        isDown2 = hxd.Key.isDown(secondary);
                    }
                } else {
                    isDown2 = true;
                }
                var isDown3: Bool;
                if (!isDown2) {
                    var third: Int;
                    third = parent3.get_bindings().third[rtAxis11_656];
                    if (parent3.mode & tool.Controller.ENABLE_KEY == 0 || third < 0) {
                        isDown3 = false;
                    } else {
                        isDown3 = hxd.Key.isDown(third);
                    }
                } else {
                    isDown3 = true;
                }
                if (!(!isDown3 && !parent3.padIsDown(parent3.get_bindings().padA[rtAxis11_656]) && !parent3.padIsDown(parent3.get_bindings().padB[rtAxis11_656])) || parent3.padIsDown(parent3.get_bindings().padC[rtAxis11_656])) {
                    value = -1.0 * n;
                } else {
                    var parent2: tool.Controller;
                    parent2 = heroController.parent;
                    var primary2: Int;
                    primary2 = parent2.get_bindings().primary[rtAxis13_656];
                    var isDown4: Bool;
                    if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || primary2 < 0) {
                        isDown4 = false;
                    } else {
                        isDown4 = hxd.Key.isDown(primary2);
                    }
                    var isDown5: Bool;
                    if (!isDown4) {
                        var secondary2: Int;
                        secondary2 = parent2.get_bindings().secondary[rtAxis13_656];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || secondary2 < 0) {
                            isDown5 = false;
                        } else {
                            isDown5 = hxd.Key.isDown(secondary2);
                        }
                    } else {
                        isDown5 = true;
                    }
                    var isDown6: Bool;
                    if (!isDown5) {
                        var third2: Int;
                        third2 = parent2.get_bindings().third[rtAxis13_656];
                        if (parent2.mode & tool.Controller.ENABLE_KEY == 0 || third2 < 0) {
                            isDown6 = false;
                        } else {
                            isDown6 = hxd.Key.isDown(third2);
                        }
                    } else {
                        isDown6 = true;
                    }
                    if (!(!isDown6 && !parent2.padIsDown(parent2.get_bindings().padA[rtAxis13_656]) && !parent2.padIsDown(parent2.get_bindings().padB[rtAxis13_656])) || parent2.padIsDown(parent2.get_bindings().padC[rtAxis13_656])) {
                        value = 1.0 * n;
                    } else {
                        if (heroController.parent.gc == null) {
                            value = 0.0;
                        } else {
                            var value2: Float;
                            value2 = 0.0;
                            for (movementStick in movementSticks) {
                                var parentGc: GamePad;
                                parentGc = heroController.parent.gc;
                                var value3: Float;
                                if (leftDeadZone2 == null) {
                                    value3 = -1.0;
                                } else {
                                    var leftDeadZone: Float;
                                    leftDeadZone = cast(leftDeadZone2, Float);
                                    value3 = (leftDeadZone < 0.0 ? 0.0 : (leftDeadZone > 1.0 ? 1.0 : leftDeadZone));
                                }
                                var value4: Float;
                                if (parentGc.device != null) {
                                    var mapping: Int;
                                    mapping = GamePad.MAPPING[movementStick];
                                    var value5: Float = (mapping > -1 && mapping < parentGc.device.values.length ? parentGc.device.values[mapping] : 0.0);
                                    var deadZone: Float = (value3 < 0.0 ? parentGc.deadZone : value3);
                                    value4 = (-deadZone < value5 && value5 < deadZone ? 0.0 : value5);
                                } else {
                                    value4 = 0.0;
                                }
                                value2 += value4;
                            }
                            value = value2 * n;
                        }
                    }
                }
            }
            if (value < 0.0) {
                var hero3: en.Hero;
                hero3 = this.hero;
                var rtBatchDir = -1;
                if (hero3.onDirChange != null && hero3.dir != rtBatchDir) {
                    hero3.onDirChange(rtBatchDir);
                }
                @:bypassAccessor hero3.dir = rtBatchDir;
            } else {
                var heroController2: tool.Controller.ControllerAccess;
                heroController2 = this.hero.controller;
                var n2: Int;
                n2 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                var movementSticks2: Array<Int>;
                movementSticks2 = heroController2.getMovementSticks(null);
                var rtAxis11_6905 = 11;
                var rtAxis13_6905 = 13;
                var leftDeadZone3: Null<Float>;
                leftDeadZone3 = heroController2.leftDeadZone;
                var value6: Float;
                if (heroController2.manualLock || heroController2.parent.isLocked || (heroController2.parent.exclusiveId != null && heroController2.parent.exclusiveId != heroController2.id) || Sys.time() < heroController2.parent.suspendTimer) {
                    value6 = 0.0;
                } else {
                    var parent4: tool.Controller;
                    parent4 = heroController2.parent;
                    var primary3: Int;
                    primary3 = parent4.get_bindings().primary[rtAxis11_6905];
                    var isDown7: Bool;
                    if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || primary3 < 0) {
                        isDown7 = false;
                    } else {
                        isDown7 = hxd.Key.isDown(primary3);
                    }
                    var isDown8: Bool;
                    if (!isDown7) {
                        var secondary3: Int;
                        secondary3 = parent4.get_bindings().secondary[rtAxis11_6905];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || secondary3 < 0) {
                            isDown8 = false;
                        } else {
                            isDown8 = hxd.Key.isDown(secondary3);
                        }
                    } else {
                        isDown8 = true;
                    }
                    var isDown9: Bool;
                    if (!isDown8) {
                        var third3: Int;
                        third3 = parent4.get_bindings().third[rtAxis11_6905];
                        if (parent4.mode & tool.Controller.ENABLE_KEY == 0 || third3 < 0) {
                            isDown9 = false;
                        } else {
                            isDown9 = hxd.Key.isDown(third3);
                        }
                    } else {
                        isDown9 = true;
                    }
                    if (!(!isDown9 && !parent4.padIsDown(parent4.get_bindings().padA[rtAxis11_6905]) && !parent4.padIsDown(parent4.get_bindings().padB[rtAxis11_6905])) || parent4.padIsDown(parent4.get_bindings().padC[rtAxis11_6905])) {
                        value6 = -1.0 * n2;
                    } else {
                        var parent5: tool.Controller;
                        parent5 = heroController2.parent;
                        var primary4: Int;
                        primary4 = parent5.get_bindings().primary[rtAxis13_6905];
                        var isDown10: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || primary4 < 0) {
                            isDown10 = false;
                        } else {
                            isDown10 = hxd.Key.isDown(primary4);
                        }
                        var isDown11: Bool;
                        if (!isDown10) {
                            var secondary4: Int;
                            secondary4 = parent5.get_bindings().secondary[rtAxis13_6905];
                            if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || secondary4 < 0) {
                                isDown11 = false;
                            } else {
                                isDown11 = hxd.Key.isDown(secondary4);
                            }
                        } else {
                            isDown11 = true;
                        }
                        var isDown12: Bool;
                        if (!isDown11) {
                            var third4: Int;
                            third4 = parent5.get_bindings().third[rtAxis13_6905];
                            if (parent5.mode & tool.Controller.ENABLE_KEY == 0 || third4 < 0) {
                                isDown12 = false;
                            } else {
                                isDown12 = hxd.Key.isDown(third4);
                            }
                        } else {
                            isDown12 = true;
                        }
                        if (!(!isDown12 && !parent5.padIsDown(parent5.get_bindings().padA[rtAxis13_6905]) && !parent5.padIsDown(parent5.get_bindings().padB[rtAxis13_6905])) || parent5.padIsDown(parent5.get_bindings().padC[rtAxis13_6905])) {
                            value6 = 1.0 * n2;
                        } else {
                            if (heroController2.parent.gc == null) {
                                value6 = 0.0;
                            } else {
                                var value7: Float;
                                value7 = 0.0;
                                for (movementStick2 in movementSticks2) {
                                    var parentGc2: GamePad;
                                    parentGc2 = heroController2.parent.gc;
                                    var value8: Float;
                                    if (leftDeadZone3 == null) {
                                        value8 = -1.0;
                                    } else {
                                        var leftDeadZone4: Float;
                                        leftDeadZone4 = cast(leftDeadZone3, Float);
                                        value8 = (leftDeadZone4 < 0.0 ? 0.0 : (leftDeadZone4 > 1.0 ? 1.0 : leftDeadZone4));
                                    }
                                    var value9: Float;
                                    if (parentGc2.device != null) {
                                        var mapping2: Int;
                                        mapping2 = GamePad.MAPPING[movementStick2];
                                        var value10: Float = (mapping2 > -1 && mapping2 < parentGc2.device.values.length ? parentGc2.device.values[mapping2] : 0.0);
                                        var deadZone2: Float = (value8 < 0.0 ? parentGc2.deadZone : value8);
                                        value9 = (-deadZone2 < value10 && value10 < deadZone2 ? 0.0 : value10);
                                    } else {
                                        value9 = 0.0;
                                    }
                                    value7 += value9;
                                }
                                value6 = value7 * n2;
                            }
                        }
                    }
                }
                if (value6 > 0.0) {
                    var hero4: en.Hero;
                    hero4 = this.hero;
                    var rtBatchDir = 1;
                    if (hero4.onDirChange != null && hero4.dir != rtBatchDir) {
                        hero4.onDirChange(rtBatchDir);
                    }
                    @:bypassAccessor hero4.dir = rtBatchDir;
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
}
