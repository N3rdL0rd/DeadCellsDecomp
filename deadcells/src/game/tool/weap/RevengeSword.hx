// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;

class RevengeSword extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.damagedSignal.add(this.onOwnerDamaged, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.damagedSignal.remove(this.onOwnerDamaged);
    }

    public function onOwnerDamaged(a: tool.atk.AttackData): Void {
        var item: tool.InventItem = this.item;
        var d: Null<Float> = item.getItemData().props.duration;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("recentRevengeHit", cast(d, Float) * this.cd.baseFps, false);
        this.setWeaponGlow();
        super.setCritFeedback(d);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props.bump != null) {
            var owner2: en.Hero = this.owner;
            var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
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
        } else {
            var owner3: en.Hero = this.owner;
            var value6: Float = 0.1 * this.owner.dir;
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
        }
        var anyHit: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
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
        atk.setTag(2, this.cd.has("recentRevengeHit") || this.owner.curseCounter > 0);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.get_curSkillInf().props.bump != null) {
            e.setAffectS(17, 3.0);
            e.setAffectS(9, 0.25);
            e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(43, 1, 2, null));
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, -0.2, null);
        }
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        super.onOwnerCooldownEnd(k, idx);
        if (k == "recentRevengeHit") {
            this.setWeaponGlow();
        }
    }

    public override function setWeaponGlow(): Void {
        if (this.cd.has("recentRevengeHit")) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: 16731392 });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
