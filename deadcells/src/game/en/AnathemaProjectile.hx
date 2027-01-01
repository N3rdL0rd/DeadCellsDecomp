// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetAudio;
import libs.data.SoundType;
import libs.heaps.slib.HSprite;
import tool.Weapon;

class AnathemaProjectile extends Entity {
    @:generated public static var __eclids: Array<Int> = [25512, 38538];

    public var weapon: tool.Weapon;
    public var infos: Data.Item;
    public var attackData: tool.atk.AttackData;
    public var originCx: Int;
    public var originCy: Int;
    public var lastCx: Int;
    public var lastCy: Int;
    public var isGoingDown: Bool;
    public var appliedCurse: Bool = false;
    public var canTouch: Bool;

    public function new(from: en.Hero, w: tool.Weapon, angle: Float) {
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        super.set_team(from._team);
        this.onScreenPadding = 400;
        var weaponItem: tool.InventItem = this.weapon.item;
        this.infos = (weaponItem.getItemData());
        this.radius = 0.5 * cast(this.infos.props.range, Float) * 24.0;
        this.hei = cast(this.infos.props.range, Float) * 24.0;
        super.setPosPixel(w.get_shootX(), w.get_shootY());
        this.lastCx = this.originCx = this.cx;
        this.lastCy = this.originCy = this.cy;
        this.updateStatus();
        this.dir = from.dir;
        this.set_canTouch(true);
        var speed: Null<Float> = this.infos.props.speed;
        this.dx = Math.cos(angle) * 0.9 * cast(speed, Float) * this.dir;
        this.dy = Math.sin(angle) * 0.9 * cast(speed, Float);
        this.isGoingDown = false;
        this.frict = 1.0;
        this.hasGravity = true;
        this.gravity = cast(this.infos.props.power, Float);
        this.collisionMode = CollisionMode.None;
        this.attackData = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        this.attackData.carrier = this;
        this.attackData.addTag(7);
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                super.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
        this.ignoreSlopes = true;
    }

    public function get_parentHero(): en.Hero {
        return (cast this.parent : en.Hero);
    }

    public function set_canTouch(v: Bool): Bool {
        if (v != this.canTouch && this.spr != null) {
            super.set_sprAlpha((v ? 1.0 : 0.3));
        }
        this.canTouch = v;
        return v;
    }

