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
        for (allWeapon in allWeapons) {
            if (allWeapon.droppable && allWeapon.group == 6 && ((cast allWeapon : Data.Item).tier1 == super.getTargetTier(self.tier) || (cast allWeapon : Data.Item).tier2 == super.getTargetTier(self.tier))) {
                if ((self._level == null ? null : self._level.game.user) != null) {
                    if (!((self._level == null ? null : self._level.game.user).itemMeta.hasUnlockedItem(allWeapon.id)) && !self._level.game.isScoring()) {
                        continue;
                    }
                }
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    if ((pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null).itemIsLocked(allWeapon.id)) {
                        continue;
                    }
                }
                filteredWeapons.push(allWeapon);
            }
        }
        return filteredWeapons;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RandomShieldSpawner.__eclids;
    }
}
