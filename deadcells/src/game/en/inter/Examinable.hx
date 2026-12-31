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

    @:s public var customId: String;
    @:s public var tipLabel: String;
    @:s public var loreMan: LoreManager;
    @:s public var examineFrom: Int;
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
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "magnifier", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.icon = hSprite;
        this._level.scroller.addChildAt(this.icon, Const.DP_CTX_UI);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon: HSprite = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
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
        icon2.x = (this.cx + this.xr) * 24.0;
        icon2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this.icon.set_visible(this.visible && !this._level.game.hasCinematic());
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero.focused != null && this == gameHero.focused && !this.cd.has("autoUse") && !this.cd.has("noTip")) {
            var icon3: HSprite = this.icon;
            var alpha2: Float = icon3.alpha;
            var value: Float = (1.0 - this.icon.alpha) * 0.5;
            icon3.alpha = alpha2 + value;
        } else {
            var icon4: HSprite = this.icon;
            var alpha3: Float = icon4.alpha;
            var value2: Float = (0.0 - this.icon.alpha) * 0.3;
            icon4.alpha = alpha3 + value2;
        }
        if (ui.Console.ME.flags.exists("lightTip")) {
            this.icon.alpha = 0.0;
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by) && this.visible) {
            if (by._level != null) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var belowByCy: Int;
                    belowByCy = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, belowByCy)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = by._level.map;
                            }
                            cx = by.cx;
                            cy = by.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var hasColl: Bool;
        if (flag && !this.cd.has("autoUse")) {
            var flag2: Bool = false;
            var n2: Null<Int> = null;
            var by2: Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap4: LevelMap = (by._level == null ? null : by._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap4.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            }
            return true;
        }
        var byCx: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var byCenterCy: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (n2 != null) {
            var n7: Int = byCx;
            var n8: Int = byCenterCy;
            var n9: Int = cx;
            var n10: Int = centerCy;
            var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
            var levelMap6: LevelMap;
            var flag3: Bool;
            if (!(byCx >= 0 && byCx < levelMap5.wid && byCenterCy >= 0 && byCenterCy < levelMap5.hei) || levelMap5.hasColl(byCx, byCenterCy) && levelMap5.collisions[byCx + byCenterCy * levelMap5.wid] & 4 == 0) {
                if (flag2) {
                    if (by._level == null) {
                        levelMap6 = null;
                    } else {
                        levelMap6 = by._level.map;
                    }
                    if (byCx >= 0 && byCx < levelMap6.wid && byCenterCy >= 0 && byCenterCy < levelMap6.hei) {
                        if (levelMap6.collisions[byCx + byCenterCy * levelMap6.wid] & 8 != 0) {
                            if (levelMap6.hasColl(byCx, byCenterCy + 1)) {
                                var rtIndex = byCenterCy - 1;
                                flag3 = byCx >= 0 && byCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[byCx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                var levelMap7: LevelMap = (by._level == null ? null : by._level.map);
                var n11: Int;
                n11 = cast(n2, Int);
                var cellIdx: Int;
                cellIdx = byCx + byCenterCy * levelMap7.wid;
                if (cellIdx >= levelMap7.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap7.fastSpots[cellIdx];
                    if (fastSpot != null && (n11 > 31 ? fastSpot.high : fastSpot.low) & 1 << n11 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap8: LevelMap = (by._level == null ? null : by._level.map);
                var levelMap9: LevelMap;
                var flag6: Bool;
                if (!(cx >= 0 && cx < levelMap8.wid && centerCy >= 0 && centerCy < levelMap8.hei) || levelMap8.hasColl(cx, centerCy) && levelMap8.collisions[cx + centerCy * levelMap8.wid] & 4 == 0) {
                    if (flag2) {
                        if (by._level == null) {
                            levelMap9 = null;
                        } else {
                            levelMap9 = by._level.map;
                        }
                        if (cx >= 0 && cx < levelMap9.wid && centerCy >= 0 && centerCy < levelMap9.hei) {
                            if (levelMap9.collisions[cx + centerCy * levelMap9.wid] & 8 != 0) {
                                if (levelMap9.hasColl(cx, centerCy + 1)) {
                                    var rtIndex = centerCy - 1;
                                    flag6 = cx >= 0 && cx < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[cx + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                    var levelMap10: LevelMap = (by._level == null ? null : by._level.map);
                    var n13: Int;
                    n13 = cast(n2, Int);
                    var cellIdx: Int;
                    cellIdx = cx + centerCy * levelMap10.wid;
                    if (cellIdx >= levelMap10.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap10.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n13 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n13 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = true;
                }
                flag5 = !flag7;
            } else {
                flag5 = true;
            }
            if (flag5) {
                return false;
            }
            var diff: Int = centerCy - byCenterCy;
            var diff2: Int = cx - byCx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag8: Bool = absDiff > absDiff2;
            if (flag8) {
                n7 = byCenterCy;
                n8 = byCx;
                n9 = centerCy;
                n10 = cx;
            }
            if (n9 < n7) {
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
                var n20: Int;
                n20 = n8;
                n8 = n10;
                n10 = n20;
            }
            var diff3: Int = n9 - n7;
            var diff4: Int = n10 - n8;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n25: Int = Math.floor(diff3 / 2.0);
            var n26: Int = n8;
            var n27: Int = (n8 < n10 ? 1 : -1);
            var result: Bool = true;
            if (flag8) {
                var n28: Int;
                for (i in n7...(n9 + 1)) {
                    var levelMap11: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap12: LevelMap;
                    var flag9: Bool;
                    if (!(n26 >= 0 && n26 < levelMap11.wid && i >= 0 && i < levelMap11.hei) || (n26 >= 0 && n26 < levelMap11.wid && i >= 0 && i < levelMap11.hei ? levelMap11.collisions[n26 + i * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[n26 + i * levelMap11.wid] & 4 == 0) {
                        if (flag2) {
                            if (by2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = by2._level.map;
                            }
                            if (n26 >= 0 && n26 < levelMap12.wid && i >= 0 && i < levelMap12.hei) {
                                if (levelMap12.collisions[n26 + i * levelMap12.wid] & 8 != 0) {
                                    if (levelMap12.hasColl(n26, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag9 = n26 >= 0 && n26 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[n26 + (rtIndex) * levelMap12.wid] & 512 != 0;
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
                        var levelMap13: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n29: Int;
                        n29 = cast(n2, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n26 + i * levelMap13.wid;
                        if (cellIdx >= levelMap13.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap13.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n29 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n29 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n25 - absDiff4;
                    n25 = diff;
                    if (diff < 0) {
                        n26 += n27;
                        n25 += diff3;
                    }
                }
            } else {
                var n32: Int;
                for (i2 in n7...(n9 + 1)) {
                    var levelMap14: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap15: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap14.wid && n26 >= 0 && n26 < levelMap14.hei) || (i2 >= 0 && i2 < levelMap14.wid && n26 >= 0 && n26 < levelMap14.hei ? levelMap14.collisions[i2 + n26 * levelMap14.wid] & 1 != 0 : true) && levelMap14.collisions[i2 + n26 * levelMap14.wid] & 4 == 0) {
                        if (flag2) {
                            if (by2._level == null) {
                                levelMap15 = null;
                            } else {
                                levelMap15 = by2._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap15.wid && n26 >= 0 && n26 < levelMap15.hei) {
                                if (levelMap15.collisions[i2 + n26 * levelMap15.wid] & 8 != 0) {
                                    if (levelMap15.hasColl(i2, n26 + 1)) {
                                        var rtIndex = n26 - 1;
                                        flag11 = i2 >= 0 && i2 < levelMap15.wid && rtIndex >= 0 && rtIndex < levelMap15.hei && levelMap15.collisions[i2 + (rtIndex) * levelMap15.wid] & 512 != 0;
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
                        var levelMap16: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n33: Int;
                        n33 = cast(n2, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n26 * levelMap16.wid;
                        if (cellIdx >= levelMap16.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap16.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n33 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n33 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n25 - absDiff4;
                    n25 = diff;
                    if (diff < 0) {
                        n26 += n27;
                        n25 += diff3;
                    }
                }
            }
            return result;
        }
        var n36: Int = byCx;
        var n37: Int = byCenterCy;
        var n38: Int = cx;
        var n39: Int = centerCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(byCx, byCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
            return false;
        } else {
            var diff2: Int = centerCy - byCenterCy;
            diff = cx - byCx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag13: Bool = absDiff4 > absDiff;
        if (flag13) {
            n36 = byCenterCy;
            n37 = byCx;
            n38 = centerCy;
            n39 = cx;
        }
        if (n38 < n36) {
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
            var n45: Int = n37;
            n37 = n39;
            n39 = n45;
        }
        var diff2: Int = n38 - n36;
        var diff3: Int = n39 - n37;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n50: Int = Math.floor(diff2 / 2.0);
        var n51: Int = n37;
        var n52: Int = (n37 < n39 ? 1 : -1);
        var result2: Bool = true;
        if (flag13) {
            for (i3 in n36...(n38 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n50 - absDiff3;
                n50 = diff;
                if (diff < 0) {
                    n51 += n52;
                    n50 += diff2;
                }
            }
        } else {
            for (i4 in n36...(n38 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n50 - absDiff3;
                n50 = diff;
                if (diff < 0) {
                    n51 += n52;
                    n50 += diff2;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public function closeAllTexts(): Void {
        for (e in (cast this._level.entitiesByClass.get(6498) : Array<en.inter.Examinable>)) {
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
        cd2.setF("autoUse", 99999.0 * this.cd.baseFps, false);
    }

    public function hideToolTip(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("noTip", 99999.0 * this.cd.baseFps, false);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        if (this.cd.hasSetF("used", this.cd.baseFps, false)) {
            return;
        }
        if (Main.GAME_VERSION < 8) {
            throw 'Resource error #${Std.string(Main.GAME_VERSION)}${Std.string(Std.random(9999))}';
        }
        this.triggerability = Triggerability.Never;
        var cd3: tool.Cooldown = this.cd;
        cd3.unset("autoUse");
        var cd4: tool.Cooldown = this.cd;
        cd4.unset("noTip");
        if (this.loreMan != null) {
            this.loreMan.onExaminableActivation(this.customId, this, by);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("autoUse")) {
            for (e in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
                var level2: pr.Level;
                level2 = this._level;
                var flag: Bool;
                if (!this._level.game.hasCinematic()) {
                    var dist: Float;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var cx3: Int;
                            cx3 = this.cx;
                            var cx2: Float;
                            cx2 = this.cx;
                            var xr2: Float;
                            xr2 = this.xr;
                            var value3: Float;
                            value3 = cx2 + this.xr;
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var value4: Float;
                            value4 = value3 - (eCx2 + e.xr);
                            var cy2: Int;
                            cy2 = this.cy;
                            var cy3: Float;
                            cy3 = this.cy;
                            var yr2: Float;
                            yr2 = this.yr;
                            var value5: Float;
                            value5 = cy3 + this.yr;
                            var hei: Float;
                            hei = this.hei;
                            var value6: Float;
                            value6 = value5 - 0.020833333333333332 * this.hei;
                            var eCy: Int;
                            eCy = e.cy;
                            var eCy2: Float;
                            eCy2 = e.cy;
                            var eYr: Float;
                            eYr = e.yr;
                            var value7: Float;
                            value7 = eCy2 + e.yr;
                            var eHei: Float;
                            eHei = e.hei;
                            var value8: Float;
                            value8 = value6 - (value7 - 0.020833333333333332 * e.hei);
                            distSq = value4 * value4 + value8 * value8;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist <= 2.0;
                } else {
                    flag = false;
                }
                var tr0Var397_2: Bool;
                if (flag) {
                    var flag2: Bool;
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
                        tr0Var397_2 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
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
                                tr0Var397_2 = false;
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
                                tr0Var397_2 = tr0Var397;
                            }
                        } else {
                            var tr0Var634: Int = tr0Var132;
                            var tr0Var635: Int = tr0Var140;
                            var tr0Var636: Int = tr0Var149;
                            var tr0Var637: Int = tr0Var162;
                            var tr0Var66: ((Int, Int) -> Bool) = (tr0RtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(tr0Var66(tr0Var132, tr0Var140) && tr0Var66(tr0Var149, tr0Var162))) {
                                tr0Var397_2 = false;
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
                                tr0Var397_2 = tr0Var662;
                            }
                        }
                    }
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    this.onActivate(e, false);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Examinable.__eclids;
    }
}
