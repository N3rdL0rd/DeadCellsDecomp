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
        var var10: String = "";
        var cdInst: tool.Cooldown.CdInst;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam59):
                    var10 = enumParam59;
                case Active(enumParam60):
                    var10 = enumParam60;
                case Talisman(enumParam61):
                    var10 = enumParam61;
                case BagItem(enumParam62):
                    var10 = enumParam62;
                case __D_Passive:
                    var10 = null;
                case Consumable(enumParam63):
                    var10 = enumParam63;
                case PreciousLoot(enumParam64):
                    var10 = enumParam64;
                case Meta(enumParam65):
                    var10 = enumParam65;
                case Perk(enumParam66):
                    var10 = enumParam66;
                case Skin(enumParam67):
                    var10 = enumParam67;
                case Head(enumParam68):
                    var10 = enumParam68;
                case Aspect(enumParam69):
                    var10 = enumParam69;
                case BossRushStatueUnlock(enumParam70):
                    var10 = enumParam70;
            }
            item2._itemData = dataItem.byId.get(var10);
        }
        var d: Null<Float> = item2._itemData.props.duration;
        var cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(cast(d, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1272971264);
        if (get2 == null || var43 >= get2.frames || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1272971264, var43);
                    cd2.fastCheck.set(1272971264, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.setWeaponGlow();
        super.setCritFeedback(d);
    }

    public override function onExecute(): Bool {
        var var41: Int;
        var var49: Float;
        var var51: Float;
        var var55: Float;
        var var57: Int;
        var pf: Platform;
        var var64: Float;
        var var78: Int;
        var var88: Float;
        var var91: Float;
        var var95: Float;
        var var98: Int;
        var pf2: Platform;
        var var107: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var var38: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var41 = (var38 > 0.0 ? 1 : -1);
                var49 = 0.5 + (owner2.dx + owner2.bdx + (var38 < 0.0 ? -var38 : var38)) * 5.0;
                if (owner2.get_pf() == null) {
                    var51 = 0.0;
                } else {
                    var55 = owner2.cx + owner2.xr;
                    if (var41 == -1) {
                        var57 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var57 = pf.left + pf.wid - 1 + 1;
                    }
                    var64 = var55 - var57;
                    var51 = (var64 < 0.0 ? -var64 : var64);
                }
                if (var49 < var51) {
                    owner2.bump(var38, 0.0, true);
                }
            }
        } else {
            var owner3: en.Hero = this.owner;
            var var73: Float = 0.1 * this.owner.dir;
            if (owner3.life > 0 && !owner3.destroyed) {
                var78 = (var73 > 0.0 ? 1 : -1);
                var88 = 0.5 + (owner3.dx + owner3.bdx + (var73 < 0.0 ? -var73 : var73)) * 5.0;
                if (owner3.get_pf() == null) {
                    var91 = 0.0;
                } else {
                    var95 = owner3.cx + owner3.xr;
                    if (var78 == -1) {
                        var98 = owner3.get_pf().left;
                    } else {
                        pf2 = owner3.get_pf();
                        var98 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var107 = var95 - var98;
                    var91 = (var107 < 0.0 ? -var107 : var107);
                }
                if (var88 < var91) {
                    owner3.bump(var73, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner4: en.Hero = this.owner;
        if (owner4._team == null) {
            e = null;
        } else {
            var var114: tool.Team = owner4._team;
            e = var114.opponentsIterator.reset(var114);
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
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.cd.fastCheck.exists(1272971264) || this.owner.curseCounter > 0);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.get_curSkillInf().props.bump != null) {
            e.setAffectS(17, 3.0, 0.0, null);
            e.setAffectS(9, 0.25, 0.0, null);
            e.setAffectS(8, cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(43, 1, 2, null), 0.0, null);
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
