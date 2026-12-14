// This file has been completely decompiled.
package tool.hero.activeSkills;

import ui.HUD;
import libs.data.GetText;
import ui.hud.Skill;

class RichterActiveSkillsManager extends tool.hero.activeSkills.BeheadedActiveSkillsManager {
    public static var MAX_HEARTS: Int = 30;
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.hero.activeSkills.RichterActiveSkillsManager);

    public var hearts: Int;

    public function new(h: en.Hero) {
        var activeSkills2: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>;
        var heroActiveSkill: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
        this.hearts = 0;
        super(h);
        var var4: Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill> = ([] : Array<tool.hero.HeroActiveSkillsManager.HeroActiveSkill>);
        var4[0] = cast null;
        this.activeSkills = var4;
        var activeSkillsLength: Int = this.activeSkills.length;
        for (id in 0...activeSkillsLength) {
            activeSkills2 = cast this.activeSkills;
            heroActiveSkill = new tool.hero.HeroActiveSkillsManager.HeroActiveSkill(id);
            activeSkills2[id] = heroActiveSkill;
        }
        var var25: Array<PassivePower> = ([] : Array<PassivePower>);
        var25[0] = cast null;
        this.passivePowers = var25;
    }

    public function set_hearts(v: Int): Int {
        this.onHeartsUpdate(v);
        this.hearts = v;
        return this.hearts;
    }

    public override function initSkills(): Void {
        this.activeSkills[0].key = 3;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_error_l.wav", hxd.res.Sound) : hxd.res.Sound);
        this.activeSkills[0].uiSnd = loadCache2;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.canUseActiveSkill(0) && this.hero._level.game.user.tutorial.tryToStart("RichterSkill")) {
            this.hero.createTutoControlTip(this.activeSkills[0].key, GetText.inlineL113(Lang.t, "Capacité active", null));
        }
    }

    public override function onEquippedItemsUpdated(duringHeroInit: Bool, duringItemTransform: Bool): Void {
        var hudSkill: Skill;
        var heartCost: Int;
        super.onEquippedItemsUpdated(duringHeroInit, duringItemTransform);
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill == null) {
                continue;
            }
            if (this.hero.inventory.getActiveOn(i) != null) {
                heartCost = this.getHeartsCost(i);
            } else {
                heartCost = 0;
            }
            hudSkill.setHeartsCost(heartCost);
        }
    }

    public override function applyHudLockFade(): Void {
        var hudSkill: Skill;
        var heartCost: Int;
        super.applyHudLockFade();
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill == null) {
                continue;
            }
            if (this.hero.inventory.getActiveOn(i) != null) {
                heartCost = this.getHeartsCost(i);
            } else {
                heartCost = 0;
            }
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
        var var8: User;
        var var18: String = "";
        super.useSkillItem(id, i);
        var hero2: en.Hero = this.hero;
        if (hero2._level == null) {
            var8 = null;
        } else {
            var8 = hero2._level.game.user;
        }
        if (var8.tutorial.complete("RichterSkill") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam50):
                    var18 = enumParam50;
                case Active(enumParam51):
                    var18 = enumParam51;
                case Talisman(enumParam52):
                    var18 = enumParam52;
                case BagItem(enumParam53):
                    var18 = enumParam53;
                case __D_Passive:
                    var18 = null;
                case Consumable(enumParam54):
                    var18 = enumParam54;
                case PreciousLoot(enumParam55):
                    var18 = enumParam55;
                case Meta(enumParam56):
                    var18 = enumParam56;
                case Perk(enumParam57):
                    var18 = enumParam57;
                case Skin(enumParam58):
                    var18 = enumParam58;
                case Head(enumParam59):
                    var18 = enumParam59;
                case Aspect(enumParam60):
                    var18 = enumParam60;
                case BossRushStatueUnlock(enumParam61):
                    var18 = enumParam61;
            }
            i._itemData = dataItem.byId.get(var18);
        }
        var neededHearts: Int = Std.int(i._itemData.castCD / 3.0);
        this.set_hearts(this.hearts - neededHearts);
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
        var as: tool.hero.HeroActiveSkillsManager.HeroActiveSkill;
        var hudSkill: Skill;
        var heartCost: Int;
        var activeSkillsLength: Int = this.activeSkills.length;
        for (i in 0...activeSkillsLength) {
            as = this.activeSkills[i];
            hudSkill = super.hudGetSkillPower(i);
            if (hudSkill != null && this.hero.inventory.getActiveOn(i) != null) {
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

    public override function getCLID(): Int {
        return tool.hero.activeSkills.RichterActiveSkillsManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var hearts2: Int = this.hearts;
        if (hearts2 >= 0 && hearts2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = hearts2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), hearts2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hearts");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.hero.activeSkills.RichterActiveSkillsManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.set_hearts(0);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.set_hearts(var8);
    }
}
