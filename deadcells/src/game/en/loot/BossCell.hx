// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown;
import ui.BossCell as Pkg_libs_Cooldown_BossCell;
import libs.Cooldown.CdInst;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class BossCell extends en.Loot {
    public static var __eclids: Array<Int> = [13790, 35645, 38538];

    @:s public var item: tool.InventItem;
    public var c: Pkg_libs_Cooldown_BossCell;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String) {
        super(lvl, x, y);
        this.item = tool.InventItem.fromItem(k, null);
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = true;
        this.tailColor = 16749082;
        this.magnetMaxDurationS = 1.0;
        this.activationPriority = 9.0;
        super.lockFor(0.8 + Math.random() * 0.3999999999999999);
        this.hei = 33.599999999999994;
        this.radius = 13.200000000000001;
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.needSightToMagnet = true;
        var gameHero: en.Hero = this._level.game.hero;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.dx = -dir * 0.2;
        this.dy = -0.4;
        super.lockFor(99999.0);
        this.frict = 0.9;
        this.isAlwaysUpdated = true;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, k: String): en.loot.BossCell {
        var e: en.loot.BossCell = new en.loot.BossCell(lvl, x, y, k);
        e.init();
        return e;
    }

    public override function onTouchGround(): Void {
        var dy2: Float = this.dy;
        this.dy = -(dy2 < 0.0 ? -dy2 : dy2) * 0.7;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(631242752, 99999.0 * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        this.c = new Pkg_libs_Cooldown_BossCell(this._level.game);
        this._level.scroller.addChildAt(this.c.root, Const.DP_FOREGROUND);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var hasColl: Bool;
        if (!this.magneting) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var by2: Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (by._level == null ? null : by._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            }
            return true;
        }
        var n2: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
        var n3: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
        var n4: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var n5: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = n2;
            var n7: Int = n3;
            var n8: Int = n4;
            var n9: Int = n5;
            var levelMap2: LevelMap = (by._level == null ? null : by._level.map);
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                if (flag) {
                    if (by._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = by._level.map;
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
                var levelMap4: LevelMap = (by._level == null ? null : by._level.map);
                var n10: Int;
                n10 = cast(n, Int);
                var n11: Int;
                n11 = n2 + n3 * levelMap4.wid;
                if (n11 >= levelMap4.fastSpots.length) {
                    flag3 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[n11];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag3 = true; } else { flag3 = false; }
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (flag3) {
                var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
                var levelMap6: LevelMap;
                var flag5: Bool;
                if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                    if (flag) {
                        if (by._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = by._level.map;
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
                    var levelMap7: LevelMap = (by._level == null ? null : by._level.map);
                    var n12: Int;
                    n12 = cast(n, Int);
                    var n13: Int;
                    n13 = n4 + n5 * levelMap7.wid;
                    if (n13 >= levelMap7.fastSpots.length) {
                        flag6 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[n13];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag6 = true; } else { flag6 = false; }
                    }
                } else {
                    flag6 = true;
                }
                flag4 = !flag6;
            } else {
                flag4 = true;
            }
            if (flag4) {
                return false;
            }
            var n14: Int = n5 - n3;
            var n15: Int = n4 - n2;
            var n16: Int = (n14 < 0 ? -n14 : n14);
            var n17: Int = (n15 < 0 ? -n15 : n15);
            var flag7: Bool = n16 > n17;
            if (flag7) {
                n6 = n3;
                n7 = n2;
                n8 = n5;
                n9 = n4;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var n20: Int = n8 - n6;
            var n21: Int = n9 - n7;
            var n22: Int = (n21 < 0 ? -n21 : n21);
            var n23: Int = Math.floor(n22);
            var n24: Int = Math.floor(n20 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag7) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap8: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap9: LevelMap;
                    var flag8: Bool;
                    if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                        if (flag) {
                            if (by2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = by2._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                    if (levelMap9.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag8 = n25 >= 0 && n25 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n25 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                    } else {
                                        flag8 = true;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = false;
                        }
                    } else {
                        flag8 = true;
                    }
                    var flag9: Bool;
                    if (!flag8) {
                        var levelMap10: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var n29: Int;
                        n29 = n25 + i * levelMap10.wid;
                        if (n29 >= levelMap10.fastSpots.length) {
                            flag9 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[n29];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag9 = true; } else { flag9 = false; }
                        }
                    } else {
                        flag9 = true;
                    }
                    if (!flag9) {
                        result = false;
                        break;
                    }
                    var n30: Int;
                    n30 = n24 - n23;
                    n24 = n30;
                    if (n30 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap11: LevelMap = (by2._level == null ? null : by2._level.map);
                    var levelMap12: LevelMap;
                    var flag10: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                        if (flag) {
                            if (by2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = by2._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag10 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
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
                        var levelMap13: LevelMap = (by2._level == null ? null : by2._level.map);
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var n33: Int;
                        n33 = i2 + n25 * levelMap13.wid;
                        if (n33 >= levelMap13.fastSpots.length) {
                            flag11 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[n33];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag11 = true; } else { flag11 = false; }
                        }
                    } else {
                        flag11 = true;
                    }
                    if (!flag11) {
                        result = false;
                        break;
                    }
                    var n34: Int;
                    n34 = n24 - n23;
                    n24 = n34;
                    if (n34 < 0) {
                        n25 += n26;
                        n24 += n20;
                    }
                }
            }
            return result;
        }
        var n35: Int = n2;
        var n36: Int = n3;
        var n37: Int = n4;
        var n38: Int = n5;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
        var n39: Int;
        var n40: Int;
        if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
            return false;
        } else {
            var n41: Int = n5 - n3;
            n39 = n4 - n2;
            n40 = (n41 < 0 ? -n41 : n41);
        }
        var n42: Int = (n39 < 0 ? -n39 : n39);
        var flag12: Bool = n40 > n42;
        if (flag12) {
            n35 = n3;
            n36 = n2;
            n37 = n5;
            n38 = n4;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var n45: Int = n37 - n35;
        var n46: Int = n38 - n36;
        var n47: Int = (n46 < 0 ? -n46 : n46);
        var n48: Int = Math.floor(n47);
        var n49: Int = Math.floor(n45 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag12) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var n52: Int;
                n52 = n49 - n48;
                n49 = n52;
                if (n52 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var n53: Int;
                n53 = n49 - n48;
                n49 = n53;
                if (n53 < 0) {
                    n50 += n51;
                    n49 += n45;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.pickUp(by);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Absorber", null), null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.c.destroyed = true;
        this.c = null;
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        h.pickItem(this, this.item, (_arg) -> this.destroy());
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cRoot: h2d.Layers = this.c.root;
        cRoot.x = (this.cx + this.xr) * 24.0;
        var cRoot2: h2d.Layers = this.c.root;
        var y: Float = (this.cy + this.yr) * 24.0 - 16.0 + 3.0 * Math.cos(pr.Game.ME.ftime * 0.03);
        cRoot2.y = y;
        this.c.root.set_visible(this.visible);
        var cRoot3: h2d.Layers = this.c.root;
        var scaleX: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        cRoot3.scaleX = scaleX;
        cRoot3.scaleY = scaleX;
        if (this.cd.fastCheck.exists(413138944)) {
            var cRoot4: h2d.Layers = this.c.root;
            var x: Float = cRoot4.x + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            cRoot4.x = x;
            var cRoot5: h2d.Layers = this.c.root;
            var y2: Float = cRoot5.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            cRoot5.y = y2;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(631242752) && !pr.Game.ME.hasCinematic() && !this.cd._hasSetF(633339904, 99999.0 * this.cd.baseFps, false)) {
            var gc: GameCinematic = new GameCinematic();
            var hero: en.Hero = pr.Game.ME.hero;
            var gcCd: Cooldown = gc.cd;
            var frames: Float = 5.0 * gc.cd.baseFps;
            var onComplete: Void -> Void = null;
            var frames2: Float = Math.ffloor(frames * 1000.0) / 1000.0;
            var getCdObject: CdInst = gcCd._getCdObject(213909504);
            if (!(getCdObject != null && frames2 < getCdObject.frames && false)) {
                if (frames2 <= 0.0) {
                    if (getCdObject != null) {
                        gcCd.cdList.remove(getCdObject);
                        getCdObject.frames = 0.0;
                        getCdObject.cb = null;
                        gcCd.fastCheck.remove(getCdObject.k);
                    }
                } else {
                    gcCd.fastCheck.set(213909504, true);
                    if (getCdObject != null) {
                        getCdObject.frames = frames2;
                    } else {
                        gcCd.cdList.push(new CdInst(213909504, frames2));
                    }
                }
                if (onComplete != null) {
                    if (frames2 <= 0.0) {
                        onComplete();
                    } else {
                        var getCdObject2: CdInst = gcCd._getCdObject(213909504);
                        if (getCdObject2 == null) {
                            throw 'cannot bind onComplete(${213909504}): cooldown ${213909504} isn\'t running';
                        }
                        getCdObject2.cb = null;
                    }
                }
            }
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> gc.heroWalkUntilEntity(hero, this, cast 24, 2.0, null), 0, null);
            gc.cm.__add(function(): Void {
            }, 0, "walk");
            gc.cm.__add(() -> this.pickUp(hero), 0, null);
        }
        var flag: Bool;
        if (this.dx + this.bdx == 0.0 && this.dy + this.bdy == 0.0 && !this.cd.fastCheck.exists(465567744)) {
            if (!(((this._level == null ? null : this._level.map)).hasColl(this.cx, this.cy))) {
                var flag2: Bool;
                if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                    flag2 = (this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || (!this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var n: Int = this.cx + this.cy * levelMap.wid;
                    if (n >= levelMap.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap.fastSpots[n];
                        var flag3: Bool;
                        var spotK: Int = 25;
                        if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag3 = true; } else { flag3 = false; }
                        flag = flag3;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.cd._setF(465567744, 3.0 * this.cd.baseFps, false);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, 8) : Array<h2d.col.IPoint>));
            dh.keepOnly(function(element1) {
                var hasColl: Bool;
                if (!(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y))) {
                    hasColl = ((this._level == null ? null : this._level.map)).hasColl(element1.x, (element1.y + 1));
                } else {
                    hasColl = false;
                }
                var result: Bool;
                if (hasColl) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var n2: Int = element1.x + element1.y * levelMap2.wid;
                    var flag4: Bool;
                    if (n2 >= levelMap2.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot2: SpotFlags = levelMap2.fastSpots[n2];
                        var spotK2: Int = 25;
                        if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag4 = true; } else { flag4 = false; }
                    }
                    result = !flag4;
                } else {
                    result = false;
                }
                return result;
            });
            dh.score(function(element2) {
                var value: Float = this.cx + this.xr;
                var value2: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value3: Float = element2.x + 0.5;
                var value4: Float = element2.y + 0.5;
                return -Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
            });
            dh.score(function(element3) return this._level.game.hero != null && this._level.game.hero.sightCheckCase(element3.x, element3.y, (null : Null<Int>)) ? 3.0 : 0.0);
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                if (this._level.game.hero != null) {
                    super.setPosCase(this._level.game.hero.cx, this._level.game.hero.cy, null, null);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.BossCell.__eclids;
    }
}
