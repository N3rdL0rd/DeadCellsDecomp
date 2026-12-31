// This file has been completely decompiled.
package en.mob.boss.collector;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class CollectorBomb extends en.Grenade {
    public static var __eclids: Array<Int> = [17578, 27931, 38538];

    public var glow: HSprite;
    @:s public var collector: en.mob.boss.Collector;
    @:s public var distGround: Float;
    @:s public var explosionRadius: Float;

    public function new(c: en.mob.boss.Collector, x: Int, y: Int) {
        super(c, null);
        this.collector = c;
        this.color = 16733440;
        super.set_team(c._team);
        this.triggerOnGround = true;
        this.triggerOnTouchOpponent = false;
        super.setPosCase(x, y, null, null);
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        this.distGround = (levelMap.getGroundY(this.cx, this.cy) + 1) * 24 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.disableFakePhysics();
    }

    public override function throwUsingFakePhysics(cx: Float, cy: Float): Void {
        super.throwUsingFakePhysics(cx, cy);
        this.curvePow = 2.0;
    }

    public override function shouldSave(): Bool {
        return true;
    }

    public override function init(): Void {
        super.init();
        var inf: Rows.MobSkillRow = this.collector.getOldSkillInfos("bigStomp");
        this.explosionRadius = cast(inf.props.distance, Float) * 24.0;
        this.onTrigger = () -> {
        var o: tool.Team.TeamIterator;
        var dist: Float;
        var flag: Bool;
        var sightCheckCase: Bool;
        var flag2: Bool;
        var levelMap: LevelMap;
        var flag3: Bool;
        var levelMap2: Bool;
        var n: Int;
        var flag4: Bool;
        var swapA2: LevelMap;
        var flag5: Bool;
        var flag6: Bool;
        var n2: Int;
        var flag7: Bool;
        var flag8: Bool;
        var levelMap3: LevelMap;
        var flag9: Bool;
        var flag10: Bool;
        var n4: Int;
        var flag11: Bool;
        var levelMap4: LevelMap;
        var flag12: Bool;
        var flag13: Bool;
        var n5: Int;
        var inf2: Rows.MobSkillRow;
        var props: Rows.MobSkillRowProps;
        var propsPower3: Float;
        var value2: Float;
        var dist2: Float;
        var distSq: Float;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.explosionRadius, 16729927, 4717055);
        var collector: en.mob.boss.Collector = this.collector;
        if (collector._team == null) {
            o = null;
        } else {
            var team: tool.Team = collector._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o: Entity = o.next();
            if (o == null) {
                dist = 99999.0;
            } else {
                var xPx: Float = ((this.cx : Float) + this.xr) * 24.0;
                var centerY: Float = (((this.cy : Float) + this.yr) * 24.0 : Float) - this.hei * 0.5;
                var oX: Float = ((o.cx : Float) + o.xr) * 24.0;
                var oY: Float = ((o.cy : Float) + o.yr) * 24.0;
                var value9: Float = o.hei * 0.5;
                var bodyY_var: Float = oY - value9;
                dist = Math.sqrt((xPx - oX) * (xPx - oX) + (centerY - bodyY_var) * (centerY - bodyY_var));
            }
            if (this.explosionRadius >= dist) {
                var pickFlag: Bool = false;
                    var pickLimit: Null<Int> = null;
                    var this2: Entity = this;
                    if ((Std.is(o, en.inter.Door) || Std.is(o, en.active.EtheralDoorSocle)) && ((this._level == null ? null : this._level.map)).hasColl(o.cx, o.cy)) {
                        sightCheckCase = (!(this.sightCheckCase((o.cx - 1), o.cy, (null : Null<Int>))) ? this.sightCheckCase((o.cx + 1), o.cy, (null : Null<Int>)) : true);
                    } else {
                        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var oCx: Int = Std.int((o.cx + o.xr) * 24.0 / 24.0);
                        var oCenterCy: Int = Std.int(((o.cy + o.yr) * 24.0 - o.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n10: Int;
                            n10 = cx;
                            var n3: Int;
                            n3 = centerCy;
                            var swapA2: Int;
                            swapA2 = oCx;
                            var n11: Int;
                            n11 = oCenterCy;
                            var levelMap5: LevelMap = (this2._level == null ? null : this2._level.map);
                            var flag14: Bool = cx >= 0 && cx < levelMap5.wid && centerCy >= 0 && centerCy < levelMap5.hei && (!(levelMap5.hasColl(cx, centerCy)) || levelMap5.collisions[cx + centerCy * levelMap5.wid] & 4 != 0) || pickFlag && ({ var levelMap6: LevelMap = (this2._level == null ? null : this2._level.map); cx >= 0 && cx < levelMap6.wid && centerCy >= 0 && centerCy < levelMap6.hei && (levelMap6.collisions[cx + centerCy * levelMap6.wid] & 8 != 0 && (!(levelMap6.hasColl(cx, centerCy + 1)) || ({ var probeY: Int = centerCy - 1; cx >= 0 && cx < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[cx + probeY * levelMap6.wid] & 512 != 0; }))); });
                            var flag6: Bool;
                            if (!flag14) {
                                var levelMap7: LevelMap = (this2._level == null ? null : this2._level.map);
                                var pickLimit2: Int;
                                pickLimit2 = cast(pickLimit, Int);
                                var wid6: Int;
                                var cellIdx: Int;
                                cellIdx = cx + centerCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag6 = false;
                                } else {
                                    var fastSpots2: Array<Dynamic>;
                                    var fastSpot: SpotFlags;
                                    fastSpot = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag6 = true; } else { flag6 = false; }
                                }
                            } else {
                                flag6 = true;
                            }
                            var flag15: Bool;
                            if (flag6) {
                                var levelMap8: LevelMap = (this2._level == null ? null : this2._level.map);
                                var flag16: Bool = oCx >= 0 && oCx < levelMap8.wid && oCenterCy >= 0 && oCenterCy < levelMap8.hei && (!(levelMap8.hasColl(oCx, oCenterCy)) || levelMap8.collisions[oCx + oCenterCy * levelMap8.wid] & 4 != 0) || pickFlag && ({ var levelMap2: LevelMap = (this2._level == null ? null : this2._level.map); oCx >= 0 && oCx < levelMap2.wid && oCenterCy >= 0 && oCenterCy < levelMap2.hei && (levelMap2.collisions[oCx + oCenterCy * levelMap2.wid] & 8 != 0 && (!(levelMap2.hasColl(oCx, oCenterCy + 1)) || ({ var probeY: Int = oCenterCy - 1; oCx >= 0 && oCx < levelMap2.wid && probeY >= 0 && probeY < levelMap2.hei && levelMap2.collisions[oCx + probeY * levelMap2.wid] & 512 != 0; }))); });
                                var flag17: Bool;
                                if (!flag16) {
                                    var levelMap9: LevelMap = (this2._level == null ? null : this2._level.map);
                                    var pickLimit3: Int;
                                    pickLimit3 = cast(pickLimit, Int);
                                    var wid9: Int;
                                    var cellIdx: Int;
                                    cellIdx = oCx + oCenterCy * levelMap9.wid;
                                    if (cellIdx >= levelMap9.fastSpots.length) {
                                        flag17 = false;
                                    } else {
                                        var fastSpots3: Array<Dynamic>;
                                        var fastSpot2: SpotFlags;
                                        fastSpot2 = levelMap9.fastSpots[cellIdx];
                                        if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag17 = true; } else { flag17 = false; }
                                    }
                                } else {
                                    flag17 = true;
                                }
                                flag15 = !flag17;
                            } else {
                                flag15 = true;
                            }
                            if (flag15) {
                                sightCheckCase = false;
                            } else {
                                var diff: Int;
                                diff = oCenterCy - centerCy;
                                var diff2: Int;
                                diff2 = oCx - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDiff2: Int;
                                absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                                var flag18: Bool;
                                flag18 = absDiff > absDiff2;
                                if (flag18) {
                                    n10 = centerCy;
                                    n3 = cx;
                                    swapA2 = oCenterCy;
                                    n11 = oCx;
                                }
                                if (swapA2 < n10) {
                                    var swapA: Int = n10;
                                    n10 = swapA2;
                                    swapA2 = swapA;
                                    var swapB: Int = n3;
                                    n3 = n11;
                                    n11 = swapB;
                                }
                                var diff3: Int;
                                diff3 = swapA2 - n10;
                                var diff4: Int;
                                diff4 = n11 - n3;
                                var absDiff3: Int;
                                absDiff3 = Math.floor((((diff4 < 0 ? -diff4 : diff4) : Int)));
                                var n21: Int;
                                n21 = Math.floor(diff3 / 2.0);
                                var n22: Int;
                                n22 = n3;
                                var n23: Int;
                                n23 = (n3 < n11 ? 1 : -1);
                                var sightCheckCase2: Bool;
                                sightCheckCase2 = true;
                                if (flag18) {
                                    for (i in n10...(swapA2 + 1)) {
                                        var levelMap10: LevelMap = (this2._level == null ? null : this2._level.map);
                                        var flag20: Bool = n22 >= 0 && n22 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (!(levelMap10.hasColl(n22, i)) || levelMap10.collisions[n22 + i * levelMap10.wid] & 4 != 0) || pickFlag && ({ var levelMap11: LevelMap = (this2._level == null ? null : this2._level.map); n22 >= 0 && n22 < levelMap11.wid && i >= 0 && i < levelMap11.hei && (levelMap11.collisions[n22 + i * levelMap11.wid] & 8 != 0 && (!(levelMap11.hasColl(n22, i + 1)) || ({ var probeY: Int = i - 1; n22 >= 0 && n22 < levelMap11.wid && probeY >= 0 && probeY < levelMap11.hei && levelMap11.collisions[n22 + probeY * levelMap11.wid] & 512 != 0; }))); });
                                        var flag21: Bool;
                                        if (!flag20) {
                                            var levelMap12: LevelMap = (this2._level == null ? null : this2._level.map);
                                            var pickLimit4: Int;
                                            pickLimit4 = cast(pickLimit, Int);
                                            var wid11: Int;
                                            var cellIdx: Int;
                                            cellIdx = n22 + i * levelMap12.wid;
                                            if (cellIdx >= levelMap12.fastSpots.length) {
                                                flag21 = false;
                                            } else {
                                                var fastSpots4: Array<Dynamic>;
                                                var fastSpot3: SpotFlags;
                                                fastSpot3 = levelMap12.fastSpots[cellIdx];
                                                if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag21 = true; } else { flag21 = false; }
                                            }
                                        } else {
                                            flag21 = true;
                                        }
                                        if (!flag21) {
                                            sightCheckCase2 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n21 - absDiff3;
                                        n21 = diff;
                                        if (diff < 0) {
                                            n22 += n23;
                                            n21 += diff3;
                                        }
                                    }
                                } else {
                                    for (i2 in n10...(swapA2 + 1)) {
                                        var levelMap13: LevelMap = (this2._level == null ? null : this2._level.map);
                                        var flag22: Bool = i2 >= 0 && i2 < levelMap13.wid && n22 >= 0 && n22 < levelMap13.hei && (!(levelMap13.hasColl(i2, n22)) || levelMap13.collisions[i2 + n22 * levelMap13.wid] & 4 != 0) || pickFlag && ({ var levelMap14: LevelMap = (this2._level == null ? null : this2._level.map); i2 >= 0 && i2 < levelMap14.wid && n22 >= 0 && n22 < levelMap14.hei && (levelMap14.collisions[i2 + n22 * levelMap14.wid] & 8 != 0 && (!(levelMap14.hasColl(i2, n22 + 1)) || ({ var probeY: Int = n22 - 1; i2 >= 0 && i2 < levelMap14.wid && probeY >= 0 && probeY < levelMap14.hei && levelMap14.collisions[i2 + probeY * levelMap14.wid] & 512 != 0; }))); });
                                        var flag23: Bool;
                                        if (!flag22) {
                                            var levelMap15: LevelMap = (this2._level == null ? null : this2._level.map);
                                            var pickLimit5: Int;
                                            pickLimit5 = cast(pickLimit, Int);
                                            var wid14: Int;
                                            var cellIdx: Int;
                                            cellIdx = i2 + n22 * levelMap15.wid;
                                            if (cellIdx >= levelMap15.fastSpots.length) {
                                                flag23 = false;
                                            } else {
                                                var fastSpots5: Array<Dynamic>;
                                                var fastSpot4: SpotFlags;
                                                fastSpot4 = levelMap15.fastSpots[cellIdx];
                                                if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag23 = true; } else { flag23 = false; }
                                            }
                                        } else {
                                            flag23 = true;
                                        }
                                        if (!flag23) {
                                            sightCheckCase2 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n21 - absDiff3;
                                        n21 = diff;
                                        if (diff < 0) {
                                            n22 += n23;
                                            n21 += diff3;
                                        }
                                    }
                                }
                                sightCheckCase = sightCheckCase2;
                            }
                        } else {
                            var n28: Int;
                            n28 = cx;
                            var n29: Int;
                            n29 = centerCy;
                            var n30: Int;
                            n30 = oCx;
                            var n31: Int;
                            n31 = oCenterCy;
                            var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(oCx, oCenterCy))) {
                                sightCheckCase = false;
                            } else {
                                var diff: Int;
                                diff = oCenterCy - centerCy;
                                var diff2: Int;
                                diff2 = oCx - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDiff2: Int;
                                absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                                var flag24: Bool;
                                flag24 = absDiff > absDiff2;
                                if (flag24) {
                                    n28 = centerCy;
                                    n29 = cx;
                                    n30 = oCenterCy;
                                    n31 = oCx;
                                }
                                if (n30 < n28) {
                                    var swapA: Int = n28;
                                    n28 = n30;
                                    n30 = swapA;
                                    var swapB: Int = n29;
                                    n29 = n31;
                                    n31 = swapB;
                                }
                                var diff3: Int;
                                diff3 = n30 - n28;
                                var diff4: Int;
                                diff4 = n31 - n29;
                                var absDiff3: Int;
                                absDiff3 = Math.floor((((diff4 < 0 ? -diff4 : diff4) : Int)));
                                var n39: Int;
                                n39 = Math.floor(diff3 / 2.0);
                                var n5: Int;
                                n5 = n29;
                                var n40: Int;
                                n40 = (n29 < n31 ? 1 : -1);
                                var sightCheckCase2: Bool;
                                sightCheckCase2 = true;
                                if (flag24) {
                                    for (i3 in n28...(n30 + 1)) {
                                        if (!isPositionEmptyWithoutOneWay(n5, i3)) {
                                            sightCheckCase2 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n39 - absDiff3;
                                        n39 = diff;
                                        if (diff < 0) {
                                            n5 += n40;
                                            n39 += diff3;
                                        }
                                    }
                                } else {
                                    for (i4 in n28...(n30 + 1)) {
                                        if (!isPositionEmptyWithoutOneWay(i4, n5)) {
                                            sightCheckCase2 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n39 - absDiff3;
                                        n39 = diff;
                                        if (diff < 0) {
                                            n5 += n40;
                                            n39 += diff3;
                                        }
                                    }
                                }
                                sightCheckCase = sightCheckCase2;
                            }
                        }
                    }
            } else {
                sightCheckCase = false;
            }
            if (sightCheckCase) {
                if (o.canBeHitBy(this)) {
                                        inf2 = inf;
                    props = inf2.props;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this.collector, inf2.props.power2, null);
                    a.addTag(9);
                    a.carrier = this;
                    tool.atk.AttackUtils.hit(a, o);
                    if (a.isSuccess()) {
                        o.bumpAwayFrom(this, null, null);
                    }
                }
            }
        }
        var propsDistance: Float = cast(inf.props.distance, Float);
        var propsPower: Dynamic = inf.props.power2;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (propsPower == null) {
            propsPower3 = 0.0;
        } else {
            switch (Type.typeof(propsPower)) {
                case TInt, TFloat:
                    propsPower3 = cast(propsPower, Float);
                case TBool:
                    propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var propsPower4: Array<Float> = propsPower;
                        if (propsPower4.length == 1) {
                            if (rangeDeterministic || Cdb.NO_RANDOM) {
                                propsPower3 = propsPower4[0];
                            } else {
                                var propsPower5: Float = propsPower4[0];
                                if (rangeRng == null) {
                                    value2 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed;
                                    value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value10: Float = propsPower5 * value2;
                                propsPower3 = ((Type.typeof(propsPower4[0]) == Type.ValueType.TInt ? Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) : value10) : Float);
                            }
                        } else {
                            if (rangeDeterministic) {
                                propsPower3 = (propsPower4[0] + propsPower4[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var propsPower6: Float = propsPower4[0];
                                    var hi: Float = propsPower4[1];
                                    propsPower3 = propsPower6 + Math.random() * (hi - propsPower6);
                                } else {
                                    var propsPower7: Float = propsPower4[0];
                                    var seed2: Float = (rangeRng.seed * 16807.0) % 2147483647.0;
                                    rangeRng.seed = seed2;
                                    propsPower3 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower4[1] - propsPower7);
                                }
                            }
                        }
                case TClass(String):
                            propsPower3 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower3 = 0.0;
            }
        }
        if (!(0.0 >= propsPower3) && this._level != null) {
            for (listCurrentQuadElement in this._level.listCurrentQuadElements) {
                if (listCurrentQuadElement == null) {
                    dist2 = 99999.0;
                } else {
                    if (listCurrentQuadElement == null) {
                        distSq = 99999.0;
                    } else {
                        var footK: Float = 0.020833333333333332;
                        var dxx: Float = this.cx + this.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                        var dyy: Float = this.cy + this.yr - footK * this.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - footK * listCurrentQuadElement.hei);
                        distSq = dxx * dxx + dyy * dyy;
                    }
                    dist2 = Math.sqrt(distSq);
                }
                if (dist2 < propsDistance) {
                    var intensityFromDist: Float = this.getIntensityFromDist(listCurrentQuadElement, propsDistance);
                    var baseDmg: Float = propsPower3 * intensityFromDist;
                    if (baseDmg <= 0.0) {
                        continue;
                    }
                    var is2: Bool = true;
                    if (this.parent != null) {
                        var this3: en.mob.boss.collector.CollectorBomb = this;
                        var parent: Entity = this3.parent;
                        is2 = Std.is(this3.parent, en.Hero);
                    }
                    if (is2) {
                        tool.atk.AttackUtils.createFromHeroAndHit(this.parent, baseDmg, null, listCurrentQuadElement);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(this.parent, baseDmg, null, listCurrentQuadElement);
                    }
                }
            }
        }
        return;
    };
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "ennemyGrenadeBoss");
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var hSprite: HSprite = new HSprite(Assets.gameElements, "ennemyGrenadeGlowBoss", 0);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_MAIN_FX);
        var glowPivot: SpritePivot = this.glow.pivot;
        glowPivot.centerFactorX = 0.5;
        glowPivot.centerFactorY = 0.5;
        glowPivot.usingFactor = true;
        glowPivot.isUndefined = false;
        this.glow.blendMode = h2d.BlendMode.Add;
        super.set_easeSpritePos(true);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.glow != null) {
            this.glow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var glow: HSprite = this.glow;
        if (glow != null && glow.parent != null) {
            glow.parent.removeChild(glow);
        }
        this.glow = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glow: HSprite = this.glow;
        glow.x = this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0;
        glow.y = this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0;
        this.glow.alpha = 0.7 + Math.random() * 0.30000000000000004;
        if (!this.cd.hasSetS("fxTick", 0.2, false)) {
            if (this.target == null) {
                this._level.fx.showGrenadeTarget(this, (this.cx + this.xr) * 24.0, (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) * 24 + 24, this.explosionRadius);
            } else {
                this._level.fx.showGrenadeTarget(this, this.target.x, this.target.y, this.explosionRadius);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.collector.CollectorBomb.__eclids;
    }
}
