// This file has been completely decompiled.
package en.inter;

class RandomBowSpawner extends en.inter.RandomWeaponSpawner {
    public static var __eclids: Array<Int> = [44941, 63211, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
        super(lvl, x, y, tier, seed, delayF);
    }

    public override function getPossibleWeapons(): Dynamic {
        var self = this;
        var allWeapons: Array<Rows.ItemRow2> = super.getPossibleWeapons();
        var filteredWeapons: Array<Rows.ItemRow2> = [];
        for (weapon in allWeapons) {
            if (weapon.droppable && weapon.group == 5 && ((cast weapon : Data.Item).tier1 == super.getTargetTier(self.tier) || (cast weapon : Data.Item).tier2 == super.getTargetTier(self.tier))) {
                var user: User = (self._level == null ? null : self._level.game.user);
                if (user != null) {
                    var user2: User = (self._level == null ? null : self._level.game.user);
                    if (!user2.itemMeta.hasUnlockedItem(weapon.id) && !self._level.game.isScoring()) {
                        continue;
                    }
                }
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var cgData: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                    if (cgData.itemIsLocked(weapon.id)) {
                        continue;
                    }
                }
                filteredWeapons.push(weapon);
            }
        }
        return filteredWeapons;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RandomBowSpawner.__eclids;
    }
}
