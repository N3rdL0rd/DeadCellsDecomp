// This file has been completely decompiled.
package tool.weap.dual;

import tool.Cooldown.Weapon;
import en.Active;

class SnakeSwordBase extends tool.Cooldown.Weapon {
    public var isFirstWeapon: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.isFirstWeapon = true;
        super(o, i);
        if (this.owner.cd == null) {
            return;
        }
        this.onSwapCreate();
        if (this.owner.cd.has("snakeSwordCritTime")) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.owner.cd.fastCheck.get(this.owner.cd.key("snakeSwordCritTime"));
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
            super.setCritFeedback(frames / this.owner.cd.baseFps);
        }
    }

    public function getOtherWeapon(): tool.Cooldown.Weapon {
        var item: tool.InventItem = this.item;
        var k: String = item.getItemData().commonProps.item;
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
        var ownerCd: tool.Cooldown = this.owner.cd;
        var n: Int = 1310720000 | (super.get_cycle() & 2097151);
        ownerCd._setF(n, 99999.0 * this.owner.cd.baseFps, false);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd2.setF("snakeSwordCritTime", cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
        this.owner.transformInventoryItem(this.item, this.item.altItem);
        this.item.altItem.setPairedItem(this.item.get_pairedItem());
    }

    public function onSwapCreate(): Void {
        super.setCycleLossCD();
        super.set_cycle(this.getLastWeaponCycle());
    }

    public function getLastWeaponCycle(): Int {
        var skillsLength: Int = this.skills.length;
        for (i in 0...skillsLength) {
            if (this.owner.cd.has("snakeSwordCycle" + i)) {
                var ownerCd: tool.Cooldown;
                ownerCd = this.owner.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = ownerCd.fastCheck.get(ownerCd.key("snakeSwordCycle" + i));
                if (toolCdInst != null) {
                    ownerCd.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    ownerCd.fastCheck.remove(toolCdInst.k);
                }
                return i;
            }
        }
        return 0;
    }

    public override function onExecute(): Bool {
        super.playReleaseSfx(null, null);
        var otherWeapon: tool.Cooldown.Weapon = this.getOtherWeapon();
        if (otherWeapon != null && otherWeapon.anticipateNext) {
            super.get_curSkill().lockControlsAfterUseS = 0.0;
        } else {
            var lockCtrlAfter: Float = super.get_curSkillInf().lockCtrlAfter;
            super.get_curSkill().lockControlsAfterUseS = lockCtrlAfter;
        }
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var duration: Null<Float> = (this.item.hasAffix("LongerCrit") ? (cast Data.affix.byId.get("LongerCrit") : Rows.AffixRow).props.duration : super.get_curSkillInf().props.duration);
        var critDuration: Float = cast(duration, Float) + super.get_curSkillInf().lockCtrlAfter;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("swapCrit", critDuration * this.cd.baseFps, false);
        this.owner.tryToPlayAtkSound();
        var anyHit: Bool = false;
        var owner: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk = this.onCreateAttack(atk);
        atk.setTag(2, this.owner.cd.has("snakeSwordCritTime"));
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function onCreateAttack(atk: tool.atk.AttackData): tool.atk.AttackData {
        return atk;
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
