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
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam59):
                    enumParam = enumParam59;
                case Active(enumParam60):
                    enumParam = enumParam60;
                case Talisman(enumParam61):
                    enumParam = enumParam61;
                case BagItem(enumParam62):
                    enumParam = enumParam62;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam63):
                    enumParam = enumParam63;
                case PreciousLoot(enumParam64):
                    enumParam = enumParam64;
                case Meta(enumParam65):
                    enumParam = enumParam65;
                case Perk(enumParam66):
                    enumParam = enumParam66;
                case Skin(enumParam67):
                    enumParam = enumParam67;
                case Head(enumParam68):
                    enumParam = enumParam68;
                case Aspect(enumParam69):
                    enumParam = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    enumParam = enumParam70;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var d: Null<Float> = item._itemData.props.duration;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1272971264, cast(d, Float) * this.cd.baseFps, false);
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
        } else {
            var owner3: en.Hero = this.owner;
            var value6: Float = 0.1 * this.owner.dir;
            if (owner3.life > 0 && !owner3.destroyed) {
                var n2: Int;
                n2 = (value6 > 0.0 ? 1 : -1);
                var value7: Float;
                value7 = 0.5 + (owner3.dx + owner3.bdx + (value6 < 0.0 ? -value6 : value6)) * 5.0;
                var value8: Float;
                if (owner3.get_pf() == null) {
                    value8 = 0.0;
                } else {
                    var value9: Float;
                    value9 = owner3.cx + owner3.xr;
                    var left2: Int;
                    if (n2 == -1) {
                        left2 = owner3.get_pf().left;
                    } else {
                        var pf2: Platform;
                        pf2 = owner3.get_pf();
                        left2 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var value10: Float;
                    value10 = value9 - left2;
                    value8 = (value10 < 0.0 ? -value10 : value10);
                }
                if (value7 < value8) {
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
        atk.setTag(2, this.cd.fastCheck.exists(1272971264) || this.owner.curseCounter > 0);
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
        if (this.cd.fastCheck.exists(1272971264)) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: 16731392 });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
