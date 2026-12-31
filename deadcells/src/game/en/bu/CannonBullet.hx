// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class CannonBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [133, 1428, 38538];

    public var reflectLight: HSprite;
    public var weaponProps: Rows.ItemRowProps;

    public function new(from: Entity, a: tool.atk.AttackData, ang: Float, weaponProps: Rows.ItemRowProps, spd: Null<Float> = 1.0) {
        super(from, a, ang, spd, null);
        this.parent = from;
        this.weaponProps = weaponProps;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr.set(assetsGameElements, "cannonballAlly");
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "cannonballAllyLight", 0);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.reflectLight = hSprite;
        this._level.scroller.addChildAt(this.reflectLight, Const.DP_FOREGROUND);
        super.set_easeSpritePos(true);
    }

    public override function dispose(): Void {
        super.dispose();
        var reflectLight: HSprite = this.reflectLight;
        if (reflectLight != null && reflectLight.parent != null) {
            reflectLight.parent.removeChild(reflectLight);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var reflectLight: HSprite = this.reflectLight;
        reflectLight.x = this.spr.x;
        reflectLight.y = this.spr.y;
    }

    public function explode(bomb: Entity, a: tool.atk.AttackData): Void {
        var pickFlag: Bool;
        var pickLimit: Null<Int>;
        this._level.fx.deflagration((bomb.cx + bomb.xr) * 24.0, (bomb.cy + bomb.yr) * 24.0 - bomb.hei * 0.5, 24.0 * cast(this.weaponProps.distance, Float), 16701503, 9717936);
        this._level.viewport.shakeS(0.6, 0.2, 0.5);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/explosive_crossbow_hit.wav", hxd.res.Sound) : hxd.res.Sound), (bomb.cx + bomb.xr) * 24.0, (bomb.cy + bomb.yr) * 24.0 - bomb.hei * 0.5, 0.5, null, null);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var distCase: Float;
            if (e1 == null) {
                distCase = 99999.0;
            } else {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var bombCx2: Float;
                    bombCx2 = bomb.cx;
                    var value2: Float;
                    value2 = bombCx2 + bomb.xr;
                    var e1Cx2: Float;
                    e1Cx2 = e1.cx;
                    var value3: Float;
                    value3 = value2 - (e1Cx2 + e1.xr);
                    var bombCy2: Float;
                    bombCy2 = bomb.cy;
                    var value4: Float;
                    value4 = bombCy2 + bomb.yr;
                    var value5: Float;
                    value5 = value4 - 0.020833333333333332 * bomb.hei;
                    var e1Cy2: Float;
                    e1Cy2 = e1.cy;
                    var value6: Float;
                    value6 = e1Cy2 + e1.yr;
                    var value7: Float;
                    value7 = value6 - 0.020833333333333332 * e1.hei;
                    value = value3 * value3 + (value5 - value7) * (value5 - value7);
                }
                distCase = Math.sqrt(value);
            }
            var canBeHitByThis: Bool;
            canBeHitByThis = e1.canBeHitBy(bomb.parent);
            var flag: Bool;
            if (e1.life > 0 && !e1.destroyed && canBeHitByThis && cast(this.weaponProps.distance, Float) >= distCase) {
                pickFlag = false;
                pickLimit = null;
                var hasColl: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (bomb._level == null ? null : bomb._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    hasColl = levelMap.hasColl(e1Cx3, e1Cy3);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    var n: Int;
                    n = e1.cx - 1;
                    flag = bomb.sightCheckCase(n, e1.cy, (null : Null<Int>)) || bomb.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var bombCx4: Float;
                    bombCx4 = bomb.cx;
                    var n2: Int;
                    n2 = Std.int((bombCx4 + bomb.xr) * 24.0 / 24.0);
                    var bombCy4: Float;
                    bombCy4 = bomb.cy;
                    var value8: Float;
                    value8 = (bombCy4 + bomb.yr) * 24.0;
                    var n3: Int;
                    n3 = Std.int((value8 - bomb.hei * 0.5) / 24.0);
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var n4: Int;
                    n4 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var value9: Float;
                    value9 = (e1Cy6 + e1.yr) * 24.0;
                    var n5: Int;
                    n5 = Std.int((value9 - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = n5;
                        var levelMap2: LevelMap = (bomb._level == null ? null : bomb._level.map);
                        var levelMap3: LevelMap;
                        var flag2: Bool;
                        if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || (n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei ? levelMap2.collisions[n2 + n3 * levelMap2.wid] & 1 != 0 : true) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                            if (pickFlag) {
                                if (bomb._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = bomb._level.map;
                                }
                                if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                    if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(n2, n3 + 1)) {
                                            var rtIndex = n3 - 1;
                                            flag2 = n2 >= 0 && n2 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n2 + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag2 = true;
                                        }
                                    } else {
                                        flag2 = false;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = true;
                        }
                        var flag3: Bool;
                        if (!flag2) {
                            var levelMap4: LevelMap = (bomb._level == null ? null : bomb._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            var n10: Int;
                            n10 = n2 + n3 * levelMap4.wid;
                            if (n10 >= levelMap4.fastSpots.length) {
                                flag3 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[n10];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                            }
                        } else {
                            flag3 = true;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var levelMap5: LevelMap = (bomb._level == null ? null : bomb._level.map);
                            var levelMap6: LevelMap;
                            var flag5: Bool;
                            if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || (n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei ? levelMap5.collisions[n4 + n5 * levelMap5.wid] & 1 != 0 : true) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                                if (pickFlag) {
                                    if (bomb._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = bomb._level.map;
                                    }
                                    if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                        if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(n4, n5 + 1)) {
                                                var rtIndex = n5 - 1;
                                                flag5 = n4 >= 0 && n4 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n4 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag5 = true;
                                            }
                                        } else {
                                            flag5 = false;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = true;
                            }
                            var flag6: Bool;
                            if (!flag5) {
                                var levelMap7: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                var n11: Int;
                                n11 = n4 + n5 * levelMap7.wid;
                                if (n11 >= levelMap7.fastSpots.length) {
                                    flag6 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[n11];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                                }
                            } else {
                                flag6 = true;
                            }
                            flag4 = !flag6;
                        } else {
                            flag4 = true;
                        }
                        if (flag4) {
                            flag = false;
                        } else {
                            var n12: Int;
                            n12 = n5 - n3;
                            var n13: Int;
                            n13 = n4 - n2;
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var n15: Int;
                            n15 = (n13 < 0 ? -n13 : n13);
                            var flag7: Bool;
                            flag7 = n14 > n15;
                            if (flag7) {
                                n6 = n3;
                                n7 = n2;
                                n8 = n5;
                                n9 = n4;
                            }
                            if (n8 < n6) {
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int;
                                n17 = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var n18: Int;
                            n18 = n8 - n6;
                            var n19: Int;
                            n19 = n9 - n7;
                            var n20: Int;
                            var n21: Int = (n19 < 0 ? -n19 : n19);
                            n20 = Math.floor(n21);
                            var n22: Int;
                            n22 = Math.floor(n18 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag8: Bool;
                            flag8 = true;
                            if (flag7) {
                                var n25: Int;
                                for (i in n6...(n8 + 1)) {
                                    var levelMap8: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                    var levelMap9: LevelMap;
                                    var flag9: Bool;
                                    if (!(n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n23 >= 0 && n23 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n23 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n23 + i * levelMap8.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (bomb._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = bomb._level.map;
                                            }
                                            if (n23 >= 0 && n23 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[n23 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(n23, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag9 = n23 >= 0 && n23 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n23 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag9 = true;
                                                    }
                                                } else {
                                                    flag9 = false;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = true;
                                    }
                                    var flag10: Bool;
                                    if (!flag9) {
                                        var levelMap10: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        var n26: Int;
                                        n26 = n23 + i * levelMap10.wid;
                                        if (n26 >= levelMap10.fastSpots.length) {
                                            flag10 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[n26];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                        }
                                    } else {
                                        flag10 = true;
                                    }
                                    if (!flag10) {
                                        flag8 = false;
                                        break;
                                    }
                                    var n27: Int;
                                    n27 = n22 - n20;
                                    n22 = n27;
                                    if (n27 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            } else {
                                var n28: Int;
                                for (i2 in n6...(n8 + 1)) {
                                    var levelMap11: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                    var levelMap12: LevelMap;
                                    var flag11: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n23 >= 0 && n23 < levelMap11.hei ? levelMap11.collisions[i2 + n23 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n23 * levelMap11.wid] & 4 == 0) {
                                        if (pickFlag) {
                                            if (bomb._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = bomb._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n23 >= 0 && n23 < levelMap12.hei) {
                                                if (levelMap12.collisions[i2 + n23 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n23 + 1)) {
                                                        var rtIndex = n23 - 1;
                                                        flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag11 = true;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    var flag12: Bool;
                                    if (!flag11) {
                                        var levelMap13: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        var n29: Int;
                                        n29 = i2 + n23 * levelMap13.wid;
                                        if (n29 >= levelMap13.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[n29];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag8 = false;
                                        break;
                                    }
                                    var n30: Int;
                                    n30 = n22 - n20;
                                    n22 = n30;
                                    if (n30 < 0) {
                                        n23 += n24;
                                        n22 += n18;
                                    }
                                }
                            }
                            flag = flag8;
                        }
                    } else {
                        var n31: Int;
                        n31 = n2;
                        var n32: Int;
                        n32 = n3;
                        var n33: Int;
                        n33 = n4;
                        var n34: Int;
                        n34 = n5;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? bomb.isPositionEmptyWithoutOneWay : bomb.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                            flag = false;
                        } else {
                            var n35: Int;
                            n35 = n5 - n3;
                            var n36: Int;
                            n36 = n4 - n2;
                            var n37: Int;
                            n37 = (n35 < 0 ? -n35 : n35);
                            var n38: Int;
                            n38 = (n36 < 0 ? -n36 : n36);
                            var flag13: Bool;
                            flag13 = n37 > n38;
                            if (flag13) {
                                n31 = n3;
                                n32 = n2;
                                n33 = n5;
                                n34 = n4;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var n41: Int;
                            n41 = n33 - n31;
                            var n42: Int;
                            n42 = n34 - n32;
                            var n43: Int;
                            var n44: Int = (n42 < 0 ? -n42 : n42);
                            n43 = Math.floor(n44);
                            var n45: Int;
                            n45 = Math.floor(n41 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag14: Bool;
                            flag14 = true;
                            if (flag13) {
                                var n48: Int;
                                for (i3 in n31...(n33 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                                        flag14 = false;
                                        break;
                                    }
                                    var n49: Int;
                                    n49 = n45 - n43;
                                    n45 = n49;
                                    if (n49 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            } else {
                                var n50: Int;
                                for (i4 in n31...(n33 + 1)) {
                                    if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                                        flag14 = false;
                                        break;
                                    }
                                    var n51: Int;
                                    n51 = n45 - n43;
                                    n45 = n51;
                                    if (n51 < 0) {
                                        n46 += n47;
                                        n45 += n41;
                                    }
                                }
                            }
                            flag = flag14;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                a.carrier = bomb;
                a.overrideBaseDamage(this.weaponProps.dps2);
                tool.atk.AttackUtils.hit(a, e1);
                e1.bump((e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996) * cast(this.weaponProps.bump, Float), -(0.1 + Math.random() * 0.1) * cast(this.weaponProps.bump, Float), null);
                if (a.isSuccess()) {
                    e1.setAffectS(8, cast(this.weaponProps.duration, Float) * e1.getDiminishingFactor(14, 1, 3, null));
                }
            }
        }
        var flag15: Bool;
        if (this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var n52: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (genBit != null) {
                flag15 = infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0;
            } else {
                if (lootBit != null) {
                    flag15 = infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0;
                } else {
                    if (n52 != null) {
                        flag15 = infosFlagsProps.gameplayFlags & 1 << cast(n52, Int) != 0;
                    } else {
                        if (metaBit != null) {
                            flag15 = infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0;
                        } else {
                            flag15 = (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true);
                        }
                    }
                }
            }
        } else {
            flag15 = false;
        }
        if (flag15) {
            for (entity in this._level.listCurrentQuadElements) {
                var value10: Float;
                if (entity == null) {
                    value10 = 99999.0;
                } else {
                    var value11: Float;
                    if (entity == null) {
                        value11 = 99999.0;
                    } else {
                        var value12: Float;
                        value12 = this.cx + this.xr;
                        var entityCx: Float;
                        entityCx = entity.cx;
                        var value13: Float;
                        value13 = value12 - (entityCx + entity.xr);
                        var value14: Float;
                        value14 = this.cy + this.yr;
                        var value15: Float;
                        value15 = value14 - 0.020833333333333332 * this.hei;
                        var entityCy: Float;
                        entityCy = entity.cy;
                        var value16: Float;
                        value16 = entityCy + entity.yr;
                        var value17: Float;
                        value17 = value16 - 0.020833333333333332 * entity.hei;
                        value11 = value13 * value13 + (value15 - value17) * (value15 - value17);
                    }
                    value10 = Math.sqrt(value11);
                }
                if (value10 < cast(this.weaponProps.distance, Float)) {
                    tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, a.baseDmg, null, entity);
                }
            }
        }
    }

    public function transitionToGrenade(): Void {
        var flag: Null<Bool> = true;
        var dx: Null<Float> = this.dx;
        var frict: Null<Float> = this.weaponProps.frict;
        if (frict == null) {
            frict = cast 1;
        }
        if (dx == null) {
            dx = 0.25;
        }
        if (flag == null) {
            flag = false;
        }
        var g: en.gr.RollingBomb = new en.gr.RollingBomb(this.parent, cast(this.weaponProps.duration2, Float), flag, dx, frict);
        g.init();
        var dir: Int = (this.dir >= 0 ? 1 : -1);
        if (g.onDirChange != null && g.dir != dir) {
            g.onDirChange(dir);
        }
        @:bypassAccessor g.dir = dir;
        g.spr.pivot.copyFrom(this.spr.pivot);
        g.setPosPixel(this.spr.x, this.spr.y + 12.0);
        var gSpr: HSprite = g.spr;
        gSpr.rotation = this.spr.rotation;
        var gCd: tool.Cooldown = g.cd;
        gCd._unsetK(364904448);
        g.onTrigger = () -> this.explode(g, this.atk);
        g.color = 11567312;
        g.updatePositionXY();
        super.destroy();
    }

    public override function reachMaxDist(): Void {
        this.transitionToGrenade();
    }

    public override function onStep(): Void {
        super.onStep();
        var hasColl: Bool;
        if (this.yr > 0.45) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var n: Int = this.cy + 1;
            hasColl = levelMap.hasColl(cx2, n);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            this.transitionToGrenade();
        }
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        e.setAffectS(8, cast(this.weaponProps.duration, Float) * e.getDiminishingFactor(13, 1, 3, null));
        e.bump(this.dir * 0.3 * e.getDiminishingFactor(63, 10, 30, null), 0.0, null);
        this.explode(this, this.atk);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.CannonBullet.__eclids;
    }
}
