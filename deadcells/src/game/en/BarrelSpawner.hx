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
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.launchDir = dir;
        this.elapsedTime += cooldown - delay;
        this.isOutOfGame = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "barrelPipe", 0.5, 0.5, Const.DP_FOREGROUND_BG, null, null, null);
        var mobInfo = Data.mob.byId.get("ExplosiveBarrel");
        super.setGlowColor(cast(mobInfo.glowInnerColor, Int), mobInfo.glowOuterColor, null, null);
        if (this.launchDir == 0) {
            var spr: HSprite = this.spr;
            spr.rotation = Math.PI * 0.5;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.elapsedTime >= this.cooldown) {
            var barrel: en.inter.ExplosiveBarrel = new en.inter.ExplosiveBarrel(this._level, this.cx, this.cy, false, false);
            barrel.init();
            barrel.setPosPixel((this.cx + 0.5) * 24.0, (this.cy + 1.5) * 24.0);
            var lifeSpan: Float = (this.lifeSpan >= 0.0 ? this.lifeSpan : 99999.0);
            barrel.duration = lifeSpan;
            barrel.durationOverriden = true;
            var dir: Int = (this.launchDir >= 0 ? 1 : -1);
            if (barrel.onDirChange != null && barrel.dir != dir) {
                barrel.onDirChange(dir);
            }
            @:bypassAccessor barrel.dir = dir;
            barrel.activate();
            barrel.bounce(true);
            barrel.bdy = 0.0;
            if (this.launchDir == 0) {
                barrel.bdx = 0.0;
            } else {
                barrel.bump(this.launchDir * 0.3, 0.0, null);
                var barrelSpr: HSprite = barrel.spr;
                barrelSpr.rotation = Math.PI * 0.5;
            }
            this.elapsedTime = 0.0;
            this.announced = false;
        } else {
            if (!this.announced && this.elapsedTime >= this.cooldown - 0.32) {
                var flag: Bool;
                if (this._level.viewport != null) {
                    var viewport: Viewport;
                    viewport = this._level.viewport;
                    var dx: Float = (this.cx + this.xr) * 24.0 - viewport.x;
                    if (((viewport.wid >> 1) + -25 : Float) >= (dx < 0.0 ? -dx : dx)) {
                        var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
                        flag = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + -25 : Float);
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
                if (flag) {
                    this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0 + this.launchDir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
                } else {
                    var flag2: Bool;
                    if (pr.Game.ME != null && pr.Game.ME.hero != null) {
                        var hero: en.Hero;
                        hero = pr.Game.ME.hero;
                        var rtFlag:Bool = false;
                        var rtLimit:Null<Int> = null;
                        var rtOwner:Entity = this;
                        var hasColl: Bool;
                        if (Std.is(hero, en.inter.Door) || Std.is(hero, en.active.EtheralDoorSocle)) {
                            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                            var cx2: Int = hero.cx;
                            var cy2: Int = hero.cy;
                            hasColl = levelMap.hasColl(cx2, cy2);
                        } else {
                            hasColl = false;
                        }
                        if (hasColl) {
                            flag2 = super.sightCheckCase(hero.cx - 1, hero.cy, (null : Null<Int>)) || super.sightCheckCase(hero.cx + 1, hero.cy, (null : Null<Int>));
                        } else {
                            var cx: Int;
                            cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var heroCx: Int = Std.int((hero.cx + hero.xr) * 24.0 / 24.0);
                            var heroCenterCy: Int = Std.int(((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5) / 24.0);
                            if (rtLimit != null) {
                                var n5: Int = cx;
                                var n6: Int = centerCy;
                                var n7: Int = heroCx;
                                var n8: Int = heroCenterCy;
                                var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var levelMap3: LevelMap;
                                var flag3: Bool;
                                if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if ((this : Entity)._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = (this : Entity)._level.map;
                                        }
                                        if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                            if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                                if (levelMap3.hasColl(cx, centerCy + 1)) {
                                                    var rtIndex = centerCy - 1;
                                                    flag3 = cx >= 0 && cx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[cx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                                } else {
                                                    flag3 = true;
                                                }
                                            } else {
                                                flag3 = false;
                                            }
                                        } else {
                                            flag3 = false;
                                        }
                                    } else {
                                        flag3 = false;
                                    }
                                } else {
                                    flag3 = true;
                                }
                                var flag4: Bool;
                                if (!flag3) {
                                    var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var rtLimit2: Int = cast(rtLimit, Int);
                                    var cellIdx: Int = cx + centerCy * levelMap4.wid;
                                    if (cellIdx >= levelMap4.fastSpots.length) {
                                        flag4 = false;
                                    } else {
                                        var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                        flag4 = fastSpot != null
                                            && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0;
                                    }
                                } else {
                                    flag4 = true;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var levelMap6: LevelMap;
                                    var flag6: Bool;
                                    if (!(heroCx >= 0 && heroCx < levelMap5.wid && heroCenterCy >= 0 && heroCenterCy < levelMap5.hei) || levelMap5.hasColl(heroCx, heroCenterCy) && levelMap5.collisions[heroCx + heroCenterCy * levelMap5.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if ((this : Entity)._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = (this : Entity)._level.map;
                                            }
                                            if (heroCx >= 0 && heroCx < levelMap6.wid && heroCenterCy >= 0 && heroCenterCy < levelMap6.hei) {
                                                if (levelMap6.collisions[heroCx + heroCenterCy * levelMap6.wid] & 8 != 0) {
                                                    if (levelMap6.hasColl(heroCx, heroCenterCy + 1)) {
                                                        var rtIndex = heroCenterCy - 1;
                                                        flag6 = heroCx >= 0 && heroCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[heroCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                                    } else {
                                                        flag6 = true;
                                                    }
                                                } else {
                                                    flag6 = false;
                                                }
                                            } else {
                                                flag6 = false;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = true;
                                    }
                                    var flag7: Bool;
                                    if (!flag6) {
                                        var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                        var rtLimit3: Int = cast(rtLimit, Int);
                                        var cellIdx: Int = heroCx + heroCenterCy * levelMap7.wid;
                                        if (cellIdx >= levelMap7.fastSpots.length) {
                                            flag7 = false;
                                        } else {
                                            var fastSpot2: SpotFlags = levelMap7.fastSpots[cellIdx];
                                            flag7 = fastSpot2 != null
                                                && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                    flag5 = !flag7;
                                } else {
                                    flag5 = true;
                                }
                                if (flag5) {
                                    flag2 = false;
                                } else {
                                    var diff: Int = heroCenterCy - centerCy;
                                    var diff2: Int = heroCx - cx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var flag8: Bool = absDiff > absDiff2;
                                    if (flag8) {
                                        n5 = centerCy;
                                        n6 = cx;
                                        n7 = heroCenterCy;
                                        n8 = heroCx;
                                    }
                                    if (n7 < n5) {
                                        var n15: Int = n5;
                                        n5 = n7;
                                        n7 = n15;
                                        var n16: Int = n6;
                                        n6 = n8;
                                        n8 = n16;
                                    }
                                    var diff3: Int = n7 - n5;
                                    var diff4: Int = n8 - n6;
                                    var absDiff4: Int;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    absDiff4 = Math.floor(absDiff3);
                                    var n21: Int = Math.floor(diff3 / 2.0);
                                    var n22: Int = n6;
                                    var n23: Int = (n6 < n8 ? 1 : -1);
                                    var flag9: Bool = true;
                                    if (flag8) {
                                        var n24: Int;
                                        for (i in n5...(n7 + 1)) {
                                            var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                            var levelMap9: LevelMap;
                                            var flag10: Bool;
                                            if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                                if (rtFlag) {
                                                    if (rtOwner._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = rtOwner._level.map;
                                                    }
                                                    if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                                            if (levelMap9.hasColl(n22, i + 1)) {
                                                                var rtIndex = i - 1;
                                                                flag10 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                            } else {
                                                                flag10 = true;
                                                            }
                                                        } else {
                                                            flag10 = false;
                                                        }
                                                    } else {
                                                        flag10 = false;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = true;
                                            }
                                            var flag11: Bool;
                                            if (!flag10) {
                                                var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                                var rtLimit4: Int = cast(rtLimit, Int);
                                                var wid4: Int;
                                                var cellIdx: Int = n22 + i * levelMap10.wid;
                                                if (cellIdx >= levelMap10.fastSpots.length) {
                                                    flag11 = false;
                                                } else {
                                                    var fastSpot3: SpotFlags = levelMap10.fastSpots[cellIdx];
                                                    flag11 = fastSpot3 != null
                                                        && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0;
                                                }
                                            } else {
                                                flag11 = true;
                                            }
                                            if (!flag11) {
                                                flag9 = false;
                                                break;
                                            }
                                            var diff: Int = n21 - absDiff4;
                                            n21 = diff;
                                            if (diff < 0) {
                                                n22 += n23;
                                                n21 += diff3;
                                            }
                                        }
                                    } else {
                                        var n27: Int;
                                        for (i2 in n5...(n7 + 1)) {
                                            var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                            var levelMap12: LevelMap;
                                            var flag12: Bool;
                                            if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                                if (rtFlag) {
                                                    if (rtOwner._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = rtOwner._level.map;
                                                    }
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                        if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                                            if (levelMap12.hasColl(i2, n22 + 1)) {
                                                                var rtIndex = n22 - 1;
                                                                flag12 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                            } else {
                                                                flag12 = true;
                                                            }
                                                        } else {
                                                            flag12 = false;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = true;
                                            }
                                            var flag13: Bool;
                                            if (!flag12) {
                                                var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                                var rtLimit5: Int = cast(rtLimit, Int);
                                                var wid7: Int;
                                                var cellIdx: Int = i2 + n22 * levelMap13.wid;
                                                if (cellIdx >= levelMap13.fastSpots.length) {
                                                    flag13 = false;
                                                } else {
                                                    var fastSpot4: SpotFlags = levelMap13.fastSpots[cellIdx];
                                                    flag13 = fastSpot4 != null
                                                        && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                            if (!flag13) {
                                                flag9 = false;
                                                break;
                                            }
                                            var diff: Int = n21 - absDiff4;
                                            n21 = diff;
                                            if (diff < 0) {
                                                n22 += n23;
                                                n21 += diff3;
                                            }
                                        }
                                    }
                                    flag2 = flag9;
                                }
                            } else {
                                var n30: Int = cx;
                                var n31: Int = centerCy;
                                var n32: Int = heroCx;
                                var n33: Int = heroCenterCy;
                                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(heroCx, heroCenterCy))) {
                                    flag2 = false;
                                } else {
                                    var diff: Int = heroCenterCy - centerCy;
                                    var diff2: Int = heroCx - cx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var flag14: Bool = absDiff > absDiff2;
                                    if (flag14) {
                                        n30 = centerCy;
                                        n31 = cx;
                                        n32 = heroCenterCy;
                                        n33 = heroCx;
                                    }
                                    if (n32 < n30) {
                                        var n38: Int = n30;
                                        n30 = n32;
                                        n32 = n38;
                                        var n39: Int = n31;
                                        n31 = n33;
                                        n33 = n39;
                                    }
                                    var diff3: Int = n32 - n30;
                                    var diff4: Int = n33 - n31;
                                    var absDiff4: Int;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    absDiff4 = Math.floor(absDiff3);
                                    var n44: Int = Math.floor(diff3 / 2.0);
                                    var n45: Int = n31;
                                    var n46: Int = (n31 < n33 ? 1 : -1);
                                    var flag15: Bool = true;
                                    if (flag14) {
                                        var n47: Int;
                                        for (i3 in n30...(n32 + 1)) {
                                            if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                                flag15 = false;
                                                break;
                                            }
                                            var diff: Int = n44 - absDiff4;
                                            n44 = diff;
                                            if (diff < 0) {
                                                n45 += n46;
                                                n44 += diff3;
                                            }
                                        }
                                    } else {
                                        var n49: Int;
                                        for (i4 in n30...(n32 + 1)) {
                                            if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                                flag15 = false;
                                                break;
                                            }
                                            var diff: Int = n44 - absDiff4;
                                            n44 = diff;
                                            if (diff < 0) {
                                                n45 += n46;
                                                n44 += diff3;
                                            }
                                        }
                                    }
                                    flag2 = flag15;
                                }
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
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
