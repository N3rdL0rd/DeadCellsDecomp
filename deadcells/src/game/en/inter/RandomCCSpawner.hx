// This file has been completely decompiled.
package en.inter;

class RandomCCSpawner extends en.inter.RandomWeaponSpawner {
    public static var __eclids: Array<Int> = [25679, 63211, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, tier: String, seed: Int, delayF: Int) {
        super(lvl, x, y, tier, seed, delayF);
    }

    public override function getPossibleWeapons(): Dynamic {
        var self = this;
        var allWeapons: Array<Data.Item> = super.getPossibleWeapons();
        var filteredWeapons: Array<Data.Item> = ([] : Array<Data.Item>);
        for (allWeapon in allWeapons) {
            if (allWeapon.droppable && allWeapon.group == Data.Item_group.Melee && (allWeapon.tier1 == super.getTargetTier(self.tier) || allWeapon.tier2 == super.getTargetTier(self.tier))) {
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
        return en.inter.RandomCCSpawner.__eclids;
    }
}
