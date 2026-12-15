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
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var22: String = "";
        var var159: Bool;
        var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var cdInst: tool.Cooldown.CdInst;
        super(owner, item);
        this.cdPerUseF = cdPerUseF;
        this.cdProgressF = cdProgressF;
        var runningPowers: Array<pow.LightningRod> = cast owner._level.getRunningPowers(pow.LightningRod, owner, item, ([] : Array<Power>));
        var runningPowersLength: Int = runningPowers.length;
        if (this.item == null) {
            var16 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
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
        if (this.item == null) {
            var34 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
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
        if (this.item == null) {
            var36 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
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
            if (get3 == null || var571 >= get3.frames || !false) {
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
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var20: String = "";
        var px: Float;
        var py: Float;
        var var76: Float;
        var var84: Float;
        var dist: Float;
        var points: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(Std.int(prevPoint.x / 24.0), Std.int(prevPoint.y / 24.0) - 1, this.rod.cx, this.rod.cy, null);
        var eRadius: Float = e.radius;
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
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
            px = (pt.x + 0.5) * 24.0;
            py = (pt.y + 0.5) * 24.0;
            var76 = (e.cx + e.xr) * 24.0;
            var84 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            dist = Math.sqrt((var76 - px) * (var76 - px) + (var84 - py) * (var84 - py));
            if (thicknessBolt >= dist) {
                return true;
            }
        }
        return false;
    }

    public function getAreaBetween(firstRod: en.Rod, secondRod: en.Rod): tool.Area {
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var18: String = "";
        var minX: Float = Math.min((firstRod.cx + firstRod.xr) * 24.0, (secondRod.cx + secondRod.xr) * 24.0);
        var minY: Float = Math.min((firstRod.cy + firstRod.yr) * 24.0 - firstRod.hei * 0.5, (secondRod.cy + secondRod.yr) * 24.0 - secondRod.hei * 0.5);
        var maxX: Float = Math.max((firstRod.cx + firstRod.xr) * 24.0, (secondRod.cx + secondRod.xr) * 24.0);
        var maxY: Float = Math.max((firstRod.cy + firstRod.yr) * 24.0 - firstRod.hei * 0.5, (secondRod.cy + secondRod.yr) * 24.0 - secondRod.hei * 0.5);
        if (this.item == null) {
            var13 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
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
        var var23: tool.FPoint;
        var prevPoint: tool.FPoint;
        var var14: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var20: String = "";
        var area: tool.Area;
        var var216: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var owner3: Entity;
        var item5: tool.InventItem;
        var var44: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsPower: Dynamic;
        var var279: Float;
        var typeof2: Type.ValueType;
        var var385: String;
        var var55: Array<Float>;
        var var295: Float;
        var var302: Float;
        var var12: Float;
        var typeof3: Type.ValueType;
        var var59: Type.ValueType;
        var var328: Float;
        var var346: Float;
        var var361: Float;
        var var367: Float;
        var atk: tool.atk.AttackData;
        var var63: DamageType;
        var owner4: Entity;
        var owner5: en.Hero;
        var item7: tool.InventItem;
        var var65: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var dotDmg: Float;
        var var422: Float;
        var var437: Bool;
        var rod14: en.Rod;
        var var471: Float;
        var var473: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var478: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var483: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var487: Float;
        var hei2: Float;
        var var489: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var493: Float;
        var entityHei: Float;
        var var495: Float;
        var rod15: en.Rod;
        var is2: Bool;
        var var88: Bool;
        var var509: LevelMap;
        var entityCx3: Int;
        var entityCy3: Int;
        var wid2: Int;
        var entityCx4: Int;
        var var527: Int;
        var entityCy4: Int;
        var var539: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var548: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var554: Float;
        var hei3: Float;
        var var561: Int;
        var entityCx5: Int;
        var entityCx6: Float;
        var entityXr2: Float;
        var var570: Int;
        var entityCy5: Int;
        var entityCy6: Float;
        var entityYr2: Float;
        var var576: Float;
        var entityHei2: Float;
        var var583: Int;
        var var584: Int;
        var var95: Int;
        var var96: Int;
        var var97: Int;
        var var586: LevelMap;
        var wid3: Int;
        var var605: Bool;
        var wid5: Int;
        var var91: LevelMap;
        var var624: Array<Int>;
        var var625: Int;
        var var627: Int;
        var var629: Int;
        var var103: Bool;
        var var672: LevelMap;
        var var674: Int;
        var wid6: Int;
        var var677: Int;
        var var105: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var106: SpotFlags;
        var var684: Int;
        var var690: LevelMap;
        var wid7: Int;
        var var712: Bool;
        var wid8: Int;
        var var101: LevelMap;
        var var731: Array<Int>;
        var var732: Int;
        var var734: Int;
        var var736: Int;
        var var107: Bool;
        var var781: LevelMap;
        var var783: Int;
        var wid9: Int;
        var var786: Int;
        var var108: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var791: SpotFlags;
        var var795: Int;
        var var800: Bool;
        var var803: Int;
        var var804: Int;
        var var806: Int;
        var var808: Int;
        var var809: Bool;
        var var810: Int;
        var var811: Int;
        var var812: Int;
        var var813: Int;
        var var815: Int;
        var var819: Int;
        var var112: Int;
        var var113: Int;
        var var820: Bool;
        var var115: Int;
        var var823: LevelMap;
        var wid4: Int;
        var var842: Bool;
        var wid10: Int;
        var var856: LevelMap;
        var var862: Array<Int>;
        var var863: Int;
        var var865: Int;
        var var867: Int;
        var var121: Bool;
        var var910: LevelMap;
        var var912: Int;
        var wid11: Int;
        var var915: Int;
        var var123: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var920: SpotFlags;
        var var924: Int;
        var var930: Int;
        var var936: Int;
        var var939: LevelMap;
        var wid12: Int;
        var var961: Bool;
        var wid13: Int;
        var var975: LevelMap;
        var var981: Array<Int>;
        var var982: Int;
        var var984: Int;
        var var986: Int;
        var var1030: Bool;
        var var1032: LevelMap;
        var var1034: Int;
        var wid14: Int;
        var var1037: Int;
        var var1040: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1043: SpotFlags;
        var var1047: Int;
        var var1053: Int;
        var var1057: Int;
        var var1058: Int;
        var var1059: Int;
        var var1060: Int;
        var var124: ((Int, Int) -> Bool);
        var var1064: Int;
        var var1065: Int;
        var var1067: Int;
        var var1069: Int;
        var var1070: Bool;
        var var1071: Int;
        var var1072: Int;
        var var1073: Int;
        var var1074: Int;
        var var1078: Int;
        var var1082: Int;
        var var1083: Int;
        var var1084: Int;
        var var1085: Bool;
        var var1088: Int;
        var var1090: Bool;
        var var1092: Int;
        var var1098: Int;
        var var1100: Bool;
        var var1102: Int;
        var var1109: Bool;
        var var1117: Float;
        var areaRelativeTo: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var1124: Float;
        var areaRelativeTo2: Entity;
        var entityCx7: Int;
        var entityCx8: Float;
        var entityXr3: Float;
        var var1135: Float;
        var entityRadius: Float;
        var var1137: Float;
        var areaWidPx: Float;
        var var1149: Float;
        var areaRelativeTo3: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var1156: Float;
        var areaRelativeTo4: Entity;
        var entityCx9: Int;
        var entityCx10: Float;
        var entityXr4: Float;
        var var1167: Float;
        var entityRadius2: Float;
        var var1169: Float;
        var areaWidPx2: Float;
        var var1180: Bool;
        var var1182: Float;
        var areaRelativeTo5: Entity;
        var areaRelativeTo6: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var1198: Float;
        var areaRelativeTo7: Entity;
        var areaRelativeTo8: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var1211: Float;
        var hei4: Float;
        var entityCy7: Int;
        var entityCy8: Float;
        var entityYr3: Float;
        var var1222: Float;
        var entityHei3: Float;
        var var1226: Float;
        var entityHei4: Float;
        var var1230: Float;
        var areaWidPx3: Float;
        var var1241: Bool;
        var var1243: Float;
        var areaRelativeTo9: Entity;
        var areaRelativeTo10: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var1259: Float;
        var areaRelativeTo11: Entity;
        var areaRelativeTo12: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var1272: Float;
        var hei5: Float;
        var entityCy9: Int;
        var entityCy10: Float;
        var entityYr4: Float;
        var var1283: Float;
        var entityHei5: Float;
        var var1287: Float;
        var entityHei6: Float;
        var var1291: Float;
        var areaWidPx4: Float;
        var var1305: Float;
        var areaRelativeTo13: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var1312: Float;
        var areaRelativeTo14: Entity;
        var entityCx11: Int;
        var entityCx12: Float;
        var entityXr5: Float;
        var var1323: Float;
        var entityRadius3: Float;
        var var1325: Float;
        var areaWidPx5: Float;
        var var1331: Float;
        var areaRelativeTo15: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var1338: Float;
        var areaRelativeTo16: Entity;
        var entityCx13: Int;
        var entityCx14: Float;
        var entityXr6: Float;
        var var1349: Float;
        var entityRadius4: Float;
        var var1351: Float;
        var areaWidPx6: Float;
        var var1356: Bool;
        var var1358: Float;
        var areaRelativeTo17: Entity;
        var areaRelativeTo18: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var1374: Float;
        var areaRelativeTo19: Entity;
        var areaRelativeTo20: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var1387: Float;
        var hei6: Float;
        var entityCy11: Int;
        var entityCy12: Float;
        var entityYr5: Float;
        var var1398: Float;
        var entityHei7: Float;
        var var1402: Float;
        var entityHei8: Float;
        var var1406: Float;
        var areaHeiPx: Float;
        var var1411: Bool;
        var var1413: Float;
        var areaRelativeTo21: Entity;
        var areaRelativeTo22: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var1429: Float;
        var areaRelativeTo23: Entity;
        var areaRelativeTo24: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var1442: Float;
        var hei7: Float;
        var entityCy13: Int;
        var entityCy14: Float;
        var entityYr6: Float;
        var var1453: Float;
        var entityHei9: Float;
        var var1457: Float;
        var entityHei10: Float;
        var var1461: Float;
        var areaHeiPx2: Float;
        var var1471: Float;
        var areaRelativeTo25: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var1476: Float;
        var areaRelativeTo26: Entity;
        var var1487: Float;
        var areaRelativeTo27: Entity;
        var areaRelativeTo28: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var1501: Float;
        var areaRelativeTo29: Entity;
        var areaRelativeTo30: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var1515: Float;
        var hei8: Float;
        var entityCx15: Int;
        var entityCx16: Float;
        var entityXr7: Float;
        var var1529: Float;
        var entityCy15: Int;
        var entityCy16: Float;
        var entityYr7: Float;
        var var1535: Float;
        var entityHei11: Float;
        var var1539: Float;
        var areaWidPx7: Float;
        var var1553: Float;
        var entityRadius5: Float;
        var var1555: Float;
        var areaWidPx8: Float;
        var var1557: Float;
        var entityRadius6: Float;
        var var1568: Float;
        var areaRelativeTo31: Entity;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var1573: Float;
        var areaRelativeTo32: Entity;
        var entityCx17: Int;
        var entityCx18: Float;
        var entityXr8: Float;
        var var1587: Float;
        var areaWidPx9: Float;
        var var1591: Float;
        var entityRadius7: Float;
        var var1598: Float;
        var areaRelativeTo33: Entity;
        var cx18: Int;
        var cx19: Float;
        var xr10: Float;
        var var1603: Float;
        var areaRelativeTo34: Entity;
        var entityCx19: Int;
        var entityCx20: Float;
        var entityXr9: Float;
        var var1615: Float;
        var areaWidPx10: Float;
        var var1621: Float;
        var entityRadius8: Float;
        var var1626: Bool;
        var var1629: Float;
        var areaRelativeTo35: Entity;
        var areaRelativeTo36: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var1643: Float;
        var areaRelativeTo37: Entity;
        var areaRelativeTo38: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var1657: Float;
        var hei9: Float;
        var entityCy17: Int;
        var entityCy18: Float;
        var entityYr8: Float;
        var var1671: Float;
        var entityHei12: Float;
        var var1675: Float;
        var areaHeiPx3: Float;
        var var1679: Float;
        var entityRadius9: Float;
        var var1684: Bool;
        var var1687: Float;
        var areaRelativeTo39: Entity;
        var areaRelativeTo40: Entity;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var1701: Float;
        var areaRelativeTo41: Entity;
        var areaRelativeTo42: Entity;
        var cy32: Int;
        var cy33: Float;
        var yr17: Float;
        var var1715: Float;
        var hei10: Float;
        var entityCy19: Int;
        var entityCy20: Float;
        var entityYr9: Float;
        var var1729: Float;
        var entityHei13: Float;
        var var1733: Float;
        var areaHeiPx4: Float;
        var var1737: Float;
        var entityRadius10: Float;
        var owner6: Entity;
        var item9: tool.InventItem;
        var var1748: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item10: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsPower2: Dynamic;
        var var1776: Float;
        var typeof4: Type.ValueType;
        var var1905: String;
        var var1788: Array<Float>;
        var var1801: Float;
        var var1810: Float;
        var seed2: Float;
        var var1815: Float;
        var var1828: Float;
        var typeof5: Type.ValueType;
        var var1837: Type.ValueType;
        var var1844: Float;
        var var1862: Float;
        var var1878: Float;
        var seed3: Float;
        var var1886: Float;
        var var1918: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var1971: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        if (this.rod == null) {
            return;
        }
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
            if (this.item == null) {
                var14 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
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
        if (this.first) {
            area = null;
        } else {
            area = this.getAreaBetween(this.prevPow.rod, this.rod);
        }
        var owner2: Entity = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        if (this.item == null) {
            var216 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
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
        th.filterOutIf((__anon_33986).bind(__ClosureCtx_20234.Ctx(var23, area, range, this), _));
        var var35: Array<Entity> = ([] : Array<Entity>);
        for (var42 in th.currents) {
            if (!var42.out) {
                var35.push(var42.e);
            }
        }
        var targets: Array<Entity> = var35;
        for (e in targets) {
            owner3 = this.owner;
            item5 = this.item;
            if (this.item == null) {
                var44 = null;
            } else {
                item6 = this.item;
                if (item6._itemData == null) {
                    dataItem3 = Data.item;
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
                    byId2 = dataItem3.byId;
                    item6._itemData = dataItem3.byId.get(var20);
                }
                var44 = item6._itemData;
            }
            props2 = var44.props;
            propsPower = var44.props.power;
            if (propsPower == null) {
                var279 = 0.0;
            } else {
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
                                if (propsPower == null) {
                                    var385 = null;
                                } else {
                                    var385 = Std.string(propsPower);
                                }
                                var20 = var385.substr(1, 999);
                                var279 = cast(Std.parseInt("0x" + var20), Int);
                            }
                        } else {
                            var55 = propsPower;
                            if (var55.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var295 = var55[0];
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
                                    typeof3 = Type.typeof(var55[0]);
                                    var59 = Type.ValueType.TInt;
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
                                        var346 = var55[0];
                                        var279 = var346 + Math.random() * (var55[1] - var346);
                                    } else {
                                        var361 = var55[0];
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
            var63 = DamageType.Electricity;
            atk.dmgType = var63;
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                owner4 = this.owner;
                owner5 = (cast this.owner : en.Hero);
                item7 = this.item;
                if (this.item == null) {
                    var65 = null;
                } else {
                    item8 = this.item;
                    if (item8._itemData == null) {
                        dataItem4 = Data.item;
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
                        byId3 = dataItem4.byId;
                        item8._itemData = dataItem4.byId.get(var20);
                    }
                    var65 = item8._itemData;
                }
                props3 = var65.props;
                dotDmg = owner5.getDoTValue(item7, var65.props.dps, e, null);
                var422 = cast 3;
                e.setAffectS(91, var422, dotDmg, null);
                if (Std.is(e, en.Mob) && e.cd.fastCheck.exists(10485760)) {
                    Achievements.setAchievement(EAchievement.FEAT_LIGHTNING_WATER_KILL);
                }
            }
        }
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
                rod14 = this.rod;
                if (entity == null) {
                    var471 = 99999.0;
                } else {
                    if (entity == null) {
                        var473 = 99999.0;
                    } else {
                        cx2 = rod14.cx;
                        cx3 = rod14.cx;
                        xr2 = rod14.xr;
                        var478 = cx3 + rod14.xr;
                        entityCx = entity.cx;
                        entityCx2 = entity.cx;
                        entityXr = entity.xr;
                        var483 = var478 - (entityCx2 + entity.xr);
                        cy2 = rod14.cy;
                        cy3 = rod14.cy;
                        yr2 = rod14.yr;
                        var487 = cy3 + rod14.yr;
                        hei2 = rod14.hei;
                        var489 = var487 - 0.020833333333333332 * rod14.hei;
                        entityCy = entity.cy;
                        entityCy2 = entity.cy;
                        entityYr = entity.yr;
                        var493 = entityCy2 + entity.yr;
                        entityHei = entity.hei;
                        var495 = var493 - 0.020833333333333332 * entity.hei;
                        var473 = var483 * var483 + (var489 - var495) * (var489 - var495);
                    }
                    var471 = Math.sqrt(var473);
                }
                if (cast(range, Float) >= var471) {
                    rod15 = this.rod;
                    is2 = Std.is(entity, en.inter.Door);
                    if (!is2 && !Std.is(entity, en.active.EtheralDoorSocle)) {
                        var88 = false;
                    } else {
                        if (rod15._level == null) {
                            var509 = null;
                        } else {
                            var509 = rod15._level.map;
                        }
                        entityCx3 = entity.cx;
                        entityCy3 = entity.cy;
                        if (entityCx3 >= 0 && entityCx3 < var509.wid && entityCy3 >= 0 && entityCy3 < var509.hei) {
                            wid2 = var509.wid;
                            var88 = var509.collisions[entityCx3 + entityCy3 * var509.wid] & 1 != 0;
                        } else {
                            var88 = true;
                        }
                    }
                    if (var88) {
                        entityCx4 = entity.cx;
                        var527 = (entity.cx : Int) - 1;
                        entityCy4 = entity.cy;
                        var539 = rod15.sightCheckCase(var527, entity.cy, false, null) || rod15.sightCheckCase(entity.cx + 1, entity.cy, false, null);
                    } else {
                        cx4 = rod15.cx;
                        cx5 = rod15.cx;
                        xr3 = rod15.xr;
                        var548 = Std.int((cx5 + rod15.xr) * 24.0 / 24.0);
                        cy4 = rod15.cy;
                        cy5 = rod15.cy;
                        yr3 = rod15.yr;
                        var554 = (cy5 + rod15.yr) * 24.0;
                        hei3 = rod15.hei;
                        var561 = Std.int((var554 - rod15.hei * 0.5) / 24.0);
                        entityCx5 = entity.cx;
                        entityCx6 = entity.cx;
                        entityXr2 = entity.xr;
                        var570 = Std.int((entityCx6 + entity.xr) * 24.0 / 24.0);
                        entityCy5 = entity.cy;
                        entityCy6 = entity.cy;
                        entityYr2 = entity.yr;
                        var576 = (entityCy6 + entity.yr) * 24.0;
                        entityHei2 = entity.hei;
                        var583 = Std.int((var576 - entity.hei * 0.5) / 24.0);
                        if (null != null) {
                            var584 = var548;
                            var95 = var561;
                            var96 = var570;
                            var97 = var583;
                            if (rod15._level == null) {
                                var586 = null;
                            } else {
                                var586 = rod15._level.map;
                            }
                            if (var548 >= 0 && var548 < var586.wid && var561 >= 0 && var561 < var586.hei) {
                                if (var548 >= 0 && var548 < var586.wid && var561 >= 0 && var561 < var586.hei) {
                                    wid3 = var586.wid;
                                    var605 = var586.collisions[var548 + var561 * var586.wid] & 1 != 0;
                                } else {
                                    var605 = true;
                                }
                                if (var605) {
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
                            if (!var103) {
                                if (rod15._level == null) {
                                    var672 = null;
                                } else {
                                    var672 = rod15._level.map;
                                }
                                var674 = cast(null, Int);
                                wid6 = var672.wid;
                                var677 = var548 + var561 * var672.wid;
                                if (var677 >= var672.fastSpots.length) {
                                    var105 = false;
                                } else {
                                    fastSpots2 = cast var672.fastSpots;
                                    var106 = var672.fastSpots[var677];
                                    if (var106 != null) {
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
                            if (var105) {
                                if (rod15._level == null) {
                                    var690 = null;
                                } else {
                                    var690 = rod15._level.map;
                                }
                                if (var570 >= 0 && var570 < var690.wid && var583 >= 0 && var583 < var690.hei) {
                                    if (var570 >= 0 && var570 < var690.wid && var583 >= 0 && var583 < var690.hei) {
                                        wid7 = var690.wid;
                                        var712 = var690.collisions[var570 + var583 * var690.wid] & 1 != 0;
                                    } else {
                                        var712 = true;
                                    }
                                    if (var712) {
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
                                if (!var107) {
                                    if (rod15._level == null) {
                                        var781 = null;
                                    } else {
                                        var781 = rod15._level.map;
                                    }
                                    var783 = cast(null, Int);
                                    wid9 = var781.wid;
                                    var786 = var570 + var583 * var781.wid;
                                    if (var786 >= var781.fastSpots.length) {
                                        var108 = false;
                                    } else {
                                        fastSpots3 = cast var781.fastSpots;
                                        var791 = var781.fastSpots[var786];
                                        if (var791 != null) {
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
                                var803 = var583 - var561;
                                var804 = var570 - var548;
                                var806 = (var803 < 0 ? -var803 : var803);
                                var808 = (var804 < 0 ? -var804 : var804);
                                var809 = var806 > var808;
                                if (var806 > var808) {
                                    var584 = var561;
                                    var95 = var548;
                                    var96 = var583;
                                    var97 = var570;
                                }
                                if (var96 < var584) {
                                    var810 = var584;
                                    var584 = var96;
                                    var96 = var810;
                                    var811 = var95;
                                    var95 = var97;
                                    var97 = var811;
                                }
                                var812 = var96 - var584;
                                var813 = var97 - var95;
                                var815 = Math.floor((var97 - var95 < 0 ? -var813 : var813));
                                var819 = Math.floor(var812 / 2.0);
                                var112 = var95;
                                var113 = (var95 < var97 ? 1 : -1);
                                var820 = true;
                                if (var809) {
                                    var115 = var96 + 1;
                                    for (var821 in var584...var115) {
                                        if (rod15._level == null) {
                                            var823 = null;
                                        } else {
                                            var823 = rod15._level.map;
                                        }
                                        if (var112 >= 0 && var112 < var823.wid && var821 >= 0 && var821 < var823.hei) {
                                            if (var112 >= 0 && var112 < var823.wid && var821 >= 0 && var821 < var823.hei) {
                                                wid4 = var823.wid;
                                                var842 = var823.collisions[var112 + var821 * var823.wid] & 1 != 0;
                                            } else {
                                                var842 = true;
                                            }
                                            if (var842) {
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
                                        if (!var121) {
                                            if (rod15._level == null) {
                                                var910 = null;
                                            } else {
                                                var910 = rod15._level.map;
                                            }
                                            var912 = cast(null, Int);
                                            wid11 = var910.wid;
                                            var915 = var112 + var821 * var910.wid;
                                            if (var915 >= var910.fastSpots.length) {
                                                var123 = false;
                                            } else {
                                                fastSpots4 = cast var910.fastSpots;
                                                var920 = var910.fastSpots[var915];
                                                if (var920 != null) {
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
                                        var930 = var819 - var815;
                                        var819 = var930;
                                        if (var930 < 0) {
                                            var112 += var113;
                                            var819 += var812;
                                        }
                                    }
                                } else {
                                    var936 = var96 + 1;
                                    for (var937 in var584...var936) {
                                        if (rod15._level == null) {
                                            var939 = null;
                                        } else {
                                            var939 = rod15._level.map;
                                        }
                                        if (var937 >= 0 && var937 < var939.wid && var112 >= 0 && var112 < var939.hei) {
                                            if (var937 >= 0 && var937 < var939.wid && var112 >= 0 && var112 < var939.hei) {
                                                wid12 = var939.wid;
                                                var961 = var939.collisions[var937 + var112 * var939.wid] & 1 != 0;
                                            } else {
                                                var961 = true;
                                            }
                                            if (var961) {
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
                                        if (!var1030) {
                                            if (rod15._level == null) {
                                                var1032 = null;
                                            } else {
                                                var1032 = rod15._level.map;
                                            }
                                            var1034 = cast(null, Int);
                                            wid14 = var1032.wid;
                                            var1037 = var937 + var112 * var1032.wid;
                                            if (var1037 >= var1032.fastSpots.length) {
                                                var1040 = false;
                                            } else {
                                                fastSpots5 = cast var1032.fastSpots;
                                                var1043 = var1032.fastSpots[var1037];
                                                if (var1043 != null) {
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
                            var1057 = var548;
                            var1058 = var561;
                            var1059 = var570;
                            var1060 = var583;
                            if (false) {
                                var124 = rod15.isPositionEmptyWithoutOneWay;
                            } else {
                                var124 = rod15.isPositionEmpty;
                            }
                            if (var124(var548, var561) && var124(var570, var583)) {
                                var1064 = var583 - var561;
                                var1065 = var570 - var548;
                                var1067 = (var1064 < 0 ? -var1064 : var1064);
                                var1069 = (var1065 < 0 ? -var1065 : var1065);
                                var1070 = var1067 > var1069;
                                if (var1067 > var1069) {
                                    var1057 = var561;
                                    var1058 = var548;
                                    var1059 = var583;
                                    var1060 = var570;
                                }
                                if (var1059 < var1057) {
                                    var1071 = var1057;
                                    var1057 = var1059;
                                    var1059 = var1071;
                                    var1072 = var1058;
                                    var1058 = var1060;
                                    var1060 = var1072;
                                }
                                var1073 = var1059 - var1057;
                                var1074 = var1060 - var1058;
                                var1078 = Math.floor((var1060 - var1058 < 0 ? -var1074 : var1074));
                                var1082 = Math.floor(var1073 / 2.0);
                                var1083 = var1058;
                                var1084 = (var1058 < var1060 ? 1 : -1);
                                var1085 = true;
                                if (var1070) {
                                    var1088 = var1059 + 1;
                                    for (var1089 in var1057...var1088) {
                                        var1090 = var124(var1083, var1089);
                                        if (!var1090) {
                                            var1085 = false;
                                            break;
                                        }
                                        var1092 = var1082 - var1078;
                                        var1082 = var1092;
                                        if (var1092 < 0) {
                                            var1083 += var1084;
                                            var1082 += var1073;
                                        }
                                    }
                                } else {
                                    var1098 = var1059 + 1;
                                    for (var1099 in var1057...var1098) {
                                        var1100 = var124(var1099, var1083);
                                        if (!var1100) {
                                            var1085 = false;
                                            break;
                                        }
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
                if (!var539) {
                    if (this.first) {
                        var1109 = this.isBetween(entity, prevPoint);
                    } else {
                        if (entity.life > 0 && !entity.destroyed) {
                            if (entity.useRectHitbox) {
                                if (area.isCircle) {
                                    if (area.relativeTo == null) {
                                        var1117 = area.x;
                                    } else {
                                        areaRelativeTo = area.relativeTo;
                                        cx6 = areaRelativeTo.cx;
                                        cx7 = areaRelativeTo.cx;
                                        xr4 = areaRelativeTo.xr;
                                        var1124 = (cx7 + areaRelativeTo.xr) * 24.0;
                                        areaRelativeTo2 = area.relativeTo;
                                        var1117 = var1124 + area.x * area.relativeTo.dir;
                                    }
                                    entityCx7 = entity.cx;
                                    entityCx8 = entity.cx;
                                    entityXr3 = entity.xr;
                                    var1135 = (entityCx8 + entity.xr) * 24.0;
                                    entityRadius = entity.radius;
                                    var1137 = var1135 - entity.radius;
                                    areaWidPx = area.widPx;
                                    if (var1117 >= var1137 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        if (area.relativeTo == null) {
                                            var1149 = area.x;
                                        } else {
                                            areaRelativeTo3 = area.relativeTo;
                                            cx8 = areaRelativeTo3.cx;
                                            cx9 = areaRelativeTo3.cx;
                                            xr5 = areaRelativeTo3.xr;
                                            var1156 = (cx9 + areaRelativeTo3.xr) * 24.0;
                                            areaRelativeTo4 = area.relativeTo;
                                            var1149 = var1156 + area.x * area.relativeTo.dir;
                                        }
                                        entityCx9 = entity.cx;
                                        entityCx10 = entity.cx;
                                        entityXr4 = entity.xr;
                                        var1167 = (entityCx10 + entity.xr) * 24.0;
                                        entityRadius2 = entity.radius;
                                        var1169 = var1167 + entity.radius;
                                        areaWidPx2 = area.widPx;
                                        var1180 = var1149 < var1169 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1180 = false;
                                    }
                                    if (var1180) {
                                        if (area.relativeTo == null) {
                                            var1182 = area.y;
                                        } else {
                                            areaRelativeTo5 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                areaRelativeTo6 = area.relativeTo;
                                                cy6 = areaRelativeTo6.cy;
                                                cy7 = areaRelativeTo6.cy;
                                                yr4 = areaRelativeTo6.yr;
                                                var1198 = (cy7 + areaRelativeTo6.yr) * 24.0;
                                                areaRelativeTo7 = area.relativeTo;
                                                var1182 = var1198 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                areaRelativeTo8 = area.relativeTo;
                                                cy8 = areaRelativeTo8.cy;
                                                cy9 = areaRelativeTo8.cy;
                                                yr5 = areaRelativeTo8.yr;
                                                var1211 = (cy9 + areaRelativeTo8.yr) * 24.0;
                                                hei4 = areaRelativeTo8.hei;
                                                var1182 = var1211 - areaRelativeTo8.hei * 0.5 + area.y;
                                            }
                                        }
                                        entityCy7 = entity.cy;
                                        entityCy8 = entity.cy;
                                        entityYr3 = entity.yr;
                                        var1222 = (entityCy8 + entity.yr) * 24.0;
                                        entityHei3 = entity.hei;
                                        var1226 = var1222 - entity.hei * 0.5;
                                        entityHei4 = entity.hei;
                                        var1230 = var1226 - entity.hei * 0.5;
                                        areaWidPx3 = area.widPx;
                                        var1241 = var1182 >= var1230 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1241 = false;
                                    }
                                    if (var1241) {
                                        if (area.relativeTo == null) {
                                            var1243 = area.y;
                                        } else {
                                            areaRelativeTo9 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                areaRelativeTo10 = area.relativeTo;
                                                cy10 = areaRelativeTo10.cy;
                                                cy11 = areaRelativeTo10.cy;
                                                yr6 = areaRelativeTo10.yr;
                                                var1259 = (cy11 + areaRelativeTo10.yr) * 24.0;
                                                areaRelativeTo11 = area.relativeTo;
                                                var1243 = var1259 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                areaRelativeTo12 = area.relativeTo;
                                                cy12 = areaRelativeTo12.cy;
                                                cy13 = areaRelativeTo12.cy;
                                                yr7 = areaRelativeTo12.yr;
                                                var1272 = (cy13 + areaRelativeTo12.yr) * 24.0;
                                                hei5 = areaRelativeTo12.hei;
                                                var1243 = var1272 - areaRelativeTo12.hei * 0.5 + area.y;
                                            }
                                        }
                                        entityCy9 = entity.cy;
                                        entityCy10 = entity.cy;
                                        entityYr4 = entity.yr;
                                        var1283 = (entityCy10 + entity.yr) * 24.0;
                                        entityHei5 = entity.hei;
                                        var1287 = var1283 - entity.hei * 0.5;
                                        entityHei6 = entity.hei;
                                        var1291 = var1287 + entity.hei * 0.5;
                                        areaWidPx4 = area.widPx;
                                        var1109 = var1243 < var1291 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        var1109 = false;
                                    }
                                } else {
                                    if (area.relativeTo == null) {
                                        var1305 = area.x;
                                    } else {
                                        areaRelativeTo13 = area.relativeTo;
                                        cx10 = areaRelativeTo13.cx;
                                        cx11 = areaRelativeTo13.cx;
                                        xr6 = areaRelativeTo13.xr;
                                        var1312 = (cx11 + areaRelativeTo13.xr) * 24.0;
                                        areaRelativeTo14 = area.relativeTo;
                                        var1305 = var1312 + area.x * area.relativeTo.dir;
                                    }
                                    entityCx11 = entity.cx;
                                    entityCx12 = entity.cx;
                                    entityXr5 = entity.xr;
                                    var1323 = (entityCx12 + entity.xr) * 24.0;
                                    entityRadius3 = entity.radius;
                                    var1325 = var1323 - entity.radius;
                                    areaWidPx5 = area.widPx;
                                    if (var1305 >= var1325 - area.widPx * 0.5) {
                                        if (area.relativeTo == null) {
                                            var1331 = area.x;
                                        } else {
                                            areaRelativeTo15 = area.relativeTo;
                                            cx12 = areaRelativeTo15.cx;
                                            cx13 = areaRelativeTo15.cx;
                                            xr7 = areaRelativeTo15.xr;
                                            var1338 = (cx13 + areaRelativeTo15.xr) * 24.0;
                                            areaRelativeTo16 = area.relativeTo;
                                            var1331 = var1338 + area.x * area.relativeTo.dir;
                                        }
                                        entityCx13 = entity.cx;
                                        entityCx14 = entity.cx;
                                        entityXr6 = entity.xr;
                                        var1349 = (entityCx14 + entity.xr) * 24.0;
                                        entityRadius4 = entity.radius;
                                        var1351 = var1349 + entity.radius;
                                        areaWidPx6 = area.widPx;
                                        var1356 = var1331 < var1351 + area.widPx * 0.5;
                                    } else {
                                        var1356 = false;
                                    }
                                    if (var1356) {
                                        if (area.relativeTo == null) {
                                            var1358 = area.y;
                                        } else {
                                            areaRelativeTo17 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                areaRelativeTo18 = area.relativeTo;
                                                cy14 = areaRelativeTo18.cy;
                                                cy15 = areaRelativeTo18.cy;
                                                yr8 = areaRelativeTo18.yr;
                                                var1374 = (cy15 + areaRelativeTo18.yr) * 24.0;
                                                areaRelativeTo19 = area.relativeTo;
                                                var1358 = var1374 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                areaRelativeTo20 = area.relativeTo;
                                                cy16 = areaRelativeTo20.cy;
                                                cy17 = areaRelativeTo20.cy;
                                                yr9 = areaRelativeTo20.yr;
                                                var1387 = (cy17 + areaRelativeTo20.yr) * 24.0;
                                                hei6 = areaRelativeTo20.hei;
                                                var1358 = var1387 - areaRelativeTo20.hei * 0.5 + area.y;
                                            }
                                        }
                                        entityCy11 = entity.cy;
                                        entityCy12 = entity.cy;
                                        entityYr5 = entity.yr;
                                        var1398 = (entityCy12 + entity.yr) * 24.0;
                                        entityHei7 = entity.hei;
                                        var1402 = var1398 - entity.hei * 0.5;
                                        entityHei8 = entity.hei;
                                        var1406 = var1402 - entity.hei * 0.5;
                                        areaHeiPx = area.heiPx;
                                        var1411 = var1358 >= var1406 - area.heiPx * 0.5;
                                    } else {
                                        var1411 = false;
                                    }
                                    if (var1411) {
                                        if (area.relativeTo == null) {
                                            var1413 = area.y;
                                        } else {
                                            areaRelativeTo21 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                areaRelativeTo22 = area.relativeTo;
                                                cy18 = areaRelativeTo22.cy;
                                                cy19 = areaRelativeTo22.cy;
                                                yr10 = areaRelativeTo22.yr;
                                                var1429 = (cy19 + areaRelativeTo22.yr) * 24.0;
                                                areaRelativeTo23 = area.relativeTo;
                                                var1413 = var1429 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                areaRelativeTo24 = area.relativeTo;
                                                cy20 = areaRelativeTo24.cy;
                                                cy21 = areaRelativeTo24.cy;
                                                yr11 = areaRelativeTo24.yr;
                                                var1442 = (cy21 + areaRelativeTo24.yr) * 24.0;
                                                hei7 = areaRelativeTo24.hei;
                                                var1413 = var1442 - areaRelativeTo24.hei * 0.5 + area.y;
                                            }
                                        }
                                        entityCy13 = entity.cy;
                                        entityCy14 = entity.cy;
                                        entityYr6 = entity.yr;
                                        var1453 = (entityCy14 + entity.yr) * 24.0;
                                        entityHei9 = entity.hei;
                                        var1457 = var1453 - entity.hei * 0.5;
                                        entityHei10 = entity.hei;
                                        var1461 = var1457 + entity.hei * 0.5;
                                        areaHeiPx2 = area.heiPx;
                                        var1109 = var1413 < var1461 + area.heiPx * 0.5;
                                    } else {
                                        var1109 = false;
                                    }
                                }
                            } else {
                                if (area.isCircle) {
                                    if (area.relativeTo == null) {
                                        var1471 = area.x;
                                    } else {
                                        areaRelativeTo25 = area.relativeTo;
                                        cx14 = areaRelativeTo25.cx;
                                        cx15 = areaRelativeTo25.cx;
                                        xr8 = areaRelativeTo25.xr;
                                        var1476 = cx15 + areaRelativeTo25.xr;
                                        areaRelativeTo26 = area.relativeTo;
                                        var1471 = var1476 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    if (area.relativeTo == null) {
                                        var1487 = area.y;
                                    } else {
                                        areaRelativeTo27 = area.relativeTo;
                                        if (area.relativeTo.affects[0].length > 0) {
                                            areaRelativeTo28 = area.relativeTo;
                                            cy22 = areaRelativeTo28.cy;
                                            cy23 = areaRelativeTo28.cy;
                                            yr12 = areaRelativeTo28.yr;
                                            var1501 = cy23 + areaRelativeTo28.yr;
                                            areaRelativeTo29 = area.relativeTo;
                                            var1487 = var1501 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            areaRelativeTo30 = area.relativeTo;
                                            cy24 = areaRelativeTo30.cy;
                                            cy25 = areaRelativeTo30.cy;
                                            yr13 = areaRelativeTo30.yr;
                                            var1515 = cy25 + areaRelativeTo30.yr;
                                            hei8 = areaRelativeTo30.hei;
                                            var1487 = var1515 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                        }
                                    }
                                    entityCx15 = entity.cx;
                                    entityCx16 = entity.cx;
                                    entityXr7 = entity.xr;
                                    var1529 = (entityCx16 + entity.xr) * 24.0;
                                    entityCy15 = entity.cy;
                                    entityCy16 = entity.cy;
                                    entityYr7 = entity.yr;
                                    var1535 = (entityCy16 + entity.yr) * 24.0;
                                    entityHei11 = entity.hei;
                                    var1539 = var1535 - entity.hei * 0.5;
                                    areaWidPx7 = area.widPx;
                                    var1553 = area.widPx / 24.0 * 24.0 * 0.5;
                                    entityRadius5 = entity.radius;
                                    var1555 = var1553 + entity.radius;
                                    areaWidPx8 = area.widPx;
                                    var1557 = area.widPx / 24.0;
                                    entityRadius6 = entity.radius;
                                    var1109 = (var1471 - var1529) * (var1471 - var1529) + (var1487 - var1539) * (var1487 - var1539) <= var1555 * (var1557 * 24.0 * 0.5 + entity.radius);
                                } else {
                                    if (area.relativeTo == null) {
                                        var1568 = area.x;
                                    } else {
                                        areaRelativeTo31 = area.relativeTo;
                                        cx16 = areaRelativeTo31.cx;
                                        cx17 = areaRelativeTo31.cx;
                                        xr9 = areaRelativeTo31.xr;
                                        var1573 = cx17 + areaRelativeTo31.xr;
                                        areaRelativeTo32 = area.relativeTo;
                                        var1568 = var1573 * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    entityCx17 = entity.cx;
                                    entityCx18 = entity.cx;
                                    entityXr8 = entity.xr;
                                    var1587 = (entityCx18 + entity.xr) * 24.0;
                                    areaWidPx9 = area.widPx;
                                    var1591 = var1568 - area.widPx * 0.5;
                                    entityRadius7 = entity.radius;
                                    if (var1587 >= var1591 - entity.radius * 0.75) {
                                        if (area.relativeTo == null) {
                                            var1598 = area.x;
                                        } else {
                                            areaRelativeTo33 = area.relativeTo;
                                            cx18 = areaRelativeTo33.cx;
                                            cx19 = areaRelativeTo33.cx;
                                            xr10 = areaRelativeTo33.xr;
                                            var1603 = cx19 + areaRelativeTo33.xr;
                                            areaRelativeTo34 = area.relativeTo;
                                            var1598 = var1603 * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        entityCx19 = entity.cx;
                                        entityCx20 = entity.cx;
                                        entityXr9 = entity.xr;
                                        var1615 = entityCx20 + entity.xr;
                                        areaWidPx10 = area.widPx;
                                        var1621 = var1598 + area.widPx * 0.5;
                                        entityRadius8 = entity.radius;
                                        var1626 = var1615 * 24.0 < var1621 + entity.radius * 0.75;
                                    } else {
                                        var1626 = false;
                                    }
                                    if (var1626) {
                                        if (area.relativeTo == null) {
                                            var1629 = area.y;
                                        } else {
                                            areaRelativeTo35 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                areaRelativeTo36 = area.relativeTo;
                                                cy26 = areaRelativeTo36.cy;
                                                cy27 = areaRelativeTo36.cy;
                                                yr14 = areaRelativeTo36.yr;
                                                var1643 = cy27 + areaRelativeTo36.yr;
                                                areaRelativeTo37 = area.relativeTo;
                                                var1629 = var1643 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                areaRelativeTo38 = area.relativeTo;
                                                cy28 = areaRelativeTo38.cy;
                                                cy29 = areaRelativeTo38.cy;
                                                yr15 = areaRelativeTo38.yr;
                                                var1657 = cy29 + areaRelativeTo38.yr;
                                                hei9 = areaRelativeTo38.hei;
                                                var1629 = var1657 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                            }
                                        }
                                        entityCy17 = entity.cy;
                                        entityCy18 = entity.cy;
                                        entityYr8 = entity.yr;
                                        var1671 = (entityCy18 + entity.yr) * 24.0;
                                        entityHei12 = entity.hei;
                                        var1675 = var1671 - entity.hei * 0.5;
                                        areaHeiPx3 = area.heiPx;
                                        var1679 = var1629 - area.heiPx * 0.5;
                                        entityRadius9 = entity.radius;
                                        var1684 = var1675 >= var1679 - entity.radius * 0.75;
                                    } else {
                                        var1684 = false;
                                    }
                                    if (var1684) {
                                        if (area.relativeTo == null) {
                                            var1687 = area.y;
                                        } else {
                                            areaRelativeTo39 = area.relativeTo;
                                            if (area.relativeTo.affects[0].length > 0) {
                                                areaRelativeTo40 = area.relativeTo;
                                                cy30 = areaRelativeTo40.cy;
                                                cy31 = areaRelativeTo40.cy;
                                                yr16 = areaRelativeTo40.yr;
                                                var1701 = cy31 + areaRelativeTo40.yr;
                                                areaRelativeTo41 = area.relativeTo;
                                                var1687 = var1701 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                areaRelativeTo42 = area.relativeTo;
                                                cy32 = areaRelativeTo42.cy;
                                                cy33 = areaRelativeTo42.cy;
                                                yr17 = areaRelativeTo42.yr;
                                                var1715 = cy33 + areaRelativeTo42.yr;
                                                hei10 = areaRelativeTo42.hei;
                                                var1687 = var1715 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                            }
                                        }
                                        entityCy19 = entity.cy;
                                        entityCy20 = entity.cy;
                                        entityYr9 = entity.yr;
                                        var1729 = (entityCy20 + entity.yr) * 24.0;
                                        entityHei13 = entity.hei;
                                        var1733 = var1729 - entity.hei * 0.5;
                                        areaHeiPx4 = area.heiPx;
                                        var1737 = var1687 + area.heiPx * 0.5;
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
                    owner6 = this.owner;
                    item9 = this.item;
                    if (this.item == null) {
                        var1748 = null;
                    } else {
                        item10 = this.item;
                        if (item10._itemData == null) {
                            dataItem5 = Data.item;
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
                            byId4 = dataItem5.byId;
                            item10._itemData = dataItem5.byId.get(var20);
                        }
                        var1748 = item10._itemData;
                    }
                    props4 = var1748.props;
                    propsPower2 = var1748.props.power;
                    if (propsPower2 == null) {
                        var1776 = 0.0;
                    } else {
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
                                        if (propsPower2 == null) {
                                            var1905 = null;
                                        } else {
                                            var1905 = Std.string(propsPower2);
                                        }
                                        var20 = var1905.substr(1, 999);
                                        var1776 = cast(Std.parseInt("0x" + var20), Int);
                                    }
                                } else {
                                    var1788 = propsPower2;
                                    if (var1788.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var1801 = var1788[0];
                                            if (null == null) {
                                                var1810 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed2 = null.seed;
                                                var1815 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1815;
                                                var1810 = 0.9 + ((Std.int(var1815) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var1828 = var1801 * var1810;
                                            typeof5 = Type.typeof(var1788[0]);
                                            var1837 = Type.ValueType.TInt;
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
                                                var1862 = var1788[0];
                                                var1776 = var1862 + Math.random() * (var1788[1] - var1862);
                                            } else {
                                                var1878 = var1788[0];
                                                seed3 = null.seed;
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
        if (this.item == null) {
            var1918 = null;
        } else {
            var item11: tool.InventItem = this.item;
            if (item11._itemData == null) {
                dataItem6 = Data.item;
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
        if (this.item == null) {
            var1971 = null;
        } else {
            var item12: tool.InventItem = this.item;
            if (item12._itemData == null) {
                dataItem7 = Data.item;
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
        var var8: Float;
        var var11: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        if (this.nextPow != null) {
            var nextPow2: pow.LightningRod = this.nextPow;
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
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
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (!this.first) {
            return;
        }
        var t: Float = 1.0 - (1.0 - this.cd._getRatio(241172480));
        t = t * t * t;
        var cd2: tool.Cooldown = this.cd;
        var var37: Float = (0.15 + 0.2 * t) * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            var12 = true;
        } else {
            var var42: Float = Math.ffloor(var37 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 == null || var42 >= get2.frames || !false) {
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
        var bytesAlignBuffer: hl.Bytes;
        var bytesAlignBuffer2: hl.Bytes;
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
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.first = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var29: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        if (input3.get(inPos3) == 0) {
            this.cdPerUseF = null;
        } else {
            var float: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.cdPerUseF = float;
        }
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var41: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        if (input4.get(inPos4) == 0) {
            this.cdProgressF = null;
        } else {
            var float2: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.cdProgressF = float2;
        }
    }

    public static function __anon_33986(prevPoint: __ClosureCtx_20234, area: Entity): Bool {
        var var5: Float;
        var var71: Float;
        var var77: Float;
        var var90: Float;
        var var25: Bool;
        var var22: LevelMap;
        var areaCx: Int;
        var areaCy: Int;
        var var123: Bool;
        var var132: Int;
        var var145: Int;
        var var154: Int;
        var var167: Int;
        var var168: Int;
        var var35: Int;
        var var36: Int;
        var var37: Int;
        var var170: LevelMap;
        var var28: LevelMap;
        var var43: Bool;
        var var256: LevelMap;
        var var258: Int;
        var var261: Int;
        var var46: Bool;
        var var47: SpotFlags;
        var var266: Int;
        var var272: LevelMap;
        var var41: LevelMap;
        var var50: Bool;
        var var363: LevelMap;
        var var365: Int;
        var var368: Int;
        var var51: Bool;
        var var373: SpotFlags;
        var var377: Int;
        var var382: Bool;
        var var385: Int;
        var var386: Int;
        var var388: Int;
        var var390: Int;
        var var391: Bool;
        var var392: Int;
        var var393: Int;
        var var394: Int;
        var var395: Int;
        var var397: Int;
        var var401: Int;
        var var55: Int;
        var var56: Int;
        var var402: Bool;
        var var58: Int;
        var var405: LevelMap;
        var wid2: Int;
        var var424: Bool;
        var wid3: Int;
        var var438: LevelMap;
        var var444: Array<Int>;
        var var445: Int;
        var var447: Int;
        var var449: Int;
        var var64: Bool;
        var var492: LevelMap;
        var var494: Int;
        var wid4: Int;
        var var497: Int;
        var var66: Bool;
        var fastSpots2: Array<Dynamic>;
        var var502: SpotFlags;
        var var506: Int;
        var var512: Int;
        var var518: Int;
        var var521: LevelMap;
        var wid5: Int;
        var var543: Bool;
        var wid6: Int;
        var var557: LevelMap;
        var var563: Array<Int>;
        var var564: Int;
        var var566: Int;
        var var568: Int;
        var var612: Bool;
        var var614: LevelMap;
        var var616: Int;
        var wid7: Int;
        var var619: Int;
        var var622: Bool;
        var fastSpots3: Array<Dynamic>;
        var var625: SpotFlags;
        var var629: Int;
        var var635: Int;
        var var639: Int;
        var var640: Int;
        var var641: Int;
        var var642: Int;
        var var67: ((Int, Int) -> Bool);
        var var646: Int;
        var var647: Int;
        var var649: Int;
        var var651: Int;
        var var652: Bool;
        var var653: Int;
        var var654: Int;
        var var655: Int;
        var var656: Int;
        var var660: Int;
        var var664: Int;
        var var665: Int;
        var var666: Int;
        var var667: Bool;
        var var670: Int;
        var var672: Bool;
        var var674: Int;
        var var680: Int;
        var var682: Bool;
        var var684: Int;
        var var689: Bool;
        var var706: Float;
        var relativeTo2: Entity;
        var var743: Float;
        var relativeTo3: Entity;
        var var778: Bool;
        var var782: Float;
        var length2: Int;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var848: Bool;
        var var852: Float;
        var length3: Int;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var700: Bool;
        var var923: Float;
        var relativeTo8: Entity;
        var var955: Float;
        var relativeTo9: Entity;
        var var984: Bool;
        var var988: Float;
        var length4: Int;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var1048: Bool;
        var var1052: Float;
        var length5: Int;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var1120: Float;
        var relativeTo14: Entity;
        var var1141: Float;
        var length6: Int;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var1189: Float;
        var var1199: Float;
        var var1232: Float;
        var relativeTo17: Entity;
        var var1268: Float;
        var relativeTo18: Entity;
        var var1300: Bool;
        var var1305: Float;
        var length7: Int;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var1367: Bool;
        var var1372: Float;
        var length8: Int;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var rod2: en.Rod = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, _, __param): __param; }).rod;
        if (area == null) {
            var5 = 99999.0;
        } else {
            if (area == null) {
                var71 = 99999.0;
            } else {
                var77 = rod2.cx + rod2.xr - (area.cx + area.xr);
                var90 = rod2.cy + rod2.yr - 0.020833333333333332 * rod2.hei - (area.cy + area.yr - 0.020833333333333332 * area.hei);
                var71 = var77 * var77 + var90 * var90;
            }
            var5 = Math.sqrt(var71);
        }
        if (!(cast((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, __param, _): __param; }), Float) < var5)) {
            var rod3: en.Rod = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, _, _, __param): __param; }).rod;
            if (!Std.is(area, en.inter.Door) && !Std.is(area, en.active.EtheralDoorSocle)) {
                var25 = false;
            } else {
                if (rod3._level == null) {
                    var22 = null;
                } else {
                    var22 = rod3._level.map;
                }
                areaCx = area.cx;
                areaCy = area.cy;
                var25 = areaCx < 0 || areaCx >= var22.wid || areaCy < 0 || areaCy >= var22.hei || var22.collisions[areaCx + areaCy * var22.wid] & 1 != 0;
            }
            if (var25) {
                var123 = rod3.sightCheckCase(area.cx - 1, area.cy, false, null) || rod3.sightCheckCase(area.cx + 1, area.cy, false, null);
            } else {
                var132 = Std.int((rod3.cx + rod3.xr) * 24.0 / 24.0);
                var145 = Std.int(((rod3.cy + rod3.yr) * 24.0 - rod3.hei * 0.5) / 24.0);
                var154 = Std.int((area.cx + area.xr) * 24.0 / 24.0);
                var167 = Std.int(((area.cy + area.yr) * 24.0 - area.hei * 0.5) / 24.0);
                if (null != null) {
                    var168 = var132;
                    var35 = var145;
                    var36 = var154;
                    var37 = var167;
                    if (rod3._level == null) {
                        var170 = null;
                    } else {
                        var170 = rod3._level.map;
                    }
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
                    if (!var43) {
                        if (rod3._level == null) {
                            var256 = null;
                        } else {
                            var256 = rod3._level.map;
                        }
                        var258 = cast(null, Int);
                        var261 = var132 + var145 * var256.wid;
                        if (var261 >= var256.fastSpots.length) {
                            var46 = false;
                        } else {
                            var47 = var256.fastSpots[var261];
                            if (var47 != null) {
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
                    if (var46) {
                        if (rod3._level == null) {
                            var272 = null;
                        } else {
                            var272 = rod3._level.map;
                        }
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
                        if (!var50) {
                            if (rod3._level == null) {
                                var363 = null;
                            } else {
                                var363 = rod3._level.map;
                            }
                            var365 = cast(null, Int);
                            var368 = var154 + var167 * var363.wid;
                            if (var368 >= var363.fastSpots.length) {
                                var51 = false;
                            } else {
                                var373 = var363.fastSpots[var368];
                                if (var373 != null) {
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
                        var385 = var167 - var145;
                        var386 = var154 - var132;
                        var388 = (var385 < 0 ? -var385 : var385);
                        var390 = (var386 < 0 ? -var386 : var386);
                        var391 = var388 > var390;
                        if (var388 > var390) {
                            var168 = var145;
                            var35 = var132;
                            var36 = var167;
                            var37 = var154;
                        }
                        if (var36 < var168) {
                            var392 = var168;
                            var168 = var36;
                            var36 = var392;
                            var393 = var35;
                            var35 = var37;
                            var37 = var393;
                        }
                        var394 = var36 - var168;
                        var395 = var37 - var35;
                        var397 = Math.floor((var37 - var35 < 0 ? -var395 : var395));
                        var401 = Math.floor(var394 / 2.0);
                        var55 = var35;
                        var56 = (var35 < var37 ? 1 : -1);
                        var402 = true;
                        if (var391) {
                            var58 = var36 + 1;
                            for (var403 in var168...var58) {
                                if (rod3._level == null) {
                                    var405 = null;
                                } else {
                                    var405 = rod3._level.map;
                                }
                                if (var55 >= 0 && var55 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                    if (var55 >= 0 && var55 < var405.wid && var403 >= 0 && var403 < var405.hei) {
                                        wid2 = var405.wid;
                                        var424 = var405.collisions[var55 + var403 * var405.wid] & 1 != 0;
                                    } else {
                                        var424 = true;
                                    }
                                    if (var424) {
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
                                if (!var64) {
                                    if (rod3._level == null) {
                                        var492 = null;
                                    } else {
                                        var492 = rod3._level.map;
                                    }
                                    var494 = cast(null, Int);
                                    wid4 = var492.wid;
                                    var497 = var55 + var403 * var492.wid;
                                    if (var497 >= var492.fastSpots.length) {
                                        var66 = false;
                                    } else {
                                        fastSpots2 = var492.fastSpots;
                                        var502 = var492.fastSpots[var497];
                                        if (var502 != null) {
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
                                var512 = var401 - var397;
                                var401 = var512;
                                if (var512 < 0) {
                                    var55 += var56;
                                    var401 += var394;
                                }
                            }
                        } else {
                            var518 = var36 + 1;
                            for (var519 in var168...var518) {
                                if (rod3._level == null) {
                                    var521 = null;
                                } else {
                                    var521 = rod3._level.map;
                                }
                                if (var519 >= 0 && var519 < var521.wid && var55 >= 0 && var55 < var521.hei) {
                                    if (var519 >= 0 && var519 < var521.wid && var55 >= 0 && var55 < var521.hei) {
                                        wid5 = var521.wid;
                                        var543 = var521.collisions[var519 + var55 * var521.wid] & 1 != 0;
                                    } else {
                                        var543 = true;
                                    }
                                    if (var543) {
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
                                if (!var612) {
                                    if (rod3._level == null) {
                                        var614 = null;
                                    } else {
                                        var614 = rod3._level.map;
                                    }
                                    var616 = cast(null, Int);
                                    wid7 = var614.wid;
                                    var619 = var519 + var55 * var614.wid;
                                    if (var619 >= var614.fastSpots.length) {
                                        var622 = false;
                                    } else {
                                        fastSpots3 = var614.fastSpots;
                                        var625 = var614.fastSpots[var619];
                                        if (var625 != null) {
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
                    var639 = var132;
                    var640 = var145;
                    var641 = var154;
                    var642 = var167;
                    if (false) {
                        var67 = rod3.isPositionEmptyWithoutOneWay;
                    } else {
                        var67 = rod3.isPositionEmpty;
                    }
                    if (var67(var132, var145) && var67(var154, var167)) {
                        var646 = var167 - var145;
                        var647 = var154 - var132;
                        var649 = (var646 < 0 ? -var646 : var646);
                        var651 = (var647 < 0 ? -var647 : var647);
                        var652 = var649 > var651;
                        if (var649 > var651) {
                            var639 = var145;
                            var640 = var132;
                            var641 = var167;
                            var642 = var154;
                        }
                        if (var641 < var639) {
                            var653 = var639;
                            var639 = var641;
                            var641 = var653;
                            var654 = var640;
                            var640 = var642;
                            var642 = var654;
                        }
                        var655 = var641 - var639;
                        var656 = var642 - var640;
                        var660 = Math.floor((var642 - var640 < 0 ? -var656 : var656));
                        var664 = Math.floor(var655 / 2.0);
                        var665 = var640;
                        var666 = (var640 < var642 ? 1 : -1);
                        var667 = true;
                        if (var652) {
                            var670 = var641 + 1;
                            for (var671 in var639...var670) {
                                var672 = var67(var665, var671);
                                if (!var672) {
                                    var667 = false;
                                    break;
                                }
                                var674 = var664 - var660;
                                var664 = var674;
                                if (var674 < 0) {
                                    var665 += var666;
                                    var664 += var655;
                                }
                            }
                        } else {
                            var680 = var641 + 1;
                            for (var681 in var639...var680) {
                                var682 = var67(var681, var665);
                                if (!var682) {
                                    var667 = false;
                                    break;
                                }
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
            if (area.life > 0 && !area.destroyed) {
                if (area.useRectHitbox) {
                    if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).isCircle) {
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var706 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            relativeTo2 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var706 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        if (var706 >= (area.cx + area.xr) * 24.0 - area.radius - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var743 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                            } else {
                                relativeTo3 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var743 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                            }
                            var778 = var743 < (area.cx + area.xr) * 24.0 + area.radius + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var778 = false;
                        }
                        if (var778) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var782 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                length2 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length2 > 0) {
                                    relativeTo4 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var782 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    relativeTo5 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var782 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var848 = var782 >= (area.cy + area.yr) * 24.0 - area.hei * 0.5 - area.hei * 0.5 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var848 = false;
                        }
                        if (var848) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var852 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                length3 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length3 > 0) {
                                    relativeTo6 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var852 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    relativeTo7 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var852 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var700 = var852 < (area.cy + area.yr) * 24.0 - area.hei * 0.5 + area.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var700 = false;
                        }
                    } else {
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var923 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            relativeTo8 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var923 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        if (var923 >= (area.cx + area.xr) * 24.0 - area.radius - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var955 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                            } else {
                                relativeTo9 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var955 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                            }
                            var984 = var955 < (area.cx + area.xr) * 24.0 + area.radius + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5;
                        } else {
                            var984 = false;
                        }
                        if (var984) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var988 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                length4 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length4 > 0) {
                                    relativeTo10 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var988 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    relativeTo11 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var988 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var1048 = var988 >= (area.cy + area.yr) * 24.0 - area.hei * 0.5 - area.hei * 0.5 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).heiPx * 0.5;
                        } else {
                            var1048 = false;
                        }
                        if (var1048) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1052 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                length5 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length5 > 0) {
                                    relativeTo12 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1052 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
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
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var1120 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            relativeTo14 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var1120 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var1141 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                        } else {
                            length6 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                            if (length6 > 0) {
                                relativeTo15 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var1141 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                relativeTo16 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var1141 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            }
                        }
                        var1189 = (area.cx + area.xr) * 24.0;
                        var1199 = (area.cy + area.yr) * 24.0 - area.hei * 0.5;
                        var700 = (var1120 - var1189) * (var1120 - var1189) + (var1141 - var1199) * (var1141 - var1199) <= ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 + area.radius) * ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx / 24.0 * 24.0 * 0.5 + area.radius);
                    } else {
                        if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                            var1232 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                        } else {
                            relativeTo17 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                            var1232 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                        }
                        if ((area.cx + area.xr) * 24.0 >= var1232 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5 - area.radius * 0.75) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1268 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x;
                            } else {
                                relativeTo18 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                var1268 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).x * (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.dir;
                            }
                            var1300 = (area.cx + area.xr) * 24.0 < var1268 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).widPx * 0.5 + area.radius * 0.75;
                        } else {
                            var1300 = false;
                        }
                        if (var1300) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1305 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                length7 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length7 > 0) {
                                    relativeTo19 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1305 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
                                    relativeTo20 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1305 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                }
                            }
                            var1367 = (area.cy + area.yr) * 24.0 - area.hei * 0.5 >= var1305 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).heiPx * 0.5 - area.radius * 0.75;
                        } else {
                            var1367 = false;
                        }
                        if (var1367) {
                            if ((switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo == null) {
                                var1372 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                            } else {
                                length8 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.affects[0].length;
                                if (length8 > 0) {
                                    relativeTo21 = (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo;
                                    var1372 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).relativeTo.hei * 0.5 + (switch (prevPoint) { case __ClosureCtx_20234.Ctx(_, __param, _, _): __param; }).y;
                                } else {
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
