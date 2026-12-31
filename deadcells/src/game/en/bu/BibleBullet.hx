// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;

class BibleBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [14259, 1428, 38538];

    public var itemInf: Rows.ItemRow2;
    public var rotSpeed: Float;
    public var distance: Float;
    @:s public var hitCount: Int;
    public var curAng: Float;
    public var pageSb: HSpriteBatch;
    public var baseAtk: tool.atk.AttackData;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, dir: Int) {
        super(from, atk, ang, cast 0, null);
        var baseAtk: tool.atk.AttackData = tool.atk.AttackData._create(atk.source, atk.baseDmg, atk.sourceTier);
        baseAtk.carrier = atk.carrier;
        baseAtk.lastHitTarget = atk.lastHitTarget;
        baseAtk.rawFinalDmg = atk.rawFinalDmg;
        baseAtk.dmgBonusMul = atk.dmgBonusMul;
        baseAtk.dmgScaledAdd = atk.dmgScaledAdd;
        baseAtk.breachBonus = atk.breachBonus;
        baseAtk.targetFreezeCast = atk.targetFreezeCast;
        baseAtk.dmgMultiplier = atk.dmgMultiplier;
        baseAtk.useHeroScaling = atk.useHeroScaling;
        baseAtk.critMul = atk.critMul;
        baseAtk.hitResult = atk.hitResult;
        baseAtk.dmgType = atk.dmgType;
        baseAtk.affixes = atk.affixes;
        baseAtk.sourceTier = atk.sourceTier;
        baseAtk.onHit = atk.onHit;
        baseAtk.volleyDmg = atk.volleyDmg;
        baseAtk.inflictedDmg = atk.inflictedDmg;
        baseAtk.tags = atk.tags.copy();
        baseAtk.sourceItem = atk.sourceItem;
        baseAtk.sourceWeapon = atk.sourceWeapon;
        this.baseAtk = baseAtk;
        this.radius = 28.799999999999997;
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.switchToMagicOnPierce = false;
        this.hitCount = 0;
        this.destroyOnCinematic = false;
    }

    public override function init(): Void {
        super.init();
        this.itemInf = Data.item.byId.get("Bible");
        this.rotSpeed = cast(this.itemInf.props.speed, Float);
        this.frict = cast(this.itemInf.props.frict, Float);
        this.hitFrequency = cast(this.itemInf.props.tick, Float);
        this.distance = cast(this.itemInf.props.distance, Float) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("destroy", cast(this.itemInf.props.duration, Float) * this.cd.baseFps, false);
        var parent: Entity = this.parent;
        this.curAng = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((parent.cy + parent.yr) * 24.0 - parent.hei * 0.5), (this.cx + this.xr) * 24.0 - (parent.cx + parent.xr) * 24.0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.pageSb = this._level.fx.createExternalBatch();
        this._level.scroller.addChildAt(this.pageSb, Const.DP_FOREGROUND);
        var lib: SpriteLib = Assets.lib.get("atlas/bibleRigged.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        super.initSprite(lib, null, 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.bibleRigged0_n));
        this.spr.get_anim().play("idle", null, null).loop(null);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function block(byEntity: Bool): Void {
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        e.setAffectS(131, 0.35, cast 0, null);
        this.addHitCount();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "destroy") {
            super.destroy();
        }
    }

    public function addHitCount(): Void {
        this.hitCount++;
        var baseAtk: tool.atk.AttackData = this.baseAtk;
        var atk3: tool.atk.AttackData = tool.atk.AttackData._create(baseAtk.source, baseAtk.baseDmg, baseAtk.sourceTier);
        atk3.carrier = baseAtk.carrier;
        atk3.lastHitTarget = baseAtk.lastHitTarget;
        atk3.rawFinalDmg = baseAtk.rawFinalDmg;
        atk3.dmgBonusMul = baseAtk.dmgBonusMul;
        atk3.dmgScaledAdd = baseAtk.dmgScaledAdd;
        atk3.breachBonus = baseAtk.breachBonus;
        atk3.targetFreezeCast = baseAtk.targetFreezeCast;
        atk3.dmgMultiplier = baseAtk.dmgMultiplier;
        atk3.useHeroScaling = baseAtk.useHeroScaling;
        atk3.critMul = baseAtk.critMul;
        atk3.hitResult = baseAtk.hitResult;
        atk3.dmgType = baseAtk.dmgType;
        atk3.affixes = baseAtk.affixes;
        atk3.sourceTier = baseAtk.sourceTier;
        atk3.onHit = baseAtk.onHit;
        atk3.volleyDmg = baseAtk.volleyDmg;
        atk3.inflictedDmg = baseAtk.inflictedDmg;
        atk3.tags = baseAtk.tags.copy();
        atk3.sourceItem = baseAtk.sourceItem;
        atk3.sourceWeapon = baseAtk.sourceWeapon;
        this.atk = atk3;
        var hitCount: Int = this.hitCount;
        var propsCount: Int = cast(this.itemInf.props.count, Int);
        var atk: tool.atk.AttackData = this.atk;
        var dmgMultiplier: Float = atk.dmgMultiplier;
        var hitCount3: Int = (hitCount < propsCount ? hitCount : propsCount);
        atk.dmgMultiplier = dmgMultiplier + hitCount3 * cast(this.itemInf.props.buff, Float);
        if (cast(this.itemInf.props.count, Int) >= this.hitCount) {
            this.rotSpeed *= cast(this.itemInf.props.prct, Float);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("destroy"));
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
            cd2.setF("destroy", (frames / this.cd.baseFps + cast(this.itemInf.props.duration2, Float)) * cd3.baseFps, false);
        }
    }

    public override function updateDir(): Void {
    }

    public override function setSpriteTransform(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.parent != null && this.parent.life > 0) {
            this.updateMovement();
            return;
        }
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.hasSetF("flyingPageFx", cast(this.itemInf.props.duration3, Float) * this.cd.baseFps, false)) {
            this._level.fx.bibleFlyingPage(this.pageSb, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx, this.dy);
        }
    }

    public function updateMovement(): Void {
        this.dx = this.dy = 0.0;
        var targetDist: Float = this.distance;
        this.curAng += this.dir * this.rotSpeed;
        var parent2: Entity = this.parent;
        var newPosX: Float = (parent2.cx + parent2.xr) * 24.0 + targetDist * Math.cos(this.curAng);
        var parent3: Entity = this.parent;
        var newPosY: Float = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 + targetDist * Math.sin(this.curAng);
        this.setPosPixel(newPosX, newPosY);
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        if (this.spr != null) {
            var spr: HSprite = this.spr;
            var targetSprPosX: Float = super.get_targetSprPosX();
            var targetSprPosY: Float = super.get_targetSprPosY();
            spr.x = targetSprPosX;
            spr.y = targetSprPosY;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BibleBullet.__eclids;
    }

    public override dynamic function canHit(e: Entity): Bool {
        var flag: Bool;
        if (!this.destroyed && e.canBeHitBy(this)) {
            if (this.parent != null && Std.is(this.parent, en.Hero)) {
                var parent2: Entity;
                parent2 = this.parent;
                flag = parent2.life > 0 && !parent2.destroyed;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        var parent3: Entity;
        var flag2: Bool;
        var n: Null<Int>;
        var parent: Entity;
        var hasColl: Bool;
        if (!flag) {
            return false;
        }
        parent3 = this.parent;
        flag2 = false;
        n = null;
        parent = parent3;
        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
            var levelMap: LevelMap = (parent3._level == null ? null : parent3._level.map);
            var eCx: Int;
            eCx = e.cx;
            var eCy: Int;
            eCy = e.cy;
            hasColl = levelMap.hasColl(eCx, eCy);
        } else {
            hasColl = false;
        }
        if (hasColl) {
            if (!parent3.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return parent3.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var parentCx: Int = Std.int((parent3.cx + parent3.xr) * 24.0 / 24.0);
        var parentCenterCy: Int = Std.int(((parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = parentCx;
            var n7: Int = parentCenterCy;
            var n8: Int = eCx;
            var n9: Int = eCenterCy;
            var levelMap2: LevelMap = (parent3._level == null ? null : parent3._level.map);
            var levelMap3: LevelMap;
            var flag3: Bool;
            if (!(parentCx >= 0 && parentCx < levelMap2.wid && parentCenterCy >= 0 && parentCenterCy < levelMap2.hei) || levelMap2.hasColl(parentCx, parentCenterCy) && levelMap2.collisions[parentCx + parentCenterCy * levelMap2.wid] & 4 == 0) {
                if (flag2) {
                    levelMap3 = (parent3._level == null ? null : parent3._level.map);
                    flag3 = parentCx >= 0 && parentCx < levelMap3.wid && parentCenterCy >= 0 && parentCenterCy < levelMap3.hei && (levelMap3.collisions[parentCx + parentCenterCy * levelMap3.wid] & 8 != 0 && (!(levelMap3.hasColl(parentCx, parentCenterCy + 1)) || ({ var rtIndex = parentCenterCy - 1; parentCx >= 0 && parentCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[parentCx + (rtIndex) * levelMap3.wid] & 512 != 0; })));
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (!flag3) {
                var levelMap4: LevelMap = (parent3._level == null ? null : parent3._level.map);
                var n10: Int;
                n10 = cast(n, Int);
                var cellIdx: Int;
                cellIdx = parentCx + parentCenterCy * levelMap4.wid;
                if (cellIdx >= levelMap4.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap4.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap5: LevelMap = (parent3._level == null ? null : parent3._level.map);
                var levelMap6: LevelMap;
                var flag6: Bool;
                if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                    if (flag2) {
                        levelMap6 = (parent3._level == null ? null : parent3._level.map);
                        flag6 = eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei && (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0 && (!(levelMap6.hasColl(eCx, eCenterCy + 1)) || ({ var rtIndex = eCenterCy - 1; eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0; })));
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = true;
                }
                var flag7: Bool;
                if (!flag6) {
                    var levelMap7: LevelMap = (parent3._level == null ? null : parent3._level.map);
                    var n12: Int;
                    n12 = cast(n, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap7.wid;
                    if (cellIdx >= levelMap7.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap7.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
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
            var diff: Int = eCenterCy - parentCenterCy;
            var diff2: Int = eCx - parentCx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag8: Bool = absDiff > absDiff2;
            if (flag8) {
                n6 = parentCenterCy;
                n7 = parentCx;
                n8 = eCenterCy;
                n9 = eCx;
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
            var diff3: Int = n8 - n6;
            var diff4: Int = n9 - n7;
            var absDiff3: Int = Math.floor(((diff4 < 0 ? -diff4 : diff4) : Int));
            var n23: Int = Math.floor(diff3 / 2.0);
            var n24: Int = n7;
            var n25: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag8) {
                for (i in n6...n8 + 1) {
                    var levelMap8: LevelMap = (parent._level == null ? null : parent._level.map);
                    var levelMap9: LevelMap;
                    var flag9: Bool;
                    if (!(n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n24 >= 0 && n24 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n24 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n24 + i * levelMap8.wid] & 4 == 0) {
                        if (flag2) {
                            levelMap9 = (parent._level == null ? null : parent._level.map);
                            flag9 = n24 >= 0 && n24 < levelMap9.wid && i >= 0 && i < levelMap9.hei && (levelMap9.collisions[n24 + i * levelMap9.wid] & 8 != 0 && (!(levelMap9.hasColl(n24, i + 1)) || ({ var rtIndex = i - 1; n24 >= 0 && n24 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n24 + (rtIndex) * levelMap9.wid] & 512 != 0; })));
                        } else {
                            flag9 = false;
                        }
                    } else {
                        flag9 = true;
                    }
                    var flag10: Bool;
                    if (!flag9) {
                        var levelMap10: LevelMap = (parent._level == null ? null : parent._level.map);
                        var n26: Int;
                        n26 = cast(n, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n24 + i * levelMap10.wid;
                        if (cellIdx >= levelMap10.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n26 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n26 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n23 - absDiff3;
                    n23 = diff;
                    if (diff < 0) {
                        n24 += n25;
                        n23 += diff3;
                    }
                }
            } else {
                for (i2 in n6...n8 + 1) {
                    var levelMap11: LevelMap = (parent._level == null ? null : parent._level.map);
                    var levelMap12: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n24 >= 0 && n24 < levelMap11.hei ? levelMap11.collisions[i2 + n24 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n24 * levelMap11.wid] & 4 == 0) {
                        if (flag2) {
                            levelMap12 = (parent._level == null ? null : parent._level.map);
                            flag11 = i2 >= 0 && i2 < levelMap12.wid && n24 >= 0 && n24 < levelMap12.hei && (levelMap12.collisions[i2 + n24 * levelMap12.wid] & 8 != 0 && (!(levelMap12.hasColl(i2, n24 + 1)) || ({ var rtIndex = n24 - 1; i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0; })));
                        } else {
                            flag11 = false;
                        }
                    } else {
                        flag11 = true;
                    }
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap13: LevelMap = (parent._level == null ? null : parent._level.map);
                        var n29: Int;
                        n29 = cast(n, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n24 * levelMap13.wid;
                        if (cellIdx >= levelMap13.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n29 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n29 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n23 - absDiff3;
                    n23 = diff;
                    if (diff < 0) {
                        n24 += n25;
                        n23 += diff3;
                    }
                }
            }
            return result;
        }
        var n32: Int = parentCx;
        var n33: Int = parentCenterCy;
        var n34: Int = eCx;
        var n35: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? parent3.isPositionEmptyWithoutOneWay : parent3.isPositionEmpty);
        var diff: Int;
        var absDiff3: Int;
        if (!(isPositionEmptyWithoutOneWay(parentCx, parentCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - parentCenterCy;
            diff = eCx - parentCx;
            absDiff3 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag13: Bool = absDiff3 > absDiff;
        if (flag13) {
            n32 = parentCenterCy;
            n33 = parentCx;
            n34 = eCenterCy;
            n35 = eCx;
        }
        if (n34 < n32) {
            var n40: Int = n32;
            n32 = n34;
            n34 = n40;
            var n41: Int = n33;
            n33 = n35;
            n35 = n41;
        }
        var diff2: Int = n34 - n32;
        var diff3: Int = n35 - n33;
        var absDiff2: Int = Math.floor(((diff3 < 0 ? -diff3 : diff3) : Int));
        var n45: Int = Math.floor(diff2 / 2.0);
        var n46: Int = n33;
        var n47: Int = (n33 < n35 ? 1 : -1);
        var result2: Bool = true;
        if (flag13) {
            for (i3 in n32...n34 + 1) {
                if (!isPositionEmptyWithoutOneWay(n46, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n45 - absDiff2;
                n45 = diff;
                if (diff < 0) {
                    n46 += n47;
                    n45 += diff2;
                }
            }
        } else {
            for (i4 in n32...n34 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n46)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n45 - absDiff2;
                n45 = diff;
                if (diff < 0) {
                    n46 += n47;
                    n45 += diff2;
                }
            }
        }
        return result2;
    }
}