    public function updateStatus(): Void {
        var spot:Null<Int> = null;
        var caster:Entity = this;
        var lastCx = this.lastCx;
        var lastCy = this.lastCy;
        var cx = this.cx;
        var cy = this.cy;
        var levelMap: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
        var flag: Bool;
        if (levelMap == null) {
            flag = true;
        } else {
            var levelMap2: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(lastCx >= 0 && lastCx < levelMap2.wid && lastCy >= 0 && lastCy < levelMap2.hei && (!levelMap2.hasColl(lastCx, lastCy) || levelMap2.collisions[lastCx + lastCy * levelMap2.wid] & 4 != 0))) {
                levelMap3 = (this : en.AnathemaProjectile).getLevelMap();
                if (lastCx >= 0 && lastCx < levelMap3.wid && lastCy >= 0 && lastCy < levelMap3.hei) {
                    if (levelMap3.collisions[lastCx + lastCy * levelMap3.wid] & 8 != 0) {
                        if (levelMap3.hasColl(lastCx, lastCy + 1)) {
                            var rpAbove = lastCy - 1;
                            flag2 = lastCx >= 0 && lastCx < levelMap3.wid && rpAbove >= 0 && rpAbove < levelMap3.hei && levelMap3.collisions[lastCx + rpAbove * levelMap3.wid] & 512 != 0;
                        } else {
                            flag2 = true;
                        }
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
            } else flag2 = true;
            if (!flag2) {
                if (spot != null) {
                    var levelMap4: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                    var spot2: Int = cast(spot, Int);
                    var cellIdx: Int = lastCx + lastCy * levelMap4.wid;
                    if (cellIdx >= levelMap4.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                        flag = fastSpot != null && (31 < spot2 ? fastSpot.high : fastSpot.low) & 1 << spot2 != 0;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        }
        var flag4: Bool;
        if (flag) {
            var levelMap5: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
            var flag5: Bool;
            if (levelMap5 == null) {
                flag5 = true;
            } else {
                var levelMap6: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                var levelMap7: LevelMap;
                var flag6: Bool;
                if (!(cx >= 0 && cx < levelMap6.wid && cy >= 0 && cy < levelMap6.hei && (!levelMap6.hasColl(cx, cy) || levelMap6.collisions[cx + cy * levelMap6.wid] & 4 != 0))) {
                    levelMap7 = (this : en.AnathemaProjectile).getLevelMap();
                    if (cx >= 0 && cx < levelMap7.wid && cy >= 0 && cy < levelMap7.hei) {
                        if (levelMap7.collisions[cx + cy * levelMap7.wid] & 8 != 0) {
                            if (levelMap7.hasColl(cx, cy + 1)) {
                                var rpAbove3 = cy - 1;
                                flag6 = cx >= 0 && cx < levelMap7.wid && rpAbove3 >= 0 && rpAbove3 < levelMap7.hei && levelMap7.collisions[cx + rpAbove3 * levelMap7.wid] & 512 != 0;
                            } else {
                                flag6 = true;
                            }
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = false;
                    }
                } else flag6 = true;
                if (!flag6) {
                    if (spot != null) {
                        var levelMap8: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                        var spot3: Int = cast(spot, Int);
                        var cellIdx: Int = cx + cy * levelMap8.wid;
                        if (cellIdx >= levelMap8.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot2: SpotFlags = levelMap8.fastSpots[cellIdx];
                            flag5 = fastSpot2 != null && (31 < spot3 ? fastSpot2.high : fastSpot2.low) & 1 << spot3 != 0;
                        }
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
            }
            flag4 = !flag5;
        } else {
            flag4 = true;
        }
        var flag8: Bool;
        if (flag4) {
            flag8 = false;
        } else {
            var diff: Int = cy - lastCy;
            var diff2: Int = cx - lastCx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag9: Bool = absDiff > absDiff2;
            if (flag9) {
                var lastCx2: Int = lastCx;
                lastCx = lastCy;
                lastCy = lastCx2;
                var cx2: Int = cx;
                cx = cy;
                cy = cx2;
            }
            if (cx < lastCx) {
                var lastCx3: Int = lastCx;
                lastCx = cx;
                cx = lastCx3;
                var lastCy2: Int = lastCy;
                lastCy = cy;
                cy = lastCy2;
            }
            var diff3: Int = cx - lastCx;
            var diff4: Int = cy - lastCy;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n11: Int = Math.floor(diff3 / 2.0);
            var lastCy3: Int = lastCy;
            var n12: Int = (lastCy < cy ? 1 : -1);
            var flag10: Bool = true;
            if (flag9) {
                for (i in lastCx...(cx + 1)) {
                    var levelMap9: LevelMap = caster.getLevelMap();
                    var flag11: Bool;
                    if (levelMap9 == null) {
                        flag11 = true;
                    } else {
                        var levelMap10: LevelMap = caster.getLevelMap();
                        var levelMap11: LevelMap;
                        var flag12: Bool;
                        if (!(lastCy3 >= 0 && lastCy3 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (!levelMap10.hasColl(lastCy3, i) || levelMap10.collisions[lastCy3 + i * levelMap10.wid] & 4 != 0))) {
                            levelMap11 = caster.getLevelMap();
                            if (lastCy3 >= 0 && lastCy3 < levelMap11.wid && i >= 0 && i < levelMap11.hei) {
                                if (levelMap11.collisions[lastCy3 + i * levelMap11.wid] & 8 != 0) {
                                    if (levelMap11.hasColl(lastCy3, i + 1)) {
                                        var rpAbove5 = i - 1;
                                        flag12 = lastCy3 >= 0 && lastCy3 < levelMap11.wid && rpAbove5 >= 0 && rpAbove5 < levelMap11.hei && levelMap11.collisions[lastCy3 + rpAbove5 * levelMap11.wid] & 512 != 0;
                                    } else {
                                        flag12 = true;
                                    }
                                } else {
                                    flag12 = false;
                                }
                            } else {
                                flag12 = false;
                            }
                        } else flag12 = true;
                        if (!flag12) {
                            if (spot != null) {
                                var levelMap12: LevelMap = caster.getLevelMap();
                                var spot4: Int = cast(spot, Int);
                                var cellIdx: Int = lastCy3 + i * levelMap12.wid;
                                if (cellIdx >= levelMap12.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpot3: SpotFlags = levelMap12.fastSpots[cellIdx];
                                    flag11 = fastSpot3 != null && (31 < spot4 ? fastSpot3.high : fastSpot3.low) & 1 << spot4 != 0;
                                }
                            } else {
                                flag11 = false;
                            }
                        } else {
                            flag11 = true;
                        }
                    }
                    if (!flag11) {
                        flag10 = false;
                        break;
                    }
                    var diff: Int = n11 - absDiff4;
                    n11 = diff;
                    if (diff < 0) {
                        lastCy3 += n12;
                        n11 += diff3;
                    }
                }
            } else {
                for (i2 in lastCx...(cx + 1)) {
                    var levelMap13: LevelMap = caster.getLevelMap();
                    var flag14: Bool;
                    if (levelMap13 == null) {
                        flag14 = true;
                    } else {
                        var levelMap14: LevelMap = caster.getLevelMap();
                        var levelMap15: LevelMap;
                        var flag15: Bool;
                        if (!(i2 >= 0 && i2 < levelMap14.wid && lastCy3 >= 0 && lastCy3 < levelMap14.hei && (!levelMap14.hasColl(i2, lastCy3) || levelMap14.collisions[i2 + lastCy3 * levelMap14.wid] & 4 != 0))) {
                            levelMap15 = caster.getLevelMap();
                            if (i2 >= 0 && i2 < levelMap15.wid && lastCy3 >= 0 && lastCy3 < levelMap15.hei) {
                                if (levelMap15.collisions[i2 + lastCy3 * levelMap15.wid] & 8 != 0) {
                                    if (levelMap15.hasColl(i2, lastCy3 + 1)) {
                                        var rpAbove7 = lastCy3 - 1;
                                        flag15 = i2 >= 0 && i2 < levelMap15.wid && rpAbove7 >= 0 && rpAbove7 < levelMap15.hei && levelMap15.collisions[i2 + rpAbove7 * levelMap15.wid] & 512 != 0;
                                    } else {
                                        flag15 = true;
                                    }
                                } else {
                                    flag15 = false;
                                }
                            } else {
                                flag15 = false;
                            }
                        } else flag15 = true;
                        if (!flag15) {
                            if (spot != null) {
                                var levelMap16: LevelMap = caster.getLevelMap();
                                var spot5: Int = cast(spot, Int);
                                var cellIdx: Int = i2 + lastCy3 * levelMap16.wid;
                                if (cellIdx >= levelMap16.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    var fastSpot4: SpotFlags = levelMap16.fastSpots[cellIdx];
                                    flag14 = fastSpot4 != null && (31 < spot5 ? fastSpot4.high : fastSpot4.low) & 1 << spot5 != 0;
                                }
                            } else {
                                flag14 = false;
                            }
                        } else {
                            flag14 = true;
                        }
                    }
                    if (!flag14) {
                        flag10 = false;
                        break;
                    }
                    var diff: Int = n11 - absDiff4;
                    n11 = diff;
                    if (diff < 0) {
                        lastCy3 += n12;
                        n11 += diff3;
                    }
                }
            }
            flag8 = flag10;
        }
        var hardColl: Bool = !flag8;
        this.lastCx = this.cx;
        this.lastCy = this.cy;
        if (this.canTouch && hardColl) {
            this.set_canTouch(false);
        } else {
            if (!this.canTouch && !hardColl) {
                var spot:Null<Int> = null;
                var caster:Entity = this;
                var lastCx = this.originCx;
                var lastCy = this.originCy;
                var cx = this.cx;
                var cy = this.cy;
                var levelMap: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                var flag: Bool;
                if (levelMap == null) {
                    flag = true;
                } else {
                    var levelMap2: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(lastCx >= 0 && lastCx < levelMap2.wid && lastCy >= 0 && lastCy < levelMap2.hei && (!levelMap2.hasColl(lastCx, lastCy) || levelMap2.collisions[lastCx + lastCy * levelMap2.wid] & 4 != 0))) {
                        levelMap3 = (this : en.AnathemaProjectile).getLevelMap();
                        if (lastCx >= 0 && lastCx < levelMap3.wid && lastCy >= 0 && lastCy < levelMap3.hei) {
                            if (levelMap3.collisions[lastCx + lastCy * levelMap3.wid] & 8 != 0) {
                                if (levelMap3.hasColl(lastCx, lastCy + 1)) {
                                    var rpAbove = lastCy - 1;
                                    flag2 = lastCx >= 0 && lastCx < levelMap3.wid && rpAbove >= 0 && rpAbove < levelMap3.hei && levelMap3.collisions[lastCx + rpAbove * levelMap3.wid] & 512 != 0;
                                } else {
                                    flag2 = true;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else flag2 = true;
                    if (!flag2) {
                        if (spot != null) {
                            var levelMap4: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                            var spot2: Int = cast(spot, Int);
                            var cellIdx: Int = lastCx + lastCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[cellIdx];
                                flag = fastSpot != null && (31 < spot2 ? fastSpot.high : fastSpot.low) & 1 << spot2 != 0;
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = true;
                    }
                }
                var flag4: Bool;
                if (flag) {
                    var levelMap5: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                    var flag5: Bool;
                    if (levelMap5 == null) {
                        flag5 = true;
                    } else {
                        var levelMap6: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                        var levelMap7: LevelMap;
                        var flag6: Bool;
                        if (!(cx >= 0 && cx < levelMap6.wid && cy >= 0 && cy < levelMap6.hei && (!levelMap6.hasColl(cx, cy) || levelMap6.collisions[cx + cy * levelMap6.wid] & 4 != 0))) {
                            levelMap7 = (this : en.AnathemaProjectile).getLevelMap();
                            if (cx >= 0 && cx < levelMap7.wid && cy >= 0 && cy < levelMap7.hei) {
                                if (levelMap7.collisions[cx + cy * levelMap7.wid] & 8 != 0) {
                                    if (levelMap7.hasColl(cx, cy + 1)) {
                                        var rpAbove3 = cy - 1;
                                        flag6 = cx >= 0 && cx < levelMap7.wid && rpAbove3 >= 0 && rpAbove3 < levelMap7.hei && levelMap7.collisions[cx + rpAbove3 * levelMap7.wid] & 512 != 0;
                                    } else {
                                        flag6 = true;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else flag6 = true;
                        if (!flag6) {
                            if (spot != null) {
                                var levelMap8: LevelMap = (this : en.AnathemaProjectile).getLevelMap();
                                var spot3: Int = cast(spot, Int);
                                var cellIdx: Int = cx + cy * levelMap8.wid;
                                if (cellIdx >= levelMap8.fastSpots.length) {
                                    flag5 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap8.fastSpots[cellIdx];
                                    flag5 = fastSpot2 != null && (31 < spot3 ? fastSpot2.high : fastSpot2.low) & 1 << spot3 != 0;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                    }
                    flag4 = !flag5;
                } else {
                    flag4 = true;
                }
                var flag8: Bool;
                if (flag4) {
                    flag8 = false;
                } else {
                    var diff: Int = cy - lastCy;
                    var diff2: Int = cx - lastCx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var flag9: Bool = absDiff > absDiff2;
                    if (flag9) {
                        var lastCx2: Int = lastCx;
                        lastCx = lastCy;
                        lastCy = lastCx2;
                        var cx2: Int = cx;
                        cx = cy;
                        cy = cx2;
                    }
                    if (cx < lastCx) {
                        var lastCx3: Int = lastCx;
                        lastCx = cx;
                        cx = lastCx3;
                        var lastCy2: Int = lastCy;
                        lastCy = cy;
                        cy = lastCy2;
                    }
                    var diff3: Int = cx - lastCx;
                    var diff4: Int = cy - lastCy;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var n11: Int = Math.floor(diff3 / 2.0);
                    var lastCy3: Int = lastCy;
                    var n12: Int = (lastCy < cy ? 1 : -1);
                    var flag10: Bool = true;
                    if (flag9) {
                        for (i in lastCx...(cx + 1)) {
                            var levelMap9: LevelMap = caster.getLevelMap();
                            var flag11: Bool;
                            if (levelMap9 == null) {
                                flag11 = true;
                            } else {
                                var levelMap10: LevelMap = caster.getLevelMap();
                                var levelMap11: LevelMap;
                                var flag12: Bool;
                                if (!(lastCy3 >= 0 && lastCy3 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (!levelMap10.hasColl(lastCy3, i) || levelMap10.collisions[lastCy3 + i * levelMap10.wid] & 4 != 0))) {
                                    levelMap11 = caster.getLevelMap();
                                    if (lastCy3 >= 0 && lastCy3 < levelMap11.wid && i >= 0 && i < levelMap11.hei) {
                                        if (levelMap11.collisions[lastCy3 + i * levelMap11.wid] & 8 != 0) {
                                            if (levelMap11.hasColl(lastCy3, i + 1)) {
                                                var rpAbove5 = i - 1;
                                                flag12 = lastCy3 >= 0 && lastCy3 < levelMap11.wid && rpAbove5 >= 0 && rpAbove5 < levelMap11.hei && levelMap11.collisions[lastCy3 + rpAbove5 * levelMap11.wid] & 512 != 0;
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else flag12 = true;
                                if (!flag12) {
                                    if (spot != null) {
                                        var levelMap12: LevelMap = caster.getLevelMap();
                                        var spot4: Int = cast(spot, Int);
                                        var cellIdx: Int = lastCy3 + i * levelMap12.wid;
                                        if (cellIdx >= levelMap12.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap12.fastSpots[cellIdx];
                                            flag11 = fastSpot3 != null
                                                && (31 < spot4 ? fastSpot3.high : fastSpot3.low) & 1 << spot4 != 0;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                            }
                            if (!flag11) {
                                flag10 = false;
                                break;
                            }
                            var diff: Int = n11 - absDiff4;
                            n11 = diff;
                            if (diff < 0) {
                                lastCy3 += n12;
                                n11 += diff3;
                            }
                        }
                    } else {
                        for (i2 in lastCx...(cx + 1)) {
                            var levelMap13: LevelMap = caster.getLevelMap();
                            var flag14: Bool;
                            if (levelMap13 == null) {
                                flag14 = true;
                            } else {
                                var levelMap14: LevelMap = caster.getLevelMap();
                                var levelMap15: LevelMap;
                                var flag15: Bool;
                                if (!(i2 >= 0 && i2 < levelMap14.wid && lastCy3 >= 0 && lastCy3 < levelMap14.hei && (!levelMap14.hasColl(i2, lastCy3) || levelMap14.collisions[i2 + lastCy3 * levelMap14.wid] & 4 != 0))) {
                                    levelMap15 = caster.getLevelMap();
                                    if (i2 >= 0 && i2 < levelMap15.wid && lastCy3 >= 0 && lastCy3 < levelMap15.hei) {
                                        if (levelMap15.collisions[i2 + lastCy3 * levelMap15.wid] & 8 != 0) {
                                            if (levelMap15.hasColl(i2, lastCy3 + 1)) {
                                                var rpAbove7 = lastCy3 - 1;
                                                flag15 = i2 >= 0 && i2 < levelMap15.wid && rpAbove7 >= 0 && rpAbove7 < levelMap15.hei && levelMap15.collisions[i2 + rpAbove7 * levelMap15.wid] & 512 != 0;
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    } else {
                                        flag15 = false;
                                    }
                                } else flag15 = true;
                                if (!flag15) {
                                    if (spot != null) {
                                        var levelMap16: LevelMap = caster.getLevelMap();
                                        var spot5: Int = cast(spot, Int);
                                        var cellIdx: Int = i2 + lastCy3 * levelMap16.wid;
                                        if (cellIdx >= levelMap16.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap16.fastSpots[cellIdx];
                                            flag14 = fastSpot4 != null
                                                && (31 < spot5 ? fastSpot4.high : fastSpot4.low) & 1 << spot5 != 0;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = true;
                                }
                            }
                            if (!flag14) {
                                flag10 = false;
                                break;
                            }
                            var diff: Int = n11 - absDiff4;
                            n11 = diff;
                            if (diff < 0) {
                                lastCy3 += n12;
                                n11 += diff3;
                            }
                        }
                    }
                    flag8 = flag10;
                }
                if (flag8) {
                    this.set_canTouch(true);
                }
            }
        }
        var normal: CollisionMode;
        if (this.isGoingDown && this.canTouch) {
            normal = CollisionMode.Normal;
        } else {
            normal = CollisionMode.None;
        }
        this.collisionMode = normal;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "skullArrow", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Add;
        var propsColor: Int = cast(this.infos.props.color, Int);
        this.spr.colorize(propsColor);
        super.removeAllLights(true);
        super.createLight(cast(this.infos.props.color, Int), 2.5, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.explode();
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        this.explode();
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var flag: Bool;
        if (this.canTouch) {
            flag = this.sightCheck(e);
        } else {
            flag = false;
        }
        if (flag) {
            this.onTouchValidEntity(e);
        }
    }

    public function onTouchValidEntity(e: Entity): Void {
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable) {
            tool.atk.AttackUtils.hit(this.attackData, e);
            if (this.attackData.isSuccess() && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob()) {
                if (this.weapon.item.hasAffix("FakeBlood") && e.life <= 0) {
                    this.appliedCurse = true;
                }
                this.tryApplyCurse();
            }
            this._level.viewport.shakeS(0.2, 0.2, 0.2);
            this.explode();
        }
    }

    public function explode(): Void {
        if (this.destroyed) {
            return;
        }
        var r: Null<Float> = this.infos.props.distance;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(r, Float), cast(this.infos.props.color, Int), cast(this.infos.props.color2, Int));
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.infos.props.color, Int), 24.0 * cast(r, Float) * 2.0, cast 2, null, null);
        var value: Null<Float> = 0.1;
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(cast(this.infos.props.color, Int), cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(r, Float), null);
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        var attacks: Array<{ var a: tool.atk.AttackData; var target: Entity; }> = ([] : Array<{ var a: tool.atk.AttackData; var target: Entity; }>);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        a.overrideBaseDamage(this.infos.props.dps);
        for (target in targets) {
            tool.atk.AttackUtils.hit(a, target);
            attacks.push({ a: a, target: target });
            target.bump((target == null ? this.dir : ((this.cx + this.xr) * 24.0 > (target.cx + target.xr) * 24.0 ? -1 : 1)) * (if (a.isSuccess()) 0.3 else 0.1), 0.0, null);
        }
        if (!this.appliedCurse && attacks.length > 0) {
            var oneDied: Bool = false;
            for (attack in attacks) {
                if (attack.a.isSuccess() && Std.is(attack.target, en.Mob) && !(cast attack.target : en.Mob).isTrashMob()) {
                    if (attack.target.life <= 0) {
                        oneDied = true;
                    }
                    if (!this.weapon.item.hasAffix("FakeBlood")) {
                        this.tryApplyCurse();
                        break;
                    }
                }
            }
            if (!oneDied && this.weapon.item.hasAffix("FakeBlood")) {
                this.tryApplyCurse();
            }
        }
        this._level.lAudio.playEventAt(Audio.a.get("anathema_explosion", SoundType.Weapon), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        super.destroy();
    }

    public function tryApplyCurse(): Void {
        if (!this.appliedCurse) {
            this.appliedCurse = true;
            this.get_parentHero().curse(cast(this.infos.props.count, Int), null, true, true);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.dy > 0.0 && !this.isGoingDown) {
            this.isGoingDown = true;
        }
        if (this.cx != this.lastCx || this.cy != this.lastCy) {
            this.updateStatus();
        }
        if (!this.isOnScreen) {
            super.destroy();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.dx != 0.0 || this.dy != 0.0) {
            var spr2: HSprite = this.spr;
            var rotation: Float = Math.atan2(this.dy, this.dx);
            spr2.rotation = rotation;
            var spr3: HSprite = this.spr;
            spr3.scaleX = 1.0;
            if (this.dir > 0) {
                var spr4: HSprite = this.spr;
                spr4.scaleY = -1.0;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("tail")) {
            flag = true;
        } else {
            cd2.setF("tail", frames, false);
            flag = false;
        }
        if (!flag && this.canTouch) {
            this._level.fx.tailAnathema(this, cast(this.infos.props.color, Int), cast(this.infos.props.color2, Int));
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.AnathemaProjectile.__eclids;
    }
}
