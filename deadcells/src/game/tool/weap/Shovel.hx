// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import ui.HUD;

class Shovel extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if ((pr.Game.ME != null || pr.Game.ME.hero != null) && this.owner.hasSkin(null, "ShovelKnight")) {
            var hud: HUD = pr.Game.ME.hud;
            var item: tool.InventItem = this.item;
            var truelleData: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("ShovelKnight");
            hud.updateIcon(item, Assets.truelleIcons.sub(truelleData.tile.x * truelleData.tile.size, truelleData.tile.y * truelleData.tile.size, truelleData.tile.size, truelleData.tile.size));
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                var owner2: en.Hero = this.owner;
                var value: Float = 0.1 * this.owner.dir;
                if (owner2.life > 0 && !owner2.destroyed) {
                    var n: Int;
                    n = (value > 0.0 ? 1 : -1);
                    var value2: Float;
                    value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                    var absDiff: Float;
                    if (owner2.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var ownerCellX: Float;
                        ownerCellX = owner2.cx + owner2.xr;
                        var left: Int;
                        if (n == -1) {
                            left = owner2.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = owner2.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = ownerCellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value2 < absDiff) {
                        (cast owner2 : Entity).bump(value, 0.0, true);
                    }
                }
            case 1:
                var owner3: en.Hero = this.owner;
                var value6: Float = cast(super.get_curSkillInf().props.bump, Float) * 0.5 * this.owner.dir;
                if (owner3.life > 0 && !owner3.destroyed) {
                    var n2: Int;
                    n2 = (value6 > 0.0 ? 1 : -1);
                    var value7: Float;
                    value7 = 0.5 + (owner3.dx + owner3.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
                    var absDiff: Float;
                    if (owner3.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var ownerCellX: Float;
                        ownerCellX = owner3.cx + owner3.xr;
                        var left2: Int;
                        if (n2 == -1) {
                            left2 = owner3.get_pf().left;
                        } else {
                            var pf2: Platform;
                            pf2 = owner3.get_pf();
                            left2 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = ownerCellX - left2;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value7 < absDiff) {
                        (cast owner3 : Entity).bump(value6, 0.0, true);
                    }
                }
            case 2:
                var owner4: en.Hero = this.owner;
                var value11: Float = 0.2 * this.owner.dir;
                if (owner4.life > 0 && !owner4.destroyed) {
                    var n3: Int;
                    n3 = (value11 > 0.0 ? 1 : -1);
                    var value12: Float;
                    value12 = 0.5 + (owner4.dx + owner4.bdx + (value11 < 0.0 ? -value11 : value11)) * 5.0;
                    var absDiff: Float;
                    if (owner4.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var ownerCellX: Float;
                        ownerCellX = owner4.cx + owner4.xr;
                        var left3: Int;
                        if (n3 == -1) {
                            left3 = owner4.get_pf().left;
                        } else {
                            var pf3: Platform;
                            pf3 = owner4.get_pf();
                            left3 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = ownerCellX - left3;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value12 < absDiff) {
                        (cast owner4 : Entity).bump(value11, 0.0, true);
                    }
                }
        }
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
        tool.atk.AttackUtils.hit(atk, e);
        if (super.get_cycle() == 1) {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir * e.getDiminishingFactor(48, 1, 5, null), -0.1, null);
        } else {
            if (super.isLastCycle()) {
                var f: Float;
                f = e.getDiminishingFactor(48, 4, 20, null);
                e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir * f, -0.37, null);
                e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(49, 4, 15, null));
                this.owner._level.viewport.shakeS(1.0, 0.3, 0.6);
            }
        }
    }
}
