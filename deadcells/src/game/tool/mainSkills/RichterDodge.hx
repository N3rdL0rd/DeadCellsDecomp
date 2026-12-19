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
        super.passivePreUpdate();
        var hero2: en.Hero = this.hero;
        var var20: Bool;
        if (hero2._level != null) {
            var var4: LevelMap;
            if (hero2._level == null) {
                var4 = null;
            } else {
                var4 = hero2._level.map;
            }
            if (var4 != null) {
                var var26: LevelMap;
                if (hero2._level == null) {
                    var26 = null;
                } else {
                    var26 = hero2._level.map;
                }
                var cx2: Int;
                cx2 = hero2.cx;
                var var28: Int;
                var28 = hero2.cy + 1;
                var var51: LevelMap;
                var var53: Int;
                var var54: Int;
                if (cx2 < 0 || cx2 >= var26.wid || var28 < 0 || var28 >= var26.hei || var26.collisions[cx2 + var28 * var26.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = hero2.yr;
                    var var10: LevelMap;
                    if (hero2._level == null) {
                        var10 = null;
                    } else {
                        var10 = hero2._level.map;
                    }
                    var groundYr: Float;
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
        var var2: Float = 1.0 - this.cd._getRatio(721420288);
        var var9: Bool;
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
        if (var9 && !this.cd._hasSetF(1239416832, 2.0, false)) {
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
        super.onStart();
        var hero2: en.Hero = this.hero;
        var var5: User;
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
        var var105: Float;
        var var39: Float;
        if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
            var parent3: tool.Controller = heroController.parent;
            var var30: Int = parent3.get_bindings().primary[11];
            var var113: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var30 >= 0) {
                var113 = hxd.Key.isDown(var30);
            } else {
                var113 = false;
            }
            var var35: Bool;
            if (!var113) {
                var var117: Int;
                var117 = parent3.get_bindings().secondary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var117 >= 0) {
                    var35 = hxd.Key.isDown(var117);
                } else {
                    var35 = false;
                }
            } else {
                var35 = true;
            }
            var var37: Bool;
            if (!var35) {
                var var129: Int;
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
                var parent2: tool.Controller;
                parent2 = heroController.parent;
                var var168: Int;
                var168 = parent2.get_bindings().primary[13];
                var var178: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var168 >= 0) {
                    var178 = hxd.Key.isDown(var168);
                } else {
                    var178 = false;
                }
                var var40: Bool;
                if (!var178) {
                    var var182: Int;
                    var182 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var182 >= 0) {
                        var40 = hxd.Key.isDown(var182);
                    } else {
                        var40 = false;
                    }
                } else {
                    var40 = true;
                }
                var var42: Bool;
                if (!var40) {
                    var var194: Int;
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
                        var var231: Float;
                        var231 = 0.0;
                        for (var235 in movementSticks) {
                            var parent4: tool.Controller;
                            parent4 = heroController.parent;
                            var parentGc: GamePad;
                            parentGc = heroController.parent.gc;
                            if (leftDeadZone2 == null) {
                                var39 = -1.0;
                            } else {
                                var var241: Float;
                                var241 = cast(leftDeadZone2, Float);
                                var39 = (var241 < 0.0 ? 0.0 : (var241 > 1.0 ? 1.0 : var241));
                            }
                            var var259: Float;
                            if (parentGc.device != null) {
                                var var244: Int;
                                var244 = GamePad.MAPPING[var235];
                                var var253: Float;
                                if (var244 > -1 && var244 < parentGc.device.values.length) {
                                    var device2: hxd.Pad;
                                    device2 = parentGc.device;
                                    var253 = parentGc.device.values[var244];
                                } else {
                                    var253 = 0.0;
                                }
                                var var258: Float;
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
            var var287: Float;
            if (!heroController2.manualLock && !heroController2.parent.isLocked && (heroController2.parent.exclusiveId == null || heroController2.parent.exclusiveId == heroController2.id) && !(Sys.time() < heroController2.parent.suspendTimer)) {
                var parent5: tool.Controller;
                parent5 = heroController2.parent;
                var var291: Int;
                var291 = parent5.get_bindings().primary[11];
                var var301: Bool;
                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var291 >= 0) {
                    var301 = hxd.Key.isDown(var291);
                } else {
                    var301 = false;
                }
                var var315: Bool;
                if (!var301) {
                    var var305: Int;
                    var305 = parent5.get_bindings().secondary[11];
                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var305 >= 0) {
                        var315 = hxd.Key.isDown(var305);
                    } else {
                        var315 = false;
                    }
                } else {
                    var315 = true;
                }
                var var329: Bool;
                if (!var315) {
                    var var319: Int;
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
                    var parent6: tool.Controller;
                    parent6 = heroController2.parent;
                    var var359: Int;
                    var359 = parent6.get_bindings().primary[13];
                    var var369: Bool;
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var359 >= 0) {
                        var369 = hxd.Key.isDown(var359);
                    } else {
                        var369 = false;
                    }
                    var var382: Bool;
                    if (!var369) {
                        var var373: Int;
                        var373 = parent6.get_bindings().secondary[13];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var373 >= 0) {
                            var382 = hxd.Key.isDown(var373);
                        } else {
                            var382 = false;
                        }
                    } else {
                        var382 = true;
                    }
                    var var396: Bool;
                    if (!var382) {
                        var var386: Int;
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
                                var parent7: tool.Controller;
                                parent7 = heroController2.parent;
                                var parentGc2: GamePad;
                                parentGc2 = heroController2.parent.gc;
                                var var434: Float;
                                if (leftDeadZone3 == null) {
                                    var434 = -1.0;
                                } else {
                                    var var435: Float;
                                    var435 = cast(leftDeadZone3, Float);
                                    var434 = (var435 < 0.0 ? 0.0 : (var435 > 1.0 ? 1.0 : var435));
                                }
                                var var459: Float;
                                if (parentGc2.device != null) {
                                    var var442: Int;
                                    var442 = GamePad.MAPPING[var427];
                                    var var452: Float;
                                    if (var442 > -1 && var442 < parentGc2.device.values.length) {
                                        var device3: hxd.Pad;
                                        device3 = parentGc2.device;
                                        var452 = parentGc2.device.values[var442];
                                    } else {
                                        var452 = 0.0;
                                    }
                                    var var457: Float;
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
                var hero6: en.Hero;
                hero6 = this.hero;
                if (hero6.onDirChange != null && hero6.dir != 1) {
                    hero6.onDirChange(1);
                }
                hero6.dir = 1;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1241513984);
        var hero7: en.Hero = this.hero;
        var var640: Bool;
        if (hero7.collisionMode != CollisionMode.Ladder && hero7.collisionMode != CollisionMode.WallGrab) {
            var640 = false;
        } else {
            var hero3: en.Hero = this.hero;
            var var480: Float = hero3.dy + hero3.bdy;
            var39 = 0.0;
            if (!(var480 < 0.0)) {
                var heroController3: tool.Controller.ControllerAccess;
                heroController3 = this.hero.controller;
                var var486: Int;
                var486 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                heroController3.getMovementSticks(true);
                var leftDeadZone4: Null<Float>;
                leftDeadZone4 = heroController3.leftDeadZone;
                if (!heroController3.manualLock && !heroController3.parent.isLocked && (heroController3.parent.exclusiveId == null || heroController3.parent.exclusiveId == heroController3.id) && !(Sys.time() < heroController3.parent.suspendTimer)) {
                    var parent8: tool.Controller;
                    parent8 = heroController3.parent;
                    var var507: Int;
                    var507 = parent8.get_bindings().primary[12];
                    var var517: Bool;
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var507 >= 0) {
                        var517 = hxd.Key.isDown(var507);
                    } else {
                        var517 = false;
                    }
                    var var531: Bool;
                    if (!var517) {
                        var var521: Int;
                        var521 = parent8.get_bindings().secondary[12];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var521 >= 0) {
                            var531 = hxd.Key.isDown(var521);
                        } else {
                            var531 = false;
                        }
                    } else {
                        var531 = true;
                    }
                    var var545: Bool;
                    if (!var531) {
                        var var535: Int;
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
                        var parent9: tool.Controller;
                        parent9 = heroController3.parent;
                        var var575: Int;
                        var575 = parent9.get_bindings().primary[10];
                        var var585: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var575 >= 0) {
                            var585 = hxd.Key.isDown(var575);
                        } else {
                            var585 = false;
                        }
                        var var599: Bool;
                        if (!var585) {
                            var var589: Int;
                            var589 = parent9.get_bindings().secondary[10];
                            if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var589 >= 0) {
                                var599 = hxd.Key.isDown(var589);
                            } else {
                                var599 = false;
                            }
                        } else {
                            var599 = true;
                        }
                        var var613: Bool;
                        if (!var599) {
                            var var603: Int;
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
            var var655: Bool;
            if (var652 >= map2.fastSpots.length) {
                var655 = false;
            } else {
                var var72: SpotFlags;
                var72 = map2.fastSpots[var652];
                if (var72 != null) {
                    var var660: Int;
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
                var hero8: en.Hero;
                hero8 = this.hero;
                hero8.cy -= 2;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
            var map3: LevelMap = this.hero._level.map;
            var var683: Int = this.hero.cx + (this.hero.cy - 2) * map3.wid;
            var var686: Bool;
            if (var683 >= map3.fastSpots.length) {
                var686 = false;
            } else {
                var var689: SpotFlags;
                var689 = map3.fastSpots[var683];
                if (var689 != null) {
                    var var693: Int;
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
                var hero9: en.Hero;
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
        var var789: Bool;
        if (hero11._level != null) {
            var var729: LevelMap;
            if (hero11._level == null) {
                var729 = null;
            } else {
                var729 = hero11._level.map;
            }
            if (var729 != null) {
                var var732: LevelMap;
                if (hero11._level == null) {
                    var732 = null;
                } else {
                    var732 = hero11._level.map;
                }
                var cx2: Int;
                cx2 = hero11.cx;
                var var737: Int;
                var737 = hero11.cy + 1;
                var var769: LevelMap;
                var var771: Int;
                var var772: Int;
                if (cx2 < 0 || cx2 >= var732.wid || var737 < 0 || var737 >= var732.hei || var732.collisions[cx2 + var737 * var732.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = hero11.yr;
                    var var757: LevelMap;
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
        super.onEnd();
        if (!this.cd.fastCheck.exists(1243611136) && !ui.Console.ME.flags.exists("roll")) {
            var hero2: en.Hero = this.hero;
            var e: tool.Team.TeamIterator;
            if (hero2._team == null) {
                e = null;
            } else {
                var var48: tool.Team;
                var48 = hero2._team;
                e = var48.opponentsIterator.reset(var48);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var17: Bool;
                if (Std.is(e1, en.Mob)) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    if (e1 == null) {
                        var17 = false;
                    } else {
                        var var18: Float;
                        if (e1 == null) {
                            var18 = 99999.0;
                        } else {
                            var var57: Float;
                            var57 = (hero3.cx + hero3.xr) * 24.0;
                            var var65: Float;
                            var65 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                            var var71: Float;
                            var71 = (e1.cx + e1.xr) * 24.0;
                            var var79: Float;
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
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var var102: Float;
                    var102 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = cd2.fastCheck.get(1243611136);
                    var var29: tool.Cooldown.CdInst;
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
        var var154: Bool;
        if (heroCx < 0 || heroCx >= map2.wid || heroCy < 0 || heroCy >= map2.hei || map2.collisions[heroCx + heroCy * map2.wid] & 1 != 0) {
            var map3: LevelMap = this.hero._level.map;
            var heroCx2: Int = this.hero.cx;
            var heroCy2: Int = this.hero.cy;
            var154 = heroCx2 >= 0 && heroCx2 < map3.wid && heroCy2 >= 0 && heroCy2 < map3.hei && map3.collisions[heroCx2 + heroCy2 * map3.wid] & 64 != 0;
        } else {
            var154 = false;
        }
        var var182: Bool;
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
        var var206: Bool;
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
        heroCd._unsetK(0);
        super.onCancel();
    }

    public function applyDodgeMovement(): Void {
        var heroDir: Int = this.hero.dir;
        var propsSpeedComboRoll: Float = this.hero.get_infos().props.speedComboRoll;
        var hero2: en.Hero = this.hero;
        var var7: Float = heroDir;
        var spdComboKills2: Float = hero2.spdComboKills;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = hero2.get_infos().props;
        var var35: Float;
        if (spdComboKills2 >= props2.speedComboMaxMobs) {
            var35 = 1.0;
        } else {
            var35 = (hero2.spdComboKills >= hero2.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
        }
        var var42: Float = 1.0 + propsSpeedComboRoll * var35;
        var var50: Float;
        if (this.hero.affects[116].length > 0) {
            var50 = this.hero.getHighestAffectValue(116);
        } else {
            var50 = 0.0;
        }
        var var19: Null<Float>;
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
        this.hero.setAffectS(3, sec);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(721420288, sec * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(719323136, sec * this.cd.baseFps, false);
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
        var targetCd: tool.Cooldown = target.cd;
        targetCd._setF(1237319680, this.cooldown * target.cd.baseFps, false);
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
        super.onPickItem(from, i);
        var iKind: tool.InventItemKind = i.kind;
        var var7: String;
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
        if (super.isActive()) {
            var map2: LevelMap = this.hero._level.map;
            var var17: Int;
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
        this.dodgeLock = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
