// This file has been completely decompiled.
package en.inter;

class RandomShieldSpawner extends en.inter.RandomWeaponSpawner {
    public static var __eclids: Array<Int> = [36541, 63211, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
        super(lvl, x, y, tier, seed, delayF);
    }

    public override function getPossibleWeapons(): Dynamic {
        var self = this;
        var allWeapons: Array<Rows.ItemRow2> = super.getPossibleWeapons();
        var filteredWeapons: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (var11 in allWeapons) {
            if (var11.droppable && var11.group == 6 && ((cast var11 : Data.Item).tier1 == super.getTargetTier(self.tier) || (cast var11 : Data.Item).tier2 == super.getTargetTier(self.tier))) {
                if ((self._level == null ? null : self._level.game.user) != null) {
                    if (!((self._level == null ? null : self._level.game.user).itemMeta.hasUnlockedItem(var11.id)) && !self._level.game.isScoring()) {
                        continue;
                    }
                }
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    if ((pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).itemIsLocked(var11.id)) {
                        continue;
                    }
                }
                filteredWeapons.push(var11);
            }
        }
        return filteredWeapons;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RandomShieldSpawner.__eclids;
    }
}
