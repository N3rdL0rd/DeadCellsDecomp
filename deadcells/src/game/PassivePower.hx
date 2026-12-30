// This file has been completely decompiled.
class PassivePower extends Power {
    public static function create(o: en.Hero, i: tool.InventItem): PassivePower {
        var var9: String;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam79):
                    var9 = enumParam79;
                case Active(enumParam80):
                    var9 = enumParam80;
                case Talisman(enumParam81):
                    var9 = enumParam81;
                case BagItem(enumParam82):
                    var9 = enumParam82;
                case __D_Passive:
                    var9 = null;
                case Consumable(enumParam83):
                    var9 = enumParam83;
                case PreciousLoot(enumParam84):
                    var9 = enumParam84;
                case Meta(enumParam85):
                    var9 = enumParam85;
                case Perk(enumParam86):
                    var9 = enumParam86;
                case Skin(enumParam87):
                    var9 = enumParam87;
                case Head(enumParam88):
                    var9 = enumParam88;
                case Aspect(enumParam89):
                    var9 = enumParam89;
                case BossRushStatueUnlock(enumParam90):
                    var9 = enumParam90;
            }
            i._itemData = dataItem.byId.get(var9);
        }
        var var35: Rows.ItemRow2 = (cast i._itemData);
        if (var35.group != 0 && var35.group != 1 && var35.group != 2 && var35.group != 3 || !i.hasTag("PassivePower")) {
            throw Std.string(i) + " is not an active or does not have the passivePower tag";
        }
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam67):
                var9 = enumParam67;
            case Active(enumParam68):
                var9 = enumParam68;
            case Talisman(enumParam69):
                var9 = enumParam69;
            case BagItem(enumParam70):
                var9 = enumParam70;
            case __D_Passive:
                var9 = null;
            case Consumable(enumParam71):
                var9 = enumParam71;
            case PreciousLoot(enumParam72):
                var9 = enumParam72;
            case Meta(enumParam73):
                var9 = enumParam73;
            case Perk(enumParam74):
                var9 = enumParam74;
            case Skin(enumParam75):
                var9 = enumParam75;
            case Head(enumParam76):
                var9 = enumParam76;
            case Aspect(enumParam77):
                var9 = enumParam77;
            case BossRushStatueUnlock(enumParam78):
                var9 = enumParam78;
        }
        if (var9 == null) {
            throw "No constructor for passive power " + Std.string(i);
        }
        switch (var9) {
            case "DiverseDeckCatalyst":
                return new pow.DiverseDeck.DiverseDeckCatalyst(o, i);
            case "DiverseDeckElectro":
                return new pow.DiverseDeckElectro(o, i);
            case "DiverseDeckJuggernaut":
                return new pow.DiverseDeck.DiverseDeckJuggernaut(o, i);
            case "DiverseDeckWatcher":
                return new pow.DiverseDeck.DiverseDeckWatcher(o, i);
            case "LeechBuff":
                return new pow.LeechBuff(o, i);
        }
        throw "No constructor for passive power " + Std.string(i);
    }

    public function new(owner: Entity, item: tool.InventItem) {
        super(owner, item);
        super.setDurationS(99999.0);
        this.init();
    }


    public function init(): Void {
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public function doActive(): Void {
        this.kill(true);
    }

    public function kill(onActive: Bool): Void {
        super.setDurationS(0.0);
    }

    public function onLevelChanged(lvl: pr.Level): Void {
    }

    public function doPassive(): Void {
    }

    public function onBeforeOwnerApplyAttackResult(a: tool.atk.AttackData): Bool {
        return true;
    }
}
