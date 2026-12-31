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
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() < 1) {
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
        }
        var enemiesToDrag: Array<Entity> = cast this.enemiesToDrag;
        enemiesToDrag.splice(0, enemiesToDrag.length);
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
                this.hitFromWeapon(e2, this._cycle);
                anyHit = true;
            }
        }
        if (anyHit && super.get_cycle() == 1) {
            this.owner.lockControlsS(cast(super.get_curSkillInf().props.duration, Float));
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1398800384, cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps, false);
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
            var mob: en.Mob = (cast e : en.Mob);
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            if (cast(mob._infos.props.bumpResistance, Float) < 1.0) {
                this.enemiesToDrag.push(e);
            }
        }
    }

    public override function tryToCancel(byWeapon: Bool): Bool {
        this.shouldDrag = false;
        return super.tryToCancel(byWeapon);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.shouldDrag && !this.owner.cd.fastCheck.exists(1398800384)) {
            this.shouldDrag = false;
            this.owner.spr.get_anim().play("AtkHookDPull", null, null);
            for (e in this.enemiesToDrag) {
                if (e.life > 0 && !e.destroyed) {
                    e.setAffectS(74, 0.1);
                    e.setAffectS(104, 0.66, Const.scaleHeroValueToTier({
var item: tool.InventItem;
                    item = this.item;
                    if (item._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        var enumParam: String;
                        switch (item.kind) {
                            case Weapon(enumParam185):
                                enumParam = enumParam185;
                            case Active(enumParam186):
                                enumParam = enumParam186;
                            case Talisman(enumParam187):
                                enumParam = enumParam187;
                            case BagItem(enumParam188):
                                enumParam = enumParam188;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam189):
                                enumParam = enumParam189;
                            case PreciousLoot(enumParam190):
                                enumParam = enumParam190;
                            case Meta(enumParam191):
                                enumParam = enumParam191;
                            case Perk(enumParam192):
                                enumParam = enumParam192;
                            case Skin(enumParam193):
                                enumParam = enumParam193;
                            case Head(enumParam194):
                                enumParam = enumParam194;
                            case Aspect(enumParam195):
                                enumParam = enumParam195;
                            case BossRushStatueUnlock(enumParam196):
                                enumParam = enumParam196;
                        }
                        item._itemData = dataItem.byId.get(enumParam);
                    }
item._itemData.props.power2; }, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), null);
                    e.setAffectS(8, (cast(super.get_curSkillInf().props.duration2, Float) * e.getDiminishingFactor(70, 1, 8, null)));
                    e.bump(-this.owner.dir * cast(this.wInfos.strikeChain[1].props.bump, Float), -0.4, null);
                    this.owner._level.fx.tailLineFree((e.cx + e.xr) * 24.0 - this.owner.dir * 24, (e.cy + e.yr) * 24.0 - e.hei * 0.5, (e.cx + e.xr) * 24.0 - this.owner.dir * 206, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 16717848, 0.6, 1.5, 0.6);
                    var eCd: tool.Cooldown;
                    eCd = e.cd;
                    var frames: Float;
                    frames = Math.ffloor(0.5 * e.cd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = eCd.fastCheck.get(593494016);
                    if (get2 != null && frames < get2.frames && false) {
                        continue;
                    }
                    if (frames <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            eCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            eCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(593494016, frames);
                            eCd.fastCheck.set(593494016, cdInst);
                            eCd.cdList.push(cdInst);
                        }
                    }
                }
            }
            var enemiesToDrag: Array<Entity> = cast this.enemiesToDrag;
            enemiesToDrag.splice(0, enemiesToDrag.length);
        }
    }
}
