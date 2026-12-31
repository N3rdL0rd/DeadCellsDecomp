// This file has been completely decompiled.
class PassivePower extends Power {
    public static function create(o: en.Hero, i: tool.InventItem): PassivePower {
        var enumParam: String;
        var itemData: Rows.ItemRow2 = (cast i.getItemData());
        if (itemData.group != 0 && itemData.group != 1 && itemData.group != 2 && itemData.group != 3 || !i.hasTag("PassivePower")) {
            throw Std.string(i) + " is not an active or does not have the passivePower tag";
        }
        enumParam = i.getKindId();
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
