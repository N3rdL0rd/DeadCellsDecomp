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
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var22: String;
        if (this.item == null) {
            var16 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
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
            var16 = item3._itemData;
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
        var var6: Float;
        var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
        if (get2 == null) {
            var6 = 0.0;
        } else {
            var6 = get2.frames;
        }
        return { i: Std.int(var6 / this.cd.baseFps), max: null };
    };
        var var159: Bool;
        if (runningPowers.length != 1) {
            var159 = runningPowers.length >= 2 && !(runningPowers[0].first);
        } else {
            var159 = true;
        }
        this.first = var159;
        for (other in runningPowers) {
            if (other != this && other.nextPow == null) {
                other.nextPow = this;
                this.prevPow = other;
                break;
            }
        }
        (cast this.owner : en.Hero).resetCooldownForItem(item);
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var34 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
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
            var34 = item4._itemData;
        }
        super.setDurationS(super.getModifiedDuration(cast(var34.props.duration, Float)));
        var runningPowersLength2: Int = runningPowers.length;
        var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var36 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item5.kind;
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
            var36 = item5._itemData;
        }
        var isLastRod: Bool = runningPowersLength2 >= cast(var36.props.count, Int) && !this.first;
        var rod2: en.Rod = new en.Rod(owner._level, owner.cx, owner.cy, this, isLastRod);
        rod2.init();
        this.rod = rod2;
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_lightning_use.wav", hxd.res.Sound) : hxd.res.Sound);
        var rod3: en.Rod = this.rod;
        var rod4: en.Rod = this.rod;
        lAudio2.playEventAt(loadCache2, (rod3.cx + rod3.xr) * 24.0, (rod4.cy + rod4.yr) * 24.0, null, null, null);
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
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
        var rod5: en.Rod = this.rod;
        var var256: Float = rod5.cx + rod5.xr;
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
        var color: Int = 4871097;
        var x: Float = var256 * 24.0;
        var y: Float = var267;
        var p: HParticle = fx.allocTop(fxLethalFall, x, y + 20.0, (null : { var __alloc: Int; }));
        var var269: Float = 16777215 >>> 16;
        var var274: Float = var269 + ((color >>> 16) - var269) * 1.0;
        p.r = Std.int((var274 > 0.0 ? var274 + 0.5 : (var274 < 0.0 ? var274 - 0.5 : 0.0))) / 255.0;
        var var288: Float = 16777215 >>> 8 & 255;
        var var295: Float = var288 + ((color >>> 8 & 255) - var288) * 1.0;
        p.g = Std.int((var295 > 0.0 ? var295 + 0.5 : (var295 < 0.0 ? var295 - 0.5 : 0.0))) / 255.0;
        var var307: Float = 16777215 & 255;
        var var312: Float = var307 + ((color & 255) - var307) * 1.0;
        p.b = Std.int((var312 > 0.0 ? var312 + 0.5 : (var312 < 0.0 ? var312 - 0.5 : 0.0))) / 255.0;
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(pT.height);
        p.animXr = 0.5;
        p.animYr = 1.0;
        p.playAnimAndKill(fxAtlas, "fxLethalFall", 2.5);
        p.scaleX = p.scaleY = 0.5;
        var n: Int = 5;
        var i: Int = 0;
        while (i < n) {
            i++;
            p = fx.allocTop(fxLineWhite, x + rnd(0.0, 3.0, true), y + rnd(0.0, 15.0), (null : { var __alloc: Int; }));
            var var352: Float = rnd(0.4, 0.6);
            if (var352 < p.a) {
                p.a = var352;
            }
            p.maxAlpha = var352;
            p.alphaFlicker = 0.2;
            var var357: Float = 16777215 >>> 16;
            var var362: Float = ((color >>> 16) - var357) * 1.0;
            var var363: Float = var357 + var362;
            p.r = Std.int((var357 + var362 > 0.0 ? var363 + 0.5 : (var363 < 0.0 ? var363 - 0.5 : 0.0))) / 255.0;
            var var378: Float = 16777215 >>> 8 & 255;
            var var386: Float = var378 + ((color >>> 8 & 255) - var378) * 1.0;
            p.g = Std.int((var386 > 0.0 ? var386 + 0.5 : (var386 < 0.0 ? var386 - 0.5 : 0.0))) / 255.0;
            var var399: Float = 16777215 & 255;
            var var404: Float = ((color & 255) - var399) * 1.0;
            var var405: Float = var399 + var404;
            p.b = Std.int((var399 + var404 > 0.0 ? var405 + 0.5 : (var405 < 0.0 ? var405 - 0.5 : 0.0))) / 255.0;
            var pT2: h2d.Tile = p.t;
            var width2: Int = pT2.width;
            pT2.dx = -Std.int(0.25 * pT2.width);
            var height2: Int = pT2.height;
            pT2.dy = -Std.int(0.5 * pT2.height);
            p.animXr = 0.25;
            p.animYr = 0.5;
            p.rotation = -1.57;
            var var433: Float = rnd(5.0, 10.0);
            var pT3: h2d.Tile = p.t;
            p.scaleX = var433 / p.t.width;
            p.scaleY = rnd(0.2, 0.5);
            p.scaleMul = 0.95;
            p.dy = -rnd(2.0, 4.0);
            p.frictX = p.frictY = 0.8;
            p.set_lifeS(rnd(0.05, 0.1));
        }
        n = 10;
        i = 0;
        while (i < n) {
            i++;
            p = fx.allocTop(fxLineWhite, x + rnd(0.0, 2.0, true), y - rnd(1.0, 4.0), (null : { var __alloc: Int; }));
            var var470: Float = 16777215 >>> 16;
            var var475: Float = ((color >>> 16) - var470) * 1.0;
            var var476: Float = var470 + var475;
            p.r = Std.int((var470 + var475 > 0.0 ? var476 + 0.5 : (var476 < 0.0 ? var476 - 0.5 : 0.0))) / 255.0;
            var var491: Float = 16777215 >>> 8 & 255;
            var var499: Float = var491 + ((color >>> 8 & 255) - var491) * 1.0;
            p.g = Std.int((var499 > 0.0 ? var499 + 0.5 : (var499 < 0.0 ? var499 - 0.5 : 0.0))) / 255.0;
            var var512: Float = 16777215 & 255;
            var var517: Float = ((color & 255) - var512) * 1.0;
            var var518: Float = var512 + var517;
            p.b = Std.int((var512 + var517 > 0.0 ? var518 + 0.5 : (var518 < 0.0 ? var518 - 0.5 : 0.0))) / 255.0;
            var var531: Float = rnd(2.0, 5.0);
            var pY: Float = p.y;
            var var533: Float = y - p.y;
            var pX: Float = p.x;
            var var536: Float = Math.atan2(var533, x - p.x);
            var var537: Float = Math.cos(var536);
            p.dx = -var537 * var531;
            var var540: Float = Math.sin(var536);
            p.dy = -var540 * var531;
            var pDx: Float = p.dx;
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
            var var571: Float = Math.ffloor(0.2 * owner.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd.fastCheck.get(482344960);
            if (get3 != null && var571 < get3.frames && false) {
            } else {
                if (var571 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var571;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(482344960, var571);
                        ownerCd.fastCheck.set(482344960, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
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
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
            var15 = item3._itemData;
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
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
            var13 = item3._itemData;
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
        var var20: String;
        if (!this.first && this.prevPow != null) {
            var prevPowRod: en.Rod = this.prevPow.rod;
            var prevPowRod2: en.Rod = this.prevPow.rod;
            var23 = new tool.FPoint((prevPowRod.cx + prevPowRod.xr) * 24.0, (prevPowRod2.cy + prevPowRod2.yr) * 24.0);
            prevPoint = var23;
        } else {
            var rod13: en.Rod = this.rod;
            var var167: Float = rod13.cx + rod13.xr;
            var rod2: en.Rod = this.rod;
            var var177: Float = (rod2.cy + rod2.yr) * 24.0 - rod2.hei * 0.5;
            var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var14 = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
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
                var14 = item3._itemData;
            }
            var23 = new tool.FPoint(var167 * 24.0, var177 - cast(var14.props.height, Float) * 24.0);
            prevPoint = var23;
        }
        var area: tool.Area;
        if (this.first) {
            area = null;
        } else {
            area = this.getAreaBetween(this.prevPow.rod, this.rod);
        }
        var owner2: Entity = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        var var216: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var216 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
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
            var216 = item4._itemData;
        }
        var range: Null<Float> = var216.props.range;
        th.filterUntargetables();
        th.filterOutIf((e) -> e.cd.fastCheck.exists(-1952448512 | (this.item.permanentId & 2097151)));
        th.filterOutIf((__lam0: Entity) -> __anon_33986(__ClosureCtx_20234.Ctx(var23, area, range, this), __lam0));
        var var35: Array<Entity> = ([] : Array<Entity>);
        for (var42 in th.currents) {
            if (!var42.out) {
                var35.push(var42.e);
            }
        }
        var targets: Array<Entity> = var35;
        var atk: tool.atk.AttackData;
        var dotDmg: Float;
        for (e in targets) {
            var owner3: Entity;
            owner3 = this.owner;
            var item5: tool.InventItem;
            item5 = this.item;
            var var44: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var44 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                if (item6._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem3 = Data.item;
                    var kind4: tool.InventItemKind;
                    kind4 = item6.kind;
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
                    var byId2: haxe.ds.StringMap<Dynamic>;
                    byId2 = dataItem3.byId;
                    item6._itemData = dataItem3.byId.get(var20);
                }
                var44 = item6._itemData;
            }
            var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
            props2 = var44.props;
            var propsPower: Dynamic;
            propsPower = var44.props.power;
            var var279: Float;
            if (propsPower == null) {
                var279 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(propsPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var279 = cast(propsPower, Float);
                    case TBool:
                        var279 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var52):
                        if (var52 != hl.types.ArrayBase) {
                            if (var52 != String) {
                                var279 = 0.0;
                            } else {
                                var var385: String;
                                if (propsPower == null) {
                                    var385 = null;
                                } else {
                                    var385 = Std.string(propsPower);
                                }
                                var20 = var385.substr(1, 999);
                                var279 = cast(Std.parseInt("0x" + var20), Int);
                            }
                        } else {
                            var var55: Array<Float>;
                            var55 = propsPower;
                            if (var55.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var var295: Float;
                                    var295 = var55[0];
                                    var var302: Float;
                                    var var12: Float;
                                    if (null == null) {
                                        var302 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var12 = null.seed;
                                        var12 = null.seed * 16807.0;
                                        var12 %= 2147483647.0;
                                        null.seed = var12;
                                        var302 = 0.9 + ((Std.int(var12) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var12 = var295 * var302;
                                    var typeof3: Type.ValueType;
                                    typeof3 = Type.typeof(var55[0]);
                                    var var59: Type.ValueType;
                                    var59 = Type.ValueType.TInt;
                                    var var328: Float;
                                    if (typeof3 == var59) {
                                        var328 = Std.int((var12 > 0.0 ? var12 + 0.5 : (var12 < 0.0 ? var12 - 0.5 : 0.0)));
                                    } else {
                                        var328 = var12;
                                    }
                                    var279 = var328;
                                } else {
                                    var279 = var55[0];
                                }
                            } else {
                                if (false) {
                                    var279 = (var55[0] + var55[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var var346: Float;
                                        var346 = var55[0];
                                        var279 = var346 + Math.random() * (var55[1] - var346);
                                    } else {
                                        var var361: Float;
                                        var361 = var55[0];
                                        var var367: Float;
                                        var367 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var367;
                                        var279 = var361 + ((Std.int(var367) & 1073741823) : Int) % 10007 / 10007.0 * (var55[1] - var361);
                                    }
                                }
                            }
                        }
                    default:
                        var279 = 0.0;
                }
            }
            atk = tool.atk.AttackUtils.createFromHeroItem(owner3, item5, var279);
            atk.addTag(14);
            var var63: DamageType;
            var63 = DamageType.Electricity;
            atk.dmgType = var63;
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                var owner4: Entity;
                owner4 = this.owner;
                var owner5: en.Hero;
                owner5 = (cast this.owner : en.Hero);
                var item7: tool.InventItem;
                item7 = this.item;
                var var65: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var65 = null;
                } else {
                    var item8: tool.InventItem;
                    item8 = this.item;
                    if (item8._itemData == null) {
                        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem4 = Data.item;
                        var kind5: tool.InventItemKind;
                        kind5 = item8.kind;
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
                        var byId3: haxe.ds.StringMap<Dynamic>;
                        byId3 = dataItem4.byId;
                        item8._itemData = dataItem4.byId.get(var20);
                    }
                    var65 = item8._itemData;
                }
                var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                props3 = var65.props;
                dotDmg = owner5.getDoTValue(item7, var65.props.dps, e, null);
                var var422: Float;
                var422 = cast 3;
                e.setAffectS(91, var422, dotDmg, null);
                if (Std.is(e, en.Mob) && e.cd.fastCheck.exists(10485760)) {
                    Achievements.setAchievement(EAchievement.FEAT_LIGHTNING_WATER_KILL);
                }
            }
        }
        var var437: Bool;
        if (this.owner._level != null) {
            var var76: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var437 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var437 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var76 != null) {
                        var437 = infosFlagsProps.gameplayFlags & 1 << cast(var76, Int) != 0;
                    } else {
                        if (null != null) {
                            var437 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var437 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var437 = false;
        }
        if (var437) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var rod14: en.Rod;
                rod14 = this.rod;
                var var471: Float;
                if (entity == null) {
                    var471 = 99999.0;
                } else {
                    var var473: Float;
                    if (entity == null) {
                        var473 = 99999.0;
                    } else {
                        var cx2: Int;
                        cx2 = rod14.cx;
                        var cx3: Float;
                        cx3 = rod14.cx;
                        var xr2: Float;
                        xr2 = rod14.xr;
                        var var478: Float;
                        var478 = cx3 + rod14.xr;
                        var entityCx: Int;
                        entityCx = entity.cx;
                        var entityCx2: Float;
                        entityCx2 = entity.cx;
                        var entityXr: Float;
                        entityXr = entity.xr;
                        var var483: Float;
                        var483 = var478 - (entityCx2 + entity.xr);
                        var cy2: Int;
                        cy2 = rod14.cy;
                        var cy3: Float;
                        cy3 = rod14.cy;
                        var yr2: Float;
                        yr2 = rod14.yr;
                        var var487: Float;
                        var487 = cy3 + rod14.yr;
                        var hei2: Float;
                        hei2 = rod14.hei;
                        var var489: Float;
                        var489 = var487 - 0.020833333333333332 * rod14.hei;
                        var entityCy: Int;
                        entityCy = entity.cy;
                        var entityCy2: Float;
                        entityCy2 = entity.cy;
                        var entityYr: Float;
                        entityYr = entity.yr;
                        var var493: Float;
                        var493 = entityCy2 + entity.yr;
                        var entityHei: Float;
                        entityHei = entity.hei;
                        var var495: Float;
                        var495 = var493 - 0.020833333333333332 * entity.hei;
                        var473 = var483 * var483 + (var489 - var495) * (var489 - var495);
                    }
                    var471 = Math.sqrt(var473);
                }
                var var539: Bool;
                if (cast(range, Float) >= var471) {
                    var rod15: en.Rod;
                    rod15 = this.rod;
                    var is2: Bool;
                    is2 = Std.is(entity, en.inter.Door);
                    var var88: Bool;
                    if (!is2 && !Std.is(entity, en.active.EtheralDoorSocle)) {
                        var88 = false;
                    } else {
                        var var509: LevelMap;
                        if (rod15._level == null) {
                            var509 = null;
                        } else {
                            var509 = rod15._level.map;
                        }
                        var entityCx3: Int;
                        entityCx3 = entity.cx;
                        var entityCy3: Int;
                        entityCy3 = entity.cy;
                        if (entityCx3 >= 0 && entityCx3 < var509.wid && entityCy3 >= 0 && entityCy3 < var509.hei) {
                            var wid2: Int;
                            wid2 = var509.wid;
                            var88 = var509.collisions[entityCx3 + entityCy3 * var509.wid] & 1 != 0;
                        } else {
                            var88 = true;
                        }
                    }
                    if (var88) {
                        var entityCx4: Int;
                        entityCx4 = entity.cx;
                        var var527: Int;
                        var527 = (entity.cx : Int) - 1;
                        var entityCy4: Int;
                        entityCy4 = entity.cy;
                        var539 = rod15.sightCheckCase(var527, entity.cy, false, null) || rod15.sightCheckCase(entity.cx + 1, entity.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = rod15.cx;
                        var cx5: Float;
                        cx5 = rod15.cx;
                        var xr3: Float;
                        xr3 = rod15.xr;
                        var var548: Int;
                        var548 = Std.int((cx5 + rod15.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = rod15.cy;
                        var cy5: Float;
                        cy5 = rod15.cy;
                        var yr3: Float;
                        yr3 = rod15.yr;
                        var var554: Float;
                        var554 = (cy5 + rod15.yr) * 24.0;
                        var hei3: Float;
                        hei3 = rod15.hei;
                        var var561: Int;
                        var561 = Std.int((var554 - rod15.hei * 0.5) / 24.0);
                        var entityCx5: Int;
                        entityCx5 = entity.cx;
                        var entityCx6: Float;
                        entityCx6 = entity.cx;
                        var entityXr2: Float;
                        entityXr2 = entity.xr;
                        var var570: Int;
                        var570 = Std.int((entityCx6 + entity.xr) * 24.0 / 24.0);
                        var entityCy5: Int;
                        entityCy5 = entity.cy;
                        var entityCy6: Float;
                        entityCy6 = entity.cy;
                        var entityYr2: Float;
                        entityYr2 = entity.yr;
                        var var576: Float;
                        var576 = (entityCy6 + entity.yr) * 24.0;
                        var entityHei2: Float;
                        entityHei2 = entity.hei;
                        var var583: Int;
                        var583 = Std.int((var576 - entity.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var584: Int;
                            var584 = var548;
                            var var95: Int;
                            var95 = var561;
                            var var96: Int;
                            var96 = var570;
                            var var97: Int;
                            var97 = var583;
                            var var586: LevelMap;
                            if (rod15._level == null) {
                                var586 = null;
                            } else {
                                var586 = rod15._level.map;
                            }
                            var var91: LevelMap;
                            var var624: Array<Int>;
                            var var625: Int;
                            var var627: Int;
                            var var629: Int;
                            var var103: Bool;
                            if (var548 >= 0 && var548 < var586.wid && var561 >= 0 && var561 < var586.hei) {
                                var var605: Bool;
                                if (var548 >= 0 && var548 < var586.wid && var561 >= 0 && var561 < var586.hei) {
                                    var wid3: Int;
                                    wid3 = var586.wid;
                                    var605 = var586.collisions[var548 + var561 * var586.wid] & 1 != 0;
                                } else {
                                    var605 = true;
                                }
                                if (var605) {
                                    var wid5: Int;
                                    wid5 = var586.wid;
                                    if (var586.collisions[var548 + var561 * var586.wid] & 4 == 0) {
                                        if (false) {
                                            if (rod15._level == null) {
                                                var91 = null;
                                            } else {
                                                var91 = rod15._level.map;
                                            }
                                            if (var548 >= 0 && var548 < var91.wid && var561 >= 0 && var561 < var91.hei) {
                                                var624 = var91.collisions;
                                                var625 = var91.wid;
                                                var627 = var548 + var561 * var625;
                                                var629 = var624[var627];
                                                if (var629 & 8 != 0) {
                                                    if (var548 < 0 || var548 >= var91.wid || var561 + 1 < 0 || var561 + 1 >= var91.hei || var91.collisions[var548 + (var561 + 1) * var91.wid] & 1 != 0) {
                                                        var103 = var548 >= 0 && var548 < var91.wid && var561 - 1 >= 0 && var561 - 1 < var91.hei && var91.collisions[var548 + (var561 - 1) * var91.wid] & 512 != 0;
                                                    } else {
                                                        var103 = true;
                                                    }
                                                } else {
                                                    var103 = false;
                                                }
                                            } else {
                                                var103 = false;
                                            }
                                        } else {
                                            var103 = false;
                                        }
                                    } else {
                                        var103 = true;
                                    }
                                } else {
                                    var103 = true;
                                }
                            } else {
                                if (false) {
                                    if (rod15._level == null) {
                                        var91 = null;
                                    } else {
                                        var91 = rod15._level.map;
                                    }
                                    if (var548 >= 0 && var548 < var91.wid && var561 >= 0 && var561 < var91.hei) {
                                        var624 = var91.collisions;
                                        var625 = var91.wid;
                                        var627 = var548 + var561 * var625;
                                        var629 = var624[var627];
                                        if (var629 & 8 != 0) {
                                            if (var548 < 0 || var548 >= var91.wid || var561 + 1 < 0 || var561 + 1 >= var91.hei || var91.collisions[var548 + (var561 + 1) * var91.wid] & 1 != 0) {
                                                var103 = var548 >= 0 && var548 < var91.wid && var561 - 1 >= 0 && var561 - 1 < var91.hei && var91.collisions[var548 + (var561 - 1) * var91.wid] & 512 != 0;
                                            } else {
                                                var103 = true;
                                            }
                                        } else {
                                            var103 = false;
                                        }
                                    } else {
                                        var103 = false;
                                    }
                                } else {
                                    var103 = false;
                                }
                            }
                            var var105: Bool;
                            if (!var103) {
                                var var672: LevelMap;
                                if (rod15._level == null) {
                                    var672 = null;
                                } else {
                                    var672 = rod15._level.map;
                                }
                                var var674: Int;
                                var674 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var672.wid;
                                var var677: Int;
                                var677 = var548 + var561 * var672.wid;
                                if (var677 >= var672.fastSpots.length) {
                                    var105 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var672.fastSpots;
                                    var var106: SpotFlags;
                                    var106 = var672.fastSpots[var677];
                                    if (var106 != null) {
                                        var var684: Int;
                                        if (var674 > 31) {
                                            var684 = var106.high;
                                        } else {
                                            var684 = var106.low;
                                        }
                                        var105 = var684 & 1 << var674 != 0;
                                    } else {
                                        var105 = false;
                                    }
                                }
                            } else {
                                var105 = true;
                            }
                            var var800: Bool;
                            if (var105) {
                                var var690: LevelMap;
                                if (rod15._level == null) {
                                    var690 = null;
                                } else {
                                    var690 = rod15._level.map;
                                }
                                var var101: LevelMap;
                                var var731: Array<Int>;
                                var var732: Int;
                                var var734: Int;
                                var var736: Int;
                                var var107: Bool;
                                if (var570 >= 0 && var570 < var690.wid && var583 >= 0 && var583 < var690.hei) {
                                    var var712: Bool;
                                    if (var570 >= 0 && var570 < var690.wid && var583 >= 0 && var583 < var690.hei) {
                                        var wid7: Int;
                                        wid7 = var690.wid;
                                        var712 = var690.collisions[var570 + var583 * var690.wid] & 1 != 0;
                                    } else {
                                        var712 = true;
                                    }
                                    if (var712) {
                                        var wid8: Int;
                                        wid8 = var690.wid;
                                        if (var690.collisions[var570 + var583 * var690.wid] & 4 == 0) {
                                            if (false) {
                                                if (rod15._level == null) {
                                                    var101 = null;
                                                } else {
                                                    var101 = rod15._level.map;
                                                }
                                                if (var570 >= 0 && var570 < var101.wid && var583 >= 0 && var583 < var101.hei) {
                                                    var731 = var101.collisions;
                                                    var732 = var101.wid;
                                                    var734 = var570 + var583 * var732;
                                                    var736 = var731[var734];
                                                    if (var736 & 8 != 0) {
                                                        if (var570 < 0 || var570 >= var101.wid || var583 + 1 < 0 || var583 + 1 >= var101.hei || var101.collisions[var570 + (var583 + 1) * var101.wid] & 1 != 0) {
                                                            var107 = var570 >= 0 && var570 < var101.wid && var583 - 1 >= 0 && var583 - 1 < var101.hei && var101.collisions[var570 + (var583 - 1) * var101.wid] & 512 != 0;
                                                        } else {
                                                            var107 = true;
                                                        }
                                                    } else {
                                                        var107 = false;
                                                    }
                                                } else {
                                                    var107 = false;
                                                }
                                            } else {
                                                var107 = false;
                                            }
                                        } else {
                                            var107 = true;
                                        }
                                    } else {
                                        var107 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (rod15._level == null) {
                                            var101 = null;
                                        } else {
                                            var101 = rod15._level.map;
                                        }
                                        if (var570 >= 0 && var570 < var101.wid && var583 >= 0 && var583 < var101.hei) {
                                            var731 = var101.collisions;
                                            var732 = var101.wid;
                                            var734 = var570 + var583 * var732;
                                            var736 = var731[var734];
                                            if (var736 & 8 != 0) {
                                                if (var570 < 0 || var570 >= var101.wid || var583 + 1 < 0 || var583 + 1 >= var101.hei || var101.collisions[var570 + (var583 + 1) * var101.wid] & 1 != 0) {
                                                    var107 = var570 >= 0 && var570 < var101.wid && var583 - 1 >= 0 && var583 - 1 < var101.hei && var101.collisions[var570 + (var583 - 1) * var101.wid] & 512 != 0;
                                                } else {
                                                    var107 = true;
                                                }
                                            } else {
                                                var107 = false;
                                            }
                                        } else {
                                            var107 = false;
                                        }
                                    } else {
                                        var107 = false;
                                    }
                                }
                                var var108: Bool;
                                if (!var107) {
                                    var var781: LevelMap;
                                    if (rod15._level == null) {
                                        var781 = null;
                                    } else {
                                        var781 = rod15._level.map;
                                    }
                                    var var783: Int;
                                    var783 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var781.wid;
                                    var var786: Int;
                                    var786 = var570 + var583 * var781.wid;
                                    if (var786 >= var781.fastSpots.length) {
                                        var108 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var781.fastSpots;
                                        var var791: SpotFlags;
                                        var791 = var781.fastSpots[var786];
                                        if (var791 != null) {
                                            var var795: Int;
                                            if (var783 > 31) {
                                                var795 = var791.high;
                                            } else {
                                                var795 = var791.low;
                                            }
                                            var108 = var795 & 1 << var783 != 0;
                                        } else {
                                            var108 = false;
                                        }
                                    }
                                } else {
                                    var108 = true;
                                }
                                var800 = !var108;
                            } else {
                                var800 = true;
                            }
                            if (var800) {
                                var539 = false;
                            } else {
                                var var803: Int;
                                var803 = var583 - var561;
                                var var804: Int;
                                var804 = var570 - var548;
                                var var806: Int;
                                var806 = (var803 < 0 ? -var803 : var803);
                                var var808: Int;
                                var808 = (var804 < 0 ? -var804 : var804);
                                var var809: Bool;
                                var809 = var806 > var808;
                                if (var806 > var808) {
                                    var584 = var561;
                                    var95 = var548;
                                    var96 = var583;
                                    var97 = var570;
                                }
                                if (var96 < var584) {
                                    var var810: Int;
                                    var810 = var584;
                                    var584 = var96;
                                    var96 = var810;
                                    var var811: Int;
                                    var811 = var95;
                                    var95 = var97;
                                    var97 = var811;
                                }
                                var var812: Int;
                                var812 = var96 - var584;
                                var var813: Int;
                                var813 = var97 - var95;
                                var var815: Int;
                                var815 = Math.floor((var97 - var95 < 0 ? -var813 : var813));
                                var var819: Int;
                                var819 = Math.floor(var812 / 2.0);
                                var var112: Int;
                                var112 = var95;
                                var var113: Int;
                                var113 = (var95 < var97 ? 1 : -1);
                                var var820: Bool;
                                var820 = true;
                                if (var809) {
                                    var var115: Int;
                                    var115 = var96 + 1;
                                    for (var821 in var584...var115) {
                                        var var823: LevelMap;
                                        if (rod15._level == null) {
                                            var823 = null;
                                        } else {
                                            var823 = rod15._level.map;
                                        }
                                        var var856: LevelMap;
                                        var var862: Array<Int>;
                                        var var863: Int;
                                        var var865: Int;
                                        var var867: Int;
                                        var var121: Bool;
                                        if (var112 >= 0 && var112 < var823.wid && var821 >= 0 && var821 < var823.hei) {
                                            var var842: Bool;
                                            if (var112 >= 0 && var112 < var823.wid && var821 >= 0 && var821 < var823.hei) {
                                                var wid4: Int;
                                                wid4 = var823.wid;
                                                var842 = var823.collisions[var112 + var821 * var823.wid] & 1 != 0;
                                            } else {
                                                var842 = true;
                                            }
                                            if (var842) {
                                                var wid10: Int;
                                                wid10 = var823.wid;
                                                if (var823.collisions[var112 + var821 * var823.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (rod15._level == null) {
                                                            var856 = null;
                                                        } else {
                                                            var856 = rod15._level.map;
                                                        }
                                                        if (var112 >= 0 && var112 < var856.wid && var821 >= 0 && var821 < var856.hei) {
                                                            var862 = var856.collisions;
                                                            var863 = var856.wid;
                                                            var865 = var112 + var821 * var863;
                                                            var867 = var862[var865];
                                                            if (var867 & 8 != 0) {
                                                                if (var112 < 0 || var112 >= var856.wid || var821 + 1 < 0 || var821 + 1 >= var856.hei || var856.collisions[var112 + (var821 + 1) * var856.wid] & 1 != 0) {
                                                                    var121 = var112 >= 0 && var112 < var856.wid && var821 - 1 >= 0 && var821 - 1 < var856.hei && var856.collisions[var112 + (var821 - 1) * var856.wid] & 512 != 0;
                                                                } else {
                                                                    var121 = true;
                                                                }
                                                            } else {
                                                                var121 = false;
                                                            }
                                                        } else {
                                                            var121 = false;
                                                        }
                                                    } else {
                                                        var121 = false;
                                                    }
                                                } else {
                                                    var121 = true;
                                                }
                                            } else {
                                                var121 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (rod15._level == null) {
                                                    var856 = null;
                                                } else {
                                                    var856 = rod15._level.map;
                                                }
                                                if (var112 >= 0 && var112 < var856.wid && var821 >= 0 && var821 < var856.hei) {
                                                    var862 = var856.collisions;
                                                    var863 = var856.wid;
                                                    var865 = var112 + var821 * var863;
                                                    var867 = var862[var865];
                                                    if (var867 & 8 != 0) {
                                                        if (var112 < 0 || var112 >= var856.wid || var821 + 1 < 0 || var821 + 1 >= var856.hei || var856.collisions[var112 + (var821 + 1) * var856.wid] & 1 != 0) {
                                                            var121 = var112 >= 0 && var112 < var856.wid && var821 - 1 >= 0 && var821 - 1 < var856.hei && var856.collisions[var112 + (var821 - 1) * var856.wid] & 512 != 0;
                                                        } else {
                                                            var121 = true;
                                                        }
                                                    } else {
                                                        var121 = false;
                                                    }
                                                } else {
                                                    var121 = false;
                                                }
                                            } else {
                                                var121 = false;
                                            }
                                        }
                                        var var123: Bool;
                                        if (!var121) {
                                            var var910: LevelMap;
                                            if (rod15._level == null) {
                                                var910 = null;
                                            } else {
                                                var910 = rod15._level.map;
                                            }
                                            var var912: Int;
                                            var912 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var910.wid;
                                            var var915: Int;
                                            var915 = var112 + var821 * var910.wid;
                                            if (var915 >= var910.fastSpots.length) {
                                                var123 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var910.fastSpots;
                                                var var920: SpotFlags;
                                                var920 = var910.fastSpots[var915];
                                                if (var920 != null) {
                                                    var var924: Int;
                                                    if (var912 > 31) {
                                                        var924 = var920.high;
                                                    } else {
                                                        var924 = var920.low;
                                                    }
                                                    var123 = var924 & 1 << var912 != 0;
                                                } else {
                                                    var123 = false;
                                                }
                                            }
                                        } else {
                                            var123 = true;
                                        }
                                        if (!var123) {
                                            var820 = false;
                                            break;
                                        }
                                        var var930: Int;
                                        var930 = var819 - var815;
                                        var819 = var930;
                                        if (var930 < 0) {
                                            var112 += var113;
                                            var819 += var812;
                                        }
                                    }
                                } else {
                                    var var936: Int;
                                    var936 = var96 + 1;
                                    for (var937 in var584...var936) {
                                        var var939: LevelMap;
                                        if (rod15._level == null) {
                                            var939 = null;
                                        } else {
                                            var939 = rod15._level.map;
                                        }
                                        var var975: LevelMap;
                                        var var981: Array<Int>;
                                        var var982: Int;
                                        var var984: Int;
                                        var var986: Int;
                                        var var1030: Bool;
                                        if (var937 >= 0 && var937 < var939.wid && var112 >= 0 && var112 < var939.hei) {
                                            var var961: Bool;
                                            if (var937 >= 0 && var937 < var939.wid && var112 >= 0 && var112 < var939.hei) {
                                                var wid12: Int;
                                                wid12 = var939.wid;
                                                var961 = var939.collisions[var937 + var112 * var939.wid] & 1 != 0;
                                            } else {
                                                var961 = true;
                                            }
                                            if (var961) {
                                                var wid13: Int;
                                                wid13 = var939.wid;
                                                if (var939.collisions[var937 + var112 * var939.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (rod15._level == null) {
                                                            var975 = null;
                                                        } else {
                                                            var975 = rod15._level.map;
                                                        }
                                                        if (var937 >= 0 && var937 < var975.wid && var112 >= 0 && var112 < var975.hei) {
                                                            var981 = var975.collisions;
                                                            var982 = var975.wid;
                                                            var984 = var937 + var112 * var982;
                                                            var986 = var981[var984];
                                                            if (var986 & 8 != 0) {
                                                                if (var937 < 0 || var937 >= var975.wid || var112 + 1 < 0 || var112 + 1 >= var975.hei || var975.collisions[var937 + (var112 + 1) * var975.wid] & 1 != 0) {
                                                                    var1030 = var937 >= 0 && var937 < var975.wid && var112 - 1 >= 0 && var112 - 1 < var975.hei && var975.collisions[var937 + (var112 - 1) * var975.wid] & 512 != 0;
                                                                } else {
                                                                    var1030 = true;
                                                                }
                                                            } else {
                                                                var1030 = false;
                                                            }
                                                        } else {
                                                            var1030 = false;
                                                        }
                                                    } else {
                                                        var1030 = false;
                                                    }
                                                } else {
                                                    var1030 = true;
                                                }
                                            } else {
                                                var1030 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (rod15._level == null) {
                                                    var975 = null;
                                                } else {
                                                    var975 = rod15._level.map;
                                                }
                                                if (var937 >= 0 && var937 < var975.wid && var112 >= 0 && var112 < var975.hei) {
                                                    var981 = var975.collisions;
                                                    var982 = var975.wid;
                                                    var984 = var937 + var112 * var982;
                                                    var986 = var981[var984];
                                                    if (var986 & 8 != 0) {
                                                        if (var937 < 0 || var937 >= var975.wid || var112 + 1 < 0 || var112 + 1 >= var975.hei || var975.collisions[var937 + (var112 + 1) * var975.wid] & 1 != 0) {
                                                            var1030 = var937 >= 0 && var937 < var975.wid && var112 - 1 >= 0 && var112 - 1 < var975.hei && var975.collisions[var937 + (var112 - 1) * var975.wid] & 512 != 0;
                                                        } else {
                                                            var1030 = true;
                                                        }
                                                    } else {
                                                        var1030 = false;
                                                    }
                                                } else {
                                                    var1030 = false;
                                                }
                                            } else {
                                                var1030 = false;
                                            }
                                        }
                                        var var1040: Bool;
                                        if (!var1030) {
                                            var var1032: LevelMap;
                                            if (rod15._level == null) {
                                                var1032 = null;
                                            } else {
                                                var1032 = rod15._level.map;
                                            }
                                            var var1034: Int;
                                            var1034 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var1032.wid;
                                            var var1037: Int;
                                            var1037 = var937 + var112 * var1032.wid;
                                            if (var1037 >= var1032.fastSpots.length) {
                                                var1040 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1032.fastSpots;
                                                var var1043: SpotFlags;
                                                var1043 = var1032.fastSpots[var1037];
                                                if (var1043 != null) {
                                                    var var1047: Int;
                                                    if (var1034 > 31) {
                                                        var1047 = var1043.high;
                                                    } else {
                                                        var1047 = var1043.low;
                                                    }
                                                    var1040 = var1047 & 1 << var1034 != 0;
                                                } else {
                                                    var1040 = false;
                                                }
                                            }
                                        } else {
                                            var1040 = true;
                                        }
                                        if (!var1040) {
                                            var820 = false;
                                            break;
                                        }
                                        var var1053: Int;
                                        var1053 = var819 - var815;
                                        var819 = var1053;
                                        if (var1053 < 0) {
                                            var112 += var113;
                                            var819 += var812;
                                        }
                                    }
                                }
                                var539 = var820;
                            }
                        } else {
                            var var1057: Int;
                            var1057 = var548;
                            var var1058: Int;
                            var1058 = var561;
                            var var1059: Int;
                            var1059 = var570;
                            var var1060: Int;
                            var1060 = var583;
                            var var124: ((Int, Int) -> Bool);
                            if (false) {
                                var124 = rod15.isPositionEmptyWithoutOneWay;
                            } else {
                                var124 = rod15.isPositionEmpty;
                            }
                            if (var124(var548, var561) && var124(var570, var583)) {
                                var var1064: Int;
                                var1064 = var583 - var561;
                                var var1065: Int;
                                var1065 = var570 - var548;
                                var var1067: Int;
                                var1067 = (var1064 < 0 ? -var1064 : var1064);
                                var var1069: Int;
                                var1069 = (var1065 < 0 ? -var1065 : var1065);
                                var var1070: Bool;
                                var1070 = var1067 > var1069;
                                if (var1067 > var1069) {
                                    var1057 = var561;
                                    var1058 = var548;
                                    var1059 = var583;
                                    var1060 = var570;
                                }
                                if (var1059 < var1057) {
                                    var var1071: Int;
                                    var1071 = var1057;
                                    var1057 = var1059;
                                    var1059 = var1071;
                                    var var1072: Int;
                                    var1072 = var1058;
                                    var1058 = var1060;
                                    var1060 = var1072;
                                }
                                var var1073: Int;
                                var1073 = var1059 - var1057;
                                var var1074: Int;
                                var1074 = var1060 - var1058;
                                var var1078: Int;
                                var1078 = Math.floor((var1060 - var1058 < 0 ? -var1074 : var1074));
                                var var1082: Int;
                                var1082 = Math.floor(var1073 / 2.0);
                                var var1083: Int;
                                var1083 = var1058;
                                var var1084: Int;
                                var1084 = (var1058 < var1060 ? 1 : -1);
                                var var1085: Bool;
                                var1085 = true;
                                if (var1070) {
                                    var var1088: Int;
                                    var1088 = var1059 + 1;
                                    for (var1089 in var1057...var1088) {
                                        var var1090: Bool;
                                        var1090 = var124(var1083, var1089);
                                        if (!var1090) {
                                            var1085 = false;
                                            break;
                                        }
                                        var var1092: Int;
                                        var1092 = var1082 - var1078;
                                        var1082 = var1092;
                                        if (var1092 < 0) {
                                            var1083 += var1084;
                                            var1082 += var1073;
                                        }
                                    }
                                } else {
                                    var var1098: Int;
                                    var1098 = var1059 + 1;
                                    for (var1099 in var1057...var1098) {
                                        var var1100: Bool;
                                        var1100 = var124(var1099, var1083);
                                        if (!var1100) {
                                            var1085 = false;
                                            break;
                                        }
                                        var var1102: Int;
                                        var1102 = var1082 - var1078;
                                        var1082 = var1102;
                                        if (var1102 < 0) {
                                            var1083 += var1084;
                                            var1082 += var1073;
                                        }
                                    }
                                }
                                var539 = var1085;
                            } else {
                                var539 = false;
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
                        if (entity.life > 0 && !entity.destroyed) {
                            if (entity.useRectHitbox) {
                                if (area.isCircle) {
                                    var var1117: Float;
                                    if (area.relativeTo == null) {
                                        var1117 = area.x;
                                    } else {
                                        var areaRelativeTo: Entity;
                                        areaRelativeTo = area.relativeTo;
                                        var cx6: Int;
                                        cx6 = areaRelativeTo.cx;
                                        var cx7: Float;
                                        cx7 = areaRelativeTo.cx;
                                        var xr4: Float;
                                        xr4 = areaRelativeTo.xr;
                                        var var1124: Float;
                                        var1124 = (cx7 + areaRelativeTo.xr) * 24.0;
                                        var areaRelativeTo2: Entity;
                                        areaRelativeTo2 = area.relativeTo;
                                        var1117 = var1124 + area.x * area.relativeTo.dir;
                                    }
                                    var entityCx7: Int;
                                    entityCx7 = entity.cx;
                                    var entityCx8: Float;
                                    entityCx8 = entity.cx;
                                    var entityXr3: Float;
                                    entityXr3 = entity.xr;
                                    var var1135: Float;
                                    var1135 = (entityCx8 + entity.xr) * 24.0;
                                    var entityRadius: Float;
                                    entityRadius = entity.radius;
                                    var var1137: Float;
                                    var1137 = var1135 - entity.radius;
                                    var areaWidPx: Float;
                                    areaWidPx = area.widPx;
                                    var var1180: Bool;
                                    if (var1117 >= var1137 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var var1149: Float;
                                        if (area.relativeTo == null) {
                                            var1149 = area.x;
                                        } else {
                                            var areaRelativeTo3: Entity;
                                            areaRelativeTo3 = area.relativeTo;
                                            var cx8: Int;
                                            cx8 = areaRelativeTo3.cx;
                                            var cx9: Float;
                                            cx9 = areaRelativeTo3.cx;
                                            var xr5: Float;
                                            xr5 = areaRelativeTo3.xr;
                                            var var1156: Float;
                                            var1156 = (cx9 + areaRelativeTo3.xr) * 24.0;
                                            var areaRelativeTo4: Entity;
                                            areaRelativeTo4 = area.relativeTo;
                                            var1149 = var1156 + area.x * area.relativeTo.dir;
                                        }
                                        var entityCx9: Int;
                                        entityCx9 = entity.cx;
                                        var entityCx10: Float;
                                        entityCx10 = entity.cx;
                                        var entityXr4: Float;
                                        entityXr4 = entity.xr;
                                        var var1167: Float;
                                        var1167 = (entityCx10 + entity.xr) * 24.0;
                                        var entityRadius2: Float;
                                        entityRadius2 = entity.radius;
                                        var var1169: Float;
                                        var1169 = var1167 + entity.radius;
                                        var areaWidPx2: Float;
                                        areaWidPx2 = area.widPx;
                                        var1180 = var1149 < var1169 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1180 = false;
                                    }
                                    var var1241: Bool;
                                    if (var1180) {
                                        var var1182: Float;
                                        if (area.relativeTo == null) {
                                            var1182 = area.y;
                                        } else {
                                            var areaRelativeTo5: Entity;
                                            areaRelativeTo5 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var areaRelativeTo6: Entity;
                                                areaRelativeTo6 = area.relativeTo;
                                                var cy6: Int;
                                                cy6 = areaRelativeTo6.cy;
                                                var cy7: Float;
                                                cy7 = areaRelativeTo6.cy;
                                                var yr4: Float;
                                                yr4 = areaRelativeTo6.yr;
                                                var var1198: Float;
                                                var1198 = (cy7 + areaRelativeTo6.yr) * 24.0;
                                                var areaRelativeTo7: Entity;
                                                areaRelativeTo7 = area.relativeTo;
                                                var1182 = var1198 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var areaRelativeTo8: Entity;
                                                areaRelativeTo8 = area.relativeTo;
                                                var cy8: Int;
                                                cy8 = areaRelativeTo8.cy;
                                                var cy9: Float;
                                                cy9 = areaRelativeTo8.cy;
                                                var yr5: Float;
                                                yr5 = areaRelativeTo8.yr;
                                                var var1211: Float;
                                                var1211 = (cy9 + areaRelativeTo8.yr) * 24.0;
                                                var hei4: Float;
                                                hei4 = areaRelativeTo8.hei;
                                                var1182 = var1211 - areaRelativeTo8.hei * 0.5 + area.y;
                                            }
                                        }
                                        var entityCy7: Int;
                                        entityCy7 = entity.cy;
                                        var entityCy8: Float;
                                        entityCy8 = entity.cy;
                                        var entityYr3: Float;
                                        entityYr3 = entity.yr;
                                        var var1222: Float;
                                        var1222 = (entityCy8 + entity.yr) * 24.0;
                                        var entityHei3: Float;
                                        entityHei3 = entity.hei;
                                        var var1226: Float;
                                        var1226 = var1222 - entity.hei * 0.5;
                                        var entityHei4: Float;
                                        entityHei4 = entity.hei;
                                        var var1230: Float;
                                        var1230 = var1226 - entity.hei * 0.5;
                                        var areaWidPx3: Float;
                                        areaWidPx3 = area.widPx;
                                        var1241 = var1182 >= var1230 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1241 = false;
                                    }
                                    if (var1241) {
                                        var var1243: Float;
                                        if (area.relativeTo == null) {
                                            var1243 = area.y;
                                        } else {
                                            var areaRelativeTo9: Entity;
                                            areaRelativeTo9 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var areaRelativeTo10: Entity;
                                                areaRelativeTo10 = area.relativeTo;
                                                var cy10: Int;
                                                cy10 = areaRelativeTo10.cy;
                                                var cy11: Float;
                                                cy11 = areaRelativeTo10.cy;
                                                var yr6: Float;
                                                yr6 = areaRelativeTo10.yr;
                                                var var1259: Float;
                                                var1259 = (cy11 + areaRelativeTo10.yr) * 24.0;
                                                var areaRelativeTo11: Entity;
                                                areaRelativeTo11 = area.relativeTo;
                                                var1243 = var1259 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var areaRelativeTo12: Entity;
                                                areaRelativeTo12 = area.relativeTo;
                                                var cy12: Int;
                                                cy12 = areaRelativeTo12.cy;
                                                var cy13: Float;
                                                cy13 = areaRelativeTo12.cy;
                                                var yr7: Float;
                                                yr7 = areaRelativeTo12.yr;
                                                var var1272: Float;
                                                var1272 = (cy13 + areaRelativeTo12.yr) * 24.0;
                                                var hei5: Float;
                                                hei5 = areaRelativeTo12.hei;
                                                var1243 = var1272 - areaRelativeTo12.hei * 0.5 + area.y;
                                            }
                                        }
                                        var entityCy9: Int;
                                        entityCy9 = entity.cy;
                                        var entityCy10: Float;
                                        entityCy10 = entity.cy;
                                        var entityYr4: Float;
                                        entityYr4 = entity.yr;
                                        var var1283: Float;
                                        var1283 = (entityCy10 + entity.yr) * 24.0;
                                        var entityHei5: Float;
                                        entityHei5 = entity.hei;
                                        var var1287: Float;
                                        var1287 = var1283 - entity.hei * 0.5;
                                        var entityHei6: Float;
                                        entityHei6 = entity.hei;
                                        var var1291: Float;
                                        var1291 = var1287 + entity.hei * 0.5;
                                        var areaWidPx4: Float;
                                        areaWidPx4 = area.widPx;
                                        var1109 = var1243 < var1291 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1109 = false;
                                    }
                                } else {
                                    var var1305: Float;
                                    if (area.relativeTo == null) {
                                        var1305 = area.x;
                                    } else {
                                        var areaRelativeTo13: Entity;
                                        areaRelativeTo13 = area.relativeTo;
                                        var cx10: Int;
                                        cx10 = areaRelativeTo13.cx;
                                        var cx11: Float;
                                        cx11 = areaRelativeTo13.cx;
                                        var xr6: Float;
                                        xr6 = areaRelativeTo13.xr;
                                        var var1312: Float;
                                        var1312 = (cx11 + areaRelativeTo13.xr) * 24.0;
                                        var areaRelativeTo14: Entity;
                                        areaRelativeTo14 = area.relativeTo;
                                        var1305 = var1312 + area.x * area.relativeTo.dir;
                                    }
                                    var entityCx11: Int;
                                    entityCx11 = entity.cx;
                                    var entityCx12: Float;
                                    entityCx12 = entity.cx;
                                    var entityXr5: Float;
                                    entityXr5 = entity.xr;
                                    var var1323: Float;
                                    var1323 = (entityCx12 + entity.xr) * 24.0;
                                    var entityRadius3: Float;
                                    entityRadius3 = entity.radius;
                                    var var1325: Float;
                                    var1325 = var1323 - entity.radius;
                                    var areaWidPx5: Float;
                                    areaWidPx5 = area.widPx;
                                    var var1356: Bool;
                                    if (var1305 >= var1325 - area.widPx * 0.5) {
                                        var var1331: Float;
                                        if (area.relativeTo == null) {
                                            var1331 = area.x;
                                        } else {
                                            var areaRelativeTo15: Entity;
                                            areaRelativeTo15 = area.relativeTo;
                                            var cx12: Int;
                                            cx12 = areaRelativeTo15.cx;
                                            var cx13: Float;
                                            cx13 = areaRelativeTo15.cx;
                                            var xr7: Float;
                                            xr7 = areaRelativeTo15.xr;
                                            var var1338: Float;
                                            var1338 = (cx13 + areaRelativeTo15.xr) * 24.0;
                                            var areaRelativeTo16: Entity;
                                            areaRelativeTo16 = area.relativeTo;
                                            var1331 = var1338 + area.x * area.relativeTo.dir;
                                        }
                                        var entityCx13: Int;
                                        entityCx13 = entity.cx;
                                        var entityCx14: Float;
                                        entityCx14 = entity.cx;
                                        var entityXr6: Float;
                                        entityXr6 = entity.xr;
                                        var var1349: Float;
                                        var1349 = (entityCx14 + entity.xr) * 24.0;
                                        var entityRadius4: Float;
                                        entityRadius4 = entity.radius;
                                        var var1351: Float;
                                        var1351 = var1349 + entity.radius;
                                        var areaWidPx6: Float;
                                        areaWidPx6 = area.widPx;
                                        var1356 = var1331 < var1351 + area.widPx * 0.5;
                                    } else {
                                        var1356 = false;
                                    }
                                    var var1411: Bool;
                                    if (var1356) {
                                        var var1358: Float;
                                        if (area.relativeTo == null) {
                                            var1358 = area.y;
                                        } else {
                                            var areaRelativeTo17: Entity;
                                            areaRelativeTo17 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var areaRelativeTo18: Entity;
                                                areaRelativeTo18 = area.relativeTo;
                                                var cy14: Int;
                                                cy14 = areaRelativeTo18.cy;
                                                var cy15: Float;
                                                cy15 = areaRelativeTo18.cy;
                                                var yr8: Float;
                                                yr8 = areaRelativeTo18.yr;
                                                var var1374: Float;
                                                var1374 = (cy15 + areaRelativeTo18.yr) * 24.0;
                                                var areaRelativeTo19: Entity;
                                                areaRelativeTo19 = area.relativeTo;
                                                var1358 = var1374 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var areaRelativeTo20: Entity;
                                                areaRelativeTo20 = area.relativeTo;
                                                var cy16: Int;
                                                cy16 = areaRelativeTo20.cy;
                                                var cy17: Float;
                                                cy17 = areaRelativeTo20.cy;
                                                var yr9: Float;
                                                yr9 = areaRelativeTo20.yr;
                                                var var1387: Float;
                                                var1387 = (cy17 + areaRelativeTo20.yr) * 24.0;
                                                var hei6: Float;
                                                hei6 = areaRelativeTo20.hei;
                                                var1358 = var1387 - areaRelativeTo20.hei * 0.5 + area.y;
                                            }
                                        }
                                        var entityCy11: Int;
                                        entityCy11 = entity.cy;
                                        var entityCy12: Float;
                                        entityCy12 = entity.cy;
                                        var entityYr5: Float;
                                        entityYr5 = entity.yr;
                                        var var1398: Float;
                                        var1398 = (entityCy12 + entity.yr) * 24.0;
                                        var entityHei7: Float;
                                        entityHei7 = entity.hei;
                                        var var1402: Float;
                                        var1402 = var1398 - entity.hei * 0.5;
                                        var entityHei8: Float;
                                        entityHei8 = entity.hei;
                                        var var1406: Float;
                                        var1406 = var1402 - entity.hei * 0.5;
                                        var areaHeiPx: Float;
                                        areaHeiPx = area.heiPx;
                                        var1411 = var1358 >= var1406 - area.heiPx * 0.5;
                                    } else {
                                        var1411 = false;
                                    }
                                    if (var1411) {
                                        var var1413: Float;
                                        if (area.relativeTo == null) {
                                            var1413 = area.y;
                                        } else {
                                            var areaRelativeTo21: Entity;
                                            areaRelativeTo21 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var areaRelativeTo22: Entity;
                                                areaRelativeTo22 = area.relativeTo;
                                                var cy18: Int;
                                                cy18 = areaRelativeTo22.cy;
                                                var cy19: Float;
                                                cy19 = areaRelativeTo22.cy;
                                                var yr10: Float;
                                                yr10 = areaRelativeTo22.yr;
                                                var var1429: Float;
                                                var1429 = (cy19 + areaRelativeTo22.yr) * 24.0;
                                                var areaRelativeTo23: Entity;
                                                areaRelativeTo23 = area.relativeTo;
                                                var1413 = var1429 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var areaRelativeTo24: Entity;
                                                areaRelativeTo24 = area.relativeTo;
                                                var cy20: Int;
                                                cy20 = areaRelativeTo24.cy;
                                                var cy21: Float;
                                                cy21 = areaRelativeTo24.cy;
                                                var yr11: Float;
                                                yr11 = areaRelativeTo24.yr;
                                                var var1442: Float;
                                                var1442 = (cy21 + areaRelativeTo24.yr) * 24.0;
                                                var hei7: Float;
                                                hei7 = areaRelativeTo24.hei;
                                                var1413 = var1442 - areaRelativeTo24.hei * 0.5 + area.y;
                                            }
                                        }
                                        var entityCy13: Int;
                                        entityCy13 = entity.cy;
                                        var entityCy14: Float;
                                        entityCy14 = entity.cy;
                                        var entityYr6: Float;
                                        entityYr6 = entity.yr;
                                        var var1453: Float;
                                        var1453 = (entityCy14 + entity.yr) * 24.0;
                                        var entityHei9: Float;
                                        entityHei9 = entity.hei;
                                        var var1457: Float;
                                        var1457 = var1453 - entity.hei * 0.5;
                                        var entityHei10: Float;
                                        entityHei10 = entity.hei;
                                        var var1461: Float;
                                        var1461 = var1457 + entity.hei * 0.5;
                                        var areaHeiPx2: Float;
                                        areaHeiPx2 = area.heiPx;
                                        var1109 = var1413 < var1461 + area.heiPx * 0.5;
                                    } else {
                                        var1109 = false;
                                    }
                                }
                            } else {
                                if (area.isCircle) {
                                    var var1471: Float;
                                    if (area.relativeTo == null) {
                                        var1471 = area.x;
                                    } else {
                                        var areaRelativeTo25: Entity;
                                        areaRelativeTo25 = area.relativeTo;
                                        var cx14: Int;
                                        cx14 = areaRelativeTo25.cx;
                                        var cx15: Float;
                                        cx15 = areaRelativeTo25.cx;
                                        var xr8: Float;
                                        xr8 = areaRelativeTo25.xr;
                                        var var1476: Float;
                                        var1476 = cx15 + areaRelativeTo25.xr;
                                        var areaRelativeTo26: Entity;
                                        areaRelativeTo26 = area.relativeTo;
                                        var1471 = var1476 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var var1487: Float;
                                    if (area.relativeTo == null) {
                                        var1487 = area.y;
                                    } else {
                                        var areaRelativeTo27: Entity;
                                        areaRelativeTo27 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            var areaRelativeTo28: Entity;
                                            areaRelativeTo28 = area.relativeTo;
                                            var cy22: Int;
                                            cy22 = areaRelativeTo28.cy;
                                            var cy23: Float;
                                            cy23 = areaRelativeTo28.cy;
                                            var yr12: Float;
                                            yr12 = areaRelativeTo28.yr;
                                            var var1501: Float;
                                            var1501 = cy23 + areaRelativeTo28.yr;
                                            var areaRelativeTo29: Entity;
                                            areaRelativeTo29 = area.relativeTo;
                                            var1487 = var1501 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var areaRelativeTo30: Entity;
                                            areaRelativeTo30 = area.relativeTo;
                                            var cy24: Int;
                                            cy24 = areaRelativeTo30.cy;
                                            var cy25: Float;
                                            cy25 = areaRelativeTo30.cy;
                                            var yr13: Float;
                                            yr13 = areaRelativeTo30.yr;
                                            var var1515: Float;
                                            var1515 = cy25 + areaRelativeTo30.yr;
                                            var hei8: Float;
                                            hei8 = areaRelativeTo30.hei;
                                            var1487 = var1515 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                        }
                                    }
                                    var entityCx15: Int;
                                    entityCx15 = entity.cx;
                                    var entityCx16: Float;
                                    entityCx16 = entity.cx;
                                    var entityXr7: Float;
                                    entityXr7 = entity.xr;
                                    var var1529: Float;
                                    var1529 = (entityCx16 + entity.xr) * 24.0;
                                    var entityCy15: Int;
                                    entityCy15 = entity.cy;
                                    var entityCy16: Float;
                                    entityCy16 = entity.cy;
                                    var entityYr7: Float;
                                    entityYr7 = entity.yr;
                                    var var1535: Float;
                                    var1535 = (entityCy16 + entity.yr) * 24.0;
                                    var entityHei11: Float;
                                    entityHei11 = entity.hei;
                                    var var1539: Float;
                                    var1539 = var1535 - entity.hei * 0.5;
                                    var areaWidPx7: Float;
                                    areaWidPx7 = area.widPx;
                                    var var1553: Float;
                                    var1553 = area.widPx / 24.0 * 24.0 * 0.5;
                                    var entityRadius5: Float;
                                    entityRadius5 = entity.radius;
                                    var var1555: Float;
                                    var1555 = var1553 + entity.radius;
                                    var areaWidPx8: Float;
                                    areaWidPx8 = area.widPx;
                                    var var1557: Float;
                                    var1557 = area.widPx / 24.0;
                                    var entityRadius6: Float;
                                    entityRadius6 = entity.radius;
                                    var1109 = (var1471 - var1529) * (var1471 - var1529) + (var1487 - var1539) * (var1487 - var1539) <= var1555 * (var1557 * 24.0 * 0.5 + entity.radius);
                                } else {
                                    var var1568: Float;
                                    if (area.relativeTo == null) {
                                        var1568 = area.x;
                                    } else {
                                        var areaRelativeTo31: Entity;
                                        areaRelativeTo31 = area.relativeTo;
                                        var cx16: Int;
                                        cx16 = areaRelativeTo31.cx;
                                        var cx17: Float;
                                        cx17 = areaRelativeTo31.cx;
                                        var xr9: Float;
                                        xr9 = areaRelativeTo31.xr;
                                        var var1573: Float;
                                        var1573 = cx17 + areaRelativeTo31.xr;
                                        var areaRelativeTo32: Entity;
                                        areaRelativeTo32 = area.relativeTo;
                                        var1568 = var1573 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var entityCx17: Int;
                                    entityCx17 = entity.cx;
                                    var entityCx18: Float;
                                    entityCx18 = entity.cx;
                                    var entityXr8: Float;
                                    entityXr8 = entity.xr;
                                    var var1587: Float;
                                    var1587 = (entityCx18 + entity.xr) * 24.0;
                                    var areaWidPx9: Float;
                                    areaWidPx9 = area.widPx;
                                    var var1591: Float;
                                    var1591 = var1568 - area.widPx * 0.5;
                                    var entityRadius7: Float;
                                    entityRadius7 = entity.radius;
                                    var var1626: Bool;
                                    if (var1587 >= var1591 - entity.radius * 0.75) {
                                        var var1598: Float;
                                        if (area.relativeTo == null) {
                                            var1598 = area.x;
                                        } else {
                                            var areaRelativeTo33: Entity;
                                            areaRelativeTo33 = area.relativeTo;
                                            var cx18: Int;
                                            cx18 = areaRelativeTo33.cx;
                                            var cx19: Float;
                                            cx19 = areaRelativeTo33.cx;
                                            var xr10: Float;
                                            xr10 = areaRelativeTo33.xr;
                                            var var1603: Float;
                                            var1603 = cx19 + areaRelativeTo33.xr;
                                            var areaRelativeTo34: Entity;
                                            areaRelativeTo34 = area.relativeTo;
                                            var1598 = var1603 * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        var entityCx19: Int;
                                        entityCx19 = entity.cx;
                                        var entityCx20: Float;
                                        entityCx20 = entity.cx;
                                        var entityXr9: Float;
                                        entityXr9 = entity.xr;
                                        var var1615: Float;
                                        var1615 = entityCx20 + entity.xr;
                                        var areaWidPx10: Float;
                                        areaWidPx10 = area.widPx;
                                        var var1621: Float;
                                        var1621 = var1598 + area.widPx * 0.5;
                                        var entityRadius8: Float;
                                        entityRadius8 = entity.radius;
                                        var1626 = var1615 * 24.0 < var1621 + entity.radius * 0.75;
                                    } else {
                                        var1626 = false;
                                    }
                                    var var1684: Bool;
                                    if (var1626) {
                                        var var1629: Float;
                                        if (area.relativeTo == null) {
                                            var1629 = area.y;
                                        } else {
                                            var areaRelativeTo35: Entity;
                                            areaRelativeTo35 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var areaRelativeTo36: Entity;
                                                areaRelativeTo36 = area.relativeTo;
                                                var cy26: Int;
                                                cy26 = areaRelativeTo36.cy;
                                                var cy27: Float;
                                                cy27 = areaRelativeTo36.cy;
                                                var yr14: Float;
                                                yr14 = areaRelativeTo36.yr;
                                                var var1643: Float;
                                                var1643 = cy27 + areaRelativeTo36.yr;
                                                var areaRelativeTo37: Entity;
                                                areaRelativeTo37 = area.relativeTo;
                                                var1629 = var1643 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var areaRelativeTo38: Entity;
                                                areaRelativeTo38 = area.relativeTo;
                                                var cy28: Int;
                                                cy28 = areaRelativeTo38.cy;
                                                var cy29: Float;
                                                cy29 = areaRelativeTo38.cy;
                                                var yr15: Float;
                                                yr15 = areaRelativeTo38.yr;
                                                var var1657: Float;
                                                var1657 = cy29 + areaRelativeTo38.yr;
                                                var hei9: Float;
                                                hei9 = areaRelativeTo38.hei;
                                                var1629 = var1657 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                            }
                                        }
                                        var entityCy17: Int;
                                        entityCy17 = entity.cy;
                                        var entityCy18: Float;
                                        entityCy18 = entity.cy;
                                        var entityYr8: Float;
                                        entityYr8 = entity.yr;
                                        var var1671: Float;
                                        var1671 = (entityCy18 + entity.yr) * 24.0;
                                        var entityHei12: Float;
                                        entityHei12 = entity.hei;
                                        var var1675: Float;
                                        var1675 = var1671 - entity.hei * 0.5;
                                        var areaHeiPx3: Float;
                                        areaHeiPx3 = area.heiPx;
                                        var var1679: Float;
                                        var1679 = var1629 - area.heiPx * 0.5;
                                        var entityRadius9: Float;
                                        entityRadius9 = entity.radius;
                                        var1684 = var1675 >= var1679 - entity.radius * 0.75;
                                    } else {
                                        var1684 = false;
                                    }
                                    if (var1684) {
                                        var var1687: Float;
                                        if (area.relativeTo == null) {
                                            var1687 = area.y;
                                        } else {
                                            var areaRelativeTo39: Entity;
                                            areaRelativeTo39 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                var areaRelativeTo40: Entity;
                                                areaRelativeTo40 = area.relativeTo;
                                                var cy30: Int;
                                                cy30 = areaRelativeTo40.cy;
                                                var cy31: Float;
                                                cy31 = areaRelativeTo40.cy;
                                                var yr16: Float;
                                                yr16 = areaRelativeTo40.yr;
                                                var var1701: Float;
                                                var1701 = cy31 + areaRelativeTo40.yr;
                                                var areaRelativeTo41: Entity;
                                                areaRelativeTo41 = area.relativeTo;
                                                var1687 = var1701 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var areaRelativeTo42: Entity;
                                                areaRelativeTo42 = area.relativeTo;
                                                var cy32: Int;
                                                cy32 = areaRelativeTo42.cy;
                                                var cy33: Float;
                                                cy33 = areaRelativeTo42.cy;
                                                var yr17: Float;
                                                yr17 = areaRelativeTo42.yr;
                                                var var1715: Float;
                                                var1715 = cy33 + areaRelativeTo42.yr;
                                                var hei10: Float;
                                                hei10 = areaRelativeTo42.hei;
                                                var1687 = var1715 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                            }
                                        }
                                        var entityCy19: Int;
                                        entityCy19 = entity.cy;
                                        var entityCy20: Float;
                                        entityCy20 = entity.cy;
                                        var entityYr9: Float;
                                        entityYr9 = entity.yr;
                                        var var1729: Float;
                                        var1729 = (entityCy20 + entity.yr) * 24.0;
                                        var entityHei13: Float;
                                        entityHei13 = entity.hei;
                                        var var1733: Float;
                                        var1733 = var1729 - entity.hei * 0.5;
                                        var areaHeiPx4: Float;
                                        areaHeiPx4 = area.heiPx;
                                        var var1737: Float;
                                        var1737 = var1687 + area.heiPx * 0.5;
                                        var entityRadius10: Float;
                                        entityRadius10 = entity.radius;
                                        var1109 = var1733 < var1737 + entity.radius * 0.75;
                                    } else {
                                        var1109 = false;
                                    }
                                }
                            }
                        } else {
                            var1109 = false;
                        }
                    }
                } else {
                    var1109 = true;
                }
                if (var1109) {
                    var owner6: Entity;
                    owner6 = this.owner;
                    var item9: tool.InventItem;
                    item9 = this.item;
                    var var1748: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                    if (this.item == null) {
                        var1748 = null;
                    } else {
                        var item10: tool.InventItem;
                        item10 = this.item;
                        if (item10._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            var kind6: tool.InventItemKind;
                            kind6 = item10.kind;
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
                            var byId4: haxe.ds.StringMap<Dynamic>;
                            byId4 = dataItem5.byId;
                            item10._itemData = dataItem5.byId.get(var20);
                        }
                        var1748 = item10._itemData;
                    }
                    var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    props4 = var1748.props;
                    var propsPower2: Dynamic;
                    propsPower2 = var1748.props.power;
                    var var1776: Float;
                    if (propsPower2 == null) {
                        var1776 = 0.0;
                    } else {
                        var typeof4: Type.ValueType;
                        typeof4 = Type.typeof(propsPower2);
                        switch (typeof4) {
                            case TInt, TFloat:
                                var1776 = cast(propsPower2, Float);
                            case TBool:
                                var1776 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                            case TClass(var1784):
                                if (var1784 != hl.types.ArrayBase) {
                                    if (var1784 != String) {
                                        var1776 = 0.0;
                                    } else {
                                        var var1905: String;
                                        if (propsPower2 == null) {
                                            var1905 = null;
                                        } else {
                                            var1905 = Std.string(propsPower2);
                                        }
                                        var20 = var1905.substr(1, 999);
                                        var1776 = cast(Std.parseInt("0x" + var20), Int);
                                    }
                                } else {
                                    var var1788: Array<Float>;
                                    var1788 = propsPower2;
                                    if (var1788.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var1801: Float;
                                            var1801 = var1788[0];
                                            var var1810: Float;
                                            if (null == null) {
                                                var1810 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float;
                                                seed2 = null.seed;
                                                var var1815: Float;
                                                var1815 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1815;
                                                var1810 = 0.9 + ((Std.int(var1815) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var1828: Float;
                                            var1828 = var1801 * var1810;
                                            var typeof5: Type.ValueType;
                                            typeof5 = Type.typeof(var1788[0]);
                                            var var1837: Type.ValueType;
                                            var1837 = Type.ValueType.TInt;
                                            var var1844: Float;
                                            if (typeof5 == var1837) {
                                                var1844 = Std.int((var1828 > 0.0 ? var1828 + 0.5 : (var1828 < 0.0 ? var1828 - 0.5 : 0.0)));
                                            } else {
                                                var1844 = var1828;
                                            }
                                            var1776 = var1844;
                                        } else {
                                            var1776 = var1788[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1776 = (var1788[0] + var1788[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var1862: Float;
                                                var1862 = var1788[0];
                                                var1776 = var1862 + Math.random() * (var1788[1] - var1862);
                                            } else {
                                                var var1878: Float;
                                                var1878 = var1788[0];
                                                var seed3: Float;
                                                seed3 = null.seed;
                                                var var1886: Float;
                                                var1886 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1886;
                                                var1776 = var1878 + ((Std.int(var1886) & 1073741823) : Int) % 10007 / 10007.0 * (var1788[1] - var1878);
                                            }
                                        }
                                    }
                                }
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
        var var1918: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var1918 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem6 = Data.item;
                var kind7: tool.InventItemKind;
                kind7 = item11.kind;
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
            var1918 = item11._itemData;
        }
        dotDmg = Const.scaleHeroValueToTier(var1918.props.dps, relevantTier) * (1.0 + this.item.getDamageBonus());
        var var1949: pr.Level = this.owner._level;
        var prevPointX: Float = prevPoint.x;
        var prevPointY: Float = prevPoint.y;
        var rod16: en.Rod = this.rod;
        var var1956: Float = rod16.cx + rod16.xr;
        var rod17: en.Rod = this.rod;
        var var1969: Float = (rod17.cy + rod17.yr) * 24.0 - rod17.hei * 0.5;
        var var1971: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var1971 = null;
        } else {
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem7 = Data.item;
                var kind8: tool.InventItemKind;
                kind8 = item12.kind;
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
            var1971 = item12._itemData;
        }
        var1949.addTickLineAreaAffectS(prevPointX, prevPointY, var1956 * 24.0, var1969, 93, cast(var1971.props.duration2, Float), dotDmg);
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
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_lightning_rod.wav", hxd.res.Sound) : hxd.res.Sound);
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
            var var42: Float = Math.ffloor(var37 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 != null && var42 < get2.frames && false) {
            } else {
                if (var42 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var42;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(423624704, var42);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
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
                var var22: LevelMap;
                if (rod3._level == null) {
                    var22 = null;
                } else {
                    var22 = rod3._level.map;
                }
                var areaCx: Int;
                areaCx = area.cx;
                var areaCy: Int;
                areaCy = area.cy;
                var25 = areaCx < 0 || areaCx >= var22.wid || areaCy < 0 || areaCy >= var22.hei || var22.collisions[areaCx + areaCy * var22.wid] & 1 != 0;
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
                    var var170: LevelMap;
                    if (rod3._level == null) {
                        var170 = null;
                    } else {
                        var170 = rod3._level.map;
                    }
                    var var28: LevelMap;
                    var var43: Bool;
                    if (var132 >= 0 && var132 < var170.wid && var145 >= 0 && var145 < var170.hei) {
                        if (var132 < 0 || var132 >= var170.wid || var145 < 0 || var145 >= var170.hei || var170.collisions[var132 + var145 * var170.wid] & 1 != 0 && var170.collisions[var132 + var145 * var170.wid] & 4 == 0) {
                            if (false) {
                                if (rod3._level == null) {
                                    var28 = null;
                                } else {
                                    var28 = rod3._level.map;
                                }
                                if (var132 >= 0 && var132 < var28.wid && var145 >= 0 && var145 < var28.hei) {
                                    if (var28.collisions[var132 + var145 * var28.wid] & 8 != 0) {
                                        if (var132 < 0 || var132 >= var28.wid || var145 + 1 < 0 || var145 + 1 >= var28.hei || var28.collisions[var132 + (var145 + 1) * var28.wid] & 1 != 0) {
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
                                    if (var132 < 0 || var132 >= var28.wid || var145 + 1 < 0 || var145 + 1 >= var28.hei || var28.collisions[var132 + (var145 + 1) * var28.wid] & 1 != 0) {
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
                        var var256: LevelMap;
                        if (rod3._level == null) {
                            var256 = null;
                        } else {
                            var256 = rod3._level.map;
                        }
                        var var258: Int;
                        var258 = cast(null, Int);
                        var var261: Int;
                        var261 = var132 + var145 * var256.wid;
                        if (var261 >= var256.fastSpots.length) {
                            var46 = false;
                        } else {
                            var var47: SpotFlags;
                            var47 = var256.fastSpots[var261];
                            if (var47 != null) {
                                var var266: Int;
                                if (var258 > 31) {
                                    var266 = var47.high;
                                } else {
                                    var266 = var47.low;
                                }
                                var46 = var266 & 1 << var258 != 0;
                            } else {
                                var46 = false;
                            }
                        }
                    } else {
                        var46 = true;
                    }
                    var var382: Bool;
                    if (var46) {
                        var var272: LevelMap;
                        if (rod3._level == null) {
                            var272 = null;
                        } else {
                            var272 = rod3._level.map;
                        }
                        var var41: LevelMap;
                        var var50: Bool;
                        if (var154 >= 0 && var154 < var272.wid && var167 >= 0 && var167 < var272.hei) {
                            if (var154 < 0 || var154 >= var272.wid || var167 < 0 || var167 >= var272.hei || var272.collisions[var154 + var167 * var272.wid] & 1 != 0 && var272.collisions[var154 + var167 * var272.wid] & 4 == 0) {
                                if (false) {
                                    if (rod3._level == null) {
                                        var41 = null;
                                    } else {
                                        var41 = rod3._level.map;
                                    }
                                    if (var154 >= 0 && var154 < var41.wid && var167 >= 0 && var167 < var41.hei) {
                                        if (var41.collisions[var154 + var167 * var41.wid] & 8 != 0) {
                                            if (var154 < 0 || var154 >= var41.wid || var167 + 1 < 0 || var167 + 1 >= var41.hei || var41.collisions[var154 + (var167 + 1) * var41.wid] & 1 != 0) {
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
                                        if (var154 < 0 || var154 >= var41.wid || var167 + 1 < 0 || var167 + 1 >= var41.hei || var41.collisions[var154 + (var167 + 1) * var41.wid] & 1 != 0) {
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
                            var var363: LevelMap;
                            if (rod3._level == null) {
                                var363 = null;
                            } else {
                                var363 = rod3._level.map;
                            }
                            var var365: Int;
                            var365 = cast(null, Int);
                            var var368: Int;
                            var368 = var154 + var167 * var363.wid;
                            if (var368 >= var363.fastSpots.length) {
                                var51 = false;
                            } else {
                                var var373: SpotFlags;
                                var373 = var363.fastSpots[var368];
                                if (var373 != null) {
                                    var var377: Int;
                                    if (var365 > 31) {
                                        var377 = var373.high;
                                    } else {
                                        var377 = var373.low;
                                    }
                                    var51 = var377 & 1 << var365 != 0;
                                } else {
                                    var51 = false;
                                }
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
                        var397 = Math.floor((var37 - var35 < 0 ? -var395 : var395));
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
                                var var405: LevelMap;
                                if (rod3._level == null) {
                                    var405 = null;
                                } else {
                                    var405 = rod3._level.map;
                                }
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
                                                        if (var55 < 0 || var55 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var55 + (var403 + 1) * var438.wid] & 1 != 0) {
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
                                                if (var55 < 0 || var55 >= var438.wid || var403 + 1 < 0 || var403 + 1 >= var438.hei || var438.collisions[var55 + (var403 + 1) * var438.wid] & 1 != 0) {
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
                                    var var492: LevelMap;
                                    if (rod3._level == null) {
                                        var492 = null;
                                    } else {
                                        var492 = rod3._level.map;
                                    }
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
                                        if (var502 != null) {
                                            var var506: Int;
                                            if (var494 > 31) {
                                                var506 = var502.high;
                                            } else {
                                                var506 = var502.low;
                                            }
                                            var66 = var506 & 1 << var494 != 0;
                                        } else {
                                            var66 = false;
                                        }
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
                                var var521: LevelMap;
                                if (rod3._level == null) {
                                    var521 = null;
                                } else {
                                    var521 = rod3._level.map;
                                }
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
                                                        if (var519 < 0 || var519 >= var557.wid || var55 + 1 < 0 || var55 + 1 >= var557.hei || var557.collisions[var519 + (var55 + 1) * var557.wid] & 1 != 0) {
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
                                                if (var519 < 0 || var519 >= var557.wid || var55 + 1 < 0 || var55 + 1 >= var557.hei || var557.collisions[var519 + (var55 + 1) * var557.wid] & 1 != 0) {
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
                                    var var614: LevelMap;
                                    if (rod3._level == null) {
                                        var614 = null;
                                    } else {
                                        var614 = rod3._level.map;
                                    }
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
                                        if (var625 != null) {
                                            var var629: Int;
                                            if (var616 > 31) {
                                                var629 = var625.high;
                                            } else {
                                                var629 = var625.low;
                                            }
                                            var622 = var629 & 1 << var616 != 0;
                                        } else {
                                            var622 = false;
                                        }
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
                    var var67: ((Int, Int) -> Bool);
                    if (false) {
                        var67 = rod3.isPositionEmptyWithoutOneWay;
                    } else {
                        var67 = rod3.isPositionEmpty;
                    }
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
                        var660 = Math.floor((var642 - var640 < 0 ? -var656 : var656));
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
