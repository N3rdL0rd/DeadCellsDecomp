// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;
class HandHook extends tool.Cooldown.Weapon {
    public var shouldDrag: Bool;
    public var enemiesToDrag: Array<Entity>;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.shouldDrag = false;
        this.enemiesToDrag = ([] : Array<Entity>);
    }

    public override function onExecute(): Bool {
        var var49: Int;
        var var57: Float;
        var var59: Float;
        var var63: Float;
        var var65: Int;
        var pf: Platform;
        var var72: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() < 1) {
            var owner2: en.Hero = this.owner;
            var var45: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var49 = (var45 > 0.0 ? 1 : -1);
                var57 = 0.5 + (owner2.dx + owner2.bdx + (var45 < 0.0 ? -var45 : var45)) * 5.0;
                if (owner2.get_pf() == null) {
                    var59 = 0.0;
                } else {
                    var63 = owner2.cx + owner2.xr;
                    if (var49 == -1) {
                        var65 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var65 = pf.left + pf.wid - 1 + 1;
                    }
                    var72 = var63 - var65;
                    var59 = (var72 < 0.0 ? -var72 : var72);
                }
                if (var57 < var59) {
                    owner2.bump(var45, 0.0, true);
                }
            }
        }
        var enemiesToDrag2: Array<Entity> = cast this.enemiesToDrag;
        enemiesToDrag2.splice(0, enemiesToDrag2.length);
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var79: tool.Team = owner3._team;
            e = var79.opponentsIterator.reset(var79);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, this._cycle);
                anyHit = true;
            }
        }
        if (anyHit && super.get_cycle() == 1) {
            this.owner.lockControlsS(cast(super.get_curSkillInf().props.duration, Float));
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var104: Float = Math.ffloor(cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1398800384);
            if (get2 == null || var104 >= get2.frames || !false) {
                if (var104 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var104;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1398800384, var104);
                        ownerCd.fastCheck.set(1398800384, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            this.shouldDrag = true;
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (_cycle == 1 && atk.isSuccess() && e.life > 0 && !e.destroyed && Std.is(e, en.Mob)) {
            (cast e : en.Mob).interruptSkills();
            var propsColor: Int = cast(super.get_curSkillInf().props.color, Int);
            e.colorBlink(propsColor, cast 1, 0.3);
            e.spr.get_anim().suspendForF(18.0);
            var var37: en.Mob = (cast e : en.Mob);
            if (var37._infos == null) {
                var37._infos = Data.mob.byId.get(var37.type);
            }
            if (cast(var37._infos.props.bumpResistance, Float) < 1.0) {
                this.enemiesToDrag.push(e);
            }
        }
    }

    public override function tryToCancel(byWeapon: Bool): Bool {
        this.shouldDrag = false;
        return super.tryToCancel(byWeapon);
    }

    public override function fixedUpdate(): Void {
        var item2: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var27: String = "";
        var var29: Float;
        var var90: Float;
        var eCd: tool.Cooldown;
        var var162: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.shouldDrag && !this.owner.cd.fastCheck.exists(1398800384)) {
            this.shouldDrag = false;
            this.owner.spr.get_anim().play("AtkHookDPull", null, null);
            for (e in this.enemiesToDrag) {
                if (e.life > 0 && !e.destroyed) {
                    e.setAffectS(74, 0.1, 0.0, null);
                    item2 = this.item;
                    if (item2._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item2.kind;
                        switch (kind2) {
                            case Weapon(enumParam185):
                                var27 = enumParam185;
                            case Active(enumParam186):
                                var27 = enumParam186;
                            case Talisman(enumParam187):
                                var27 = enumParam187;
                            case BagItem(enumParam188):
                                var27 = enumParam188;
                            case __D_Passive:
                                var27 = null;
                            case Consumable(enumParam189):
                                var27 = enumParam189;
                            case PreciousLoot(enumParam190):
                                var27 = enumParam190;
                            case Meta(enumParam191):
                                var27 = enumParam191;
                            case Perk(enumParam192):
                                var27 = enumParam192;
                            case Skin(enumParam193):
                                var27 = enumParam193;
                            case Head(enumParam194):
                                var27 = enumParam194;
                            case Aspect(enumParam195):
                                var27 = enumParam195;
                            case BossRushStatueUnlock(enumParam196):
                                var27 = enumParam196;
                        }
                        item2._itemData = dataItem.byId.get(var27);
                    }
                    var29 = Const.scaleHeroValueToTier(item2._itemData.props.power2, this.owner.getRelevantTierFor(this.item));
                    var29 *= 1.0 + this.item.getDamageBonus();
                    e.setAffectS(104, 0.66, var29, null);
                    var90 = cast(super.get_curSkillInf().props.duration2, Float) * e.getDiminishingFactor(70, 1, 8, null);
                    e.setAffectS(8, var90, 0.0, null);
                    e.bump(-this.owner.dir * cast(this.wInfos.strikeChain[1].props.bump, Float), -0.4, null);
                    this.owner._level.fx.tailLineFree((e.cx + e.xr) * 24.0 - this.owner.dir * 24, (e.cy + e.yr) * 24.0 - e.hei * 0.5, (e.cx + e.xr) * 24.0 - this.owner.dir * 206, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 16717848, 0.6, 1.5, 0.6);
                    eCd = e.cd;
                    var162 = Math.ffloor(0.5 * e.cd.baseFps * 1000.0) / 1000.0;
                    get2 = eCd.fastCheck.get(593494016);
                    if (get2 != null && var162 < get2.frames && false) {
                        continue;
                    }
                    if (var162 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var162;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(593494016, var162);
                            eCd.fastCheck.set(593494016, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            var enemiesToDrag2: Array<Entity> = cast this.enemiesToDrag;
            enemiesToDrag2.splice(0, enemiesToDrag2.length);
        }
    }
}
