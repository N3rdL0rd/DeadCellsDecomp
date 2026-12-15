// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.data.GetText;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
class DodgeRoll extends tool.mainSkills.Dodge {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.mainSkills.DodgeRoll);

    public var stopDodgeOnCliff: Bool;
    public var dodgeCancelCpt: Float;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: { var cooldown: Float; var duration: Float; @:optional var flags: Null<Int>; @:optional var forbiddenItem: String; @:optional var props: { @:optional var affect: Null<Float>; @:optional var alpha: Null<Float>; @:optional var buff: Null<Float>; @:optional var buff2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var color3: Null<Int>; @:optional var count: Null<Int>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var pct: Null<Float>; @:optional var pct2: Null<Float>; @:optional var pct3: Null<Float>; @:optional var power: Null<Float>; @:optional var power2: Null<Float>; @:optional var power3: Null<Float>; @:optional var radius: Null<Float>; @:optional var radius2: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; }; @:optional var requiredItem: String; @:optional var skill: String; }) {
        this.dodgeCancelCpt = 0.0;
        this.stopDodgeOnCliff = false;
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.heroSignals.landSignal.add(this.onOwnerLand, null, null, null);
        this.hero.heroSignals.backpackWeaponHitSignal.add(this.onBackpackWeaponHit, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.landSignal.remove(this.onOwnerLand);
        this.hero.heroSignals.backpackWeaponHitSignal.remove(this.onBackpackWeaponHit);
    }

    public override function activePreUpdate(): Void {
        var var16: tool.Controller.ControllerAccess;
        var var93: Int;
        var var94: Array<Int>;
        var var21: Null<Float>;
        var var104: tool.Controller;
        var var30: Int;
        var var112: Bool;
        var var116: Int;
        var var34: Bool;
        var var128: Int;
        var var36: Bool;
        var var103: Float;
        var var29: tool.Controller;
        var var165: Int;
        var var175: Bool;
        var var179: Int;
        var var39: Bool;
        var var191: Int;
        var var41: Bool;
        var var26: Float;
        var var233: tool.Controller;
        var var234: GamePad;
        var var43: Float;
        var var235: Float;
        var var237: Array<Int>;
        var var238: Int;
        var var251: Float;
        var var252: Float;
        var var255: Bool;
        var var264: Float;
        var var265: Bool;
        var var266: en.Hero;
        var var9: LevelMap;
        var var271: LevelMap;
        var var273: Int;
        var var276: Int;
        var var294: Float;
        var var59: LevelMap;
        var var325: Bool;
        var var305: LevelMap;
        var var307: Int;
        var var308: Int;
        var var326: tool.Cooldown;
        var var63: tool.Cooldown.CdInst;
        var var64: tool.Cooldown.CdInst;
        var var351: AnimManager;
        var var368: tool.Controller.ControllerAccess;
        var var373: Int;
        var var375: Array<Int>;
        var var378: Null<Float>;
        var var390: tool.Controller;
        var var394: Int;
        var var404: Bool;
        var var408: Int;
        var var418: Bool;
        var var422: Int;
        var var432: Bool;
        var var389: Float;
        var var458: tool.Controller;
        var var462: Int;
        var var472: Bool;
        var var476: Int;
        var var70: Bool;
        var var489: Int;
        var var71: Bool;
        var var533: tool.Controller;
        var var534: GamePad;
        var var536: Float;
        var var537: Float;
        var var543: Array<Int>;
        var var545: Int;
        var var556: Float;
        var var561: Float;
        var var562: Float;
        var var568: Bool;
        var var582: Float;
        var var583: Bool;
        var var584: en.Hero;
        var var587: LevelMap;
        var var590: LevelMap;
        var var592: Int;
        var var595: Int;
        var var613: Float;
        var var615: LevelMap;
        var var649: Bool;
        var var629: LevelMap;
        var var631: Int;
        var var632: Int;
        var var651: tool.Cooldown;
        var var661: Float;
        var var665: tool.Cooldown.CdInst;
        var var675: tool.Cooldown.CdInst;
        var var687: AnimManager;
        var device2: hxd.Pad;
        var device3: hxd.Pad;
        var map2: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        if (heroCx >= 0 && heroCx < map2.wid && heroCy >= 0 && heroCy < map2.hei) {
            if (map2.collisions[heroCx + heroCy * map2.wid] & 64 == 0 && !this.cd.fastCheck.exists(1262485504)) {
                if (this.hero.dir == 1) {
                    var16 = this.hero.controller;
                    var93 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var94 = var16.getMovementSticks(null);
                    var21 = var16.leftDeadZone;
                    if (!var16.manualLock && !var16.parent.isLocked && (var16.parent.exclusiveId == null || var16.parent.exclusiveId == var16.id) && !(Sys.time() < var16.parent.suspendTimer)) {
                        var104 = var16.parent;
                        var30 = var104.get_bindings().primary[11];
                        if (var104.mode & tool.Controller.ENABLE_KEY != 0 && var30 >= 0) {
                            var112 = hxd.Key.isDown(var30);
                        } else {
                            var112 = false;
                        }
                        if (!var112) {
                            var116 = var104.get_bindings().secondary[11];
                            if (var104.mode & tool.Controller.ENABLE_KEY != 0 && var116 >= 0) {
                                var34 = hxd.Key.isDown(var116);
                            } else {
                                var34 = false;
                            }
                        } else {
                            var34 = true;
                        }
                        if (!var34) {
                            var128 = var104.get_bindings().third[11];
                            if (var104.mode & tool.Controller.ENABLE_KEY != 0 && var128 >= 0) {
                                var36 = hxd.Key.isDown(var128);
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = true;
                        }
                        if (!(!var36 && !var104.padIsDown(var104.get_bindings().padA[11]) && !var104.padIsDown(var104.get_bindings().padB[11])) || var104.padIsDown(var104.get_bindings().padC[11])) {
                            var103 = -1.0 * var93;
                        } else {
                            var29 = var16.parent;
                            var165 = var29.get_bindings().primary[13];
                            if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var165 >= 0) {
                                var175 = hxd.Key.isDown(var165);
                            } else {
                                var175 = false;
                            }
                            if (!var175) {
                                var179 = var29.get_bindings().secondary[13];
                                if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var179 >= 0) {
                                    var39 = hxd.Key.isDown(var179);
                                } else {
                                    var39 = false;
                                }
                            } else {
                                var39 = true;
                            }
                            if (!var39) {
                                var191 = var29.get_bindings().third[13];
                                if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var191 >= 0) {
                                    var41 = hxd.Key.isDown(var191);
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = true;
                            }
                            if (!(!var41 && !var29.padIsDown(var29.get_bindings().padA[13]) && !var29.padIsDown(var29.get_bindings().padB[13])) || var29.padIsDown(var29.get_bindings().padC[13])) {
                                var103 = 1.0 * var93;
                            } else {
                                if (var16.parent.gc == null) {
                                    var103 = 0.0;
                                } else {
                                    var26 = 0.0;
                                    for (var229 in var94) {
                                        var233 = var16.parent;
                                        var234 = var233.gc;
                                        if (var21 == null) {
                                            var43 = -1.0;
                                            var235 = -1.0;
                                        } else {
                                            var43 = cast(var21, Float);
                                            var235 = (var43 < 0.0 ? 0.0 : (var43 > 1.0 ? 1.0 : var43));
                                        }
                                        if (var234.device != null) {
                                            var237 = GamePad.MAPPING;
                                            var238 = var237[var229];
                                            if (var238 > -1 && var238 < var234.device.values.length) {
                                                var43 = var234.device.values[var238];
                                            } else {
                                                var43 = 0.0;
                                            }
                                            if (var235 < 0.0) {
                                                var251 = var234.deadZone;
                                            } else {
                                                var251 = var235;
                                            }
                                            var252 = (-var251 < var43 && var43 < var251 ? 0.0 : var43);
                                        } else {
                                            var252 = 0.0;
                                        }
                                        var43 = var26 + var252;
                                        var26 = var43;
                                    }
                                    var103 = var26 * var93;
                                }
                            }
                        }
                    } else {
                        var103 = 0.0;
                    }
                    var255 = var103 < 0.0;
                } else {
                    var255 = false;
                }
                if (var255) {
                    var264 = this.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                    this.dodgeCancelCpt = var264;
                    var265 = var264 >= super.secToFrames(0.1);
                } else {
                    var265 = false;
                }
                if (var265) {
                    super.cancel();
                    var266 = this.hero;
                    if (var266._level != null) {
                        if (var266._level == null) {
                            var9 = null;
                        } else {
                            var9 = var266._level.map;
                        }
                        if (var9 != null) {
                            if (var266._level == null) {
                                var271 = null;
                            } else {
                                var271 = var266._level.map;
                            }
                            var273 = var266.cx;
                            var276 = var266.cy + 1;
                            if (var273 < 0 || var273 >= var271.wid || var276 < 0 || var276 >= var271.hei || var271.collisions[var273 + var276 * var271.wid] & 1 != 0) {
                                var294 = var266.yr;
                                if (var266._level == null) {
                                    var59 = null;
                                } else {
                                    var59 = var266._level.map;
                                }
                                var26 = var59.getGroundYr(var266.cx, var266.cy, var266.xr, var266.yr);
                                if (var294 >= var26 && var266.dy == 0.0) {
                                    var325 = true;
                                } else {
                                    if (!var266.ignoreSlopes && Math.abs(var266.dy) < 0.1) {
                                        if (var266._level == null) {
                                            var305 = null;
                                        } else {
                                            var305 = var266._level.map;
                                        }
                                        var307 = var266.cx;
                                        var308 = var266.cy;
                                        var325 = var307 >= 0 && var307 < var305.wid && var308 >= 0 && var308 < var305.hei && var305.collisions[var307 + var308 * var305.wid] & 512 != 0;
                                    } else {
                                        var325 = false;
                                    }
                                }
                            } else {
                                if (!var266.ignoreSlopes && Math.abs(var266.dy) < 0.1) {
                                    if (var266._level == null) {
                                        var305 = null;
                                    } else {
                                        var305 = var266._level.map;
                                    }
                                    var307 = var266.cx;
                                    var308 = var266.cy;
                                    var325 = var307 >= 0 && var307 < var305.wid && var308 >= 0 && var308 < var305.hei && var305.collisions[var307 + var308 * var305.wid] & 512 != 0;
                                } else {
                                    var325 = false;
                                }
                            }
                        } else {
                            var325 = false;
                        }
                    } else {
                        var325 = false;
                    }
                    if (var325) {
                        var326 = this.hero.cd;
                        var43 = Math.ffloor(0.3 * this.hero.cd.baseFps * 1000.0);
                        var43 /= 1000.0;
                        var63 = var326.fastCheck.get(1264582656);
                        if (var63 == null || !(var43 < var63.frames) || !false) {
                            if (var43 <= 0.0 && var63 != null) {
                                if (var63 != null) {
                                    var326.cdList.remove(var63);
                                    var63.frames = 0.0;
                                    var326.fastCheck.remove(var63.k);
                                }
                            } else {
                                if (var63 != null) {
                                    var63.frames = var43;
                                } else {
                                    var64 = new tool.Cooldown.CdInst(1264582656, var43);
                                    var326.fastCheck.set(1264582656, var64);
                                    var326.cdList.push(var64);
                                }
                            }
                        }
                        var351 = this.hero.spr.get_anim().play("rollRun", null, null);
                        if (!var351.destroyed && var351.stack.length > 0) {
                            var351.stack[var351.stack.length - 1].speed = 0.6;
                        }
                    }
                } else {
                    if (this.hero.dir == -1) {
                        var368 = this.hero.controller;
                        var373 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var375 = var368.getMovementSticks(null);
                        var378 = var368.leftDeadZone;
                        if (!var368.manualLock && !var368.parent.isLocked && (var368.parent.exclusiveId == null || var368.parent.exclusiveId == var368.id) && !(Sys.time() < var368.parent.suspendTimer)) {
                            var390 = var368.parent;
                            var394 = var390.get_bindings().primary[11];
                            if (var390.mode & tool.Controller.ENABLE_KEY != 0 && var394 >= 0) {
                                var404 = hxd.Key.isDown(var394);
                            } else {
                                var404 = false;
                            }
                            if (!var404) {
                                var408 = var390.get_bindings().secondary[11];
                                if (var390.mode & tool.Controller.ENABLE_KEY != 0 && var408 >= 0) {
                                    var418 = hxd.Key.isDown(var408);
                                } else {
                                    var418 = false;
                                }
                            } else {
                                var418 = true;
                            }
                            if (!var418) {
                                var422 = var390.get_bindings().third[11];
                                if (var390.mode & tool.Controller.ENABLE_KEY != 0 && var422 >= 0) {
                                    var432 = hxd.Key.isDown(var422);
                                } else {
                                    var432 = false;
                                }
                            } else {
                                var432 = true;
                            }
                            if (!(!var432 && !var390.padIsDown(var390.get_bindings().padA[11]) && !var390.padIsDown(var390.get_bindings().padB[11])) || var390.padIsDown(var390.get_bindings().padC[11])) {
                                var389 = -1.0 * var373;
                            } else {
                                var458 = var368.parent;
                                var462 = var458.get_bindings().primary[13];
                                if (var458.mode & tool.Controller.ENABLE_KEY != 0 && var462 >= 0) {
                                    var472 = hxd.Key.isDown(var462);
                                } else {
                                    var472 = false;
                                }
                                if (!var472) {
                                    var476 = var458.get_bindings().secondary[13];
                                    if (var458.mode & tool.Controller.ENABLE_KEY != 0 && var476 >= 0) {
                                        var70 = hxd.Key.isDown(var476);
                                    } else {
                                        var70 = false;
                                    }
                                } else {
                                    var70 = true;
                                }
                                if (!var70) {
                                    var489 = var458.get_bindings().third[13];
                                    if (var458.mode & tool.Controller.ENABLE_KEY != 0 && var489 >= 0) {
                                        var71 = hxd.Key.isDown(var489);
                                    } else {
                                        var71 = false;
                                    }
                                } else {
                                    var71 = true;
                                }
                                if (!(!var71 && !var458.padIsDown(var458.get_bindings().padA[13]) && !var458.padIsDown(var458.get_bindings().padB[13])) || var458.padIsDown(var458.get_bindings().padC[13])) {
                                    var389 = 1.0 * var373;
                                } else {
                                    if (var368.parent.gc == null) {
                                        var389 = 0.0;
                                    } else {
                                        var43 = 0.0;
                                        for (var529 in var375) {
                                            var533 = var368.parent;
                                            var534 = var533.gc;
                                            if (var378 == null) {
                                                var536 = -1.0;
                                            } else {
                                                var537 = cast(var378, Float);
                                                var536 = (var537 < 0.0 ? 0.0 : (var537 > 1.0 ? 1.0 : var537));
                                            }
                                            if (var534.device != null) {
                                                var543 = GamePad.MAPPING;
                                                var545 = var543[var529];
                                                if (var545 > -1 && var545 < var534.device.values.length) {
                                                    var556 = var534.device.values[var545];
                                                } else {
                                                    var556 = 0.0;
                                                }
                                                if (var536 < 0.0) {
                                                    var561 = var534.deadZone;
                                                } else {
                                                    var561 = var536;
                                                }
                                                var562 = (-var561 < var556 && var556 < var561 ? 0.0 : var556);
                                            } else {
                                                var562 = 0.0;
                                            }
                                            var43 += var562;
                                        }
                                        var389 = var43 * var373;
                                    }
                                }
                            }
                        } else {
                            var389 = 0.0;
                        }
                        var568 = var389 > 0.0;
                    } else {
                        var568 = false;
                    }
                    if (var568) {
                        var582 = this.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                        this.dodgeCancelCpt = var582;
                        var583 = var582 >= super.secToFrames(0.1);
                    } else {
                        var583 = false;
                    }
                    if (var583) {
                        super.cancel();
                        var584 = this.hero;
                        if (var584._level != null) {
                            if (var584._level == null) {
                                var587 = null;
                            } else {
                                var587 = var584._level.map;
                            }
                            if (var587 != null) {
                                if (var584._level == null) {
                                    var590 = null;
                                } else {
                                    var590 = var584._level.map;
                                }
                                var592 = var584.cx;
                                var595 = var584.cy + 1;
                                if (var592 < 0 || var592 >= var590.wid || var595 < 0 || var595 >= var590.hei || var590.collisions[var592 + var595 * var590.wid] & 1 != 0) {
                                    var613 = var584.yr;
                                    if (var584._level == null) {
                                        var615 = null;
                                    } else {
                                        var615 = var584._level.map;
                                    }
                                    var43 = var615.getGroundYr(var584.cx, var584.cy, var584.xr, var584.yr);
                                    if (var613 >= var43 && var584.dy == 0.0) {
                                        var649 = true;
                                    } else {
                                        if (!var584.ignoreSlopes && Math.abs(var584.dy) < 0.1) {
                                            if (var584._level == null) {
                                                var629 = null;
                                            } else {
                                                var629 = var584._level.map;
                                            }
                                            var631 = var584.cx;
                                            var632 = var584.cy;
                                            var649 = var631 >= 0 && var631 < var629.wid && var632 >= 0 && var632 < var629.hei && var629.collisions[var631 + var632 * var629.wid] & 512 != 0;
                                        } else {
                                            var649 = false;
                                        }
                                    }
                                } else {
                                    if (!var584.ignoreSlopes && Math.abs(var584.dy) < 0.1) {
                                        if (var584._level == null) {
                                            var629 = null;
                                        } else {
                                            var629 = var584._level.map;
                                        }
                                        var631 = var584.cx;
                                        var632 = var584.cy;
                                        var649 = var631 >= 0 && var631 < var629.wid && var632 >= 0 && var632 < var629.hei && var629.collisions[var631 + var632 * var629.wid] & 512 != 0;
                                    } else {
                                        var649 = false;
                                    }
                                }
                            } else {
                                var649 = false;
                            }
                        } else {
                            var649 = false;
                        }
                        if (var649) {
                            var651 = this.hero.cd;
                            var661 = Math.ffloor(0.3 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                            var665 = var651.fastCheck.get(1264582656);
                            if (var665 == null || !(var661 < var665.frames) || !false) {
                                if (var661 <= 0.0 && var665 != null) {
                                    if (var665 != null) {
                                        var651.cdList.remove(var665);
                                        var665.frames = 0.0;
                                        var651.fastCheck.remove(var665.k);
                                    }
                                } else {
                                    if (var665 != null) {
                                        var665.frames = var661;
                                    } else {
                                        var675 = new tool.Cooldown.CdInst(1264582656, var661);
                                        var651.fastCheck.set(1264582656, var675);
                                        var651.cdList.push(var675);
                                    }
                                }
                            }
                            var687 = this.hero.spr.get_anim().play("rollRun", null, null);
                            if (!var687.destroyed && var687.stack.length > 0) {
                                var687.stack[var687.stack.length - 1].speed = 0.6;
                            }
                        }
                    }
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(1262485504)) {
                if (this.hero.dir == 1) {
                    var16 = this.hero.controller;
                    var93 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                    var94 = var16.getMovementSticks(null);
                    var21 = var16.leftDeadZone;
                    if (!var16.manualLock && !var16.parent.isLocked && (var16.parent.exclusiveId == null || var16.parent.exclusiveId == var16.id) && !(Sys.time() < var16.parent.suspendTimer)) {
                        var104 = var16.parent;
                        var30 = var104.get_bindings().primary[11];
                        if (var104.mode & tool.Controller.ENABLE_KEY != 0 && var30 >= 0) {
                            var112 = hxd.Key.isDown(var30);
                        } else {
                            var112 = false;
                        }
                        if (!var112) {
                            var116 = var104.get_bindings().secondary[11];
                            if (var104.mode & tool.Controller.ENABLE_KEY != 0 && var116 >= 0) {
                                var34 = hxd.Key.isDown(var116);
                            } else {
                                var34 = false;
                            }
                        } else {
                            var34 = true;
                        }
                        if (!var34) {
                            var128 = var104.get_bindings().third[11];
                            if (var104.mode & tool.Controller.ENABLE_KEY != 0 && var128 >= 0) {
                                var36 = hxd.Key.isDown(var128);
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = true;
                        }
                        if (!(!var36 && !var104.padIsDown(var104.get_bindings().padA[11]) && !var104.padIsDown(var104.get_bindings().padB[11])) || var104.padIsDown(var104.get_bindings().padC[11])) {
                            var103 = -1.0 * var93;
                        } else {
                            var29 = var16.parent;
                            var165 = var29.get_bindings().primary[13];
                            if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var165 >= 0) {
                                var175 = hxd.Key.isDown(var165);
                            } else {
                                var175 = false;
                            }
                            if (!var175) {
                                var179 = var29.get_bindings().secondary[13];
                                if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var179 >= 0) {
                                    var39 = hxd.Key.isDown(var179);
                                } else {
                                    var39 = false;
                                }
                            } else {
                                var39 = true;
                            }
                            if (!var39) {
                                var191 = var29.get_bindings().third[13];
                                if (var29.mode & tool.Controller.ENABLE_KEY != 0 && var191 >= 0) {
                                    var41 = hxd.Key.isDown(var191);
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = true;
                            }
                            if (!(!var41 && !var29.padIsDown(var29.get_bindings().padA[13]) && !var29.padIsDown(var29.get_bindings().padB[13])) || var29.padIsDown(var29.get_bindings().padC[13])) {
                                var103 = 1.0 * var93;
                            } else {
                                if (var16.parent.gc == null) {
                                    var103 = 0.0;
                                } else {
                                    var26 = 0.0;
                                    for (var229 in var94) {
                                        var233 = var16.parent;
                                        var234 = var233.gc;
                                        if (var21 == null) {
                                            var43 = -1.0;
                                            var235 = -1.0;
                                        } else {
                                            var43 = cast(var21, Float);
                                            var235 = (var43 < 0.0 ? 0.0 : (var43 > 1.0 ? 1.0 : var43));
                                        }
                                        if (var234.device != null) {
                                            var237 = GamePad.MAPPING;
                                            var238 = var237[var229];
                                            if (var238 > -1 && var238 < var234.device.values.length) {
                                                device2 = var234.device;
                                                var43 = var234.device.values[var238];
                                            } else {
                                                var43 = 0.0;
                                            }
                                            if (var235 < 0.0) {
                                                var251 = var234.deadZone;
                                            } else {
                                                var251 = var235;
                                            }
                                            var252 = (-var251 < var43 && var43 < var251 ? 0.0 : var43);
                                        } else {
                                            var252 = 0.0;
                                        }
                                        var43 = var26 + var252;
                                        var26 = var43;
                                    }
                                    var103 = var26 * var93;
                                }
                            }
                        }
                    } else {
                        var103 = 0.0;
                    }
                    var255 = var103 < 0.0;
                } else {
                    var255 = false;
                }
                if (var255) {
                    var264 = this.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                    this.dodgeCancelCpt = var264;
                    var265 = var264 >= super.secToFrames(0.1);
                } else {
                    var265 = false;
                }
                if (var265) {
                    super.cancel();
                    var266 = this.hero;
                    if (var266._level != null) {
                        if (var266._level == null) {
                            var9 = null;
                        } else {
                            var9 = var266._level.map;
                        }
                        if (var9 != null) {
                            if (var266._level == null) {
                                var271 = null;
                            } else {
                                var271 = var266._level.map;
                            }
                            var273 = var266.cx;
                            var276 = var266.cy + 1;
                            if (var273 < 0 || var273 >= var271.wid || var276 < 0 || var276 >= var271.hei || var271.collisions[var273 + var276 * var271.wid] & 1 != 0) {
                                var294 = var266.yr;
                                if (var266._level == null) {
                                    var59 = null;
                                } else {
                                    var59 = var266._level.map;
                                }
                                var26 = var59.getGroundYr(var266.cx, var266.cy, var266.xr, var266.yr);
                                if (var294 >= var26 && var266.dy == 0.0) {
                                    var325 = true;
                                } else {
                                    if (!var266.ignoreSlopes && Math.abs(var266.dy) < 0.1) {
                                        if (var266._level == null) {
                                            var305 = null;
                                        } else {
                                            var305 = var266._level.map;
                                        }
                                        var307 = var266.cx;
                                        var308 = var266.cy;
                                        var325 = var307 >= 0 && var307 < var305.wid && var308 >= 0 && var308 < var305.hei && var305.collisions[var307 + var308 * var305.wid] & 512 != 0;
                                    } else {
                                        var325 = false;
                                    }
                                }
                            } else {
                                if (!var266.ignoreSlopes && Math.abs(var266.dy) < 0.1) {
                                    if (var266._level == null) {
                                        var305 = null;
                                    } else {
                                        var305 = var266._level.map;
                                    }
                                    var307 = var266.cx;
                                    var308 = var266.cy;
                                    var325 = var307 >= 0 && var307 < var305.wid && var308 >= 0 && var308 < var305.hei && var305.collisions[var307 + var308 * var305.wid] & 512 != 0;
                                } else {
                                    var325 = false;
                                }
                            }
                        } else {
                            var325 = false;
                        }
                    } else {
                        var325 = false;
                    }
                    if (var325) {
                        var326 = this.hero.cd;
                        var43 = Math.ffloor(0.3 * this.hero.cd.baseFps * 1000.0);
                        var43 /= 1000.0;
                        var63 = var326.fastCheck.get(1264582656);
                        if (var63 == null || !(var43 < var63.frames) || !false) {
                            if (var43 <= 0.0 && var63 != null) {
                                if (var63 != null) {
                                    var326.cdList.remove(var63);
                                    var63.frames = 0.0;
                                    var326.fastCheck.remove(var63.k);
                                }
                            } else {
                                if (var63 != null) {
                                    var63.frames = var43;
                                } else {
                                    var64 = new tool.Cooldown.CdInst(1264582656, var43);
                                    var326.fastCheck.set(1264582656, var64);
                                    var326.cdList.push(var64);
                                }
                            }
                        }
                        var351 = this.hero.spr.get_anim().play("rollRun", null, null);
                        if (!var351.destroyed && var351.stack.length > 0) {
                            var351.stack[var351.stack.length - 1].speed = 0.6;
                        }
                    }
                } else {
                    if (this.hero.dir == -1) {
                        var368 = this.hero.controller;
                        var373 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                        var375 = var368.getMovementSticks(null);
                        var378 = var368.leftDeadZone;
                        if (!var368.manualLock && !var368.parent.isLocked && (var368.parent.exclusiveId == null || var368.parent.exclusiveId == var368.id) && !(Sys.time() < var368.parent.suspendTimer)) {
                            var390 = var368.parent;
                            var394 = var390.get_bindings().primary[11];
                            if (var390.mode & tool.Controller.ENABLE_KEY != 0 && var394 >= 0) {
                                var404 = hxd.Key.isDown(var394);
                            } else {
                                var404 = false;
                            }
                            if (!var404) {
                                var408 = var390.get_bindings().secondary[11];
                                if (var390.mode & tool.Controller.ENABLE_KEY != 0 && var408 >= 0) {
                                    var418 = hxd.Key.isDown(var408);
                                } else {
                                    var418 = false;
                                }
                            } else {
                                var418 = true;
                            }
                            if (!var418) {
                                var422 = var390.get_bindings().third[11];
                                if (var390.mode & tool.Controller.ENABLE_KEY != 0 && var422 >= 0) {
                                    var432 = hxd.Key.isDown(var422);
                                } else {
                                    var432 = false;
                                }
                            } else {
                                var432 = true;
                            }
                            if (!(!var432 && !var390.padIsDown(var390.get_bindings().padA[11]) && !var390.padIsDown(var390.get_bindings().padB[11])) || var390.padIsDown(var390.get_bindings().padC[11])) {
                                var389 = -1.0 * var373;
                            } else {
                                var458 = var368.parent;
                                var462 = var458.get_bindings().primary[13];
                                if (var458.mode & tool.Controller.ENABLE_KEY != 0 && var462 >= 0) {
                                    var472 = hxd.Key.isDown(var462);
                                } else {
                                    var472 = false;
                                }
                                if (!var472) {
                                    var476 = var458.get_bindings().secondary[13];
                                    if (var458.mode & tool.Controller.ENABLE_KEY != 0 && var476 >= 0) {
                                        var70 = hxd.Key.isDown(var476);
                                    } else {
                                        var70 = false;
                                    }
                                } else {
                                    var70 = true;
                                }
                                if (!var70) {
                                    var489 = var458.get_bindings().third[13];
                                    if (var458.mode & tool.Controller.ENABLE_KEY != 0 && var489 >= 0) {
                                        var71 = hxd.Key.isDown(var489);
                                    } else {
                                        var71 = false;
                                    }
                                } else {
                                    var71 = true;
                                }
                                if (!(!var71 && !var458.padIsDown(var458.get_bindings().padA[13]) && !var458.padIsDown(var458.get_bindings().padB[13])) || var458.padIsDown(var458.get_bindings().padC[13])) {
                                    var389 = 1.0 * var373;
                                } else {
                                    if (var368.parent.gc == null) {
                                        var389 = 0.0;
                                    } else {
                                        var43 = 0.0;
                                        for (var529 in var375) {
                                            var533 = var368.parent;
                                            var534 = var533.gc;
                                            if (var378 == null) {
                                                var536 = -1.0;
                                            } else {
                                                var537 = cast(var378, Float);
                                                var536 = (var537 < 0.0 ? 0.0 : (var537 > 1.0 ? 1.0 : var537));
                                            }
                                            if (var534.device != null) {
                                                var543 = GamePad.MAPPING;
                                                var545 = var543[var529];
                                                if (var545 > -1 && var545 < var534.device.values.length) {
                                                    device3 = var534.device;
                                                    var556 = var534.device.values[var545];
                                                } else {
                                                    var556 = 0.0;
                                                }
                                                if (var536 < 0.0) {
                                                    var561 = var534.deadZone;
                                                } else {
                                                    var561 = var536;
                                                }
                                                var562 = (-var561 < var556 && var556 < var561 ? 0.0 : var556);
                                            } else {
                                                var562 = 0.0;
                                            }
                                            var43 += var562;
                                        }
                                        var389 = var43 * var373;
                                    }
                                }
                            }
                        } else {
                            var389 = 0.0;
                        }
                        var568 = var389 > 0.0;
                    } else {
                        var568 = false;
                    }
                    if (var568) {
                        var582 = this.dodgeCancelCpt + pr.Game.ME.tmod * (this.hero.affects[24].length > 0 ? 0.05 : 1.0);
                        this.dodgeCancelCpt = var582;
                        var583 = var582 >= super.secToFrames(0.1);
                    } else {
                        var583 = false;
                    }
                    if (var583) {
                        super.cancel();
                        var584 = this.hero;
                        if (var584._level != null) {
                            if (var584._level == null) {
                                var587 = null;
                            } else {
                                var587 = var584._level.map;
                            }
                            if (var587 != null) {
                                if (var584._level == null) {
                                    var590 = null;
                                } else {
                                    var590 = var584._level.map;
                                }
                                var592 = var584.cx;
                                var595 = var584.cy + 1;
                                if (var592 < 0 || var592 >= var590.wid || var595 < 0 || var595 >= var590.hei || var590.collisions[var592 + var595 * var590.wid] & 1 != 0) {
                                    var613 = var584.yr;
                                    if (var584._level == null) {
                                        var615 = null;
                                    } else {
                                        var615 = var584._level.map;
                                    }
                                    var43 = var615.getGroundYr(var584.cx, var584.cy, var584.xr, var584.yr);
                                    if (var613 >= var43 && var584.dy == 0.0) {
                                        var649 = true;
                                    } else {
                                        if (!var584.ignoreSlopes && Math.abs(var584.dy) < 0.1) {
                                            if (var584._level == null) {
                                                var629 = null;
                                            } else {
                                                var629 = var584._level.map;
                                            }
                                            var631 = var584.cx;
                                            var632 = var584.cy;
                                            var649 = var631 >= 0 && var631 < var629.wid && var632 >= 0 && var632 < var629.hei && var629.collisions[var631 + var632 * var629.wid] & 512 != 0;
                                        } else {
                                            var649 = false;
                                        }
                                    }
                                } else {
                                    if (!var584.ignoreSlopes && Math.abs(var584.dy) < 0.1) {
                                        if (var584._level == null) {
                                            var629 = null;
                                        } else {
                                            var629 = var584._level.map;
                                        }
                                        var631 = var584.cx;
                                        var632 = var584.cy;
                                        var649 = var631 >= 0 && var631 < var629.wid && var632 >= 0 && var632 < var629.hei && var629.collisions[var631 + var632 * var629.wid] & 512 != 0;
                                    } else {
                                        var649 = false;
                                    }
                                }
                            } else {
                                var649 = false;
                            }
                        } else {
                            var649 = false;
                        }
                        if (var649) {
                            var651 = this.hero.cd;
                            var661 = Math.ffloor(0.3 * this.hero.cd.baseFps * 1000.0) / 1000.0;
                            var665 = var651.fastCheck.get(1264582656);
                            if (var665 == null || !(var661 < var665.frames) || !false) {
                                if (var661 <= 0.0 && var665 != null) {
                                    if (var665 != null) {
                                        var651.cdList.remove(var665);
                                        var665.frames = 0.0;
                                        var651.fastCheck.remove(var665.k);
                                    }
                                } else {
                                    if (var665 != null) {
                                        var665.frames = var661;
                                    } else {
                                        var675 = new tool.Cooldown.CdInst(1264582656, var661);
                                        var651.fastCheck.set(1264582656, var675);
                                        var651.cdList.push(var675);
                                    }
                                }
                            }
                            var687 = this.hero.spr.get_anim().play("rollRun", null, null);
                            if (!var687.destroyed && var687.stack.length > 0) {
                                var687.stack[var687.stack.length - 1].speed = 0.6;
                            }
                        }
                    }
                }
            }
        }
    }

    public override function activeFixedUpdate(): Void {
        var lMap2: LevelMap;
        var var46: Int;
        var walkY2: Int;
        var lMap3: LevelMap;
        var var62: Int;
        var var65: Int;
        var var80: Bool;
        var lMap4: LevelMap;
        var var88: Int;
        var walkY3: Int;
        var lMap5: LevelMap;
        var var114: Int;
        var var117: Int;
        var var143: Int;
        var var20: Bool;
        var var154: LevelMap;
        var var157: LevelMap;
        var cx2: Int;
        var var162: Int;
        var yr2: Float;
        var var182: LevelMap;
        var groundYr: Float;
        var var29: Bool;
        var var192: LevelMap;
        var var194: Int;
        var var195: Int;
        var play2: AnimManager;
        if (Main.ME.options.stopDodgeOnCliff && this.hero.get_pf() != null && this.stopDodgeOnCliff) {
            var pf: Platform = this.hero.get_pf();
            if (this.hero.dir == -1) {
                lMap2 = pf.lMap;
                var46 = pf.left - 1;
                walkY2 = pf.walkY;
                if (!(var46 < 0 || var46 >= lMap2.wid || walkY2 < 0 || walkY2 >= lMap2.hei || lMap2.collisions[var46 + walkY2 * lMap2.wid] & 1 != 0)) {
                    lMap3 = pf.lMap;
                    var62 = pf.left - 1;
                    var65 = pf.walkY + 1;
                    var80 = !(var62 < 0 || var62 >= lMap3.wid || var65 < 0 || var65 >= lMap3.hei || lMap3.collisions[var62 + var65 * lMap3.wid] & 1 != 0);
                } else {
                    var80 = false;
                }
            } else {
                lMap4 = pf.lMap;
                var88 = pf.left + pf.wid - 1 + 1;
                walkY3 = pf.walkY;
                if (!(var88 < 0 || var88 >= lMap4.wid || walkY3 < 0 || walkY3 >= lMap4.hei || lMap4.collisions[var88 + walkY3 * lMap4.wid] & 1 != 0)) {
                    lMap5 = pf.lMap;
                    var114 = pf.left + pf.wid - 1 + 1;
                    var117 = pf.walkY + 1;
                    var80 = !(var114 < 0 || var114 >= lMap5.wid || var117 < 0 || var117 >= lMap5.hei || lMap5.collisions[var114 + var117 * lMap5.wid] & 1 != 0);
                } else {
                    var80 = false;
                }
            }
        } else {
            var80 = false;
        }
        if (var80) {
            var pf2: Platform = this.hero.get_pf();
            var heroCx: Int = this.hero.cx;
            if (this.hero.dir == -1) {
                var143 = heroCx - pf2.left;
            } else {
                var143 = pf2.left + pf2.wid - 1 - heroCx;
            }
            var20 = var143 <= 0.8;
        } else {
            var20 = false;
        }
        if (var20) {
            super.cancel();
            var hero2: en.Hero = this.hero;
            hero2.dx *= 0.5;
            var hero3: en.Hero = this.hero;
            if (hero3._level != null) {
                if (hero3._level == null) {
                    var154 = null;
                } else {
                    var154 = hero3._level.map;
                }
                if (var154 != null) {
                    if (hero3._level == null) {
                        var157 = null;
                    } else {
                        var157 = hero3._level.map;
                    }
                    cx2 = hero3.cx;
                    var162 = hero3.cy + 1;
                    if (cx2 < 0 || cx2 >= var157.wid || var162 < 0 || var162 >= var157.hei || var157.collisions[cx2 + var162 * var157.wid] & 1 != 0) {
                        yr2 = hero3.yr;
                        if (hero3._level == null) {
                            var182 = null;
                        } else {
                            var182 = hero3._level.map;
                        }
                        groundYr = var182.getGroundYr(hero3.cx, hero3.cy, hero3.xr, hero3.yr);
                        if (yr2 >= groundYr && hero3.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                                if (hero3._level == null) {
                                    var192 = null;
                                } else {
                                    var192 = hero3._level.map;
                                }
                                var194 = hero3.cx;
                                var195 = hero3.cy;
                                var29 = var194 >= 0 && var194 < var192.wid && var195 >= 0 && var195 < var192.hei && var192.collisions[var194 + var195 * var192.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!hero3.ignoreSlopes && Math.abs(hero3.dy) < 0.1) {
                            if (hero3._level == null) {
                                var192 = null;
                            } else {
                                var192 = hero3._level.map;
                            }
                            var194 = hero3.cx;
                            var195 = hero3.cy;
                            var29 = var194 >= 0 && var194 < var192.wid && var195 >= 0 && var195 < var192.hei && var192.collisions[var194 + var195 * var192.wid] & 512 != 0;
                        } else {
                            var29 = false;
                        }
                    }
                } else {
                    var29 = false;
                }
            } else {
                var29 = false;
            }
            if (var29) {
                play2 = this.hero.spr.get_anim().play("rollIdle", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 0.6;
                }
            }
        }
        this.applyDodgeMovement();
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var31: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var47: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(738197504)) {
            var cd2: tool.Cooldown = this.cd;
            var var6: Float = 0.05 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1266679808)) {
                var9 = true;
            } else {
                var31 = Math.ffloor(var6 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1266679808);
                if (get2 == null || !(var31 < get2.frames) || !false) {
                    if (var31 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var31;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1266679808, var31);
                            cd2.fastCheck.set(1266679808, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var9 = false;
            }
            var47 = !var9;
        } else {
            var47 = false;
        }
        if (var47) {
            tool.OnionSkin.fromEntity(this.hero, null, 16724787, 0.7, 0.3, true);
        }
    }

    public override function onReady(): Void {
        if (Main.ME.options.showDodgeCd) {
            this.hero.colorBlink(6737407, 0.7, 0.12);
        }
    }

    public override function onStart(): Void {
        var var5: User;
        var var97: User;
        var var248: Bool;
        var var24: Float;
        var heroController: tool.Controller.ControllerAccess;
        var var116: Int;
        var leftDeadZone2: Null<Float>;
        var parent3: tool.Controller;
        var var39: Int;
        var var133: Bool;
        var var137: Int;
        var var44: Bool;
        var var149: Int;
        var var46: Bool;
        var parent2: tool.Controller;
        var var186: Int;
        var var196: Bool;
        var var200: Int;
        var var48: Bool;
        var var212: Int;
        var var50: Bool;
        var var263: Bool;
        var var53: SpotFlags;
        var var268: Int;
        var hero7: en.Hero;
        var var294: Bool;
        var var297: SpotFlags;
        var var301: Int;
        var hero8: en.Hero;
        var var336: LevelMap;
        var var339: LevelMap;
        var cx2: Int;
        var var344: Int;
        var yr2: Float;
        var var364: LevelMap;
        var var396: Bool;
        var var376: LevelMap;
        var var378: Int;
        var var379: Int;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var var456: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var pfLMap: LevelMap;
        var var581: Int;
        var pfWalkY: Int;
        var pfLMap2: LevelMap;
        var var607: Int;
        var var610: Int;
        var var628: Bool;
        var pfLMap3: LevelMap;
        var var645: Int;
        var pfWalkY2: Int;
        var pfLMap4: LevelMap;
        var var667: Int;
        var var670: Int;
        var var688: Bool;
        var var752: Float;
        var var772: Float;
        var var784: Null<Float>;
        super.onStart();
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var5 = null;
        } else {
            var5 = hero2._level.game.user;
        }
        if (var5.tutorial.complete("dodge1") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var hero5: en.Hero = this.hero;
        if (hero5._level == null) {
            var97 = null;
        } else {
            var97 = hero5._level.game.user;
        }
        if (var97.tutorial.complete("dodge2") && hero5.tutoTip != null) {
            hero5.tutoTip.hide();
        }
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1241513984);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        var hero6: en.Hero = this.hero;
        if (hero6.collisionMode != CollisionMode.Ladder && hero6.collisionMode != CollisionMode.WallGrab) {
            var248 = false;
        } else {
            var hero3: en.Hero = this.hero;
            var var114: Float = hero3.dy + hero3.bdy;
            var24 = 0.0;
            if (!(var114 < 0.0)) {
                heroController = this.hero.controller;
                var116 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                heroController.getMovementSticks(true);
                leftDeadZone2 = heroController.leftDeadZone;
                if (!heroController.manualLock && !heroController.parent.isLocked && (heroController.parent.exclusiveId == null || heroController.parent.exclusiveId == heroController.id) && !(Sys.time() < heroController.parent.suspendTimer)) {
                    parent3 = heroController.parent;
                    var39 = parent3.get_bindings().primary[12];
                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var39 >= 0) {
                        var133 = hxd.Key.isDown(var39);
                    } else {
                        var133 = false;
                    }
                    if (!var133) {
                        var137 = parent3.get_bindings().secondary[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var137 >= 0) {
                            var44 = hxd.Key.isDown(var137);
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = true;
                    }
                    if (!var44) {
                        var149 = parent3.get_bindings().third[12];
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var149 >= 0) {
                            var46 = hxd.Key.isDown(var149);
                        } else {
                            var46 = false;
                        }
                    } else {
                        var46 = true;
                    }
                    if (!(!var46 && !parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12])) || parent3.padIsDown(parent3.get_bindings().padC[12])) {
                        var24 = -1.0 * var116;
                    } else {
                        parent2 = heroController.parent;
                        var186 = parent2.get_bindings().primary[10];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var186 >= 0) {
                            var196 = hxd.Key.isDown(var186);
                        } else {
                            var196 = false;
                        }
                        if (!var196) {
                            var200 = parent2.get_bindings().secondary[10];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var200 >= 0) {
                                var48 = hxd.Key.isDown(var200);
                            } else {
                                var48 = false;
                            }
                        } else {
                            var48 = true;
                        }
                        if (!var48) {
                            var212 = parent2.get_bindings().third[10];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var212 >= 0) {
                                var50 = hxd.Key.isDown(var212);
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = true;
                        }
                        if (!(!var50 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                            var24 = 1.0 * var116;
                        } else {
                            var24 = 0.0;
                        }
                    }
                } else {
                    var24 = 0.0;
                }
                var248 = var24 > 0.0;
            } else {
                var248 = true;
            }
        }
        if (var248) {
            var map2: LevelMap = this.hero._level.map;
            var var260: Int = this.hero.cx + (this.hero.cy - 3) * map2.wid;
            if (var260 >= map2.fastSpots.length) {
                var263 = false;
            } else {
                var53 = map2.fastSpots[var260];
                if (var53 != null) {
                    if (31 < 1) {
                        var268 = var53.high;
                    } else {
                        var268 = var53.low;
                    }
                    var263 = var268 & 1 << 1 != 0;
                } else {
                    var263 = false;
                }
            }
            if (var263) {
                hero7 = this.hero;
                hero7.cy -= 2;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
            var map3: LevelMap = this.hero._level.map;
            var var291: Int = this.hero.cx + (this.hero.cy - 2) * map3.wid;
            if (var291 >= map3.fastSpots.length) {
                var294 = false;
            } else {
                var297 = map3.fastSpots[var291];
                if (var297 != null) {
                    if (31 < 1) {
                        var301 = var297.high;
                    } else {
                        var301 = var297.low;
                    }
                    var294 = var301 & 1 << 1 != 0;
                } else {
                    var294 = false;
                }
            }
            if (var294) {
                hero8 = this.hero;
                hero8.cy -= 1;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
        }
        this.hero.weaponsManager.startBackpackEffects(this.duration);
        this.hero.ignoreGround = null;
        var hero9: en.Hero = this.hero;
        FlashLight.create(hero9._level, (hero9.cx + hero9.xr) * 24.0, (hero9.cy + hero9.yr) * 24.0 - hero9.hei * 0.5, 24831, 96.0, 1.0, null, null);
        this.hero.stopClimbing();
        this.dodgeCancelCpt = 0.0;
        var hero10: en.Hero = this.hero;
        if (hero10._level != null) {
            if (hero10._level == null) {
                var336 = null;
            } else {
                var336 = hero10._level.map;
            }
            if (var336 != null) {
                if (hero10._level == null) {
                    var339 = null;
                } else {
                    var339 = hero10._level.map;
                }
                cx2 = hero10.cx;
                var344 = hero10.cy + 1;
                if (cx2 < 0 || cx2 >= var339.wid || var344 < 0 || var344 >= var339.hei || var339.collisions[cx2 + var344 * var339.wid] & 1 != 0) {
                    yr2 = hero10.yr;
                    if (hero10._level == null) {
                        var364 = null;
                    } else {
                        var364 = hero10._level.map;
                    }
                    var24 = var364.getGroundYr(hero10.cx, hero10.cy, hero10.xr, hero10.yr);
                    if (yr2 >= var24 && hero10.dy == 0.0) {
                        var396 = true;
                    } else {
                        if (!hero10.ignoreSlopes && Math.abs(hero10.dy) < 0.1) {
                            if (hero10._level == null) {
                                var376 = null;
                            } else {
                                var376 = hero10._level.map;
                            }
                            var378 = hero10.cx;
                            var379 = hero10.cy;
                            var396 = var378 >= 0 && var378 < var376.wid && var379 >= 0 && var379 < var376.hei && var376.collisions[var378 + var379 * var376.wid] & 512 != 0;
                        } else {
                            var396 = false;
                        }
                    }
                } else {
                    if (!hero10.ignoreSlopes && Math.abs(hero10.dy) < 0.1) {
                        if (hero10._level == null) {
                            var376 = null;
                        } else {
                            var376 = hero10._level.map;
                        }
                        var378 = hero10.cx;
                        var379 = hero10.cy;
                        var396 = var378 >= 0 && var378 < var376.wid && var379 >= 0 && var379 < var376.hei && var376.collisions[var378 + var379 * var376.wid] & 512 != 0;
                    } else {
                        var396 = false;
                    }
                }
            } else {
                var396 = false;
            }
        } else {
            var396 = false;
        }
        if (var396) {
            var hero11: en.Hero = this.hero;
            var hero4: en.Hero = this.hero;
            this.hero._level.fx.dodgeStart((hero11.cx + hero11.xr) * 24.0, (hero4.cy + hero4.yr) * 24.0, -this.hero.dir, 33023);
            var hero12: en.Hero = this.hero;
            var var416: Null<Float> = 0.1;
            if (var416 == null) {
                var416 = 0.0;
            }
            var cd3: tool.Cooldown = hero12.cd;
            var var427: Float = Math.ffloor(this.duration * hero12.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(377487360);
            if (get3 == null || var427 >= get3.frames) {
                if (var427 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var427;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(377487360, var427);
                        cd3.fastCheck.set(377487360, cdInst);
                        cd3.cdList.push(cdInst);
                    }
                }
            }
            if (cast(var416, Float) > 0.0) {
                cd4 = hero12.cd;
                var456 = Math.ffloor(cast(var416, Float) * hero12.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd4.fastCheck.get(494927872);
                if (get4 == null || !(var456 < get4.frames) || !false) {
                    if (var456 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var456;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(494927872, var456);
                            cd4.fastCheck.set(494927872, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
            } else {
                cd5 = hero12.cd;
                get5 = cd5.fastCheck.get(494927872);
                if (get5 != null) {
                    cd5.cdList.remove(get5);
                    get5.frames = 0.0;
                    cd5.fastCheck.remove(get5.k);
                }
            }
            hero12.tailUpdate = () -> __anon_35992(hero12);
        } else {
            var hero13: en.Hero = this.hero;
            var cd6: tool.Cooldown = hero13.cd;
            var var497: Float = Math.ffloor(this.duration * hero13.cd.baseFps * 1000.0) / 1000.0;
            var get6: tool.Cooldown.CdInst = cd6.fastCheck.get(377487360);
            if (get6 == null || var497 >= get6.frames) {
                if (var497 <= 0.0 && get6 != null) {
                    if (get6 != null) {
                        cd6.cdList.remove(get6);
                        get6.frames = 0.0;
                        cd6.fastCheck.remove(get6.k);
                    }
                } else {
                    if (get6 != null) {
                        get6.frames = var497;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(377487360, var497);
                        cd6.fastCheck.set(377487360, cdInst3);
                        cd6.cdList.push(cdInst3);
                    }
                }
            }
            var cd7: tool.Cooldown = hero13.cd;
            var get7: tool.Cooldown.CdInst = cd7.fastCheck.get(494927872);
            if (get7 != null) {
                cd7.cdList.remove(get7);
                get7.frames = 0.0;
                cd7.fastCheck.remove(get7.k);
            }
            hero13.tailUpdate = () -> __anon_35993(hero13);
        }
        this.hero.removeAllAffects(100);
        this.hero.removeAllAffects(98);
        this.hero.removeAllAffects(96);
        this.hero.disableRepellingForS(this.duration, true);
        var cd8: tool.Cooldown = this.cd;
        var var549: Float = Math.ffloor(this.duration * this.getNoDodgeCancelRatio() * this.cd.baseFps * 1000.0) / 1000.0;
        var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(1262485504);
        if (get8 == null || !(var549 < get8.frames) || !false) {
            if (var549 <= 0.0 && get8 != null) {
                if (get8 != null) {
                    cd8.cdList.remove(get8);
                    get8.frames = 0.0;
                    cd8.fastCheck.remove(get8.k);
                }
            } else {
                if (get8 != null) {
                    get8.frames = var549;
                } else {
                    cdInst4 = new tool.Cooldown.CdInst(1262485504, var549);
                    cd8.fastCheck.set(1262485504, cdInst4);
                    cd8.cdList.push(cdInst4);
                }
            }
        }
        this.stopDodgeOnCliff = false;
        var pf: Platform = this.hero.get_pf();
        if (pf != null) {
            if (this.hero.dir == 1) {
                pfLMap = pf.lMap;
                var581 = pf.left + pf.wid - 1 + 1;
                pfWalkY = pf.walkY;
                if (!(var581 < 0 || var581 >= pfLMap.wid || pfWalkY < 0 || pfWalkY >= pfLMap.hei || pfLMap.collisions[var581 + pfWalkY * pfLMap.wid] & 1 != 0)) {
                    pfLMap2 = pf.lMap;
                    var607 = pf.left + pf.wid - 1 + 1;
                    var610 = pf.walkY + 1;
                    var628 = !(var607 < 0 || var607 >= pfLMap2.wid || var610 < 0 || var610 >= pfLMap2.hei || pfLMap2.collisions[var607 + var610 * pfLMap2.wid] & 1 != 0);
                } else {
                    var628 = false;
                }
            } else {
                var628 = false;
            }
            if (var628 && pf.left + pf.wid - 1 - this.hero.cx >= 3) {
                this.stopDodgeOnCliff = true;
            }
            if (this.hero.dir == -1) {
                pfLMap3 = pf.lMap;
                var645 = pf.left - 1;
                pfWalkY2 = pf.walkY;
                if (!(var645 < 0 || var645 >= pfLMap3.wid || pfWalkY2 < 0 || pfWalkY2 >= pfLMap3.hei || pfLMap3.collisions[var645 + pfWalkY2 * pfLMap3.wid] & 1 != 0)) {
                    pfLMap4 = pf.lMap;
                    var667 = pf.left - 1;
                    var670 = pf.walkY + 1;
                    var688 = !(var667 < 0 || var667 >= pfLMap4.wid || var670 < 0 || var670 >= pfLMap4.hei || pfLMap4.collisions[var667 + var670 * pfLMap4.wid] & 1 != 0);
                } else {
                    var688 = false;
                }
            } else {
                var688 = false;
            }
            if (var688 && this.hero.cx - pf.left >= 3) {
                this.stopDodgeOnCliff = true;
            }
        }
        var isWingsDash: Bool = this.hero.affects[61].length > 0;
        if (isWingsDash) {
            this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/active/active_feather_dash.wav", hxd.res.Sound) : hxd.res.Sound), 0.66, null, null);
        } else {
            var consoleCmdId2: String = this.hero.getSkinInfo().consoleCmdId;
            if (consoleCmdId2 == "sklaus") {
                this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/xmas_roll.wav", hxd.res.Sound) : hxd.res.Sound), 0.66, null, null);
            } else {
                this.hero._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/hero/roll.wav", hxd.res.Sound) : hxd.res.Sound), 0.66, null, null);
            }
        }
        if (!isWingsDash) {
            var play2: AnimManager = this.hero.spr.get_anim().play("rollStart", null, null);
            var propsSpeedComboRoll: Float = this.hero.get_infos().props.speedComboRoll;
            var hero14: en.Hero = this.hero;
            var spdComboKills2: Float = hero14.spdComboKills;
            var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = hero14.get_infos().props;
            if (spdComboKills2 >= props2.speedComboMaxMobs) {
                var752 = 1.0;
            } else {
                var752 = (hero14.spdComboKills >= hero14.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
            }
            var var759: Float = 1.0 + propsSpeedComboRoll * var752;
            if (this.hero.affects[116].length > 0) {
                var772 = this.hero.getHighestAffectValue(116);
            } else {
                var772 = 0.0;
            }
            if (this.hero.affects[72].length > 0) {
                var784 = (cast Data.item.byId.get("P_Traps") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct2;
            } else {
                var784 = 0.0;
            }
            var var826: Float = 0.75 * (var759 + 0.33 * (var772 + cast(var784, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var826;
            }
        }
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
        super.onCancel();
        if (this.hero.affects[3].length <= 0) {
            return;
        }
        var heroCd: tool.Cooldown = this.hero.cd;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(377487360);
        if (get2 != null) {
            heroCd.cdList.remove(get2);
            get2.frames = 0.0;
            heroCd.fastCheck.remove(get2.k);
        }
        var hero2: en.Hero = this.hero;
        hero2.dx *= 0.5;
        var heroCd2: tool.Cooldown = this.hero.cd;
        var get3: tool.Cooldown.CdInst = heroCd2.fastCheck.get(0);
        if (get3 != null) {
            heroCd2.cdList.remove(get3);
            get3.frames = 0.0;
            heroCd2.fastCheck.remove(get3.k);
        }
    }

    public override function onCancelOtherSkill(heroSkill: tool.Cooldown.HeroMainSkill): Void {
        super.onCancelOtherSkill(heroSkill);
        if (Std.is(heroSkill, tool.mainSkills.DiveAttack)) {
            this.hero.setAffectS(63, this.duration);
        }
    }

    public function getNoDodgeCancelRatio(): Float {
        return 0.25;
    }

    public function applyDodgeMovement(): Void {
        var var7: LevelMap;
        var var53: LevelMap;
        var cx2: Int;
        var var55: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var23: Bool;
        var var78: LevelMap;
        var var80: Int;
        var var81: Int;
        var var99: Float;
        var propsSpeedComboRoll: Float;
        var hero3: en.Hero;
        var spdComboKills2: Float;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; };
        var var106: Float;
        var var113: Float;
        var var122: Float;
        var var133: Null<Float>;
        var var31: Float;
        var var184: Float;
        var propsSpeedComboRoll2: Float;
        var hero4: en.Hero;
        var spdComboKills3: Float;
        var props3: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; };
        var var196: Float;
        var var205: Float;
        var var218: Float;
        var var235: Null<Float>;
        if (this.hero.ignoreGround == null) {
            var heroDx: Float = this.hero.dx;
            var hero2: en.Hero = this.hero;
            if (hero2._level != null) {
                if (hero2._level == null) {
                    var7 = null;
                } else {
                    var7 = hero2._level.map;
                }
                if (var7 != null) {
                    if (hero2._level == null) {
                        var53 = null;
                    } else {
                        var53 = hero2._level.map;
                    }
                    cx2 = hero2.cx;
                    var55 = hero2.cy + 1;
                    if (cx2 < 0 || cx2 >= var53.wid || var55 < 0 || var55 >= var53.hei || var53.collisions[cx2 + var55 * var53.wid] & 1 != 0) {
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
                                    var78 = null;
                                } else {
                                    var78 = hero2._level.map;
                                }
                                var80 = hero2.cx;
                                var81 = hero2.cy;
                                var23 = var80 >= 0 && var80 < var78.wid && var81 >= 0 && var81 < var78.hei && var78.collisions[var80 + var81 * var78.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                            if (hero2._level == null) {
                                var78 = null;
                            } else {
                                var78 = hero2._level.map;
                            }
                            var80 = hero2.cx;
                            var81 = hero2.cy;
                            var23 = var80 >= 0 && var80 < var78.wid && var81 >= 0 && var81 < var78.hei && var78.collisions[var80 + var81 * var78.wid] & 512 != 0;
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
            if (var23) {
                var99 = this.hero.dir * cast(this.skillInfos.props.speed, Float);
                propsSpeedComboRoll = this.hero.get_infos().props.speedComboRoll;
                hero3 = this.hero;
                spdComboKills2 = hero3.spdComboKills;
                props2 = hero3.get_infos().props;
                if (spdComboKills2 >= props2.speedComboMaxMobs) {
                    var106 = 1.0;
                } else {
                    var106 = (hero3.spdComboKills >= hero3.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
                }
                var113 = 1.0 + propsSpeedComboRoll * var106;
                if (this.hero.affects[116].length > 0) {
                    var122 = this.hero.getHighestAffectValue(116);
                } else {
                    var122 = 0.0;
                }
                if (this.hero.affects[72].length > 0) {
                    var133 = (cast Data.item.byId.get("P_Traps") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct2;
                } else {
                    var133 = 0.0;
                }
                var31 = var99 * (var113 + 0.33 * (var122 + cast(var133, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            } else {
                var184 = this.hero.dir * cast(this.skillInfos.props.speed, Float) * 0.7;
                propsSpeedComboRoll2 = this.hero.get_infos().props.speedComboRoll;
                hero4 = this.hero;
                spdComboKills3 = hero4.spdComboKills;
                props3 = hero4.get_infos().props;
                if (spdComboKills3 >= props3.speedComboMaxMobs) {
                    var196 = 1.0;
                } else {
                    var196 = (hero4.spdComboKills >= hero4.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0);
                }
                var205 = 1.0 + propsSpeedComboRoll2 * var196;
                if (this.hero.affects[116].length > 0) {
                    var218 = this.hero.getHighestAffectValue(116);
                } else {
                    var218 = 0.0;
                }
                if (this.hero.affects[72].length > 0) {
                    var235 = (cast Data.item.byId.get("P_Traps") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).props.prct2;
                } else {
                    var235 = 0.0;
                }
                var31 = var184 * (var205 + 0.33 * (var218 + cast(var235, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
            }
            this.hero.dx = heroDx + var31;
        }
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

    public function onOwnerLand(height: Float): Void {
        if (!super.isActive()) {
            return;
        }
        var hero2: en.Hero = this.hero;
        hero2.dx += this.hero.dir * 0.2;
    }

    public override function onOwnerDamaged(attack: tool.atk.AttackData): Void {
        super.onOwnerDamaged(attack);
        if (Main.ME.options.controlTuto) {
            if (this.hero._level.game.user.tutorial.tryToStart("dodge1")) {
                this.hero.createTutoControlTip(1, GetText.inlineL113(Lang.t, "Esquiver", null));
            }
            if (this.hero._level.game.user.tutorial.tryToStart("dodge2")) {
                this.hero.createTutoControlTip(1, GetText.inlineL113(Lang.t, "Esquiver", null));
            }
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
        return super.isActive() && 1.0 - this.cd._getRatio(721420288) < 0.6;
    }

    public override function canBreakTiles(): Bool {
        return super.isActive() && 1.0 - this.cd._getRatio(721420288) < 0.8;
    }

    public override function getCLID(): Int {
        return tool.mainSkills.DodgeRoll.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var dodgeCancelCpt2: Float = this.dodgeCancelCpt;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), dodgeCancelCpt2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dodgeCancelCpt2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dodgeCancelCpt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.mainSkills.DodgeRoll.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.stopDodgeOnCliff = false;
        this.dodgeCancelCpt = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dodgeCancelCpt = float;
    }

    public static function __anon_35992(arg0: en.Hero): Void {
        if (arg0.cd.fastCheck.exists(377487360) && !arg0.cd.fastCheck.exists(494927872)) {
            arg0._level.fx.tailLine(arg0, 44287, 0.6 * (0.1 + 0.9 * arg0.cd._getRatio(377487360)), 3.0, null);
            return;
        }
    }

    public static function __anon_35993(arg0: en.Hero): Void {
        if (arg0.cd.fastCheck.exists(377487360) && !arg0.cd.fastCheck.exists(494927872)) {
            arg0._level.fx.tailLine(arg0, 44287, 0.8 * (0.1 + 0.9 * arg0.cd._getRatio(377487360)), 3.0, null);
            return;
        }
    }
}
