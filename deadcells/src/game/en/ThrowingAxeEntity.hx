// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Weapon;

class ThrowingAxeEntity extends Entity {
    @:generated public static var __eclids: Array<Int> = [37622, 38538];

    public var weapon: tool.Weapon;
    public var infos: Data.Item;
    public var attackData: tool.atk.AttackData;
    public var originCx: Int;
    public var originCy: Int;
    public var lastCx: Int;
    public var lastCy: Int;
    public var isGoingDown: Bool;
    public var canTouch: Bool;

    public function new(from: Entity, w: tool.Weapon, angle: Float) {
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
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
        var levelMap: LevelMap = this.getLevelMap();
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var hardColl: Bool;
        if ((cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) && (levelMap.hasCollEq(cx2, cy2, 225, 1))) {
            var tileTest: Bool = cx2 >= 0
                && cx2 < levelMap.wid
                && cy2 >= 0
                && cy2 < levelMap.hei
                && (levelMap.collisions[cx2 + cy2 * levelMap.wid] & 8 != 0 && (!(levelMap.hasColl(cx2, cy2 + 1)) || ({ var probeY: Int = cy2 - 1; cx2 >= 0 && cx2 < levelMap.wid && probeY >= 0 && probeY < levelMap.hei && levelMap.collisions[cx2 + probeY * levelMap.wid] & 512 != 0; })));
            hardColl = !tileTest;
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
                var levelMap2: LevelMap = self.getLevelMap();
                var flag2: Bool;
                if (levelMap2 == null) {
                    flag2 = true;
                } else {
                    var levelMap3: LevelMap = self.getLevelMap();
                    var levelMap4: LevelMap;
                    var flag3: Bool = (originCx >= 0 && originCx < levelMap3.wid && originCy >= 0 && originCy < levelMap3.hei) && (!(levelMap3.hasColl(originCx, originCy) && levelMap3.collisions[originCx + originCy * levelMap3.wid] & 4 == 0))
                        || ({ levelMap4 = self.getLevelMap(); originCx >= 0 && originCx < levelMap4.wid && originCy >= 0 && originCy < levelMap4.hei && (levelMap4.collisions[originCx + originCy * levelMap4.wid] & 8 != 0 && (!(levelMap4.hasColl(originCx, originCy + 1)) || ({ var probeY: Int = originCy - 1; originCx >= 0 && originCx < levelMap4.wid && probeY >= 0 && probeY < levelMap4.hei && levelMap4.collisions[originCx + probeY * levelMap4.wid] & 512 != 0; }))); });
                    if (!flag3) {
                        if (omitted != null) {
                            var levelMap5: LevelMap = self.getLevelMap();
                            var n: Int = cast(null, Int);
                            var cellIdx: Int = originCx + originCy * levelMap5.wid;
                            if (cellIdx >= levelMap5.fastSpots.length) {
                                flag2 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap5.fastSpots[cellIdx];
                                flag2 = fastSpot != null && (n > 31 ? fastSpot.high : fastSpot.low) & 1 << n != 0;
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
                    var levelMap6: LevelMap = self.getLevelMap();
                    var flag6: Bool;
                    if (levelMap6 == null) {
                        flag6 = true;
                    } else {
                        var levelMap7: LevelMap = self.getLevelMap();
                        var levelMap8: LevelMap;
                        var flag7: Bool = (cx >= 0 && cx < levelMap7.wid && cy >= 0 && cy < levelMap7.hei) && (!(levelMap7.hasColl(cx, cy) && levelMap7.collisions[cx + cy * levelMap7.wid] & 4 == 0))
                            || ({ levelMap8 = self.getLevelMap(); cx >= 0 && cx < levelMap8.wid && cy >= 0 && cy < levelMap8.hei && (levelMap8.collisions[cx + cy * levelMap8.wid] & 8 != 0 && (!(levelMap8.hasColl(cx, cy + 1)) || ({ var probeY: Int = cy - 1; cx >= 0 && cx < levelMap8.wid && probeY >= 0 && probeY < levelMap8.hei && levelMap8.collisions[cx + probeY * levelMap8.wid] & 512 != 0; }))); });
                        if (!flag7) {
                            if (omitted != null) {
                                var levelMap9: LevelMap = self.getLevelMap();
                                var n4: Int = cast(null, Int);
                                var cellIdx: Int = cx + cy * levelMap9.wid;
                                if (cellIdx >= levelMap9.fastSpots.length) {
                                    flag6 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap9.fastSpots[cellIdx];
                                    flag6 = fastSpot2 != null && (n4 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n4 != 0;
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
                    var diff: Int = cy - originCy;
                    var diff2: Int = cx - originCx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var flag10: Bool = absDiff > absDiff2;
                    if (flag10) {
                        var originCx2: Int = originCx;
                        originCx = originCy;
                        originCy = originCx2;
                        var cx3: Int = cx;
                        cx = cy;
                        cy = cx3;
                    }
                    if (cx < originCx) {
                        var originCx3: Int = originCx;
                        originCx = cx;
                        cx = originCx3;
                        var originCy3: Int = originCy;
                        originCy = cy;
                        cy = originCy3;
                    }
                    var diff3: Int = cx - originCx;
                    var diff4: Int = cy - originCy;
                    var absDiff4: Int;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    absDiff4 = Math.floor(absDiff3);
                    var n14: Int = Math.floor(diff3 / 2.0);
                    var originCy2: Int = originCy;
                    var n3: Int = (originCy < cy ? 1 : -1);
                    var flag12: Bool = true;
                    if (flag10) {
                        for (i in originCx...cx + 1) {
                            var levelMap10: LevelMap = self.getLevelMap();
                            var flag11: Bool;
                            if (levelMap10 == null) {
                                flag11 = true;
                            } else {
                                var levelMap11: LevelMap = self.getLevelMap();
                                var levelMap12: LevelMap;
                                var flag13: Bool = (originCy2 >= 0 && originCy2 < levelMap11.wid && i >= 0 && i < levelMap11.hei) && (!(levelMap11.hasColl(originCy2, i) && levelMap11.collisions[originCy2 + i * levelMap11.wid] & 4 == 0))
                                    || ({ levelMap12 = self.getLevelMap(); originCy2 >= 0 && originCy2 < levelMap12.wid && i >= 0 && i < levelMap12.hei && (levelMap12.collisions[originCy2 + i * levelMap12.wid] & 8 != 0 && (!(levelMap12.hasColl(originCy2, i + 1)) || ({ var probeY: Int = i - 1; originCy2 >= 0 && originCy2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[originCy2 + probeY * levelMap12.wid] & 512 != 0; }))); });
                                if (!flag13) {
                                    if (omitted != null) {
                                        var levelMap13: LevelMap = self.getLevelMap();
                                        var n15: Int = cast(null, Int);
                                        var cellIdx: Int = originCy2 + i * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag11 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap13.fastSpots[cellIdx];
                                            flag11 = fastSpot3 != null
                                                && (n15 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n15 != 0;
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
                            var diff: Int = n14 - absDiff4;
                            n14 = diff;
                            if (diff < 0) {
                                originCy2 += n3;
                                n14 += diff3;
                            }
                        }
                    } else {
                        for (i2 in originCx...cx + 1) {
                            var levelMap14: LevelMap = self.getLevelMap();
                            var flag15: Bool;
                            if (levelMap14 == null) {
                                flag15 = true;
                            } else {
                                var levelMap15: LevelMap = self.getLevelMap();
                                var levelMap16: LevelMap;
                                var flag16: Bool = (i2 >= 0 && i2 < levelMap15.wid && originCy2 >= 0 && originCy2 < levelMap15.hei) && (!(levelMap15.hasColl(i2, originCy2) && levelMap15.collisions[i2 + originCy2 * levelMap15.wid] & 4 == 0))
                                    || ({ levelMap16 = self.getLevelMap(); i2 >= 0 && i2 < levelMap16.wid && originCy2 >= 0 && originCy2 < levelMap16.hei && (levelMap16.collisions[i2 + originCy2 * levelMap16.wid] & 8 != 0 && (!(levelMap16.hasColl(i2, originCy2 + 1)) || ({ var probeY: Int = originCy2 - 1; i2 >= 0 && i2 < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[i2 + probeY * levelMap16.wid] & 512 != 0; }))); });
                                if (!flag16) {
                                    if (omitted != null) {
                                        var levelMap17: LevelMap = self.getLevelMap();
                                        var n18: Int = cast(null, Int);
                                        var cellIdx: Int = i2 + originCy2 * levelMap17.wid;
                                        if (cellIdx >= levelMap17.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap17.fastSpots[cellIdx];
                                            flag15 = fastSpot4 != null
                                                && (n18 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n18 != 0;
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
                            var diff: Int = n14 - absDiff4;
                            n14 = diff;
                            if (diff < 0) {
                                originCy2 += n3;
                                n14 += diff3;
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
        if (e != null
            && e.isOpponent(this.parent)
            && e.life > 0
            && !e.destroyed
            && e._targetable
            && !this.cd.hasSetF("ignore" + e.__uid, cast(this.infos.props.tick, Float) * this.cd.baseFps, false)) {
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
