// This file has been completely decompiled.
package tool.skill;

import libs.Process;
import level.LevelAudio.Event;
class OldSkill extends Process {
    public var id: String;
    public var owner: Entity;
    public var chargeF: Float;
    public var chargeMaxF: Float;
    public var chargeMul: Float;
    public var coolDownF: Float;
    public var coolDownMaxF: Float;
    public var cooldownSpeedMul: Float;
    public var lockControlsAfterUseS: Float;
    public var sfxCharge: hxd.res.Sound;
    public var sfxRelease: hxd.res.Sound;
    public var sfxHit: hxd.res.Sound;
    public var hitFrame: Int;
    public var fxStartFrame: Null<Int>;
    public var attackAnimDone: Bool;
    public var fxDone: Bool;
    public var fxAnimStartF: Float;
    public var hasDynamicCharge: Bool;
    public var canMoveDuringCharge: Bool;
    public var ignoreUnconsciousness: Bool;
    public var ignoreInterrupt: Bool;
    public var startCooldownAutomatically: Bool;
    public var data: Null<Int>;
    public var active: Bool;
    public var sfxCustom: hxd.res.Sound;

    public function new(id: String, e: Entity, cb: ((Float) -> Void)) {
        this.active = true;
        this.startCooldownAutomatically = true;
        this.ignoreInterrupt = false;
        this.ignoreUnconsciousness = false;
        this.canMoveDuringCharge = false;
        this.hasDynamicCharge = false;
        this.fxAnimStartF = 99.0;
        this.fxDone = false;
        this.attackAnimDone = false;
        this.hitFrame = 0;
        this.lockControlsAfterUseS = 0.0;
        this.cooldownSpeedMul = 1.0;
        this.coolDownMaxF = 0.0;
        this.coolDownF = 0.0;
        this.chargeMul = 1.0;
        this.chargeMaxF = -1.0;
        this.chargeF = -1.0;
        super(pr.Game.ME);
        this.id = id;
        this.owner = e;
        if (cb != null) {
            this.dynOnExecute = cb;
        }
    }

