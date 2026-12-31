// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;

class KingsSpear extends tool.Cooldown.Weapon {
    public var recentDeaths: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.recentDeaths = 0;
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var value: Float = ownerDir * propsBump;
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
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam122):
                    enumParam = enumParam122;
                case Active(enumParam123):
                    enumParam = enumParam123;
                case Talisman(enumParam124):
                    enumParam = enumParam124;
                case BagItem(enumParam125):
                    enumParam = enumParam125;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam126):
                    enumParam = enumParam126;
                case PreciousLoot(enumParam127):
                    enumParam = enumParam127;
                case Meta(enumParam128):
                    enumParam = enumParam128;
                case Perk(enumParam129):
                    enumParam = enumParam129;
                case Skin(enumParam130):
                    enumParam = enumParam130;
                case Head(enumParam131):
                    enumParam = enumParam131;
                case Aspect(enumParam132):
                    enumParam = enumParam132;
                case BossRushStatueUnlock(enumParam133):
                    enumParam = enumParam133;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1543503872));
        tool.atk.AttackUtils.hit(atk, e);
        if (e.life <= 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1545601024, cast(inf.props.duration2, Float) * this.owner.cd.baseFps, false);
            if (Std.is(e, en.Mob)) {
                this.recentDeaths++;
            }
            var recentDeaths: Null<Int> = this.recentDeaths;
            if (recentDeaths == inf.props.count) {
                this.owner._level.fx.kingsSpearPowerUp(this.owner);
                var ownerCd2: tool.Cooldown;
                ownerCd2 = this.owner.cd;
                ownerCd2._setF(1543503872, cast(inf.props.duration, Float) * this.owner.cd.baseFps, false);
                this.setWeaponGlow();
                super.setCritFeedback(inf.props.duration);
                this.recentDeaths = 0;
            }
        }
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        super.onOwnerCooldownEnd(k, idx);
        switch (k) {
            case "spearDeathReset":
                this.recentDeaths = 0;
            case "spearForceCrit":
                this.setWeaponGlow();
                this.owner.onBuffEnds();
        }
    }

    public override function setWeaponGlow(): Void {
        if (this.owner.cd.fastCheck.exists(1543503872)) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: 16665857 });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
