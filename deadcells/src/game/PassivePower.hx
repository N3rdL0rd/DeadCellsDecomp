// This file has been completely decompiled.
class PassivePower extends Power {
    public static function create(o: en.Hero, i: tool.InventItem): PassivePower {
        var kindId: String;
        var itemData: Data.Item = (i.getItemData());
        if (itemData.group != Data.Item_group.DeployedTrap && itemData.group != Data.Item_group.Grenade && itemData.group != Data.Item_group.SideKick && itemData.group != Data.Item_group.Power || !i.hasTag("PassivePower")) {
            throw Std.string(i) + " is not an active or does not have the passivePower tag";
        }
        kindId = i.getKindId();
        if (kindId == null) {
            throw "No constructor for passive power " + Std.string(i);
        }
        switch (kindId) {
            case "DiverseDeckCatalyst":
                return new pow.DiverseDeck.DiverseDeckCatalyst(o, i);
            case "DiverseDeckElectro":
                return new pow.DiverseDeck.DiverseDeckElectro(o, i);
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
