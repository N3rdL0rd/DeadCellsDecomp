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
        var var32: Float = 0.2 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var36: Int = (var32 > 0.0 ? 1 : -1);
            var var44: Float = 0.5 + (owner2.dx + owner2.bdx + (var32 < 0.0 ? -var32 : var32)) * 5.0;
            var var46: Float;
            if (owner2.get_pf() == null) {
                var46 = 0.0;
            } else {
                var var50: Float;
                var50 = owner2.cx + owner2.xr;
                var var52: Int;
                if (var36 == -1) {
                    var52 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var52 = pf.left + pf.wid - 1 + 1;
                }
                var var59: Float;
                var59 = var50 - var52;
                var46 = (var59 < 0.0 ? -var59 : var59);
            }
            if (var44 < var46) {
                (cast owner2 : Entity).bump(var32, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var64: tool.Team = owner3._team;
            e = var64.opponentsIterator.reset(var64);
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
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item2.kind;
                var var21: String;
                switch (kind2) {
                    case Weapon(enumParam133):
                        var21 = enumParam133;
                    case Active(enumParam134):
                        var21 = enumParam134;
                    case Talisman(enumParam135):
                        var21 = enumParam135;
                    case BagItem(enumParam136):
                        var21 = enumParam136;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam137):
                        var21 = enumParam137;
                    case PreciousLoot(enumParam138):
                        var21 = enumParam138;
                    case Meta(enumParam139):
                        var21 = enumParam139;
                    case Perk(enumParam140):
                        var21 = enumParam140;
                    case Skin(enumParam141):
                        var21 = enumParam141;
                    case Head(enumParam142):
                        var21 = enumParam142;
                    case Aspect(enumParam143):
                        var21 = enumParam143;
                    case BossRushStatueUnlock(enumParam144):
                        var21 = enumParam144;
                }
                item2._itemData = dataItem.byId.get(var21);
            }
            var var24: Float = Const.scaleHeroValueToTier(item2._itemData.props.power2, this.owner.getRelevantTierFor(this.item));
            var24 *= 1.0 + this.item.getDamageBonus();
            e.setAffectS(104, 0.66, var24, null);
        }
        if (atk.isSuccess() && Std.is(e, en.Mob) && (cast e : en.Mob).hasSkillCharging()) {
            if (e.affects[8].length <= 0) {
                var var82: Float;
                var82 = cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(34, 1, 8, null);
                e.setAffectS(8, var82);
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
