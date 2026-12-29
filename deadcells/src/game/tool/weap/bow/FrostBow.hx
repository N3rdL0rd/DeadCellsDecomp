// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

enum __ClosureCtx_23366 {
    Ctx(arg0: en.Bullet, arg1: tool.weap.bow.FrostBow);
}

class FrostBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function doTail(b: en.Bullet): Void {
        if (this.destroyed) {
            return;
        }
        this.owner._level.fx.tailFrost(b, 8747717);
        var bSpr: HSprite = b.spr;
        bSpr.posChanged = true;
        bSpr.scaleY *= -1.0;
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var c: Int = 8747717;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var var61: Null<Float> = 1.2;
        if (var61 == null) {
            var61 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var61, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(c, 0.3, cast 1);
        var bSpr: HSprite = b.spr;
                bSpr.set(null, "ballArrow");
        b.sprScaleY = 0.4;
        var sprColor: h3d.Vector = b.spr.color;
        var var134: Null<Float> = 1.0;
        if (var134 == null) {
            var134 = 1.0;
        }
        var var142: Int = Std.int(cast(var134, Float) * 255.0) << 24 | c;
        sprColor.x = (var142 >> 16 & 255) / 255.0;
        sprColor.y = (var142 >> 8 & 255) / 255.0;
        sprColor.z = (var142 & 255) / 255.0;
        sprColor.w = (var142 >>> 24) / 255.0;
        b.spr.blendMode = h2d.BlendMode.Add;
        var var170: Null<Float> = cast 2;
        if (var170 == null) {
            var170 = 1.0;
        }
        b.removeAllLights(true);
        var var177: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(c, 1.2 * cast(var170, Float), 5.0 * var177, 0.35);
        b.onBulletHit = function(__lam0: Entity, __lam1: tool.atk.AttackData): Void {
    var pickFlag0: Bool = false;
    var pickLimit: Null<Int> = null;
                this.owner._level.fx.bulletHit((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor(), null);
                this.owner._level.fx.smallIceExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.getTailColor());
                if (__lam1.isSuccess()) {
                    var f: Float = __lam0.getDiminishingFactor(27, 5, 30, null);
                    __lam0.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
                    var owner2: en.Hero = this.owner;
                    var ee: tool.Team.TeamIterator;
                    if (owner2._team == null) {
                        ee = null;
                    } else {
                        var var144: tool.Team;
                        var144 = owner2._team;
                        ee = var144.opponentsIterator.reset(var144);
                    }
                    while (ee.hasNext()) {
                        var ee1: Entity;
                        ee1 = ee.next();
                        var var32: Bool;
                        if (ee1 != __lam0) {
                            var var149: Float;
                            if (ee1 == null) {
                                var149 = 99999.0;
                            } else {
                                var var151: Float;
                                if (ee1 == null) {
                                    var151 = 99999.0;
                                } else {
                                    var var153: en.Bullet;
                                    var153 = b;
                                    var cx3: Float;
                                    cx3 = var153.cx;
                                    var var156: en.Bullet;
                                    var156 = b;
                                    var var157: Float;
                                    var157 = cx3 + var156.xr;
                                    var ee1Cx2: Float;
                                    ee1Cx2 = ee1.cx;
                                    var var161: Float;
                                    var161 = var157 - (ee1Cx2 + ee1.xr);
                                    var var162: en.Bullet;
                                    var162 = b;
                                    var cy3: Float;
                                    cy3 = var162.cy;
                                    var var165: en.Bullet;
                                    var165 = b;
                                    var var167: Float;
                                    var167 = cy3 + var165.yr;
                                    var var168: en.Bullet;
                                    var168 = b;
                                    var var170: Float;
                                    var170 = var167 - 0.020833333333333332 * var168.hei;
                                    var ee1Cy2: Float;
                                    ee1Cy2 = ee1.cy;
                                    var var174: Float;
                                    var174 = ee1Cy2 + ee1.yr;
                                    var var177: Float;
                                    var177 = var170 - (var174 - 0.020833333333333332 * ee1.hei);
                                    var151 = var161 * var161 + var177 * var177;
                                }
                                var149 = Math.sqrt(var151);
                            }
                            var32 = var149 <= cast(this.get_curSkillInf().props.range, Float);
                        } else {
                            var32 = false;
                        }
                        var var222: Bool;
                        if (var32) {
                            var var27: Entity;
                            var27 = b;
                            var var38: Bool;
                            if (!Std.is(ee1, en.inter.Door) && !Std.is(ee1, en.active.EtheralDoorSocle)) {
                                var38 = false;
                            } else {
                                var var37: LevelMap = (b._level == null ? null : b._level.map);
                                var ee1Cx3: Int;
                                ee1Cx3 = ee1.cx;
                                var ee1Cy3: Int;
                                ee1Cy3 = ee1.cy;
                                if (ee1Cx3 >= 0 && ee1Cx3 < var37.wid && ee1Cy3 >= 0 && ee1Cy3 < var37.hei) {
                                    var wid2: Int;
                                    var38 = var37.collisions[ee1Cx3 + ee1Cy3 * var37.wid] & 1 != 0;
                                } else {
                                    var38 = true;
                                }
                            }
                            if (var38) {
                                var222 = (!b.sightCheckCase(ee1.cx - 1, ee1.cy, (null : Null<Int>)) ? b.sightCheckCase(ee1.cx + 1, ee1.cy, (null : Null<Int>)) : true);
                            } else {
                                var var223: en.Bullet;
                                var223 = b;
                                var cx5: Float;
                                cx5 = var223.cx;
                                var var226: en.Bullet;
                                var226 = b;
                                var var233: Int;
                                var233 = Std.int((cx5 + var226.xr) * 24.0 / 24.0);
                                var var234: en.Bullet;
                                var234 = b;
                                var cy5: Float;
                                cy5 = var234.cy;
                                var var237: en.Bullet;
                                var237 = b;
                                var var241: Float;
                                var241 = (cy5 + var237.yr) * 24.0;
                                var var242: en.Bullet;
                                var242 = b;
                                var var249: Int;
                                var249 = Std.int((var241 - var242.hei * 0.5) / 24.0);
                                var ee1Cx7: Float;
                                ee1Cx7 = ee1.cx;
                                var var258: Int;
                                var258 = Std.int((ee1Cx7 + ee1.xr) * 24.0 / 24.0);
                                var ee1Cy7: Float;
                                ee1Cy7 = ee1.cy;
                                var var264: Float;
                                var264 = (ee1Cy7 + ee1.yr) * 24.0;
                                var var271: Int;
                                var271 = Std.int((var264 - ee1.hei * 0.5) / 24.0);
                                if (pickLimit != null) {
                                    var var272: Int;
                                    var272 = var233;
                                    var var47: Int;
                                    var47 = var249;
                                    var var48: Int;
                                    var48 = var258;
                                    var var49: Int;
                                    var49 = var271;
                                    var var274: LevelMap = (var27._level == null ? null : var27._level.map);
                                    var var40: LevelMap;
                                    var var55: Bool;
                                    if (!(var233 >= 0 && var233 < var274.wid && var249 >= 0 && var249 < var274.hei) || (var233 >= 0 && var233 < var274.wid && var249 >= 0 && var249 < var274.hei ? var274.collisions[var233 + var249 * var274.wid] & 1 != 0 : true) && var274.collisions[var233 + var249 * var274.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (var27._level == null) {
                                                var40 = null;
                                            } else {
                                                var40 = var27._level.map;
                                            }
                                            if (var233 >= 0 && var233 < var40.wid && var249 >= 0 && var249 < var40.hei) {
                                                if (var40.collisions[var233 + var249 * var40.wid] & 8 != 0) {
                                                    if (var40.hasColl(var233, var249 + 1)) {
                                                        var rtIndex = var249 - 1;
                                                        var55 = var233 >= 0 && var233 < var40.wid && rtIndex >= 0 && rtIndex < var40.hei && var40.collisions[var233 + (rtIndex) * var40.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                    var var58: Bool;
                                    if (!var55) {
                                        var var360: LevelMap = (var27._level == null ? null : var27._level.map);
                                        var var362: Int;
                                        var362 = cast(pickLimit, Int);
                                        var wid6: Int;
                                        var var365: Int;
                                        var365 = var233 + var249 * var360.wid;
                                        if (var365 >= var360.fastSpots.length) {
                                            var58 = false;
                                        } else {
                                            var var59: SpotFlags;
                                            var59 = var360.fastSpots[var365];
                                            if (var59 != null && (var362 > 31 ? var59.high : var59.low) & 1 << var362 != 0) { var58 = true; } else { var58 = false; }
                                        }
                                    } else {
                                        var58 = true;
                                    }
                                    var var486: Bool;
                                    if (var58) {
                                        var var376: LevelMap = (var27._level == null ? null : var27._level.map);
                                        var var53: LevelMap;
                                        var var62: Bool;
                                        if (!(var258 >= 0 && var258 < var376.wid && var271 >= 0 && var271 < var376.hei) || (var258 >= 0 && var258 < var376.wid && var271 >= 0 && var271 < var376.hei ? var376.collisions[var258 + var271 * var376.wid] & 1 != 0 : true) && var376.collisions[var258 + var271 * var376.wid] & 4 == 0) {
                                            if (pickFlag0) {
                                                if (var27._level == null) {
                                                    var53 = null;
                                                } else {
                                                    var53 = var27._level.map;
                                                }
                                                if (var258 >= 0 && var258 < var53.wid && var271 >= 0 && var271 < var53.hei) {
                                                    if (var53.collisions[var258 + var271 * var53.wid] & 8 != 0) {
                                                        if (var53.hasColl(var258, var271 + 1)) {
                                                            var rtIndex = var271 - 1;
                                                            var62 = var258 >= 0 && var258 < var53.wid && rtIndex >= 0 && rtIndex < var53.hei && var53.collisions[var258 + (rtIndex) * var53.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                        var var63: Bool;
                                        if (!var62) {
                                            var var467: LevelMap = (var27._level == null ? null : var27._level.map);
                                            var var469: Int;
                                            var469 = cast(pickLimit, Int);
                                            var wid9: Int;
                                            var var472: Int;
                                            var472 = var258 + var271 * var467.wid;
                                            if (var472 >= var467.fastSpots.length) {
                                                var63 = false;
                                            } else {
                                                var var477: SpotFlags;
                                                var477 = var467.fastSpots[var472];
                                                if (var477 != null && (var469 > 31 ? var477.high : var477.low) & 1 << var469 != 0) { var63 = true; } else { var63 = false; }
                                            }
                                        } else {
                                            var63 = true;
                                        }
                                        var486 = !var63;
                                    } else {
                                        var486 = true;
                                    }
                                    if (var486) {
                                        var222 = false;
                                    } else {
                                        var var489: Int;
                                        var489 = var271 - var249;
                                        var var490: Int;
                                        var490 = var258 - var233;
                                        var var492: Int;
                                        var492 = (var489 < 0 ? -var489 : var489);
                                        var var494: Int;
                                        var494 = (var490 < 0 ? -var490 : var490);
                                        var var495: Bool;
                                        var495 = var492 > var494;
                                        if (var495) {
                                            var272 = var249;
                                            var47 = var233;
                                            var48 = var271;
                                            var49 = var258;
                                        }
                                        if (var48 < var272) {
                                            var var496: Int;
                                            var496 = var272;
                                            var272 = var48;
                                            var48 = var496;
                                            var var497: Int;
                                            var497 = var47;
                                            var47 = var49;
                                            var49 = var497;
                                        }
                                        var var498: Int;
                                        var498 = var48 - var272;
                                        var var499: Int;
                                        var499 = var49 - var47;
                                        var var501: Int;
                                        var abs1: Int = (var499 < 0 ? -var499 : var499);
                                        var501 = Math.floor(abs1);
                                        var var505: Int;
                                        var505 = Math.floor(var498 / 2.0);
                                        var var67: Int;
                                        var67 = var47;
                                        var var68: Int;
                                        var68 = (var47 < var49 ? 1 : -1);
                                        var var506: Bool;
                                        var506 = true;
                                        if (var495) {
                                            for (var507 in var272...var48 + 1) {
                                                var var509: LevelMap = (var27._level == null ? null : var27._level.map);
                                                var var542: LevelMap;
                                                var var76: Bool;
                                                if (!(var67 >= 0 && var67 < var509.wid && var507 >= 0 && var507 < var509.hei) || (var67 >= 0 && var67 < var509.wid && var507 >= 0 && var507 < var509.hei ? var509.collisions[var67 + var507 * var509.wid] & 1 != 0 : true) && var509.collisions[var67 + var507 * var509.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (var27._level == null) {
                                                            var542 = null;
                                                        } else {
                                                            var542 = var27._level.map;
                                                        }
                                                        if (var67 >= 0 && var67 < var542.wid && var507 >= 0 && var507 < var542.hei) {
                                                            if (var542.collisions[var67 + var507 * var542.wid] & 8 != 0) {
                                                                if (var542.hasColl(var67, var507 + 1)) {
                                                                    var rtIndex = var507 - 1;
                                                                    var76 = var67 >= 0 && var67 < var542.wid && rtIndex >= 0 && rtIndex < var542.hei && var542.collisions[var67 + (rtIndex) * var542.wid] & 512 != 0;
                                                                } else {
                                                                    var76 = true;
                                                                }
                                                            } else {
                                                                var76 = false;
                                                            }
                                                        } else {
                                                            var76 = false;
                                                        }
                                                    } else {
                                                        var76 = false;
                                                    }
                                                } else {
                                                    var76 = true;
                                                }
                                                var var78: Bool;
                                                if (!var76) {
                                                    var var596: LevelMap = (var27._level == null ? null : var27._level.map);
                                                    var var598: Int;
                                                    var598 = cast(pickLimit, Int);
                                                    var wid11: Int;
                                                    var var601: Int;
                                                    var601 = var67 + var507 * var596.wid;
                                                    if (var601 >= var596.fastSpots.length) {
                                                        var78 = false;
                                                    } else {
                                                        var var606: SpotFlags;
                                                        var606 = var596.fastSpots[var601];
                                                        if (var606 != null && (var598 > 31 ? var606.high : var606.low) & 1 << var598 != 0) { var78 = true; } else { var78 = false; }
                                                    }
                                                } else {
                                                    var78 = true;
                                                }
                                                if (!var78) {
                                                    var506 = false;
                                                    break;
                                                }
                                                var var616: Int;
                                                var616 = var505 - var501;
                                                var505 = var616;
                                                if (var616 < 0) {
                                                    var67 += var68;
                                                    var505 += var498;
                                                }
                                            }
                                        } else {
                                            for (var623 in var272...var48 + 1) {
                                                var var625: LevelMap = (var27._level == null ? null : var27._level.map);
                                                var var661: LevelMap;
                                                var var716: Bool;
                                                if (!(var623 >= 0 && var623 < var625.wid && var67 >= 0 && var67 < var625.hei) || (var623 >= 0 && var623 < var625.wid && var67 >= 0 && var67 < var625.hei ? var625.collisions[var623 + var67 * var625.wid] & 1 != 0 : true) && var625.collisions[var623 + var67 * var625.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (var27._level == null) {
                                                            var661 = null;
                                                        } else {
                                                            var661 = var27._level.map;
                                                        }
                                                        if (var623 >= 0 && var623 < var661.wid && var67 >= 0 && var67 < var661.hei) {
                                                            if (var661.collisions[var623 + var67 * var661.wid] & 8 != 0) {
                                                                if (var661.hasColl(var623, var67 + 1)) {
                                                                    var rtIndex = var67 - 1;
                                                                    var716 = var623 >= 0 && var623 < var661.wid && rtIndex >= 0 && rtIndex < var661.hei && var661.collisions[var623 + (rtIndex) * var661.wid] & 512 != 0;
                                                                } else {
                                                                    var716 = true;
                                                                }
                                                            } else {
                                                                var716 = false;
                                                            }
                                                        } else {
                                                            var716 = false;
                                                        }
                                                    } else {
                                                        var716 = false;
                                                    }
                                                } else {
                                                    var716 = true;
                                                }
                                                var var726: Bool;
                                                if (!var716) {
                                                    var var718: LevelMap = (var27._level == null ? null : var27._level.map);
                                                    var var720: Int;
                                                    var720 = cast(pickLimit, Int);
                                                    var wid14: Int;
                                                    var var723: Int;
                                                    var723 = var623 + var67 * var718.wid;
                                                    if (var723 >= var718.fastSpots.length) {
                                                        var726 = false;
                                                    } else {
                                                        var var729: SpotFlags;
                                                        var729 = var718.fastSpots[var723];
                                                        if (var729 != null && (var720 > 31 ? var729.high : var729.low) & 1 << var720 != 0) { var726 = true; } else { var726 = false; }
                                                    }
                                                } else {
                                                    var726 = true;
                                                }
                                                if (!var726) {
                                                    var506 = false;
                                                    break;
                                                }
                                                var var739: Int;
                                                var739 = var505 - var501;
                                                var505 = var739;
                                                if (var739 < 0) {
                                                    var67 += var68;
                                                    var505 += var498;
                                                }
                                            }
                                        }
                                        var222 = var506;
                                    }
                                } else {
                                    var var743: Int;
                                    var743 = var233;
                                    var var744: Int;
                                    var744 = var249;
                                    var var745: Int;
                                    var745 = var258;
                                    var var746: Int;
                                    var746 = var271;
                                    var var79: ((Int, Int) -> Bool) = (pickFlag0 ? b.isPositionEmptyWithoutOneWay : b.isPositionEmpty);
                                    if (!(var79(var233, var249) && var79(var258, var271))) {
                                        var222 = false;
                                    } else {
                                        var var752: Int;
                                        var752 = var271 - var249;
                                        var var753: Int;
                                        var753 = var258 - var233;
                                        var var755: Int;
                                        var755 = (var752 < 0 ? -var752 : var752);
                                        var var757: Int;
                                        var757 = (var753 < 0 ? -var753 : var753);
                                        var var758: Bool;
                                        var758 = var755 > var757;
                                        if (var758) {
                                            var743 = var249;
                                            var744 = var233;
                                            var745 = var271;
                                            var746 = var258;
                                        }
                                        if (var745 < var743) {
                                            var var759: Int;
                                            var759 = var743;
                                            var743 = var745;
                                            var745 = var759;
                                            var var760: Int;
                                            var760 = var744;
                                            var744 = var746;
                                            var746 = var760;
                                        }
                                        var var761: Int;
                                        var761 = var745 - var743;
                                        var var762: Int;
                                        var762 = var746 - var744;
                                        var var766: Int;
                                        var abs2: Int = (var762 < 0 ? -var762 : var762);
                                        var766 = Math.floor(abs2);
                                        var var770: Int;
                                        var770 = Math.floor(var761 / 2.0);
                                        var var771: Int;
                                        var771 = var744;
                                        var var772: Int;
                                        var772 = (var744 < var746 ? 1 : -1);
                                        var var773: Bool;
                                        var773 = true;
                                        if (var758) {
                                            for (var777 in var743...var745 + 1) {
                                                if (!var79(var771, var777)) {
                                                    var773 = false;
                                                    break;
                                                }
                                                var var780: Int;
                                                var780 = var770 - var766;
                                                var770 = var780;
                                                if (var780 < 0) {
                                                    var771 += var772;
                                                    var770 += var761;
                                                }
                                            }
                                        } else {
                                            for (var787 in var743...var745 + 1) {
                                                if (!var79(var787, var771)) {
                                                    var773 = false;
                                                    break;
                                                }
                                                var var790: Int;
                                                var790 = var770 - var766;
                                                var770 = var790;
                                                if (var790 < 0) {
                                                    var771 += var772;
                                                    var770 += var761;
                                                }
                                            }
                                        }
                                        var222 = var773;
                                    }
                                }
                            }
                        } else {
                            var222 = false;
                        }
                        if (var222) {
                            f = ee1.getDiminishingFactor(27, 5, 30, null);
                            ee1.setAffectS(23, cast(this.get_curSkillInf().props.duration, Float) * f);
                        }
                    }
                    Bresenham.iterateDisc(b.cx, b.cy, 2, function(this__in: Int, x: Int) {
                if (b.sightCheckCase(this__in, x, (null : Null<Int>))) {
                    this.owner._level.addTickAreaAffectS(this__in, x, 92, 4.0, 0.0);
                }
            });
                }
        };
        b.onBlock = function(__lam0: Bool): Void {
            this.owner._level.fx.bulletHit((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, Math.atan2(b.dy + b.bdy, b.dx + b.bdx), b.getTailColor(), null);
            this.owner._level.fx.smallIceExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.getTailColor());
        };
        b.doExtraTail = this.doTail.bind(b);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }

    public static function __anon_36324(b: __ClosureCtx_23366, this_: Entity, e: tool.atk.AttackData): Void {
        (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.bulletHit(((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, Math.atan2((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dy + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdy, (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dx + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdx), (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor(), null);
        (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.smallIceExplosion(((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor());
        if (e.isSuccess()) {
            var f: Float = this_.getDiminishingFactor(27, 5, 30, null);
            this_.setAffectS(23, cast((switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).get_curSkillInf().props.duration, Float) * f);
            var owner2: en.Hero = (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner;
            var ee: tool.Team.TeamIterator;
            if (owner2._team == null) {
                ee = null;
            } else {
                var var144: tool.Team;
                var144 = owner2._team;
                ee = var144.opponentsIterator.reset(var144);
            }
            while (ee.hasNext()) {
                var ee1: Entity;
                ee1 = ee.next();
                var var32: Bool;
                if (ee1 != this_) {
                    var var149: Float;
                    if (ee1 == null) {
                        var149 = 99999.0;
                    } else {
                        var var151: Float;
                        if (ee1 == null) {
                            var151 = 99999.0;
                        } else {
                            var var153: en.Bullet;
                            var153 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            var cx2: Int;
                            cx2 = var153.cx;
                            var cx3: Float;
                            cx3 = var153.cx;
                            var var156: en.Bullet;
                            var156 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            var xr2: Float;
                            xr2 = var156.xr;
                            var var157: Float;
                            var157 = cx3 + var156.xr;
                            var ee1Cx: Int;
                            ee1Cx = ee1.cx;
                            var ee1Cx2: Float;
                            ee1Cx2 = ee1.cx;
                            var ee1Xr: Float;
                            ee1Xr = ee1.xr;
                            var var161: Float;
                            var161 = var157 - (ee1Cx2 + ee1.xr);
                            var var162: en.Bullet;
                            var162 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            var cy2: Int;
                            cy2 = var162.cy;
                            var cy3: Float;
                            cy3 = var162.cy;
                            var var165: en.Bullet;
                            var165 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            var yr2: Float;
                            yr2 = var165.yr;
                            var var167: Float;
                            var167 = cy3 + var165.yr;
                            var var168: en.Bullet;
                            var168 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            var hei2: Float;
                            hei2 = var168.hei;
                            var var170: Float;
                            var170 = var167 - 0.020833333333333332 * var168.hei;
                            var ee1Cy: Int;
                            ee1Cy = ee1.cy;
                            var ee1Cy2: Float;
                            ee1Cy2 = ee1.cy;
                            var ee1Yr: Float;
                            ee1Yr = ee1.yr;
                            var var174: Float;
                            var174 = ee1Cy2 + ee1.yr;
                            var ee1Hei: Float;
                            ee1Hei = ee1.hei;
                            var var177: Float;
                            var177 = var170 - (var174 - 0.020833333333333332 * ee1.hei);
                            var151 = var161 * var161 + var177 * var177;
                        }
                        var149 = Math.sqrt(var151);
                    }
                    var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf = (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).get_curSkillInf();
                    var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props2 = curSkillInf.props;
                    var32 = var149 <= cast(curSkillInf.props.range, Float);
                } else {
                    var32 = false;
                }
                var var222: Bool;
                if (var32) {
                    var var27: Entity;
                    var27 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                    var var38: Bool;
                    if (!Std.is(ee1, en.inter.Door) && !Std.is(ee1, en.active.EtheralDoorSocle)) {
                        var38 = false;
                    } else {
                        var var37: LevelMap = ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; })._level == null ? null : (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; })._level.map);
                        var ee1Cx3: Int;
                        ee1Cx3 = ee1.cx;
                        var ee1Cy3: Int;
                        ee1Cy3 = ee1.cy;
                        if (ee1Cx3 >= 0 && ee1Cx3 < var37.wid && ee1Cy3 >= 0 && ee1Cy3 < var37.hei) {
                            var wid2: Int;
                            wid2 = var37.wid;
                            var38 = var37.collisions[ee1Cx3 + ee1Cy3 * var37.wid] & 1 != 0;
                        } else {
                            var38 = true;
                        }
                    }
                    if (var38) {
                        var var208: en.Bullet;
                        var208 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        var ee1Cx4: Int;
                        ee1Cx4 = ee1.cx;
                        var var211: Int;
                        var211 = ee1.cx - 1;
                        var ee1Cy4: Int;
                        ee1Cy4 = ee1.cy;
                        var sightCheckCase2: Bool;
                        sightCheckCase2 = var208.sightCheckCase(var211, ee1.cy, false, null);
                        var var221: Bool;
                        if (!sightCheckCase2) {
                            var var213: en.Bullet;
                            var213 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                            var ee1Cx5: Int;
                            ee1Cx5 = ee1.cx;
                            var var216: Int;
                            var216 = ee1.cx + 1;
                            var ee1Cy5: Int;
                            ee1Cy5 = ee1.cy;
                            var221 = var213.sightCheckCase(var216, ee1.cy, false, null);
                        } else {
                            var221 = true;
                        }
                        var222 = var221;
                    } else {
                        var var223: en.Bullet;
                        var223 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        var cx4: Int;
                        cx4 = var223.cx;
                        var cx5: Float;
                        cx5 = var223.cx;
                        var var226: en.Bullet;
                        var226 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        var xr3: Float;
                        xr3 = var226.xr;
                        var var233: Int;
                        var233 = Std.int((cx5 + var226.xr) * 24.0 / 24.0);
                        var var234: en.Bullet;
                        var234 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        var cy4: Int;
                        cy4 = var234.cy;
                        var cy5: Float;
                        cy5 = var234.cy;
                        var var237: en.Bullet;
                        var237 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        var yr3: Float;
                        yr3 = var237.yr;
                        var var241: Float;
                        var241 = (cy5 + var237.yr) * 24.0;
                        var var242: en.Bullet;
                        var242 = (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; });
                        var hei3: Float;
                        hei3 = var242.hei;
                        var var249: Int;
                        var249 = Std.int((var241 - var242.hei * 0.5) / 24.0);
                        var ee1Cx6: Int;
                        ee1Cx6 = ee1.cx;
                        var ee1Cx7: Float;
                        ee1Cx7 = ee1.cx;
                        var ee1Xr2: Float;
                        ee1Xr2 = ee1.xr;
                        var var258: Int;
                        var258 = Std.int((ee1Cx7 + ee1.xr) * 24.0 / 24.0);
                        var ee1Cy6: Int;
                        ee1Cy6 = ee1.cy;
                        var ee1Cy7: Float;
                        ee1Cy7 = ee1.cy;
                        var ee1Yr2: Float;
                        ee1Yr2 = ee1.yr;
                        var var264: Float;
                        var264 = (ee1Cy7 + ee1.yr) * 24.0;
                        var ee1Hei2: Float;
                        ee1Hei2 = ee1.hei;
                        var var271: Int;
                        var271 = Std.int((var264 - ee1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var272: Int;
                            var272 = var233;
                            var var47: Int;
                            var47 = var249;
                            var var48: Int;
                            var48 = var258;
                            var var49: Int;
                            var49 = var271;
                            var var274: LevelMap = (var27._level == null ? null : var27._level.map);
                            var var40: LevelMap;
                            var var55: Bool;
                            if (var233 >= 0 && var233 < var274.wid && var249 >= 0 && var249 < var274.hei) {
                                var var293: Bool;
                                if (var233 >= 0 && var233 < var274.wid && var249 >= 0 && var249 < var274.hei) {
                                    var wid3: Int;
                                    wid3 = var274.wid;
                                    var293 = var274.collisions[var233 + var249 * var274.wid] & 1 != 0;
                                } else {
                                    var293 = true;
                                }
                                if (var293) {
                                    var wid5: Int;
                                    wid5 = var274.wid;
                                    if (var274.collisions[var233 + var249 * var274.wid] & 4 == 0) {
                                        if (false) {
                                            if (var27._level == null) {
                                                var40 = null;
                                            } else {
                                                var40 = var27._level.map;
                                            }
                                            if (var233 >= 0 && var233 < var40.wid && var249 >= 0 && var249 < var40.hei) {
                                                if (var40.collisions[var233 + var249 * var40.wid] & 8 != 0) {
                                                    if (var40.hasColl(var233, var249 + 1)) {
                                                        var55 = var233 >= 0 && var233 < var40.wid && var249 - 1 >= 0 && var249 - 1 < var40.hei && var40.collisions[var233 + (var249 - 1) * var40.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (false) {
                                    if (var27._level == null) {
                                        var40 = null;
                                    } else {
                                        var40 = var27._level.map;
                                    }
                                    if (var233 >= 0 && var233 < var40.wid && var249 >= 0 && var249 < var40.hei) {
                                        if (var40.collisions[var233 + var249 * var40.wid] & 8 != 0) {
                                            if (var40.hasColl(var233, var249 + 1)) {
                                                var55 = var233 >= 0 && var233 < var40.wid && var249 - 1 >= 0 && var249 - 1 < var40.hei && var40.collisions[var233 + (var249 - 1) * var40.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            var var58: Bool;
                            if (!var55) {
                                var var360: LevelMap = (var27._level == null ? null : var27._level.map);
                                var var362: Int;
                                var362 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var360.wid;
                                var var365: Int;
                                var365 = var233 + var249 * var360.wid;
                                if (var365 >= var360.fastSpots.length) {
                                    var58 = false;
                                } else {
                                    var var59: SpotFlags;
                                    var59 = var360.fastSpots[var365];
                                    if (var59 != null && (var362 > 31 ? var59.high : var59.low) & 1 << var362 != 0) { var58 = true; } else { var58 = false; }
                                }
                            } else {
                                var58 = true;
                            }
                            var var486: Bool;
                            if (var58) {
                                var var376: LevelMap = (var27._level == null ? null : var27._level.map);
                                var var53: LevelMap;
                                var var62: Bool;
                                if (var258 >= 0 && var258 < var376.wid && var271 >= 0 && var271 < var376.hei) {
                                    var var398: Bool;
                                    if (var258 >= 0 && var258 < var376.wid && var271 >= 0 && var271 < var376.hei) {
                                        var wid7: Int;
                                        wid7 = var376.wid;
                                        var398 = var376.collisions[var258 + var271 * var376.wid] & 1 != 0;
                                    } else {
                                        var398 = true;
                                    }
                                    if (var398) {
                                        var wid8: Int;
                                        wid8 = var376.wid;
                                        if (var376.collisions[var258 + var271 * var376.wid] & 4 == 0) {
                                            if (false) {
                                                if (var27._level == null) {
                                                    var53 = null;
                                                } else {
                                                    var53 = var27._level.map;
                                                }
                                                if (var258 >= 0 && var258 < var53.wid && var271 >= 0 && var271 < var53.hei) {
                                                    if (var53.collisions[var258 + var271 * var53.wid] & 8 != 0) {
                                                        if (var53.hasColl(var258, var271 + 1)) {
                                                            var62 = var258 >= 0 && var258 < var53.wid && var271 - 1 >= 0 && var271 - 1 < var53.hei && var53.collisions[var258 + (var271 - 1) * var53.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var27._level == null) {
                                            var53 = null;
                                        } else {
                                            var53 = var27._level.map;
                                        }
                                        if (var258 >= 0 && var258 < var53.wid && var271 >= 0 && var271 < var53.hei) {
                                            if (var53.collisions[var258 + var271 * var53.wid] & 8 != 0) {
                                                if (var53.hasColl(var258, var271 + 1)) {
                                                    var62 = var258 >= 0 && var258 < var53.wid && var271 - 1 >= 0 && var271 - 1 < var53.hei && var53.collisions[var258 + (var271 - 1) * var53.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                var var63: Bool;
                                if (!var62) {
                                    var var467: LevelMap = (var27._level == null ? null : var27._level.map);
                                    var var469: Int;
                                    var469 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var467.wid;
                                    var var472: Int;
                                    var472 = var258 + var271 * var467.wid;
                                    if (var472 >= var467.fastSpots.length) {
                                        var63 = false;
                                    } else {
                                        var var477: SpotFlags;
                                        var477 = var467.fastSpots[var472];
                                        if (var477 != null && (var469 > 31 ? var477.high : var477.low) & 1 << var469 != 0) { var63 = true; } else { var63 = false; }
                                    }
                                } else {
                                    var63 = true;
                                }
                                var486 = !var63;
                            } else {
                                var486 = true;
                            }
                            if (var486) {
                                var222 = false;
                            } else {
                                var var489: Int;
                                var489 = var271 - var249;
                                var var490: Int;
                                var490 = var258 - var233;
                                var var492: Int;
                                var492 = (var489 < 0 ? -var489 : var489);
                                var var494: Int;
                                var494 = (var490 < 0 ? -var490 : var490);
                                var var495: Bool;
                                var495 = var492 > var494;
                                if (var492 > var494) {
                                    var272 = var249;
                                    var47 = var233;
                                    var48 = var271;
                                    var49 = var258;
                                }
                                if (var48 < var272) {
                                    var var496: Int;
                                    var496 = var272;
                                    var272 = var48;
                                    var48 = var496;
                                    var var497: Int;
                                    var497 = var47;
                                    var47 = var49;
                                    var49 = var497;
                                }
                                var var498: Int;
                                var498 = var48 - var272;
                                var var499: Int;
                                var499 = var49 - var47;
                                var var501: Int;
                                var var501T: Int = (var499 < 0 ? -var499 : var499);
                                var501 = Math.floor(var501T);
                                var var505: Int;
                                var505 = Math.floor(var498 / 2.0);
                                var var67: Int;
                                var67 = var47;
                                var var68: Int;
                                var68 = (var47 < var49 ? 1 : -1);
                                var var506: Bool;
                                var506 = true;
                                if (var495) {
                                    var var70: Int;
                                    var70 = var48 + 1;
                                    for (var507 in var272...var70) {
                                        var var509: LevelMap = (var27._level == null ? null : var27._level.map);
                                        var var542: LevelMap;
                                        var var76: Bool;
                                        if (var67 >= 0 && var67 < var509.wid && var507 >= 0 && var507 < var509.hei) {
                                            var var528: Bool;
                                            if (var67 >= 0 && var67 < var509.wid && var507 >= 0 && var507 < var509.hei) {
                                                var wid4: Int;
                                                wid4 = var509.wid;
                                                var528 = var509.collisions[var67 + var507 * var509.wid] & 1 != 0;
                                            } else {
                                                var528 = true;
                                            }
                                            if (var528) {
                                                var wid10: Int;
                                                wid10 = var509.wid;
                                                if (var509.collisions[var67 + var507 * var509.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var27._level == null) {
                                                            var542 = null;
                                                        } else {
                                                            var542 = var27._level.map;
                                                        }
                                                        if (var67 >= 0 && var67 < var542.wid && var507 >= 0 && var507 < var542.hei) {
                                                            if (var542.collisions[var67 + var507 * var542.wid] & 8 != 0) {
                                                                if (var542.hasColl(var67, var507 + 1)) {
                                                                    var76 = var67 >= 0 && var67 < var542.wid && var507 - 1 >= 0 && var507 - 1 < var542.hei && var542.collisions[var67 + (var507 - 1) * var542.wid] & 512 != 0;
                                                                } else {
                                                                    var76 = true;
                                                                }
                                                            } else {
                                                                var76 = false;
                                                            }
                                                        } else {
                                                            var76 = false;
                                                        }
                                                    } else {
                                                        var76 = false;
                                                    }
                                                } else {
                                                    var76 = true;
                                                }
                                            } else {
                                                var76 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var27._level == null) {
                                                    var542 = null;
                                                } else {
                                                    var542 = var27._level.map;
                                                }
                                                if (var67 >= 0 && var67 < var542.wid && var507 >= 0 && var507 < var542.hei) {
                                                    if (var542.collisions[var67 + var507 * var542.wid] & 8 != 0) {
                                                        if (var542.hasColl(var67, var507 + 1)) {
                                                            var76 = var67 >= 0 && var67 < var542.wid && var507 - 1 >= 0 && var507 - 1 < var542.hei && var542.collisions[var67 + (var507 - 1) * var542.wid] & 512 != 0;
                                                        } else {
                                                            var76 = true;
                                                        }
                                                    } else {
                                                        var76 = false;
                                                    }
                                                } else {
                                                    var76 = false;
                                                }
                                            } else {
                                                var76 = false;
                                            }
                                        }
                                        var var78: Bool;
                                        if (!var76) {
                                            var var596: LevelMap = (var27._level == null ? null : var27._level.map);
                                            var var598: Int;
                                            var598 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var596.wid;
                                            var var601: Int;
                                            var601 = var67 + var507 * var596.wid;
                                            if (var601 >= var596.fastSpots.length) {
                                                var78 = false;
                                            } else {
                                                var var606: SpotFlags;
                                                var606 = var596.fastSpots[var601];
                                                if (var606 != null && (var598 > 31 ? var606.high : var606.low) & 1 << var598 != 0) { var78 = true; } else { var78 = false; }
                                            }
                                        } else {
                                            var78 = true;
                                        }
                                        if (!var78) {
                                            var506 = false;
                                            break;
                                        }
                                        var var616: Int;
                                        var616 = var505 - var501;
                                        var505 = var616;
                                        if (var616 < 0) {
                                            var67 += var68;
                                            var505 += var498;
                                        }
                                    }
                                } else {
                                    var var622: Int;
                                    var622 = var48 + 1;
                                    for (var623 in var272...var622) {
                                        var var625: LevelMap = (var27._level == null ? null : var27._level.map);
                                        var var661: LevelMap;
                                        var var716: Bool;
                                        if (var623 >= 0 && var623 < var625.wid && var67 >= 0 && var67 < var625.hei) {
                                            var var647: Bool;
                                            if (var623 >= 0 && var623 < var625.wid && var67 >= 0 && var67 < var625.hei) {
                                                var wid12: Int;
                                                wid12 = var625.wid;
                                                var647 = var625.collisions[var623 + var67 * var625.wid] & 1 != 0;
                                            } else {
                                                var647 = true;
                                            }
                                            if (var647) {
                                                var wid13: Int;
                                                wid13 = var625.wid;
                                                if (var625.collisions[var623 + var67 * var625.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var27._level == null) {
                                                            var661 = null;
                                                        } else {
                                                            var661 = var27._level.map;
                                                        }
                                                        if (var623 >= 0 && var623 < var661.wid && var67 >= 0 && var67 < var661.hei) {
                                                            if (var661.collisions[var623 + var67 * var661.wid] & 8 != 0) {
                                                                if (var661.hasColl(var623, var67 + 1)) {
                                                                    var716 = var623 >= 0 && var623 < var661.wid && var67 - 1 >= 0 && var67 - 1 < var661.hei && var661.collisions[var623 + (var67 - 1) * var661.wid] & 512 != 0;
                                                                } else {
                                                                    var716 = true;
                                                                }
                                                            } else {
                                                                var716 = false;
                                                            }
                                                        } else {
                                                            var716 = false;
                                                        }
                                                    } else {
                                                        var716 = false;
                                                    }
                                                } else {
                                                    var716 = true;
                                                }
                                            } else {
                                                var716 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var27._level == null) {
                                                    var661 = null;
                                                } else {
                                                    var661 = var27._level.map;
                                                }
                                                if (var623 >= 0 && var623 < var661.wid && var67 >= 0 && var67 < var661.hei) {
                                                    if (var661.collisions[var623 + var67 * var661.wid] & 8 != 0) {
                                                        if (var661.hasColl(var623, var67 + 1)) {
                                                            var716 = var623 >= 0 && var623 < var661.wid && var67 - 1 >= 0 && var67 - 1 < var661.hei && var661.collisions[var623 + (var67 - 1) * var661.wid] & 512 != 0;
                                                        } else {
                                                            var716 = true;
                                                        }
                                                    } else {
                                                        var716 = false;
                                                    }
                                                } else {
                                                    var716 = false;
                                                }
                                            } else {
                                                var716 = false;
                                            }
                                        }
                                        var var726: Bool;
                                        if (!var716) {
                                            var var718: LevelMap = (var27._level == null ? null : var27._level.map);
                                            var var720: Int;
                                            var720 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var718.wid;
                                            var var723: Int;
                                            var723 = var623 + var67 * var718.wid;
                                            if (var723 >= var718.fastSpots.length) {
                                                var726 = false;
                                            } else {
                                                var var729: SpotFlags;
                                                var729 = var718.fastSpots[var723];
                                                if (var729 != null && (var720 > 31 ? var729.high : var729.low) & 1 << var720 != 0) { var726 = true; } else { var726 = false; }
                                            }
                                        } else {
                                            var726 = true;
                                        }
                                        if (!var726) {
                                            var506 = false;
                                            break;
                                        }
                                        var var739: Int;
                                        var739 = var505 - var501;
                                        var505 = var739;
                                        if (var739 < 0) {
                                            var67 += var68;
                                            var505 += var498;
                                        }
                                    }
                                }
                                var222 = var506;
                            }
                        } else {
                            var var743: Int;
                            var743 = var233;
                            var var744: Int;
                            var744 = var249;
                            var var745: Int;
                            var745 = var258;
                            var var746: Int;
                            var746 = var271;
                            var var79: ((Int, Int) -> Bool) = (false ? (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).isPositionEmptyWithoutOneWay : (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).isPositionEmpty);
                            if (var79(var233, var249) && var79(var258, var271)) {
                                var var752: Int;
                                var752 = var271 - var249;
                                var var753: Int;
                                var753 = var258 - var233;
                                var var755: Int;
                                var755 = (var752 < 0 ? -var752 : var752);
                                var var757: Int;
                                var757 = (var753 < 0 ? -var753 : var753);
                                var var758: Bool;
                                var758 = var755 > var757;
                                if (var755 > var757) {
                                    var743 = var249;
                                    var744 = var233;
                                    var745 = var271;
                                    var746 = var258;
                                }
                                if (var745 < var743) {
                                    var var759: Int;
                                    var759 = var743;
                                    var743 = var745;
                                    var745 = var759;
                                    var var760: Int;
                                    var760 = var744;
                                    var744 = var746;
                                    var746 = var760;
                                }
                                var var761: Int;
                                var761 = var745 - var743;
                                var var762: Int;
                                var762 = var746 - var744;
                                var var766: Int;
                                var var766T: Int = (var762 < 0 ? -var762 : var762);
                                var766 = Math.floor(var766T);
                                var var770: Int;
                                var770 = Math.floor(var761 / 2.0);
                                var var771: Int;
                                var771 = var744;
                                var var772: Int;
                                var772 = (var744 < var746 ? 1 : -1);
                                var var773: Bool;
                                var773 = true;
                                if (var758) {
                                    var var776: Int;
                                    var776 = var745 + 1;
                                    for (var777 in var743...var776) {
                                        if (!var79(var771, var777)) {
                                            var773 = false;
                                            break;
                                        }
                                        var var780: Int;
                                        var780 = var770 - var766;
                                        var770 = var780;
                                        if (var780 < 0) {
                                            var771 += var772;
                                            var770 += var761;
                                        }
                                    }
                                } else {
                                    var var786: Int;
                                    var786 = var745 + 1;
                                    for (var787 in var743...var786) {
                                        if (!var79(var787, var771)) {
                                            var773 = false;
                                            break;
                                        }
                                        var var790: Int;
                                        var790 = var770 - var766;
                                        var770 = var790;
                                        if (var790 < 0) {
                                            var771 += var772;
                                            var770 += var761;
                                        }
                                    }
                                }
                                var222 = var773;
                            } else {
                                var222 = false;
                            }
                        }
                    }
                } else {
                    var222 = false;
                }
                if (var222) {
                    f = ee1.getDiminishingFactor(27, 5, 30, null);
                    var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf2 = (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).get_curSkillInf();
                    var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
                    props3 = curSkillInf2.props;
                    ee1.setAffectS(23, cast(curSkillInf2.props.duration, Float) * f);
                }
            }
            Bresenham.iterateDisc((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx, (switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy, 2, function(this_: Int, x: Int) {
        if ((switch (b) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).sightCheckCase(this_, x, false, null)) {
            (switch (b) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.addTickAreaAffectS(this_, x, 92, 4.0, 0.0);
        }
    });
        }
    }

    public static function __anon_36326(byEnt: __ClosureCtx_23366, b: Bool): Void {
        (switch (byEnt) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.bulletHit(((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, Math.atan2((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dy + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdy, (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).dx + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).bdx), (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor(), null);
        (switch (byEnt) { case __ClosureCtx_23366.Ctx(_, __param): __param; }).owner._level.fx.smallIceExplosion(((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cx + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).xr) * 24.0, ((switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).cy + (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).hei * 0.5, (switch (byEnt) { case __ClosureCtx_23366.Ctx(__param, _): __param; }).getTailColor());
    }
}
