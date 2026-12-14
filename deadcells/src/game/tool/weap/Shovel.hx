// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import ui.HUD;

class Shovel extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if ((pr.Game.ME != null || pr.Game.ME.hero != null) && this.owner.hasSkin(null, "ShovelKnight")) {
            var hud2: HUD = pr.Game.ME.hud;
            var item2: tool.InventItem = this.item;
            var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("ShovelKnight");
            hud2.updateIcon(item2, Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
        }
    }

    public override function onExecute(): Bool {
        var var45: Int;
        var var53: Float;
        var var55: Float;
        var var59: Float;
        var var61: Int;
        var pf: Platform;
        var var68: Float;
        var var85: Int;
        var var95: Float;
        var var98: Float;
        var var102: Float;
        var var105: Int;
        var pf2: Platform;
        var var114: Float;
        var var130: Int;
        var var140: Float;
        var var143: Float;
        var var147: Float;
        var var150: Int;
        var pf3: Platform;
        var var159: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
        this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                var owner2: en.Hero = this.owner;
                var var40: Float = 0.1 * this.owner.dir;
                if (owner2.life > 0 && !owner2.destroyed) {
                    var45 = (var40 > 0.0 ? 1 : -1);
                    var53 = 0.5 + (owner2.dx + owner2.bdx + (var40 < 0.0 ? -var40 : var40)) * 5.0;
                    if (owner2.get_pf() == null) {
                        var55 = 0.0;
                    } else {
                        var59 = owner2.cx + owner2.xr;
                        if (var45 == -1) {
                            var61 = owner2.get_pf().left;
                        } else {
                            pf = owner2.get_pf();
                            var61 = pf.left + pf.wid - 1 + 1;
                        }
                        var68 = var59 - var61;
                        var55 = (var68 < 0.0 ? -var68 : var68);
                    }
                    if (var53 < var55) {
                        owner2.bump(var40, 0.0, true);
                    }
                }
            case 1:
                var owner3: en.Hero = this.owner;
                var var80: Float = cast(super.get_curSkillInf().props.bump, Float) * 0.5 * this.owner.dir;
                if (owner3.life > 0 && !owner3.destroyed) {
                    var85 = (var80 > 0.0 ? 1 : -1);
                    var95 = 0.5 + (owner3.dx + owner3.bdx + (var80 < 0.0 ? -var80 : var80)) * 5.0;
                    if (owner3.get_pf() == null) {
                        var98 = 0.0;
                    } else {
                        var102 = owner3.cx + owner3.xr;
                        if (var85 == -1) {
                            var105 = owner3.get_pf().left;
                        } else {
                            pf2 = owner3.get_pf();
                            var105 = pf2.left + pf2.wid - 1 + 1;
                        }
                        var114 = var102 - var105;
                        var98 = (var114 < 0.0 ? -var114 : var114);
                    }
                    if (var95 < var98) {
                        owner3.bump(var80, 0.0, true);
                    }
                }
            case 2:
                var owner4: en.Hero = this.owner;
                var var125: Float = 0.2 * this.owner.dir;
                if (owner4.life > 0 && !owner4.destroyed) {
                    var130 = (var125 > 0.0 ? 1 : -1);
                    var140 = 0.5 + (owner4.dx + owner4.bdx + (var125 < 0.0 ? -var125 : var125)) * 5.0;
                    if (owner4.get_pf() == null) {
                        var143 = 0.0;
                    } else {
                        var147 = owner4.cx + owner4.xr;
                        if (var130 == -1) {
                            var150 = owner4.get_pf().left;
                        } else {
                            pf3 = owner4.get_pf();
                            var150 = pf3.left + pf3.wid - 1 + 1;
                        }
                        var159 = var147 - var150;
                        var143 = (var159 < 0.0 ? -var159 : var159);
                    }
                    if (var140 < var143) {
                        owner4.bump(var125, 0.0, true);
                    }
                }
        }
        var anyHit: Bool = false;
        var owner5: en.Hero = this.owner;
        if (owner5._team == null) {
            e = null;
        } else {
            var var166: tool.Team = owner5._team;
            e = var166.opponentsIterator.reset(var166);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var f: Float;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (super.get_cycle() == 1) {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir * e.getDiminishingFactor(48, 1, 5, null), -0.1, null);
        } else {
            if (super.isLastCycle()) {
                f = e.getDiminishingFactor(48, 4, 20, null);
                e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir * f, -0.37, null);
                e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(49, 4, 15, null), 0.0, null);
                this.owner._level.viewport.shakeS(1.0, 0.3, 0.6);
            }
        }
    }
}
