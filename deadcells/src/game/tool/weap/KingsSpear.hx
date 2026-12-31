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
        var props2: Rows.StrikeRowProps = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var38: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var41: Int;
                var41 = (var38 > 0.0 ? 1 : -1);
                var var49: Float;
                var49 = 0.5 + (owner2.dx + owner2.bdx + (var38 < 0.0 ? -var38 : var38)) * 5.0;
                var var51: Float;
                if (owner2.get_pf() == null) {
                    var51 = 0.0;
                } else {
                    var var55: Float;
                    var55 = owner2.cx + owner2.xr;
                    var var57: Int;
                    if (var41 == -1) {
                        var57 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var57 = pf.left + pf.wid - 1 + 1;
                    }
                    var var64: Float;
                    var64 = var55 - var57;
                    var51 = (var64 < 0.0 ? -var64 : var64);
                }
                if (var49 < var51) {
                    (cast owner2 : Entity).bump(var38, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var69: tool.Team = owner3._team;
            e = var69.opponentsIterator.reset(var69);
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
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var13: String;
            switch (kind2) {
                case Weapon(enumParam122):
                    var13 = enumParam122;
                case Active(enumParam123):
                    var13 = enumParam123;
                case Talisman(enumParam124):
                    var13 = enumParam124;
                case BagItem(enumParam125):
                    var13 = enumParam125;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam126):
                    var13 = enumParam126;
                case PreciousLoot(enumParam127):
                    var13 = enumParam127;
                case Meta(enumParam128):
                    var13 = enumParam128;
                case Perk(enumParam129):
                    var13 = enumParam129;
                case Skin(enumParam130):
                    var13 = enumParam130;
                case Head(enumParam131):
                    var13 = enumParam131;
                case Aspect(enumParam132):
                    var13 = enumParam132;
                case BossRushStatueUnlock(enumParam133):
                    var13 = enumParam133;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1543503872));
        tool.atk.AttackUtils.hit(atk, e);
        if (e.life <= 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1545601024, cast(inf.props.duration2, Float) * this.owner.cd.baseFps, false);
            if (Std.is(e, en.Mob)) {
                this.recentDeaths++;
            }
            var recentDeaths2: Null<Int> = this.recentDeaths;
            if (recentDeaths2 == inf.props.count) {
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
