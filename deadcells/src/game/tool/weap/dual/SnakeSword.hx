// This file has been completely decompiled.
package tool.weap.dual;

import level.Platform;

class SnakeSwordWeapon extends tool.weap.dual.SnakeSwordBase {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.item.hasAffix("Legendary") && !this.item.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var rtBatchRecord: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = cast Data.item.byId.get("SnakeSwordWeaponAlt");
            var rtAffixes = (cast rtBatchRecord.legendAffixes : Array<{ var affix: String; }>);
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                this.item.removeOneAffix(affix.affix);
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                this.item.addAffix(affix.affix);
            }
        }
    }

    public override function onSwapCreate(): Void {
        this.isFirstWeapon = true;
        super.onSwapCreate();
    }

    public override function swapWeapon(): Void {
        this.item.altItem = this.item.clone(false, "SnakeSwordWeaponAlt");
        super.swapWeapon();
    }

    public override function onExecute(): Bool {
        var owner2: en.Hero = this.owner;
        var var25: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var27: Int = (var25 > 0.0 ? 1 : -1);
            var var35: Float = 0.5 + (owner2.dx + owner2.bdx + (var25 < 0.0 ? -var25 : var25)) * 5.0;
            var var37: Float;
            if (owner2.get_pf() == null) {
                var37 = 0.0;
            } else {
                var var41: Float;
                var41 = owner2.cx + owner2.xr;
                var var43: Int;
                if (var27 == -1) {
                    var43 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var43 = pf.left + pf.wid - 1 + 1;
                }
                var var50: Float;
                var50 = var41 - var43;
                var37 = (var50 < 0.0 ? -var50 : var50);
            }
            if (var35 < var37) {
                (cast owner2 : Entity).bump(var25, 0.0, true);
            }
        }
        var owner3: en.Hero = this.owner;
        var var60: Float = (owner3.cx + owner3.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var var21: tool.Area;
        if (this.areas != null) {
            var21 = this.areas[super.get_cycle()];
        } else {
            var21 = null;
        }
        var hitX: Float = var60 + ownerDir * var21.widPx;
        var owner4: en.Hero = this.owner;
        var hitY: Float = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5;
        return super.onExecute();
    }
}

class SnakeSwordWeaponAlt extends tool.weap.dual.SnakeSwordBase {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.item.hasAffix("Legendary") && !this.item.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var rtBatchRecord: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = cast Data.item.byId.get("SnakeSwordWeapon");
            var rtAffixes = (cast rtBatchRecord.legendAffixes : Array<{ var affix: String; }>);
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                this.item.removeOneAffix(affix.affix);
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                this.item.addAffix(affix.affix);
            }
        }
    }

    public override function onSwapCreate(): Void {
        this.isFirstWeapon = false;
        super.onSwapCreate();
    }

    public override function swapWeapon(): Void {
        this.item.altItem = this.item.clone(false, "SnakeSwordWeapon");
        super.swapWeapon();
    }

    public override function onCreateAttack(atk: tool.atk.AttackData): tool.atk.AttackData {
        atk.setTag(7, true);
        return atk;
    }

    public override function onExecute(): Bool {
        var owner2: en.Hero = this.owner;
        var var25: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var27: Int = (var25 > 0.0 ? 1 : -1);
            var var35: Float = 0.5 + (owner2.dx + owner2.bdx + (var25 < 0.0 ? -var25 : var25)) * 5.0;
            var var37: Float;
            if (owner2.get_pf() == null) {
                var37 = 0.0;
            } else {
                var var41: Float;
                var41 = owner2.cx + owner2.xr;
                var var43: Int;
                if (var27 == -1) {
                    var43 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var43 = pf.left + pf.wid - 1 + 1;
                }
                var var50: Float;
                var50 = var41 - var43;
                var37 = (var50 < 0.0 ? -var50 : var50);
            }
            if (var35 < var37) {
                (cast owner2 : Entity).bump(var25, 0.0, true);
            }
        }
        var owner3: en.Hero = this.owner;
        var var60: Float = (owner3.cx + owner3.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var var21: tool.Area;
        if (this.areas != null) {
            var21 = this.areas[super.get_cycle()];
        } else {
            var21 = null;
        }
        var hitX: Float = var60 + ownerDir * var21.widPx;
        var owner4: en.Hero = this.owner;
        var hitY: Float = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5;
        return super.onExecute();
    }
}

