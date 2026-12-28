// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.LoreManager;
import ui.LightTip;
import ui.Saying;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class Examinable extends en.Interactive {
    public static var __eclids: Array<Int> = [6498, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Examinable);

    public var customId: String;
    public var tipLabel: String;
    public var loreMan: LoreManager;
    public var examineFrom: Int;
    public var icon: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, custId: String) {
        super(lvl, x, y);
        this.customId = custId;
        Lang.t.get("Inspecter", null);
        this.tipLabel = "Inspecter";
        this.activationPriority = 1.0;
        this.radius = 12.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        this.detectsWater = false;
        super.disableAllPhysics();
        super.setAffectS(31, 99999.0);
    }

    public function setTip(s: String): en.inter.Examinable {
        this.tipLabel = s;
        return this;
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        if (Std.is(by, en.Hero)) {
            this.onActivate((cast by : en.Hero), false);
        }
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "magnifier", var3);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.icon = hSprite;
        this._level.scroller.addChildAt(this.icon, Const.DP_CTX_UI);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: HSprite = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get(this.tipLabel, null), null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var icon2: HSprite = this.icon;
        icon2.posChanged = true;
        icon2.x = (this.cx + this.xr) * 24.0;
        icon2.posChanged = true;
        icon2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.icon.set_visible(this.visible && !this._level.game.hasCinematic());
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero.focused != null && this == gameHero.focused && !this.cd.fastCheck.exists(811597824) && !this.cd.fastCheck.exists(813694976)) {
            var icon3: HSprite = this.icon;
            var alpha2: Float = icon3.alpha;
            var var52: Float = (1.0 - this.icon.alpha) * 0.5;
            icon3.alpha = alpha2 + var52;
        } else {
            var icon4: HSprite = this.icon;
            var alpha3: Float = icon4.alpha;
            var var61: Float = (0.0 - this.icon.alpha) * 0.3;
            icon4.alpha = alpha3 + var61;
        }
        if (ui.Console.ME.flags.exists("lightTip")) {
            this.icon.alpha = 0.0;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var19: Bool;
        if (super.canBeActivated(by) && this.visible) {
            if (by._level != null) {
                var var4: LevelMap = (by._level == null ? null : by._level.map);
                if (var4 != null) {
                    var var71: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var var73: Int;
                    var73 = by.cy + 1;
                    var var97: LevelMap;
                    var var99: Int;
                    var var100: Int;
                    if ((var71.hasColl(byCx, var73)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var97 = null;
                            } else {
                                var97 = by._level.map;
                            }
                            var99 = by.cx;
                            var100 = by.cy;
                            var19 = var99 >= 0 && var99 < var97.wid && var100 >= 0 && var100 < var97.hei && var97.collisions[var99 + var100 * var97.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    var19 = false;
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        var var30: Bool;
        if (var19 && !this.cd.fastCheck.exists(811597824)) {
            var var117: Bool = false;
            var var25: Null<Int> = null;
            var var26: Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var var120: LevelMap = (by._level == null ? null : by._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var30 = var120.hasColl(cx2, cy2);
            } else {
                var30 = false;
            }
        if (var30) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            }
            return true;
        }
        var var161: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var var172: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var var181: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var192: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (var25 != null) {
            var var193: Int = var161;
            var var194: Int = var172;
            var var195: Int = var181;
            var var38: Int = var192;
            var var197: LevelMap = (by._level == null ? null : by._level.map);
            var var230: LevelMap;
            var var43: Bool;
            if (!(var161 >= 0 && var161 < var197.wid && var172 >= 0 && var172 < var197.hei) || var197.hasColl(var161, var172) && var197.collisions[var161 + var172 * var197.wid] & 4 == 0) {
                if (var117) {
                    if (by._level == null) {
                        var230 = null;
                    } else {
                        var230 = by._level.map;
                    }
                    if (var161 >= 0 && var161 < var230.wid && var172 >= 0 && var172 < var230.hei) {
                        if (var230.collisions[var161 + var172 * var230.wid] & 8 != 0) {
                            if (var230.hasColl(var161, var172 + 1)) {
                                var rtIndex = var172 - 1;
                                var43 = var161 >= 0 && var161 < var230.wid && rtIndex >= 0 && rtIndex < var230.hei && var230.collisions[var161 + (rtIndex) * var230.wid] & 512 != 0;
                            } else {
                                var43 = true;
                            }
                        } else {
                            var43 = false;
                        }
                    } else {
                        var43 = false;
                    }
                } else {
                    var43 = false;
                }
            } else {
                var43 = true;
            }
            var var46: Bool;
            if (!var43) {
                var var284: LevelMap = (by._level == null ? null : by._level.map);
                var var286: Int;
                var286 = cast(var25, Int);
                var var289: Int;
                var289 = var161 + var172 * var284.wid;
                if (var289 >= var284.fastSpots.length) {
                    var46 = false;
                } else {
                    var var47: SpotFlags;
                    var47 = var284.fastSpots[var289];
                    if (var47 != null && (var286 > 31 ? var47.high : var47.low) & 1 << var286 != 0) { var46 = true; } else { var46 = false; }
                }
            } else {
                var46 = true;
            }
            var var410: Bool;
            if (var46) {
                var var300: LevelMap = (by._level == null ? null : by._level.map);
                var var21: LevelMap;
                var var49: Bool;
                if (!(var181 >= 0 && var181 < var300.wid && var192 >= 0 && var192 < var300.hei) || var300.hasColl(var181, var192) && var300.collisions[var181 + var192 * var300.wid] & 4 == 0) {
                    if (var117) {
                        if (by._level == null) {
                            var21 = null;
                        } else {
                            var21 = by._level.map;
                        }
                        if (var181 >= 0 && var181 < var21.wid && var192 >= 0 && var192 < var21.hei) {
                            if (var21.collisions[var181 + var192 * var21.wid] & 8 != 0) {
                                if (var21.hasColl(var181, var192 + 1)) {
                                    var rtIndex = var192 - 1;
                                    var49 = var181 >= 0 && var181 < var21.wid && rtIndex >= 0 && rtIndex < var21.hei && var21.collisions[var181 + (rtIndex) * var21.wid] & 512 != 0;
                                } else {
                                    var49 = true;
                                }
                            } else {
                                var49 = false;
                            }
                        } else {
                            var49 = false;
                        }
                    } else {
                        var49 = false;
                    }
                } else {
                    var49 = true;
                }
                var var50: Bool;
                if (!var49) {
                    var var391: LevelMap = (by._level == null ? null : by._level.map);
                    var var393: Int;
                    var393 = cast(var25, Int);
                    var var396: Int;
                    var396 = var181 + var192 * var391.wid;
                    if (var396 >= var391.fastSpots.length) {
                        var50 = false;
                    } else {
                        var var401: SpotFlags;
                        var401 = var391.fastSpots[var396];
                        if (var401 != null && (var393 > 31 ? var401.high : var401.low) & 1 << var393 != 0) { var50 = true; } else { var50 = false; }
                    }
                } else {
                    var50 = true;
                }
                var410 = !var50;
            } else {
                var410 = true;
            }
            if (var410) {
                return false;
            }
            var var413: Int = var192 - var172;
            var var414: Int = var181 - var161;
            var var416: Int = (var413 < 0 ? -var413 : var413);
            var var418: Int = (var414 < 0 ? -var414 : var414);
            var var419: Bool = var416 > var418;
            if (var419) {
                var193 = var172;
                var194 = var161;
                var195 = var192;
                var38 = var181;
            }
            if (var195 < var193) {
                var var420: Int;
                var420 = var193;
                var193 = var195;
                var195 = var420;
                var var421: Int;
                var421 = var194;
                var194 = var38;
                var38 = var421;
            }
            var var422: Int = var195 - var193;
            var var423: Int = var38 - var194;
            var var425T: Int = (var423 < 0 ? -var423 : var423);
            var var425: Int = Math.floor(var425T);
            var var429: Int = Math.floor(var422 / 2.0);
            var var54: Int = var194;
            var var55: Int = (var194 < var38 ? 1 : -1);
            var var430: Bool = true;
            if (var419) {
                var var57: Int;
                for (var431 in var193...(var195 + 1)) {
                    var var433: LevelMap = (var26._level == null ? null : var26._level.map);
                    var var466: LevelMap;
                    var var63: Bool;
                    if (!(var54 >= 0 && var54 < var433.wid && var431 >= 0 && var431 < var433.hei) || (var54 >= 0 && var54 < var433.wid && var431 >= 0 && var431 < var433.hei ? var433.collisions[var54 + var431 * var433.wid] & 1 != 0 : true) && var433.collisions[var54 + var431 * var433.wid] & 4 == 0) {
                        if (var117) {
                            if (var26._level == null) {
                                var466 = null;
                            } else {
                                var466 = var26._level.map;
                            }
                            if (var54 >= 0 && var54 < var466.wid && var431 >= 0 && var431 < var466.hei) {
                                if (var466.collisions[var54 + var431 * var466.wid] & 8 != 0) {
                                    if (var466.hasColl(var54, var431 + 1)) {
                                        var rtIndex = var431 - 1;
                                        var63 = var54 >= 0 && var54 < var466.wid && rtIndex >= 0 && rtIndex < var466.hei && var466.collisions[var54 + (rtIndex) * var466.wid] & 512 != 0;
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    var63 = false;
                                }
                            } else {
                                var63 = false;
                            }
                        } else {
                            var63 = false;
                        }
                    } else {
                        var63 = true;
                    }
                    var var65: Bool;
                    if (!var63) {
                        var var520: LevelMap = (var26._level == null ? null : var26._level.map);
                        var var522: Int;
                        var522 = cast(var25, Int);
                        var wid4: Int;
                        var var525: Int;
                        var525 = var54 + var431 * var520.wid;
                        if (var525 >= var520.fastSpots.length) {
                            var65 = false;
                        } else {
                            var var530: SpotFlags;
                            var530 = var520.fastSpots[var525];
                            if (var530 != null && (var522 > 31 ? var530.high : var530.low) & 1 << var522 != 0) { var65 = true; } else { var65 = false; }
                        }
                    } else {
                        var65 = true;
                    }
                    if (!var65) {
                        var430 = false;
                        break;
                    }
                    var var540: Int;
                    var540 = var429 - var425;
                    var429 = var540;
                    if (var540 < 0) {
                        var54 += var55;
                        var429 += var422;
                    }
                }
            } else {
                var var546: Int;
                for (var547 in var193...(var195 + 1)) {
                    var var549: LevelMap = (var26._level == null ? null : var26._level.map);
                    var var585: LevelMap;
                    var var640: Bool;
                    if (!(var547 >= 0 && var547 < var549.wid && var54 >= 0 && var54 < var549.hei) || (var547 >= 0 && var547 < var549.wid && var54 >= 0 && var54 < var549.hei ? var549.collisions[var547 + var54 * var549.wid] & 1 != 0 : true) && var549.collisions[var547 + var54 * var549.wid] & 4 == 0) {
                        if (var117) {
                            if (var26._level == null) {
                                var585 = null;
                            } else {
                                var585 = var26._level.map;
                            }
                            if (var547 >= 0 && var547 < var585.wid && var54 >= 0 && var54 < var585.hei) {
                                if (var585.collisions[var547 + var54 * var585.wid] & 8 != 0) {
                                    if (var585.hasColl(var547, var54 + 1)) {
                                        var rtIndex = var54 - 1;
                                        var640 = var547 >= 0 && var547 < var585.wid && rtIndex >= 0 && rtIndex < var585.hei && var585.collisions[var547 + (rtIndex) * var585.wid] & 512 != 0;
                                    } else {
                                        var640 = true;
                                    }
                                } else {
                                    var640 = false;
                                }
                            } else {
                                var640 = false;
                            }
                        } else {
                            var640 = false;
                        }
                    } else {
                        var640 = true;
                    }
                    var var650: Bool;
                    if (!var640) {
                        var var642: LevelMap = (var26._level == null ? null : var26._level.map);
                        var var644: Int;
                        var644 = cast(var25, Int);
                        var wid7: Int;
                        var var647: Int;
                        var647 = var547 + var54 * var642.wid;
                        if (var647 >= var642.fastSpots.length) {
                            var650 = false;
                        } else {
                            var var653: SpotFlags;
                            var653 = var642.fastSpots[var647];
                            if (var653 != null && (var644 > 31 ? var653.high : var653.low) & 1 << var644 != 0) { var650 = true; } else { var650 = false; }
                        }
                    } else {
                        var650 = true;
                    }
                    if (!var650) {
                        var430 = false;
                        break;
                    }
                    var var663: Int;
                    var663 = var429 - var425;
                    var429 = var663;
                    if (var663 < 0) {
                        var54 += var55;
                        var429 += var422;
                    }
                }
            }
            return var430;
        }
        var var667: Int = var161;
        var var668: Int = var172;
        var var669: Int = var181;
        var var670: Int = var192;
        var var66: ((Int, Int) -> Bool) = (var117 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
        var var675: Int;
        var var677: Int;
        if (!(var66(var161, var172) && var66(var181, var192))) {
            return false;
        } else {
            var var674: Int = var192 - var172;
            var675 = var181 - var161;
            var677 = (var674 < 0 ? -var674 : var674);
        }
        var var679: Int = (var675 < 0 ? -var675 : var675);
        var var680: Bool = var677 > var679;
        if (var680) {
            var667 = var172;
            var668 = var161;
            var669 = var192;
            var670 = var181;
        }
        if (var669 < var667) {
            var var681: Int = var667;
            var667 = var669;
            var669 = var681;
            var var682: Int = var668;
            var668 = var670;
            var670 = var682;
        }
        var var683: Int = var669 - var667;
        var var684: Int = var670 - var668;
        var var688T: Int = (var684 < 0 ? -var684 : var684);
        var var688: Int = Math.floor(var688T);
        var var692: Int = Math.floor(var683 / 2.0);
        var var693: Int = var668;
        var var694: Int = (var668 < var670 ? 1 : -1);
        var var695: Bool = true;
        if (var680) {
            for (var699 in var667...(var669 + 1)) {
                if (!var66(var693, var699)) {
                    var695 = false;
                    break;
                }
                var var702: Int;
                var702 = var692 - var688;
                var692 = var702;
                if (var702 < 0) {
                    var693 += var694;
                    var692 += var683;
                }
            }
        } else {
            for (var709 in var667...(var669 + 1)) {
                if (!var66(var709, var693)) {
                    var695 = false;
                    break;
                }
                var var712: Int;
                var712 = var692 - var688;
                var692 = var712;
                if (var712 < 0) {
                    var693 += var694;
                    var692 += var683;
                }
            }
        }
        return var695;
        }
        return false;
    }

    public function closeAllTexts(): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 6498) : Array<en.inter.Examinable>)) {
            e.closeSay();
        }
    }

    public override function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        super.say(str, bgCol, offsetX, offsetY);
        this.lastSay.offset(0.0, -25.0);
    }

    public function narrate(by: Entity, str: String, c: Null<Int>): Void {
        this.closeAllTexts();
        this.lastSay = new Saying(by, str, c, null, null, null, null);
        this.lastSay.offset(0.0, -25.0);
    }

    public function enableAutoUse(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(811597824, 99999.0 * this.cd.baseFps, false);
    }

    public function hideToolTip(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(813694976, 99999.0 * this.cd.baseFps, false);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.cd._hasSetF(641728512, this.cd.baseFps, false)) {
            return;
        }
        if (Main.GAME_VERSION < 8) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.triggerability = Triggerability.Never;
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(811597824);
        var cd4: tool.Cooldown = this.cd;
        cd4._unsetK(813694976);
        if (this.loreMan != null) {
            this.loreMan.onExaminableActivation(this.customId, this, by);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(811597824)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var74: pr.Level;
                var74 = this._level;
                var var23: Bool;
                if (!this._level.game.hasCinematic()) {
                    var var15: Float;
                    if (e == null) {
                        var15 = 99999.0;
                    } else {
                        var var76: Float;
                        if (e == null) {
                            var76 = 99999.0;
                        } else {
                            var cx3: Int;
                            cx3 = this.cx;
                            var cx2: Float;
                            cx2 = this.cx;
                            var xr2: Float;
                            xr2 = this.xr;
                            var var79: Float;
                            var79 = cx2 + this.xr;
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var83: Float;
                            var83 = var79 - (eCx2 + e.xr);
                            var cy2: Int;
                            cy2 = this.cy;
                            var cy3: Float;
                            cy3 = this.cy;
                            var yr2: Float;
                            yr2 = this.yr;
                            var var87: Float;
                            var87 = cy3 + this.yr;
                            var hei2: Float;
                            hei2 = this.hei;
                            var var89: Float;
                            var89 = var87 - 0.020833333333333332 * this.hei;
                            var eCy: Int;
                            eCy = e.cy;
                            var eCy2: Float;
                            eCy2 = e.cy;
                            var eYr: Float;
                            eYr = e.yr;
                            var var93: Float;
                            var93 = eCy2 + e.yr;
                            var eHei: Float;
                            eHei = e.hei;
                            var var96: Float;
                            var96 = var89 - (var93 - 0.020833333333333332 * e.hei);
                            var76 = var83 * var83 + var96 * var96;
                        }
                        var15 = Math.sqrt(var76);
                    }
                    var23 = var15 <= 2.0;
                } else {
                    var23 = false;
                }
                var var131: Bool;
                if (var23) {
                    var var30: Bool;
                    var tr0Var165: LevelMap;
                    var tr0Var27: LevelMap;
                    var tr0Var251: LevelMap;
                    var tr0Var267: LevelMap;
                    var tr0Var40: LevelMap;
                    var tr0Var358: LevelMap;
                    var tr0Var390: Int;
                    var tr0Var651: Int;
                    var tr0RtFlag0:Bool = false;
                    var tr0RtLimit0:Null<Int> = null;
                    var tr0RtOwner0:Entity = this;
                    var tr0Var24: Bool;
                    if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                        var tr0Var22: LevelMap = (this._level == null ? null : this._level.map);
                        var tr0HCx: Int = e.cx;
                        var tr0HCy: Int = e.cy;
                        tr0Var24 = tr0Var22.hasColl(tr0HCx, tr0HCy);
                    } else {
                        tr0Var24 = false;
                    }
                    if (tr0Var24) {
                        var131 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var tr0Var132: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var tr0Var140: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var tr0Var149: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                        var tr0Var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                        if (tr0RtLimit0 != null) {
                            var tr0Var163: Int = tr0Var132;
                            var tr0Var34: Int = tr0Var140;
                            var tr0Var35: Int = tr0Var149;
                            var tr0Var36: Int = tr0Var162;
                            if ((this : Entity)._level == null) {
                                tr0Var165 = null;
                            } else {
                                tr0Var165 = (this : Entity)._level.map;
                            }
                            var tr0Var42: Bool;
                            if (!(tr0Var132 >= 0 && tr0Var132 < tr0Var165.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var165.hei) || tr0Var165.hasColl(tr0Var132, tr0Var140) && tr0Var165.collisions[tr0Var132 + tr0Var140 * tr0Var165.wid] & 4 == 0) {
                                if (tr0RtFlag0) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var27 = null;
                                    } else {
                                        tr0Var27 = (this : Entity)._level.map;
                                    }
                                    if (tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0Var140 >= 0 && tr0Var140 < tr0Var27.hei) {
                                        if (tr0Var27.collisions[tr0Var132 + tr0Var140 * tr0Var27.wid] & 8 != 0) {
                                            if (tr0Var27.hasColl(tr0Var132, tr0Var140 + 1)) {
                                                var tr0RtIndex = tr0Var140 - 1;
                                                tr0Var42 = tr0Var132 >= 0 && tr0Var132 < tr0Var27.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var27.hei && tr0Var27.collisions[tr0Var132 + (tr0RtIndex) * tr0Var27.wid] & 512 != 0;
                                            } else {
                                                tr0Var42 = true;
                                            }
                                        } else {
                                            tr0Var42 = false;
                                        }
                                    } else {
                                        tr0Var42 = false;
                                    }
                                } else {
                                    tr0Var42 = false;
                                }
                            } else {
                                tr0Var42 = true;
                            }
                            var tr0Var45: Bool;
                            if (!tr0Var42) {
                                if ((this : Entity)._level == null) {
                                    tr0Var251 = null;
                                } else {
                                    tr0Var251 = (this : Entity)._level.map;
                                }
                                var tr0Var253: Int = cast(tr0RtLimit0, Int);
                                var tr0Var256: Int = tr0Var132 + tr0Var140 * tr0Var251.wid;
                                if (tr0Var256 >= tr0Var251.fastSpots.length) {
                                    tr0Var45 = false;
                                } else {
                                    var tr0Var46: SpotFlags = tr0Var251.fastSpots[tr0Var256];
                                    if (tr0Var46 != null && (tr0Var253 > 31 ? tr0Var46.high : tr0Var46.low) & 1 << tr0Var253 != 0) { tr0Var45 = true; } else { tr0Var45 = false; }
                                }
                            } else {
                                tr0Var45 = true;
                            }
                            var tr0Var377: Bool;
                            if (tr0Var45) {
                                if ((this : Entity)._level == null) {
                                    tr0Var267 = null;
                                } else {
                                    tr0Var267 = (this : Entity)._level.map;
                                }
                                var tr0Var49: Bool;
                                if (!(tr0Var149 >= 0 && tr0Var149 < tr0Var267.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var267.hei) || tr0Var267.hasColl(tr0Var149, tr0Var162) && tr0Var267.collisions[tr0Var149 + tr0Var162 * tr0Var267.wid] & 4 == 0) {
                                    if (tr0RtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0Var40 = null;
                                        } else {
                                            tr0Var40 = (this : Entity)._level.map;
                                        }
                                        if (tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0Var162 >= 0 && tr0Var162 < tr0Var40.hei) {
                                            if (tr0Var40.collisions[tr0Var149 + tr0Var162 * tr0Var40.wid] & 8 != 0) {
                                                if (tr0Var40.hasColl(tr0Var149, tr0Var162 + 1)) {
                                                    var tr0RtIndex = tr0Var162 - 1;
                                                    tr0Var49 = tr0Var149 >= 0 && tr0Var149 < tr0Var40.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var40.hei && tr0Var40.collisions[tr0Var149 + (tr0RtIndex) * tr0Var40.wid] & 512 != 0;
                                                } else {
                                                    tr0Var49 = true;
                                                }
                                            } else {
                                                tr0Var49 = false;
                                            }
                                        } else {
                                            tr0Var49 = false;
                                        }
                                    } else {
                                        tr0Var49 = false;
                                    }
                                } else {
                                    tr0Var49 = true;
                                }
                                var tr0Var50: Bool;
                                if (!tr0Var49) {
                                    if ((this : Entity)._level == null) {
                                        tr0Var358 = null;
                                    } else {
                                        tr0Var358 = (this : Entity)._level.map;
                                    }
                                    var tr0Var360: Int = cast(tr0RtLimit0, Int);
                                    var tr0Var363: Int = tr0Var149 + tr0Var162 * tr0Var358.wid;
                                    if (tr0Var363 >= tr0Var358.fastSpots.length) {
                                        tr0Var50 = false;
                                    } else {
                                        var tr0Var368: SpotFlags = tr0Var358.fastSpots[tr0Var363];
                                        if (tr0Var368 != null && (tr0Var360 > 31 ? tr0Var368.high : tr0Var368.low) & 1 << tr0Var360 != 0) { tr0Var50 = true; } else { tr0Var50 = false; }
                                    }
                                } else {
                                    tr0Var50 = true;
                                }
                                tr0Var377 = !tr0Var50;
                            } else {
                                tr0Var377 = true;
                            }
                            if (tr0Var377) {
                                var131 = false;
                            } else {
                                var tr0Var380: Int = tr0Var162 - tr0Var140;
                                var tr0Var381: Int = tr0Var149 - tr0Var132;
                                var tr0Var383: Int = (tr0Var380 < 0 ? -tr0Var380 : tr0Var380);
                                var tr0Var385: Int = (tr0Var381 < 0 ? -tr0Var381 : tr0Var381);
                                var tr0Var386: Bool = tr0Var383 > tr0Var385;
                                if (tr0Var386) {
                                    tr0Var163 = tr0Var140;
                                    tr0Var34 = tr0Var132;
                                    tr0Var35 = tr0Var162;
                                    tr0Var36 = tr0Var149;
                                }
                                if (tr0Var35 < tr0Var163) {
                                    var tr0Var387: Int = tr0Var163;
                                    tr0Var163 = tr0Var35;
                                    tr0Var35 = tr0Var387;
                                    var tr0Var388: Int = tr0Var34;
                                    tr0Var34 = tr0Var36;
                                    tr0Var36 = tr0Var388;
                                }
                                var tr0Var389: Int = tr0Var35 - tr0Var163;
                                var tr0Var390: Int = tr0Var36 - tr0Var34;
                                var tr0Var392T: Int = (tr0Var390 < 0 ? -tr0Var390 : tr0Var390);
                                var tr0Var392: Int = Math.floor(tr0Var392T);
                                var tr0Var396: Int = Math.floor(tr0Var389 / 2.0);
                                var tr0Var54: Int = tr0Var34;
                                var tr0Var55: Int = (tr0Var34 < tr0Var36 ? 1 : -1);
                                var tr0Var397: Bool = true;
                                if (tr0Var386) {
                                    for (tr0Var398 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var400: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var63: Bool;
                                        if (!(tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei) || (tr0Var54 >= 0 && tr0Var54 < tr0Var400.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var400.hei ? tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 1 != 0 : true) && tr0Var400.collisions[tr0Var54 + tr0Var398 * tr0Var400.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var433: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0Var398 >= 0 && tr0Var398 < tr0Var433.hei) {
                                                    if (tr0Var433.collisions[tr0Var54 + tr0Var398 * tr0Var433.wid] & 8 != 0) {
                                                        if (tr0Var433.hasColl(tr0Var54, tr0Var398 + 1)) {
                                                            var tr0RtIndex = tr0Var398 - 1;
                                                            tr0Var63 = tr0Var54 >= 0 && tr0Var54 < tr0Var433.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var433.hei && tr0Var433.collisions[tr0Var54 + (tr0RtIndex) * tr0Var433.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var63 = true;
                                                        }
                                                    } else {
                                                        tr0Var63 = false;
                                                    }
                                                } else {
                                                    tr0Var63 = false;
                                                }
                                            } else {
                                                tr0Var63 = false;
                                            }
                                        } else {
                                            tr0Var63 = true;
                                        }
                                        var tr0Var65: Bool;
                                        if (!tr0Var63) {
                                            var tr0Var487: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var489: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var492: Int = tr0Var54 + tr0Var398 * tr0Var487.wid;
                                            if (tr0Var492 >= tr0Var487.fastSpots.length) {
                                                tr0Var65 = false;
                                            } else {
                                                var tr0Var497: SpotFlags = tr0Var487.fastSpots[tr0Var492];
                                                if (tr0Var497 != null && (tr0Var489 > 31 ? tr0Var497.high : tr0Var497.low) & 1 << tr0Var489 != 0) { tr0Var65 = true; } else { tr0Var65 = false; }
                                            }
                                        } else {
                                            tr0Var65 = true;
                                        }
                                        if (!tr0Var65) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                } else {
                                    for (tr0Var514 in tr0Var163...(tr0Var35 + 1)) {
                                        var tr0Var516: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                        var tr0Var607: Bool;
                                        if (!(tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei) || (tr0Var514 >= 0 && tr0Var514 < tr0Var516.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var516.hei ? tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 1 != 0 : true) && tr0Var516.collisions[tr0Var514 + tr0Var54 * tr0Var516.wid] & 4 == 0) {
                                            if (tr0RtFlag0) {
                                                var tr0Var552: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                                if (tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0Var54 >= 0 && tr0Var54 < tr0Var552.hei) {
                                                    if (tr0Var552.collisions[tr0Var514 + tr0Var54 * tr0Var552.wid] & 8 != 0) {
                                                        if (tr0Var552.hasColl(tr0Var514, tr0Var54 + 1)) {
                                                            var tr0RtIndex = tr0Var54 - 1;
                                                            tr0Var607 = tr0Var514 >= 0 && tr0Var514 < tr0Var552.wid && tr0RtIndex >= 0 && tr0RtIndex < tr0Var552.hei && tr0Var552.collisions[tr0Var514 + (tr0RtIndex) * tr0Var552.wid] & 512 != 0;
                                                        } else {
                                                            tr0Var607 = true;
                                                        }
                                                    } else {
                                                        tr0Var607 = false;
                                                    }
                                                } else {
                                                    tr0Var607 = false;
                                                }
                                            } else {
                                                tr0Var607 = false;
                                            }
                                        } else {
                                            tr0Var607 = true;
                                        }
                                        var tr0Var617: Bool;
                                        if (!tr0Var607) {
                                            var tr0Var609: LevelMap = (tr0RtOwner0._level == null ? null : tr0RtOwner0._level.map);
                                            var tr0Var611: Int = cast(tr0RtLimit0, Int);
                                            var tr0Var614: Int = tr0Var514 + tr0Var54 * tr0Var609.wid;
                                            if (tr0Var614 >= tr0Var609.fastSpots.length) {
                                                tr0Var617 = false;
                                            } else {
                                                var tr0Var620: SpotFlags = tr0Var609.fastSpots[tr0Var614];
                                                if (tr0Var620 != null && (tr0Var611 > 31 ? tr0Var620.high : tr0Var620.low) & 1 << tr0Var611 != 0) { tr0Var617 = true; } else { tr0Var617 = false; }
                                            }
                                        } else {
                                            tr0Var617 = true;
                                        }
                                        if (!tr0Var617) {
                                            tr0Var397 = false;
                                            break;
                                        }
                                        tr0Var396 -= tr0Var392;
                                        if (tr0Var396 < 0) {
                                            tr0Var54 += tr0Var55;
                                            tr0Var396 += tr0Var389;
                                        }
                                    }
                                }
                                var131 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                var131 = false;
                            } else {
                                var tr0Var641: Int = tr0Var162 - tr0Var140;
                                var tr0Var642: Int = tr0Var149 - tr0Var132;
                                var tr0Var644: Int = (tr0Var641 < 0 ? -tr0Var641 : tr0Var641);
                                var tr0Var646: Int = (tr0Var642 < 0 ? -tr0Var642 : tr0Var642);
                                var tr0Var647: Bool = tr0Var644 > tr0Var646;
                                if (tr0Var647) {
                                    tr0Var634 = tr0Var140;
                                    tr0Var635 = tr0Var132;
                                    tr0Var636 = tr0Var162;
                                    tr0Var637 = tr0Var149;
                                }
                                if (tr0Var636 < tr0Var634) {
                                    var tr0Var648: Int = tr0Var634;
                                    tr0Var634 = tr0Var636;
                                    tr0Var636 = tr0Var648;
                                    var tr0Var649: Int = tr0Var635;
                                    tr0Var635 = tr0Var637;
                                    tr0Var637 = tr0Var649;
                                }
                                var tr0Var650: Int = tr0Var636 - tr0Var634;
                                var tr0Var651: Int = tr0Var637 - tr0Var635;
                                var tr0Var655T: Int = (tr0Var651 < 0 ? -tr0Var651 : tr0Var651);
                                var tr0Var655: Int = Math.floor(tr0Var655T);
                                var tr0Var659: Int = Math.floor(tr0Var650 / 2.0);
                                var tr0Var660: Int = tr0Var635;
                                var tr0Var661: Int = (tr0Var635 < tr0Var637 ? 1 : -1);
                                var tr0Var662: Bool = true;
                                if (tr0Var647) {
                                    for (tr0Var666 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var660, tr0Var666)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                } else {
                                    for (tr0Var676 in tr0Var634...(tr0Var636 + 1)) {
                                        if (!tr0Var66(tr0Var676, tr0Var660)) {
                                            tr0Var662 = false;
                                            break;
                                        }
                                        tr0Var659 -= tr0Var655;
                                        if (tr0Var659 < 0) {
                                            tr0Var660 += tr0Var661;
                                            tr0Var659 += tr0Var650;
                                        }
                                    }
                                }
                                var131 = tr0Var662;
                            }
                        }
                    }
                } else {
                    var131 = false;
                }
                if (var131) {
                    this.onActivate(e, false);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Examinable.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Examinable.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var customId2: String = this.customId;
        if (customId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(customId2, null);
            var var20: Int = ofString2.length + 1;
            if (var20 >= 0 && var20 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var tipLabel2: String = this.tipLabel;
        if (tipLabel2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString3: haxe.io.Bytes = haxe.io.Bytes.ofString(tipLabel2, null);
            var var68: Int = ofString3.length + 1;
            if (var68 >= 0 && var68 < 128) {
                var out7: haxe.io.BytesBuffer;
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out7.b);
                var pos6: Int;
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var68;
            } else {
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                var b7: hl.Bytes;
                b7 = (@:privateAccess out8.b);
                var pos7: Int;
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var68);
                @:privateAccess out9.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
        }
        __ctx.addKnownRef(this.loreMan);
        var examineFrom2: Int = this.examineFrom;
        if (examineFrom2 >= 0 && examineFrom2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = examineFrom2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), examineFrom2);
            @:privateAccess out12.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("customId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("tipLabel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("loreMan");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("level.LoreManager"));
        schema.fieldsNames.push("examineFrom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Examinable.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var19: Int = __ctx.input.get(__ctx.inPos++);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: String;
        if (var19 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var19 - 1, null);
            __ctx.inPos += var19 - 1;
        }
        this.customId = var8;
        var var36: Int = __ctx.input.get(__ctx.inPos++);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var10: String;
        if (var36 == 0) {
            var10 = null;
        } else {
            var10 = __ctx.input.getString(__ctx.inPos, var36 - 1, null);
            __ctx.inPos += var36 - 1;
        }
        this.tipLabel = var10;
        this.loreMan = (cast __ctx.getRef(LoreManager, LoreManager.__clid) : LoreManager);
        var v0: Int = __ctx.input.get(__ctx.inPos++);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.examineFrom = v0;
    }
}
