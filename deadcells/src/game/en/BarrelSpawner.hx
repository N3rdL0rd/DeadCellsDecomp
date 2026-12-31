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
        var mobInfo: Rows.MobRow = Data.mob.byId.get("ExplosiveBarrel");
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
                var barrelSpr: HSprite;
                barrelSpr = barrel.spr;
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
                    var value: Float;
                    value = (this.cx + this.xr) * 24.0 - viewport.x;
                    if (((viewport.wid >> 1) + -25 : Float) >= (value < 0.0 ? -value : value)) {
                        var value2: Float;
                        value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
                        flag = (value2 < 0.0 ? -value2 : value2) <= ((viewport.hei >> 1) + -25 : Float);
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
                        var hasColl: Bool;
                        var rtFlag:Bool = false;
                        var rtLimit:Null<Int> = null;
                        var rtOwner:Entity = this;
                        if (Std.is(hero, en.inter.Door) || Std.is(hero, en.active.EtheralDoorSocle)) {
                            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                            var cx2: Int;
                            cx2 = hero.cx;
                            var cy2: Int;
                            cy2 = hero.cy;
                            hasColl = levelMap.hasColl(cx2, cy2);
                        } else {
                            hasColl = false;
                        }
                        if (hasColl) {
                            flag2 = super.sightCheckCase(hero.cx - 1, hero.cy, (null : Null<Int>)) || super.sightCheckCase(hero.cx + 1, hero.cy, (null : Null<Int>));
                        } else {
                            var n: Int;
                            n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var n2: Int;
                            n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var n3: Int;
                            n3 = Std.int((hero.cx + hero.xr) * 24.0 / 24.0);
                            var n4: Int;
                            n4 = Std.int(((hero.cy + hero.yr) * 24.0 - hero.hei * 0.5) / 24.0);
                            if (rtLimit != null) {
                                var n5: Int;
                                n5 = n;
                                var n6: Int;
                                n6 = n2;
                                var n7: Int;
                                n7 = n3;
                                var n8: Int;
                                n8 = n4;
                                var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                var levelMap3: LevelMap;
                                var flag3: Bool;
                                if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if ((this : Entity)._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = (this : Entity)._level.map;
                                        }
                                        if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                            if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                                if (levelMap3.hasColl(n, n2 + 1)) {
                                                    var rtIndex = n2 - 1;
                                                    flag3 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                                    var rtLimit2: Int;
                                    rtLimit2 = cast(rtLimit, Int);
                                    var n9: Int;
                                    n9 = n + n2 * levelMap4.wid;
                                    if (n9 >= levelMap4.fastSpots.length) {
                                        flag4 = false;
                                    } else {
                                        var fastSpot: SpotFlags;
                                        fastSpot = levelMap4.fastSpots[n9];
                                        if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                                    }
                                } else {
                                    flag4 = true;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                                    var levelMap6: LevelMap;
                                    var flag6: Bool;
                                    if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if ((this : Entity)._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = (this : Entity)._level.map;
                                            }
                                            if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                                if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                                    if (levelMap6.hasColl(n3, n4 + 1)) {
                                                        var rtIndex = n4 - 1;
                                                        flag6 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                                        var rtLimit3: Int;
                                        rtLimit3 = cast(rtLimit, Int);
                                        var n10: Int;
                                        n10 = n3 + n4 * levelMap7.wid;
                                        if (n10 >= levelMap7.fastSpots.length) {
                                            flag7 = false;
                                        } else {
                                            var fastSpot2: SpotFlags;
                                            fastSpot2 = levelMap7.fastSpots[n10];
                                            if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag7 = true; } else { flag7 = false; }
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
                                    var n11: Int;
                                    n11 = n4 - n2;
                                    var n12: Int;
                                    n12 = n3 - n;
                                    var n13: Int;
                                    n13 = (n11 < 0 ? -n11 : n11);
                                    var n14: Int;
                                    n14 = (n12 < 0 ? -n12 : n12);
                                    var flag8: Bool;
                                    flag8 = n13 > n14;
                                    if (flag8) {
                                        n5 = n2;
                                        n6 = n;
                                        n7 = n4;
                                        n8 = n3;
                                    }
                                    if (n7 < n5) {
                                        var n15: Int;
                                        n15 = n5;
                                        n5 = n7;
                                        n7 = n15;
                                        var n16: Int;
                                        n16 = n6;
                                        n6 = n8;
                                        n8 = n16;
                                    }
                                    var n17: Int;
                                    n17 = n7 - n5;
                                    var n18: Int;
                                    n18 = n8 - n6;
                                    var n19: Int;
                                    var n20: Int = (n18 < 0 ? -n18 : n18);
                                    n19 = Math.floor(n20);
                                    var n21: Int;
                                    n21 = Math.floor(n17 / 2.0);
                                    var n22: Int;
                                    n22 = n6;
                                    var n23: Int;
                                    n23 = (n6 < n8 ? 1 : -1);
                                    var flag9: Bool;
                                    flag9 = true;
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
                                                var rtLimit4: Int;
                                                rtLimit4 = cast(rtLimit, Int);
                                                var wid4: Int;
                                                var n25: Int;
                                                n25 = n22 + i * levelMap10.wid;
                                                if (n25 >= levelMap10.fastSpots.length) {
                                                    flag11 = false;
                                                } else {
                                                    var fastSpot3: SpotFlags;
                                                    fastSpot3 = levelMap10.fastSpots[n25];
                                                    if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag11 = true; } else { flag11 = false; }
                                                }
                                            } else {
                                                flag11 = true;
                                            }
                                            if (!flag11) {
                                                flag9 = false;
                                                break;
                                            }
                                            var n26: Int;
                                            n26 = n21 - n19;
                                            n21 = n26;
                                            if (n26 < 0) {
                                                n22 += n23;
                                                n21 += n17;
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
                                                var rtLimit5: Int;
                                                rtLimit5 = cast(rtLimit, Int);
                                                var wid7: Int;
                                                var n28: Int;
                                                n28 = i2 + n22 * levelMap13.wid;
                                                if (n28 >= levelMap13.fastSpots.length) {
                                                    flag13 = false;
                                                } else {
                                                    var fastSpot4: SpotFlags;
                                                    fastSpot4 = levelMap13.fastSpots[n28];
                                                    if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag13 = true; } else { flag13 = false; }
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                            if (!flag13) {
                                                flag9 = false;
                                                break;
                                            }
                                            var n29: Int;
                                            n29 = n21 - n19;
                                            n21 = n29;
                                            if (n29 < 0) {
                                                n22 += n23;
                                                n21 += n17;
                                            }
                                        }
                                    }
                                    flag2 = flag9;
                                }
                            } else {
                                var n30: Int;
                                n30 = n;
                                var n31: Int;
                                n31 = n2;
                                var n32: Int;
                                n32 = n3;
                                var n33: Int;
                                n33 = n4;
                                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                                    flag2 = false;
                                } else {
                                    var n34: Int;
                                    n34 = n4 - n2;
                                    var n35: Int;
                                    n35 = n3 - n;
                                    var n36: Int;
                                    n36 = (n34 < 0 ? -n34 : n34);
                                    var n37: Int;
                                    n37 = (n35 < 0 ? -n35 : n35);
                                    var flag14: Bool;
                                    flag14 = n36 > n37;
                                    if (flag14) {
                                        n30 = n2;
                                        n31 = n;
                                        n32 = n4;
                                        n33 = n3;
                                    }
                                    if (n32 < n30) {
                                        var n38: Int;
                                        n38 = n30;
                                        n30 = n32;
                                        n32 = n38;
                                        var n39: Int;
                                        n39 = n31;
                                        n31 = n33;
                                        n33 = n39;
                                    }
                                    var n40: Int;
                                    n40 = n32 - n30;
                                    var n41: Int;
                                    n41 = n33 - n31;
                                    var n42: Int;
                                    var n43: Int = (n41 < 0 ? -n41 : n41);
                                    n42 = Math.floor(n43);
                                    var n44: Int;
                                    n44 = Math.floor(n40 / 2.0);
                                    var n45: Int;
                                    n45 = n31;
                                    var n46: Int;
                                    n46 = (n31 < n33 ? 1 : -1);
                                    var flag15: Bool;
                                    flag15 = true;
                                    if (flag14) {
                                        var n47: Int;
                                        for (i3 in n30...(n32 + 1)) {
                                            if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                                                flag15 = false;
                                                break;
                                            }
                                            var n48: Int;
                                            n48 = n44 - n42;
                                            n44 = n48;
                                            if (n48 < 0) {
                                                n45 += n46;
                                                n44 += n40;
                                            }
                                        }
                                    } else {
                                        var n49: Int;
                                        for (i4 in n30...(n32 + 1)) {
                                            if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                                                flag15 = false;
                                                break;
                                            }
                                            var n50: Int;
                                            n50 = n44 - n42;
                                            n44 = n50;
                                            if (n50 < 0) {
                                                n45 += n46;
                                                n44 += n40;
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
