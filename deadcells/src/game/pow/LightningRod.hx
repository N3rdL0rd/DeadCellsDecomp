// This file has been completely decompiled.
package pow;

import achievements.EAchievement;
import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Bresenham;
import libs.misc.Color;
import libs.misc.Lib;
import tool.Cooldown.__ClosureCtx_20234;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class LightningRod extends Power {
    @:s public var rod: en.Rod;
    @:s public var prevPow: pow.LightningRod;
    @:s public var nextPow: pow.LightningRod;
    @:s public var first: Bool;
    @:s public var cdPerUseF: Null<Float>;
    @:s public var cdProgressF: Null<Float>;

    public function new(owner: Entity, item: tool.InventItem, cdPerUseF: Null<Float>, cdProgressF: Null<Float>) {
        super(owner, item);
        this.cdPerUseF = cdPerUseF;
        this.cdProgressF = cdProgressF;
        var runningPowers: Array<pow.LightningRod> = cast owner._level.getRunningPowers(pow.LightningRod, owner, item, ([] : Array<Power>));
        var runningPowersLength: Int = runningPowers.length;
        var itemData: Rows.ItemRow2;
        var enumParam: String;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam596):
                        enumParam = enumParam596;
                    case Active(enumParam597):
                        enumParam = enumParam597;
                    case Talisman(enumParam598):
                        enumParam = enumParam598;
                    case BagItem(enumParam599):
                        enumParam = enumParam599;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam600):
                        enumParam = enumParam600;
                    case PreciousLoot(enumParam601):
                        enumParam = enumParam601;
                    case Meta(enumParam602):
                        enumParam = enumParam602;
                    case Perk(enumParam603):
                        enumParam = enumParam603;
                    case Skin(enumParam604):
                        enumParam = enumParam604;
                    case Head(enumParam605):
                        enumParam = enumParam605;
                    case Aspect(enumParam606):
                        enumParam = enumParam606;
                    case BossRushStatueUnlock(enumParam607):
                        enumParam = enumParam607;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        if (cast(itemData.props.count, Int) < runningPowersLength) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        item.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(241172480);
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        return { i: Std.int(frames / this.cd.baseFps), max: null };
    };
        var flag: Bool = ((runningPowers.length != 1 && (runningPowers.length < 2 || runningPowers[0].first)) ? false : true);
        this.first = flag;
        for (other in runningPowers) {
            if (other != this && other.nextPow == null) {
                other.nextPow = this;
                this.prevPow = other;
                break;
            }
        }
        (cast this.owner : en.Hero).resetCooldownForItem(item);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam608):
                        enumParam = enumParam608;
                    case Active(enumParam609):
                        enumParam = enumParam609;
                    case Talisman(enumParam610):
                        enumParam = enumParam610;
                    case BagItem(enumParam611):
                        enumParam = enumParam611;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam612):
                        enumParam = enumParam612;
                    case PreciousLoot(enumParam613):
                        enumParam = enumParam613;
                    case Meta(enumParam614):
                        enumParam = enumParam614;
                    case Perk(enumParam615):
                        enumParam = enumParam615;
                    case Skin(enumParam616):
                        enumParam = enumParam616;
                    case Head(enumParam617):
                        enumParam = enumParam617;
                    case Aspect(enumParam618):
                        enumParam = enumParam618;
                    case BossRushStatueUnlock(enumParam619):
                        enumParam = enumParam619;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        super.setDurationS(super.getModifiedDuration(cast(itemData2.props.duration, Float)));
        var runningPowersLength2: Int = runningPowers.length;
        var itemData3: Rows.ItemRow2;
        if (this.item == null) {
            itemData3 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam620):
                        enumParam = enumParam620;
                    case Active(enumParam621):
                        enumParam = enumParam621;
                    case Talisman(enumParam622):
                        enumParam = enumParam622;
                    case BagItem(enumParam623):
                        enumParam = enumParam623;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam624):
                        enumParam = enumParam624;
                    case PreciousLoot(enumParam625):
                        enumParam = enumParam625;
                    case Meta(enumParam626):
                        enumParam = enumParam626;
                    case Perk(enumParam627):
                        enumParam = enumParam627;
                    case Skin(enumParam628):
                        enumParam = enumParam628;
                    case Head(enumParam629):
                        enumParam = enumParam629;
                    case Aspect(enumParam630):
                        enumParam = enumParam630;
                    case BossRushStatueUnlock(enumParam631):
                        enumParam = enumParam631;
                }
                item5._itemData = dataItem3.byId.get(enumParam);
            }
            itemData3 = (cast item5._itemData);
        }
        var isLastRod: Bool = runningPowersLength2 >= cast(itemData3.props.count, Int) && !this.first;
        var rod2: en.Rod = new en.Rod(owner._level, owner.cx, owner.cy, this, isLastRod);
        rod2.init();
        this.rod = rod2;
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_lightning_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var rod3: en.Rod = this.rod;
        var rod4: en.Rod = this.rod;
        lAudio.playEventAt(loadCache, (rod3.cx + rod3.xr) * 24.0, (rod4.cy + rod4.yr) * 24.0, null, null, null);
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var rtParticlePow = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.owner._level.fx;
        var fxAtlas: SpriteLib = Assets.fx;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxLethalFall: tool.FxTileCache.FxTile = assetsFxTile._fxLethalFall[Std.random(assetsFxTile._fxLethalFall.length)];
        var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
        var fxLineWhite2: tool.FxTileCache.FxTile = assetsFxTile2._fxLineWhite[Std.random(assetsFxTile2._fxLineWhite.length)];
        var lineColor: Int = 4871097;
        var rod5: en.Rod = this.rod;
        var value: Float = (rod5.cx + rod5.xr) * 24.0;
        var rod6: en.Rod = this.rod;
        var value2: Float = (rod6.cy + rod6.yr) * 24.0 - rod6.hei * 0.5;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var fxLineWhite: tool.FxTileCache.FxTile = fxLineWhite2;
        var color: Int = lineColor;
        var x: Float = value;
        var y: Float = value2;
        var p: HParticle = fx.allocTop(fxLethalFall, x, y + 20.0, (null : { var __alloc: Int; }));
        p.colorize(color);
        {
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(pT.height);
        }
        p.animXr = 0.5;
        p.animYr = 1.0;
        p.playAnimAndKill(fxAtlas, "fxLethalFall", 2.5);
        p.scaleX = p.scaleY = 0.5;
        var n: Int = 5;
        for (i in 0...n) {
            p = fx.allocTop(fxLineWhite, x + rnd(0.0, 3.0, true), y + rnd(0.0, 15.0), (null : { var __alloc: Int; }));
            var rnd2: Float = rnd(0.4, 0.6);
            if (rnd2 < p.a) {
                p.a = rnd2;
            }
            p.maxAlpha = rnd2;
            p.alphaFlicker = 0.2;
            p.colorize(color);
            var pT2: h2d.Tile = p.t;
            pT2.dx = -Std.int(0.25 * pT2.width);
            pT2.dy = -Std.int(0.5 * pT2.height);
            p.animXr = 0.25;
            p.animYr = 0.5;
            p.rotation = -1.57;
            var rnd3: Float = rnd(5.0, 10.0);
            p.scaleX = rnd3 / p.t.width;
            p.scaleY = rnd(0.2, 0.5);
            p.scaleMul = 0.95;
            p.dy = -rnd(2.0, 4.0);
            p.frictX = p.frictY = 0.8;
            p.set_lifeS(rnd(0.05, 0.1));
        }
        n = 10;
        for (i in 0...n) {
            p = fx.allocTop(fxLineWhite, x + rnd(0.0, 2.0, true), y - rnd(1.0, 4.0), (null : { var __alloc: Int; }));
            p.colorize(color);
            var rnd4: Float = rnd(2.0, 5.0);
            var value3: Float = y - p.y;
            var value4: Float = Math.atan2(value3, x - p.x);
            var value5: Float = Math.cos(value4);
            p.dx = -value5 * rnd4;
            var value6: Float = Math.sin(value4);
            p.dy = -value6 * rnd4;
            var rotation: Float = Math.atan2(p.dy, p.dx);
            p.rotation = rotation;
            p.scaleMul = rnd(0.85, 0.9);
            p.scaleX = rnd(1.0, 3.0);
            p.frictX = p.frictY = rnd(0.7, 0.9);
            p.set_lifeS(rnd(0.2, 0.6));
            p.alphaFlicker = 0.4;
        }
        if (!this.first) {
            var ownerCd: tool.Cooldown = owner.cd;
            ownerCd._setF(482344960, 0.2 * owner.cd.baseFps, false);
        }
    }

    public override function onReload(): Void {
        super.onReload();
        if (this.rod != null) {
            this.rod.power = this;
            this.rod.onReload();
        }
    }

    public function isBetween(e: Entity, prevPoint: tool.FPoint): Bool {
        var points: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(Std.int(prevPoint.x / 24.0), Std.int(prevPoint.y / 24.0) - 1, this.rod.cx, this.rod.cy, null);
        var eRadius: Float = e.radius;
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam95):
                        enumParam = enumParam95;
                    case Active(enumParam96):
                        enumParam = enumParam96;
                    case Talisman(enumParam97):
                        enumParam = enumParam97;
                    case BagItem(enumParam98):
                        enumParam = enumParam98;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam99):
                        enumParam = enumParam99;
                    case PreciousLoot(enumParam100):
                        enumParam = enumParam100;
                    case Meta(enumParam101):
                        enumParam = enumParam101;
                    case Perk(enumParam102):
                        enumParam = enumParam102;
                    case Skin(enumParam103):
                        enumParam = enumParam103;
                    case Head(enumParam104):
                        enumParam = enumParam104;
                    case Aspect(enumParam105):
                        enumParam = enumParam105;
                    case BossRushStatueUnlock(enumParam106):
                        enumParam = enumParam106;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        var thicknessBolt: Float = eRadius + cast(itemData.props.width, Float) * 24.0;
        for (pt in points) {
            var px: Float;
            px = (pt.x + 0.5) * 24.0;
            var py: Float;
            py = (pt.y + 0.5) * 24.0;
            var value: Float;
            value = (e.cx + e.xr) * 24.0;
            var value2: Float;
            value2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var dist: Float;
            dist = Math.sqrt((value - px) * (value - px) + (value2 - py) * (value2 - py));
            if (thicknessBolt >= dist) {
                return true;
            }
        }
        return false;
    }

    public function getAreaBetween(firstRod: en.Rod, secondRod: en.Rod): tool.Area {
        var minX: Float = Math.min((firstRod.cx + firstRod.xr) * 24.0, (secondRod.cx + secondRod.xr) * 24.0);
        var minY: Float = Math.min((firstRod.cy + firstRod.yr) * 24.0 - firstRod.hei * 0.5, (secondRod.cy + secondRod.yr) * 24.0 - secondRod.hei * 0.5);
        var maxX: Float = Math.max((firstRod.cx + firstRod.xr) * 24.0, (secondRod.cx + secondRod.xr) * 24.0);
        var maxY: Float = Math.max((firstRod.cy + firstRod.yr) * 24.0 - firstRod.hei * 0.5, (secondRod.cy + secondRod.yr) * 24.0 - secondRod.hei * 0.5);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                var kind: tool.InventItemKind;
                var enumParam: String;
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam119):
                        enumParam = enumParam119;
                    case Active(enumParam120):
                        enumParam = enumParam120;
                    case Talisman(enumParam121):
                        enumParam = enumParam121;
                    case BagItem(enumParam122):
                        enumParam = enumParam122;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam123):
                        enumParam = enumParam123;
                    case PreciousLoot(enumParam124):
                        enumParam = enumParam124;
                    case Meta(enumParam125):
                        enumParam = enumParam125;
                    case Perk(enumParam126):
                        enumParam = enumParam126;
                    case Skin(enumParam127):
                        enumParam = enumParam127;
                    case Head(enumParam128):
                        enumParam = enumParam128;
                    case Aspect(enumParam129):
                        enumParam = enumParam129;
                    case BossRushStatueUnlock(enumParam130):
                        enumParam = enumParam130;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        var padding: Float = 24.0 * cast(itemData.props.range, Float) * 0.5;
        minX -= padding;
        minY -= padding;
        maxX += padding;
        maxY += padding;
        var centerX: Float = (minX + maxX) / 2.0;
        var centerY: Float = (minY + maxY) / 2.0;
        var area: tool.Area = new tool.Area(maxX - minX, maxY - minY);
        area.setAbsolutePos(centerX, centerY);
        return area;
    }

    public override function onEnd(): Void {
        if (this.rod == null) {
            return;
        }
        var fPoint: tool.FPoint;
        var prevPoint: tool.FPoint;
        if (this.first || this.prevPow == null) {
            var rod13: en.Rod = this.rod;
            var value: Float = (rod13.cx + rod13.xr) * 24.0;
            var rod2: en.Rod = this.rod;
            var value2: Float = (rod2.cy + rod2.yr) * 24.0 - rod2.hei * 0.5;
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = item3.kind;
                    var enumParam: String;
                    switch (kind2) {
                        case Weapon(enumParam2158):
                            enumParam = enumParam2158;
                        case Active(enumParam2159):
                            enumParam = enumParam2159;
                        case Talisman(enumParam2160):
                            enumParam = enumParam2160;
                        case BagItem(enumParam2161):
                            enumParam = enumParam2161;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2162):
                            enumParam = enumParam2162;
                        case PreciousLoot(enumParam2163):
                            enumParam = enumParam2163;
                        case Meta(enumParam2164):
                            enumParam = enumParam2164;
                        case Perk(enumParam2165):
                            enumParam = enumParam2165;
                        case Skin(enumParam2166):
                            enumParam = enumParam2166;
                        case Head(enumParam2167):
                            enumParam = enumParam2167;
                        case Aspect(enumParam2168):
                            enumParam = enumParam2168;
                        case BossRushStatueUnlock(enumParam2169):
                            enumParam = enumParam2169;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            fPoint = new tool.FPoint(value, value2 - cast(itemData.props.height, Float) * 24.0);
            prevPoint = fPoint;
        } else {
            var prevPowRod: en.Rod = this.prevPow.rod;
            var prevPowRod2: en.Rod = this.prevPow.rod;
            fPoint = new tool.FPoint((prevPowRod.cx + prevPowRod.xr) * 24.0, (prevPowRod2.cy + prevPowRod2.yr) * 24.0);
            prevPoint = fPoint;
        }
        var area: tool.Area = (this.first ? null : this.getAreaBetween(this.prevPow.rod, this.rod));
        var owner2: Entity = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var enumParam: String;
                switch (kind3) {
                    case Weapon(enumParam2170):
                        enumParam = enumParam2170;
                    case Active(enumParam2171):
                        enumParam = enumParam2171;
                    case Talisman(enumParam2172):
                        enumParam = enumParam2172;
                    case BagItem(enumParam2173):
                        enumParam = enumParam2173;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2174):
                        enumParam = enumParam2174;
                    case PreciousLoot(enumParam2175):
                        enumParam = enumParam2175;
                    case Meta(enumParam2176):
                        enumParam = enumParam2176;
                    case Perk(enumParam2177):
                        enumParam = enumParam2177;
                    case Skin(enumParam2178):
                        enumParam = enumParam2178;
                    case Head(enumParam2179):
                        enumParam = enumParam2179;
                    case Aspect(enumParam2180):
                        enumParam = enumParam2180;
                    case BossRushStatueUnlock(enumParam2181):
                        enumParam = enumParam2181;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var range: Null<Float> = itemData2.props.range;
        th.filterUntargetables();
        th.filterOutIf((e) -> e.cd.fastCheck.exists(-1952448512 | (this.item.permanentId & 2097151)));
        th.filterOutIf(function(entity2: Entity): Bool {
            var rod2: en.Rod = this.rod;
            var value3: Float;
            if (entity2 == null) {
                value3 = 99999.0;
            } else {
                var value4: Float;
                if (entity2 == null) {
                    value4 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var value5: Float = rod2.cx + rod2.xr - (entity2.cx + entity2.xr);
                    var value6: Float = rod2.cy + rod2.yr - rpHalf * rod2.hei - (entity2.cy + entity2.yr - rpHalf * entity2.hei);
                    value4 = value5 * value5 + value6 * value6;
                }
                value3 = Math.sqrt(value4);
            }
            var flag: Bool;
            if (!(cast(range, Float) < value3)) {
                var rod3: en.Rod = this.rod;
                var flag2: Bool;
                var tr0_var361_2: Bool;
                var tr0_var9: level.LevelMap;
                var tr0_var129: level.LevelMap;
                var tr0_var16: level.LevelMap;
                var tr0_var215: level.LevelMap;
                var tr0_var41: level.LevelTypes.SpotFlags;
                var tr0_var231: level.LevelMap;
                var tr0_var35: level.LevelMap;
                var tr0_var322: level.LevelMap;
                var tr0_var332: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var tr0_var364: level.LevelMap;
                var tr0_var397: level.LevelMap;
                var tr0_var451: level.LevelMap;
                var tr0_var461: level.LevelTypes.SpotFlags;
                var tr0_var480: level.LevelMap;
                var tr0_var516: level.LevelMap;
                var tr0_var573: level.LevelMap;
                var tr0_var584: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = rod3;
                var tr0_var13: Bool;
                if (Std.is(entity2, en.inter.Door) || Std.is(entity2, en.active.EtheralDoorSocle)) {
                    if (rod3._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = rod3._level.map;
                    }
                    var tr0_eCx: Int = entity2.cx;
                    var tr0_eCy: Int = entity2.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = rod3.sightCheckCase(entity2.cx - 1, entity2.cy, (null : Null<Int>)) || rod3.sightCheckCase(entity2.cx + 1, entity2.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((rod3.cx + rod3.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((rod3.cy + rod3.yr) * 24.0 - rod3.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((entity2.cx + entity2.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        if ((rod3 : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (rod3 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((rod3 : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (rod3 : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            if ((rod3 : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (rod3 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((rod3 : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (rod3 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((rod3 : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (rod3 : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                if ((rod3 : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (rod3 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? rod3.isPositionEmptyWithoutOneWay : rod3.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
                flag = !tr0_var361_2;
            } else {
                flag = true;
            }
            if (flag) {
                if (this.first) {
                    return !this.isBetween(entity2, fPoint);
                }
                var flag3: Bool;
                if (entity2.life > 0 && !entity2.destroyed) {
                    if (entity2.useRectHitbox) {
                        if (area.isCircle) {
                            var rpHit0Var17: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var17 = area.x;
                            } else {
                                var rpHit0Relativeto2: Entity;
                                rpHit0Relativeto2 = area.relativeTo;
                                rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var22: Bool;
                            if (rpHit0Var17 >= (entity2.cx + entity2.xr) * 24.0 - entity2.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var64 = area.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = area.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (entity2.cx + entity2.xr) * 24.0 + entity2.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var22 = false;
                            }
                            var rpHit0Var26: Bool;
                            if (rpHit0Var22) {
                                var rpHit0Var95: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var95 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto4: Entity;
                                        rpHit0Relativeto4 = area.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto5: Entity;
                                        rpHit0Relativeto5 = area.relativeTo;
                                        rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var26 = rpHit0Var95 >= (entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5 - entity2.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                rpHit0Var26 = false;
                            }
                            if (rpHit0Var26) {
                                var rpHit0Var153: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var153 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto6: Entity;
                                        rpHit0Relativeto6 = area.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto7: Entity;
                                        rpHit0Relativeto7 = area.relativeTo;
                                        rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area.y;
                                    }
                                }
                                flag3 = rpHit0Var153 < (entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5 + entity2.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                        } else {
                            var rpHit0Var215: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var215 = area.x;
                            } else {
                                var rpHit0Relativeto8: Entity;
                                rpHit0Relativeto8 = area.relativeTo;
                                rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var266: Bool;
                            if (rpHit0Var215 >= (entity2.cx + entity2.xr) * 24.0 - entity2.radius - area.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var241 = area.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = area.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (entity2.cx + entity2.xr) * 24.0 + entity2.radius + area.widPx * 0.5;
                            } else {
                                rpHit0Var266 = false;
                            }
                            var rpHit0Var321: Bool;
                            if (rpHit0Var266) {
                                var rpHit0Var268: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var268 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto10: Entity;
                                        rpHit0Relativeto10 = area.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto11: Entity;
                                        rpHit0Relativeto11 = area.relativeTo;
                                        rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var321 = rpHit0Var268 >= (entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5 - entity2.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                rpHit0Var321 = false;
                            }
                            if (rpHit0Var321) {
                                var rpHit0Var323: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var323 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto12: Entity;
                                        rpHit0Relativeto12 = area.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto13: Entity;
                                        rpHit0Relativeto13 = area.relativeTo;
                                        rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area.y;
                                    }
                                }
                                flag3 = rpHit0Var323 < (entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5 + entity2.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                flag3 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var rpHit0Var16: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var16 = area.x;
                            } else {
                                var rpHit0Relativeto14: Entity;
                                rpHit0Relativeto14 = area.relativeTo;
                                rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var396: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var396 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var rpHit0Relativeto15: Entity;
                                    rpHit0Relativeto15 = area.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var rpHit0Relativeto16: Entity;
                                    rpHit0Relativeto16 = area.relativeTo;
                                    rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area.y;
                                }
                            }
                            var rpHit0Var438: Float;
                            rpHit0Var438 = (entity2.cx + entity2.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5;
                            flag3 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + entity2.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + entity2.radius);
                        } else {
                            var rpHit0Var476: Float;
                            if (area.relativeTo == null) {
                                rpHit0Var476 = area.x;
                            } else {
                                var rpHit0Relativeto17: Entity;
                                rpHit0Relativeto17 = area.relativeTo;
                                rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var rpHit0Var534: Bool;
                            if ((entity2.cx + entity2.xr) * 24.0 >= rpHit0Var476 - area.widPx * 0.5 - entity2.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var506 = area.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = area.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var534 = (entity2.cx + entity2.xr) * 24.0 < rpHit0Var506 + area.widPx * 0.5 + entity2.radius * 0.75;
                            } else {
                                rpHit0Var534 = false;
                            }
                            var rpHit0Var592: Bool;
                            if (rpHit0Var534) {
                                var rpHit0Var537: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var537 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto19: Entity;
                                        rpHit0Relativeto19 = area.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto20: Entity;
                                        rpHit0Relativeto20 = area.relativeTo;
                                        rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area.y;
                                    }
                                }
                                rpHit0Var592 = (entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5 >= rpHit0Var537 - area.heiPx * 0.5 - entity2.radius * 0.75;
                            } else {
                                rpHit0Var592 = false;
                            }
                            if (rpHit0Var592) {
                                var rpHit0Var595: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var595 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var rpHit0Relativeto21: Entity;
                                        rpHit0Relativeto21 = area.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var rpHit0Relativeto22: Entity;
                                        rpHit0Relativeto22 = area.relativeTo;
                                        rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area.y;
                                    }
                                }
                                flag3 = (entity2.cy + entity2.yr) * 24.0 - entity2.hei * 0.5 < rpHit0Var595 + area.heiPx * 0.5 + entity2.radius * 0.75;
                            } else {
                                flag3 = false;
                            }
                        }
                    }
                } else {
                    flag3 = false;
                }
                return !flag3;
            }
            return false;
        });
        var entitys: Array<Entity> = ([] : Array<Entity>);
        for (current in th.currents) {
            if (!current.out) {
                entitys.push(current.e);
            }
        }
        var targets: Array<Entity> = entitys;
        var atk: tool.atk.AttackData;
        for (e in targets) {
            var owner3: Entity = this.owner;
            var item5: tool.InventItem = this.item;
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item6: tool.InventItem = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item6.kind;
                    var enumParam: String;
                    switch (kind4) {
                        case Weapon(enumParam2182):
                            enumParam = enumParam2182;
                        case Active(enumParam2183):
                            enumParam = enumParam2183;
                        case Talisman(enumParam2184):
                            enumParam = enumParam2184;
                        case BagItem(enumParam2185):
                            enumParam = enumParam2185;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam2186):
                            enumParam = enumParam2186;
                        case PreciousLoot(enumParam2187):
                            enumParam = enumParam2187;
                        case Meta(enumParam2188):
                            enumParam = enumParam2188;
                        case Perk(enumParam2189):
                            enumParam = enumParam2189;
                        case Skin(enumParam2190):
                            enumParam = enumParam2190;
                        case Head(enumParam2191):
                            enumParam = enumParam2191;
                        case Aspect(enumParam2192):
                            enumParam = enumParam2192;
                        case BossRushStatueUnlock(enumParam2193):
                            enumParam = enumParam2193;
                    }
                    item6._itemData = dataItem3.byId.get(enumParam);
                }
                itemData3 = (cast item6._itemData);
            }
            var propsPower: Dynamic = itemData3.props.power;
            var propsPower3: Float;
            var rand: libs.Rand = null;
            var flag4: Bool = false;
            if (propsPower == null) {
                propsPower3 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPower);
                switch (typeof2D) {
                    case TInt, TFloat:
                        propsPower3 = cast(propsPower, Float);
                    case TBool:
                        propsPower3 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var propsPower4: Array<Float>;
                        propsPower4 = propsPower;
                        if (propsPower4.length == 1) {
                            if (flag4 || Cdb.NO_RANDOM) {
                                propsPower3 = propsPower4[0];
                            } else {
                                var propsPower5: Float = propsPower4[0];
                                var value8: Float;
                                if (rand == null) {
                                    value8 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed;
                                    value8 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var value9: Float = propsPower5 * value8;
                                propsPower3 = (Type.typeof(propsPower4[0]) == Type.ValueType.TInt ? Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) : value9);
                            }
                        } else {
                            if (flag4) {
                                propsPower3 = (propsPower4[0] + propsPower4[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsPower6: Float = propsPower4[0];
                                    var propsPower7: Float = propsPower4[1];
                                    propsPower3 = propsPower6 + Math.random() * (propsPower7 - propsPower6);
                                } else {
                                    var propsPower8: Float = propsPower4[0];
                                    var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                    rand.seed = seed2;
                                    propsPower3 = propsPower8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower4[1] - propsPower8);
                                }
                            }
                        }
                    case TClass(String):
                        propsPower3 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                    default:
                        propsPower3 = 0.0;
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroItem(owner3, item5, propsPower3);
            atk.addTag(14);
            var electricity: DamageType = DamageType.Electricity;
            atk.dmgType = electricity;
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var owner5: en.Hero = (cast this.owner : en.Hero);
                var item7: tool.InventItem = this.item;
                var itemData4: Rows.ItemRow2;
                if (this.item == null) {
                    itemData4 = null;
                } else {
                    var item8: tool.InventItem = this.item;
                    if (item8._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind5: tool.InventItemKind = item8.kind;
                        var enumParam: String;
                        switch (kind5) {
                            case Weapon(enumParam2194):
                                enumParam = enumParam2194;
                            case Active(enumParam2195):
                                enumParam = enumParam2195;
                            case Talisman(enumParam2196):
                                enumParam = enumParam2196;
                            case BagItem(enumParam2197):
                                enumParam = enumParam2197;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam2198):
                                enumParam = enumParam2198;
                            case PreciousLoot(enumParam2199):
                                enumParam = enumParam2199;
                            case Meta(enumParam2200):
                                enumParam = enumParam2200;
                            case Perk(enumParam2201):
                                enumParam = enumParam2201;
                            case Skin(enumParam2202):
                                enumParam = enumParam2202;
                            case Head(enumParam2203):
                                enumParam = enumParam2203;
                            case Aspect(enumParam2204):
                                enumParam = enumParam2204;
                            case BossRushStatueUnlock(enumParam2205):
                                enumParam = enumParam2205;
                        }
                        item8._itemData = dataItem4.byId.get(enumParam);
                    }
                    itemData4 = (cast item8._itemData);
                }
                var dotDmg = owner5.getDoTValue(item7, itemData4.props.dps, e, null);
                e.setAffectS(91, (cast 3 : Float), dotDmg, null);
                if (Std.is(e, en.Mob) && e.cd.fastCheck.exists(10485760)) {
                    Achievements.setAchievement(EAchievement.FEAT_LIGHTNING_WATER_KILL);
                }
            }
        }
        var flag5: Bool;
        if (this.owner._level != null) {
            var gen: Null<Int> = null;
            var loot: Null<Int> = null;
            var n: Null<Int> = 5;
            var meta: Null<Int> = null;
            var visual: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (gen != null) {
                flag5 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
            } else {
                if (loot != null) {
                    flag5 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                } else {
                    if (n != null) {
                        flag5 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (meta != null) {
                            flag5 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                        } else {
                            if (visual != null) {
                                flag5 = infosFlagsProps.visualFlags & 1 << cast(visual, Int) != 0;
                            } else {
                                flag5 = true;
                            }
                        }
                    }
                }
            }
        } else {
            flag5 = false;
        }
        if (flag5) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var rod14: en.Rod = this.rod;
                var value7: Float;
                if (entity == null) {
                    value7 = 99999.0;
                } else {
                    var value10: Float;
                    if (entity == null) {
                        value10 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = rod14.cx + rod14.xr - (entity.cx + entity.xr);
                        var dy = rod14.cy + rod14.yr - half * rod14.hei - (entity.cy + entity.yr - half * entity.hei);
                        value10 = dx * dx + dy * dy;
                    }
                    value7 = Math.sqrt(value10);
                }
                var tr1_var361_2: Bool;
                if (cast(range, Float) >= value7) {
                    var rod15: en.Rod = this.rod;
                    var tr1_var9: level.LevelMap;
                    var tr1_var129: level.LevelMap;
                    var tr1_var16: level.LevelMap;
                    var tr1_var215: level.LevelMap;
                    var tr1_var41: level.LevelTypes.SpotFlags;
                    var tr1_var231: level.LevelMap;
                    var tr1_var35: level.LevelMap;
                    var tr1_var322: level.LevelMap;
                    var tr1_var332: level.LevelTypes.SpotFlags;
                    var tr1_var354: Int;
                    var tr1_var364: level.LevelMap;
                    var tr1_var397: level.LevelMap;
                    var tr1_var451: level.LevelMap;
                    var tr1_var461: level.LevelTypes.SpotFlags;
                    var tr1_var480: level.LevelMap;
                    var tr1_var516: level.LevelMap;
                    var tr1_var573: level.LevelMap;
                    var tr1_var584: level.LevelTypes.SpotFlags;
                    var tr1_var615: Int;
                    var tr1_rtFlag0:Bool = false;
                    var tr1_rtLimit0:Null<Int> = null;
                    var tr1_rtOwner0:Entity = rod15;
                    var tr1_var13: Bool;
                    if (Std.is(entity, en.inter.Door) || Std.is(entity, en.active.EtheralDoorSocle)) {
                        if (rod15._level == null) {
                            tr1_var9 = null;
                        } else {
                            tr1_var9 = rod15._level.map;
                        }
                        var tr1_eCx: Int = entity.cx;
                        var tr1_eCy: Int = entity.cy;
                        tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                    } else {
                        tr1_var13 = false;
                    }
                    if (tr1_var13) {
                        tr1_var361_2 = rod15.sightCheckCase(entity.cx - 1, entity.cy, (null : Null<Int>)) || rod15.sightCheckCase(entity.cx + 1, entity.cy, (null : Null<Int>));
                    } else {
                        var tr1_var95: Int = Std.int((rod15.cx + rod15.xr) * 24.0 / 24.0);
                        var tr1_var106: Int = Std.int(((rod15.cy + rod15.yr) * 24.0 - rod15.hei * 0.5) / 24.0);
                        var tr1_var115: Int = Std.int((entity.cx + entity.xr) * 24.0 / 24.0);
                        var tr1_var126: Int = Std.int(((entity.cy + entity.yr) * 24.0 - entity.hei * 0.5) / 24.0);
                        if (tr1_rtLimit0 != null) {
                            var tr1_var127: Int = tr1_var95;
                            var tr1_var29: Int = tr1_var106;
                            var tr1_var30: Int = tr1_var115;
                            var tr1_var31: Int = tr1_var126;
                            if ((rod15 : Entity)._level == null) {
                                tr1_var129 = null;
                            } else {
                                tr1_var129 = (rod15 : Entity)._level.map;
                            }
                            var tr1_var37: Bool;
                            if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    if ((rod15 : Entity)._level == null) {
                                        tr1_var16 = null;
                                    } else {
                                        tr1_var16 = (rod15 : Entity)._level.map;
                                    }
                                    if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                        if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                            if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                                var tr1_rtIndex = tr1_var106 - 1;
                                                tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
                                            } else {
                                                tr1_var37 = true;
                                            }
                                        } else {
                                            tr1_var37 = false;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = true;
                            }
                            var tr1_var40: Bool;
                            if (!tr1_var37) {
                                if ((rod15 : Entity)._level == null) {
                                    tr1_var215 = null;
                                } else {
                                    tr1_var215 = (rod15 : Entity)._level.map;
                                }
                                var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                                if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                    tr1_var40 = false;
                                } else {
                                    tr1_var41 = tr1_var215.fastSpots[tr1_var220];
                                    if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                                }
                            } else {
                                tr1_var40 = true;
                            }
                            var tr1_var341: Bool;
                            if (tr1_var40) {
                                if ((rod15 : Entity)._level == null) {
                                    tr1_var231 = null;
                                } else {
                                    tr1_var231 = (rod15 : Entity)._level.map;
                                }
                                var tr1_var44: Bool;
                                if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                    if (tr1_rtFlag0) {
                                        if ((rod15 : Entity)._level == null) {
                                            tr1_var35 = null;
                                        } else {
                                            tr1_var35 = (rod15 : Entity)._level.map;
                                        }
                                        if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                            if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                                if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                    var tr1_rtIndex = tr1_var126 - 1;
                                                    tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
                                                } else {
                                                    tr1_var44 = true;
                                                }
                                            } else {
                                                tr1_var44 = false;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = true;
                                }
                                var tr1_var45: Bool;
                                if (!tr1_var44) {
                                    if ((rod15 : Entity)._level == null) {
                                        tr1_var322 = null;
                                    } else {
                                        tr1_var322 = (rod15 : Entity)._level.map;
                                    }
                                    var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                    var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                    if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                        tr1_var45 = false;
                                    } else {
                                        tr1_var332 = tr1_var322.fastSpots[tr1_var327];
                                        if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                    }
                                } else {
                                    tr1_var45 = true;
                                }
                                tr1_var341 = !tr1_var45;
                            } else {
                                tr1_var341 = true;
                            }
                            if (tr1_var341) {
                                tr1_var361_2 = false;
                            } else {
                                var tr1_var344: Int = tr1_var126 - tr1_var106;
                                var tr1_var345: Int = tr1_var115 - tr1_var95;
                                var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                                var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                                var tr1_var350: Bool = tr1_var347 > tr1_var349;
                                if (tr1_var350) {
                                    tr1_var127 = tr1_var106;
                                    tr1_var29 = tr1_var95;
                                    tr1_var30 = tr1_var126;
                                    tr1_var31 = tr1_var115;
                                }
                                if (tr1_var30 < tr1_var127) {
                                    var tr1_var351: Int = tr1_var127;
                                    tr1_var127 = tr1_var30;
                                    tr1_var30 = tr1_var351;
                                    var tr1_var352: Int = tr1_var29;
                                    tr1_var29 = tr1_var31;
                                    tr1_var31 = tr1_var352;
                                }
                                var tr1_var353: Int = tr1_var30 - tr1_var127;
                                var tr1_var354: Int = tr1_var31 - tr1_var29;
                                var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                                var tr1_var356: Int = Math.floor(tr1_var356T);
                                var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                                var tr1_var49: Int = tr1_var29;
                                var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                                var tr1_var361: Bool = true;
                                if (tr1_var350) {
                                    for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var364 = null;
                                        } else {
                                            tr1_var364 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var58: Bool;
                                        if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var397 = null;
                                                } else {
                                                    tr1_var397 = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                    if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                        if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                            var tr1_rtIndex = tr1_var362 - 1;
                                                            tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var58 = true;
                                                        }
                                                    } else {
                                                        tr1_var58 = false;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = true;
                                        }
                                        var tr1_var60: Bool;
                                        if (!tr1_var58) {
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var451 = null;
                                            } else {
                                                tr1_var451 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                            if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                                tr1_var60 = false;
                                            } else {
                                                tr1_var461 = tr1_var451.fastSpots[tr1_var456];
                                                if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                            }
                                        } else {
                                            tr1_var60 = true;
                                        }
                                        if (!tr1_var60) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var tr1_var471: Int = tr1_var360 - tr1_var356;
                                        tr1_var360 = tr1_var471;
                                        if (tr1_var471 < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += tr1_var353;
                                        }
                                    }
                                } else {
                                    for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var480 = null;
                                        } else {
                                            tr1_var480 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var571: Bool;
                                        if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                            if (tr1_rtFlag0) {
                                                if (tr1_rtOwner0._level == null) {
                                                    tr1_var516 = null;
                                                } else {
                                                    tr1_var516 = tr1_rtOwner0._level.map;
                                                }
                                                if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                    if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                        if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                            var tr1_rtIndex = tr1_var49 - 1;
                                                            tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
                                                        } else {
                                                            tr1_var571 = true;
                                                        }
                                                    } else {
                                                        tr1_var571 = false;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = true;
                                        }
                                        var tr1_var581: Bool;
                                        if (!tr1_var571) {
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var573 = null;
                                            } else {
                                                tr1_var573 = tr1_rtOwner0._level.map;
                                            }
                                            var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                            var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                            if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                                tr1_var581 = false;
                                            } else {
                                                tr1_var584 = tr1_var573.fastSpots[tr1_var578];
                                                if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                            }
                                        } else {
                                            tr1_var581 = true;
                                        }
                                        if (!tr1_var581) {
                                            tr1_var361 = false;
                                            break;
                                        }
                                        var tr1_var594: Int = tr1_var360 - tr1_var356;
                                        tr1_var360 = tr1_var594;
                                        if (tr1_var594 < 0) {
                                            tr1_var49 += tr1_var50;
                                            tr1_var360 += tr1_var353;
                                        }
                                    }
                                }
                                tr1_var361_2 = tr1_var361;
                            }
                        } else {
                            var tr1_var598: Int = tr1_var95;
                            var tr1_var599: Int = tr1_var106;
                            var tr1_var600: Int = tr1_var115;
                            var tr1_var601: Int = tr1_var126;
                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? rod15.isPositionEmptyWithoutOneWay : rod15.isPositionEmpty);
                            if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                tr1_var361_2 = false;
                            } else {
                                var tr1_var605: Int = tr1_var126 - tr1_var106;
                                var tr1_var606: Int = tr1_var115 - tr1_var95;
                                var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                                var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                                var tr1_var611: Bool = tr1_var608 > tr1_var610;
                                if (tr1_var611) {
                                    tr1_var598 = tr1_var106;
                                    tr1_var599 = tr1_var95;
                                    tr1_var600 = tr1_var126;
                                    tr1_var601 = tr1_var115;
                                }
                                if (tr1_var600 < tr1_var598) {
                                    var tr1_var612: Int = tr1_var598;
                                    tr1_var598 = tr1_var600;
                                    tr1_var600 = tr1_var612;
                                    var tr1_var613: Int = tr1_var599;
                                    tr1_var599 = tr1_var601;
                                    tr1_var601 = tr1_var613;
                                }
                                var tr1_var614: Int = tr1_var600 - tr1_var598;
                                var tr1_var615: Int = tr1_var601 - tr1_var599;
                                var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                                var tr1_var619: Int = Math.floor(tr1_var619T);
                                var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                                var tr1_var624: Int = tr1_var599;
                                var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                                var tr1_var626: Bool = true;
                                if (tr1_var611) {
                                    for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var624, tr1_var630)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var tr1_var633: Int = tr1_var623 - tr1_var619;
                                        tr1_var623 = tr1_var633;
                                        if (tr1_var633 < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += tr1_var614;
                                        }
                                    }
                                } else {
                                    for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                        if (!tr1_var61(tr1_var640, tr1_var624)) {
                                            tr1_var626 = false;
                                            break;
                                        }
                                        var tr1_var643: Int = tr1_var623 - tr1_var619;
                                        tr1_var623 = tr1_var643;
                                        if (tr1_var643 < 0) {
                                            tr1_var624 += tr1_var625;
                                            tr1_var623 += tr1_var614;
                                        }
                                    }
                                }
                                tr1_var361_2 = tr1_var626;
                            }
                        }
                    }
                } else {
                    tr1_var361_2 = false;
                }
                var isBetween: Bool;
                if (!tr1_var361_2) {
                    if (this.first) {
                        isBetween = this.isBetween(entity, prevPoint);
                    } else {
                        if (entity.life <= 0 || entity.destroyed) {
                            isBetween = false;
                        } else {
                            if (entity.useRectHitbox) {
                                if (area.isCircle) {
                                    var rpHit1Var17: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var17 = area.x;
                                    } else {
                                        var rpHit1Relativeto2: Entity;
                                        rpHit1Relativeto2 = area.relativeTo;
                                        rpHit1Var17 = (rpHit1Relativeto2.cx + rpHit1Relativeto2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var rpHit1Var22: Bool;
                                    if (rpHit1Var17 >= (entity.cx + entity.xr) * 24.0 - entity.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var rpHit1Var64: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var64 = area.x;
                                        } else {
                                            var rpHit1Relativeto3: Entity;
                                            rpHit1Relativeto3 = area.relativeTo;
                                            rpHit1Var64 = (rpHit1Relativeto3.cx + rpHit1Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        rpHit1Var22 = rpHit1Var64 < (entity.cx + entity.xr) * 24.0 + entity.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        rpHit1Var22 = false;
                                    }
                                    var rpHit1Var26: Bool;
                                    if (rpHit1Var22) {
                                        var rpHit1Var95: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var95 = area.y;
                                        } else {
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto4: Entity;
                                                rpHit1Relativeto4 = area.relativeTo;
                                                rpHit1Var95 = (rpHit1Relativeto4.cy + rpHit1Relativeto4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var rpHit1Relativeto5: Entity;
                                                rpHit1Relativeto5 = area.relativeTo;
                                                rpHit1Var95 = (rpHit1Relativeto5.cy + rpHit1Relativeto5.yr) * 24.0 - rpHit1Relativeto5.hei * 0.5 + area.y;
                                            }
                                        }
                                        rpHit1Var26 = rpHit1Var95 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        rpHit1Var26 = false;
                                    }
                                    if (rpHit1Var26) {
                                        var rpHit1Var153: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var153 = area.y;
                                        } else {
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto6: Entity;
                                                rpHit1Relativeto6 = area.relativeTo;
                                                rpHit1Var153 = (rpHit1Relativeto6.cy + rpHit1Relativeto6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var rpHit1Relativeto7: Entity;
                                                rpHit1Relativeto7 = area.relativeTo;
                                                rpHit1Var153 = (rpHit1Relativeto7.cy + rpHit1Relativeto7.yr) * 24.0 - rpHit1Relativeto7.hei * 0.5 + area.y;
                                            }
                                        }
                                        isBetween = rpHit1Var153 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        isBetween = false;
                                    }
                                } else {
                                    var rpHit1Var215: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var215 = area.x;
                                    } else {
                                        var rpHit1Relativeto8: Entity;
                                        rpHit1Relativeto8 = area.relativeTo;
                                        rpHit1Var215 = (rpHit1Relativeto8.cx + rpHit1Relativeto8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var rpHit1Var266: Bool;
                                    if (rpHit1Var215 >= (entity.cx + entity.xr) * 24.0 - entity.radius - area.widPx * 0.5) {
                                        var rpHit1Var241: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var241 = area.x;
                                        } else {
                                            var rpHit1Relativeto9: Entity;
                                            rpHit1Relativeto9 = area.relativeTo;
                                            rpHit1Var241 = (rpHit1Relativeto9.cx + rpHit1Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        rpHit1Var266 = rpHit1Var241 < (entity.cx + entity.xr) * 24.0 + entity.radius + area.widPx * 0.5;
                                    } else {
                                        rpHit1Var266 = false;
                                    }
                                    var rpHit1Var321: Bool;
                                    if (rpHit1Var266) {
                                        var rpHit1Var268: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var268 = area.y;
                                        } else {
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto10: Entity;
                                                rpHit1Relativeto10 = area.relativeTo;
                                                rpHit1Var268 = (rpHit1Relativeto10.cy + rpHit1Relativeto10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var rpHit1Relativeto11: Entity;
                                                rpHit1Relativeto11 = area.relativeTo;
                                                rpHit1Var268 = (rpHit1Relativeto11.cy + rpHit1Relativeto11.yr) * 24.0 - rpHit1Relativeto11.hei * 0.5 + area.y;
                                            }
                                        }
                                        rpHit1Var321 = rpHit1Var268 >= (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 - entity.hei * 0.5 - area.heiPx * 0.5;
                                    } else {
                                        rpHit1Var321 = false;
                                    }
                                    if (rpHit1Var321) {
                                        var rpHit1Var323: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var323 = area.y;
                                        } else {
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto12: Entity;
                                                rpHit1Relativeto12 = area.relativeTo;
                                                rpHit1Var323 = (rpHit1Relativeto12.cy + rpHit1Relativeto12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var rpHit1Relativeto13: Entity;
                                                rpHit1Relativeto13 = area.relativeTo;
                                                rpHit1Var323 = (rpHit1Relativeto13.cy + rpHit1Relativeto13.yr) * 24.0 - rpHit1Relativeto13.hei * 0.5 + area.y;
                                            }
                                        }
                                        isBetween = rpHit1Var323 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area.heiPx * 0.5;
                                    } else {
                                        isBetween = false;
                                    }
                                }
                            } else {
                                if (area.isCircle) {
                                    var rpHit1Var16: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var16 = area.x;
                                    } else {
                                        var rpHit1Relativeto14: Entity;
                                        rpHit1Relativeto14 = area.relativeTo;
                                        rpHit1Var16 = (rpHit1Relativeto14.cx + rpHit1Relativeto14.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var rpHit1Var396: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var396 = area.y;
                                    } else {
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var rpHit1Relativeto15: Entity;
                                            rpHit1Relativeto15 = area.relativeTo;
                                            rpHit1Var396 = (rpHit1Relativeto15.cy + rpHit1Relativeto15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var rpHit1Relativeto16: Entity;
                                            rpHit1Relativeto16 = area.relativeTo;
                                            rpHit1Var396 = (rpHit1Relativeto16.cy + rpHit1Relativeto16.yr) * 24.0 - rpHit1Relativeto16.hei * 0.5 + area.y;
                                        }
                                    }
                                    var rpHit1Var438: Float;
                                    rpHit1Var438 = (entity.cx + entity.xr) * 24.0;
                                    var rpHit1Var448: Float;
                                    rpHit1Var448 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5;
                                    isBetween = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
                                } else {
                                    var rpHit1Var476: Float;
                                    if (area.relativeTo == null) {
                                        rpHit1Var476 = area.x;
                                    } else {
                                        var rpHit1Relativeto17: Entity;
                                        rpHit1Relativeto17 = area.relativeTo;
                                        rpHit1Var476 = (rpHit1Relativeto17.cx + rpHit1Relativeto17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var rpHit1Var534: Bool;
                                    if ((entity.cx + entity.xr) * 24.0 >= rpHit1Var476 - area.widPx * 0.5 - entity.radius * 0.75) {
                                        var rpHit1Var506: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var506 = area.x;
                                        } else {
                                            var rpHit1Relativeto18: Entity;
                                            rpHit1Relativeto18 = area.relativeTo;
                                            rpHit1Var506 = (rpHit1Relativeto18.cx + rpHit1Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        rpHit1Var534 = (entity.cx + entity.xr) * 24.0 < rpHit1Var506 + area.widPx * 0.5 + entity.radius * 0.75;
                                    } else {
                                        rpHit1Var534 = false;
                                    }
                                    var rpHit1Var592: Bool;
                                    if (rpHit1Var534) {
                                        var rpHit1Var537: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var537 = area.y;
                                        } else {
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto19: Entity;
                                                rpHit1Relativeto19 = area.relativeTo;
                                                rpHit1Var537 = (rpHit1Relativeto19.cy + rpHit1Relativeto19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var rpHit1Relativeto20: Entity;
                                                rpHit1Relativeto20 = area.relativeTo;
                                                rpHit1Var537 = (rpHit1Relativeto20.cy + rpHit1Relativeto20.yr) * 24.0 - rpHit1Relativeto20.hei * 0.5 + area.y;
                                            }
                                        }
                                        rpHit1Var592 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 >= rpHit1Var537 - area.heiPx * 0.5 - entity.radius * 0.75;
                                    } else {
                                        rpHit1Var592 = false;
                                    }
                                    if (rpHit1Var592) {
                                        var rpHit1Var595: Float;
                                        if (area.relativeTo == null) {
                                            rpHit1Var595 = area.y;
                                        } else {
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var rpHit1Relativeto21: Entity;
                                                rpHit1Relativeto21 = area.relativeTo;
                                                rpHit1Var595 = (rpHit1Relativeto21.cy + rpHit1Relativeto21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var rpHit1Relativeto22: Entity;
                                                rpHit1Relativeto22 = area.relativeTo;
                                                rpHit1Var595 = (rpHit1Relativeto22.cy + rpHit1Relativeto22.yr) * 24.0 - rpHit1Relativeto22.hei * 0.5 + area.y;
                                            }
                                        }
                                        isBetween = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < rpHit1Var595 + area.heiPx * 0.5 + entity.radius * 0.75;
                                    } else {
                                        isBetween = false;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    isBetween = true;
                }
                if (isBetween) {
                    var owner6: Entity = this.owner;
                    var item9: tool.InventItem = this.item;
                    var itemData5: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item10: tool.InventItem = this.item;
                        if (item10._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = item10.kind;
                            var enumParam: String;
                            switch (kind6) {
                                case Weapon(enumParam2206):
                                    enumParam = enumParam2206;
                                case Active(enumParam2207):
                                    enumParam = enumParam2207;
                                case Talisman(enumParam2208):
                                    enumParam = enumParam2208;
                                case BagItem(enumParam2209):
                                    enumParam = enumParam2209;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam2210):
                                    enumParam = enumParam2210;
                                case PreciousLoot(enumParam2211):
                                    enumParam = enumParam2211;
                                case Meta(enumParam2212):
                                    enumParam = enumParam2212;
                                case Perk(enumParam2213):
                                    enumParam = enumParam2213;
                                case Skin(enumParam2214):
                                    enumParam = enumParam2214;
                                case Head(enumParam2215):
                                    enumParam = enumParam2215;
                                case Aspect(enumParam2216):
                                    enumParam = enumParam2216;
                                case BossRushStatueUnlock(enumParam2217):
                                    enumParam = enumParam2217;
                            }
                            item10._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item10._itemData);
                    }
                    var propsPower2: Dynamic = itemData5.props.power;
                    var propsPower9: Float;
                    var rand: libs.Rand = null;
                    var flag4: Bool = false;
                    if (propsPower2 == null) {
                        propsPower9 = 0.0;
                    } else {
                        var typeof2D: Type.ValueType = Type.typeof(propsPower2);
                        switch (typeof2D) {
                            case TInt, TFloat:
                                propsPower9 = cast(propsPower2, Float);
                            case TBool:
                                propsPower9 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var propsPower4: Array<Float>;
                                propsPower4 = propsPower2;
                                if (propsPower4.length == 1) {
                                    if (flag4 || Cdb.NO_RANDOM) {
                                        propsPower9 = propsPower4[0];
                                    } else {
                                        var propsPower5: Float = propsPower4[0];
                                        var value8: Float;
                                        if (rand == null) {
                                            value8 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value8 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value9: Float = propsPower5 * value8;
                                        propsPower9 = (Type.typeof(propsPower4[0]) == Type.ValueType.TInt ? Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) : value9);
                                    }
                                } else {
                                    if (flag4) {
                                        propsPower9 = (propsPower4[0] + propsPower4[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var propsPower6: Float = propsPower4[0];
                                            var propsPower7: Float = propsPower4[1];
                                            propsPower9 = propsPower6 + Math.random() * (propsPower7 - propsPower6);
                                        } else {
                                            var propsPower8: Float = propsPower4[0];
                                            var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            propsPower9 = propsPower8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower4[1] - propsPower8);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower9 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                            default:
                                propsPower9 = 0.0;
                        }
                    }
                    atk = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, propsPower9);
                    tool.atk.AttackUtils.hit(atk, entity);
                }
            }
        }
        var relevantTier: Int = (cast this.owner : en.Hero).getRelevantTierFor(this.item);
        var itemData6: Rows.ItemRow2;
        if (this.item == null) {
            itemData6 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind7: tool.InventItemKind = item11.kind;
                var enumParam: String;
                switch (kind7) {
                    case Weapon(enumParam2218):
                        enumParam = enumParam2218;
                    case Active(enumParam2219):
                        enumParam = enumParam2219;
                    case Talisman(enumParam2220):
                        enumParam = enumParam2220;
                    case BagItem(enumParam2221):
                        enumParam = enumParam2221;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2222):
                        enumParam = enumParam2222;
                    case PreciousLoot(enumParam2223):
                        enumParam = enumParam2223;
                    case Meta(enumParam2224):
                        enumParam = enumParam2224;
                    case Perk(enumParam2225):
                        enumParam = enumParam2225;
                    case Skin(enumParam2226):
                        enumParam = enumParam2226;
                    case Head(enumParam2227):
                        enumParam = enumParam2227;
                    case Aspect(enumParam2228):
                        enumParam = enumParam2228;
                    case BossRushStatueUnlock(enumParam2229):
                        enumParam = enumParam2229;
                }
                item11._itemData = dataItem6.byId.get(enumParam);
            }
            itemData6 = (cast item11._itemData);
        }
        var dotDmg = Const.scaleHeroValueToTier(itemData6.props.dps, relevantTier) * (1.0 + this.item.getDamageBonus());
        var level2: pr.Level = this.owner._level;
        var prevPointX: Float = prevPoint.x;
        var prevPointY: Float = prevPoint.y;
        var rod16: en.Rod = this.rod;
        var value11: Float = (rod16.cx + rod16.xr) * 24.0;
        var rod17: en.Rod = this.rod;
        var value12: Float = (rod17.cy + rod17.yr) * 24.0 - rod17.hei * 0.5;
        var itemData7: Rows.ItemRow2;
        if (this.item == null) {
            itemData7 = null;
        } else {
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind8: tool.InventItemKind = item12.kind;
                var enumParam: String;
                switch (kind8) {
                    case Weapon(enumParam2230):
                        enumParam = enumParam2230;
                    case Active(enumParam2231):
                        enumParam = enumParam2231;
                    case Talisman(enumParam2232):
                        enumParam = enumParam2232;
                    case BagItem(enumParam2233):
                        enumParam = enumParam2233;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam2234):
                        enumParam = enumParam2234;
                    case PreciousLoot(enumParam2235):
                        enumParam = enumParam2235;
                    case Meta(enumParam2236):
                        enumParam = enumParam2236;
                    case Perk(enumParam2237):
                        enumParam = enumParam2237;
                    case Skin(enumParam2238):
                        enumParam = enumParam2238;
                    case Head(enumParam2239):
                        enumParam = enumParam2239;
                    case Aspect(enumParam2240):
                        enumParam = enumParam2240;
                    case BossRushStatueUnlock(enumParam2241):
                        enumParam = enumParam2241;
                }
                item12._itemData = dataItem7.byId.get(enumParam);
            }
            itemData7 = (cast item12._itemData);
        }
        level2.addTickLineAreaAffectS(prevPointX, prevPointY, value11, value12, 93, cast(itemData7.props.duration2, Float), dotDmg);
        var rod3: en.Rod = this.rod;
        var rod4: en.Rod = this.rod;
        this.owner._level.fx.deflagration((rod3.cx + rod3.xr) * 24.0, (rod4.cy + rod4.yr) * 24.0 - rod4.hei * 0.5, cast(range, Float) * 24.0, 300543, 4871097);
        var rod5: en.Rod = this.rod;
        var rod6: en.Rod = this.rod;
        FlashLight.create(this.owner._level, (rod5.cx + rod5.xr) * 24.0, (rod6.cy + rod6.yr) * 24.0 - rod6.hei * 0.5, 4871097, cast(range, Float) * 24.0 * 1.3, 2.5, 1.5, null);
        this.owner._level.viewport.shakeS(0.5, 0.5, 1.0);
        this.rod.destroy();
        if (this.first) {
            super.setDurationS(0.0);
            this.triggerNextRod();
            var overrideTime: Null<Float> = null;
            if (this.cdPerUseF != null && this.cdProgressF != null) {
                overrideTime = super.framesToSec(cast(this.cdProgressF, Float) + cast(this.cdPerUseF, Float));
            }
            (cast this.owner : en.Hero).startCooldownForItem(this.item, overrideTime);
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_lightning_rod.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var rod18: en.Rod = this.rod;
        var rod7: en.Rod = this.rod;
        lAudio.playEventAt(loadCache, (rod18.cx + rod18.xr) * 24.0, (rod7.cy + rod7.yr) * 24.0, null, null, null);
        var fx2: Fx = this.owner._level.fx;
        var rod8: en.Rod = this.rod;
        var value13: Float = rod8.cx + rod8.xr;
        var rod9: en.Rod = this.rod;
        var value14: Float = rod9.cy + rod9.yr;
        var rod10: en.Rod = this.rod;
        var value15: Float = Std.int(prevPoint.x / 24.0);
        var value16: Float = Std.int(prevPoint.y / 24.0);
        var value17: Float = rod10.cx + rod10.xr;
        var value18: Float = rod10.cy + rod10.yr - 0.020833333333333332 * rod10.hei;
        var value19: Float = value15 + 0.5;
        fx2.trueLightningBolt(prevPoint.x, prevPoint.y, value13 * 24.0, value14 * 24.0, Math.floor(2.0 * Math.sqrt((value17 - value19) * (value17 - value19) + (value18 - (value16 + 0.5)) * (value18 - (value16 + 0.5)))));
        var rod11: en.Rod = this.rod;
        var rod12: en.Rod = this.rod;
        this.owner._level.fx.dirtExplosion((rod11.cx + rod11.xr) * 24.0, (rod12.cy + rod12.yr) * 24.0, 72.0, 6507316, 6451334);
        this.item.getCountdown = () -> null;
        if (this.nextPow == null) {
            (cast this.owner : en.Hero).triggerOnStopAffixes(this.item);
        }
    }

    public function triggerNextRod(): Void {
        var itemData;
        var item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        if (this.nextPow != null) {
            var nextPow: pow.LightningRod = this.nextPow;
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(241172480);
            var frames: Float;
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
            var value: Float = frames / this.cd.baseFps;
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam44):
                            enumParam = enumParam44;
                        case Active(enumParam45):
                            enumParam = enumParam45;
                        case Talisman(enumParam46):
                            enumParam = enumParam46;
                        case BagItem(enumParam47):
                            enumParam = enumParam47;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam48):
                            enumParam = enumParam48;
                        case PreciousLoot(enumParam49):
                            enumParam = enumParam49;
                        case Meta(enumParam50):
                            enumParam = enumParam50;
                        case Perk(enumParam51):
                            enumParam = enumParam51;
                        case Skin(enumParam52):
                            enumParam = enumParam52;
                        case Head(enumParam53):
                            enumParam = enumParam53;
                        case Aspect(enumParam54):
                            enumParam = enumParam54;
                        case BossRushStatueUnlock(enumParam55):
                            enumParam = enumParam55;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = item._itemData;
            }
            nextPow.setDurationS(value + cast(itemData.props.tick, Float));
            this.nextPow.triggerNextRod();
        }
    }

    public function prematureTrigger(): Void {
        if (this.first) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
        } else {
            if (this.prevPow != null) {
                this.prevPow.prematureTrigger();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.first) {
            return;
        }
        var t: Float = 1.0 - (1.0 - this.cd._getRatio(241172480));
        t = t * t * t;
        var cd2: tool.Cooldown = this.cd;
        var value: Float = (0.15 + 0.2 * t) * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(423624704)) {
            flag = true;
        } else {
            cd2._setF(423624704, value, false);
            flag = false;
        }
        if (!flag) {
            var groundY: Int = (this.rod.cy + 1) * 24;
            var rod4: en.Rod = this.rod;
            var rod2: en.Rod = this.rod;
            var rod3: en.Rod = this.rod;
            this.owner._level.fx.lightningBoltWhip((rod4.cx + rod4.xr) * 24.0, (rod2.cy + rod2.yr) * 24.0 - rod2.hei * 0.5, (rod3.cx + rod3.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1), groundY, Math.random() * 5.0, 8158428, 16770905, true);
        }
    }
}
