// This file has been completely decompiled.
class PassivePower extends Power {
    public static function create(o: en.Hero, i: tool.InventItem): PassivePower {
        var enumParam: String;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam79):
                    enumParam = enumParam79;
                case Active(enumParam80):
                    enumParam = enumParam80;
                case Talisman(enumParam81):
                    enumParam = enumParam81;
                case BagItem(enumParam82):
                    enumParam = enumParam82;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam83):
                    enumParam = enumParam83;
                case PreciousLoot(enumParam84):
                    enumParam = enumParam84;
                case Meta(enumParam85):
                    enumParam = enumParam85;
                case Perk(enumParam86):
                    enumParam = enumParam86;
                case Skin(enumParam87):
                    enumParam = enumParam87;
                case Head(enumParam88):
                    enumParam = enumParam88;
                case Aspect(enumParam89):
                    enumParam = enumParam89;
                case BossRushStatueUnlock(enumParam90):
                    enumParam = enumParam90;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        var itemData: Rows.ItemRow2 = (cast i._itemData);
        if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3 || !i.hasTag("PassivePower")) {
            throw Std.string(i) + " is not an active or does not have the passivePower tag";
        }
        var iKind2: tool.InventItemKind = i.kind;
        switch (iKind2) {
            case Weapon(enumParam67):
                enumParam = enumParam67;
            case Active(enumParam68):
                enumParam = enumParam68;
            case Talisman(enumParam69):
                enumParam = enumParam69;
            case BagItem(enumParam70):
                enumParam = enumParam70;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam71):
                enumParam = enumParam71;
            case PreciousLoot(enumParam72):
                enumParam = enumParam72;
            case Meta(enumParam73):
                enumParam = enumParam73;
            case Perk(enumParam74):
                enumParam = enumParam74;
            case Skin(enumParam75):
                enumParam = enumParam75;
            case Head(enumParam76):
                enumParam = enumParam76;
            case Aspect(enumParam77):
                enumParam = enumParam77;
            case BossRushStatueUnlock(enumParam78):
                enumParam = enumParam78;
        }
        if (enumParam == null) {
            throw "No constructor for passive power " + Std.string(i);
        }
        switch (enumParam) {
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
