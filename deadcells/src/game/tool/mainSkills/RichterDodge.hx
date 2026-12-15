// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;
import libs.heaps.GamePad;
import shader.ColorBlend;
import shader.ColorMap;
import tool.Cooldown.Weapon;
import en.Active;
class RichterDodge extends tool.mainSkills.Dodge {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.RichterDodge);

    public var dodgeLock: Bool;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        this.dodgeLock = false;
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.heroSignals.backpackWeaponHitSignal.add(this.onBackpackWeaponHit, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.backpackWeaponHitSignal.remove(this.onBackpackWeaponHit);
    }

    public override function passivePreUpdate(): Void {
        var var4: LevelMap;
        var var26: LevelMap;
        var cx2: Int;
        var var28: Int;
        var yr2: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        super.passivePreUpdate();
        var hero2: en.Hero = this.hero;
        if (hero2._level != null) {
            if (hero2._level == null) {
                var4 = null;
            } else {
                var4 = hero2._level.map;
            }
            if (var4 != null) {
                if (hero2._level == null) {
                    var26 = null;
                } else {
                    var26 = hero2._level.map;
                }
                cx2 = hero2.cx;
                var28 = hero2.cy + 1;
                if (cx2 < 0 || cx2 >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[cx2 + var28 * var26.wid] & 1 != 0) {
                    yr2 = hero2.yr;
                    if (hero2._level == null) {
                        var10 = null;
                    } else {
                        var10 = hero2._level.map;
                    }
                    groundYr = var10.getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr);
                    if (yr2 >= groundYr && hero2.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var51 = null;
                            } else {
                                var51 = hero2._level.map;
                            }
                            var53 = hero2.cx;
                            var54 = hero2.cy;
                            var20 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        if (hero2._level == null) {
                            var51 = null;
                        } else {
                            var51 = hero2._level.map;
                        }
                        var53 = hero2.cx;
                        var54 = hero2.cy;
                        var20 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            this.dodgeLock = false;
        }
    }

    public override function activeFixedUpdate(): Void {
        this.applyDodgeMovement();
    }

    public override function activePostUpdate(): Void {
        var var9: Bool;
        var var11: Bool;
        var var33: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var51: Bool;
        var var2: Float = 1.0 - this.cd._getRatio(721420288);
        if (var2 > 0.2) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(721420288);
            if (get2 == null) {
                var2 = 0.0;
            } else {
                var2 = get2.frames;
            }
            var2 /= this.cd.baseFps;
            var9 = var2 > 0.05;
        } else {
            var9 = false;
        }
        if (var9) {
            var cd2: tool.Cooldown = this.cd;
            if (cd2.fastCheck.exists(1239416832)) {
                var11 = true;
            } else {
                var33 = Math.ffloor(2.0 * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(1239416832);
                if (get3 == null || !(var33 < get3.frames) || !false) {
                    if (var33 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var33;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1239416832, var33);
                            cd2.fastCheck.set(1239416832, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var11 = false;
            }
            var51 = !var11;
        } else {
            var51 = false;
        }
        if (var51) {
            this.createOnionSkin(this.skillInfos.props.alpha, this.skillInfos.props.duration3);
        }
    }

    public override function canUse(): Bool {
        if (super.canUse()) {
            return !this.dodgeLock;
        }
        return false;
    }

    public override function onReady(): Void {
        if (Main.ME.options.showDodgeCd) {
            this.hero.colorBlink(6737407, 0.7, 0.12);
        }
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
        var var231: Float;
        var parent4: tool.Controller;
        var parentGc: GamePad;
        var var39: Float;
        var var241: Float;
        var var244: Int;
        var device2: hxd.Pad;
        var var253: Float;
        var var258: Float;
        var var259: Float;
        var parent5: tool.Controller;
        var var291: Int;
        var var301: Bool;
        var var305: Int;
        var var315: Bool;
        var var319: Int;
        var var329: Bool;
        var var287: Float;
        var parent6: tool.Controller;
        var var359: Int;
        var var369: Bool;
        var var373: Int;
        var var382: Bool;
        var var386: Int;
        var var396: Bool;
        var parent7: tool.Controller;
        var parentGc2: GamePad;
        var var434: Float;
        var var435: Float;
        var var442: Int;
        var device3: hxd.Pad;
        var var452: Float;
        var var457: Float;
        var var459: Float;
        var hero6: en.Hero;
        var var640: Bool;
        var heroController3: tool.Controller.ControllerAccess;
        var var486: Int;
        var leftDeadZone4: Null<Float>;
        var parent8: tool.Controller;
        var var507: Int;
        var var517: Bool;
        var var521: Int;
        var var531: Bool;
        var var535: Int;
        var var545: Bool;
        var parent9: tool.Controller;
        var var575: Int;
        var var585: Bool;
        var var589: Int;
        var var599: Bool;
        var var603: Int;
        var var613: Bool;
        var var655: Bool;
        var var72: SpotFlags;
        var var660: Int;
        var hero8: en.Hero;
        var var686: Bool;
        var var689: SpotFlags;
        var var693: Int;
        var hero9: en.Hero;
        var var729: LevelMap;
        var var732: LevelMap;
        var cx2: Int;
        var var737: Int;
        var yr2: Float;
        var var757: LevelMap;
        var var789: Bool;
        var var769: LevelMap;
        var var771: Int;
        var var772: Int;
        super.onStart();
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var5 = null;
        } else {
            var5 = hero2._level.game.user;
        }
        if (var5.tutorial.complete("RichterDodge") && hero2.tutoTip != null) {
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
                        var231 = 0.0;
                        for (var235 in movementSticks) {
                            parent4 = heroController.parent;
                            parentGc = heroController.parent.gc;
                            if (leftDeadZone2 == null) {
                                var39 = -1.0;
                            } else {
                                var241 = cast(leftDeadZone2, Float);
                                var39 = (var241 < 0.0 ? 0.0 : (var241 > 1.0 ? 1.0 : var241));
                            }
                            if (parentGc.device != null) {
                                var244 = GamePad.MAPPING[var235];
                                if (var244 > -1 && var244 < parentGc.device.values.length) {
                                    device2 = parentGc.device;
                                    var253 = parentGc.device.values[var244];
                                } else {
                                    var253 = 0.0;
                                }
                                if (var39 < 0.0) {
                                    var258 = parentGc.deadZone;
                                } else {
                                    var258 = var39;
                                }
                                var259 = (-var258 < var253 && var253 < var258 ? 0.0 : var253);
                            } else {
                                var259 = 0.0;
                            }
                            var231 += var259;
                        }
                        var105 = var231 * var13;
                    }
                }
            }
        } else {
            var105 = 0.0;
        }
        if (var105 < 0.0) {
            var hero5: en.Hero = this.hero;
            if (hero5.onDirChange != null && hero5.dir != -1) {
                hero5.onDirChange(-1);
            }
            hero5.dir = -1;
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var272: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var movementSticks2: Array<Int> = heroController2.getMovementSticks(null);
            var leftDeadZone3: Null<Float> = heroController2.leftDeadZone;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                parent5 = heroController2.parent;
                var291 = parent5.get_bindings().primary[11];
                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var291 >= 0) {
                    var301 = hxd.Key.isDown(var291);
                } else {
                    var301 = false;
                }
                if (!var301) {
                    var305 = parent5.get_bindings().secondary[11];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var305 >= 0) {
                        var315 = hxd.Key.isDown(var305);
                    } else {
                        var315 = false;
                    }
                } else {
                    var315 = true;
                }
                if (!var315) {
                    var319 = parent5.get_bindings().third[11];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var319 >= 0) {
                        var329 = hxd.Key.isDown(var319);
                    } else {
                        var329 = false;
                    }
                } else {
                    var329 = true;
                }
                if (!(!var329 && !parent5.padIsDown(parent5.get_bindings().padA[11]) && !parent5.padIsDown(parent5.get_bindings().padB[11])) || parent5.padIsDown(parent5.get_bindings().padC[11])) {
                    var287 = -1.0 * var272;
                } else {
                    parent6 = heroController2.parent;
                    var359 = parent6.get_bindings().primary[13];
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var359 >= 0) {
                        var369 = hxd.Key.isDown(var359);
                    } else {
                        var369 = false;
                    }
                    if (!var369) {
                        var373 = parent6.get_bindings().secondary[13];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var373 >= 0) {
                            var382 = hxd.Key.isDown(var373);
                        } else {
                            var382 = false;
                        }
                    } else {
                        var382 = true;
                    }
                    if (!var382) {
                        var386 = parent6.get_bindings().third[13];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var386 >= 0) {
                            var396 = hxd.Key.isDown(var386);
                        } else {
                            var396 = false;
                        }
                    } else {
                        var396 = true;
                    }
                    if (!(!var396 && !parent6.padIsDown(parent6.get_bindings().padA[13]) && !parent6.padIsDown(parent6.get_bindings().padB[13])) || parent6.padIsDown(parent6.get_bindings().padC[13])) {
                        var287 = 1.0 * var272;
                    } else {
                        if (heroController2.parent.gc == null) {
                            var287 = 0.0;
                        } else {
                            var39 = 0.0;
                            for (var427 in movementSticks2) {
                                parent7 = heroController2.parent;
                                parentGc2 = heroController2.parent.gc;
                                if (leftDeadZone3 == null) {
                                    var434 = -1.0;
                                } else {
                                    var435 = cast(leftDeadZone3, Float);
                                    var434 = (var435 < 0.0 ? 0.0 : (var435 > 1.0 ? 1.0 : var435));
                                }
                                if (parentGc2.device != null) {
                                    var442 = GamePad.MAPPING[var427];
                                    if (var442 > -1 && var442 < parentGc2.device.values.length) {
                                        device3 = parentGc2.device;
                                        var452 = parentGc2.device.values[var442];
                                    } else {
                                        var452 = 0.0;
                                    }
                                    if (var434 < 0.0) {
                                        var457 = parentGc2.deadZone;
                                    } else {
                                        var457 = var434;
                                    }
                                    var459 = (-var457 < var452 && var452 < var457 ? 0.0 : var452);
                                } else {
                                    var459 = 0.0;
                                }
                                var39 += var459;
                            }
                            var287 = var39 * var272;
                        }
                    }
                }
            } else {
                var287 = 0.0;
            }
            if (var287 > 0.0) {
                hero6 = this.hero;
                if (hero6.onDirChange != null && hero6.dir != 1) {
                    hero6.onDirChange(1);
                }
                hero6.dir = 1;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1241513984);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var hero7: en.Hero = this.hero;
        if (hero7.collisionMode != CollisionMode.Ladder && hero7.collisionMode != CollisionMode.WallGrab) {
            var640 = false;
        } else {
            var hero3: en.Hero = this.hero;
            var var480: Float = hero3.dy + hero3.bdy;
            var39 = 0.0;
            if (!(var480 < 0.0)) {
                heroController3 = this.hero.controller;
                var486 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                heroController3.getMovementSticks(true);
                leftDeadZone4 = heroController3.leftDeadZone;
                if (!heroController3.manualLock && !heroController3.parent.isLocked && (heroController3.parent.exclusiveId == null || heroController3.parent.exclusiveId == heroController3.id) && !(Sys.time() < heroController3.parent.suspendTimer)) {
                    parent8 = heroController3.parent;
                    var507 = parent8.get_bindings().primary[12];
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var507 >= 0) {
                        var517 = hxd.Key.isDown(var507);
                    } else {
                        var517 = false;
                    }
                    if (!var517) {
                        var521 = parent8.get_bindings().secondary[12];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var521 >= 0) {
                            var531 = hxd.Key.isDown(var521);
                        } else {
                            var531 = false;
                        }
                    } else {
                        var531 = true;
                    }
                    if (!var531) {
                        var535 = parent8.get_bindings().third[12];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var535 >= 0) {
                            var545 = hxd.Key.isDown(var535);
                        } else {
                            var545 = false;
                        }
                    } else {
                        var545 = true;
                    }
                    if (!(!var545 && !parent8.padIsDown(parent8.get_bindings().padA[12]) && !parent8.padIsDown(parent8.get_bindings().padB[12])) || parent8.padIsDown(parent8.get_bindings().padC[12])) {
                        var39 = -1.0 * var486;
                    } else {
                        parent9 = heroController3.parent;
                        var575 = parent9.get_bindings().primary[10];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var575 >= 0) {
                            var585 = hxd.Key.isDown(var575);
                        } else {
                            var585 = false;
                        }
                        if (!var585) {
                            var589 = parent9.get_bindings().secondary[10];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var589 >= 0) {
                                var599 = hxd.Key.isDown(var589);
                            } else {
                                var599 = false;
                            }
                        } else {
                            var599 = true;
                        }
                        if (!var599) {
                            var603 = parent9.get_bindings().third[10];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var603 >= 0) {
                                var613 = hxd.Key.isDown(var603);
                            } else {
                                var613 = false;
                            }
                        } else {
                            var613 = true;
                        }
                        if (!(!var613 && !parent9.padIsDown(parent9.get_bindings().padA[10]) && !parent9.padIsDown(parent9.get_bindings().padB[10])) || parent9.padIsDown(parent9.get_bindings().padC[10])) {
                            var39 = 1.0 * var486;
                        } else {
                            var39 = 0.0;
                        }
                    }
                } else {
                    var39 = 0.0;
                }
                var640 = var39 > 0.0;
            } else {
                var640 = true;
            }
        }
        if (var640) {
            var map2: LevelMap = this.hero._level.map;
            var var652: Int = this.hero.cx + (this.hero.cy - 3) * map2.wid;
            if (var652 >= map2.fastSpots.length) {
                var655 = false;
            } else {
                var72 = map2.fastSpots[var652];
                if (var72 != null) {
                    if (31 < 1) {
                        var660 = var72.high;
                    } else {
                        var660 = var72.low;
                    }
                    var655 = var660 & 1 << 1 != 0;
                } else {
                    var655 = false;
                }
            }
            if (var655) {
                hero8 = this.hero;
                hero8.cy -= 2;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
            var map3: LevelMap = this.hero._level.map;
            var var683: Int = this.hero.cx + (this.hero.cy - 2) * map3.wid;
            if (var683 >= map3.fastSpots.length) {
                var686 = false;
            } else {
                var689 = map3.fastSpots[var683];
                if (var689 != null) {
                    if (31 < 1) {
                        var693 = var689.high;
                    } else {
                        var693 = var689.low;
                    }
                    var686 = var693 & 1 << 1 != 0;
                } else {
                    var686 = false;
                }
            }
            if (var686) {
                hero9 = this.hero;
                hero9.cy -= 1;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
        }
        this.hero.weaponsManager.startBackpackEffects(this.duration);
        this.hero.cancelMainSkills(tool.mainSkills.DiveAttack);
        this.hero.ignoreGround = null;
        var hero10: en.Hero = this.hero;
        FlashLight.create(hero10._level, (hero10.cx + hero10.xr) * 24.0, (hero10.cy + hero10.yr) * 24.0 - hero10.hei * 0.5, 24831, 96.0, 1.0, null, null);
        this.hero.stopClimbing();
        var hero11: en.Hero = this.hero;
        if (hero11._level != null) {
            if (hero11._level == null) {
                var729 = null;
            } else {
                var729 = hero11._level.map;
            }
            if (var729 != null) {
                if (hero11._level == null) {
                    var732 = null;
                } else {
                    var732 = hero11._level.map;
                }
                cx2 = hero11.cx;
                var737 = hero11.cy + 1;
                if (cx2 < 0 || cx2 >= var732.wid || var737 < 0 || var737 >= var732.hei || var732.collisions[cx2 + var737 * var732.wid] & 1 != 0) {
                    yr2 = hero11.yr;
                    if (hero11._level == null) {
                        var757 = null;
                    } else {
                        var757 = hero11._level.map;
                    }
                    var39 = var757.getGroundYr(hero11.cx, hero11.cy, hero11.xr, hero11.yr);
                    if (yr2 >= var39 && hero11.dy == 0.0) {
                        var789 = true;
                    } else {
                        if (!hero11.ignoreSlopes && Math.abs(hero11.dy) < 0.1) {
                            if (hero11._level == null) {
                                var769 = null;
                            } else {
                                var769 = hero11._level.map;
                            }
                            var771 = hero11.cx;
                            var772 = hero11.cy;
                            var789 = var771 >= 0 && var771 < var769.wid && var772 >= 0 && var772 < var769.hei && var769.collisions[var771 + var772 * var769.wid] & 512 != 0;
                        } else {
                            var789 = false;
                        }
                    }
                } else {
                    if (!hero11.ignoreSlopes && Math.abs(hero11.dy) < 0.1) {
                        if (hero11._level == null) {
                            var769 = null;
                        } else {
                            var769 = hero11._level.map;
                        }
                        var771 = hero11.cx;
                        var772 = hero11.cy;
                        var789 = var771 >= 0 && var771 < var769.wid && var772 >= 0 && var772 < var769.hei && var769.collisions[var771 + var772 * var769.wid] & 512 != 0;
                    } else {
                        var789 = false;
                    }
                }
            } else {
                var789 = false;
            }
        } else {
            var789 = false;
        }
        if (var789) {
            var hero12: en.Hero = this.hero;
            var hero4: en.Hero = this.hero;
            this.hero._level.fx.dodgeStart((hero12.cx + hero12.xr) * 24.0, (hero4.cy + hero4.yr) * 24.0, -this.hero.dir, 33023);
        }
        this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/purpleDLC_richterMode_dash.wav", hxd.res.Sound) : hxd.res.Sound), 0.66, null, null);
        this.hero.removeAllAffects(100);
        this.hero.removeAllAffects(98);
        this.hero.removeAllAffects(96);
        this.hero.disableRepellingForS(this.duration, true);
        this.hero.hasGravity = false;
        this.dodgeLock = true;
        this.hero.spr.get_anim().play("richterMode_tackle_start", null, null);
    }

    public override function onEnd(): Void {
        var e: tool.Team.TeamIterator;
        var var48: tool.Team;
        var e1: Entity;
        var hero3: en.Hero;
        var var17: Bool;
        var var18: Float;
        var var57: Float;
        var var65: Float;
        var var71: Float;
        var var79: Float;
        var cd2: tool.Cooldown;
        var var102: Float;
        var get2: tool.Cooldown.CdInst;
        var var29: tool.Cooldown.CdInst;
        var var154: Bool;
        var var182: Bool;
        var var206: Bool;
        super.onEnd();
        if (!this.cd.fastCheck.exists(1243611136) && !ui.Console.ME.flags.exists("roll")) {
            var hero2: en.Hero = this.hero;
            if (hero2._team == null) {
                e = null;
            } else {
                var48 = hero2._team;
                e = var48.opponentsIterator.reset(var48);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (Std.is(e1, en.Mob)) {
                    hero3 = this.hero;
                    if (e1 == null) {
                        var17 = false;
                    } else {
                        if (e1 == null) {
                            var18 = 99999.0;
                        } else {
                            var57 = (hero3.cx + hero3.xr) * 24.0;
                            var65 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                            var71 = (e1.cx + e1.xr) * 24.0;
                            var79 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var18 = (var57 - var71) * (var57 - var71) + (var65 - var79) * (var65 - var79);
                        }
                        var17 = var18 <= (hero3.radius + e1.radius) * (hero3.radius + e1.radius);
                    }
                } else {
                    var17 = false;
                }
                if (var17) {
                    this.extendDodgeRoll(0.1);
                    cd2 = this.cd;
                    var102 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1243611136);
                    if (get2 != null) {
                        if (var102 < get2.frames) {
                            if (!false) {
                                if (var102 <= 0.0) {
                                    if (get2 != null) {
                                        if (get2 != null) {
                                            cd2.cdList.remove(get2);
                                            get2.frames = 0.0;
                                            cd2.fastCheck.remove(get2.k);
                                        }
                                    } else {
                                        if (get2 != null) {
                                            get2.frames = var102;
                                        } else {
                                            var29 = new tool.Cooldown.CdInst(1243611136, var102);
                                            cd2.fastCheck.set(1243611136, var29);
                                            cd2.cdList.push(var29);
                                        }
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var102;
                                    } else {
                                        var29 = new tool.Cooldown.CdInst(1243611136, var102);
                                        cd2.fastCheck.set(1243611136, var29);
                                        cd2.cdList.push(var29);
                                    }
                                }
                            }
                        } else {
                            if (var102 <= 0.0) {
                                if (get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var102;
                                    } else {
                                        var29 = new tool.Cooldown.CdInst(1243611136, var102);
                                        cd2.fastCheck.set(1243611136, var29);
                                        cd2.cdList.push(var29);
                                    }
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var102;
                                } else {
                                    var29 = new tool.Cooldown.CdInst(1243611136, var102);
                                    cd2.fastCheck.set(1243611136, var29);
                                    cd2.cdList.push(var29);
                                }
                            }
                        }
                    } else {
                        if (var102 <= 0.0) {
                            if (get2 != null) {
                                if (get2 != null) {
                                    cd2.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    cd2.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var102;
                                } else {
                                    var29 = new tool.Cooldown.CdInst(1243611136, var102);
                                    cd2.fastCheck.set(1243611136, var29);
                                    cd2.cdList.push(var29);
                                }
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var102;
                            } else {
                                var29 = new tool.Cooldown.CdInst(1243611136, var102);
                                cd2.fastCheck.set(1243611136, var29);
                                cd2.cdList.push(var29);
                            }
                        }
                    }
                    return;
                }
            }
        }
        var map2: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        if (heroCx < 0 || heroCx >= map2.wid || heroCy < 0 || heroCy >= map2.hei || map2.collisions[heroCx + heroCy * map2.wid] & 1 != 0) {
            var map3: LevelMap = this.hero._level.map;
            var heroCx2: Int = this.hero.cx;
            var heroCy2: Int = this.hero.cy;
            var154 = heroCx2 >= 0 && heroCx2 < map3.wid && heroCy2 >= 0 && heroCy2 < map3.hei && map3.collisions[heroCx2 + heroCy2 * map3.wid] & 64 != 0;
        } else {
            var154 = false;
        }
        if (var154) {
            this.extendDodgeRoll(0.1);
            var map5: LevelMap = this.hero._level.map;
            var var163: Int = this.hero.cx + this.hero.dir;
            var heroCy3: Int = this.hero.cy;
            var182 = var163 < 0 || var163 >= map5.wid || heroCy3 < 0 || heroCy3 >= map5.hei || map5.collisions[var163 + heroCy3 * map5.wid] & 225 == 1;
        } else {
            this.applyEndDodgeMovement();
            this.hero.hasGravity = true;
            return;
        }
        if (var182) {
            var map4: LevelMap = this.hero._level.map;
            var var189: Int = this.hero.cx + this.hero.dir;
            var heroCy4: Int = this.hero.cy;
            var206 = !(var189 >= 0 && var189 < map4.wid && heroCy4 >= 0 && heroCy4 < map4.hei && map4.collisions[var189 + heroCy4 * map4.wid] & 64 != 0);
        } else {
            var206 = false;
        }
        if (var206) {
            var hero4: en.Hero = this.hero;
            var var212: Int = (-this.hero.dir >= 0 ? 1 : -1);
            if (hero4.onDirChange != null && hero4.dir != var212) {
                hero4.onDirChange(var212);
            }
            hero4.dir = var212;
        }
    }

    public override function onCancel(): Void {
        this.hero.hasGravity = true;
        if (this.hero.affects[3].length <= 0) {
            return;
        }
        var hero2: en.Hero = this.hero;
        hero2.dx *= 0.5;
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(0);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
        super.onCancel();
    }

    public function applyDodgeMovement(): Void {
        var var35: Float;
        var var50: Float;
        var var19: Null<Float>;
        var heroDir: Int = this.hero.dir;
        var propsSpeedComboRoll: Float = this.hero.get_infos().props.speedComboRoll;
        var hero2: en.Hero = this.hero;
        var var7: Float = heroDir;
        var spdComboKills2: Float = hero2.spdComboKills;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = hero2.get_infos().props;
        if (spdComboKills2 >= props2.speedComboMaxMobs) {
            var35 = 1.0;
        } else {
            var35 = (hero2.spdComboKills >= hero2.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
        }
        var var42: Float = 1.0 + propsSpeedComboRoll * var35;
        if (this.hero.affects[116].length > 0) {
            var50 = this.hero.getHighestAffectValue(116);
        } else {
            var50 = 0.0;
        }
        if (this.hero.affects[72].length > 0) {
            var19 = (cast Data.item.byId.get("P_Traps") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct2;
        } else {
            var19 = 0.0;
        }
        var var102: Float = var7 * (var42 + 0.33 * (var50 + cast(var19, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
        var propsSpeed: Float = cast(this.skillInfos.props.speed, Float);
        var var113: Float = cast(this.skillInfos.props.speed, Float) * cast(this.skillInfos.props.pct, Float);
        var var116: Float = this.cd._getRatio(721420288);
        this.hero.dx = var102 * ((var113 - propsSpeed) * ((1.0 - var116) * (1.0 - var116)) + propsSpeed);
        this.hero.dy = 0.0;
    }

    public function applyEndDodgeMovement(): Void {
        var map2: LevelMap = this.hero._level.map;
        var var17: Int = this.hero.cx + this.hero.dir;
        var heroCy: Int = this.hero.cy;
        if (!(var17 < 0 || var17 >= map2.wid || heroCy < 0 || heroCy >= map2.hei || map2.collisions[var17 + heroCy * map2.wid] & 1 != 0)) {
            var hero2: en.Hero = this.hero;
            hero2.dx *= 0.75;
        } else {
            this.hero.dx = 0.0;
        }
    }

    public function extendDodgeRoll(sec: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.hero.setAffectS(3, sec);
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(721420288);
        if (get2 == null || !(var21 < get2.frames) || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(721420288, var21);
                    cd2.fastCheck.set(721420288, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(719323136);
        if (get3 == null || !(var43 < get3.frames) || !false) {
            if (var43 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var43;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(719323136, var43);
                    cd3.fastCheck.set(719323136, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.hero.disableRepellingForS(sec, null);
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

    public function onBackpackWeaponHit(weapon: tool.Cooldown.Weapon, target: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var targetCd: tool.Cooldown = target.cd;
        var var20: Float = Math.ffloor(this.cooldown * target.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = targetCd.fastCheck.get(1237319680);
        if (get2 == null || !(var20 < get2.frames) || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    targetCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    targetCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1237319680, var20);
                    targetCd.fastCheck.set(1237319680, cdInst);
                    targetCd.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        switch (x) {
            case 15:
                if (isActive) {
                    super.cancel();
                }
            case 77:
                if (isActive) {
                    this.cooldown = this.skillInfos.cooldown * cast((cast Data.item.byId.get("ExtraHeal") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.buff, Float);
                } else {
                    this.cooldown = this.skillInfos.cooldown;
                }
        }
    }

    public override function onPickItem(from: Entity, i: tool.InventItem): Void {
        var var7: String;
        super.onPickItem(from, i);
        var iKind: tool.InventItemKind = i.kind;
        switch (iKind) {
            case Weapon(enumParam38):
                var7 = enumParam38;
            case Active(enumParam39):
                var7 = enumParam39;
            case Talisman(enumParam40):
                var7 = enumParam40;
            case BagItem(enumParam41):
                var7 = enumParam41;
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam42):
                var7 = enumParam42;
            case PreciousLoot(enumParam43):
                var7 = enumParam43;
            case Meta(enumParam44):
                var7 = enumParam44;
            case Perk(enumParam45):
                var7 = enumParam45;
            case Skin(enumParam46):
                var7 = enumParam46;
            case Head(enumParam47):
                var7 = enumParam47;
            case Aspect(enumParam48):
                var7 = enumParam48;
            case BossRushStatueUnlock(enumParam49):
                var7 = enumParam49;
        }
        if (var7 == this.skillInfos.requiredItem && this.hero._level.game.user.tutorial.tryToStart("RichterDodge")) {
            this.hero.createTutoControlTip(1, GetText.inlineL113(Lang.t, "DLCP_DASH_RUNE_NAME", null));
        }
    }

    public override function shouldHaveSmallHitbox(): Bool {
        return this.hero.affects[3].length > 0;
    }

    public override function canWallGrab(): Bool {
        return !super.isActive();
    }

    public override function canJumpThroughUp(): Bool {
        return !super.isActive();
    }

    public override function canPreventStuckInWall(cx: Int, cy: Int): Bool {
        var var17: Int;
        if (super.isActive()) {
            var map2: LevelMap = this.hero._level.map;
            if (cx >= 0 && cx < map2.wid && cy >= 0 && cy < map2.hei) {
                var17 = map2.collisions[cx + cy * map2.wid];
            } else {
                return false;
            }
            return var17 & 64 != 0;
        }
        return false;
    }

    public override function canBreakDoors(): Bool {
        return super.isActive();
    }

    public override function canBreakTiles(): Bool {
        return super.isActive();
    }

    public override function getCLID(): Int {
        return tool.mainSkills.RichterDodge.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.dodgeLock ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dodgeLock");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mainSkills.RichterDodge.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.dodgeLock = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.dodgeLock = input2.get(inPos2) != 0;
    }
}
