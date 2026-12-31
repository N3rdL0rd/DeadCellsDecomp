// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetAudio;
import libs.data.SoundType;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;

class AnathemaProjectile extends Entity {
    @:generated public static var __eclids: Array<Int> = [25512, 38538];

    public var weapon: tool.Cooldown.Weapon;
    public var infos: Rows.ItemRow2;
    public var attackData: tool.atk.AttackData;
    public var originCx: Int;
    public var originCy: Int;
    public var lastCx: Int;
    public var lastCy: Int;
    public var isGoingDown: Bool;
    public var appliedCurse: Bool = false;
    public var canTouch: Bool;

    public function new(from: en.Hero, w: tool.Cooldown.Weapon, angle: Float) {
        var enumParam: String;
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        super.set_team(from._team);
        this.onScreenPadding = 400;
        var weaponItem: tool.InventItem = this.weapon.item;
        if (weaponItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = weaponItem.kind;
            switch (kind) {
                case Weapon(enumParam111):
                    enumParam = enumParam111;
                case Active(enumParam112):
                    enumParam = enumParam112;
                case Talisman(enumParam113):
                    enumParam = enumParam113;
                case BagItem(enumParam114):
                    enumParam = enumParam114;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam115):
                    enumParam = enumParam115;
                case PreciousLoot(enumParam116):
                    enumParam = enumParam116;
                case Meta(enumParam117):
                    enumParam = enumParam117;
                case Perk(enumParam118):
                    enumParam = enumParam118;
                case Skin(enumParam119):
                    enumParam = enumParam119;
                case Head(enumParam120):
                    enumParam = enumParam120;
                case Aspect(enumParam121):
                    enumParam = enumParam121;
                case BossRushStatueUnlock(enumParam122):
                    enumParam = enumParam122;
            }
            weaponItem._itemData = dataItem.byId.get(enumParam);
        }
        this.infos = (cast weaponItem._itemData);
        this.radius = 0.5 * cast(this.infos.props.range, Float) * 24.0;
        this.hei = cast(this.infos.props.range, Float) * 24.0;
        super.setPosPixel(w.get_shootX(), w.get_shootY());
        this.lastCx = this.originCx = this.cx;
        this.lastCy = this.originCy = this.cy;
        this.updateStatus();
        var dir: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
        var levelMap: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
        var flag: Bool;
        if (levelMap == null) {
            flag = true;
        } else {
            var levelMap2: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
            var levelMap3: LevelMap;
            var flag2: Bool;
            if (!(lastCx >= 0 && lastCx < levelMap2.wid && lastCy >= 0 && lastCy < levelMap2.hei && (!levelMap2.hasColl(lastCx, lastCy) || levelMap2.collisions[lastCx + lastCy * levelMap2.wid] & 4 != 0))) {
                if ((this : en.AnathemaProjectile)._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = (this : en.AnathemaProjectile)._level.map;
                }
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
                    var levelMap4: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                    var spot2: Int = cast(spot, Int);
                    var n: Int = lastCx + lastCy * levelMap4.wid;
                    if (n >= levelMap4.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap4.fastSpots[n];
                        var flag3: Bool;
                        if (fastSpot != null && (31 < spot2 ? fastSpot.high : fastSpot.low) & 1 << spot2 != 0) { flag3 = true; } else { flag3 = false; }
                        flag = flag3;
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
            var levelMap5: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
            var flag5: Bool;
            if (levelMap5 == null) {
                flag5 = true;
            } else {
                var levelMap6: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                var levelMap7: LevelMap;
                var flag6: Bool;
                if (!(cx >= 0 && cx < levelMap6.wid && cy >= 0 && cy < levelMap6.hei && (!levelMap6.hasColl(cx, cy) || levelMap6.collisions[cx + cy * levelMap6.wid] & 4 != 0))) {
                    if ((this : en.AnathemaProjectile)._level == null) {
                        levelMap7 = null;
                    } else {
                        levelMap7 = (this : en.AnathemaProjectile)._level.map;
                    }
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
                        var levelMap8: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                        var spot3: Int = cast(spot, Int);
                        var n2: Int = cx + cy * levelMap8.wid;
                        if (n2 >= levelMap8.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot2: SpotFlags = levelMap8.fastSpots[n2];
                            var flag7: Bool;
                            if (fastSpot2 != null && (31 < spot3 ? fastSpot2.high : fastSpot2.low) & 1 << spot3 != 0) { flag7 = true; } else { flag7 = false; }
                            flag5 = flag7;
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
            var n3: Int = cy - lastCy;
            var n4: Int = cx - lastCx;
            var n5: Int = (n3 < 0 ? -n3 : n3);
            var n6: Int = (n4 < 0 ? -n4 : n4);
            var flag9: Bool = n5 > n6;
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
            var n7: Int = cx - lastCx;
            var n8: Int = cy - lastCy;
            var n9: Int = (n8 < 0 ? -n8 : n8);
            var n10: Int = Math.floor(n9);
            var n11: Int = Math.floor(n7 / 2.0);
            var lastCy3: Int = lastCy;
            var n12: Int = (lastCy < cy ? 1 : -1);
            var flag10: Bool = true;
            if (flag9) {
                for (i in lastCx...(cx + 1)) {
                    var levelMap9: LevelMap = (caster._level == null ? null : caster._level.map);
                    var flag11: Bool;
                    if (levelMap9 == null) {
                        flag11 = true;
                    } else {
                        var levelMap10: LevelMap = (caster._level == null ? null : caster._level.map);
                        var levelMap11: LevelMap;
                        var flag12: Bool;
                        if (!(lastCy3 >= 0 && lastCy3 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (!levelMap10.hasColl(lastCy3, i) || levelMap10.collisions[lastCy3 + i * levelMap10.wid] & 4 != 0))) {
                            if (caster._level == null) {
                                levelMap11 = null;
                            } else {
                                levelMap11 = caster._level.map;
                            }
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
                                var levelMap12: LevelMap = (caster._level == null ? null : caster._level.map);
                                var spot4: Int = cast(spot, Int);
                                var n13: Int = lastCy3 + i * levelMap12.wid;
                                if (n13 >= levelMap12.fastSpots.length) {
                                    flag11 = false;
                                } else {
                                    var fastSpot3: SpotFlags = levelMap12.fastSpots[n13];
                                    var flag13: Bool;
                                    if (fastSpot3 != null && (31 < spot4 ? fastSpot3.high : fastSpot3.low) & 1 << spot4 != 0) { flag13 = true; } else { flag13 = false; }
                                    flag11 = flag13;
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
                    var n14: Int = n11 - n10;
                    n11 = n14;
                    if (n14 < 0) {
                        lastCy3 += n12;
                        n11 += n7;
                    }
                }
            } else {
                for (i2 in lastCx...(cx + 1)) {
                    var levelMap13: LevelMap = (caster._level == null ? null : caster._level.map);
                    var flag14: Bool;
                    if (levelMap13 == null) {
                        flag14 = true;
                    } else {
                        var levelMap14: LevelMap = (caster._level == null ? null : caster._level.map);
                        var levelMap15: LevelMap;
                        var flag15: Bool;
                        if (!(i2 >= 0 && i2 < levelMap14.wid && lastCy3 >= 0 && lastCy3 < levelMap14.hei && (!levelMap14.hasColl(i2, lastCy3) || levelMap14.collisions[i2 + lastCy3 * levelMap14.wid] & 4 != 0))) {
                            if (caster._level == null) {
                                levelMap15 = null;
                            } else {
                                levelMap15 = caster._level.map;
                            }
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
                                var levelMap16: LevelMap = (caster._level == null ? null : caster._level.map);
                                var spot5: Int = cast(spot, Int);
                                var n15: Int = i2 + lastCy3 * levelMap16.wid;
                                if (n15 >= levelMap16.fastSpots.length) {
                                    flag14 = false;
                                } else {
                                    var fastSpot4: SpotFlags = levelMap16.fastSpots[n15];
                                    var flag16: Bool;
                                    if (fastSpot4 != null && (31 < spot5 ? fastSpot4.high : fastSpot4.low) & 1 << spot5 != 0) { flag16 = true; } else { flag16 = false; }
                                    flag14 = flag16;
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
                    var n16: Int = n11 - n10;
                    n11 = n16;
                    if (n16 < 0) {
                        lastCy3 += n12;
                        n11 += n7;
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
                var levelMap: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                var flag: Bool;
                if (levelMap == null) {
                    flag = true;
                } else {
                    var levelMap2: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(lastCx >= 0 && lastCx < levelMap2.wid && lastCy >= 0 && lastCy < levelMap2.hei && (!levelMap2.hasColl(lastCx, lastCy) || levelMap2.collisions[lastCx + lastCy * levelMap2.wid] & 4 != 0))) {
                        if ((this : en.AnathemaProjectile)._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = (this : en.AnathemaProjectile)._level.map;
                        }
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
                            var levelMap4: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                            var spot2: Int = cast(spot, Int);
                            var n: Int = lastCx + lastCy * levelMap4.wid;
                            if (n >= levelMap4.fastSpots.length) {
                                flag = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap4.fastSpots[n];
                                var flag3: Bool;
                                if (fastSpot != null && (31 < spot2 ? fastSpot.high : fastSpot.low) & 1 << spot2 != 0) { flag3 = true; } else { flag3 = false; }
                                flag = flag3;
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
                    var levelMap5: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                    var flag5: Bool;
                    if (levelMap5 == null) {
                        flag5 = true;
                    } else {
                        var levelMap6: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                        var levelMap7: LevelMap;
                        var flag6: Bool;
                        if (!(cx >= 0 && cx < levelMap6.wid && cy >= 0 && cy < levelMap6.hei && (!levelMap6.hasColl(cx, cy) || levelMap6.collisions[cx + cy * levelMap6.wid] & 4 != 0))) {
                            if ((this : en.AnathemaProjectile)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : en.AnathemaProjectile)._level.map;
                            }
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
                                var levelMap8: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                                var spot3: Int = cast(spot, Int);
                                var n2: Int = cx + cy * levelMap8.wid;
                                if (n2 >= levelMap8.fastSpots.length) {
                                    flag5 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap8.fastSpots[n2];
                                    var flag7: Bool;
                                    if (fastSpot2 != null && (31 < spot3 ? fastSpot2.high : fastSpot2.low) & 1 << spot3 != 0) { flag7 = true; } else { flag7 = false; }
                                    flag5 = flag7;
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
                    var n3: Int = cy - lastCy;
                    var n4: Int = cx - lastCx;
                    var n5: Int = (n3 < 0 ? -n3 : n3);
                    var n6: Int = (n4 < 0 ? -n4 : n4);
                    var flag9: Bool = n5 > n6;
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
                    var n7: Int = cx - lastCx;
                    var n8: Int = cy - lastCy;
                    var n9: Int = (n8 < 0 ? -n8 : n8);
                    var n10: Int = Math.floor(n9);
                    var n11: Int = Math.floor(n7 / 2.0);
                    var lastCy3: Int = lastCy;
                    var n12: Int = (lastCy < cy ? 1 : -1);
                    var flag10: Bool = true;
                    if (flag9) {
                        for (i in lastCx...(cx + 1)) {
                            var levelMap9: LevelMap = (caster._level == null ? null : caster._level.map);
                            var flag11: Bool;
                            if (levelMap9 == null) {
                                flag11 = true;
                            } else {
                                var levelMap10: LevelMap = (caster._level == null ? null : caster._level.map);
                                var levelMap11: LevelMap;
                                var flag12: Bool;
                                if (!(lastCy3 >= 0 && lastCy3 < levelMap10.wid && i >= 0 && i < levelMap10.hei && (!levelMap10.hasColl(lastCy3, i) || levelMap10.collisions[lastCy3 + i * levelMap10.wid] & 4 != 0))) {
                                    if (caster._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = caster._level.map;
                                    }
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
                                        var levelMap12: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var spot4: Int = cast(spot, Int);
                                        var n13: Int = lastCy3 + i * levelMap12.wid;
                                        if (n13 >= levelMap12.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap12.fastSpots[n13];
                                            var flag13: Bool;
                                            if (fastSpot3 != null && (31 < spot4 ? fastSpot3.high : fastSpot3.low) & 1 << spot4 != 0) { flag13 = true; } else { flag13 = false; }
                                            flag11 = flag13;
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
                            var n14: Int = n11 - n10;
                            n11 = n14;
                            if (n14 < 0) {
                                lastCy3 += n12;
                                n11 += n7;
                            }
                        }
                    } else {
                        for (i2 in lastCx...(cx + 1)) {
                            var levelMap13: LevelMap = (caster._level == null ? null : caster._level.map);
                            var flag14: Bool;
                            if (levelMap13 == null) {
                                flag14 = true;
                            } else {
                                var levelMap14: LevelMap = (caster._level == null ? null : caster._level.map);
                                var levelMap15: LevelMap;
                                var flag15: Bool;
                                if (!(i2 >= 0 && i2 < levelMap14.wid && lastCy3 >= 0 && lastCy3 < levelMap14.hei && (!levelMap14.hasColl(i2, lastCy3) || levelMap14.collisions[i2 + lastCy3 * levelMap14.wid] & 4 != 0))) {
                                    if (caster._level == null) {
                                        levelMap15 = null;
                                    } else {
                                        levelMap15 = caster._level.map;
                                    }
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
                                        var levelMap16: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var spot5: Int = cast(spot, Int);
                                        var n15: Int = i2 + lastCy3 * levelMap16.wid;
                                        if (n15 >= levelMap16.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap16.fastSpots[n15];
                                            var flag16: Bool;
                                            if (fastSpot4 != null && (31 < spot5 ? fastSpot4.high : fastSpot4.low) & 1 << spot5 != 0) { flag16 = true; } else { flag16 = false; }
                                            flag14 = flag16;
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
                            var n16: Int = n11 - n10;
                            n11 = n16;
                            if (n16 < 0) {
                                lastCy3 += n12;
                                n11 += n7;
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
        var sprColor: h3d.Vector = this.spr.color;
        var value: Null<Float> = 1.0;
        if (value == null) {
            value = 1.0;
        }
        var n: Int = Std.int(cast(value, Float) * 255.0) << 24 | propsColor;
        sprColor.x = (n >> 16 & 255) / 255.0;
        sprColor.y = (n >> 8 & 255) / 255.0;
        sprColor.z = (n & 255) / 255.0;
        sprColor.w = (n >>> 24) / 255.0;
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
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var fastSpot: SpotFlags;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var fastSpot2: SpotFlags;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag2: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n5: Int;
        var n6: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag4: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var wid7: Int;
        var fastSpot4: SpotFlags;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var n11: Int;
        super.onTouch(e);
        if (this.canTouch) {
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            var hasColl: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var n12: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n13: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n14: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n15: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n16: Int = n12;
                    var n17: Int = n13;
                    var n18: Int = n14;
                    var n19: Int = n15;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    var flag6: Bool;
                    if (!(n12 >= 0 && n12 < levelMap2.wid && n13 >= 0 && n13 < levelMap2.hei) || levelMap2.hasColl(n12, n13) && levelMap2.collisions[n12 + n13 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n12 >= 0 && n12 < levelMap3.wid && n13 >= 0 && n13 < levelMap3.hei) {
                                if (levelMap3.collisions[n12 + n13 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n12, n13 + 1)) {
                                        var rtIndex = n13 - 1;
                                        flag6 = n12 >= 0 && n12 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n12 + (rtIndex) * levelMap3.wid] & 512 != 0;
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
                        if ((this : Entity)._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var n20: Int = n12 + n13 * levelMap4.wid;
                        if (n20 >= levelMap4.fastSpots.length) {
                            flag7 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[n20];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag7 = true; } else { flag7 = false; }
                        }
                    } else {
                        flag7 = true;
                    }
                    var flag8: Bool;
                    if (flag7) {
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var flag9: Bool;
                        if (!(n14 >= 0 && n14 < levelMap5.wid && n15 >= 0 && n15 < levelMap5.hei) || levelMap5.hasColl(n14, n15) && levelMap5.collisions[n14 + n15 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n14 >= 0 && n14 < levelMap6.wid && n15 >= 0 && n15 < levelMap6.hei) {
                                    if (levelMap6.collisions[n14 + n15 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n14, n15 + 1)) {
                                            var rtIndex = n15 - 1;
                                            flag9 = n14 >= 0 && n14 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n14 + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                        var flag3: Bool;
                        if (!flag9) {
                            if ((this : Entity)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var n21: Int = n14 + n15 * levelMap7.wid;
                            if (n21 >= levelMap7.fastSpots.length) {
                                flag3 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[n21];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag3 = true; } else { flag3 = false; }
                            }
                        } else {
                            flag3 = true;
                        }
                        flag8 = !flag3;
                    } else {
                        flag8 = true;
                    }
                    if (flag8) {
                        flag = false;
                    } else {
                        var n22: Int = n15 - n13;
                        var n23: Int = n14 - n12;
                        var n24: Int = (n22 < 0 ? -n22 : n22);
                        var n25: Int = (n23 < 0 ? -n23 : n23);
                        var flag10: Bool = n24 > n25;
                        if (flag10) {
                            n16 = n13;
                            n17 = n12;
                            n18 = n15;
                            n19 = n14;
                        }
                        if (n18 < n16) {
                            var n26: Int = n16;
                            n16 = n18;
                            n18 = n26;
                            var n27: Int = n17;
                            n17 = n19;
                            n19 = n27;
                        }
                        var n28: Int = n18 - n16;
                        var n3: Int = n19 - n17;
                        var n29: Int = (n3 < 0 ? -n3 : n3);
                        var n30: Int = Math.floor(n29);
                        var n31: Int = Math.floor(n28 / 2.0);
                        var n32: Int = n17;
                        var n7: Int = (n17 < n19 ? 1 : -1);
                        var flag11: Bool = true;
                        if (flag10) {
                            for (i in n16...(n18 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var flag5: Bool;
                                if (!(n32 >= 0 && n32 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n32 >= 0 && n32 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n32 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n32 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n32 >= 0 && n32 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n32 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n32, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag5 = n32 >= 0 && n32 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n32 + (rtIndex) * levelMap9.wid] & 512 != 0;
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
                                var flag12: Bool;
                                if (!flag5) {
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var n33: Int = n32 + i * levelMap10.wid;
                                    if (n33 >= levelMap10.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[n33];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag11 = false;
                                    break;
                                }
                                var n34: Int = n31 - n30;
                                n31 = n34;
                                if (n34 < 0) {
                                    n32 += n7;
                                    n31 += n28;
                                }
                            }
                        } else {
                            for (i2 in n16...(n18 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n32 >= 0 && n32 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n32 >= 0 && n32 < levelMap11.hei ? levelMap11.collisions[i2 + n32 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n32 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n32 >= 0 && n32 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n32 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n32 + 1)) {
                                                    var rtIndex = n32 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var n35: Int = i2 + n32 * levelMap13.wid;
                                    if (n35 >= levelMap13.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[n35];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag11 = false;
                                    break;
                                }
                                var n36: Int = n31 - n30;
                                n31 = n36;
                                if (n36 < 0) {
                                    n32 += n7;
                                    n31 += n28;
                                }
                            }
                        }
                        flag = flag11;
                    }
                } else {
                    var n37: Int = n12;
                    var n38: Int = n13;
                    var n39: Int = n14;
                    var n40: Int = n15;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n12, n13) && isPositionEmptyWithoutOneWay(n14, n15))) {
                        flag = false;
                    } else {
                        var n41: Int = n15 - n13;
                        var n42: Int = n14 - n12;
                        var n43: Int = (n41 < 0 ? -n41 : n41);
                        var n44: Int = (n42 < 0 ? -n42 : n42);
                        var flag15: Bool = n43 > n44;
                        if (flag15) {
                            n37 = n13;
                            n38 = n12;
                            n39 = n15;
                            n40 = n14;
                        }
                        if (n39 < n37) {
                            var n45: Int = n37;
                            n37 = n39;
                            n39 = n45;
                            var n46: Int = n38;
                            n38 = n40;
                            n40 = n46;
                        }
                        var n47: Int = n39 - n37;
                        var n9: Int = n40 - n38;
                        var n48: Int = (n9 < 0 ? -n9 : n9);
                        var n49: Int = Math.floor(n48);
                        var n50: Int = Math.floor(n47 / 2.0);
                        var n51: Int = n38;
                        var n52: Int = (n38 < n40 ? 1 : -1);
                        var flag16: Bool = true;
                        if (flag15) {
                            for (i3 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var n53: Int = n50 - n49;
                                n50 = n53;
                                if (n53 < 0) {
                                    n51 += n52;
                                    n50 += n47;
                                }
                            }
                        } else {
                            for (i4 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                    flag16 = false;
                                    break;
                                }
                                var n54: Int = n50 - n49;
                                n50 = n54;
                                if (n54 < 0) {
                                    n51 += n52;
                                    n50 += n47;
                                }
                            }
                        }
                        flag = flag16;
                    }
                }
            }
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
        this._level.lAudio.playEventAt(GetAudio.inlineL62(Audio.a, "anathema_explosion", SoundType.Weapon), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
                var spr4: HSprite;
                spr4 = this.spr;
                spr4.scaleY = -1.0;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(377487360)) {
            flag = true;
        } else {
            cd2._setF(377487360, value, false);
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
