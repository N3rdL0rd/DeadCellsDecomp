// This file has been completely decompiled.
package tool.hero.activeSkills;

import ui.HUD;
import libs.data.GetText;
import ui.hud.Skill;

class RichterActiveSkillsManager extends tool.hero.activeSkills.BeheadedActiveSkillsManager {
    public static var MAX_HEARTS: Int = 30;

    @:s public var hearts(default, set): Int = 0;

    public function new(h: en.Hero) {
        super(h);
        var activeSkills: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill> = ([] : Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>);
        activeSkills[0] = cast null;
        this.activeSkills = cast activeSkills;
        var id = 0;
        var count = this.activeSkills.length;
        while (id < count) {
            var slot = id++;
            this.activeSkills[slot] = new tool.hero.HeroActiveSkillsManager.HeroActiveSkill(slot);
        }
        var passivePowers: Array<PassivePower> = ([] : Array<PassivePower>);
        passivePowers[0] = cast null;
        this.passivePowers = cast passivePowers;
    }

    public function set_hearts(v: Int): Int {
        this.onHeartsUpdate(v);
        this.hearts = v;
        return this.hearts;
    }

    public override function initSkills(): Void {
        this.activeSkills[0].key = 3;
        var loadCache: hxd.res.Sound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_error_l.wav", hxd.res.Sound); }) : hxd.res.Sound);
        this.activeSkills[0].uiSnd = loadCache;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.canUseActiveSkill(0) && this.hero._level.game.user.tutorial.tryToStart("RichterSkill")) {
            this.hero.createTutoControlTip(this.activeSkills[0].key, GetText.inlineL113(Lang.t, "Capacité active", null));
        }
    }

    public override function onEquippedItemsUpdated(duringHeroInit: Bool, duringItemTransform: Bool): Void {
        super.onEquippedItemsUpdated(duringHeroInit, duringItemTransform);
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            var hudSkill: Skill;
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill == null) {
                continue;
            }
            var heartCost: Int = (this.hero.inventory.getActiveOn(i) != null ? this.getHeartsCost(i) : 0);
            hudSkill.setHeartsCost(heartCost);
        }
    }

    public override function applyHudLockFade(): Void {
        super.applyHudLockFade();
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            var hudSkill: Skill;
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill == null) {
                continue;
            }
            var heartCost: Int = (this.hero.inventory.getActiveOn(i) != null ? this.getHeartsCost(i) : 0);
            if (heartCost > 0) {
                if (this.hearts < heartCost) {
                    hudSkill.setFade(true);
                } else {
                    hudSkill.setFade(false);
                    hudSkill.onCooldownReady();
                }
            }
        }
    }

    public override function useSkillItem(id: Int, i: tool.InventItem): Void {
        super.useSkillItem(id, i);
        var hero: en.Hero = this.hero;
        var user = hero._level == null ? null : hero._level.game.user;
        if (user.tutorial.complete("RichterSkill") && hero.tutoTip != null) {
            hero.tutoTip.hide();
        }
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            var enumParam: String;
            switch (iKind) {
                case Weapon(enumParam50):
                    enumParam = enumParam50;
                case Active(enumParam51):
                    enumParam = enumParam51;
                case Talisman(enumParam52):
                    enumParam = enumParam52;
                case BagItem(enumParam53):
                    enumParam = enumParam53;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam54):
                    enumParam = enumParam54;
                case PreciousLoot(enumParam55):
                    enumParam = enumParam55;
                case Meta(enumParam56):
                    enumParam = enumParam56;
                case Perk(enumParam57):
                    enumParam = enumParam57;
                case Skin(enumParam58):
                    enumParam = enumParam58;
                case Head(enumParam59):
                    enumParam = enumParam59;
                case Aspect(enumParam60):
                    enumParam = enumParam60;
                case BossRushStatueUnlock(enumParam61):
                    enumParam = enumParam61;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        var neededHearts: Int = Std.int(i._itemData.castCD / 3.0);
        var mgr: tool.hero.activeSkills.RichterActiveSkillsManager = this;
        mgr.set_hearts(mgr.hearts - neededHearts);
        this.hudSetHearts(this.hearts, tool.hero.activeSkills.RichterActiveSkillsManager.MAX_HEARTS, false);
    }

    public override function startCooldownForItem(item: tool.InventItem, overrideTime: Null<Float>): Void {
    }

    public override function canUseActiveSkill(id: Int): Bool {
        return super.canUseActiveSkill(id) && this.hearts >= this.getHeartsCost(id);
    }

    public function getHeartsCost(id: Int): Int {
        var item: tool.InventItem = this.hero.inventory.getActiveOn(id);
        return item.getHeartsCost();
    }

    public function onHeartsUpdate(newValue: Int): Void {
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
            as = this.activeSkills[i];
            var hudSkill: Skill;
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill != null && this.hero.inventory.getActiveOn(i) != null) {
                var heartCost: Int;
                heartCost = this.getHeartsCost(i);
                if (this.hearts >= heartCost && newValue < heartCost) {
                    hudSkill.setFade(true);
                } else {
                    if (this.hearts < heartCost && newValue >= heartCost) {
                        hudSkill.setFade(false);
                        hudSkill.onCooldownReady();
                    }
                }
            }
        }
    }

    public function hudSetHearts(value: Int, max: Int, animated: Bool = true): Void {
        HUD.ME.heartCounter.setCount(value, (value < max ? 16777215 : 16567808), animated);
    }
}
