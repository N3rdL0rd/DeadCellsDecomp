// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class LowHealth extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function checkCondition(): Bool {
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam41):
                    enumParam = enumParam41;
                case Active(enumParam42):
                    enumParam = enumParam42;
                case Talisman(enumParam43):
                    enumParam = enumParam43;
                case BagItem(enumParam44):
                    enumParam = enumParam44;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam45):
                    enumParam = enumParam45;
                case PreciousLoot(enumParam46):
                    enumParam = enumParam46;
                case Meta(enumParam47):
                    enumParam = enumParam47;
                case Perk(enumParam48):
                    enumParam = enumParam48;
                case Skin(enumParam49):
                    enumParam = enumParam49;
                case Head(enumParam50):
                    enumParam = enumParam50;
                case Aspect(enumParam51):
                    enumParam = enumParam51;
                case BossRushStatueUnlock(enumParam52):
                    enumParam = enumParam52;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var prct: Null<Float> = item._itemData.props.prct;
        var lifeRatio: Float = this.owner.getLifeRatio();
        return cast(prct, Float) >= lifeRatio || this.owner._level.game.data.heroInfection / this.owner.getInfectionMax() >= prct;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                anyHit = true;
                this.hitFromWeapon(e2);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.checkCondition());
        var item2: tool.InventItem = this.item;
        var enumParam: String;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam70):
                    enumParam = enumParam70;
                case Active(enumParam71):
                    enumParam = enumParam71;
                case Talisman(enumParam72):
                    enumParam = enumParam72;
                case BagItem(enumParam73):
                    enumParam = enumParam73;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam74):
                    enumParam = enumParam74;
                case PreciousLoot(enumParam75):
                    enumParam = enumParam75;
                case Meta(enumParam76):
                    enumParam = enumParam76;
                case Perk(enumParam77):
                    enumParam = enumParam77;
                case Skin(enumParam78):
                    enumParam = enumParam78;
                case Head(enumParam79):
                    enumParam = enumParam79;
                case Aspect(enumParam80):
                    enumParam = enumParam80;
                case BossRushStatueUnlock(enumParam81):
                    enumParam = enumParam81;
            }
            item2._itemData = dataItem.byId.get(enumParam);
        }
        var value: Float = cast(item2._itemData.props.limit, Float) * atk.critMul;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam82):
                    enumParam = enumParam82;
                case Active(enumParam83):
                    enumParam = enumParam83;
                case Talisman(enumParam84):
                    enumParam = enumParam84;
                case BagItem(enumParam85):
                    enumParam = enumParam85;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam86):
                    enumParam = enumParam86;
                case PreciousLoot(enumParam87):
                    enumParam = enumParam87;
                case Meta(enumParam88):
                    enumParam = enumParam88;
                case Perk(enumParam89):
                    enumParam = enumParam89;
                case Skin(enumParam90):
                    enumParam = enumParam90;
                case Head(enumParam91):
                    enumParam = enumParam91;
                case Aspect(enumParam92):
                    enumParam = enumParam92;
                case BossRushStatueUnlock(enumParam93):
                    enumParam = enumParam93;
            }
            item3._itemData = dataItem2.byId.get(enumParam);
        }
        atk.critMul = value + cast(item3._itemData.props.buff, Float) * this.owner.getLifeRatio();
        tool.atk.AttackUtils.hit(atk, e);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.checkCondition()) {
            if (!this.critFeedback) {
                super.setCritFeedback(null);
            }
        } else {
            if (this.critFeedback) {
                super.stopCritFeedback();
            }
        }
    }
}
