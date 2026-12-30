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
        var var49: Float = 0.2 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var54: Int = (var49 > 0.0 ? 1 : -1);
            var var62: Float = 0.5 + (owner2.dx + owner2.bdx + (var49 < 0.0 ? -var49 : var49)) * 5.0;
            var var64: Float;
            if (owner2.get_pf() == null) {
                var64 = 0.0;
            } else {
                var var68: Float;
                var68 = owner2.cx + owner2.xr;
                var var70: Int;
                if (var54 == -1) {
                    var70 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var70 = pf.left + pf.wid - 1 + 1;
                }
                var var77: Float;
                var77 = var68 - var70;
                var64 = (var77 < 0.0 ? -var77 : var77);
            }
            if (var62 < var64) {
                (cast owner2 : Entity).bump(var49, 0.0, true);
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
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var30: String;
            switch (kind2) {
                case Weapon(enumParam144):
                    var30 = enumParam144;
                case Active(enumParam145):
                    var30 = enumParam145;
                case Talisman(enumParam146):
                    var30 = enumParam146;
                case BagItem(enumParam147):
                    var30 = enumParam147;
                case __D_Passive:
                    var30 = null;
                case Consumable(enumParam148):
                    var30 = enumParam148;
                case PreciousLoot(enumParam149):
                    var30 = enumParam149;
                case Meta(enumParam150):
                    var30 = enumParam150;
                case Perk(enumParam151):
                    var30 = enumParam151;
                case Skin(enumParam152):
                    var30 = enumParam152;
                case Head(enumParam153):
                    var30 = enumParam153;
                case Aspect(enumParam154):
                    var30 = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    var30 = enumParam155;
            }
            item3._itemData = dataItem.byId.get(var30);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner5._team == null) {
            e = null;
        } else {
            var var136: tool.Team = owner5._team;
            e = var136.opponentsIterator.reset(var136);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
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
        var var45: Float = 0.2 * this.owner.dir * e.getDiminishingFactor(52, 2, 10, null);
        e.bump(var45, 0.0, null);
    }
}
