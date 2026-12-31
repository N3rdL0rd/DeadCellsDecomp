// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;

class FireBall extends en.Bullet {
    public static var __eclids: Array<Int> = [64847, 1428, 38538];

    public var legAffixRadius: Int;
    public var legAffixMult: Float;
    public var legDmgMult: Float = 1.0;
    public var useAreaFire: Bool = false;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        super(from, atk, ang, spd, null);
        this.radius = 14.399999999999999;
        var inf: Rows.AffixRow = Data.affix.byId.get("FireVacuum");
        this.legAffixRadius = Std.int(cast(inf.props.radius, Float));
        this.legAffixMult = cast(inf.props.prct, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "bodyPart", 0.5, 0.5, Const.DP_ROOM_MAIN, null, null, null);
        var sprColor: h3d.Vector = this.spr.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var color: Int = Std.int(cast(value, Float) * 255.0) << 24 | 4133906;
        sprColor.x = (color >> 16 & 255) / 255.0;
        sprColor.y = (color >> 8 & 255) / 255.0;
        sprColor.z = (color & 255) / 255.0;
        sprColor.w = (color >>> 24) / 255.0;
        var value2: Null<Float> = cast 4;
        if (value2 == null) {
            value2 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(14097169, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function vanish(): Void {
        this._level.fx.fireBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.destroy();
    }

    public override function onStep(): Void {
        super.onStep();
        if (this.useAreaFire && !this.cd.hasSetF("FireVacuumTick", 0.1 * this.cd.baseFps, false) && !this.destroyed) {
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(this.legAffixRadius), function(x: Int, y: Int) {
        var toolCdInst: tool.Cooldown.ToolCdInst;
        var get2: Bool;
        var levelMap: LevelMap;
        var flag: Bool;
        var flag2: Bool;
        var n: Bool;
        var n2: Bool;
        var n3: Bool;
        var effect: tool.LevelAreaAffect;
        var ignoreOneWay: Bool = false;
        var ignoreSpotType: Null<Int> = null;
        var self: Entity = this;
        var cx: Int = this.cx;
        var cy: Int = this.cy;
        var n4: Int = x;
        var n5: Int = y;
        var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
        var flag3: Bool;
        if (levelMap2 == null) {
            flag3 = true;
        } else {
            var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
            var levelMap: LevelMap;
            var flag: Bool;
            flag = (cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei) && (!(levelMap3.hasColl(cx, cy) && levelMap3.collisions[cx + cy * levelMap3.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap = (self._level == null ? null : self._level.map); cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && (levelMap.collisions[cx + cy * levelMap.wid] & 8 != 0 && (!(levelMap.hasColl(cx, cy + 1)) || ({ var probeY: Int = cy - 1; cx >= 0 && cx < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[cx + probeY * levelMap.wid] & 512 != 0; }))); }));
            if (!flag) {
                if (ignoreSpotType != null) {
                    var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
                    var ignoreSpotType2: Int;
                    ignoreSpotType2 = cast(ignoreSpotType, Int);
                    var cellIdx: Int;
                    cellIdx = cx + cy * levelMap4.wid;
                    if (cellIdx >= levelMap4.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot: SpotFlags;
                        fastSpot = levelMap4.fastSpots[cellIdx];
                        var flag4: Bool;
                        if (fastSpot != null && (ignoreSpotType2 > 31 ? fastSpot.high : fastSpot.low) & 1 << ignoreSpotType2 != 0) { flag4 = true; } else { flag4 = false; }
                        flag3 = flag4;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
        }
        var flag5: Bool;
        if (flag3) {
            var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
            var flag6: Bool;
            if (levelMap5 == null) {
                flag6 = true;
            } else {
                var levelMap6: LevelMap = (self._level == null ? null : self._level.map);
                var levelMap7: LevelMap;
                var flag2: Bool;
                flag2 = (x >= 0 && x < levelMap6.wid && y >= 0 && y < levelMap6.hei) && (!(levelMap6.hasColl(x, y) && levelMap6.collisions[x + y * levelMap6.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap7 = (self._level == null ? null : self._level.map); x >= 0 && x < levelMap7.wid && y >= 0 && y < levelMap7.hei && (levelMap7.collisions[x + y * levelMap7.wid] & 8 != 0 && (!(levelMap7.hasColl(x, y + 1)) || ({ var probeY: Int = y - 1; x >= 0 && x < levelMap7.wid && probeY >= 0 && probeY < levelMap7.hei && levelMap7.collisions[x + probeY * levelMap7.wid] & 512 != 0; }))); }));
                if (!flag2) {
                    if (ignoreSpotType != null) {
                        var levelMap8: LevelMap = (self._level == null ? null : self._level.map);
                        var ignoreSpotType3: Int;
                        ignoreSpotType3 = cast(ignoreSpotType, Int);
                        var cellIdx: Int;
                        cellIdx = x + y * levelMap8.wid;
                        if (cellIdx >= levelMap8.fastSpots.length) {
                            flag6 = false;
                        } else {
                            var fastSpot2: SpotFlags;
                            fastSpot2 = levelMap8.fastSpots[cellIdx];
                            var flag7: Bool;
                            if (fastSpot2 != null && (ignoreSpotType3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << ignoreSpotType3 != 0) { flag7 = true; } else { flag7 = false; }
                            flag6 = flag7;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = true;
                }
            }
            flag5 = !flag6;
        } else {
            flag5 = true;
        }
var n3: Bool;
        if (flag5) {
            n3 = false;
        } else {
        var dy: Int = y - cy;
        var dx: Int = x - cx;
        var absDy: Int = (dy < 0 ? -dy : dy);
        var absDx: Int = (dx < 0 ? -dx : dx);
        var steep: Bool = absDy > absDx;
        if (steep) {
            var cx2: Int = cx;
            cx = cy;
            cy = cx2;
            n4 = y;
            n5 = x;
        }
        if (n4 < cx) {
            var cx2: Int = cx;
            cx = n4;
            n4 = cx2;
            var cy2: Int = cy;
            cy = n5;
            n5 = cy2;
        }
        var diff: Int = n4 - cx;
        var diff2: Int = n5 - cy;
        var absDiff: Int = (diff2 < 0 ? -diff2 : diff2);
        var absDiff2: Int = Math.floor(absDiff);
        var n14: Int = Math.floor(diff / 2.0);
        var cy3: Int = cy;
        var n15: Int = (cy < n5 ? 1 : -1);
        var flag9: Bool = true;
        if (steep) {
            for (i in cx...n4 + 1) {
                var levelMap9: LevelMap = (self._level == null ? null : self._level.map);
                var flag10: Bool;
                if (levelMap9 == null) {
                    flag10 = true;
                } else {
                    var levelMap10: LevelMap = (self._level == null ? null : self._level.map);
                    var levelMap11: LevelMap;
                    var flag11: Bool;
                    flag11 = (cy3 >= 0 && cy3 < levelMap10.wid && i >= 0 && i < levelMap10.hei) && (!(levelMap10.hasColl(cy3, i) && levelMap10.collisions[cy3 + i * levelMap10.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap11 = (self._level == null ? null : self._level.map); cy3 >= 0 && cy3 < levelMap11.wid && i >= 0 && i < levelMap11.hei && (levelMap11.collisions[cy3 + i * levelMap11.wid] & 8 != 0 && (!(levelMap11.hasColl(cy3, i + 1)) || ({ var probeY: Int = i - 1; cy3 >= 0 && cy3 < levelMap11.wid && probeY >= 0 && probeY < levelMap11.hei && levelMap11.collisions[cy3 + probeY * levelMap11.wid] & 512 != 0; }))); }));
                    if (!flag11) {
                        if (ignoreSpotType != null) {
                            var levelMap12: LevelMap = (self._level == null ? null : self._level.map);
                            var ignoreSpotType4: Int;
                            ignoreSpotType4 = cast(ignoreSpotType, Int);
                            var cellIdx: Int;
                            cellIdx = cy3 + i * levelMap12.wid;
                            if (cellIdx >= levelMap12.fastSpots.length) {
                                flag10 = false;
                            } else {
                                var fastSpot3: SpotFlags;
                                fastSpot3 = levelMap12.fastSpots[cellIdx];
                                var flag12: Bool;
                                if (fastSpot3 != null && (ignoreSpotType4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << ignoreSpotType4 != 0) { flag12 = true; } else { flag12 = false; }
                                flag10 = flag12;
                            }
                        } else {
                            flag10 = false;
                        }
                    } else {
                        flag10 = true;
                    }
                }
                if (!flag10) {
                    flag9 = false;
                    break;
                }
                var diff2: Int;
                diff2 = n14 - absDiff2;
                n14 = diff2;
                if (diff2 < 0) {
                    cy3 += n15;
                    n14 += diff;
                }
            }
        } else {
            for (i2 in cx...n4 + 1) {
                var levelMap13: LevelMap = (self._level == null ? null : self._level.map);
                var flag13: Bool;
                if (levelMap13 == null) {
                    flag13 = true;
                } else {
                    var levelMap14: LevelMap = (self._level == null ? null : self._level.map);
                    var levelMap15: LevelMap;
                    var flag14: Bool;
                    flag14 = (i2 >= 0 && i2 < levelMap14.wid && cy3 >= 0 && cy3 < levelMap14.hei) && (!(levelMap14.hasColl(i2, cy3) && levelMap14.collisions[i2 + cy3 * levelMap14.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap15 = (self._level == null ? null : self._level.map); i2 >= 0 && i2 < levelMap15.wid && cy3 >= 0 && cy3 < levelMap15.hei && (levelMap15.collisions[i2 + cy3 * levelMap15.wid] & 8 != 0 && (!(levelMap15.hasColl(i2, cy3 + 1)) || ({ var probeY: Int = cy3 - 1; i2 >= 0 && i2 < levelMap15.wid && probeY >= 0 && probeY < levelMap15.hei && levelMap15.collisions[i2 + probeY * levelMap15.wid] & 512 != 0; }))); }));
                    if (!flag14) {
                        if (ignoreSpotType != null) {
                            var levelMap16: LevelMap = (self._level == null ? null : self._level.map);
                            var ignoreSpotType5: Int;
                            ignoreSpotType5 = cast(ignoreSpotType, Int);
                            var cellIdx: Int;
                            cellIdx = i2 + cy3 * levelMap16.wid;
                            if (cellIdx >= levelMap16.fastSpots.length) {
                                flag13 = false;
                            } else {
                                var fastSpot4: SpotFlags;
                                fastSpot4 = levelMap16.fastSpots[cellIdx];
                                var flag15: Bool;
                                if (fastSpot4 != null && (ignoreSpotType5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << ignoreSpotType5 != 0) { flag15 = true; } else { flag15 = false; }
                                flag13 = flag15;
                            }
                        } else {
                            flag13 = false;
                        }
                    } else {
                        flag13 = true;
                    }
                }
                if (!flag13) {
                    flag9 = false;
                    break;
                }
                var diff2: Int;
                diff2 = n14 - absDiff2;
                n14 = diff2;
                if (diff2 < 0) {
                    cy3 += n15;
                    n14 += diff;
                }
            }
        }
            n3 = flag9;
        }

        if (n3) {
            var level2: pr.Level = this._level;
            var owner = level2.map;
            if (x >= 0 && x < owner.wid && y >= 0 && y < owner.hei) {
                effect = level2.fastAoeAccess[x + y * level2.map.wid];
            } else {
                effect = null;
            }
            if (effect != null && effect.a == 88 && effect.frames > 0.0) {
                effect.setDurationS(0.0);
                this._level.fx.fireVacuum(x * 24, y * 24, this.cx * 24, this.cy * 24, 16777215, 13369344);
                var atk: tool.atk.AttackData = this.atk;
                this.legDmgMult += this.legAffixMult;
                atk.dmgMultiplier += this.legAffixMult;
                atk.setTag(2, this.legDmgMult >= 2.0);
                atk.critMul = 0.75;
                this.maxDist += 12.0;
                var value: Float = (this.sprScaleX + this.sprScaleY) * 0.5 + this.legAffixMult / 2.0;
                var value2: Float = (value < 0.0 ? 0.0 : (value > 3.0 ? 3.0 : value));
                this.sprScaleY = value2;
                this.sprScaleX = value2;
                this._level.fx.fireBall(this, (this.sprScaleX + this.sprScaleY) * 0.5);
            }
        }
    });
        }
    }

    public override function playBlockSound(): Void {
        var lAudio: LevelAudio = this._level.lAudio;
        lAudio.playEventAt(hxd.Res.sfx.env.hit_fire, (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.hasSetF("fx", 0.03 * this.cd.baseFps, false)) {
            this._level.fx.fireBall(this, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.FireBall.__eclids;
    }
}
