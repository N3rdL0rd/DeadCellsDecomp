// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;

class ThrowingAxeEntity extends Entity {
    @:generated public static var __eclids: Array<Int> = [37622, 38538];

    public var weapon: tool.Cooldown.Weapon;
    public var infos: Rows.ItemRow2;
    public var attackData: tool.atk.AttackData;
    public var originCx: Int;
    public var originCy: Int;
    public var lastCx: Int;
    public var lastCy: Int;
    public var isGoingDown: Bool;
    public var canTouch: Bool;

    public function new(from: Entity, w: tool.Cooldown.Weapon, angle: Float) {
        var enumParam: String;
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        this.onScreenPadding = 400;
        var weaponItem: tool.InventItem = this.weapon.item;
        if (weaponItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = weaponItem.kind;
            switch (kind) {
                case Weapon(enumParam107):
                    enumParam = enumParam107;
                case Active(enumParam108):
                    enumParam = enumParam108;
                case Talisman(enumParam109):
                    enumParam = enumParam109;
                case BagItem(enumParam110):
                    enumParam = enumParam110;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam111):
                    enumParam = enumParam111;
                case PreciousLoot(enumParam112):
                    enumParam = enumParam112;
                case Meta(enumParam113):
                    enumParam = enumParam113;
                case Perk(enumParam114):
                    enumParam = enumParam114;
                case Skin(enumParam115):
                    enumParam = enumParam115;
                case Head(enumParam116):
                    enumParam = enumParam116;
                case Aspect(enumParam117):
                    enumParam = enumParam117;
                case BossRushStatueUnlock(enumParam118):
                    enumParam = enumParam118;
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
    }

    public function set_canTouch(v: Bool): Bool {
        if (v != this.canTouch && this.spr != null) {
            this.spr.set(null, v ? "throwingAxe" : "throwingAxeOff");
            this.spr.blendMode = v ? h2d.BlendMode.None : h2d.BlendMode.Add;
        }
        this.canTouch = v;
        return v;
    }

    public function updateStatus(): Void {
        this.lastCx = this.cx;
        this.lastCy = this.cy;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var hardColl: Bool;
        if ((cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) && (levelMap.hasCollEq(cx2, cy2, 225, 1))) {
            var flag: Bool;
            flag = cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei && (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 8 != 0 && (!(levelMap.hasColl(cx2, cy2 + 1)) || ({ var probeY: Int = cy2 - 1; cx2 >= 0 && cx2 < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[cx2 + probeY * levelMap.wid] & 512 != 0; })));
            hardColl = !flag;
        } else {
            hardColl = false;
        }
        if (this.canTouch && hardColl) {
            this.set_canTouch(false);
        } else {
            if (!this.canTouch && !hardColl) {
                var omitted: Null<Int> = null;
                var self: Entity = this;
                var originCx: Int;
                originCx = this.originCx;
                var originCy: Int;
                originCy = this.originCy;
                var cx: Int;
                cx = this.cx;
                var cy: Int;
                cy = this.cy;
                var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                var flag2: Bool;
                if (levelMap2 == null) {
                    flag2 = true;
                } else {
                    var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                    var levelMap4: LevelMap;
                    var flag3: Bool;
                    flag3 = (originCx >= 0 && originCx < levelMap3.wid && originCy >= 0 && originCy < levelMap3.hei) && (!(levelMap3.hasColl(originCx, originCy) && levelMap3.collisions[originCx + originCy * levelMap3.wid] & 4 == 0)) || ({ levelMap4 = (self._level == null ? null : self._level.map); originCx >= 0 && originCx < levelMap4.wid && originCy >= 0 && originCy < levelMap4.hei && (levelMap4.collisions[originCx + originCy * levelMap4.wid] & 8 != 0 && (!(levelMap4.hasColl(originCx, originCy + 1)) || ({ var probeY: Int = originCy - 1; originCx >= 0 && originCx < levelMap4.wid && probeY >= 0 && probeY < levelMap4.hei && levelMap4.collisions[originCx + probeY * levelMap4.wid] & 512 != 0; }))); });
                    if (!flag3) {
                        if (omitted != null) {
                            var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                            var n: Int;
                            n = cast(null, Int);
                            var n2: Int;
                            n2 = originCx + originCy * levelMap5.wid;
                            if (n2 >= levelMap5.fastSpots.length) {
                                flag2 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap5.fastSpots[n2];
                                var flag4: Bool;
                                if (fastSpot != null && (n > 31 ? fastSpot.high : fastSpot.low) & 1 << n != 0) { flag4 = true; } else { flag4 = false; }
                                flag2 = flag4;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                }
                var flag5: Bool;
                if (flag2) {
                    var levelMap6: LevelMap = (self._level == null ? null : self._level.map);
                    var flag6: Bool;
                    if (levelMap6 == null) {
                        flag6 = true;
                    } else {
                        var levelMap7: LevelMap = (self._level == null ? null : self._level.map);
                        var levelMap8: LevelMap;
                        var flag7: Bool;
                        flag7 = (cx >= 0 && cx < levelMap7.wid && cy >= 0 && cy < levelMap7.hei) && (!(levelMap7.hasColl(cx, cy) && levelMap7.collisions[cx + cy * levelMap7.wid] & 4 == 0)) || ({ levelMap8 = (self._level == null ? null : self._level.map); cx >= 0 && cx < levelMap8.wid && cy >= 0 && cy < levelMap8.hei && (levelMap8.collisions[cx + cy * levelMap8.wid] & 8 != 0 && (!(levelMap8.hasColl(cx, cy + 1)) || ({ var probeY: Int = cy - 1; cx >= 0 && cx < levelMap8.wid && probeY >= 0 && probeY < levelMap8.hei && levelMap8.collisions[cx + probeY * levelMap8.wid] & 512 != 0; }))); });
                        if (!flag7) {
                            if (omitted != null) {
                                var levelMap9: LevelMap = (self._level == null ? null : self._level.map);
                                var n4: Int;
                                n4 = cast(null, Int);
                                var n5: Int;
                                n5 = cx + cy * levelMap9.wid;
                                if (n5 >= levelMap9.fastSpots.length) {
                                    flag6 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap9.fastSpots[n5];
                                    var flag8: Bool;
                                    if (fastSpot2 != null && (n4 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n4 != 0) { flag8 = true; } else { flag8 = false; }
                                    flag6 = flag8;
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
                var flag9: Bool;
                if (flag5) {
                    flag9 = false;
                } else {
                    var n6: Int;
                    n6 = cy - originCy;
                    var n7: Int;
                    n7 = cx - originCx;
                    var n8: Int;
                    n8 = (n6 < 0 ? -n6 : n6);
                    var n9: Int;
                    n9 = (n7 < 0 ? -n7 : n7);
                    var flag10: Bool;
                    flag10 = n8 > n9;
                    if (flag10) {
                        var originCx2: Int;
                        originCx2 = originCx;
                        originCx = originCy;
                        originCy = originCx2;
                        var cx3: Int;
                        cx3 = cx;
                        cx = cy;
                        cy = cx3;
                    }
                    if (cx < originCx) {
                        var originCx3: Int;
                        originCx3 = originCx;
                        originCx = cx;
                        cx = originCx3;
                        var originCy3: Int;
                        originCy3 = originCy;
                        originCy = cy;
                        cy = originCy3;
                    }
                    var n10: Int;
                    n10 = cx - originCx;
                    var n11: Int;
                    n11 = cy - originCy;
                    var n12: Int;
                    var n13: Int = (n11 < 0 ? -n11 : n11);
                    n12 = Math.floor(n13);
                    var n14: Int;
                    n14 = Math.floor(n10 / 2.0);
                    var originCy2: Int;
                    originCy2 = originCy;
                    var n3: Int;
                    n3 = (originCy < cy ? 1 : -1);
                    var flag12: Bool;
                    flag12 = true;
                    if (flag10) {
                        for (i in originCx...cx + 1) {
                            var levelMap10: LevelMap = (self._level == null ? null : self._level.map);
                            var flag11: Bool;
                            if (levelMap10 == null) {
                                flag11 = true;
                            } else {
                                var levelMap11: LevelMap = (self._level == null ? null : self._level.map);
                                var levelMap12: LevelMap;
                                var flag13: Bool;
                                flag13 = (originCy2 >= 0 && originCy2 < levelMap11.wid && i >= 0 && i < levelMap11.hei) && (!(levelMap11.hasColl(originCy2, i) && levelMap11.collisions[originCy2 + i * levelMap11.wid] & 4 == 0)) || ({ levelMap12 = (self._level == null ? null : self._level.map); originCy2 >= 0 && originCy2 < levelMap12.wid && i >= 0 && i < levelMap12.hei && (levelMap12.collisions[originCy2 + i * levelMap12.wid] & 8 != 0 && (!(levelMap12.hasColl(originCy2, i + 1)) || ({ var probeY: Int = i - 1; originCy2 >= 0 && originCy2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[originCy2 + probeY * levelMap12.wid] & 512 != 0; }))); });
                                if (!flag13) {
                                    if (omitted != null) {
                                        var levelMap13: LevelMap = (self._level == null ? null : self._level.map);
                                        var n15: Int;
                                        n15 = cast(null, Int);
                                        var n16: Int;
                                        n16 = originCy2 + i * levelMap13.wid;
                                        if (n16 >= levelMap13.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap13.fastSpots[n16];
                                            var flag14: Bool;
                                            if (fastSpot3 != null && (n15 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n15 != 0) { flag14 = true; } else { flag14 = false; }
                                            flag11 = flag14;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                            }
                            if (!flag11) {
                                flag12 = false;
                                break;
                            }
                            var n17: Int;
                            n17 = n14 - n12;
                            n14 = n17;
                            if (n17 < 0) {
                                originCy2 += n3;
                                n14 += n10;
                            }
                        }
                    } else {
                        for (i2 in originCx...cx + 1) {
                            var levelMap14: LevelMap = (self._level == null ? null : self._level.map);
                            var flag15: Bool;
                            if (levelMap14 == null) {
                                flag15 = true;
                            } else {
                                var levelMap15: LevelMap = (self._level == null ? null : self._level.map);
                                var levelMap16: LevelMap;
                                var flag16: Bool;
                                flag16 = (i2 >= 0 && i2 < levelMap15.wid && originCy2 >= 0 && originCy2 < levelMap15.hei) && (!(levelMap15.hasColl(i2, originCy2) && levelMap15.collisions[i2 + originCy2 * levelMap15.wid] & 4 == 0)) || ({ levelMap16 = (self._level == null ? null : self._level.map); i2 >= 0 && i2 < levelMap16.wid && originCy2 >= 0 && originCy2 < levelMap16.hei && (levelMap16.collisions[i2 + originCy2 * levelMap16.wid] & 8 != 0 && (!(levelMap16.hasColl(i2, originCy2 + 1)) || ({ var probeY: Int = originCy2 - 1; i2 >= 0 && i2 < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[i2 + probeY * levelMap16.wid] & 512 != 0; }))); });
                                if (!flag16) {
                                    if (omitted != null) {
                                        var levelMap17: LevelMap = (self._level == null ? null : self._level.map);
                                        var n18: Int;
                                        n18 = cast(null, Int);
                                        var n19: Int;
                                        n19 = i2 + originCy2 * levelMap17.wid;
                                        if (n19 >= levelMap17.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap17.fastSpots[n19];
                                            var flag17: Bool;
                                            if (fastSpot4 != null && (n18 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n18 != 0) { flag17 = true; } else { flag17 = false; }
                                            flag15 = flag17;
                                        }
                                    } else {
                                        flag15 = false;
                                    }
                                } else {
                                    flag15 = true;
                                }
                            }
                            if (!flag15) {
                                flag12 = false;
                                break;
                            }
                            var n20: Int;
                            n20 = n14 - n12;
                            n14 = n20;
                            if (n20 < 0) {
                                originCy2 += n3;
                                n14 += n10;
                            }
                        }
                    }
                    flag9 = flag12;
                }
                if (flag9) {
                    this.set_canTouch(true);
                }
            }
        }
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

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineProjectilesColor;
        if (Main.ME.options.outlineProjectiles) {
            super.enableOutline();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "throwingAxe", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        super.setGlowColor(cast(this.infos.props.color, Int), null, null, null);
        var spr: HSprite = this.spr;
        spr.rotation = Math.PI;
        super.set_easeSpritePos(true);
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
        var flag: Bool;
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable) {
            var cd2: tool.Cooldown = this.cd;
            var n: Int = 956301312 | (e.__uid & 2097151);
            var value: Float = cast(this.infos.props.tick, Float) * this.cd.baseFps;
            var flag2: Bool;
            if (cd2.fastCheck.exists(n)) {
                flag2 = true;
            } else {
                cd2._setF(n, value, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var attackData: tool.atk.AttackData = this.attackData;
            var atk: tool.atk.AttackData = tool.atk.AttackData._create(attackData.source, attackData.baseDmg, attackData.sourceTier);
            atk.carrier = attackData.carrier;
            atk.lastHitTarget = attackData.lastHitTarget;
            atk.rawFinalDmg = attackData.rawFinalDmg;
            atk.dmgBonusMul = attackData.dmgBonusMul;
            atk.dmgScaledAdd = attackData.dmgScaledAdd;
            atk.breachBonus = attackData.breachBonus;
            atk.targetFreezeCast = attackData.targetFreezeCast;
            atk.dmgMultiplier = attackData.dmgMultiplier;
            atk.useHeroScaling = attackData.useHeroScaling;
            atk.critMul = attackData.critMul;
            atk.hitResult = attackData.hitResult;
            atk.dmgType = attackData.dmgType;
            atk.affixes = attackData.affixes;
            atk.sourceTier = attackData.sourceTier;
            atk.onHit = attackData.onHit;
            atk.volleyDmg = attackData.volleyDmg;
            atk.inflictedDmg = attackData.inflictedDmg;
            atk.tags = attackData.tags.copy();
            atk.sourceItem = attackData.sourceItem;
            atk.sourceWeapon = attackData.sourceWeapon;
            tool.atk.AttackUtils.hit(atk, e);
            this._level.viewport.shakeS(0.2, 0.2, 0.2);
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
            this.attackData.addTag(2);
            super.setGlowColor(cast(this.infos.props.color2, Int), null, null, null);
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
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + cast(this.infos.props.speed2, Float) * super.get_tmod() * this.dir;
        spr.rotation = rotation;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ThrowingAxeEntity.__eclids;
    }
}
