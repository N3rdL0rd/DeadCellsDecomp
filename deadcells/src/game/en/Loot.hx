// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import steam.Api;
import en.loot.HealDrop;
import en.loot.Ammo;

class Loot extends Entity {
    public static function create(lk: LootType, lvl: pr.Level, cx: Int, cy: Int): en.Loot {
        var v: Int;
        var flag: Bool;
        switch (lk) {
            case MoneyGold(v2):
                v = v2;
                var v2: Null<Int> = v2;
                if (v2 == null) {
                    v2 = 1;
                }
                var goldOre: en.loot.GoldOre = new en.loot.GoldOre(lvl, cx, cy, v2, false);
                goldOre.init();
                return goldOre;
            case MoneyGem(v2):
                v = v2;
                var gem: en.loot.Gem = new en.loot.Gem(lvl, cx, cy, v2, false);
                gem.init();
                return gem;
            case GenericCell:
                var genericCell: en.loot.GenericCell = new en.loot.GenericCell(lvl, cx, cy, true, 1.0, null);
                genericCell.init();
                return genericCell;
            case GenericCellBonus:
                var genericCell2: en.loot.GenericCell = new en.loot.GenericCell(lvl, cx, cy, true, 1.0, 16630329);
                genericCell2.init();
                return genericCell2;
            case Blueprint(ik):
                var hasRevealedItem: Bool = lvl.game.user.itemMeta.hasRevealedItem(ik);
                if (!hasRevealedItem && !lvl.game.hero.hasBlueprint(ik)) {
                    var dlc: String;
                    dlc = (cast Data.item.byId.get(ik) : Rows.ItemRow2).dlc;
                    if (dlc != null) {
                        var enumFromCdbId: tool.DLCId;
                        enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc);
                        hasRevealedItem = tool.DLC.installMaskCacheDirty;
                        if (hasRevealedItem) {
                            var installMask: Int;
                            installMask = 0;
                            var n: Int;
                            n = 1;
                            for (allEnum in Type.allEnums(tool.DLCId)) {
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                                    installMask = installMask | n;
                                }
                                n = n << 1;
                            }
                            tool.DLC.installMask = installMask;
                            hasRevealedItem = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                hasRevealedItem = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                hasRevealedItem = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                hasRevealedItem = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                hasRevealedItem = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                hasRevealedItem = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        hasRevealedItem = true;
                    }
                    var noRevealedItem: Bool = !hasRevealedItem;
                    flag = noRevealedItem;
                } else {
                    flag = true;
                }
                if (flag) {
                    return null;
                }
                var blueprint: en.loot.Blueprint = new en.loot.Blueprint(lvl, cx, cy, ik);
                blueprint.init();
                return blueprint;
            case InvItem(_):
                throw "Called Loot.create on " + Std.string(lk);
            case Ammo(i, spr):
                var e: en.loot.Ammo = new en.loot.Ammo(lvl, cx, cy, i, null);
                e.init();
                e.droppedByMob(spr);
                return e;
            case LeechDrop:
                var healDrop: en.loot.HealDrop = new en.loot.HealDrop(lvl, cx, cy, cast((cast Data.item.byId.get("LeechBuff") : Rows.ItemRow2).props.prct, Float));
                healDrop.init();
                return healDrop;
            case HealDrop(pct):
                var healDrop2: en.loot.HealDrop = new en.loot.HealDrop(lvl, cx, cy, pct);
                healDrop2.init();
                return healDrop2;
            case MoneyGoldCombo(v2):
                v = v2;
                var v2_2: Null<Int> = v2;
                if (v2_2 == null) {
                    v2_2 = 1;
                }
                var goldOre2: en.loot.GoldOre = new en.loot.GoldOre(lvl, cx, cy, v2_2, true);
                goldOre2.init();
                return goldOre2;
            case MoneyGemCombo(v2):
                v = v2;
                var gem2: en.loot.Gem = new en.loot.Gem(lvl, cx, cy, v2, true);
                gem2.init();
                return gem2;
            case Heart(big):
                var heart: en.loot.Heart = new en.loot.Heart(lvl, cx, cy, big);
                heart.init();
                return heart;
            default:
                return null;
        }
    }

    @:s public var floating(default, set): Bool;

    @:extern inline function set_floating(v: Bool): Bool {
        if (this.spr != null) {
            var sprPivot: libs.heaps.slib.SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = (v ? 0.5 : 1.0);
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        return this.floating = v;
    }

    @:s public var lifeTimer: Float;
    @:s public var magnetDist: Float;
    @:s public var pickDist: Float;
    @:s public var magneting: Bool = false;
    @:s public var magnetedTo: Entity;
    @:s public var magnetFrames: Float = 0.0;
    @:s public var tailColor: Null<Int>;
    @:s public var destroyOnEnd: Bool = false;
    @:s public var needSightToMagnet: Bool = true;
    @:s public var magnetMaxDurationS: Float = 2.7;
    @:s public var canBePickedByEntity: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.tailColor = 33023;
        this.magnetDist = 1.5;
        this.pickDist = cast 1;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = true;
        this.baseWeight = 0.0;
        if ((cast -1) <= 0.0) {
            this.lifeTimer = -1.0;
        } else {
            this.lifeTimer = 60.0 * (cast -1);
        }
        this.magnetedTo = null;
        super.set_easeSpritePos(true);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        cd2.setF("pickLock", (0.4 + Math.random() * 0.19999999999999996) * cd3.baseFps, false);
        this.dy = -(0.3 + Math.random() * 0.5);
        this.frict = 0.92;
        var cd4: tool.Cooldown = this.cd;
        cd4.setF("tail", 0.3 * this.cd.baseFps, false);
        this.lockFor(0.4 + Math.random() * 0.19999999999999996);
        this.colLayer = 0;
    }

    @:generated public static var __eclids: Array<Int> = [35645, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "todoRed", null, null, null, null, null, null);
        super.set_easeSpritePos(true);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function unlock(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("pickLock");
    }

    public function lockFor(sec: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("pickLock", sec * this.cd.baseFps, false);
    }

    public override function onTouchWall(wDir: Int): Void {
        var dx2: Float = this.dx;
        this.dx = -dx2;
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        if (this.floating) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
    }

    public function pickUp(h: en.Hero): Void {
    }

    public function pickUpByEntity(e: Entity): Void {
    }

    public function pickUpFeedBack(isHero: Bool = true): Void {
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.floating) {
            var spr2: HSprite = this.spr;
            var x: Float = spr2.x + 8.0 * Math.cos((pr.Game.ME.ftime + this.__uid * 50) * 0.03);
            spr2.x = x;
            var spr3: HSprite = this.spr;
            var y: Float = spr3.y + (-15.0 + 6.0 * Math.cos((pr.Game.ME.ftime + this.__uid * 50) * 0.1));
            spr3.y = y;
        }
        if (this.magnetedTo == null && this.lifeTimer >= 0.0) {
            if (this.lifeTimer <= 180.0 && !this.cd.hasSetS("cblink", 0.1, false)) {
                this.spr.alpha = (this.spr.alpha == 1.0 ? 0.35 : 1.0);
            } else {
                if (this.lifeTimer <= 360.0 && !this.cd.hasSetS("cblink", 0.2, false)) {
                    this.spr.alpha = (this.spr.alpha == 1.0 ? 0.35 : 1.0);
                }
            }
        }
        if (this.magneting && this.tailColor != null && !this.cd.has("tail")) {
            if (this.magnetedTo != null && Std.is(this.magnetedTo, en.mob.U28_VacuumCleaner)) {
                this._level.fx.tailLine(this, 16711735, 0.35, 1.5, null);
            } else {
                this._level.fx.tailLine(this, cast(this.tailColor, Int), 0.1, 1.0, null);
            }
        }
    }

    public function vanish(): Void {
        this._level.fx.itemTimeOut((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.tailColor == null ? 16711680 : cast(this.tailColor, Int));
        super.destroy();
    }

    public function canBePickedUpBy(e: Entity): Bool {
        if (e.life > 0) {
            return !e.destroyed;
        }
        return false;
    }

    public function loseMagnet(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("waterFxLock");
        this.magnetedTo = null;
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.frict = 0.92;
        this.magneting = false;
        this.magnetFrames = 0.0;
    }

    public function startMagnet(e: Entity): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("waterFxLock", 99999.0 * this.cd.baseFps, false);
        var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var value: Float = Math.random() * 0.15000000000000002;
        this.dx = -dir * (0.25 + value);
        this.dy = -0.25 + Math.random() * 0.35;
        this.magnetedTo = e;
        this.collisionMode = CollisionMode.None;
        this.hasGravity = false;
        this.magneting = true;
        super.hideUI();
    }

    public function allocateTo(e: Entity): Void {
        this.magnetedTo = e;
    }

    public function updateMagnet(pow: Float): Void {
        this.frict = 0.92 - 0.3 * pow;
        var magnetedTo: Entity = this.magnetedTo;
        var a: Float = (magnetedTo == null ? 0.0 : Math.atan2((magnetedTo.cy + magnetedTo.yr) * 24.0 - magnetedTo.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (magnetedTo.cx + magnetedTo.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        var s: Float = 0.06 + 0.25 * pow;
        this.dx += Math.cos(a) * s;
        this.dy += Math.sin(a) * s;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.magnetedTo != null) {
            if (!this.magnetedTo.destroyed) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                flag = !(levelMap.hasColl(cx2, cy2)) && !this.canBePickedUpBy(this.magnetedTo);
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.loseMagnet();
        }
        if (this.magnetedTo == null) {
            this.pickMagnetTarget();
        }
        if (this.magnetedTo != null && !this.magneting && !this.cd.has("pickLock")) {
            this.startMagnet(this.magnetedTo);
        }
        if (this.magneting) {
            var value: Float = this.magnetFrames / (this.magnetMaxDurationS * 30.0);
            this.updateMagnet((value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value)));
            this.magnetFrames += 1.0;
        }
        if (!this.cd.has("pickLock")) {
            this.pickUpdate();
        }
        if (this.magnetedTo == null && this.lifeTimer > 0.0) {
            this.lifeTimer -= 1.0;
            if (this.lifeTimer <= 0.0) {
                this.vanish();
            }
        }
    }

    public function pickUpdate(): Void {
        var pickFlag0: Bool = false;
        var pickFlag1: Bool = false;
        var pickLimit: Null<Int> = null;
        for (h in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
            var distSq: Float;
            if (h == null) {
                distSq = 99999.0;
            } else {
                var cx3: Int;
                cx3 = this.cx;
                var cx2: Float;
                cx2 = this.cx;
                var xr2: Float;
                xr2 = this.xr;
                var value2: Float;
                value2 = cx2 + this.xr;
                var hCx: Int;
                hCx = h.cx;
                var hCx2: Float;
                hCx2 = h.cx;
                var hXr: Float;
                hXr = h.xr;
                var value3: Float;
                value3 = value2 - (hCx2 + h.xr);
                var cy2: Int;
                cy2 = this.cy;
                var cy3: Float;
                cy3 = this.cy;
                var yr2: Float;
                yr2 = this.yr;
                var value4: Float;
                value4 = cy3 + this.yr;
                var hei2: Float;
                hei2 = this.hei;
                var value5: Float;
                value5 = value4 - 0.020833333333333332 * this.hei;
                var hCy: Int;
                hCy = h.cy;
                var hCy2: Float;
                hCy2 = h.cy;
                var hYr: Float;
                hYr = h.yr;
                var value6: Float;
                value6 = hCy2 + h.yr;
                var hHei: Float;
                hHei = h.hei;
                var value7: Float;
                value7 = value6 - 0.020833333333333332 * h.hei;
                distSq = value3 * value3 + (value5 - value7) * (value5 - value7);
            }
            var flag: Bool;
            if (this.pickDist * this.pickDist >= distSq) {
                var is2: Bool;
                is2 = Std.is(h, en.inter.Door);
                var flag2: Bool;
                if (!is2 && !Std.is(h, en.active.EtheralDoorSocle)) {
                    flag2 = false;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var hCx3: Int;
                    hCx3 = h.cx;
                    var hCy3: Int;
                    hCy3 = h.cy;
                    if (hCx3 >= 0 && hCx3 < levelMap.wid && hCy3 >= 0 && hCy3 < levelMap.hei) {
                        var wid2: Int;
                        wid2 = levelMap.wid;
                        flag2 = levelMap.collisions[hCx3 + hCy3 * levelMap.wid] & 1 != 0;
                    } else {
                        flag2 = true;
                    }
                }
                if (flag2) {
                    var hCx4: Int;
                    hCx4 = h.cx;
                    var leftHCx: Int;
                    leftHCx = h.cx - 1;
                    var hCy4: Int;
                    hCy4 = h.cy;
                    flag = super.sightCheckCase(leftHCx, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
                } else {
                    var cx4: Int;
                    cx4 = this.cx;
                    var cx5: Float;
                    cx5 = this.cx;
                    var xr3: Float;
                    xr3 = this.xr;
                    var n2: Int;
                    n2 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    var cy4: Int;
                    cy4 = this.cy;
                    var cy5: Float;
                    cy5 = this.cy;
                    var yr3: Float;
                    yr3 = this.yr;
                    var value8: Float;
                    value8 = (cy5 + this.yr) * 24.0;
                    var hei3: Float;
                    hei3 = this.hei;
                    var y: Int;
                    y = Std.int((value8 - this.hei * 0.5) / 24.0);
                    var hCx5: Int;
                    hCx5 = h.cx;
                    var hCx6: Float;
                    hCx6 = h.cx;
                    var hXr2: Float;
                    hXr2 = h.xr;
                    var n4: Int;
                    n4 = Std.int((hCx6 + h.xr) * 24.0 / 24.0);
                    var hCy5: Int;
                    hCy5 = h.cy;
                    var hCy6: Float;
                    hCy6 = h.cy;
                    var hYr2: Float;
                    hYr2 = h.yr;
                    var value9: Float;
                    value9 = (hCy6 + h.yr) * 24.0;
                    var hHei2: Float;
                    hHei2 = h.hei;
                    var y2: Int;
                    y2 = Std.int((value9 - h.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = y;
                        var n8: Int;
                        n8 = n4;
                        var n9: Int;
                        n9 = y2;
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var levelMap3: LevelMap;
                        var collisions: Array<Int>;
                        var wid: Int;
                        var n10: Int;
                        var collision: Int;
                        var flag3: Bool;
                        if (n2 >= 0 && n2 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                            var flag4: Bool;
                            if (n2 >= 0 && n2 < levelMap2.wid && y >= 0 && y < levelMap2.hei) {
                                var wid3: Int;
                                wid3 = levelMap2.wid;
                                flag4 = levelMap2.collisions[n2 + y * levelMap2.wid] & 1 != 0;
                            } else {
                                flag4 = true;
                            }
                            if (flag4) {
                                var wid5: Int;
                                wid5 = levelMap2.wid;
                                if (levelMap2.collisions[n2 + y * levelMap2.wid] & 4 == 0) {
                                    if (pickFlag0) {
                                        if (this._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = this._level.map;
                                        }
                                        if (n2 >= 0 && n2 < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                                            collisions = cast levelMap3.collisions;
                                            wid = levelMap3.wid;
                                            n10 = n2 + y * wid;
                                            collision = collisions[n10];
                                            if (collision & 8 != 0) {
                                                if (levelMap3.hasColl(n2, y + 1)) {
                                                    flag3 = ({ var probeY: Int = y - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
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
                            } else {
                                flag3 = true;
                            }
                        } else {
                            if (pickFlag0) {
                                if (this._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = this._level.map;
                                }
                                if (n2 >= 0 && n2 < levelMap3.wid && y >= 0 && y < levelMap3.hei) {
                                    collisions = cast levelMap3.collisions;
                                    wid = levelMap3.wid;
                                    n10 = n2 + y * wid;
                                    collision = collisions[n10];
                                    if (collision & 8 != 0) {
                                        if (levelMap3.hasColl(n2, y + 1)) {
                                            flag3 = ({ var probeY: Int = y - 1; n2 >= 0 && n2 < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[n2 + probeY * levelMap3.wid] & 512 != 0; });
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
                        }
                        var flag5: Bool;
                        if (!flag3) {
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var wid6: Int;
                            wid6 = levelMap4.wid;
                            var cellIdx: Int;
                            cellIdx = n2 + y * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast levelMap4.fastSpots;
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap6: LevelMap;
                            var collisions2: Array<Int>;
                            var wid28: Int;
                            var n12: Int;
                            var collision2: Int;
                            var flag7: Bool;
                            if (n4 >= 0 && n4 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                var flag8: Bool;
                                if (n4 >= 0 && n4 < levelMap5.wid && y2 >= 0 && y2 < levelMap5.hei) {
                                    var wid7: Int;
                                    wid7 = levelMap5.wid;
                                    flag8 = levelMap5.collisions[n4 + y2 * levelMap5.wid] & 1 != 0;
                                } else {
                                    flag8 = true;
                                }
                                if (flag8) {
                                    var wid8: Int;
                                    wid8 = levelMap5.wid;
                                    if (levelMap5.collisions[n4 + y2 * levelMap5.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = this._level.map;
                                            }
                                            if (n4 >= 0 && n4 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                                collisions2 = cast levelMap6.collisions;
                                                wid28 = levelMap6.wid;
                                                n12 = n4 + y2 * wid28;
                                                collision2 = collisions2[n12];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap6.hasColl(n4, y2 + 1)) {
                                                        flag7 = ({ var probeY: Int = y2 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                                    } else {
                                                        flag7 = true;
                                                    }
                                                } else {
                                                    flag7 = false;
                                                }
                                            } else {
                                                flag7 = false;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = true;
                                    }
                                } else {
                                    flag7 = true;
                                }
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = this._level.map;
                                    }
                                    if (n4 >= 0 && n4 < levelMap6.wid && y2 >= 0 && y2 < levelMap6.hei) {
                                        collisions2 = cast levelMap6.collisions;
                                        wid28 = levelMap6.wid;
                                        n12 = n4 + y2 * wid28;
                                        collision2 = collisions2[n12];
                                        if (collision2 & 8 != 0) {
                                            if (levelMap6.hasColl(n4, y2 + 1)) {
                                                flag7 = ({ var probeY: Int = y2 - 1; n4 >= 0 && n4 < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[n4 + probeY * levelMap6.wid] & 512 != 0; });
                                            } else {
                                                flag7 = true;
                                            }
                                        } else {
                                            flag7 = false;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            }
                            var flag9: Bool;
                            if (!flag7) {
                                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var wid9: Int;
                                wid9 = levelMap7.wid;
                                var cellIdx: Int;
                                cellIdx = n4 + y2 * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag9 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast levelMap7.fastSpots;
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag9 = true; } else { flag9 = false; }
                                }
                            } else {
                                flag9 = true;
                            }
                            flag6 = !flag9;
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            flag = false;
                        } else {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n4 - n2;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag10: Bool;
                            flag10 = absDy > absDiff;
                            if (flag10) {
                                n6 = y;
                                n7 = n2;
                                n8 = y2;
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
                            var diff2: Int;
                            diff2 = n8 - n6;
                            var diff3: Int;
                            diff3 = n9 - n7;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n24: Int;
                            n24 = Math.floor(diff2 / 2.0);
                            var n25: Int;
                            n25 = n7;
                            var n26: Int;
                            n26 = (n7 < n9 ? 1 : -1);
                            var flag11: Bool;
                            flag11 = true;
                            if (flag10) {
                                var n27: Int;
                                n27 = n8 + 1;
                                for (i in n6...n27) {
                                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap9: LevelMap;
                                    var collisions3: Array<Int>;
                                    var wid29: Int;
                                    var n28: Int;
                                    var collision3: Int;
                                    var flag12: Bool;
                                    if (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag13: Bool;
                                        if (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid4: Int;
                                            wid4 = levelMap8.wid;
                                            flag13 = levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag13 = true;
                                        }
                                        if (flag13) {
                                            var wid10: Int;
                                            wid10 = levelMap8.wid;
                                            if (levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = this._level.map;
                                                    }
                                                    if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        collisions3 = cast levelMap9.collisions;
                                                        wid29 = levelMap9.wid;
                                                        n28 = n25 + i * wid29;
                                                        collision3 = collisions3[n28];
                                                        if (collision3 & 8 != 0) {
                                                            if (levelMap9.hasColl(n25, i + 1)) {
                                                                flag12 = ({ var probeY: Int = i - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; });
                                                            } else {
                                                                flag12 = true;
                                                            }
                                                        } else {
                                                            flag12 = false;
                                                        }
                                                    } else {
                                                        flag12 = false;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = true;
                                            }
                                        } else {
                                            flag12 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = this._level.map;
                                            }
                                            if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collisions3 = cast levelMap9.collisions;
                                                wid29 = levelMap9.wid;
                                                n28 = n25 + i * wid29;
                                                collision3 = collisions3[n28];
                                                if (collision3 & 8 != 0) {
                                                    if (levelMap9.hasColl(n25, i + 1)) {
                                                        flag12 = ({ var probeY: Int = i - 1; n25 >= 0 && n25 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n25 + probeY * levelMap9.wid] & 512 != 0; });
                                                    } else {
                                                        flag12 = true;
                                                    }
                                                } else {
                                                    flag12 = false;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    }
                                    var flag14: Bool;
                                    if (!flag12) {
                                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid11: Int;
                                        wid11 = levelMap10.wid;
                                        var cellIdx: Int;
                                        cellIdx = n25 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n24 - absDiff3;
                                    n24 = diff;
                                    if (diff < 0) {
                                        n25 += n26;
                                        n24 += diff2;
                                    }
                                }
                            } else {
                                var n31: Int;
                                n31 = n8 + 1;
                                for (i2 in n6...n31) {
                                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap12: LevelMap;
                                    var collisions4: Array<Int>;
                                    var wid30: Int;
                                    var n32: Int;
                                    var collision4: Int;
                                    var flag15: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                        var flag16: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) {
                                            var wid12: Int;
                                            wid12 = levelMap11.wid;
                                            flag16 = levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag16 = true;
                                        }
                                        if (flag16) {
                                            var wid13: Int;
                                            wid13 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = this._level.map;
                                                    }
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                                        collisions4 = cast levelMap12.collisions;
                                                        wid30 = levelMap12.wid;
                                                        n32 = i2 + n25 * wid30;
                                                        collision4 = collisions4[n32];
                                                        if (collision4 & 8 != 0) {
                                                            if (levelMap12.hasColl(i2, n25 + 1)) {
                                                                flag15 = ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                            } else {
                                                                flag15 = true;
                                                            }
                                                        } else {
                                                            flag15 = false;
                                                        }
                                                    } else {
                                                        flag15 = false;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            flag15 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = this._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                                collisions4 = cast levelMap12.collisions;
                                                wid30 = levelMap12.wid;
                                                n32 = i2 + n25 * wid30;
                                                collision4 = collisions4[n32];
                                                if (collision4 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n25 + 1)) {
                                                        flag15 = ({ var probeY: Int = n25 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                    } else {
                                                        flag15 = true;
                                                    }
                                                } else {
                                                    flag15 = false;
                                                }
                                            } else {
                                                flag15 = false;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    }
                                    var flag17: Bool;
                                    if (!flag15) {
                                        var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid14: Int;
                                        wid14 = levelMap13.wid;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n25 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag17 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag17 = true; } else { flag17 = false; }
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    if (!flag17) {
                                        flag11 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n24 - absDiff3;
                                    n24 = diff;
                                    if (diff < 0) {
                                        n25 += n26;
                                        n24 += diff2;
                                    }
                                }
                            }
                            flag = flag11;
                        }
                    } else {
                        var n35: Int;
                        n35 = n2;
                        var n36: Int;
                        n36 = y;
                        var n37: Int;
                        n37 = n4;
                        var n38: Int;
                        n38 = y2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(n2, y) && isPositionEmptyWithoutOneWay(n4, y2)) {
                            var dy: Int;
                            dy = y2 - y;
                            var diff: Int;
                            diff = n4 - n2;
                            var absDy: Int;
                            absDy = (dy < 0 ? -dy : dy);
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var flag18: Bool;
                            flag18 = absDy > absDiff;
                            if (flag18) {
                                n35 = y;
                                n36 = n2;
                                n37 = y2;
                                n38 = n4;
                            }
                            if (n37 < n35) {
                                var n43: Int;
                                n43 = n35;
                                n35 = n37;
                                n37 = n43;
                                var n44: Int;
                                n44 = n36;
                                n36 = n38;
                                n38 = n44;
                            }
                            var diff2: Int;
                            diff2 = n37 - n35;
                            var diff3: Int;
                            diff3 = n38 - n36;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n49: Int;
                            n49 = Math.floor(diff2 / 2.0);
                            var n50: Int;
                            n50 = n36;
                            var n51: Int;
                            n51 = (n36 < n38 ? 1 : -1);
                            var flag19: Bool;
                            flag19 = true;
                            if (flag18) {
                                var n52: Int;
                                n52 = n37 + 1;
                                for (i3 in n35...n52) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n50, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n49 - absDiff3;
                                    n49 = diff;
                                    if (diff < 0) {
                                        n50 += n51;
                                        n49 += diff2;
                                    }
                                }
                            } else {
                                var n54: Int;
                                n54 = n37 + 1;
                                for (i4 in n35...n54) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n50);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag19 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n49 - absDiff3;
                                    n49 = diff;
                                    if (diff < 0) {
                                        n50 += n51;
                                        n49 += diff2;
                                    }
                                }
                            }
                            flag = flag19;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag && this.canBePickedUpBy(h) && (this.magnetedTo == null || !Std.is(this.magnetedTo, en.mob.U28_VacuumCleaner))) {
                this.pickUp(h);
                super.destroy();
                break;
            }
        }
        for (m in (cast this._level.entitiesByClass.get(40139) : Array<en.mob.U28_VacuumCleaner>)) {
            var distSq: Float;
            if (m == null) {
                distSq = 99999.0;
            } else {
                var cx6: Int;
                cx6 = this.cx;
                var cx7: Float;
                cx7 = this.cx;
                var xr4: Float;
                xr4 = this.xr;
                var value11: Float;
                value11 = cx7 + this.xr;
                var mCx: Int;
                mCx = m.cx;
                var mCx2: Float;
                mCx2 = m.cx;
                var mXr: Float;
                mXr = m.xr;
                var value12: Float;
                value12 = value11 - (mCx2 + m.xr);
                var cy6: Int;
                cy6 = this.cy;
                var cy7: Float;
                cy7 = this.cy;
                var yr4: Float;
                yr4 = this.yr;
                var value13: Float;
                value13 = cy7 + this.yr;
                var hei4: Float;
                hei4 = this.hei;
                var value14: Float;
                value14 = value13 - 0.020833333333333332 * this.hei;
                var mCy: Int;
                mCy = m.cy;
                var mCy2: Float;
                mCy2 = m.cy;
                var mYr: Float;
                mYr = m.yr;
                var value15: Float;
                value15 = mCy2 + m.yr;
                var mHei: Float;
                mHei = m.hei;
                var value16: Float;
                value16 = value15 - 0.020833333333333332 * m.hei;
                distSq = value12 * value12 + (value14 - value16) * (value14 - value16);
            }
            var flag22: Bool;
            if (this.pickDist * this.pickDist >= distSq) {
                var is3: Bool;
                is3 = Std.is(m, en.inter.Door);
                var flag23: Bool;
                if (!is3 && !Std.is(m, en.active.EtheralDoorSocle)) {
                    flag23 = false;
                } else {
                    var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                    var mCx3: Int;
                    mCx3 = m.cx;
                    var mCy3: Int;
                    mCy3 = m.cy;
                    if (mCx3 >= 0 && mCx3 < levelMap14.wid && mCy3 >= 0 && mCy3 < levelMap14.hei) {
                        var wid15: Int;
                        wid15 = levelMap14.wid;
                        flag23 = levelMap14.collisions[mCx3 + mCy3 * levelMap14.wid] & 1 != 0;
                    } else {
                        flag23 = true;
                    }
                }
                if (flag23) {
                    var mCx4: Int;
                    mCx4 = m.cx;
                    var leftMCx: Int;
                    leftMCx = m.cx - 1;
                    var mCy4: Int;
                    mCy4 = m.cy;
                    flag22 = super.sightCheckCase(leftMCx, m.cy, (null : Null<Int>)) || super.sightCheckCase(m.cx + 1, m.cy, (null : Null<Int>));
                } else {
                    var cx8: Int;
                    cx8 = this.cx;
                    var cx9: Float;
                    cx9 = this.cx;
                    var xr5: Float;
                    xr5 = this.xr;
                    var cx: Int;
                    cx = Std.int((cx9 + this.xr) * 24.0 / 24.0);
                    var cy8: Int;
                    cy8 = this.cy;
                    var cy9: Float;
                    cy9 = this.cy;
                    var yr5: Float;
                    yr5 = this.yr;
                    var value17: Float;
                    value17 = (cy9 + this.yr) * 24.0;
                    var hei5: Float;
                    hei5 = this.hei;
                    var n58: Int;
                    n58 = Std.int((value17 - this.hei * 0.5) / 24.0);
                    var mCx5: Int;
                    mCx5 = m.cx;
                    var mCx6: Float;
                    mCx6 = m.cx;
                    var mXr2: Float;
                    mXr2 = m.xr;
                    var cx2: Int;
                    cx2 = Std.int((mCx6 + m.xr) * 24.0 / 24.0);
                    var mCy5: Int;
                    mCy5 = m.cy;
                    var mCy6: Float;
                    mCy6 = m.cy;
                    var mYr2: Float;
                    mYr2 = m.yr;
                    var value18: Float;
                    value18 = (mCy6 + m.yr) * 24.0;
                    var mHei2: Float;
                    mHei2 = m.hei;
                    var n60: Int;
                    n60 = Std.int((value18 - m.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n61: Int;
                        n61 = cx;
                        var n62: Int;
                        n62 = n58;
                        var n63: Int;
                        n63 = cx2;
                        var n64: Int;
                        n64 = n60;
                        var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                        var levelMap16: LevelMap;
                        var collisions5: Array<Int>;
                        var wid31: Int;
                        var n65: Int;
                        var collision5: Int;
                        var flag24: Bool;
                        if (cx >= 0 && cx < levelMap15.wid && n58 >= 0 && n58 < levelMap15.hei) {
                            var flag25: Bool;
                            if (cx >= 0 && cx < levelMap15.wid && n58 >= 0 && n58 < levelMap15.hei) {
                                var wid16: Int;
                                wid16 = levelMap15.wid;
                                flag25 = levelMap15.collisions[cx + n58 * levelMap15.wid] & 1 != 0;
                            } else {
                                flag25 = true;
                            }
                            if (flag25) {
                                var wid17: Int;
                                wid17 = levelMap15.wid;
                                if (levelMap15.collisions[cx + n58 * levelMap15.wid] & 4 == 0) {
                                    if (pickFlag0) {
                                        if (this._level == null) {
                                            levelMap16 = null;
                                        } else {
                                            levelMap16 = this._level.map;
                                        }
                                        if (cx >= 0 && cx < levelMap16.wid && n58 >= 0 && n58 < levelMap16.hei) {
                                            collisions5 = cast levelMap16.collisions;
                                            wid31 = levelMap16.wid;
                                            n65 = cx + n58 * wid31;
                                            collision5 = collisions5[n65];
                                            if (collision5 & 8 != 0) {
                                                if (levelMap16.hasColl(cx, n58 + 1)) {
                                                    flag24 = ({ var probeY: Int = n58 - 1; cx >= 0 && cx < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[cx + probeY * levelMap16.wid] & 512 != 0; });
                                                } else {
                                                    flag24 = true;
                                                }
                                            } else {
                                                flag24 = false;
                                            }
                                        } else {
                                            flag24 = false;
                                        }
                                    } else {
                                        flag24 = false;
                                    }
                                } else {
                                    flag24 = true;
                                }
                            } else {
                                flag24 = true;
                            }
                        } else {
                            if (pickFlag0) {
                                if (this._level == null) {
                                    levelMap16 = null;
                                } else {
                                    levelMap16 = this._level.map;
                                }
                                if (cx >= 0 && cx < levelMap16.wid && n58 >= 0 && n58 < levelMap16.hei) {
                                    collisions5 = cast levelMap16.collisions;
                                    wid31 = levelMap16.wid;
                                    n65 = cx + n58 * wid31;
                                    collision5 = collisions5[n65];
                                    if (collision5 & 8 != 0) {
                                        if (levelMap16.hasColl(cx, n58 + 1)) {
                                            flag24 = ({ var probeY: Int = n58 - 1; cx >= 0 && cx < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[cx + probeY * levelMap16.wid] & 512 != 0; });
                                        } else {
                                            flag24 = true;
                                        }
                                    } else {
                                        flag24 = false;
                                    }
                                } else {
                                    flag24 = false;
                                }
                            } else {
                                flag24 = false;
                            }
                        }
                        var flag26: Bool;
                        if (!flag24) {
                            var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                            var pickLimit6: Int;
                            pickLimit6 = cast(pickLimit, Int);
                            var wid18: Int;
                            wid18 = levelMap17.wid;
                            var cellIdx: Int;
                            cellIdx = cx + n58 * levelMap17.wid;
                            if (cellIdx >= levelMap17.fastSpots.length) {
                                flag26 = false;
                            } else {
                                var fastSpots6: Array<SpotFlags>;
                                fastSpots6 = cast levelMap17.fastSpots;
                                var fastSpot5: SpotFlags;
                                fastSpot5 = levelMap17.fastSpots[cellIdx];
                                if (fastSpot5 != null && (pickLimit6 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << pickLimit6 != 0) { flag26 = true; } else { flag26 = false; }
                            }
                        } else {
                            flag26 = true;
                        }
                        var flag27: Bool;
                        if (flag26) {
                            var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap19: LevelMap;
                            var collisions6: Array<Int>;
                            var wid32: Int;
                            var n67: Int;
                            var collision6: Int;
                            var flag28: Bool;
                            if (cx2 >= 0 && cx2 < levelMap18.wid && n60 >= 0 && n60 < levelMap18.hei) {
                                var flag29: Bool;
                                if (cx2 >= 0 && cx2 < levelMap18.wid && n60 >= 0 && n60 < levelMap18.hei) {
                                    var wid19: Int;
                                    wid19 = levelMap18.wid;
                                    flag29 = levelMap18.collisions[cx2 + n60 * levelMap18.wid] & 1 != 0;
                                } else {
                                    flag29 = true;
                                }
                                if (flag29) {
                                    var wid20: Int;
                                    wid20 = levelMap18.wid;
                                    if (levelMap18.collisions[cx2 + n60 * levelMap18.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap19 = null;
                                            } else {
                                                levelMap19 = this._level.map;
                                            }
                                            if (cx2 >= 0 && cx2 < levelMap19.wid && n60 >= 0 && n60 < levelMap19.hei) {
                                                collisions6 = cast levelMap19.collisions;
                                                wid32 = levelMap19.wid;
                                                n67 = cx2 + n60 * wid32;
                                                collision6 = collisions6[n67];
                                                if (collision6 & 8 != 0) {
                                                    if (levelMap19.hasColl(cx2, n60 + 1)) {
                                                        flag28 = ({ var probeY: Int = n60 - 1; cx2 >= 0 && cx2 < levelMap19.wid && probeY >= 0 && probeY < levelMap19.hei && levelMap19.collisions[cx2 + probeY * levelMap19.wid] & 512 != 0; });
                                                    } else {
                                                        flag28 = true;
                                                    }
                                                } else {
                                                    flag28 = false;
                                                }
                                            } else {
                                                flag28 = false;
                                            }
                                        } else {
                                            flag28 = false;
                                        }
                                    } else {
                                        flag28 = true;
                                    }
                                } else {
                                    flag28 = true;
                                }
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        levelMap19 = null;
                                    } else {
                                        levelMap19 = this._level.map;
                                    }
                                    if (cx2 >= 0 && cx2 < levelMap19.wid && n60 >= 0 && n60 < levelMap19.hei) {
                                        collisions6 = cast levelMap19.collisions;
                                        wid32 = levelMap19.wid;
                                        n67 = cx2 + n60 * wid32;
                                        collision6 = collisions6[n67];
                                        if (collision6 & 8 != 0) {
                                            if (levelMap19.hasColl(cx2, n60 + 1)) {
                                                flag28 = ({ var probeY: Int = n60 - 1; cx2 >= 0 && cx2 < levelMap19.wid && probeY >= 0 && probeY < levelMap19.hei && levelMap19.collisions[cx2 + probeY * levelMap19.wid] & 512 != 0; });
                                            } else {
                                                flag28 = true;
                                            }
                                        } else {
                                            flag28 = false;
                                        }
                                    } else {
                                        flag28 = false;
                                    }
                                } else {
                                    flag28 = false;
                                }
                            }
                            var flag30: Bool;
                            if (!flag28) {
                                var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit7: Int;
                                pickLimit7 = cast(pickLimit, Int);
                                var wid21: Int;
                                wid21 = levelMap20.wid;
                                var cellIdx: Int;
                                cellIdx = cx2 + n60 * levelMap20.wid;
                                if (cellIdx >= levelMap20.fastSpots.length) {
                                    flag30 = false;
                                } else {
                                    var fastSpots7: Array<SpotFlags>;
                                    fastSpots7 = cast levelMap20.fastSpots;
                                    var fastSpot6: SpotFlags;
                                    fastSpot6 = levelMap20.fastSpots[cellIdx];
                                    if (fastSpot6 != null && (pickLimit7 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << pickLimit7 != 0) { flag30 = true; } else { flag30 = false; }
                                }
                            } else {
                                flag30 = true;
                            }
                            flag27 = !flag30;
                        } else {
                            flag27 = true;
                        }
                        if (flag27) {
                            flag22 = false;
                        } else {
                            var diff: Int;
                            diff = n60 - n58;
                            var dx: Int;
                            dx = cx2 - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDx: Int;
                            absDx = (dx < 0 ? -dx : dx);
                            var flag31: Bool;
                            flag31 = absDiff > absDx;
                            if (flag31) {
                                n61 = n58;
                                n62 = cx;
                                n63 = n60;
                                n64 = cx2;
                            }
                            if (n63 < n61) {
                                var n73: Int;
                                n73 = n61;
                                n61 = n63;
                                n63 = n73;
                                var n74: Int;
                                n74 = n62;
                                n62 = n64;
                                n64 = n74;
                            }
                            var diff2: Int;
                            diff2 = n63 - n61;
                            var diff3: Int;
                            diff3 = n64 - n62;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n79: Int;
                            n79 = Math.floor(diff2 / 2.0);
                            var n80: Int;
                            n80 = n62;
                            var n81: Int;
                            n81 = (n62 < n64 ? 1 : -1);
                            var flag32: Bool;
                            flag32 = true;
                            if (flag31) {
                                var n82: Int;
                                n82 = n63 + 1;
                                for (i5 in n61...n82) {
                                    var levelMap21: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap22: LevelMap;
                                    var collisions7: Array<Int>;
                                    var wid33: Int;
                                    var n83: Int;
                                    var collision7: Int;
                                    var flag33: Bool;
                                    if (n80 >= 0 && n80 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) {
                                        var flag34: Bool;
                                        if (n80 >= 0 && n80 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) {
                                            var wid22: Int;
                                            wid22 = levelMap21.wid;
                                            flag34 = levelMap21.collisions[n80 + i5 * levelMap21.wid] & 1 != 0;
                                        } else {
                                            flag34 = true;
                                        }
                                        if (flag34) {
                                            var wid23: Int;
                                            wid23 = levelMap21.wid;
                                            if (levelMap21.collisions[n80 + i5 * levelMap21.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        levelMap22 = null;
                                                    } else {
                                                        levelMap22 = this._level.map;
                                                    }
                                                    if (n80 >= 0 && n80 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                                        collisions7 = cast levelMap22.collisions;
                                                        wid33 = levelMap22.wid;
                                                        n83 = n80 + i5 * wid33;
                                                        collision7 = collisions7[n83];
                                                        if (collision7 & 8 != 0) {
                                                            if (levelMap22.hasColl(n80, i5 + 1)) {
                                                                flag33 = ({ var probeY: Int = i5 - 1; n80 >= 0 && n80 < levelMap22.wid && probeY >= 0 && probeY < levelMap22.hei && levelMap22.collisions[n80 + probeY * levelMap22.wid] & 512 != 0; });
                                                            } else {
                                                                flag33 = true;
                                                            }
                                                        } else {
                                                            flag33 = false;
                                                        }
                                                    } else {
                                                        flag33 = false;
                                                    }
                                                } else {
                                                    flag33 = false;
                                                }
                                            } else {
                                                flag33 = true;
                                            }
                                        } else {
                                            flag33 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap22 = null;
                                            } else {
                                                levelMap22 = this._level.map;
                                            }
                                            if (n80 >= 0 && n80 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                                collisions7 = cast levelMap22.collisions;
                                                wid33 = levelMap22.wid;
                                                n83 = n80 + i5 * wid33;
                                                collision7 = collisions7[n83];
                                                if (collision7 & 8 != 0) {
                                                    if (levelMap22.hasColl(n80, i5 + 1)) {
                                                        flag33 = ({ var probeY: Int = i5 - 1; n80 >= 0 && n80 < levelMap22.wid && probeY >= 0 && probeY < levelMap22.hei && levelMap22.collisions[n80 + probeY * levelMap22.wid] & 512 != 0; });
                                                    } else {
                                                        flag33 = true;
                                                    }
                                                } else {
                                                    flag33 = false;
                                                }
                                            } else {
                                                flag33 = false;
                                            }
                                        } else {
                                            flag33 = false;
                                        }
                                    }
                                    var flag35: Bool;
                                    if (!flag33) {
                                        var levelMap23: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit8: Int;
                                        pickLimit8 = cast(pickLimit, Int);
                                        var wid24: Int;
                                        wid24 = levelMap23.wid;
                                        var cellIdx: Int;
                                        cellIdx = n80 + i5 * levelMap23.wid;
                                        if (cellIdx >= levelMap23.fastSpots.length) {
                                            flag35 = false;
                                        } else {
                                            var fastSpots8: Array<SpotFlags>;
                                            fastSpots8 = cast levelMap23.fastSpots;
                                            var fastSpot7: SpotFlags;
                                            fastSpot7 = levelMap23.fastSpots[cellIdx];
                                            if (fastSpot7 != null && (pickLimit8 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << pickLimit8 != 0) { flag35 = true; } else { flag35 = false; }
                                        }
                                    } else {
                                        flag35 = true;
                                    }
                                    if (!flag35) {
                                        flag32 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n79 - absDiff3;
                                    n79 = diff;
                                    if (diff < 0) {
                                        n80 += n81;
                                        n79 += diff2;
                                    }
                                }
                            } else {
                                var n86: Int;
                                n86 = n63 + 1;
                                for (i6 in n61...n86) {
                                    var levelMap24: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap25: LevelMap;
                                    var collisions8: Array<Int>;
                                    var wid34: Int;
                                    var n87: Int;
                                    var collision8: Int;
                                    var flag36: Bool;
                                    if (i6 >= 0 && i6 < levelMap24.wid && n80 >= 0 && n80 < levelMap24.hei) {
                                        var flag37: Bool;
                                        if (i6 >= 0 && i6 < levelMap24.wid && n80 >= 0 && n80 < levelMap24.hei) {
                                            var wid25: Int;
                                            wid25 = levelMap24.wid;
                                            flag37 = levelMap24.collisions[i6 + n80 * levelMap24.wid] & 1 != 0;
                                        } else {
                                            flag37 = true;
                                        }
                                        if (flag37) {
                                            var wid26: Int;
                                            wid26 = levelMap24.wid;
                                            if (levelMap24.collisions[i6 + n80 * levelMap24.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        levelMap25 = null;
                                                    } else {
                                                        levelMap25 = this._level.map;
                                                    }
                                                    if (i6 >= 0 && i6 < levelMap25.wid && n80 >= 0 && n80 < levelMap25.hei) {
                                                        collisions8 = cast levelMap25.collisions;
                                                        wid34 = levelMap25.wid;
                                                        n87 = i6 + n80 * wid34;
                                                        collision8 = collisions8[n87];
                                                        if (collision8 & 8 != 0) {
                                                            if (levelMap25.hasColl(i6, n80 + 1)) {
                                                                flag36 = ({ var probeY: Int = n80 - 1; i6 >= 0 && i6 < levelMap25.wid && probeY >= 0 && probeY < levelMap25.hei && levelMap25.collisions[i6 + probeY * levelMap25.wid] & 512 != 0; });
                                                            } else {
                                                                flag36 = true;
                                                            }
                                                        } else {
                                                            flag36 = false;
                                                        }
                                                    } else {
                                                        flag36 = false;
                                                    }
                                                } else {
                                                    flag36 = false;
                                                }
                                            } else {
                                                flag36 = true;
                                            }
                                        } else {
                                            flag36 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap25 = null;
                                            } else {
                                                levelMap25 = this._level.map;
                                            }
                                            if (i6 >= 0 && i6 < levelMap25.wid && n80 >= 0 && n80 < levelMap25.hei) {
                                                collisions8 = cast levelMap25.collisions;
                                                wid34 = levelMap25.wid;
                                                n87 = i6 + n80 * wid34;
                                                collision8 = collisions8[n87];
                                                if (collision8 & 8 != 0) {
                                                    if (levelMap25.hasColl(i6, n80 + 1)) {
                                                        flag36 = ({ var probeY: Int = n80 - 1; i6 >= 0 && i6 < levelMap25.wid && probeY >= 0 && probeY < levelMap25.hei && levelMap25.collisions[i6 + probeY * levelMap25.wid] & 512 != 0; });
                                                    } else {
                                                        flag36 = true;
                                                    }
                                                } else {
                                                    flag36 = false;
                                                }
                                            } else {
                                                flag36 = false;
                                            }
                                        } else {
                                            flag36 = false;
                                        }
                                    }
                                    var flag38: Bool;
                                    if (!flag36) {
                                        var levelMap26: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit9: Int;
                                        pickLimit9 = cast(pickLimit, Int);
                                        var wid27: Int;
                                        wid27 = levelMap26.wid;
                                        var cellIdx: Int;
                                        cellIdx = i6 + n80 * levelMap26.wid;
                                        if (cellIdx >= levelMap26.fastSpots.length) {
                                            flag38 = false;
                                        } else {
                                            var fastSpots9: Array<SpotFlags>;
                                            fastSpots9 = cast levelMap26.fastSpots;
                                            var fastSpot8: SpotFlags;
                                            fastSpot8 = levelMap26.fastSpots[cellIdx];
                                            if (fastSpot8 != null && (pickLimit9 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << pickLimit9 != 0) { flag38 = true; } else { flag38 = false; }
                                        }
                                    } else {
                                        flag38 = true;
                                    }
                                    if (!flag38) {
                                        flag32 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n79 - absDiff3;
                                    n79 = diff;
                                    if (diff < 0) {
                                        n80 += n81;
                                        n79 += diff2;
                                    }
                                }
                            }
                            flag22 = flag32;
                        }
                    } else {
                        var n90: Int;
                        n90 = cx;
                        var n91: Int;
                        n91 = n58;
                        var n92: Int;
                        n92 = cx2;
                        var n93: Int;
                        n93 = n60;
                        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (pickFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay2(cx, n58) && isPositionEmptyWithoutOneWay2(cx2, n60)) {
                            var diff: Int;
                            diff = n60 - n58;
                            var dx: Int;
                            dx = cx2 - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDx: Int;
                            absDx = (dx < 0 ? -dx : dx);
                            var flag39: Bool;
                            flag39 = absDiff > absDx;
                            if (flag39) {
                                n90 = n58;
                                n91 = cx;
                                n92 = n60;
                                n93 = cx2;
                            }
                            if (n92 < n90) {
                                var n98: Int;
                                n98 = n90;
                                n90 = n92;
                                n92 = n98;
                                var n99: Int;
                                n99 = n91;
                                n91 = n93;
                                n93 = n99;
                            }
                            var diff2: Int;
                            diff2 = n92 - n90;
                            var diff3: Int;
                            diff3 = n93 - n91;
                            var absDiff3: Int;
                            var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                            absDiff3 = Math.floor(absDiff2);
                            var n104: Int;
                            n104 = Math.floor(diff2 / 2.0);
                            var n105: Int;
                            n105 = n91;
                            var n106: Int;
                            n106 = (n91 < n93 ? 1 : -1);
                            var flag40: Bool;
                            flag40 = true;
                            if (flag39) {
                                var n107: Int;
                                n107 = n92 + 1;
                                for (i7 in n90...n107) {
                                    var flag41: Bool;
                                    flag41 = isPositionEmptyWithoutOneWay2(n105, i7);
                                    if (!flag41) {
                                        flag40 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n104 - absDiff3;
                                    n104 = diff;
                                    if (diff < 0) {
                                        n105 += n106;
                                        n104 += diff2;
                                    }
                                }
                            } else {
                                var n109: Int;
                                n109 = n92 + 1;
                                for (i8 in n90...n109) {
                                    var flag42: Bool;
                                    flag42 = isPositionEmptyWithoutOneWay2(i8, n105);
                                    if (!flag42) {
                                        flag40 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n104 - absDiff3;
                                    n104 = diff;
                                    if (diff < 0) {
                                        n105 += n106;
                                        n104 += diff2;
                                    }
                                }
                            }
                            flag22 = flag40;
                        } else {
                            flag22 = false;
                        }
                    }
                }
            } else {
                flag22 = false;
            }
            if (flag22) {
                this.pickUpByEntity(m);
                super.destroy();
                break;
            }
        }
    }

    public function pickMagnetTarget(): Void {
        var dist: Float;
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        if (this.canBePickedByEntity) {
            var mobStealing: en.Mob = null;
            var mobDistance: Float = -1.0;
            var maxVacuumDist: Float = cast((cast Data.mob.byId.get("U28_VacuumCleaner") : Rows.MobRow).props.range, Float);
            for (m in (cast this._level.entitiesByClass.get(40139) : Array<en.mob.U28_VacuumCleaner>)) {
                if (m == null) {
                    dist = 99999.0;
                } else {
                    if (m == null) {
                        distSq = 99999.0;
                    } else {
                        dx = this.cx + this.xr - (m.cx + m.xr);
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (m.cy + m.yr - 0.020833333333333332 * m.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (dist < maxVacuumDist && (mobDistance == -1.0 || mobDistance >= dist)) {
                    mobStealing = m;
                    mobDistance = dist;
                }
            }
            if (mobStealing != null) {
                this.allocateTo(mobStealing);
                return;
            }
        }
        for (h in (cast this._level.entitiesByClass.get(60929) : Array<en.Hero>)) {
            if (this.canBePickedUpBy(h)) {
                this.allocateTo(h);
                return;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Loot.__eclids;
    }
}
