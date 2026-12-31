// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class StunMace extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var owner2: en.Hero = this.owner;
        var value: Float = 0.2 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var value3: Float;
            if (owner2.get_pf() == null) {
                value3 = 0.0;
            } else {
                var value4: Float;
                value4 = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value5: Float;
                value5 = value4 - left;
                value3 = (value5 < 0.0 ? -value5 : value5);
            }
            if (value2 < value3) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        if (super.get_cycle() == 0 || super.get_cycle() == 2) {
            this.owner.breakBreakableGround(this.owner.cx + this.owner.dir * 3, this.owner.cy);
            if (super.checkGroundHit(3)) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner4: en.Hero;
                owner4 = this.owner;
                this.owner._level.fx.groundStones((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24 * 3, (owner4.cy + owner4.yr) * 24.0, null, null);
            }
        }
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam144):
                    enumParam = enumParam144;
                case Active(enumParam145):
                    enumParam = enumParam145;
                case Talisman(enumParam146):
                    enumParam = enumParam146;
                case BagItem(enumParam147):
                    enumParam = enumParam147;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam148):
                    enumParam = enumParam148;
                case PreciousLoot(enumParam149):
                    enumParam = enumParam149;
                case Meta(enumParam150):
                    enumParam = enumParam150;
                case Perk(enumParam151):
                    enumParam = enumParam151;
                case Skin(enumParam152):
                    enumParam = enumParam152;
                case Head(enumParam153):
                    enumParam = enumParam153;
                case Aspect(enumParam154):
                    enumParam = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    enumParam = enumParam155;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner5._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, e.affects[8].length > 0 || e.affects[15].length > 0 || e.affects[23].length > 0);
        tool.atk.AttackUtils.hit(atk, e);
        var value: Float = 0.2 * this.owner.dir * e.getDiminishingFactor(52, 2, 10, null);
        e.bump(value, 0.0, null);
    }
}
