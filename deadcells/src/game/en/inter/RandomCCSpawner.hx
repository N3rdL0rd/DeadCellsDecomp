// This file has been completely decompiled.
package en.inter;

class RandomCCSpawner extends en.inter.RandomWeaponSpawner {
    public static var __eclids: Array<Int> = [25679, 63211, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
        super(lvl, x, y, tier, seed, delayF);
    }

    public override function getPossibleWeapons(): Dynamic {
        var self = this;
        var allWeapons: Array<Rows.ItemRow2> = super.getPossibleWeapons();
        var filteredWeapons: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (var11 in allWeapons) {
            if (var11.droppable && var11.group == 4 && ((cast var11 : Data.Item).tier1 == super.getTargetTier(self.tier) || (cast var11 : Data.Item).tier2 == super.getTargetTier(self.tier))) {
                var var15: User = (self._level == null ? null : self._level.game.user);
                if (var15 != null) {
                    var var33: User = (self._level == null ? null : self._level.game.user);
                    if (!var33.itemMeta.hasUnlockedItem(var11.id) && !self._level.game.isScoring()) {
                        continue;
                    }
                }
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var var53: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                    if (var53.itemIsLocked(var11.id)) {
                        continue;
                    }
                }
                filteredWeapons.push(var11);
            }
        }
        return filteredWeapons;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RandomCCSpawner.__eclids;
    }
}
