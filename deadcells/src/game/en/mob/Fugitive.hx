// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import level.Platform;
import libs.MLib;
import libs.Rand;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Fugitive extends en.Mob {
    public static var __eclids: Array<Int> = [57687, 32068, 38538];

    @:s public var charged: Bool;
    @:s public var destX: Int;
    @:s public var friend: en.mob.Fugitive;
    @:s public var sprYOffset: Float;
    public var chargeHit: tool.Area;
    public var chargeInfo: Rows.MobSkillRow;
    public var chargeFx: HSprite;
    public var lastHiddenSprY: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Fugitive", dmgTier, lifeTier);
        this.hei = 21.6;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Fugitive {
        var e: en.mob.Fugitive = new en.mob.Fugitive(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        if (this.friend != null) {
            return;
        }
        for (other in (cast this._level.entitiesByClass.get(57687) : Array<en.mob.Fugitive>)) {
            if (other != this && other.cx == this.cx && other.cy == this.cy) {
                this.friend = other;
                other.friend = this;
                if (!this.setAmbush()) {
                    var cx2: Int;
                    cx2 = this.cx;
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int;
                    cx3 = this.cx;
                    var groundY: Int;
                    groundY = levelMap.getGroundY(cx3, this.cy);
                    super.setPosCase(cx2, levelMap.platformGrid[cx3 + groundY * levelMap.wid].walkY, null, null);
                    var friend: en.mob.Fugitive;
                    friend = this.friend;
                    var friendCx: Int;
                    friendCx = this.friend.cx;
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var friendCx2: Int;
                    friendCx2 = this.friend.cx;
                    var groundY2: Int;
                    groundY2 = levelMap2.getGroundY(friendCx2, this.friend.cy);
                    friend.setPosCase(friendCx, levelMap2.platformGrid[friendCx2 + groundY2 * levelMap2.wid].walkY, null, null);
                }
                break;
            }
        }
    }

    public function setAmbush(): Bool {
        var self = this;
        var levelMap: LevelMap;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var cx2: Int = this.cx;
        var groundY: Int = levelMap.getGroundY(cx2, this.cy);
        var pf: Platform = levelMap.platformGrid[cx2 + groundY * levelMap.wid];
        var left: Int = pf.left;
        var right: Int = pf.left + pf.wid - 1;
        var list: Array<{ var cx: Int; var cy: Int; var walkY: Int; }> = ([] : Array<{ var cx: Int; var cy: Int; var walkY: Int; }>);
        for (i in left...right) {
            list.push({ cx: i, cy: ((this._level == null ? null : this._level.map)).getCeilY(i, pf.walkY, null, null), walkY: pf.walkY });
        }
        var points: Array<{ var cx: Int; var cy: Int; var walkY: Int; }> = list;
        var pairs: Array<{ var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; }> = ([] : Array<{ var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; }>);
        for (pt1 in points) {
            for (pt2 in points) {
                if (pt1.cx != pt2.cx) {
                    pairs.push({ a: pt1, b: pt2 });
                }
            }
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pairs : Array<Dynamic>));
        var rseed: Rand = new Rand(this.cx + this.cy * 1000);
        for (i2 in 0...(dh.elementsCount)) {
            var flag: Bool;
            if (!dh.all[i2].out) {
                var item2: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item2 = dh.all[i2].item;
                flag = item2.a.walkY - item2.a.cy <= 3 || item2.b.walkY - item2.b.cy <= 3;
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i2].out = true;
            }
        }
        for (i3 in 0...(dh.elementsCount)) {
            var flag2: Bool;
            if (!dh.all[i3].out) {
                var item3: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item3 = dh.all[i3].item;
                var levelMap2: LevelMap;
                if (self._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = self._level.map;
                }
                var aCx: Int;
                aCx = item3.a.cx;
                var aboveACy: Int;
                aboveACy = item3.a.cy - 1;
                var flag3: Bool;
                if (aCx >= 0 && aCx < levelMap2.wid && aboveACy >= 0 && aboveACy < levelMap2.hei) {
                    if (aCx >= 0 && aCx < levelMap2.wid && aboveACy >= 0 && aboveACy < levelMap2.hei) {
                        if (levelMap2.collisions[aCx + aboveACy * levelMap2.wid] & 8 != 0) {
                            if (levelMap2.hasColl(aCx, aboveACy + 1)) {
                                flag3 = ({ var probeY: Int = aboveACy - 1; aCx >= 0 && aCx < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[aCx + probeY * levelMap2.wid] & 512 != 0; });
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
                if (!flag3) {
                    var levelMap3: LevelMap;
                    if (self._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = self._level.map;
                    }
                    var bCx: Int;
                    bCx = item3.b.cx;
                    var aboveBCy: Int;
                    aboveBCy = item3.b.cy - 1;
                    if (bCx >= 0 && bCx < levelMap3.wid && aboveBCy >= 0 && aboveBCy < levelMap3.hei) {
                        if (bCx >= 0 && bCx < levelMap3.wid && aboveBCy >= 0 && aboveBCy < levelMap3.hei) {
                            if (levelMap3.collisions[bCx + aboveBCy * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(bCx, aboveBCy + 1)) {
                                    flag2 = ({ var probeY: Int = aboveBCy - 1; bCx >= 0 && bCx < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[bCx + probeY * levelMap3.wid] & 512 != 0; });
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
            } else {
                flag2 = false;
            }
            if (flag2) {
                dh.all[i3].out = true;
            }
        }
        for (i4 in 0...(dh.elementsCount)) {
            var flag4: Bool;
            if (!dh.all[i4].out) {
                var item4: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item4 = dh.all[i4].item;
                var dx: Int;
                dx = item4.a.cx - item4.b.cx;
                if (self._infos == null) {
                    var row: Rows.MobRow = Data.mob.byId.get(self.type);
                    self._infos = row;
                }
                flag4 = (dx < 0 ? -dx : dx) > cast(self._infos.props.range, Float);
            } else {
                flag4 = false;
            }
            if (flag4) {
                dh.all[i4].out = true;
            }
        }
        for (i5 in 0...(dh.elementsCount)) {
            var flag5: Bool;
            if (!dh.all[i5].out) {
                var item5: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item5 = dh.all[i5].item;
                var levelMap4: LevelMap;
                if (self._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = self._level.map;
                }
                var leftACx: Int;
                leftACx = item5.a.cx - 1;
                var aboveACy: Int;
                aboveACy = item5.a.cy - 1;
                var flag6: Bool;
                if (leftACx >= 0 && leftACx < levelMap4.wid && aboveACy >= 0 && aboveACy < levelMap4.hei) {
                    if (levelMap4.hasCollEq(leftACx, aboveACy, 225, 1)) {
                        var flag7: Bool;
                        if (leftACx >= 0 && leftACx < levelMap4.wid && aboveACy >= 0 && aboveACy < levelMap4.hei) {
                            if (levelMap4.collisions[leftACx + aboveACy * levelMap4.wid] & 8 != 0) {
                                if (levelMap4.hasColl(leftACx, aboveACy + 1)) {
                                    flag7 = ({ var probeY: Int = aboveACy - 1; leftACx >= 0 && leftACx < levelMap4.wid && probeY >= 0 && probeY < levelMap4.hei && levelMap4.collisions[leftACx + probeY * levelMap4.wid] & 512 != 0; });
                                } else {
                                    flag7 = true;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = false;
                        }
                        flag6 = !flag7;
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = false;
                }
                var flag8: Bool;
                if (flag6) {
                    var levelMap5: LevelMap;
                    if (self._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = self._level.map;
                    }
                    var rightACx: Int;
                    rightACx = item5.a.cx + 1;
                    var aboveACy: Int;
                    aboveACy = item5.a.cy - 1;
                    var flag9: Bool;
                    if (rightACx >= 0 && rightACx < levelMap5.wid && aboveACy >= 0 && aboveACy < levelMap5.hei) {
                        if (levelMap5.hasCollEq(rightACx, aboveACy, 225, 1)) {
                            var flag10: Bool;
                            if (rightACx >= 0 && rightACx < levelMap5.wid && aboveACy >= 0 && aboveACy < levelMap5.hei) {
                                if (levelMap5.collisions[rightACx + aboveACy * levelMap5.wid] & 8 != 0) {
                                    if (levelMap5.hasColl(rightACx, aboveACy + 1)) {
                                        flag10 = ({ var probeY: Int = aboveACy - 1; rightACx >= 0 && rightACx < levelMap5.wid && probeY >= 0 && probeY < levelMap5.hei && levelMap5.collisions[rightACx + probeY * levelMap5.wid] & 512 != 0; });
                                    } else {
                                        flag10 = true;
                                    }
                                } else {
                                    flag10 = false;
                                }
                            } else {
                                flag10 = false;
                            }
                            flag9 = !flag10;
                        } else {
                            flag9 = false;
                        }
                    } else {
                        flag9 = false;
                    }
                    flag8 = !flag9;
                } else {
                    flag8 = true;
                }
                var flag11: Bool;
                if (!flag8) {
                    var levelMap6: LevelMap;
                    if (self._level == null) {
                        levelMap6 = null;
                    } else {
                        levelMap6 = self._level.map;
                    }
                    var leftBCx: Int;
                    leftBCx = item5.b.cx - 1;
                    var aboveBCy: Int;
                    aboveBCy = item5.b.cy - 1;
                    var flag12: Bool;
                    if (leftBCx >= 0 && leftBCx < levelMap6.wid && aboveBCy >= 0 && aboveBCy < levelMap6.hei) {
                        if (levelMap6.hasCollEq(leftBCx, aboveBCy, 225, 1)) {
                            var flag13: Bool;
                            if (leftBCx >= 0 && leftBCx < levelMap6.wid && aboveBCy >= 0 && aboveBCy < levelMap6.hei) {
                                if (levelMap6.collisions[leftBCx + aboveBCy * levelMap6.wid] & 8 != 0) {
                                    if (levelMap6.hasColl(leftBCx, aboveBCy + 1)) {
                                        flag13 = ({ var probeY: Int = aboveBCy - 1; leftBCx >= 0 && leftBCx < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[leftBCx + probeY * levelMap6.wid] & 512 != 0; });
                                    } else {
                                        flag13 = true;
                                    }
                                } else {
                                    flag13 = false;
                                }
                            } else {
                                flag13 = false;
                            }
                            flag12 = !flag13;
                        } else {
                            flag12 = false;
                        }
                    } else {
                        flag12 = false;
                    }
                    flag11 = !flag12;
                } else {
                    flag11 = true;
                }
                if (!flag11) {
                    var levelMap7: LevelMap;
                    if (self._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = self._level.map;
                    }
                    var rightBCx: Int;
                    rightBCx = item5.b.cx + 1;
                    var aboveBCy: Int;
                    aboveBCy = item5.b.cy - 1;
                    var flag14: Bool;
                    if (rightBCx >= 0 && rightBCx < levelMap7.wid && aboveBCy >= 0 && aboveBCy < levelMap7.hei) {
                        if (levelMap7.hasCollEq(rightBCx, aboveBCy, 225, 1)) {
                            var flag15: Bool;
                            if (rightBCx >= 0 && rightBCx < levelMap7.wid && aboveBCy >= 0 && aboveBCy < levelMap7.hei) {
                                if (levelMap7.collisions[rightBCx + aboveBCy * levelMap7.wid] & 8 != 0) {
                                    if (levelMap7.hasColl(rightBCx, aboveBCy + 1)) {
                                        flag15 = ({ var probeY: Int = aboveBCy - 1; rightBCx >= 0 && rightBCx < levelMap7.wid && probeY >= 0 && probeY < levelMap7.hei && levelMap7.collisions[rightBCx + probeY * levelMap7.wid] & 512 != 0; });
                                    } else {
                                        flag15 = true;
                                    }
                                } else {
                                    flag15 = false;
                                }
                            } else {
                                flag15 = false;
                            }
                            flag14 = !flag15;
                        } else {
                            flag14 = false;
                        }
                    } else {
                        flag14 = false;
                    }
                    flag5 = !flag14;
                } else {
                    flag5 = true;
                }
            } else {
                flag5 = false;
            }
            if (flag5) {
                dh.all[i5].out = true;
            }
        }
        for (i6 in 0...(dh.elementsCount)) {
            if (!dh.all[i6].out) {
                var item6: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item6 = dh.all[i6].item;
                var dx: Int;
                dx = item6.a.cx - item6.b.cx;
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = dh.all[i6];
                all.score += (dx < 0 ? -dx : dx);
            }
        }
        for (i7 in 0...(dh.elementsCount)) {
            if (!dh.all[i7].out) {
                var item7: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; };
                item7 = dh.all[i7].item;
                var dy: Int;
                dy = item7.a.cy - item7.b.cy;
                var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                all2 = dh.all[i7];
                all2.score += -(dy < 0 ? -dy : dy);
            }
        }
        var positions: { var a: { var cx: Int; var cy: Int; var walkY: Int; }; var b: { var cx: Int; var cy: Int; var walkY: Int; }; } = dh.getBest();
        var signDx: Int;
        if (positions != null && positions.a.cx != positions.b.cx) {
            this.setPosCase(positions.a.cx, positions.a.cy, null, null);
            var dx: Float = positions.b.cx - positions.a.cx;
            signDx = (dx > 0.0 ? 1 : (dx < 0.0 ? -1 : 0));
            var dir: Int = (signDx >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.hasGravity = false;
            this.sprYOffset = 60.0;
            this.setAffectS(63, 99999.0);
            this.friend.setPosCase(positions.b.cx, positions.b.cy, null, null);
            var friend2: en.mob.Fugitive = this.friend;
            var dir2: Int = (-this.dir >= 0 ? 1 : -1);
            if (friend2.onDirChange != null && friend2.dir != dir2) {
                friend2.onDirChange(dir2);
            }
            @:bypassAccessor friend2.dir = dir2;
            var friend3: en.mob.Fugitive = this.friend;
            friend3.hasGravity = false;
            friend3.sprYOffset = 60.0;
            friend3.setAffectS(63, 99999.0);
            return true;
        }
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Fugitive.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Fugitive0_n));
        this.spr.get_anim().registerStateAnim("hide", 15, null, () -> !this.hasGravity);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
            var grounded: Bool;
            var flag: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap;
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap;
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    }
                } else {
                    grounded = false;
                }
            } else {
                grounded = false;
            }
            if (!grounded) {
                flag = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            } else {
                return false;
            }
            return !flag;
        });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
            var grounded: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            grounded = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap;
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap: LevelMap;
                            if (this._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = this._level.map;
                            }
                            var cx: Int = this.cx;
                            var cy: Int = this.cy;
                            grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                        } else {
                            grounded = false;
                        }
                    }
                } else {
                    grounded = false;
                }
            } else {
                grounded = false;
            }
            if (grounded) {
                return this.cd.has("land");
            }
            return false;
        });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("chargeLoad", "charge", "chargeLoadCharge", 1.5, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("hide", "fall", "hideFall", null, null, null);
        this.spr.get_anim().registerTransition("idle", "loadAtk", "idleLoadAtk", null, null, null);
        this.sprScaleX = this.sprScaleY = 1.0 + Math.random() * 0.10000000000000009;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fxEnemy, "fxFugitiveCharge", n);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.chargeFx = hSprite;
        this.chargeFx.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.chargeFx, Const.DP_ROOM_MAIN_FX);
        this.chargeFx.set_visible(false);
        var chargeFx: HSprite = this.chargeFx;
        var scaleX: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        chargeFx.scaleX = scaleX;
        chargeFx.scaleY = scaleX;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("charge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);

        this.chargeHit = new tool.Area(((cast(inf.props.range, Int) : Int) * 24), (cast(inf.props.height, Float) * 24.0));
        this.chargeHit.setRelativePos(this, cast(inf.props.range, Int) * 0.5 * 24.0, 0.0);
        this.charged = false;
        atk.addFrontRect(inf.radius, 3.0, null, null, null);
        atk.canUse = () -> !this.charged;
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        this.lookAt(this.aTarget);
        this.charged = true;
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
                if (this.get_pf() == null) {
                    return;
                }
                var fn: ((Int, Int) -> Int) = (this.dir > 0 ? MLib.min : MLib.max);
                var n: Int = Std.int(this.cx + cast(inf.props.distance, Float) * this.dir);
                var pf: Platform = this.get_pf();
                this.destX = fn(n, (this.dir == -1 ? pf.left : pf.left + pf.wid - 1));
                this.cd.setF("charging", 99999.0 * this.cd.baseFps, false);
                var loop: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null).loop(null);
                if (!loop.destroyed && loop.stack.length > 0) {
                    loop.stack[loop.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                atk.playReleaseSfx(null, () -> this.cd.has("charging"));
                this.delayer.addS(null, function() {
                this.move.goto(this.destX, this.cy);
                this.chargeFx.set_visible(true);
                this.chargeFx.get_anim().play("fxFugitiveCharge", null, null).loop(null);
                var anim: AnimManager = this.chargeFx.get_anim();
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].speed = 0.5;
                }
            }, cast(inf.props.delay, Float));
        };
        atk.dynOnInterrupt = function(_arg): Void { this.onChargeEnd(); };
        this.chargeInfo = inf;
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("thrust");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(inf2.radius, 1.0, null, null, null);
        atk2.canUse = () -> !this.cd.has("charging");
        atk2.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        atk2.playChargeSfx(null, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        atk2.playReleaseSfx(null, null);
        this._level.fx.playEnmAnim("fxFugitiveAtk/fxFugitiveAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        return;
    };
        atk2.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        };
    }

    public function onChargeEnd(): Void {
        this.spr.get_anim().stopWithStateAnims();
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("charging");
        this.delayer.cancelEverything();
        if (this.chargeFx != null) {
            var chargeFx: HSprite = this.chargeFx;
            if (chargeFx != null && chargeFx.parent != null) {
                chargeFx.parent.removeChild(chargeFx);
            }
            this.chargeFx = null;
        }
    }

    public override function behaviourAi(): Void {
        if (!this.cd.has("charging")) {
            super.behaviourAi();
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.hasGravity) {
            this.hei = 48.0;
        }
        if (this.cd.has("charging")) {
            var flag: Bool = (!super.isUnconscious() && !super.moveBlocked() && this.dir <= 0 ? this.cx <= this.destX : this.cx >= this.destX);
            if (flag) {
                this.onChargeEnd();
                return;
            }
            this._level.fx.tailLine(this, 15902208, 0.7, 3.0, null);
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var flag2: Bool;
                if (e2.life > 0 && !e2.destroyed && this.chargeFx != null && this.chargeFx.visible) {
                    var chargeHit: tool.Area;
                    chargeHit = this.chargeHit;
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
                            if (chargeHit.isCircle) {
                                var value: Float;
                                if (chargeHit.relativeTo == null) {
                                    value = chargeHit.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = chargeHit.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + chargeHit.x * chargeHit.relativeTo.dir;
                                }
                                var flag3: Bool;
                                if (value >= (e2.cx + e2.xr) * 24.0 - e2.radius - chargeHit.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value2 = chargeHit.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = chargeHit.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + chargeHit.x * chargeHit.relativeTo.dir;
                                    }
                                    flag3 = value2 < (e2.cx + e2.xr) * 24.0 + e2.radius + chargeHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                var flag4: Bool;
                                if (flag3) {
                                    var value3: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value3 = chargeHit.y;
                                    } else {
                                        if (chargeHit.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = chargeHit.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - chargeHit.relativeTo.hei * 0.5 + chargeHit.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = chargeHit.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + chargeHit.y;
                                        }
                                    }
                                    flag4 = value3 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - chargeHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag4 = false;
                                }
                                if (flag4) {
                                    var value4: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value4 = chargeHit.y;
                                    } else {
                                        if (chargeHit.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = chargeHit.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - chargeHit.relativeTo.hei * 0.5 + chargeHit.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = chargeHit.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + chargeHit.y;
                                        }
                                    }
                                    flag2 = value4 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + chargeHit.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                var value5: Float;
                                if (chargeHit.relativeTo == null) {
                                    value5 = chargeHit.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = chargeHit.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + chargeHit.x * chargeHit.relativeTo.dir;
                                }
                                var flag5: Bool;
                                if (value5 >= (e2.cx + e2.xr) * 24.0 - e2.radius - chargeHit.widPx * 0.5) {
                                    var value6: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value6 = chargeHit.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = chargeHit.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + chargeHit.x * chargeHit.relativeTo.dir;
                                    }
                                    flag5 = value6 < (e2.cx + e2.xr) * 24.0 + e2.radius + chargeHit.widPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                var flag6: Bool;
                                if (flag5) {
                                    var value7: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value7 = chargeHit.y;
                                    } else {
                                        if (chargeHit.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = chargeHit.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - chargeHit.relativeTo.hei * 0.5 + chargeHit.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = chargeHit.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + chargeHit.y;
                                        }
                                    }
                                    flag6 = value7 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - chargeHit.heiPx * 0.5;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var value8: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value8 = chargeHit.y;
                                    } else {
                                        if (chargeHit.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = chargeHit.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - chargeHit.relativeTo.hei * 0.5 + chargeHit.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = chargeHit.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + chargeHit.y;
                                        }
                                    }
                                    flag2 = value8 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + chargeHit.heiPx * 0.5;
                                } else {
                                    flag2 = false;
                                }
                            }
                        } else {
                            if (chargeHit.isCircle) {
                                var value9: Float;
                                if (chargeHit.relativeTo == null) {
                                    value9 = chargeHit.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = chargeHit.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + chargeHit.x * chargeHit.relativeTo.dir;
                                }
                                var value10: Float;
                                if (chargeHit.relativeTo == null) {
                                    value10 = chargeHit.y;
                                } else {
                                    if (chargeHit.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = chargeHit.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - chargeHit.relativeTo.hei * 0.5 + chargeHit.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = chargeHit.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + chargeHit.y;
                                    }
                                }
                                var eX: Float;
                                eX = (e2.cx + e2.xr) * 24.0;
                                var eCenterY: Float;
                                eCenterY = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                                flag2 = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (chargeHit.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (chargeHit.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value13: Float;
                                if (chargeHit.relativeTo == null) {
                                    value13 = chargeHit.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = chargeHit.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + chargeHit.x * chargeHit.relativeTo.dir;
                                }
                                var flag7: Bool;
                                if ((e2.cx + e2.xr) * 24.0 >= value13 - chargeHit.widPx * 0.5 - e2.radius * 0.75) {
                                    var value14: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value14 = chargeHit.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = chargeHit.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + chargeHit.x * chargeHit.relativeTo.dir;
                                    }
                                    flag7 = (e2.cx + e2.xr) * 24.0 < value14 + chargeHit.widPx * 0.5 + e2.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                var flag8: Bool;
                                if (flag7) {
                                    var value15: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value15 = chargeHit.y;
                                    } else {
                                        if (chargeHit.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = chargeHit.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - chargeHit.relativeTo.hei * 0.5 + chargeHit.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = chargeHit.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + chargeHit.y;
                                        }
                                    }
                                    flag8 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= value15 - chargeHit.heiPx * 0.5 - e2.radius * 0.75;
                                } else {
                                    flag8 = false;
                                }
                                if (flag8) {
                                    var value16: Float;
                                    if (chargeHit.relativeTo == null) {
                                        value16 = chargeHit.y;
                                    } else {
                                        if (chargeHit.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = chargeHit.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - chargeHit.relativeTo.hei * 0.5 + chargeHit.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = chargeHit.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + chargeHit.y;
                                        }
                                    }
                                    flag2 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < value16 + chargeHit.heiPx * 0.5 + e2.radius * 0.75;
                                } else {
                                    flag2 = false;
                                }
                            }
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                var flag9: Bool;
                if (flag2) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var n: Int;
                    n = 1958739968 | (e2.__uid & 2097151);
                    var cdBaseFps: Float;
                    cdBaseFps = this.cd.baseFps;
                    var flag10: Bool;
                    if (cd2.fastCheck.exists(n)) {
                        flag10 = true;
                    } else {
                        cd2._setF(n, cdBaseFps, false);
                        flag10 = false;
                    }
                    flag9 = !flag10;
                } else {
                    flag9 = false;
                }
                if (flag9 && !super.moveBlocked()) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, this.chargeInfo.power, null, e2);
                    if (a.isSuccess()) {
                        this.onChargeEnd();
                        e2.bump(this.dir * 0.6, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            this.onChargeEnd();
                            e2.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var scaleX: Float;
        if (!this.cd.has("charging")) {
            scaleX = (this.aTarget != null ? 1.8 : 1.0);
            this.spr.get_anim().setStateAnimSpeed("walk", scaleX);
            if (this.chargeFx != null && this.chargeFx.visible) {
                var chargeFx2: HSprite;
                chargeFx2 = this.chargeFx;
                if (chargeFx2 != null && chargeFx2.parent != null) {
                    chargeFx2.parent.removeChild(chargeFx2);
                }
                this.chargeFx = null;
            }
        }
        if (this.chargeFx != null && this.chargeFx.visible) {
            var chargeFx3: HSprite = this.chargeFx;
            chargeFx3.posChanged = true;
            scaleX = this.sprScaleX * this.dir;
            @:bypassAccessor chargeFx3.scaleX = scaleX;
            var chargeFx4: HSprite = this.chargeFx;
            chargeFx4.posChanged = true;
            if (this.spr != null) {
                scaleX = this.spr.x;
            } else {
                scaleX = (this.cx + this.xr) * 24.0;
            }
            @:bypassAccessor chargeFx4.x = scaleX;
            var chargeFx5: HSprite = this.chargeFx;
            chargeFx5.posChanged = true;
            if (this.spr != null) {
                scaleX = this.spr.y;
            } else {
                scaleX = (this.cy + this.yr) * 24.0;
            }
            @:bypassAccessor chargeFx5.y = scaleX;
        }
        scaleX = this.sprYOffset;
        if (scaleX > 0.0) {
            if (this.spr != null) {
                scaleX = this.spr.y;
            } else {
                scaleX = (this.cy + this.yr) * 24.0;
            }
            var delta: Float = scaleX - (this.lastHiddenSprY - this.sprYOffset);
            if (this.hasGravity) {
                var sprYOffset: Int;
                sprYOffset = Math.round(Math.max(0.0, this.sprYOffset - delta));
                this.sprYOffset = sprYOffset;
            }
            var spr: HSprite = this.spr;
            spr.posChanged = true;
            @:bypassAccessor spr.y = this.spr.y + this.sprYOffset;
            this.lastHiddenSprY = this.spr.y;
        }
        var flag: Bool;
        if (this.cd.has("charging")) {
            var cd2: tool.Cooldown = this.cd;
            scaleX = 0.2 * this.cd.baseFps;
            if (cd2.has("onionSkin")) {
                flag = true;
            } else {
                cd2.setF("onionSkin", scaleX, false);
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            tool.OnionSkin.fromEntity(this, null, 15902208, 0.1);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.chargeFx != null) {
            var chargeFx: HSprite = this.chargeFx;
            if (chargeFx != null && chargeFx.parent != null) {
                chargeFx.parent.removeChild(chargeFx);
            }
            this.chargeFx = null;
        }
    }

    public override function canUseAggressiveTeleport(): Bool {
        if (!this.cd.has("charging") && this.hasGravity) {
            return super.canUseAggressiveTeleport();
        }
        return false;
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul = super.getMoveSpeedMul();
        var multiplier: Null<Float> = if (this.cd != null && this.cd.has("charging")) {
            this.chargeInfo != null ? this.chargeInfo.props.speed : (cast 1 : Null<Float>);
        } else {
            var speed: Float = this.aTarget != null ? 1.8 : 1.0;
            speed;
        };
        return moveSpeedMul * cast(multiplier, Float);
    }

    public override function inDetectArea(e: Entity): Bool {
        var x: Int = (this.friend != null ? Std.int(this.cx + (this.friend.cx - this.cx) / 2.0) : this.cx);
        var flag: Bool;
        if (!this.hasGravity && e.cx >= x - 2 && x + 2 >= e.cx && this.cy < e.cy) {
            var cy2: Int = this.cy;
            var dy: Int = e.cy - this.cy;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            flag = dy <= levelMap.getGroundY(this.cx, cy2) - cy2;
        } else {
            flag = false;
        }
        if (flag && e.canBeDetected()) {
            this.dropDown();
            return true;
        }
        return super.inDetectArea(e);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        if (!this.charged && this.aTarget != null) {
            super.lookAt(this.aTarget);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        this.dropDown();
    }

    public function dropDown(): Void {
        this.hasGravity = true;
        this.hei = 48.0;
        var flag: Bool;
        if (this.friend != null) {
            var friend: en.mob.Fugitive = this.friend;
            flag = friend.life > 0 && !friend.destroyed;
        } else {
            flag = false;
        }
        if (flag && !this.friend.hasGravity) {
            this.friend.hasGravity = true;
            this.friend.hei = 48.0;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Fugitive.__eclids;
    }
}
