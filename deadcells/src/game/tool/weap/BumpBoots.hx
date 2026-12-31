// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class BumpBoots extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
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
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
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
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && Std.is(e, en.Mob)) {
            e.setAffectS(17, 3.0);
            e.setAffectS(65, 5.0);
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind: tool.InventItemKind;
                kind = item.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam133):
                        enumParam = enumParam133;
                    case Active(enumParam134):
                        enumParam = enumParam134;
                    case Talisman(enumParam135):
                        enumParam = enumParam135;
                    case BagItem(enumParam136):
                        enumParam = enumParam136;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam137):
                        enumParam = enumParam137;
                    case PreciousLoot(enumParam138):
                        enumParam = enumParam138;
                    case Meta(enumParam139):
                        enumParam = enumParam139;
                    case Perk(enumParam140):
                        enumParam = enumParam140;
                    case Skin(enumParam141):
                        enumParam = enumParam141;
                    case Head(enumParam142):
                        enumParam = enumParam142;
                    case Aspect(enumParam143):
                        enumParam = enumParam143;
                    case BossRushStatueUnlock(enumParam144):
                        enumParam = enumParam144;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            var scaleHeroValueToTier: Float = Const.scaleHeroValueToTier(item._itemData.props.power2, this.owner.getRelevantTierFor(this.item));
            scaleHeroValueToTier *= 1.0 + this.item.getDamageBonus();
            e.setAffectS(104, 0.66, scaleHeroValueToTier, null);
        }
        if (atk.isSuccess() && Std.is(e, en.Mob) && (cast e : en.Mob).hasSkillCharging()) {
            if (e.affects[8].length <= 0) {
                var value: Float;
                value = cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(34, 1, 8, null);
                e.setAffectS(8, value);
            }
        }
        if (super.isLastCycle() && Std.is(e, en.Mob)) {
            e.setAffectS(74, 0.1);
        }
        if (atk.hasAffix("SuperBump")) {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.multiplier, Float) * this.owner.dir, -0.37 * cast((cast Data.affix.byId.get("SuperBump") : Rows.AffixRow).props.radius, Float), null);
        } else {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, -0.37, null);
        }
    }
}
