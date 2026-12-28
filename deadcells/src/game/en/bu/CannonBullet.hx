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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.CannonBullet);

    public var reflectLight: HSprite;
    public var weaponProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };

    public function new(from: Entity, a: tool.atk.AttackData, ang: Float, weaponProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }, spd: Null<Float> = 1.0) {
        super(from, a, ang, spd, null);
        this.parent = from;
        this.weaponProps = weaponProps;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
                spr2.set(assetsGameElements, "cannonballAlly");
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var var32: Null<Float> = 0.5;
        var var33: Null<Float> = 0.5;
        if (var33 == null) {
            var33 = 0.0;
        }
        if (var32 == null) {
            var32 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "cannonballAllyLight", 0);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = cast(var32, Float);
        pivot3.centerFactorY = cast(var33, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.reflectLight = hSprite;
        this._level.scroller.addChildAt(this.reflectLight, Const.DP_FOREGROUND);
        super.set_easeSpritePos(true);
    }

    public override function dispose(): Void {
        super.dispose();
        var reflectLight2: HSprite = this.reflectLight;
        if (reflectLight2 != null && reflectLight2.parent != null) {
            reflectLight2.parent.removeChild(reflectLight2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var reflectLight2: HSprite = this.reflectLight;
        reflectLight2.posChanged = true;
        reflectLight2.x = this.spr.x;
        reflectLight2.posChanged = true;
        reflectLight2.y = this.spr.y;
    }

    public function explode(bomb: Entity, a: tool.atk.AttackData): Void {
        var pickFlag0: Bool;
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
            var var132: tool.Team = this._team;
            e = var132.opponentsIterator.reset(var132);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var distCase: Float;
            if (e1 == null) {
                distCase = 99999.0;
            } else {
                var var137: Float;
                if (e1 == null) {
                    var137 = 99999.0;
                } else {
                    var bombCx2: Float;
                    bombCx2 = bomb.cx;
                    var var141: Float;
                    var141 = bombCx2 + bomb.xr;
                    var e1Cx2: Float;
                    e1Cx2 = e1.cx;
                    var var145: Float;
                    var145 = var141 - (e1Cx2 + e1.xr);
                    var bombCy2: Float;
                    bombCy2 = bomb.cy;
                    var var149: Float;
                    var149 = bombCy2 + bomb.yr;
                    var var151: Float;
                    var151 = var149 - 0.020833333333333332 * bomb.hei;
                    var e1Cy2: Float;
                    e1Cy2 = e1.cy;
                    var var155: Float;
                    var155 = e1Cy2 + e1.yr;
                    var var157: Float;
                    var157 = var155 - 0.020833333333333332 * e1.hei;
                    var137 = var145 * var145 + (var151 - var157) * (var151 - var157);
                }
                distCase = Math.sqrt(var137);
            }
            var canBeHitByThis: Bool;
            canBeHitByThis = e1.canBeHitBy(bomb.parent);
            var var198: Bool;
            if (e1.life > 0 && !e1.destroyed && canBeHitByThis && cast(this.weaponProps.distance, Float) >= distCase) {
                pickFlag0 = false;
                pickLimit = null;
                var var42: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var var41: LevelMap = (bomb._level == null ? null : bomb._level.map);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    var42 = var41.hasColl(e1Cx3, e1Cy3);
                } else {
                    var42 = false;
                }
                if (var42) {
                    var var187: Int;
                    var187 = e1.cx - 1;
                    var198 = bomb.sightCheckCase(var187, e1.cy, (null : Null<Int>)) || bomb.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var bombCx4: Float;
                    bombCx4 = bomb.cx;
                    var var207: Int;
                    var207 = Std.int((bombCx4 + bomb.xr) * 24.0 / 24.0);
                    var bombCy4: Float;
                    bombCy4 = bomb.cy;
                    var var213: Float;
                    var213 = (bombCy4 + bomb.yr) * 24.0;
                    var var220: Int;
                    var220 = Std.int((var213 - bomb.hei * 0.5) / 24.0);
                    var e1Cx6: Float;
                    e1Cx6 = e1.cx;
                    var var229: Int;
                    var229 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    var e1Cy6: Float;
                    e1Cy6 = e1.cy;
                    var var235: Float;
                    var235 = (e1Cy6 + e1.yr) * 24.0;
                    var var242: Int;
                    var242 = Std.int((var235 - e1.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var var243: Int;
                        var243 = var207;
                        var var51: Int;
                        var51 = var220;
                        var var52: Int;
                        var52 = var229;
                        var var53: Int;
                        var53 = var242;
                        var var245: LevelMap = (bomb._level == null ? null : bomb._level.map);
                        var var45: LevelMap;
                        var var59: Bool;
                        if (!(var207 >= 0 && var207 < var245.wid && var220 >= 0 && var220 < var245.hei) || (var207 >= 0 && var207 < var245.wid && var220 >= 0 && var220 < var245.hei ? var245.collisions[var207 + var220 * var245.wid] & 1 != 0 : true) && var245.collisions[var207 + var220 * var245.wid] & 4 == 0) {
                            if (pickFlag0) {
                                if (bomb._level == null) {
                                    var45 = null;
                                } else {
                                    var45 = bomb._level.map;
                                }
                                if (var207 >= 0 && var207 < var45.wid && var220 >= 0 && var220 < var45.hei) {
                                    if (var45.collisions[var207 + var220 * var45.wid] & 8 != 0) {
                                        if (var45.hasColl(var207, var220 + 1)) {
                                            var rtIndex = var220 - 1;
                                            var59 = var207 >= 0 && var207 < var45.wid && rtIndex >= 0 && rtIndex < var45.hei && var45.collisions[var207 + (rtIndex) * var45.wid] & 512 != 0;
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
                        var var62: Bool;
                        if (!var59) {
                            var var331: LevelMap = (bomb._level == null ? null : bomb._level.map);
                            var var333: Int;
                            var333 = cast(pickLimit, Int);
                            var wid6: Int;
                            var var336: Int;
                            var336 = var207 + var220 * var331.wid;
                            if (var336 >= var331.fastSpots.length) {
                                var62 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                var var63: SpotFlags;
                                var63 = var331.fastSpots[var336];
                                if (var63 != null && (var333 > 31 ? var63.high : var63.low) & 1 << var333 != 0) { var62 = true; } else { var62 = false; }
                            }
                        } else {
                            var62 = true;
                        }
                        var var457: Bool;
                        if (var62) {
                            var var347: LevelMap = (bomb._level == null ? null : bomb._level.map);
                            var var57: LevelMap;
                            var var66: Bool;
                            if (!(var229 >= 0 && var229 < var347.wid && var242 >= 0 && var242 < var347.hei) || (var229 >= 0 && var229 < var347.wid && var242 >= 0 && var242 < var347.hei ? var347.collisions[var229 + var242 * var347.wid] & 1 != 0 : true) && var347.collisions[var229 + var242 * var347.wid] & 4 == 0) {
                                if (pickFlag0) {
                                    if (bomb._level == null) {
                                        var57 = null;
                                    } else {
                                        var57 = bomb._level.map;
                                    }
                                    if (var229 >= 0 && var229 < var57.wid && var242 >= 0 && var242 < var57.hei) {
                                        if (var57.collisions[var229 + var242 * var57.wid] & 8 != 0) {
                                            if (var57.hasColl(var229, var242 + 1)) {
                                                var rtIndex = var242 - 1;
                                                var66 = var229 >= 0 && var229 < var57.wid && rtIndex >= 0 && rtIndex < var57.hei && var57.collisions[var229 + (rtIndex) * var57.wid] & 512 != 0;
                                            } else {
                                                var66 = true;
                                            }
                                        } else {
                                            var66 = false;
                                        }
                                    } else {
                                        var66 = false;
                                    }
                                } else {
                                    var66 = false;
                                }
                            } else {
                                var66 = true;
                            }
                            var var67: Bool;
                            if (!var66) {
                                var var438: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                var var440: Int;
                                var440 = cast(pickLimit, Int);
                                var wid9: Int;
                                var var443: Int;
                                var443 = var229 + var242 * var438.wid;
                                if (var443 >= var438.fastSpots.length) {
                                    var67 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    var var448: SpotFlags;
                                    var448 = var438.fastSpots[var443];
                                    if (var448 != null && (var440 > 31 ? var448.high : var448.low) & 1 << var440 != 0) { var67 = true; } else { var67 = false; }
                                }
                            } else {
                                var67 = true;
                            }
                            var457 = !var67;
                        } else {
                            var457 = true;
                        }
                        if (var457) {
                            var198 = false;
                        } else {
                            var var460: Int;
                            var460 = var242 - var220;
                            var var461: Int;
                            var461 = var229 - var207;
                            var var463: Int;
                            var463 = (var460 < 0 ? -var460 : var460);
                            var var465: Int;
                            var465 = (var461 < 0 ? -var461 : var461);
                            var var466: Bool;
                            var466 = var463 > var465;
                            if (var466) {
                                var243 = var220;
                                var51 = var207;
                                var52 = var242;
                                var53 = var229;
                            }
                            if (var52 < var243) {
                                var var467: Int;
                                var467 = var243;
                                var243 = var52;
                                var52 = var467;
                                var var468: Int;
                                var468 = var51;
                                var51 = var53;
                                var53 = var468;
                            }
                            var var469: Int;
                            var469 = var52 - var243;
                            var var470: Int;
                            var470 = var53 - var51;
                            var var472: Int;
                            var var472T: Int = (var470 < 0 ? -var470 : var470);
                            var472 = Math.floor(var472T);
                            var var476: Int;
                            var476 = Math.floor(var469 / 2.0);
                            var var71: Int;
                            var71 = var51;
                            var var72: Int;
                            var72 = (var51 < var53 ? 1 : -1);
                            var var477: Bool;
                            var477 = true;
                            if (var466) {
                                var var74: Int;
                                for (var478 in var243...(var52 + 1)) {
                                    var var480: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                    var var513: LevelMap;
                                    var var80: Bool;
                                    if (!(var71 >= 0 && var71 < var480.wid && var478 >= 0 && var478 < var480.hei) || (var71 >= 0 && var71 < var480.wid && var478 >= 0 && var478 < var480.hei ? var480.collisions[var71 + var478 * var480.wid] & 1 != 0 : true) && var480.collisions[var71 + var478 * var480.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (bomb._level == null) {
                                                var513 = null;
                                            } else {
                                                var513 = bomb._level.map;
                                            }
                                            if (var71 >= 0 && var71 < var513.wid && var478 >= 0 && var478 < var513.hei) {
                                                if (var513.collisions[var71 + var478 * var513.wid] & 8 != 0) {
                                                    if (var513.hasColl(var71, var478 + 1)) {
                                                        var rtIndex = var478 - 1;
                                                        var80 = var71 >= 0 && var71 < var513.wid && rtIndex >= 0 && rtIndex < var513.hei && var513.collisions[var71 + (rtIndex) * var513.wid] & 512 != 0;
                                                    } else {
                                                        var80 = true;
                                                    }
                                                } else {
                                                    var80 = false;
                                                }
                                            } else {
                                                var80 = false;
                                            }
                                        } else {
                                            var80 = false;
                                        }
                                    } else {
                                        var80 = true;
                                    }
                                    var var82: Bool;
                                    if (!var80) {
                                        var var567: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                        var var569: Int;
                                        var569 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        var var572: Int;
                                        var572 = var71 + var478 * var567.wid;
                                        if (var572 >= var567.fastSpots.length) {
                                            var82 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            var var577: SpotFlags;
                                            var577 = var567.fastSpots[var572];
                                            if (var577 != null && (var569 > 31 ? var577.high : var577.low) & 1 << var569 != 0) { var82 = true; } else { var82 = false; }
                                        }
                                    } else {
                                        var82 = true;
                                    }
                                    if (!var82) {
                                        var477 = false;
                                        break;
                                    }
                                    var var587: Int;
                                    var587 = var476 - var472;
                                    var476 = var587;
                                    if (var587 < 0) {
                                        var71 += var72;
                                        var476 += var469;
                                    }
                                }
                            } else {
                                var var593: Int;
                                for (var594 in var243...(var52 + 1)) {
                                    var var596: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                    var var632: LevelMap;
                                    var var687: Bool;
                                    if (!(var594 >= 0 && var594 < var596.wid && var71 >= 0 && var71 < var596.hei) || (var594 >= 0 && var594 < var596.wid && var71 >= 0 && var71 < var596.hei ? var596.collisions[var594 + var71 * var596.wid] & 1 != 0 : true) && var596.collisions[var594 + var71 * var596.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (bomb._level == null) {
                                                var632 = null;
                                            } else {
                                                var632 = bomb._level.map;
                                            }
                                            if (var594 >= 0 && var594 < var632.wid && var71 >= 0 && var71 < var632.hei) {
                                                if (var632.collisions[var594 + var71 * var632.wid] & 8 != 0) {
                                                    if (var632.hasColl(var594, var71 + 1)) {
                                                        var rtIndex = var71 - 1;
                                                        var687 = var594 >= 0 && var594 < var632.wid && rtIndex >= 0 && rtIndex < var632.hei && var632.collisions[var594 + (rtIndex) * var632.wid] & 512 != 0;
                                                    } else {
                                                        var687 = true;
                                                    }
                                                } else {
                                                    var687 = false;
                                                }
                                            } else {
                                                var687 = false;
                                            }
                                        } else {
                                            var687 = false;
                                        }
                                    } else {
                                        var687 = true;
                                    }
                                    var var697: Bool;
                                    if (!var687) {
                                        var var689: LevelMap = (bomb._level == null ? null : bomb._level.map);
                                        var var691: Int;
                                        var691 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        var var694: Int;
                                        var694 = var594 + var71 * var689.wid;
                                        if (var694 >= var689.fastSpots.length) {
                                            var697 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            var var700: SpotFlags;
                                            var700 = var689.fastSpots[var694];
                                            if (var700 != null && (var691 > 31 ? var700.high : var700.low) & 1 << var691 != 0) { var697 = true; } else { var697 = false; }
                                        }
                                    } else {
                                        var697 = true;
                                    }
                                    if (!var697) {
                                        var477 = false;
                                        break;
                                    }
                                    var var710: Int;
                                    var710 = var476 - var472;
                                    var476 = var710;
                                    if (var710 < 0) {
                                        var71 += var72;
                                        var476 += var469;
                                    }
                                }
                            }
                            var198 = var477;
                        }
                    } else {
                        var var714: Int;
                        var714 = var207;
                        var var715: Int;
                        var715 = var220;
                        var var716: Int;
                        var716 = var229;
                        var var717: Int;
                        var717 = var242;
                        var var83: ((Int, Int) -> Bool) = (pickFlag0 ? bomb.isPositionEmptyWithoutOneWay : bomb.isPositionEmpty);
                        if (!(var83(var207, var220) && var83(var229, var242))) {
                            var198 = false;
                        } else {
                            var var721: Int;
                            var721 = var242 - var220;
                            var var722: Int;
                            var722 = var229 - var207;
                            var var724: Int;
                            var724 = (var721 < 0 ? -var721 : var721);
                            var var726: Int;
                            var726 = (var722 < 0 ? -var722 : var722);
                            var var727: Bool;
                            var727 = var724 > var726;
                            if (var727) {
                                var714 = var220;
                                var715 = var207;
                                var716 = var242;
                                var717 = var229;
                            }
                            if (var716 < var714) {
                                var var728: Int;
                                var728 = var714;
                                var714 = var716;
                                var716 = var728;
                                var var729: Int;
                                var729 = var715;
                                var715 = var717;
                                var717 = var729;
                            }
                            var var730: Int;
                            var730 = var716 - var714;
                            var var731: Int;
                            var731 = var717 - var715;
                            var var735: Int;
                            var var735T: Int = (var731 < 0 ? -var731 : var731);
                            var735 = Math.floor(var735T);
                            var var739: Int;
                            var739 = Math.floor(var730 / 2.0);
                            var var740: Int;
                            var740 = var715;
                            var var741: Int;
                            var741 = (var715 < var717 ? 1 : -1);
                            var var742: Bool;
                            var742 = true;
                            if (var727) {
                                var var745: Int;
                                for (var746 in var714...(var716 + 1)) {
                                    if (!var83(var740, var746)) {
                                        var742 = false;
                                        break;
                                    }
                                    var var749: Int;
                                    var749 = var739 - var735;
                                    var739 = var749;
                                    if (var749 < 0) {
                                        var740 += var741;
                                        var739 += var730;
                                    }
                                }
                            } else {
                                var var755: Int;
                                for (var756 in var714...(var716 + 1)) {
                                    if (!var83(var756, var740)) {
                                        var742 = false;
                                        break;
                                    }
                                    var var759: Int;
                                    var759 = var739 - var735;
                                    var739 = var759;
                                    if (var759 < 0) {
                                        var740 += var741;
                                        var739 += var730;
                                    }
                                }
                            }
                            var198 = var742;
                        }
                    }
                }
            } else {
                var198 = false;
            }
            if (var198) {
                a.carrier = bomb;
                a.overrideBaseDamage(this.weaponProps.dps2);
                tool.atk.AttackUtils.hit(a, e1);
                e1.bump((e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)) * (0.4 + Math.random() * 0.19999999999999996) * cast(this.weaponProps.bump, Float), -(0.1 + Math.random() * 0.1) * cast(this.weaponProps.bump, Float), null);
                if (a.isSuccess()) {
                    e1.setAffectS(8, cast(this.weaponProps.duration, Float) * e1.getDiminishingFactor(14, 1, 3, null));
                }
            }
        }
        var var825: Bool;
        if (this._level != null) {
            var genBit: Null<Int> = null;
            var lootBit: Null<Int> = null;
            var var86: Null<Int> = 5;
            var metaBit: Null<Int> = null;
            var visualBit: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
            if (genBit != null) {
                var825 = infosFlagsProps.genFlags & 1 << cast(genBit, Int) != 0;
            } else {
                if (lootBit != null) {
                    var825 = infosFlagsProps.lootFlags & 1 << cast(lootBit, Int) != 0;
                } else {
                    if (var86 != null) {
                        var825 = infosFlagsProps.gameplayFlags & 1 << cast(var86, Int) != 0;
                    } else {
                        if (metaBit != null) {
                            var825 = infosFlagsProps.metaFlags & 1 << cast(metaBit, Int) != 0;
                        } else {
                            var825 = (visualBit != null ? infosFlagsProps.visualFlags & 1 << cast(visualBit, Int) != 0 : true);
                        }
                    }
                }
            }
        } else {
            var825 = false;
        }
        if (var825) {
            for (entity in this._level.listCurrentQuadElements) {
                var var858: Float;
                if (entity == null) {
                    var858 = 99999.0;
                } else {
                    var var860: Float;
                    if (entity == null) {
                        var860 = 99999.0;
                    } else {
                        var var865: Float;
                        var865 = this.cx + this.xr;
                        var entityCx2: Float;
                        entityCx2 = entity.cx;
                        var var870: Float;
                        var870 = var865 - (entityCx2 + entity.xr);
                        var var874: Float;
                        var874 = this.cy + this.yr;
                        var var877: Float;
                        var877 = var874 - 0.020833333333333332 * this.hei;
                        var entityCy2: Float;
                        entityCy2 = entity.cy;
                        var var881: Float;
                        var881 = entityCy2 + entity.yr;
                        var var884: Float;
                        var884 = var881 - 0.020833333333333332 * entity.hei;
                        var860 = var870 * var870 + (var877 - var884) * (var877 - var884);
                    }
                    var858 = Math.sqrt(var860);
                }
                if (var858 < cast(this.weaponProps.distance, Float)) {
                    tool.atk.AttackUtils.createFromHeroAndHit(this._level.game.hero, a.baseDmg, null, entity);
                }
            }
        }
    }

    public function transitionToGrenade(): Void {
        var var3: Null<Bool> = true;
        var var5: Null<Float> = this.dx;
        var var6: Null<Float> = this.weaponProps.frict;
        if (var6 == null) {
            var6 = cast 1;
        }
        if (var5 == null) {
            var5 = 0.25;
        }
        if (var3 == null) {
            var3 = false;
        }
        var g: en.gr.RollingBomb = new en.gr.RollingBomb(this.parent, cast(this.weaponProps.duration2, Float), var3, var5, var6);
        g.init();
        var var37: Int = (this.dir >= 0 ? 1 : -1);
        if (g.onDirChange != null && g.dir != var37) {
            g.onDirChange(var37);
        }
        g.dir = var37;
        g.spr.pivot.copyFrom(this.spr.pivot);
        g.setPosPixel(this.spr.x, this.spr.y + 12.0);
        var gSpr: HSprite = g.spr;
        gSpr.posChanged = true;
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
        var var9: Bool;
        if (this.yr > 0.45) {
            var var4: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var var15: Int = this.cy + 1;
            var9 = var4.hasColl(cx2, var15);
        } else {
            var9 = false;
        }
        if (var9) {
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

    public override function getCLID(): Int {
        return en.bu.CannonBullet.__clid;
    }
}
