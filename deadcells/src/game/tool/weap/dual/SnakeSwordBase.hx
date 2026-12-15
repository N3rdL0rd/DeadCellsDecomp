// This file has been completely decompiled.
package tool.weap.dual;

import tool.Cooldown.Weapon;
import en.Active;
class SnakeSwordBase extends tool.Cooldown.Weapon {
    public var isFirstWeapon: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        var var11: Float;
        this.isFirstWeapon = true;
        super(o, i);
        if (this.owner.cd == null) {
            return;
        }
        this.onSwapCreate();
        if (this.owner.cd.fastCheck.exists(1312817152)) {
            var get2: tool.Cooldown.CdInst = this.owner.cd.fastCheck.get(1312817152);
            if (get2 == null) {
                var11 = 0.0;
            } else {
                var11 = get2.frames;
            }
            super.setCritFeedback(var11 / this.owner.cd.baseFps);
        }
    }

    public function getOtherWeapon(): tool.Cooldown.Weapon {
        var var8: String;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam39):
                    var8 = enumParam39;
                case Active(enumParam40):
                    var8 = enumParam40;
                case Talisman(enumParam41):
                    var8 = enumParam41;
                case BagItem(enumParam42):
                    var8 = enumParam42;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam43):
                    var8 = enumParam43;
                case PreciousLoot(enumParam44):
                    var8 = enumParam44;
                case Meta(enumParam45):
                    var8 = enumParam45;
                case Perk(enumParam46):
                    var8 = enumParam46;
                case Skin(enumParam47):
                    var8 = enumParam47;
                case Head(enumParam48):
                    var8 = enumParam48;
                case Aspect(enumParam49):
                    var8 = enumParam49;
                case BossRushStatueUnlock(enumParam50):
                    var8 = enumParam50;
            }
            item2._itemData = dataItem.byId.get(var8);
        }
        var k: String = item2._itemData.commonProps.item;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon.wInfos.item == k) {
                return weapon;
            }
        }
        return null;
    }

    public override function incrementCycle(): Void {
        var self = this;
        if (super.isLastCycle()) {
            super.set_cycle(0);
        } else {
            self.set_cycle(self.get_cycle() + 1);
        }
    }

    public function swapWeapon(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var23: Int = 1310720000 | (super.get_cycle() & 2097151);
        var var29: Float = Math.ffloor(99999.0 * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(var23);
        if (get2 == null || !(var29 < get2.frames) || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(var23, var29);
                    ownerCd.fastCheck.set(var23, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var51: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(1312817152);
        if (get3 == null || !(var51 < get3.frames) || !false) {
            if (var51 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    ownerCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    ownerCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var51;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1312817152, var51);
                    ownerCd2.fastCheck.set(1312817152, cdInst2);
                    ownerCd2.cdList.push(cdInst2);
                }
            }
        }
        this.owner.transformInventoryItem(this.item, this.item.altItem);
        this.item.altItem.setPairedItem(this.item.get_pairedItem());
    }

    public function onSwapCreate(): Void {
        super.setCycleLossCD();
        super.set_cycle(this.getLastWeaponCycle());
    }

    public function getLastWeaponCycle(): Int {
        var ownerCd: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var skillsLength: Int = this.skills.length;
        for (i in 0...skillsLength) {
            if (this.owner.cd.fastCheck.exists(1310720000 | (i & 2097151))) {
                ownerCd = this.owner.cd;
                get2 = ownerCd.fastCheck.get(1310720000 | (i & 2097151));
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
                return i;
            }
        }
        return 0;
    }

    public override function onExecute(): Bool {
        var var51: Null<Float>;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.playReleaseSfx(null, null, false, null, null);
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && otherWeapon.anticipateNext) {
            super.get_curSkill().lockControlsAfterUseS = 0.0;
        } else {
            var lockCtrlAfter2: Float = super.get_curSkillInf().lockCtrlAfter;
            super.get_curSkill().lockControlsAfterUseS = lockCtrlAfter2;
        }
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (this.item.hasAffix("LongerCrit")) {
            var51 = (cast Data.affix.byId.get("LongerCrit") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.duration;
        } else {
            var51 = super.get_curSkillInf().props.duration;
        }
        var critDuration: Float = cast(var51, Float) + super.get_curSkillInf().lockCtrlAfter;
        var cd2: tool.Cooldown = this.cd;
        var var59: Float = Math.ffloor(critDuration * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1350565888);
        if (get2 == null || !(var59 < get2.frames) || !false) {
            if (var59 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var59;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1350565888, var59);
                    cd2.fastCheck.set(1350565888, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var77: tool.Team = owner2._team;
            e = var77.opponentsIterator.reset(var77);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk = this.onCreateAttack(atk);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1312817152));
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function onCreateAttack(atk: tool.atk.AttackData): tool.atk.AttackData {
        return atk;
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
