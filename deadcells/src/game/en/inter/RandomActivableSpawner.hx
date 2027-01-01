// This file has been completely decompiled.
package en.inter;

class RandomActivableSpawner extends en.inter.RandomWeaponSpawner {
    public static var __eclids: Array<Int> = [19345, 63211, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
        super(lvl, x, y, tier, seed, delayF);
    }

    public override function getPossibleWeapons(): Dynamic {
        var self = this;
        var allWeapons: Array<Data.Item> = super.getPossibleWeapons();
        var filteredWeapons: Array<Data.Item> = ([] : Array<Data.Item>);
        for (allWeapon in allWeapons) {
            if (allWeapon.droppable && (allWeapon.group == Data.Item_group.DeployedTrap || allWeapon.group == Data.Item_group.Grenade || allWeapon.group == Data.Item_group.Power) && (allWeapon.tier1 == self.getTargetTier(self.tier) || allWeapon.tier2 == self.getTargetTier(self.tier) || allWeapon.tier1 == null && allWeapon.tier2 == null)) {
                var user: User = (self._level == null ? null : self._level.game.user);
                if (user != null) {
                    var user2: User = (self._level == null ? null : self._level.game.user);
                    if (!user2.itemMeta.hasUnlockedItem(allWeapon.id.toString()) && !self._level.game.isScoring()) {
                        continue;
                    }
                }
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null) {
                    var cgData: CustomGameData = (pr.Game.ME != null && pr.Game.ME.data.cgData != null ? pr.Game.ME.data.cgData : null);
                    if (cgData.itemIsLocked(allWeapon.id.toString())) {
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
