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
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.LightningRod);

    public var rod: en.Rod;
    public var prevPow: pow.LightningRod;
    public var nextPow: pow.LightningRod;
    public var first: Bool;
    public var cdPerUseF: Null<Float>;
    public var cdProgressF: Null<Float>;

    public function new(owner: Entity, item: tool.InventItem, cdPerUseF: Null<Float>, cdProgressF: Null<Float>) {
        super(owner, item);
        this.cdPerUseF = cdPerUseF;
        this.cdProgressF = cdProgressF;
        var runningPowers: Array<pow.LightningRod> = cast owner._level.getRunningPowers(pow.LightningRod, owner, item, ([] : Array<Power>));
        var runningPowersLength: Int = runningPowers.length;
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var22: String;
        if (this.item == null) {
            var16 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam596):
                        var22 = enumParam596;
                    case Active(enumParam597):
                        var22 = enumParam597;
                    case Talisman(enumParam598):
                        var22 = enumParam598;
                    case BagItem(enumParam599):
                        var22 = enumParam599;
                    case __D_Passive:
                        var22 = null;
                    case Consumable(enumParam600):
                        var22 = enumParam600;
                    case PreciousLoot(enumParam601):
                        var22 = enumParam601;
                    case Meta(enumParam602):
                        var22 = enumParam602;
                    case Perk(enumParam603):
                        var22 = enumParam603;
                    case Skin(enumParam604):
                        var22 = enumParam604;
                    case Head(enumParam605):
                        var22 = enumParam605;
                    case Aspect(enumParam606):
                        var22 = enumParam606;
                    case BossRushStatueUnlock(enumParam607):
                        var22 = enumParam607;
                }
                item3._itemData = dataItem.byId.get(var22);
            }
            var16 = (cast item3._itemData);
        }
        if (cast(var16.props.count, Int) < runningPowersLength) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        item.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
        var var6: Float = (get2 == null ? 0.0 : get2.frames);
        return { i: Std.int(var6 / this.cd.baseFps), max: null };
    };
        var var159: Bool = ((runningPowers.length != 1 && (runningPowers.length < 2 || runningPowers[0].first)) ? false : true);
        this.first = var159;
        for (other in runningPowers) {
            if (other != this && other.nextPow == null) {
                other.nextPow = this;
                this.prevPow = other;
                break;
            }
        }
        (cast this.owner : en.Hero).resetCooldownForItem(item);
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var34 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam608):
                        var22 = enumParam608;
                    case Active(enumParam609):
                        var22 = enumParam609;
                    case Talisman(enumParam610):
                        var22 = enumParam610;
                    case BagItem(enumParam611):
                        var22 = enumParam611;
                    case __D_Passive:
                        var22 = null;
                    case Consumable(enumParam612):
                        var22 = enumParam612;
                    case PreciousLoot(enumParam613):
                        var22 = enumParam613;
                    case Meta(enumParam614):
                        var22 = enumParam614;
                    case Perk(enumParam615):
                        var22 = enumParam615;
                    case Skin(enumParam616):
                        var22 = enumParam616;
                    case Head(enumParam617):
                        var22 = enumParam617;
                    case Aspect(enumParam618):
                        var22 = enumParam618;
                    case BossRushStatueUnlock(enumParam619):
                        var22 = enumParam619;
                }
                item4._itemData = dataItem2.byId.get(var22);
            }
            var34 = (cast item4._itemData);
        }
        super.setDurationS(super.getModifiedDuration(cast(var34.props.duration, Float)));
        var runningPowersLength2: Int = runningPowers.length;
        var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var36 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam620):
                        var22 = enumParam620;
                    case Active(enumParam621):
                        var22 = enumParam621;
                    case Talisman(enumParam622):
                        var22 = enumParam622;
                    case BagItem(enumParam623):
                        var22 = enumParam623;
                    case __D_Passive:
                        var22 = null;
                    case Consumable(enumParam624):
                        var22 = enumParam624;
                    case PreciousLoot(enumParam625):
                        var22 = enumParam625;
                    case Meta(enumParam626):
                        var22 = enumParam626;
                    case Perk(enumParam627):
                        var22 = enumParam627;
                    case Skin(enumParam628):
                        var22 = enumParam628;
                    case Head(enumParam629):
                        var22 = enumParam629;
                    case Aspect(enumParam630):
                        var22 = enumParam630;
                    case BossRushStatueUnlock(enumParam631):
                        var22 = enumParam631;
                }
                item5._itemData = dataItem3.byId.get(var22);
            }
            var36 = (cast item5._itemData);
        }
        var isLastRod: Bool = runningPowersLength2 >= cast(var36.props.count, Int) && !this.first;
        var rod2: en.Rod = new en.Rod(owner._level, owner.cx, owner.cy, this, isLastRod);
        rod2.init();
        this.rod = rod2;
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_lightning_use.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var rod3: en.Rod = this.rod;
        var rod4: en.Rod = this.rod;
        lAudio2.playEventAt(loadCache2, (rod3.cx + rod3.xr) * 24.0, (rod4.cy + rod4.yr) * 24.0, null, null, null);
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
        var var85: tool.FxTileCache.FxTile = assetsFxTile2._fxLineWhite[Std.random(assetsFxTile2._fxLineWhite.length)];
        var lineColor: Int = 4871097;
        var rod5: en.Rod = this.rod;
        var var256: Float = (rod5.cx + rod5.xr) * 24.0;
        var rod6: en.Rod = this.rod;
        var var267: Float = (rod6.cy + rod6.yr) * 24.0 - rod6.hei * 0.5;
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
        var fxLineWhite: tool.FxTileCache.FxTile = var85;
        var color: Int = lineColor;
        var x: Float = var256;
        var y: Float = var267;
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
            var var352: Float = rnd(0.4, 0.6);
            if (var352 < p.a) {
                p.a = var352;
            }
            p.maxAlpha = var352;
            p.alphaFlicker = 0.2;
            p.colorize(color);
            var pT2: h2d.Tile = p.t;
            pT2.dx = -Std.int(0.25 * pT2.width);
            pT2.dy = -Std.int(0.5 * pT2.height);
            p.animXr = 0.25;
            p.animYr = 0.5;
            p.rotation = -1.57;
            var var433: Float = rnd(5.0, 10.0);
            p.scaleX = var433 / p.t.width;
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
            var var531: Float = rnd(2.0, 5.0);
            var var533: Float = y - p.y;
            var var536: Float = Math.atan2(var533, x - p.x);
            var var537: Float = Math.cos(var536);
            p.dx = -var537 * var531;
            var var540: Float = Math.sin(var536);
            p.dy = -var540 * var531;
            var var545: Float = Math.atan2(p.dy, p.dx);
            p.rotation = var545;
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
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var var20: String;
                switch (kind2) {
                    case Weapon(enumParam95):
                        var20 = enumParam95;
                    case Active(enumParam96):
                        var20 = enumParam96;
                    case Talisman(enumParam97):
                        var20 = enumParam97;
                    case BagItem(enumParam98):
                        var20 = enumParam98;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam99):
                        var20 = enumParam99;
                    case PreciousLoot(enumParam100):
                        var20 = enumParam100;
                    case Meta(enumParam101):
                        var20 = enumParam101;
                    case Perk(enumParam102):
                        var20 = enumParam102;
                    case Skin(enumParam103):
                        var20 = enumParam103;
                    case Head(enumParam104):
                        var20 = enumParam104;
                    case Aspect(enumParam105):
                        var20 = enumParam105;
                    case BossRushStatueUnlock(enumParam106):
                        var20 = enumParam106;
                }
                item3._itemData = dataItem.byId.get(var20);
            }
            var15 = (cast item3._itemData);
        }
        var thicknessBolt: Float = eRadius + cast(var15.props.width, Float) * 24.0;
        for (pt in points) {
            var px: Float;
            px = (pt.x + 0.5) * 24.0;
            var py: Float;
            py = (pt.y + 0.5) * 24.0;
            var var76: Float;
            var76 = (e.cx + e.xr) * 24.0;
            var var84: Float;
            var84 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var dist: Float;
            dist = Math.sqrt((var76 - px) * (var76 - px) + (var84 - py) * (var84 - py));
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
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var13 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                var kind2: tool.InventItemKind;
                var var18: String;
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam119):
                        var18 = enumParam119;
                    case Active(enumParam120):
                        var18 = enumParam120;
                    case Talisman(enumParam121):
                        var18 = enumParam121;
                    case BagItem(enumParam122):
                        var18 = enumParam122;
                    case __D_Passive:
                        var18 = null;
                    case Consumable(enumParam123):
                        var18 = enumParam123;
                    case PreciousLoot(enumParam124):
                        var18 = enumParam124;
                    case Meta(enumParam125):
                        var18 = enumParam125;
                    case Perk(enumParam126):
                        var18 = enumParam126;
                    case Skin(enumParam127):
                        var18 = enumParam127;
                    case Head(enumParam128):
                        var18 = enumParam128;
                    case Aspect(enumParam129):
                        var18 = enumParam129;
                    case BossRushStatueUnlock(enumParam130):
                        var18 = enumParam130;
                }
                item3._itemData = dataItem.byId.get(var18);
            }
            var13 = (cast item3._itemData);
        }
        var padding: Float = 24.0 * cast(var13.props.range, Float) * 0.5;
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
        var var23: tool.FPoint;
        var prevPoint: tool.FPoint;
        if (this.first || this.prevPow == null) {
            var rod13: en.Rod = this.rod;
            var var167: Float = (rod13.cx + rod13.xr) * 24.0;
            var rod2: en.Rod = this.rod;
            var var177: Float = (rod2.cy + rod2.yr) * 24.0 - rod2.hei * 0.5;
            var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var14 = null;
            } else {
                var item3: tool.InventItem = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind2: tool.InventItemKind = item3.kind;
                    var var20: String;
                    switch (kind2) {
                        case Weapon(enumParam2158):
                            var20 = enumParam2158;
                        case Active(enumParam2159):
                            var20 = enumParam2159;
                        case Talisman(enumParam2160):
                            var20 = enumParam2160;
                        case BagItem(enumParam2161):
                            var20 = enumParam2161;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam2162):
                            var20 = enumParam2162;
                        case PreciousLoot(enumParam2163):
                            var20 = enumParam2163;
                        case Meta(enumParam2164):
                            var20 = enumParam2164;
                        case Perk(enumParam2165):
                            var20 = enumParam2165;
                        case Skin(enumParam2166):
                            var20 = enumParam2166;
                        case Head(enumParam2167):
                            var20 = enumParam2167;
                        case Aspect(enumParam2168):
                            var20 = enumParam2168;
                        case BossRushStatueUnlock(enumParam2169):
                            var20 = enumParam2169;
                    }
                    item3._itemData = dataItem.byId.get(var20);
                }
                var14 = (cast item3._itemData);
            }
            var23 = new tool.FPoint(var167, var177 - cast(var14.props.height, Float) * 24.0);
            prevPoint = var23;
        } else {
            var prevPowRod: en.Rod = this.prevPow.rod;
            var prevPowRod2: en.Rod = this.prevPow.rod;
            var23 = new tool.FPoint((prevPowRod.cx + prevPowRod.xr) * 24.0, (prevPowRod2.cy + prevPowRod2.yr) * 24.0);
            prevPoint = var23;
        }
        var area: tool.Area = (this.first ? null : this.getAreaBetween(this.prevPow.rod, this.rod));
        var owner2: Entity = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        var var216: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var216 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item4.kind;
                var var20: String;
                switch (kind3) {
                    case Weapon(enumParam2170):
                        var20 = enumParam2170;
                    case Active(enumParam2171):
                        var20 = enumParam2171;
                    case Talisman(enumParam2172):
                        var20 = enumParam2172;
                    case BagItem(enumParam2173):
                        var20 = enumParam2173;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam2174):
                        var20 = enumParam2174;
                    case PreciousLoot(enumParam2175):
                        var20 = enumParam2175;
                    case Meta(enumParam2176):
                        var20 = enumParam2176;
                    case Perk(enumParam2177):
                        var20 = enumParam2177;
                    case Skin(enumParam2178):
                        var20 = enumParam2178;
                    case Head(enumParam2179):
                        var20 = enumParam2179;
                    case Aspect(enumParam2180):
                        var20 = enumParam2180;
                    case BossRushStatueUnlock(enumParam2181):
                        var20 = enumParam2181;
                }
                item4._itemData = dataItem2.byId.get(var20);
            }
            var216 = (cast item4._itemData);
        }
        var range: Null<Float> = var216.props.range;
        th.filterUntargetables();
        th.filterOutIf((e) -> e.cd.fastCheck.exists(-1952448512 | (this.item.permanentId & 2097151)));
        th.filterOutIf(function(__lam0: Entity): Bool {
            var rod2: en.Rod = this.rod;
            var var5: Float;
            if (__lam0 == null) {
                var5 = 99999.0;
            } else {
                var var71: Float;
                if (__lam0 == null) {
                    var71 = 99999.0;
                } else {
                    var rpHalf = 0.020833333333333332;
                    var var77: Float = rod2.cx + rod2.xr - (__lam0.cx + __lam0.xr);
                    var var90: Float = rod2.cy + rod2.yr - rpHalf * rod2.hei - (__lam0.cy + __lam0.yr - rpHalf * __lam0.hei);
                    var71 = var77 * var77 + var90 * var90;
                }
                var5 = Math.sqrt(var71);
            }
            var var689: Bool;
            if (!(cast(range, Float) < var5)) {
                var rod3: en.Rod = this.rod;
                var var25: Bool;
                var var123: Bool;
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
                if (Std.is(__lam0, en.inter.Door) || Std.is(__lam0, en.active.EtheralDoorSocle)) {
                    if (rod3._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = rod3._level.map;
                    }
                    var tr0_eCx: Int = __lam0.cx;
                    var tr0_eCy: Int = __lam0.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    var123 = rod3.sightCheckCase(__lam0.cx - 1, __lam0.cy, (null : Null<Int>)) || rod3.sightCheckCase(__lam0.cx + 1, __lam0.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((rod3.cx + rod3.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((rod3.cy + rod3.yr) * 24.0 - rod3.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((__lam0.cx + __lam0.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5) / 24.0);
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
                            var123 = false;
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
                            var123 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? rod3.isPositionEmptyWithoutOneWay : rod3.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            var123 = false;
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
                            var123 = tr0_var626;
                        }
                    }
                }
                var689 = !var123;
            } else {
                var689 = true;
            }
            if (var689) {
                if (this.first) {
                    return !this.isBetween(__lam0, var23);
                }
                var var700: Bool;
                if (__lam0.life > 0 && !__lam0.destroyed) {
                    if (__lam0.useRectHitbox) {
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
                            if (rpHit0Var17 >= (__lam0.cx + __lam0.xr) * 24.0 - __lam0.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var rpHit0Var64: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var64 = area.x;
                                } else {
                                    var rpHit0Relativeto3: Entity;
                                    rpHit0Relativeto3 = area.relativeTo;
                                    rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var22 = rpHit0Var64 < (__lam0.cx + __lam0.xr) * 24.0 + __lam0.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                rpHit0Var26 = rpHit0Var95 >= (__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5 - __lam0.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                                var700 = rpHit0Var153 < (__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5 + __lam0.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var700 = false;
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
                            if (rpHit0Var215 >= (__lam0.cx + __lam0.xr) * 24.0 - __lam0.radius - area.widPx * 0.5) {
                                var rpHit0Var241: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var241 = area.x;
                                } else {
                                    var rpHit0Relativeto9: Entity;
                                    rpHit0Relativeto9 = area.relativeTo;
                                    rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var266 = rpHit0Var241 < (__lam0.cx + __lam0.xr) * 24.0 + __lam0.radius + area.widPx * 0.5;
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
                                rpHit0Var321 = rpHit0Var268 >= (__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5 - __lam0.hei * 0.5 - area.heiPx * 0.5;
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
                                var700 = rpHit0Var323 < (__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5 + __lam0.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                var700 = false;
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
                            rpHit0Var438 = (__lam0.cx + __lam0.xr) * 24.0;
                            var rpHit0Var448: Float;
                            rpHit0Var448 = (__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5;
                            var700 = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + __lam0.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + __lam0.radius);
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
                            if ((__lam0.cx + __lam0.xr) * 24.0 >= rpHit0Var476 - area.widPx * 0.5 - __lam0.radius * 0.75) {
                                var rpHit0Var506: Float;
                                if (area.relativeTo == null) {
                                    rpHit0Var506 = area.x;
                                } else {
                                    var rpHit0Relativeto18: Entity;
                                    rpHit0Relativeto18 = area.relativeTo;
                                    rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                rpHit0Var534 = (__lam0.cx + __lam0.xr) * 24.0 < rpHit0Var506 + area.widPx * 0.5 + __lam0.radius * 0.75;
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
                                rpHit0Var592 = (__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5 >= rpHit0Var537 - area.heiPx * 0.5 - __lam0.radius * 0.75;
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
                                var700 = (__lam0.cy + __lam0.yr) * 24.0 - __lam0.hei * 0.5 < rpHit0Var595 + area.heiPx * 0.5 + __lam0.radius * 0.75;
                            } else {
                                var700 = false;
                            }
                        }
                    }
                } else {
                    var700 = false;
                }
                return !var700;
            }
            return false;
        });
        var var35: Array<Entity> = ([] : Array<Entity>);
        for (var42 in th.currents) {
            if (!var42.out) {
                var35.push(var42.e);
            }
        }
        var targets: Array<Entity> = var35;
        var atk: tool.atk.AttackData;
        for (e in targets) {
            var owner3: Entity = this.owner;
            var item5: tool.InventItem = this.item;
            var var44: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var44 = null;
            } else {
                var item6: tool.InventItem = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item6.kind;
                    var var20: String;
                    switch (kind4) {
                        case Weapon(enumParam2182):
                            var20 = enumParam2182;
                        case Active(enumParam2183):
                            var20 = enumParam2183;
                        case Talisman(enumParam2184):
                            var20 = enumParam2184;
                        case BagItem(enumParam2185):
                            var20 = enumParam2185;
                        case __D_Passive:
                            var20 = null;
                        case Consumable(enumParam2186):
                            var20 = enumParam2186;
                        case PreciousLoot(enumParam2187):
                            var20 = enumParam2187;
                        case Meta(enumParam2188):
                            var20 = enumParam2188;
                        case Perk(enumParam2189):
                            var20 = enumParam2189;
                        case Skin(enumParam2190):
                            var20 = enumParam2190;
                        case Head(enumParam2191):
                            var20 = enumParam2191;
                        case Aspect(enumParam2192):
                            var20 = enumParam2192;
                        case BossRushStatueUnlock(enumParam2193):
                            var20 = enumParam2193;
                    }
                    item6._itemData = dataItem3.byId.get(var20);
                }
                var44 = (cast item6._itemData);
            }
            var propsPower: Dynamic = var44.props.power;
            var var279: Float;
            var var2D: libs.Rand = null;
            var var3D: Bool = false;
            if (propsPower == null) {
                var279 = 0.0;
            } else {
                var typeof2D: Type.ValueType = Type.typeof(propsPower);
                switch (typeof2D) {
                    case TInt, TFloat:
                        var279 = cast(propsPower, Float);
                    case TBool:
                        var279 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var var15D: Array<Float>;
                        var15D = propsPower;
                        if (var15D.length == 1) {
                            if (var3D || Cdb.NO_RANDOM) {
                                var279 = var15D[0];
                            } else {
                                var var41D: Float = var15D[0];
                                var var19D: Float;
                                if (var2D == null) {
                                    var19D = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var51D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                    var2D.seed = var51D;
                                    var19D = 0.9 + ((Std.int(var51D) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var63D: Float = var41D * var19D;
                                var279 = (Type.typeof(var15D[0]) == Type.ValueType.TInt ? Std.int((var63D > 0.0 ? var63D + 0.5 : (var63D < 0.0 ? var63D - 0.5 : 0.0))) : var63D);
                            }
                        } else {
                            if (var3D) {
                                var279 = (var15D[0] + var15D[1]) * 0.5;
                            } else {
                                if (var2D == null) {
                                    var var94D: Float = var15D[0];
                                    var var100D: Float = var15D[1];
                                    var279 = var94D + Math.random() * (var100D - var94D);
                                } else {
                                    var var110D: Float = var15D[0];
                                    var var118D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                    var2D.seed = var118D;
                                    var279 = var110D + ((Std.int(var118D) & 1073741823) : Int) % 10007 / 10007.0 * (var15D[1] - var110D);
                                }
                            }
                        }
                    case TClass(String):
                        var279 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                    default:
                        var279 = 0.0;
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroItem(owner3, item5, var279);
            atk.addTag(14);
            var var63: DamageType = DamageType.Electricity;
            atk.dmgType = var63;
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var owner5: en.Hero = (cast this.owner : en.Hero);
                var item7: tool.InventItem = this.item;
                var var65: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var65 = null;
                } else {
                    var item8: tool.InventItem = this.item;
                    if (item8._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind5: tool.InventItemKind = item8.kind;
                        var var20: String;
                        switch (kind5) {
                            case Weapon(enumParam2194):
                                var20 = enumParam2194;
                            case Active(enumParam2195):
                                var20 = enumParam2195;
                            case Talisman(enumParam2196):
                                var20 = enumParam2196;
                            case BagItem(enumParam2197):
                                var20 = enumParam2197;
                            case __D_Passive:
                                var20 = null;
                            case Consumable(enumParam2198):
                                var20 = enumParam2198;
                            case PreciousLoot(enumParam2199):
                                var20 = enumParam2199;
                            case Meta(enumParam2200):
                                var20 = enumParam2200;
                            case Perk(enumParam2201):
                                var20 = enumParam2201;
                            case Skin(enumParam2202):
                                var20 = enumParam2202;
                            case Head(enumParam2203):
                                var20 = enumParam2203;
                            case Aspect(enumParam2204):
                                var20 = enumParam2204;
                            case BossRushStatueUnlock(enumParam2205):
                                var20 = enumParam2205;
                        }
                        item8._itemData = dataItem4.byId.get(var20);
                    }
                    var65 = (cast item8._itemData);
                }
                var dotDmg = owner5.getDoTValue(item7, var65.props.dps, e, null);
                e.setAffectS(91, (cast 3 : Float), dotDmg, null);
                if (Std.is(e, en.Mob) && e.cd.fastCheck.exists(10485760)) {
                    Achievements.setAchievement(EAchievement.FEAT_LIGHTNING_WATER_KILL);
                }
            }
        }
        var var437: Bool;
        if (this.owner._level != null) {
            var gen: Null<Int> = null;
            var loot: Null<Int> = null;
            var var76: Null<Int> = 5;
            var meta: Null<Int> = null;
            var visual: Null<Int> = null;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (gen != null) {
                var437 = infosFlagsProps.genFlags & 1 << cast(gen, Int) != 0;
            } else {
                if (loot != null) {
                    var437 = infosFlagsProps.lootFlags & 1 << cast(loot, Int) != 0;
                } else {
                    if (var76 != null) {
                        var437 = infosFlagsProps.gameplayFlags & 1 << cast(var76, Int) != 0;
                    } else {
                        if (meta != null) {
                            var437 = infosFlagsProps.metaFlags & 1 << cast(meta, Int) != 0;
                        } else {
                            if (visual != null) {
                                var437 = infosFlagsProps.visualFlags & 1 << cast(visual, Int) != 0;
                            } else {
                                var437 = true;
                            }
                        }
                    }
                }
            }
        } else {
            var437 = false;
        }
        if (var437) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var rod14: en.Rod = this.rod;
                var var471: Float;
                if (entity == null) {
                    var471 = 99999.0;
                } else {
                    var var473: Float;
                    if (entity == null) {
                        var473 = 99999.0;
                    } else {
                        var half = 0.020833333333333332;
                        var dx = rod14.cx + rod14.xr - (entity.cx + entity.xr);
                        var dy = rod14.cy + rod14.yr - half * rod14.hei - (entity.cy + entity.yr - half * entity.hei);
                        var473 = dx * dx + dy * dy;
                    }
                    var471 = Math.sqrt(var473);
                }
                var var539: Bool;
                if (cast(range, Float) >= var471) {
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
                        var539 = rod15.sightCheckCase(entity.cx - 1, entity.cy, (null : Null<Int>)) || rod15.sightCheckCase(entity.cx + 1, entity.cy, (null : Null<Int>));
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
                                var539 = false;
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
                                var539 = tr1_var361;
                            }
                        } else {
                            var tr1_var598: Int = tr1_var95;
                            var tr1_var599: Int = tr1_var106;
                            var tr1_var600: Int = tr1_var115;
                            var tr1_var601: Int = tr1_var126;
                            var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? rod15.isPositionEmptyWithoutOneWay : rod15.isPositionEmpty);
                            if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                                var539 = false;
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
                                var539 = tr1_var626;
                            }
                        }
                    }
                } else {
                    var539 = false;
                }
                var var1109: Bool;
                if (!var539) {
                    if (this.first) {
                        var1109 = this.isBetween(entity, prevPoint);
                    } else {
                        if (entity.life <= 0 || entity.destroyed) {
                            var1109 = false;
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
                                        var1109 = rpHit1Var153 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1109 = false;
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
                                        var1109 = rpHit1Var323 < (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 + entity.hei * 0.5 + area.heiPx * 0.5;
                                    } else {
                                        var1109 = false;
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
                                    var1109 = (rpHit1Var16 - rpHit1Var438) * (rpHit1Var16 - rpHit1Var438) + (rpHit1Var396 - rpHit1Var448) * (rpHit1Var396 - rpHit1Var448) <= (area.widPx / 24.0 * 24.0 * 0.5 + entity.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + entity.radius);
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
                                        var1109 = (entity.cy + entity.yr) * 24.0 - entity.hei * 0.5 < rpHit1Var595 + area.heiPx * 0.5 + entity.radius * 0.75;
                                    } else {
                                        var1109 = false;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    var1109 = true;
                }
                if (var1109) {
                    var owner6: Entity = this.owner;
                    var item9: tool.InventItem = this.item;
                    var var1748: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var1748 = null;
                    } else {
                        var item10: tool.InventItem = this.item;
                        if (item10._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind6: tool.InventItemKind = item10.kind;
                            var var20: String;
                            switch (kind6) {
                                case Weapon(enumParam2206):
                                    var20 = enumParam2206;
                                case Active(enumParam2207):
                                    var20 = enumParam2207;
                                case Talisman(enumParam2208):
                                    var20 = enumParam2208;
                                case BagItem(enumParam2209):
                                    var20 = enumParam2209;
                                case __D_Passive:
                                    var20 = null;
                                case Consumable(enumParam2210):
                                    var20 = enumParam2210;
                                case PreciousLoot(enumParam2211):
                                    var20 = enumParam2211;
                                case Meta(enumParam2212):
                                    var20 = enumParam2212;
                                case Perk(enumParam2213):
                                    var20 = enumParam2213;
                                case Skin(enumParam2214):
                                    var20 = enumParam2214;
                                case Head(enumParam2215):
                                    var20 = enumParam2215;
                                case Aspect(enumParam2216):
                                    var20 = enumParam2216;
                                case BossRushStatueUnlock(enumParam2217):
                                    var20 = enumParam2217;
                            }
                            item10._itemData = dataItem5.byId.get(var20);
                        }
                        var1748 = (cast item10._itemData);
                    }
                    var propsPower2: Dynamic = var1748.props.power;
                    var var1776: Float;
                    var var2D: libs.Rand = null;
                    var var3D: Bool = false;
                    if (propsPower2 == null) {
                        var1776 = 0.0;
                    } else {
                        var typeof2D: Type.ValueType = Type.typeof(propsPower2);
                        switch (typeof2D) {
                            case TInt, TFloat:
                                var1776 = cast(propsPower2, Float);
                            case TBool:
                                var1776 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var var15D: Array<Float>;
                                var15D = propsPower2;
                                if (var15D.length == 1) {
                                    if (var3D || Cdb.NO_RANDOM) {
                                        var1776 = var15D[0];
                                    } else {
                                        var var41D: Float = var15D[0];
                                        var var19D: Float;
                                        if (var2D == null) {
                                            var19D = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var51D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                            var2D.seed = var51D;
                                            var19D = 0.9 + ((Std.int(var51D) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var63D: Float = var41D * var19D;
                                        var1776 = (Type.typeof(var15D[0]) == Type.ValueType.TInt ? Std.int((var63D > 0.0 ? var63D + 0.5 : (var63D < 0.0 ? var63D - 0.5 : 0.0))) : var63D);
                                    }
                                } else {
                                    if (var3D) {
                                        var1776 = (var15D[0] + var15D[1]) * 0.5;
                                    } else {
                                        if (var2D == null) {
                                            var var94D: Float = var15D[0];
                                            var var100D: Float = var15D[1];
                                            var1776 = var94D + Math.random() * (var100D - var94D);
                                        } else {
                                            var var110D: Float = var15D[0];
                                            var var118D: Float = (var2D.seed * 16807.0) % 2147483647.0;
                                            var2D.seed = var118D;
                                            var1776 = var110D + ((Std.int(var118D) & 1073741823) : Int) % 10007 / 10007.0 * (var15D[1] - var110D);
                                        }
                                    }
                                }
                            case TClass(String):
                                var1776 = cast(Std.parseInt("0x" + (propsPower2 == null ? null : Std.string(propsPower2)).substr(1, 999)), Int);
                            default:
                                var1776 = 0.0;
                        }
                    }
                    atk = tool.atk.AttackUtils.createFromHeroItem(owner6, item9, var1776);
                    tool.atk.AttackUtils.hit(atk, entity);
                }
            }
        }
        var relevantTier: Int = (cast this.owner : en.Hero).getRelevantTierFor(this.item);
        var var1918: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var1918 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind7: tool.InventItemKind = item11.kind;
                var var20: String;
                switch (kind7) {
                    case Weapon(enumParam2218):
                        var20 = enumParam2218;
                    case Active(enumParam2219):
                        var20 = enumParam2219;
                    case Talisman(enumParam2220):
                        var20 = enumParam2220;
                    case BagItem(enumParam2221):
                        var20 = enumParam2221;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam2222):
                        var20 = enumParam2222;
                    case PreciousLoot(enumParam2223):
                        var20 = enumParam2223;
                    case Meta(enumParam2224):
                        var20 = enumParam2224;
                    case Perk(enumParam2225):
                        var20 = enumParam2225;
                    case Skin(enumParam2226):
                        var20 = enumParam2226;
                    case Head(enumParam2227):
                        var20 = enumParam2227;
                    case Aspect(enumParam2228):
                        var20 = enumParam2228;
                    case BossRushStatueUnlock(enumParam2229):
                        var20 = enumParam2229;
                }
                item11._itemData = dataItem6.byId.get(var20);
            }
            var1918 = (cast item11._itemData);
        }
        var dotDmg = Const.scaleHeroValueToTier(var1918.props.dps, relevantTier) * (1.0 + this.item.getDamageBonus());
        var var1949: pr.Level = this.owner._level;
        var prevPointX: Float = prevPoint.x;
        var prevPointY: Float = prevPoint.y;
        var rod16: en.Rod = this.rod;
        var var1956: Float = (rod16.cx + rod16.xr) * 24.0;
        var rod17: en.Rod = this.rod;
        var var1969: Float = (rod17.cy + rod17.yr) * 24.0 - rod17.hei * 0.5;
        var var1971: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var1971 = null;
        } else {
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind8: tool.InventItemKind = item12.kind;
                var var20: String;
                switch (kind8) {
                    case Weapon(enumParam2230):
                        var20 = enumParam2230;
                    case Active(enumParam2231):
                        var20 = enumParam2231;
                    case Talisman(enumParam2232):
                        var20 = enumParam2232;
                    case BagItem(enumParam2233):
                        var20 = enumParam2233;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam2234):
                        var20 = enumParam2234;
                    case PreciousLoot(enumParam2235):
                        var20 = enumParam2235;
                    case Meta(enumParam2236):
                        var20 = enumParam2236;
                    case Perk(enumParam2237):
                        var20 = enumParam2237;
                    case Skin(enumParam2238):
                        var20 = enumParam2238;
                    case Head(enumParam2239):
                        var20 = enumParam2239;
                    case Aspect(enumParam2240):
                        var20 = enumParam2240;
                    case BossRushStatueUnlock(enumParam2241):
                        var20 = enumParam2241;
                }
                item12._itemData = dataItem7.byId.get(var20);
            }
            var1971 = (cast item12._itemData);
        }
        var1949.addTickLineAreaAffectS(prevPointX, prevPointY, var1956, var1969, 93, cast(var1971.props.duration2, Float), dotDmg);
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
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_lightning_rod.wav", hxd.res.Sound); }) : hxd.res.Sound);
        var rod18: en.Rod = this.rod;
        var rod7: en.Rod = this.rod;
        lAudio2.playEventAt(loadCache2, (rod18.cx + rod18.xr) * 24.0, (rod7.cy + rod7.yr) * 24.0, null, null, null);
        var fx2: Fx = this.owner._level.fx;
        var rod8: en.Rod = this.rod;
        var var2093: Float = rod8.cx + rod8.xr;
        var rod9: en.Rod = this.rod;
        var var2099: Float = rod9.cy + rod9.yr;
        var rod10: en.Rod = this.rod;
        var var2105: Float = Std.int(prevPoint.x / 24.0);
        var var2108: Float = Std.int(prevPoint.y / 24.0);
        var var2110: Float = rod10.cx + rod10.xr;
        var var2116: Float = rod10.cy + rod10.yr - 0.020833333333333332 * rod10.hei;
        var var2118: Float = var2105 + 0.5;
        fx2.trueLightningBolt(prevPoint.x, prevPoint.y, var2093 * 24.0, var2099 * 24.0, Math.floor(2.0 * Math.sqrt((var2110 - var2118) * (var2110 - var2118) + (var2116 - (var2108 + 0.5)) * (var2116 - (var2108 + 0.5)))));
        var rod11: en.Rod = this.rod;
        var rod12: en.Rod = this.rod;
        this.owner._level.fx.dirtExplosion((rod11.cx + rod11.xr) * 24.0, (rod12.cy + rod12.yr) * 24.0, 72.0, 6507316, 6451334);
        this.item.getCountdown = () -> null;
        if (this.nextPow == null) {
            (cast this.owner : en.Hero).triggerOnStopAffixes(this.item);
        }
    }

    public function triggerNextRod(): Void {
        var var11;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String;
        if (this.nextPow != null) {
            var nextPow2: pow.LightningRod = this.nextPow;
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
            var var8: Float;
            if (get2 == null) {
                var8 = 0.0;
            } else {
                var8 = get2.frames;
            }
            var var24: Float = var8 / this.cd.baseFps;
            if (this.item == null) {
                var11 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam44):
                            var16 = enumParam44;
                        case Active(enumParam45):
                            var16 = enumParam45;
                        case Talisman(enumParam46):
                            var16 = enumParam46;
                        case BagItem(enumParam47):
                            var16 = enumParam47;
                        case __D_Passive:
                            var16 = null;
                        case Consumable(enumParam48):
                            var16 = enumParam48;
                        case PreciousLoot(enumParam49):
                            var16 = enumParam49;
                        case Meta(enumParam50):
                            var16 = enumParam50;
                        case Perk(enumParam51):
                            var16 = enumParam51;
                        case Skin(enumParam52):
                            var16 = enumParam52;
                        case Head(enumParam53):
                            var16 = enumParam53;
                        case Aspect(enumParam54):
                            var16 = enumParam54;
                        case BossRushStatueUnlock(enumParam55):
                            var16 = enumParam55;
                    }
                    item3._itemData = dataItem.byId.get(var16);
                }
                var11 = item3._itemData;
            }
            nextPow2.setDurationS(var24 + cast(var11.props.tick, Float));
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
        var var37: Float = (0.15 + 0.2 * t) * this.cd.baseFps;
        var var12: Bool;
        if (cd2.fastCheck.exists(423624704)) {
            var12 = true;
        } else {
            cd2._setF(423624704, var37, false);
            var12 = false;
        }
        if (!var12) {
            var groundY: Int = (this.rod.cy + 1) * 24;
            var rod4: en.Rod = this.rod;
            var rod2: en.Rod = this.rod;
            var rod3: en.Rod = this.rod;
            this.owner._level.fx.lightningBoltWhip((rod4.cx + rod4.xr) * 24.0, (rod2.cy + rod2.yr) * 24.0 - rod2.hei * 0.5, (rod3.cx + rod3.xr) * 24.0 + Math.random() * 15.0 * (Std.random(2) * 2 - 1), groundY, Math.random() * 5.0, 8158428, 16770905, true);
        }
    }

    public override function getCLID(): Int {
        return pow.LightningRod.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.rod);
        __ctx.addKnownRef(this.prevPow);
        __ctx.addKnownRef(this.nextPow);
        var var6: Int = (this.first ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var6;
        if (this.cdPerUseF == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 1;
            var cdPerUseF2: Float = cast(this.cdPerUseF, Float);
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            if ((@:privateAccess out5.pos) & 3 == 0) {
                (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), cdPerUseF2);
            } else {
                var bytesAlignBuffer: hl.Bytes;
                bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer.setF32(0, cdPerUseF2);
                ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out5.pos += 4;
        }
        if (this.cdProgressF == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 1;
            var cdProgressF2: Float = cast(this.cdProgressF, Float);
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            if ((@:privateAccess out8.pos) & 3 == 0) {
                (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), cdProgressF2);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, cdProgressF2);
                ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out8.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rod");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Rod"));
        schema.fieldsNames.push("prevPow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pow.LightningRod"));
        schema.fieldsNames.push("nextPow");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pow.LightningRod"));
        schema.fieldsNames.push("first");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("cdPerUseF");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("cdProgressF");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.LightningRod.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.rod = (cast __ctx.getRef(en.Rod, en.Rod.__clid) : en.Rod);
        this.prevPow = (cast __ctx.getRef(pow.LightningRod, pow.LightningRod.__clid) : pow.LightningRod);
        this.nextPow = (cast __ctx.getRef(pow.LightningRod, pow.LightningRod.__clid) : pow.LightningRod);
        this.first = __ctx.input.get(__ctx.inPos++) != 0;
        if (__ctx.input.get(__ctx.inPos++) == 0) {
            this.cdPerUseF = null;
        } else {
            var float: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.cdPerUseF = float;
        }
        if (__ctx.input.get(__ctx.inPos++) == 0) {
            this.cdProgressF = null;
        } else {
            var float2: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.cdProgressF = float2;
        }
    }

    public static function __anon_33986(prevPoint: __ClosureCtx_20234, area: Entity): Bool {
        var rod2: en.Rod = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, _, __param): __param; }).rod;
        var var5: Float;
        if (area == null) {
            var5 = 99999.0;
        } else {
            var var71: Float;
            if (area == null) {
                var71 = 99999.0;
            } else {
                var var77: Float;
                var77 = rod2.cx + rod2.xr - (area.cx + area.xr);
                var var90: Float;
                var90 = rod2.cy + rod2.yr - 0.020833333333333332 * rod2.hei - (area.cy + area.yr - 0.020833333333333332 * area.hei);
                var71 = var77 * var77 + var90 * var90;
            }
            var5 = Math.sqrt(var71);
        }
        var var689: Bool;
        if (!(cast((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, __param, _): __param; }), Float) < var5)) {
            var rod3: en.Rod = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, _, __param): __param; }).rod;
            var var25: Bool;
            if (!Std.is(area, en.inter.Door) && !Std.is(area, en.active.EtheralDoorSocle)) {
                var25 = false;
            } else {
                var var22: LevelMap = (rod3._level == null ? null : rod3._level.map);
                var areaCx: Int;
                areaCx = area.cx;
                var areaCy: Int;
                areaCy = area.cy;
                var25 = var22.hasColl(areaCx, areaCy);
            }
            var var123: Bool;
            if (var25) {
                var123 = rod3.sightCheckCase(area.cx - 1, area.cy, false, null) || rod3.sightCheckCase(area.cx + 1, area.cy, false, null);
            } else {
                var var132: Int;
                var132 = Std.int((rod3.cx + rod3.xr) * 24.0 / 24.0);
                var var145: Int;
                var145 = Std.int(((rod3.cy + rod3.yr) * 24.0 - rod3.hei * 0.5) / 24.0);
                var var154: Int;
                var154 = Std.int((area.cx + area.xr) * 24.0 / 24.0);
                var var167: Int;
                var167 = Std.int(((area.cy + area.yr) * 24.0 - area.hei * 0.5) / 24.0);
                if (null != null) {
                    var var168: Int;
                    var168 = var132;
                    var var35: Int;
                    var35 = var145;
                    var var36: Int;
                    var36 = var154;
                    var var37: Int;
                    var37 = var167;
                    var var170: LevelMap = (rod3._level == null ? null : rod3._level.map);
                    var var28: LevelMap;
                    var var43: Bool;
                    if (var132 >= 0 && var132 < var170.wid && var145 >= 0 && var145 < var170.hei) {
                        if (var170.hasColl(var132, var145) && var170.collisions[var132 + var145 * var170.wid] & 4 == 0) {
                            if (false) {
                                if (rod3._level == null) {
                                    var28 = null;
                                } else {
                                    var28 = rod3._level.map;
                                }
                                if (var132 >= 0 && var132 < var28.wid && var145 >= 0 && var145 < var28.hei) {
                                    if (var28.collisions[var132 + var145 * var28.wid] & 8 != 0) {
                                        if (var28.hasColl(var132, var145 + 1)) {
                                            var43 = var132 >= 0 && var132 < var28.wid && var145 - 1 >= 0 && var145 - 1 < var28.hei && var28.collisions[var132 + (var145 - 1) * var28.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                    } else {
                        if (false) {
                            if (rod3._level == null) {
                                var28 = null;
                            } else {
                                var28 = rod3._level.map;
                            }
                            if (var132 >= 0 && var132 < var28.wid && var145 >= 0 && var145 < var28.hei) {
                                if (var28.collisions[var132 + var145 * var28.wid] & 8 != 0) {
                                    if (var28.hasColl(var132, var145 + 1)) {
                                        var43 = var132 >= 0 && var132 < var28.wid && var145 - 1 >= 0 && var145 - 1 < var28.hei && var28.collisions[var132 + (var145 - 1) * var28.wid] & 512 != 0;
                                    } else {
                                        var43 = true;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = false;
                        }
                    }
                    var var46: Bool;
                    if (!var43) {
                        var var256: LevelMap = (rod3._level == null ? null : rod3._level.map);
                        var var258: Int;
                        var258 = cast(null, Int);
                        var var261: Int;
                        var261 = var132 + var145 * var256.wid;
                        if (var261 >= var256.fastSpots.length) {
                            var46 = false;
                        } else {
                            var var47: SpotFlags;
                            var47 = var256.fastSpots[var261];
                            if (var47 != null && (var258 > 31 ? var47.high : var47.low) & 1 << var258 != 0) { var46 = true; } else { var46 = false; }
                        }
                    } else {
                        var46 = true;
                    }
                    var var382: Bool;
                    if (var46) {
                        var var272: LevelMap = (rod3._level == null ? null : rod3._level.map);
                        var var41: LevelMap;
                        var var50: Bool;
                        if (var154 >= 0 && var154 < var272.wid && var167 >= 0 && var167 < var272.hei) {
                            if (var272.hasColl(var154, var167) && var272.collisions[var154 + var167 * var272.wid] & 4 == 0) {
                                if (false) {
                                    if (rod3._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = rod3._level.map;
                                    }
                                    if (var154 >= 0 && var154 < var41.wid && var167 >= 0 && var167 < var41.hei) {
                                        if (var41.collisions[var154 + var167 * var41.wid] & 8 != 0) {
                                            if (var41.hasColl(var154, var167 + 1)) {
                                                var50 = var154 >= 0 && var154 < var41.wid && var167 - 1 >= 0 && var167 - 1 < var41.hei && var41.collisions[var154 + (var167 - 1) * var41.wid] & 512 != 0;
                                            } else {
                                                var50 = true;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = true;
                            }
                        } else {
                            if (false) {
                                if (rod3._level == null) {
                                    var41 = null;
                                } else {
                                    var41 = rod3._level.map;
                                }
                                if (var154 >= 0 && var154 < var41.wid && var167 >= 0 && var167 < var41.hei) {
                                    if (var41.collisions[var154 + var167 * var41.wid] & 8 != 0) {
                                        if (var41.hasColl(var154, var167 + 1)) {
                                            var50 = var154 >= 0 && var154 < var41.wid && var167 - 1 >= 0 && var167 - 1 < var41.hei && var41.collisions[var154 + (var167 - 1) * var41.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        }
                        var var51: Bool;
                        if (!var50) {
                            var var363: LevelMap = (rod3._level == null ? null : rod3._level.map);
                            var var365: Int;
                            var365 = cast(null, Int);
                            var var368: Int;
                            var368 = var154 + var167 * var363.wid;
                            if (var368 >= var363.fastSpots.length) {
                                var51 = false;
                            } else {
                                var var373: SpotFlags;
                                var373 = var363.fastSpots[var368];
                                if (var373 != null && (var365 > 31 ? var373.high : var373.low) & 1 << var365 != 0) { var51 = true; } else { var51 = false; }
                            }
                        } else {
                            var51 = true;
                        }
                        var382 = !var51;
                    } else {
                        var382 = true;
                    }
                    if (var382) {
                        var123 = false;
                    } else {
                        var var385: Int;
                        var385 = var167 - var145;
                        var var386: Int;
                        var386 = var154 - var132;
                        var var388: Int;
                        var388 = (var385 < 0 ? -var385 : var385);
                        var var390: Int;
                        var390 = (var386 < 0 ? -var386 : var386);
                        var var391: Bool;
                        var391 = var388 > var390;
                        if (var388 > var390) {
                            var168 = var145;
                            var35 = var132;
                            var36 = var167;
                            var37 = var154;
                        }
                        if (var36 < var168) {
                            var var392: Int;
                            var392 = var168;
                            var168 = var36;
                            var36 = var392;
                            var var393: Int;
                            var393 = var35;
                            var35 = var37;
                            var37 = var393;
                        }
                        var var394: Int;
                        var394 = var36 - var168;
                        var var395: Int;
                        var395 = var37 - var35;
                        var var397: Int;
                        var var397T: Int = (var395 < 0 ? -var395 : var395);
                        var397 = Math.floor(var397T);
                        var var401: Int;
                        var401 = Math.floor(var394 / 2.0);
                        var var55: Int;
                        var55 = var35;
                        var var56: Int;
                        var56 = (var35 < var37 ? 1 : -1);
                        var var402: Bool;
                        var402 = true;
                        if (var391) {
                            var var58: Int;
                            var58 = var36 + 1;
                            for (var403 in var168...var58) {
                                var var405: LevelMap = (rod3._level == null ? null : rod3._level.map);
                                var var438: LevelMap;
                                var var444: Array<Int>;
                                var var445: Int;
                                var var447: Int;
                                var var449: Int;
                                var var64: Bool;
                                if (var55 >= 0 && var55 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                    var var424: Bool;
                                    if (var55 >= 0 && var55 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                        var wid2: Int;
                                        wid2 = var405.wid;
                                        var424 = var405.collisions[var55 + var403 * var405.wid] & 1 != 0;
                                    } else {
                                        var424 = true;
                                    }
                                    if (var424) {
                                        var wid3: Int;
                                        wid3 = var405.wid;
                                        if (var405.collisions[var55 + var403 * var405.wid] & 4 == 0) {
                                            if (false) {
                                                if (rod3._level == null) {
                                                    var438 = null;
                                                } else {
                                                    var438 = rod3._level.map;
                                                }
                                                if (var55 >= 0 && var55 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                                    var444 = var438.collisions;
                                                    var445 = var438.wid;
                                                    var447 = var55 + var403 * var445;
                                                    var449 = var444[var447];
                                                    if (var449 & 8 != 0) {
                                                        if (var438.hasColl(var55, var403 + 1)) {
                                                            var64 = var55 >= 0 && var55 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var55 + (var403 - 1) * var438.wid] & 512 != 0;
                                                        } else {
                                                            var64 = true;
                                                        }
                                                    } else {
                                                        var64 = false;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = true;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (rod3._level == null) {
                                            var438 = null;
                                        } else {
                                            var438 = rod3._level.map;
                                        }
                                        if (var55 >= 0 && var55 < var438.wid && var403 >= 0 && var403 < var438.hei) {
                                            var444 = var438.collisions;
                                            var445 = var438.wid;
                                            var447 = var55 + var403 * var445;
                                            var449 = var444[var447];
                                            if (var449 & 8 != 0) {
                                                if (var438.hasColl(var55, var403 + 1)) {
                                                    var64 = var55 >= 0 && var55 < var438.wid && var403 - 1 >= 0 && var403 - 1 < var438.hei && var438.collisions[var55 + (var403 - 1) * var438.wid] & 512 != 0;
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                }
                                var var66: Bool;
                                if (!var64) {
                                    var var492: LevelMap = (rod3._level == null ? null : rod3._level.map);
                                    var var494: Int;
                                    var494 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var492.wid;
                                    var var497: Int;
                                    var497 = var55 + var403 * var492.wid;
                                    if (var497 >= var492.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        var fastSpots2: Array<Dynamic>;
                                        fastSpots2 = var492.fastSpots;
                                        var var502: SpotFlags;
                                        var502 = var492.fastSpots[var497];
                                        if (var502 != null && (var494 > 31 ? var502.high : var502.low) & 1 << var494 != 0) { var66 = true; } else { var66 = false; }
                                    }
                                } else {
                                    var66 = true;
                                }
                                if (!var66) {
                                    var402 = false;
                                    break;
                                }
                                var var512: Int;
                                var512 = var401 - var397;
                                var401 = var512;
                                if (var512 < 0) {
                                    var55 += var56;
                                    var401 += var394;
                                }
                            }
                        } else {
                            var var518: Int;
                            var518 = var36 + 1;
                            for (var519 in var168...var518) {
                                var var521: LevelMap = (rod3._level == null ? null : rod3._level.map);
                                var var557: LevelMap;
                                var var563: Array<Int>;
                                var var564: Int;
                                var var566: Int;
                                var var568: Int;
                                var var612: Bool;
                                if (var519 >= 0 && var519 < var521.wid && var55 >= 0 && var55 < var521.hei) {
                                    var var543: Bool;
                                    if (var519 >= 0 && var519 < var521.wid && var55 >= 0 && var55 < var521.hei) {
                                        var wid5: Int;
                                        wid5 = var521.wid;
                                        var543 = var521.collisions[var519 + var55 * var521.wid] & 1 != 0;
                                    } else {
                                        var543 = true;
                                    }
                                    if (var543) {
                                        var wid6: Int;
                                        wid6 = var521.wid;
                                        if (var521.collisions[var519 + var55 * var521.wid] & 4 == 0) {
                                            if (false) {
                                                if (rod3._level == null) {
                                                    var557 = null;
                                                } else {
                                                    var557 = rod3._level.map;
                                                }
                                                if (var519 >= 0 && var519 < var557.wid && var55 >= 0 && var55 < var557.hei) {
                                                    var563 = var557.collisions;
                                                    var564 = var557.wid;
                                                    var566 = var519 + var55 * var564;
                                                    var568 = var563[var566];
                                                    if (var568 & 8 != 0) {
                                                        if (var557.hasColl(var519, var55 + 1)) {
                                                            var612 = var519 >= 0 && var519 < var557.wid && var55 - 1 >= 0 && var55 - 1 < var557.hei && var557.collisions[var519 + (var55 - 1) * var557.wid] & 512 != 0;
                                                        } else {
                                                            var612 = true;
                                                        }
                                                    } else {
                                                        var612 = false;
                                                    }
                                                } else {
                                                    var612 = false;
                                                }
                                            } else {
                                                var612 = false;
                                            }
                                        } else {
                                            var612 = true;
                                        }
                                    } else {
                                        var612 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (rod3._level == null) {
                                            var557 = null;
                                        } else {
                                            var557 = rod3._level.map;
                                        }
                                        if (var519 >= 0 && var519 < var557.wid && var55 >= 0 && var55 < var557.hei) {
                                            var563 = var557.collisions;
                                            var564 = var557.wid;
                                            var566 = var519 + var55 * var564;
                                            var568 = var563[var566];
                                            if (var568 & 8 != 0) {
                                                if (var557.hasColl(var519, var55 + 1)) {
                                                    var612 = var519 >= 0 && var519 < var557.wid && var55 - 1 >= 0 && var55 - 1 < var557.hei && var557.collisions[var519 + (var55 - 1) * var557.wid] & 512 != 0;
                                                } else {
                                                    var612 = true;
                                                }
                                            } else {
                                                var612 = false;
                                            }
                                        } else {
                                            var612 = false;
                                        }
                                    } else {
                                        var612 = false;
                                    }
                                }
                                var var622: Bool;
                                if (!var612) {
                                    var var614: LevelMap = (rod3._level == null ? null : rod3._level.map);
                                    var var616: Int;
                                    var616 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var614.wid;
                                    var var619: Int;
                                    var619 = var519 + var55 * var614.wid;
                                    if (var619 >= var614.fastSpots.length) {
                                        var622 = false;
                                    } else {
                                        var fastSpots3: Array<Dynamic>;
                                        fastSpots3 = var614.fastSpots;
                                        var var625: SpotFlags;
                                        var625 = var614.fastSpots[var619];
                                        if (var625 != null && (var616 > 31 ? var625.high : var625.low) & 1 << var616 != 0) { var622 = true; } else { var622 = false; }
                                    }
                                } else {
                                    var622 = true;
                                }
                                if (!var622) {
                                    var402 = false;
                                    break;
                                }
                                var var635: Int;
                                var635 = var401 - var397;
                                var401 = var635;
                                if (var635 < 0) {
                                    var55 += var56;
                                    var401 += var394;
                                }
                            }
                        }
                        var123 = var402;
                    }
                } else {
                    var var639: Int;
                    var639 = var132;
                    var var640: Int;
                    var640 = var145;
                    var var641: Int;
                    var641 = var154;
                    var var642: Int;
                    var642 = var167;
                    var var67: ((Int, Int) -> Bool) = (false ? rod3.isPositionEmptyWithoutOneWay : rod3.isPositionEmpty);
                    if (var67(var132, var145) && var67(var154, var167)) {
                        var var646: Int;
                        var646 = var167 - var145;
                        var var647: Int;
                        var647 = var154 - var132;
                        var var649: Int;
                        var649 = (var646 < 0 ? -var646 : var646);
                        var var651: Int;
                        var651 = (var647 < 0 ? -var647 : var647);
                        var var652: Bool;
                        var652 = var649 > var651;
                        if (var649 > var651) {
                            var639 = var145;
                            var640 = var132;
                            var641 = var167;
                            var642 = var154;
                        }
                        if (var641 < var639) {
                            var var653: Int;
                            var653 = var639;
                            var639 = var641;
                            var641 = var653;
                            var var654: Int;
                            var654 = var640;
                            var640 = var642;
                            var642 = var654;
                        }
                        var var655: Int;
                        var655 = var641 - var639;
                        var var656: Int;
                        var656 = var642 - var640;
                        var var660: Int;
                        var var660T: Int = (var656 < 0 ? -var656 : var656);
                        var660 = Math.floor(var660T);
                        var var664: Int;
                        var664 = Math.floor(var655 / 2.0);
                        var var665: Int;
                        var665 = var640;
                        var var666: Int;
                        var666 = (var640 < var642 ? 1 : -1);
                        var var667: Bool;
                        var667 = true;
                        if (var652) {
                            var var670: Int;
                            var670 = var641 + 1;
                            for (var671 in var639...var670) {
                                var var672: Bool;
                                var672 = var67(var665, var671);
                                if (!var672) {
                                    var667 = false;
                                    break;
                                }
                                var var674: Int;
                                var674 = var664 - var660;
                                var664 = var674;
                                if (var674 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        } else {
                            var var680: Int;
                            var680 = var641 + 1;
                            for (var681 in var639...var680) {
                                var var682: Bool;
                                var682 = var67(var681, var665);
                                if (!var682) {
                                    var667 = false;
                                    break;
                                }
                                var var684: Int;
                                var684 = var664 - var660;
                                var664 = var684;
                                if (var684 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        }
                        var123 = var667;
                    } else {
                        var123 = false;
                    }
                }
            }
            var689 = !var123;
        } else {
            var689 = true;
        }
        if (var689) {
            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, _, __param): __param; }).first) {
                return !(switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, _, __param): __param; }).isBetween(area, (switch (prevPoint) { case __ClosureCtx_20234.Ctx(__param, _, _, _): __param; }));
            }
            var var700: Bool;
            if (area.life > 0 && !area.destroyed) {
                if (area.useRectHitbox) {
                    if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).isCircle) {
                        var var706: Float;
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var706 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var706 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        var var778: Bool;
                        if (var706 >= (area.cx + area.xr) * 24.0 - area.radius - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var743: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var743 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var743 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                            }
                            var778 = var743 < (area.cx + area.xr) * 24.0 + area.radius + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var778 = false;
                        }
                        var var848: Bool;
                        if (var778) {
                            var var782: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var782 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                var length2: Int;
                                length2 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length2 > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var782 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var782 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var848 = var782 >= (area.cy + area.yr) * 24.0 - area.hei * 0.5 - area.hei * 0.5 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var848 = false;
                        }
                        if (var848) {
                            var var852: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var852 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                var length3: Int;
                                length3 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length3 > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var852 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var852 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var700 = var852 < (area.cy + area.yr) * 24.0 - area.hei * 0.5 + area.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var700 = false;
                        }
                    } else {
                        var var923: Float;
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var923 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var923 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        var var984: Bool;
                        if (var923 >= (area.cx + area.xr) * 24.0 - area.radius - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5) {
                            var var955: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var955 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var955 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                            }
                            var984 = var955 < (area.cx + area.xr) * 24.0 + area.radius + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5;
                        } else {
                            var984 = false;
                        }
                        var var1048: Bool;
                        if (var984) {
                            var var988: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var988 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                var length4: Int;
                                length4 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length4 > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var988 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var988 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var1048 = var988 >= (area.cy + area.yr) * 24.0 - area.hei * 0.5 - area.hei * 0.5 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).heiPx * 0.5;
                        } else {
                            var1048 = false;
                        }
                        if (var1048) {
                            var var1052: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1052 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                var length5: Int;
                                length5 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length5 > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1052 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1052 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var700 = var1052 < (area.cy + area.yr) * 24.0 - area.hei * 0.5 + area.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).heiPx * 0.5;
                        } else {
                            var700 = false;
                        }
                    }
                } else {
                    if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).isCircle) {
                        var var1120: Float;
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var1120 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var1120 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        var var1141: Float;
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var1141 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                        } else {
                            var length6: Int;
                            length6 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                            if (length6 > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var1141 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var1141 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            }
                        }
                        var var1189: Float;
                        var1189 = (area.cx + area.xr) * 24.0;
                        var var1199: Float;
                        var1199 = (area.cy + area.yr) * 24.0 - area.hei * 0.5;
                        var700 = (var1120 - var1189) * (var1120 - var1189) + (var1141 - var1199) * (var1141 - var1199) <= ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 + area.radius) * ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 + area.radius);
                    } else {
                        var var1232: Float;
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var1232 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var1232 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        var var1300: Bool;
                        if ((area.cx + area.xr) * 24.0 >= var1232 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5 - area.radius * 0.75) {
                            var var1268: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1268 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var1268 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                            }
                            var1300 = (area.cx + area.xr) * 24.0 < var1268 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5 + area.radius * 0.75;
                        } else {
                            var1300 = false;
                        }
                        var var1367: Bool;
                        if (var1300) {
                            var var1305: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1305 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                var length7: Int;
                                length7 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length7 > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1305 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1305 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var1367 = (area.cy + area.yr) * 24.0 - area.hei * 0.5 >= var1305 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).heiPx * 0.5 - area.radius * 0.75;
                        } else {
                            var1367 = false;
                        }
                        if (var1367) {
                            var var1372: Float;
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1372 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                var length8: Int;
                                length8 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length8 > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1372 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1372 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var700 = (area.cy + area.yr) * 24.0 - area.hei * 0.5 < var1372 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).heiPx * 0.5 + area.radius * 0.75;
                        } else {
                            var700 = false;
                        }
                    }
                }
            } else {
                var700 = false;
            }
            return !var700;
        }
        return false;
    }
}
