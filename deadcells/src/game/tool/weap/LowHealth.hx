// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class LowHealth extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public function checkCondition(): Bool {
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            var var8: String;
            switch (kind2) {
                case Weapon(enumParam41):
                    var8 = enumParam41;
                case Active(enumParam42):
                    var8 = enumParam42;
                case Talisman(enumParam43):
                    var8 = enumParam43;
                case BagItem(enumParam44):
                    var8 = enumParam44;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam45):
                    var8 = enumParam45;
                case PreciousLoot(enumParam46):
                    var8 = enumParam46;
                case Meta(enumParam47):
                    var8 = enumParam47;
                case Perk(enumParam48):
                    var8 = enumParam48;
                case Skin(enumParam49):
                    var8 = enumParam49;
                case Head(enumParam50):
                    var8 = enumParam50;
                case Aspect(enumParam51):
                    var8 = enumParam51;
                case BossRushStatueUnlock(enumParam52):
                    var8 = enumParam52;
            }
            item2._itemData = dataItem.byId.get(var8);
        }
        var prct: Null<Float> = item2._itemData.props.prct;
        var lifeRatio: Float = this.owner.getLifeRatio();
        return cast(prct, Float) >= lifeRatio || this.owner._level.game.data.heroInfection / this.owner.getInfectionMax() >= prct;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var var32: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var35: Int = (var32 > 0.0 ? 1 : -1);
            var var43: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            var var45: Float;
            if (owner2.get_pf() == null) {
                var45 = 0.0;
            } else {
                var var49: Float;
                var49 = owner2.cx + owner2.xr;
                var var51: Int;
                if (var35 == -1) {
                    var51 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var51 = pf.left + pf.wid - 1 + 1;
                }
                var var58: Float;
                var58 = var49 - var51;
                var45 = (var58 < 0.0 ? -var58 : var58);
            }
            if (var43 < var45) {
                (cast owner2 : Entity).bump(var32, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var63: tool.Team = owner3._team;
            e = var63.opponentsIterator.reset(var63);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                anyHit = true;
                this.hitFromWeapon(e1);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.checkCondition());
        var item2: tool.InventItem = this.item;
        var var17: String;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam70):
                    var17 = enumParam70;
                case Active(enumParam71):
                    var17 = enumParam71;
                case Talisman(enumParam72):
                    var17 = enumParam72;
                case BagItem(enumParam73):
                    var17 = enumParam73;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam74):
                    var17 = enumParam74;
                case PreciousLoot(enumParam75):
                    var17 = enumParam75;
                case Meta(enumParam76):
                    var17 = enumParam76;
                case Perk(enumParam77):
                    var17 = enumParam77;
                case Skin(enumParam78):
                    var17 = enumParam78;
                case Head(enumParam79):
                    var17 = enumParam79;
                case Aspect(enumParam80):
                    var17 = enumParam80;
                case BossRushStatueUnlock(enumParam81):
                    var17 = enumParam81;
            }
            item2._itemData = dataItem.byId.get(var17);
        }
        var var42: Float = cast(item2._itemData.props.limit, Float) * atk.critMul;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam82):
                    var17 = enumParam82;
                case Active(enumParam83):
                    var17 = enumParam83;
                case Talisman(enumParam84):
                    var17 = enumParam84;
                case BagItem(enumParam85):
                    var17 = enumParam85;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam86):
                    var17 = enumParam86;
                case PreciousLoot(enumParam87):
                    var17 = enumParam87;
                case Meta(enumParam88):
                    var17 = enumParam88;
                case Perk(enumParam89):
                    var17 = enumParam89;
                case Skin(enumParam90):
                    var17 = enumParam90;
                case Head(enumParam91):
                    var17 = enumParam91;
                case Aspect(enumParam92):
                    var17 = enumParam92;
                case BossRushStatueUnlock(enumParam93):
                    var17 = enumParam93;
            }
            item3._itemData = dataItem2.byId.get(var17);
        }
        atk.critMul = var42 + cast(item3._itemData.props.buff, Float) * this.owner.getLifeRatio();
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
