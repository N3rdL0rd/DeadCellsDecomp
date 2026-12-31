// This file has been completely decompiled.
package en.inter;

class RandomActivableSpawner extends en.inter.RandomWeaponSpawner {
    public static var __eclids: Array<Int> = [19345, 63211, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
        super(lvl, x, y, tier, seed, delayF);
    }

    public override function getPossibleWeapons(): Dynamic {
        var self = this;
        var allWeapons: Array<Rows.ItemRow2> = super.getPossibleWeapons();
        var filteredWeapons: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (allWeapon in allWeapons) {
            if (allWeapon.droppable && (allWeapon.group == 0 || allWeapon.group == 1 || allWeapon.group == 3) && ((cast allWeapon : Data.Item).tier1 == self.getTargetTier(self.tier) || (cast allWeapon : Data.Item).tier2 == self.getTargetTier(self.tier) || (cast allWeapon : Data.Item).tier1 == null && (cast allWeapon : Data.Item).tier2 == null)) {
                var user: User = (self._level == null ? null : self._level.game.user);
                if (user != null) {
                    var user2: User = (self._level == null ? null : self._level.game.user);
                    if (!user2.itemMeta.hasUnlockedItem(allWeapon.id) && !self._level.game.isScoring()) {
                        continue;
                    }
                }
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var cgData: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                    if (cgData.itemIsLocked(allWeapon.id)) {
                        continue;
                    }
                }
                filteredWeapons.push(allWeapon);
            }
        }
        return filteredWeapons;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RandomActivableSpawner.__eclids;
    }
}
