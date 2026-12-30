// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.slib.HSprite;

class BarrelSpawner extends Entity {
    @:generated public static var __eclids: Array<Int> = [24487, 38538];

    @:s public var cooldown: Float;
    @:s public var lifeSpan: Float;
    @:s public var elapsedTime: Float;
    @:s public var launchDir: Int;
    public var announced: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, cooldown: Float, lifeSpan: Float = -1.0, delay: Float = 0.0) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.cooldown = cooldown;
        this.lifeSpan = lifeSpan;
        var var12: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var12) {
            this.onDirChange(var12);
        }
        @:bypassAccessor this.dir = var12;
        this.launchDir = dir;
        this.elapsedTime += cooldown - delay;
        this.isOutOfGame = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "barrelPipe", 0.5, 0.5, Const.DP_FOREGROUND_BG, null, null, null);
        var mobInfo: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
        super.setGlowColor(cast(mobInfo.glowInnerColor, Int), mobInfo.glowOuterColor, null, null);
        if (this.launchDir == 0) {
            var spr2: HSprite = this.spr;
            spr2.rotation = Math.PI * 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.elapsedTime >= this.cooldown) {
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, this.cx, this.cy, false, false);
            barrel.init();
            barrel.setPosPixel((this.cx + 0.5) * 24.0, (this.cy + 1.5) * 24.0);
            var var92: Float = (this.lifeSpan >= 0.0 ? this.lifeSpan : 99999.0);
            barrel.duration = var92;
            barrel.durationOverriden = true;
            var var95: Int = (this.launchDir >= 0 ? 1 : -1);
            if (barrel.onDirChange != null && barrel.dir != var95) {
                barrel.onDirChange(var95);
            }
            @:bypassAccessor barrel.dir = var95;
            barrel.activate();
            barrel.bounce(true);
            barrel.bdy = 0.0;
            if (this.launchDir == 0) {
                barrel.bdx = 0.0;
            } else {
                barrel.bump(this.launchDir * 0.3, 0.0, null);
                var barrelSpr: HSprite;
                barrelSpr = barrel.spr;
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
                        var rtFlag0:Bool = false;
                        var rtLimit0:Null<Int> = null;
                        var rtOwner0:Entity = this;
                        if (Std.is(hero2, en.inter.Door) || Std.is(hero2, en.active.EtheralDoorSocle)) {
                            var var33: LevelMap = (this._level == null ? null : this._level.map);
                            var cx2: Int;
                            cx2 = hero2.cx;
                            var cy2: Int;
                            cy2 = hero2.cy;
                            var34 = var33.hasColl(cx2, cy2);
                        } else {
                            var34 = false;
                        }
                        if (var34) {
                            var214 = super.sightCheckCase(hero2.cx - 1, hero2.cy, (null : Null<Int>)) || super.sightCheckCase(hero2.cx + 1, hero2.cy, (null : Null<Int>));
                        } else {
                            var var223: Int;
                            var223 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var var236: Int;
                            var236 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var var245: Int;
                            var245 = Std.int((hero2.cx + hero2.xr) * 24.0 / 24.0);
                            var var256: Int;
                            var256 = Std.int(((hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5) / 24.0);
                            if (rtLimit0 != null) {
                                var var257: Int;
                                var257 = var223;
                                var var44: Int;
                                var44 = var236;
                                var var45: Int;
                                var45 = var245;
                                var var46: Int;
                                var46 = var256;
                                var var259: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var var36: LevelMap;
                                var var52: Bool;
                                if (!(var223 >= 0 && var223 < var259.wid && var236 >= 0 && var236 < var259.hei) || var259.hasColl(var223, var236) && var259.collisions[var223 + var236 * var259.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            var36 = null;
                                        } else {
                                            var36 = (this : Entity)._level.map;
                                        }
                                        if (var223 >= 0 && var223 < var36.wid && var236 >= 0 && var236 < var36.hei) {
                                            if (var36.collisions[var223 + var236 * var36.wid] & 8 != 0) {
                                                if (var36.hasColl(var223, var236 + 1)) {
                                                    var rtIndex = var236 - 1;
                                                    var52 = var223 >= 0 && var223 < var36.wid && rtIndex >= 0 && rtIndex < var36.hei && var36.collisions[var223 + (rtIndex) * var36.wid] & 512 != 0;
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
                                var var55: Bool;
                                if (!var52) {
                                    var var345: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var var347: Int;
                                    var347 = cast(rtLimit0, Int);
                                    var var350: Int;
                                    var350 = var223 + var236 * var345.wid;
                                    if (var350 >= var345.fastSpots.length) {
                                        var55 = false;
                                    } else {
                                        var var56: SpotFlags;
                                        var56 = var345.fastSpots[var350];
                                        if (var56 != null && (var347 > 31 ? var56.high : var56.low) & 1 << var347 != 0) { var55 = true; } else { var55 = false; }
                                    }
                                } else {
                                    var55 = true;
                                }
                                var var471: Bool;
                                if (var55) {
                                    var var361: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var var50: LevelMap;
                                    var var59: Bool;
                                    if (!(var245 >= 0 && var245 < var361.wid && var256 >= 0 && var256 < var361.hei) || var361.hasColl(var245, var256) && var361.collisions[var245 + var256 * var361.wid] & 4 == 0) {
                                        if (rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                var50 = null;
                                            } else {
                                                var50 = (this : Entity)._level.map;
                                            }
                                            if (var245 >= 0 && var245 < var50.wid && var256 >= 0 && var256 < var50.hei) {
                                                if (var50.collisions[var245 + var256 * var50.wid] & 8 != 0) {
                                                    if (var50.hasColl(var245, var256 + 1)) {
                                                        var rtIndex = var256 - 1;
                                                        var59 = var245 >= 0 && var245 < var50.wid && rtIndex >= 0 && rtIndex < var50.hei && var50.collisions[var245 + (rtIndex) * var50.wid] & 512 != 0;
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
                                    var var60: Bool;
                                    if (!var59) {
                                        var var452: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        var var454: Int;
                                        var454 = cast(rtLimit0, Int);
                                        var var457: Int;
                                        var457 = var245 + var256 * var452.wid;
                                        if (var457 >= var452.fastSpots.length) {
                                            var60 = false;
                                        } else {
                                            var var462: SpotFlags;
                                            var462 = var452.fastSpots[var457];
                                            if (var462 != null && (var454 > 31 ? var462.high : var462.low) & 1 << var454 != 0) { var60 = true; } else { var60 = false; }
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
                                    if (var480) {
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
                                    var var486T: Int = (var484 < 0 ? -var484 : var484);
                                    var486 = Math.floor(var486T);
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
                                        for (var492 in var257...(var45 + 1)) {
                                            var var494: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            var var527: LevelMap;
                                            var var73: Bool;
                                            if (!(var64 >= 0 && var64 < var494.wid && var492 >= 0 && var492 < var494.hei) || (var64 >= 0 && var64 < var494.wid && var492 >= 0 && var492 < var494.hei ? var494.collisions[var64 + var492 * var494.wid] & 1 != 0 : true) && var494.collisions[var64 + var492 * var494.wid] & 4 == 0) {
                                                if (rtFlag0) {
                                                    if (rtOwner0._level == null) {
                                                        var527 = null;
                                                    } else {
                                                        var527 = rtOwner0._level.map;
                                                    }
                                                    if (var64 >= 0 && var64 < var527.wid && var492 >= 0 && var492 < var527.hei) {
                                                        if (var527.collisions[var64 + var492 * var527.wid] & 8 != 0) {
                                                            if (var527.hasColl(var64, var492 + 1)) {
                                                                var rtIndex = var492 - 1;
                                                                var73 = var64 >= 0 && var64 < var527.wid && rtIndex >= 0 && rtIndex < var527.hei && var527.collisions[var64 + (rtIndex) * var527.wid] & 512 != 0;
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
                                            var var75: Bool;
                                            if (!var73) {
                                                var var581: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                var var583: Int;
                                                var583 = cast(rtLimit0, Int);
                                                var wid4: Int;
                                                var var586: Int;
                                                var586 = var64 + var492 * var581.wid;
                                                if (var586 >= var581.fastSpots.length) {
                                                    var75 = false;
                                                } else {
                                                    var var591: SpotFlags;
                                                    var591 = var581.fastSpots[var586];
                                                    if (var591 != null && (var583 > 31 ? var591.high : var591.low) & 1 << var583 != 0) { var75 = true; } else { var75 = false; }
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
                                        for (var608 in var257...(var45 + 1)) {
                                            var var610: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                            var var646: LevelMap;
                                            var var701: Bool;
                                            if (!(var608 >= 0 && var608 < var610.wid && var64 >= 0 && var64 < var610.hei) || (var608 >= 0 && var608 < var610.wid && var64 >= 0 && var64 < var610.hei ? var610.collisions[var608 + var64 * var610.wid] & 1 != 0 : true) && var610.collisions[var608 + var64 * var610.wid] & 4 == 0) {
                                                if (rtFlag0) {
                                                    if (rtOwner0._level == null) {
                                                        var646 = null;
                                                    } else {
                                                        var646 = rtOwner0._level.map;
                                                    }
                                                    if (var608 >= 0 && var608 < var646.wid && var64 >= 0 && var64 < var646.hei) {
                                                        if (var646.collisions[var608 + var64 * var646.wid] & 8 != 0) {
                                                            if (var646.hasColl(var608, var64 + 1)) {
                                                                var rtIndex = var64 - 1;
                                                                var701 = var608 >= 0 && var608 < var646.wid && rtIndex >= 0 && rtIndex < var646.hei && var646.collisions[var608 + (rtIndex) * var646.wid] & 512 != 0;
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
                                            var var711: Bool;
                                            if (!var701) {
                                                var var703: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                                var var705: Int;
                                                var705 = cast(rtLimit0, Int);
                                                var wid7: Int;
                                                var var708: Int;
                                                var708 = var608 + var64 * var703.wid;
                                                if (var708 >= var703.fastSpots.length) {
                                                    var711 = false;
                                                } else {
                                                    var var714: SpotFlags;
                                                    var714 = var703.fastSpots[var708];
                                                    if (var714 != null && (var705 > 31 ? var714.high : var714.low) & 1 << var705 != 0) { var711 = true; } else { var711 = false; }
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
                                var var76: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(var76(var223, var236) && var76(var245, var256))) {
                                    var214 = false;
                                } else {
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
                                    if (var741) {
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
                                    var var749T: Int = (var745 < 0 ? -var745 : var745);
                                    var749 = Math.floor(var749T);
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
                                        for (var760 in var728...(var730 + 1)) {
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
                                        for (var770 in var728...(var730 + 1)) {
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
        var room: Room = (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy));
        if ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)) != room && (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)) != null && ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).parent == null || (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).parent != (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)))) {
            if ((hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).children != null) {
                return (hero._level == null ? null : (hero._level == null ? null : hero._level.map).getRoomAt(hero.cx, hero.cy)).children.indexOf((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)), null) == -1;
            }
            return true;
        }
        return false;
    }


    public override function getEntityCLIDS(): Array<Int> {
        return en.BarrelSpawner.__eclids;
    }
}