    public function useSoundsFromMob(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }): Void {
        if (inf.sfxCharge != null) {
            var load2: hxd.res.Any = hxd.Res.load(inf.sfxCharge);
            this.sfxCharge = load2.toSound();
        }
        if (inf.sfxRelease != null) {
            var load3: hxd.res.Any = hxd.Res.load(inf.sfxRelease);
            this.sfxRelease = load3.toSound();
        }
        if (inf.sfxHit != null) {
            var load4: hxd.res.Any = hxd.Res.load(inf.sfxHit);
            this.sfxHit = load4.toSound();
        }
    }

    public function useSoundsFromWeapon(inf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (inf.sfxCharge != null) {
            var load2: hxd.res.Any = hxd.Res.load(inf.sfxCharge);
            this.sfxCharge = load2.toSound();
        }
        if (inf.sfxRelease != null) {
            var load3: hxd.res.Any = hxd.Res.load(inf.sfxRelease);
            this.sfxRelease = load3.toSound();
        }
        if (inf.sfxHit != null) {
            var load4: hxd.res.Any = hxd.Res.load(inf.sfxHit);
            this.sfxHit = load4.toSound();
        }
    }

    public override function toString(): String {
        return this.id;
    }

    public function setTimers(chargeSec: Float, cdSec: Float, lockAfter: Null<Float> = 0.0): Void {
        this.chargeF = -1.0;
        this.chargeMaxF = super.secToFrames(chargeSec);
        this.coolDownF = 0.0;
        this.coolDownMaxF = super.secToFrames(cdSec);
        this.lockControlsAfterUseS = cast(lockAfter, Float);
    }

    public function getTimersState(): { var chargeF: Float; var coolDownF: Float; } {
        return { chargeF: this.chargeF, coolDownF: this.coolDownF };
    }

    public function setTimersState(s: { var chargeF: Float; var coolDownF: Float; }): Void {
        if (s != null) {
            this.chargeF = s.chargeF;
            this.coolDownF = s.coolDownF;
        }
    }

    public function setChargeMul(mul: Float): Void {
        this.chargeMul = mul;
    }

    public function setCooldownMul(mul: Float): Void {
        this.cooldownSpeedMul = mul;
    }

    public function useWeaponSkillInfos(inf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (inf == null) {
            return;
        }
        this.setTimers(inf.charge, inf.coolDown, inf.lockCtrlAfter);
        this.hitFrame = inf.hitFrame * 2;
        var var19: Null<Int>;
        if (inf.fxProps != null && inf.fxProps.fxStartFrame != null) {
            var19 = (cast(inf.fxProps.fxStartFrame, Int) : Int) * 2;
        } else {
            var19 = this.hitFrame;
        }
        this.fxStartFrame = var19;
        this.hasDynamicCharge = inf.dynamicCharge != 0;
        this.useSoundsFromWeapon(inf);
    }

    public function useMobSkillInfos(inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, speedMul: Float): Void {
        if (inf == null) {
            return;
        }
        this.id = inf.id;
        this.setTimers(inf.charge, inf.coolDown, inf.lockAiAfter);
        this.hitFrame = inf.hitFrame * 2;
        this.useSoundsFromMob(inf);
    }

    public function useActiveItem(ii: tool.InventItem): Void {
        var var9: String;
        if (ii._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iiKind: tool.InventItemKind = ii.kind;
            switch (iiKind) {
                case Weapon(enumParam78):
                    var9 = enumParam78;
                case Active(enumParam79):
                    var9 = enumParam79;
                case Talisman(enumParam80):
                    var9 = enumParam80;
                case BagItem(enumParam81):
                    var9 = enumParam81;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam82):
                    var9 = enumParam82;
                case PreciousLoot(enumParam83):
                    var9 = enumParam83;
                case Meta(enumParam84):
                    var9 = enumParam84;
                case Perk(enumParam85):
                    var9 = enumParam85;
                case Skin(enumParam86):
                    var9 = enumParam86;
                case Head(enumParam87):
                    var9 = enumParam87;
                case Aspect(enumParam88):
                    var9 = enumParam88;
                case BossRushStatueUnlock(enumParam89):
                    var9 = enumParam89;
            }
            ii._itemData = dataItem.byId.get(var9);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = ii._itemData;
        if ((cast this.owner : en.Hero) != null && Std.is((cast this.owner : en.Hero), en.hero.Richter)) {
            this.setTimers(0.0, 0.0, null);
        } else {
            var var20: Bool;
            if ((cast this.owner : en.Hero) != null && (cast this.owner : en.Hero).inventory.hasItem("ASP_Tinker")) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var iiKind2: tool.InventItemKind;
                iiKind2 = ii.kind;
                switch (iiKind2) {
                    case Weapon(enumParam90):
                        var9 = enumParam90;
                    case Active(enumParam91):
                        var9 = enumParam91;
                    case Talisman(enumParam92):
                        var9 = enumParam92;
                    case BagItem(enumParam93):
                        var9 = enumParam93;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam94):
                        var9 = enumParam94;
                    case PreciousLoot(enumParam95):
                        var9 = enumParam95;
                    case Meta(enumParam96):
                        var9 = enumParam96;
                    case Perk(enumParam97):
                        var9 = enumParam97;
                    case Skin(enumParam98):
                        var9 = enumParam98;
                    case Head(enumParam99):
                        var9 = enumParam99;
                    case Aspect(enumParam100):
                        var9 = enumParam100;
                    case BossRushStatueUnlock(enumParam101):
                        var9 = enumParam101;
                }
                var20 = (cast dataItem2.byId.get(var9) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).group == 0;
            } else {
                var20 = false;
            }
            if (var20) {
                this.setTimers(0.0, 1.0, null);
            } else {
                this.setTimers(0.0, ii.getActiveCooldown(this.owner.brutalityTier, this.owner.tacticTier, this.owner.survivalTier), null);
            }
        }
    }

    public function prepare(data: Null<Int>): Bool {
        if (!this.isReady()) {
            return false;
        }
        this.data = data;
        this.attackAnimDone = false;
        this.fxDone = false;
        this.fxAnimStartF = 999.0;
        if (this.chargeMaxF <= 0.0) {
            if (Std.is(this.owner, en.Mob)) {
                (cast this.owner : en.Mob).lockAiS(0.2);
            }
            this.dynOnChargeStart();
            this.execute(null);
        } else {
            this.chargeF = this.chargeMaxF * this.chargeMul;
            if (Std.is(this.owner, en.Mob)) {
                (cast this.owner : en.Mob).lockAiS(0.2);
            }
            this.dynOnChargeStart();
        }
        return true;
    }

    public function execute(ratio: Null<Float> = 1.0): Void {
        if (!this.attackAnimDone) {
            this.attackAnimDone = true;
            this.dynOnAttackAnim();
        }
        if (!this.fxDone) {
            this.fxDone = true;
            this.dynOnFxFrame();
        }
        this.resetCharge();
        if (this.startCooldownAutomatically) {
            this.startCooldown(null);
        }
        this.dynOnExecute(cast(ratio, Float));
        if (this.lockControlsAfterUseS > 0.0) {
            if (Std.is(this.owner, en.Hero)) {
                (cast this.owner : en.Hero).lockControlFromSkill(this.lockControlsAfterUseS);
            }
            if (Std.is(this.owner, en.Mob)) {
                (cast this.owner : en.Mob).lockAiS(this.lockControlsAfterUseS);
            }
        } else {
            if (Std.is(this.owner, en.Hero)) {
                (cast this.owner : en.Hero).cancelSkillControlLock();
            }
        }
    }

    public function interrupt(): Void {
        if (!(0.0 < this.chargeF) || this.ignoreInterrupt) {
            return;
        }
        var r: Float;
        if (this.chargeF <= 0.01) {
            r = 1.0;
        } else {
            var var24: Float = 1.0 - this.chargeF / (this.chargeMaxF * this.chargeMul);
            r = (var24 < 0.0 ? 0.0 : (var24 > 1.0 ? 1.0 : var24));
        }
        this.resetCharge();
        this.startCooldown(null);
        if (this.owner != null && this.owner.spr != null) {
            if (this.owner.affects[23].length <= 0) {
                this.owner.spr.get_anim().stopWithStateAnims();
            }
        }
        this.dynOnInterrupt(r);
    }

    public function startCooldown(overrideSec: Null<Float> = -1.0): Void {
        var var7: Float;
        if (cast(overrideSec, Float) > 0.0) {
            var7 = super.secToFrames(cast(overrideSec, Float));
        } else {
            var7 = this.coolDownMaxF;
        }
        this.coolDownF = var7;
    }

    public function resetCoolDown(): Void {
        if (this.coolDownF > 0.0) {
            this.coolDownF = 0.0;
            this.dynOnCoolDownComplete();
        }
    }

    public function resetCharge(): Void {
        this.chargeF = -1.0;
    }

    public function playSfx(sfx: hxd.res.Sound, holdCond: (Void -> Bool), loop: Bool, fadeOutTime: Float, volume: Float, pitch: Null<Float>): Void {
        if (sfx == null) {
            return;
        }
        var var21: Bool;
        if (this.owner != null && !Std.is(this.owner, en.Hero)) {
            if (Std.is(this.owner, en.Mob)) {
                var owner2: en.Mob;
                owner2 = (cast this.owner : en.Mob);
                if (owner2._infos == null) {
                    owner2._infos = Data.mob.byId.get(owner2.type);
                }
                var21 = cast(owner2._infos.props.dontSpatialiseSounds, Bool);
            } else {
                var21 = false;
            }
        } else {
            var21 = true;
        }
        var e: Event;
        if (var21) {
            e = pr.Game.ME.curLevel.lAudio.playEvent(sfx, volume, pitch, null);
        } else {
            if (holdCond != null) {
                e = pr.Game.ME.curLevel.lAudio.playEventOn(sfx, this.owner, volume, pitch, null);
            } else {
                var owner4: Entity;
                owner4 = this.owner;
                var owner3: Entity;
                owner3 = this.owner;
                e = pr.Game.ME.curLevel.lAudio.playEventAt(sfx, (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, volume, pitch, null);
            }
        }
        if (holdCond != null) {
            e.holdWhile(holdCond, loop, fadeOutTime, null);
        }
    }

    public function playChargeSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        if (holdCond == null && this.owner != null && Std.is(this.owner, en.Mob)) {
            holdCond = function(): Bool {
        var arg0Owner: Entity = this.owner;
        return arg0Owner.life > 0 && !arg0Owner.destroyed && this.chargeF > 0.0;
    };
            fadeOutTime = 0.1;
        }
        if (fadeOutTime == 0.0) {
            var var18: Float;
            if (this.sfxCharge == null) {
                var18 = 0.0;
            } else {
                var18 = this.sfxCharge.getData().get_duration();
            }
            fadeOutTime = var18;
        }
        this.playSfx(this.sfxCharge, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function playReleaseSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        this.playSfx(this.sfxRelease, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function playHitSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        this.playSfx(this.sfxHit, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function playCustomSfx(volume: Null<Float> = 1.0, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Float = 0.0, pitch: Null<Float> = null): Void {
        this.playSfx(this.sfxCustom, holdCond, loop, fadeOutTime, cast(volume, Float), pitch);
    }

    public function isReady(): Bool {
        return (!this.dynHasCooldown() || !(0.0 < this.coolDownF)) && !(0.0 < this.chargeF) && this.active;
    }

    public function isCharging(): Bool {
        return this.chargeF > 0.0;
    }

    public override function update(): Void {
        super.update();
        if (this.owner.destroyed) {
            this.destroyed = true;
            return;
        }
        var var34: Bool;
        if (this.owner.life <= 0) {
            if (Std.is(this.owner, en.Mob)) {
                var owner2: en.Mob;
                owner2 = (cast this.owner : en.Mob);
                var34 = !(owner2.cd != null && owner2.cd.fastCheck.exists(46137344));
            } else {
                var34 = true;
            }
        } else {
            var34 = false;
        }
        if (var34) {
            this.resetCoolDown();
            this.resetCharge();
            return;
        }
        if (!this.ignoreUnconsciousness && this.owner.isUnconscious() && this.chargeF > 0.0) {
            this.interrupt();
            this.coolDownF *= 0.5;
        }
        if (this.chargeF > 0.0) {
            if (!this.canMoveDuringCharge) {
                if (Std.is(this.owner, en.Mob)) {
                    (cast this.owner : en.Mob).lockAiS(0.2);
                } else {
                    if (Std.is(this.owner, en.Hero)) {
                        (cast this.owner : en.Hero).lockControlFromSkill(0.085);
                    }
                }
            }
            if (this.owner.affects[9].length <= 0) {
                if (this.owner.affects[23].length <= 0) {
                    var oldCharge: Float;
                    oldCharge = this.chargeF - this.tmod * this.getCastSpeed();
                    this.chargeF = oldCharge;
                    if (!this.attackAnimDone && this.hitFrame >= this.chargeF) {
                        this.attackAnimDone = true;
                        this.dynOnAttackAnim();
                        var var79: Float;
                        var79 = this.chargeMaxF - this.chargeF;
                        var chargeMaxF2: Float;
                        chargeMaxF2 = this.chargeMaxF;
                        var var20: Float;
                        if (var79 < 0.0) {
                            var20 = 0.0;
                        } else {
                            if (chargeMaxF2 < var79) {
                                var20 = chargeMaxF2;
                            } else {
                                var20 = var79;
                            }
                        }
                        this.fxAnimStartF = var20;
                    }
                    if (this.fxStartFrame != null && !this.fxDone && this.hitFrame - (cast(this.fxStartFrame, Int) : Int) >= this.chargeF) {
                        this.fxDone = true;
                        this.dynOnFxFrame();
                    }
                    var var93: Float;
                    if (this.chargeF <= 0.01) {
                        var93 = 1.0;
                    } else {
                        var var99: Float;
                        var99 = 1.0 - this.chargeF / (this.chargeMaxF * this.chargeMul);
                        var93 = (var99 < 0.0 ? 0.0 : (var99 > 1.0 ? 1.0 : var99));
                    }
                    this.dynOnCharging(var93);
                    if (this.chargeF <= 0.0 && oldCharge == this.chargeF) {
                        if (this.hasDynamicCharge) {
                            this.chargeF = 0.01;
                        } else {
                            this.dynOnChargeComplete();
                            this.execute(null);
                        }
                    }
                }
            }
        }
        if (this.coolDownF > 0.0) {
            this.coolDownF -= this.tmod * this.getCooldownSpeed();
            if (this.coolDownF < 0.0) {
                this.coolDownF = 0.0;
                this.dynOnCoolDownComplete();
            }
        }
    }

    public function getCastSpeed(): Float {
        var var1: Float;
        if (this.owner.affects[133].length > 0) {
            if (Std.is(this.owner, en.Mob)) {
                var1 = (cast this.owner : en.Mob).get_slowFactor();
            } else {
                var1 = 1.0;
            }
        } else {
            var1 = 1.0;
        }
        var var11: Float;
        if (this.owner.affects[85].length > 0 && Std.is(this.owner, en.Mob)) {
            var11 = pow.Taunt.CASTSPEEDMULT;
        } else {
            var11 = 1.0;
        }
        var var30: Float = var1 * var11;
        var var41: Float;
        if (this.owner.affects[10].length > 0) {
            var41 = cast 2;
        } else {
            var41 = 1.0;
        }
        return var30 / var41 * (this.owner.affects[24].length > 0 ? 0.05 : 1.0);
    }

    public function getCooldownSpeed(): Float {
        var var1: Float;
        if (this.owner.affects[85].length > 0 && Std.is(this.owner, en.Mob)) {
            var1 = pow.Taunt.COOLDOWNSPEEDMULT;
        } else {
            var1 = 1.0;
        }
        return var1 * this.cooldownSpeedMul;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.dynOnChargeStart = null;
        this.dynOnCharging = null;
        this.dynOnChargeComplete = null;
        this.dynOnExecute = null;
        this.dynOnCoolDownComplete = null;
        this.dynOnAttackAnim = null;
        this.dynOnFxFrame = null;
        this.dynOnInterrupt = null;
    }

    public dynamic function dynOnChargeStart(): Void {
    }

    public dynamic function dynOnCharging(ratio: Float): Void {
    }

    public dynamic function dynOnChargeComplete(): Void {
    }

    public dynamic function dynOnExecute(ratio: Float): Void {
    }

    public dynamic function dynOnCoolDownComplete(): Void {
    }

    public dynamic function dynOnAttackAnim(): Void {
    }

    public dynamic function dynOnFxFrame(): Void {
    }

    public dynamic function dynOnInterrupt(ratio: Float): Void {
    }

    public dynamic function dynHasCooldown(): Bool {
        return true;
    }

    public dynamic function onSetCooldown(f: Float): Void {
    }
}