class SnakeSwordSwap extends tool.Cooldown.Weapon {
    public var isFirstWeapon: Bool;
    public var nextIsAttack: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.nextIsAttack = false;
        this.isFirstWeapon = true;
        super(o, i);
        for (s in this.skills) {
            s.dynOnChargeStart = function() {
        if (this.cycleIsAttack()) {
            this.nextIsAttack = true;
        } else {
            this.nextIsAttack = false;
        }
    };
        }
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.item == "SnakeSwordWeapon" || otherWeapon.wInfos.item == "SnakeSwordWeaponAlt")) {
            this.isFirstWeapon = (cast otherWeapon : tool.weap.dual.SnakeSwordBase).isFirstWeapon;
        }
    }

    public override function get_cycle(): Int {
        return (!this.getPerfectTiming() && !this.nextIsAttack ? 0 : 2) + (this.isFirstWeapon ? 0 : 1);
    }

    public function cycleIsAttack(): Bool {
        return this.get_cycle() > 1;
    }

    public override function incrementCycle(): Void {
    }

    public function getOtherWeapon(): tool.Cooldown.Weapon {
        var wp: tool.Cooldown.Weapon = null;
        var item3: tool.InventItem = this.item;
        var var11: String;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var10: String;
            switch (kind2) {
                case Weapon(var9):
                    var11 = var9;
                    var10 = var9;
                case Active(var23):
                    var11 = var23;
                    var10 = var23;
                case Talisman(var24):
                    var11 = var24;
                    var10 = var24;
                case BagItem(var25):
                    var11 = var25;
                    var10 = var25;
                case __D_Passive:
                    var10 = null;
                case Consumable(var27):
                    var11 = var27;
                    var10 = var27;
                case PreciousLoot(var28):
                    var11 = var28;
                    var10 = var28;
                case Meta(var29):
                    var11 = var29;
                    var10 = var29;
                case Perk(var30):
                    var11 = var30;
                    var10 = var30;
                case Skin(var31):
                    var11 = var31;
                    var10 = var31;
                case Head(var32):
                    var11 = var32;
                    var10 = var32;
                case Aspect(var33):
                    var11 = var33;
                    var10 = var33;
                case BossRushStatueUnlock(var34):
                    var11 = var34;
                    var10 = var34;
            }
            item3._itemData = dataItem.byId.get(var10);
        }
        var searchWp: String = item3._itemData.commonProps.item;
        var weapon: tool.Cooldown.Weapon = null;
        for (weapon_it in this.owner.weaponsManager.mainWeapons) {
            weapon = weapon_it;
            if (weapon != null) {
                var wInfosItem: String;
                wInfosItem = weapon.wInfos.item;
                var11 = searchWp;
                if (wInfosItem == searchWp) {
                    wp = weapon;
                    break;
                }
            }
        }
        if (wp == null) {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem2 = Data.item;
                var kind3: tool.InventItemKind;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam75):
                        var11 = enumParam75;
                    case Active(enumParam76):
                        var11 = enumParam76;
                    case Talisman(enumParam77):
                        var11 = enumParam77;
                    case BagItem(enumParam78):
                        var11 = enumParam78;
                    case __D_Passive:
                        var11 = null;
                    case Consumable(enumParam79):
                        var11 = enumParam79;
                    case PreciousLoot(enumParam80):
                        var11 = enumParam80;
                    case Meta(enumParam81):
                        var11 = enumParam81;
                    case Perk(enumParam82):
                        var11 = enumParam82;
                    case Skin(enumParam83):
                        var11 = enumParam83;
                    case Head(enumParam84):
                        var11 = enumParam84;
                    case Aspect(enumParam85):
                        var11 = enumParam85;
                    case BossRushStatueUnlock(enumParam86):
                        var11 = enumParam86;
                }
                item4._itemData = dataItem2.byId.get(var11);
            }
            searchWp = item4._itemData.props.item2;
            for (weapon in this.owner.weaponsManager.mainWeapons) {
                if (weapon != null && weapon.wInfos.item == searchWp) {
                    wp = weapon;
                    break;
                }
            }
        }
        return wp;
    }

    public function getPerfectTiming(): Bool {
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.item == "SnakeSwordWeapon" || otherWeapon.wInfos.item == "SnakeSwordWeaponAlt")) {
            return otherWeapon.cd.fastCheck.exists(1350565888);
        }
        return false;
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        this.nextIsAttack = false;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null);
        var anyHit: Bool;
        var e: tool.Team.TeamIterator;
        if (this.nextIsAttack) {
            anyHit = false;
            this.owner._level.viewport.shakeS(0.45, 0.7, 0.3);
            this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
            var owner2: en.Hero = this.owner;
            if (owner2._team == null) {
                e = null;
            } else {
                var var31: tool.Team;
                var31 = owner2._team;
                e = var31.opponentsIterator.reset(var31);
            }
        } else {
            this.swapWeapon();
            return false;
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        this.nextIsAttack = false;
        this.swapWeapon();
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, true);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function swapWeapon(): Void {
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && (otherWeapon.wInfos.item == "SnakeSwordWeapon" || otherWeapon.wInfos.item == "SnakeSwordWeaponAlt")) {
            (cast otherWeapon : tool.weap.dual.SnakeSwordBase).swapWeapon();
            this.item.setPairedItem(this.getOtherWeapon().item);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (super.isPlayingAttackAnim()) {
            this.anticipateNext = false;
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
