// This file has been completely decompiled.
package tool.weap.sh;

import ui.HUD;
import tool.Cooldown.Weapon;
import en.Active;
class HoldShield extends tool.weap.BaseShield {
    public var shieldFrames: Float;
    public var parriedOnce: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        var var11: String;
        super(o, i);
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam37):
                    var11 = enumParam37;
                case Active(enumParam38):
                    var11 = enumParam38;
                case Talisman(enumParam39):
                    var11 = enumParam39;
                case BagItem(enumParam40):
                    var11 = enumParam40;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam41):
                    var11 = enumParam41;
                case PreciousLoot(enumParam42):
                    var11 = enumParam42;
                case Meta(enumParam43):
                    var11 = enumParam43;
                case Perk(enumParam44):
                    var11 = enumParam44;
                case Skin(enumParam45):
                    var11 = enumParam45;
                case Head(enumParam46):
                    var11 = enumParam46;
                case Aspect(enumParam47):
                    var11 = enumParam47;
                case BossRushStatueUnlock(enumParam48):
                    var11 = enumParam48;
            }
            item2._itemData = dataItem.byId.get(var11);
        }
        this.shieldFrames = cast(item2._itemData.props.duration, Float) * 30.0;
        this.holdAnimId = "blockHoldShield";
        this.parryAnimId = "blockEndHoldShield";
        this.addFrames(0.0);
    }

    public override function onShieldChargeStart(): Void {
        var var10: String;
        var cdInst: tool.Cooldown.CdInst;
        super.onShieldChargeStart();
        this.parriedOnce = false;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam73):
                    var10 = enumParam73;
                case Active(enumParam74):
                    var10 = enumParam74;
                case Talisman(enumParam75):
                    var10 = enumParam75;
                case BagItem(enumParam76):
                    var10 = enumParam76;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam77):
                    var10 = enumParam77;
                case PreciousLoot(enumParam78):
                    var10 = enumParam78;
                case Meta(enumParam79):
                    var10 = enumParam79;
                case Perk(enumParam80):
                    var10 = enumParam80;
                case Skin(enumParam81):
                    var10 = enumParam81;
                case Head(enumParam82):
                    var10 = enumParam82;
                case Aspect(enumParam83):
                    var10 = enumParam83;
                case BossRushStatueUnlock(enumParam84):
                    var10 = enumParam84;
            }
            item3._itemData = dataItem.byId.get(var10);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1480589312);
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var52: Float = Math.ffloor(cast(inf.props.castTime, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(1482686464);
        if (get3 == null || !(var52 < get3.frames) || !false) {
            if (var52 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    ownerCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    ownerCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var52;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1482686464, var52);
                    ownerCd2.fastCheck.set(1482686464, cdInst);
                    ownerCd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        var var30: Bool;
        var var14: Bool;
        var var38: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var54: Bool;
        super.onOwnerAttackResultReceived(a);
        if (a.hitResult == HitResult.Block && this.owner != null) {
            var owner2: en.Hero = this.owner;
            var30 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var30 = false;
        }
        if (var30) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var33: Float = 0.1 * this.owner.cd.baseFps;
            if (ownerCd.fastCheck.exists(1484783616)) {
                var14 = true;
            } else {
                var38 = Math.ffloor(var33 * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(1484783616);
                if (get2 == null || !(var38 < get2.frames) || !false) {
                    if (var38 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var38;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1484783616, var38);
                            ownerCd.fastCheck.set(1484783616, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            var54 = !var14;
        } else {
            var54 = false;
        }
        if (var54) {
            super.playHitSfx(null, null, false, null, null);
            if (!this.parriedOnce) {
                this.owner._level.fx.shieldWarning(this.owner, 26367, 1.0);
            }
            this.parriedOnce = true;
        }
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String;
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam34):
                        var11 = enumParam34;
                    case Active(enumParam35):
                        var11 = enumParam35;
                    case Talisman(enumParam36):
                        var11 = enumParam36;
                    case BagItem(enumParam37):
                        var11 = enumParam37;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam38):
                        var11 = enumParam38;
                    case PreciousLoot(enumParam39):
                        var11 = enumParam39;
                    case Meta(enumParam40):
                        var11 = enumParam40;
                    case Perk(enumParam41):
                        var11 = enumParam41;
                    case Skin(enumParam42):
                        var11 = enumParam42;
                    case Head(enumParam43):
                        var11 = enumParam43;
                    case Aspect(enumParam44):
                        var11 = enumParam44;
                    case BossRushStatueUnlock(enumParam45):
                        var11 = enumParam45;
                }
                item2._itemData = dataItem.byId.get(var11);
            }
            this.addFrames(cast(item2._itemData.props.bonus, Float) * 30.0);
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
    }

    public function getRatioLoss(): Float {
        if (this.parriedOnce) {
            return 1.0;
        }
        return cast(this.itemInf.props.prct, Float);
    }

    public override function onShieldHolding(ratio: Float): Void {
        var var54: Bool;
        var var14: Bool;
        var var68: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var84: Bool;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var30: String;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ownerCd2: tool.Cooldown;
        var var122: Float;
        var var126: Bool;
        var var131: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var156: Float;
        var ownerCd3: tool.Cooldown;
        var var173: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var196: Float;
        var int: Float;
        var ownerCd4: tool.Cooldown;
        var var209: Float;
        var var44: Bool;
        var var216: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var236: Bool;
        var var241: Float;
        var var248: Float;
        var var254: Float;
        var var262: Float;
        var var266: Float;
        var var48: Float;
        var ownerCd5: tool.Cooldown;
        var var309: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        super.onShieldHolding(ratio);
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            var54 = !(owner2.life > 0 && !owner2.destroyed);
        } else {
            var54 = true;
        }
        if (var54) {
            return;
        }
        if (ratio >= 0.4 && this.owner.cd.fastCheck.exists(1482686464)) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var62: Float = 0.03 * this.owner.cd.baseFps;
            if (ownerCd.fastCheck.exists(1486880768)) {
                var14 = true;
            } else {
                var68 = Math.ffloor(var62 * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(1486880768);
                if (get2 == null || !(var68 < get2.frames) || !false) {
                    if (var68 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var68;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1486880768, var68);
                            ownerCd.fastCheck.set(1486880768, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            var84 = !var14;
        } else {
            var84 = false;
        }
        if (var84) {
            this.owner._level.fx.chargeCaster(this.owner, 1.0 - this.owner.cd._getRatio(1482686464), 2137311);
        }
        if (!this.owner.cd.fastCheck.exists(1482686464)) {
            if (this.shieldFrames > 0.0) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam331):
                            var30 = enumParam331;
                        case Active(enumParam332):
                            var30 = enumParam332;
                        case Talisman(enumParam333):
                            var30 = enumParam333;
                        case BagItem(enumParam334):
                            var30 = enumParam334;
                        case __D_Passive:
                            var30 = null;
                        case Consumable(enumParam335):
                            var30 = enumParam335;
                        case PreciousLoot(enumParam336):
                            var30 = enumParam336;
                        case Meta(enumParam337):
                            var30 = enumParam337;
                        case Perk(enumParam338):
                            var30 = enumParam338;
                        case Skin(enumParam339):
                            var30 = enumParam339;
                        case Head(enumParam340):
                            var30 = enumParam340;
                        case Aspect(enumParam341):
                            var30 = enumParam341;
                        case BossRushStatueUnlock(enumParam342):
                            var30 = enumParam342;
                    }
                    item3._itemData = dataItem.byId.get(var30);
                }
                inf = item3._itemData;
                ownerCd2 = this.owner.cd;
                var122 = 99999.0 * this.owner.cd.baseFps;
                if (ownerCd2.fastCheck.exists(1480589312)) {
                    var126 = true;
                } else {
                    var131 = Math.ffloor(var122 * 1000.0) / 1000.0;
                    get3 = ownerCd2.fastCheck.get(1480589312);
                    if (get3 == null || !(var131 < get3.frames) || !false) {
                        if (var131 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                ownerCd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                ownerCd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var131;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1480589312, var131);
                                ownerCd2.fastCheck.set(1480589312, cdInst2);
                                ownerCd2.cdList.push(cdInst2);
                            }
                        }
                    }
                    var126 = false;
                }
                if (!var126) {
                    super.playReleaseSfx(null, null, false, null, null);
                }
                this.owner.setAffectS(28, 0.1);
                if (pr.Game.ME == null) {
                    var156 = 1.0;
                } else {
                    var156 = pr.Game.ME.tmod;
                }
                this.addFrames(-1.0 * var156 * this.getRatioLoss());
                ownerCd3 = this.owner.cd;
                var173 = Math.ffloor(cast(inf.props.lock, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
                get4 = ownerCd3.fastCheck.get(1488977920);
                if (get4 == null || !(var173 < get4.frames) || !false) {
                    if (var173 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            ownerCd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            ownerCd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var173;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1488977920, var173);
                            ownerCd3.fastCheck.set(1488977920, cdInst3);
                            ownerCd3.cdList.push(cdInst3);
                        }
                    }
                }
                this.owner.onInvisibilityBreakingAction();
                var196 = this.shieldFrames / 30.0;
                int = 1.0 - (var196 < 0.0 ? 0.0 : (var196 > 1.0 ? 1.0 : var196));
                if (int > 0.0) {
                    ownerCd4 = this.owner.cd;
                    var209 = (0.15 - int * 0.09) * this.owner.cd.baseFps;
                    if (ownerCd4.fastCheck.exists(1491075072)) {
                        var44 = true;
                    } else {
                        var216 = Math.ffloor(var209 * 1000.0) / 1000.0;
                        get5 = ownerCd4.fastCheck.get(1491075072);
                        if (get5 == null || !(var216 < get5.frames) || !false) {
                            if (var216 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    ownerCd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    ownerCd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var216;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(1491075072, var216);
                                    ownerCd4.fastCheck.set(1491075072, cdInst4);
                                    ownerCd4.cdList.push(cdInst4);
                                }
                            }
                        }
                        var44 = false;
                    }
                    var236 = !var44;
                } else {
                    var236 = false;
                }
                if (var236) {
                    var241 = 2080480 >>> 16;
                    var248 = var241 + ((16711680 >>> 16) - var241) * int;
                    var254 = 2080480 >>> 8 & 255;
                    var262 = var254 + ((16711680 >>> 8 & 255) - var254) * int;
                    var266 = 2080480 & 255;
                    var48 = var266 + ((16711680 & 255) - var266) * int;
                    this.owner._level.fx.shieldWarning(this.owner, Std.int((var248 > 0.0 ? var248 + 0.5 : (var248 < 0.0 ? var248 - 0.5 : 0.0))) << 16 | Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) << 8 | Std.int((var48 > 0.0 ? var48 + 0.5 : (var48 < 0.0 ? var48 - 0.5 : 0.0))), int);
                }
            } else {
                ownerCd5 = this.owner.cd;
                var309 = Math.ffloor(0.2 * this.owner.cd.baseFps * 1000.0) / 1000.0;
                get6 = ownerCd5.fastCheck.get(1488977920);
                if (get6 == null || var309 >= get6.frames) {
                    if (var309 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            ownerCd5.cdList.remove(get6);
                            get6.frames = 0.0;
                            ownerCd5.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var309;
                        } else {
                            cdInst5 = new tool.Cooldown.CdInst(1488977920, var309);
                            ownerCd5.fastCheck.set(1488977920, cdInst5);
                            ownerCd5.cdList.push(cdInst5);
                        }
                    }
                }
            }
        }
    }

    public function addFrames(f: Float): Void {
        var var13: String;
        var var57: Float;
        var var25: Int;
        var var96: Int;
        var var33: Bool;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var34: Bool;
        var var145: Int;
        var var146: Int;
        var var41: Float = this.shieldFrames + f;
        this.shieldFrames = var41;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam149):
                    var13 = enumParam149;
                case Active(enumParam150):
                    var13 = enumParam150;
                case Talisman(enumParam151):
                    var13 = enumParam151;
                case BagItem(enumParam152):
                    var13 = enumParam152;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam153):
                    var13 = enumParam153;
                case PreciousLoot(enumParam154):
                    var13 = enumParam154;
                case Meta(enumParam155):
                    var13 = enumParam155;
                case Perk(enumParam156):
                    var13 = enumParam156;
                case Skin(enumParam157):
                    var13 = enumParam157;
                case Head(enumParam158):
                    var13 = enumParam158;
                case Aspect(enumParam159):
                    var13 = enumParam159;
                case BossRushStatueUnlock(enumParam160):
                    var13 = enumParam160;
            }
            item2._itemData = dataItem.byId.get(var13);
        }
        var var56: Float = cast(item2._itemData.props.duration, Float) * 30.0;
        if (var41 < 0.0) {
            var57 = 0.0;
        } else {
            if (var56 < var41) {
                var57 = var56;
            } else {
                var57 = var41;
            }
        }
        this.shieldFrames = var57;
        var item3: tool.InventItem = this.item;
        var shieldFrames2: Float = this.shieldFrames;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam161):
                    var13 = enumParam161;
                case Active(enumParam162):
                    var13 = enumParam162;
                case Talisman(enumParam163):
                    var13 = enumParam163;
                case BagItem(enumParam164):
                    var13 = enumParam164;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam165):
                    var13 = enumParam165;
                case PreciousLoot(enumParam166):
                    var13 = enumParam166;
                case Meta(enumParam167):
                    var13 = enumParam167;
                case Perk(enumParam168):
                    var13 = enumParam168;
                case Skin(enumParam169):
                    var13 = enumParam169;
                case Head(enumParam170):
                    var13 = enumParam170;
                case Aspect(enumParam171):
                    var13 = enumParam171;
                case BossRushStatueUnlock(enumParam172):
                    var13 = enumParam172;
            }
            item4._itemData = dataItem2.byId.get(var13);
        }
        var var87: Float = shieldFrames2 / (cast(item4._itemData.props.duration, Float) * 30.0) * this.item.getMaxAmmo();
        if (var87 > 0.0) {
            var var91: Int = Std.int(var87 + 0.5);
            var25 = (var91 < var87 ? var91 + 1 : var91);
        } else {
            if (var87 < 0.0) {
                var96 = Std.int(var87 - 0.5);
                var25 = (var96 < var87 ? var96 + 1 : var96);
            } else {
                var25 = 0;
            }
        }
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            var33 = false;
        } else {
            var kind4: tool.InventItemKind = item3.kind;
            switch (kind4) {
                case Weapon(enumParam173):
                    var13 = enumParam173;
                case Active(enumParam174):
                    var13 = enumParam174;
                case Talisman(enumParam175):
                    var13 = enumParam175;
                case BagItem(enumParam176):
                    var13 = enumParam176;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam177):
                    var13 = enumParam177;
                case PreciousLoot(enumParam178):
                    var13 = enumParam178;
                case Meta(enumParam179):
                    var13 = enumParam179;
                case Perk(enumParam180):
                    var13 = enumParam180;
                case Skin(enumParam181):
                    var13 = enumParam181;
                case Head(enumParam182):
                    var13 = enumParam182;
                case Aspect(enumParam183):
                    var13 = enumParam183;
                case BossRushStatueUnlock(enumParam184):
                    var13 = enumParam184;
            }
            var33 = var13 != null;
        }
        if (var33) {
            if (item3._itemData == null) {
                dataItem3 = Data.item;
                kind5 = item3.kind;
                switch (kind5) {
                    case Weapon(enumParam185):
                        var13 = enumParam185;
                    case Active(enumParam186):
                        var13 = enumParam186;
                    case Talisman(enumParam187):
                        var13 = enumParam187;
                    case BagItem(enumParam188):
                        var13 = enumParam188;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam189):
                        var13 = enumParam189;
                    case PreciousLoot(enumParam190):
                        var13 = enumParam190;
                    case Meta(enumParam191):
                        var13 = enumParam191;
                    case Perk(enumParam192):
                        var13 = enumParam192;
                    case Skin(enumParam193):
                        var13 = enumParam193;
                    case Head(enumParam194):
                        var13 = enumParam194;
                    case Aspect(enumParam195):
                        var13 = enumParam195;
                    case BossRushStatueUnlock(enumParam196):
                        var13 = enumParam196;
                }
                item3._itemData = dataItem3.byId.get(var13);
            }
            var34 = item3._itemData.commonProps.ammo != null;
        } else {
            var34 = false;
        }
        if (var34) {
            var maxAmmo: Int = item3.getMaxAmmo();
            if (var25 < 0) {
                var145 = 0;
            } else {
                if (maxAmmo < var25) {
                    var145 = maxAmmo;
                } else {
                    var145 = var25;
                }
            }
            var146 = var145;
        } else {
            var146 = var25;
        }
        item3.ammo = var146;
        HUD.ME.updateAmmo(this.item);
    }

    public override function fixedUpdate(): Void {
        var var11: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        super.fixedUpdate();
        var shieldFrames2: Float = this.shieldFrames;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam68):
                    var11 = enumParam68;
                case Active(enumParam69):
                    var11 = enumParam69;
                case Talisman(enumParam70):
                    var11 = enumParam70;
                case BagItem(enumParam71):
                    var11 = enumParam71;
                case __D_Passive:
                    var11 = null;
                case Consumable(enumParam72):
                    var11 = enumParam72;
                case PreciousLoot(enumParam73):
                    var11 = enumParam73;
                case Meta(enumParam74):
                    var11 = enumParam74;
                case Perk(enumParam75):
                    var11 = enumParam75;
                case Skin(enumParam76):
                    var11 = enumParam76;
                case Head(enumParam77):
                    var11 = enumParam77;
                case Aspect(enumParam78):
                    var11 = enumParam78;
                case BossRushStatueUnlock(enumParam79):
                    var11 = enumParam79;
            }
            item3._itemData = dataItem.byId.get(var11);
        }
        var var37: Float = cast(item3._itemData.props.duration, Float) * 30.0;
        if (shieldFrames2 < var37 && !this.owner.cd.fastCheck.exists(1488977920)) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam80):
                        var11 = enumParam80;
                    case Active(enumParam81):
                        var11 = enumParam81;
                    case Talisman(enumParam82):
                        var11 = enumParam82;
                    case BagItem(enumParam83):
                        var11 = enumParam83;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam84):
                        var11 = enumParam84;
                    case PreciousLoot(enumParam85):
                        var11 = enumParam85;
                    case Meta(enumParam86):
                        var11 = enumParam86;
                    case Perk(enumParam87):
                        var11 = enumParam87;
                    case Skin(enumParam88):
                        var11 = enumParam88;
                    case Head(enumParam89):
                        var11 = enumParam89;
                    case Aspect(enumParam90):
                        var11 = enumParam90;
                    case BossRushStatueUnlock(enumParam91):
                        var11 = enumParam91;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item4._itemData;
            this.addFrames(cast(inf.props.duration, Float) / cast(inf.props.effectCharge, Float));
        }
    }
}
