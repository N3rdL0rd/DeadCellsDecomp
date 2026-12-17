// This file has been completely decompiled.
package tool.weap;

import level.Platform;
class Rapier extends tool.Cooldown.Weapon {
    public var canCrit: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
    }

    public override function onExecute(): Bool {
        var var47: Float;
        var var51: Float;
        var var53: Int;
        var pf: Platform;
        var var60: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var owner2: en.Hero = this.owner;
        var var34: Float = 0.1 * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var37: Int = (var34 > 0.0 ? 1 : -1);
            var var45: Float = 0.5 + (owner2.dx + owner2.bdx + (var34 < 0.0 ? -var34 : var34)) * 5.0;
            if (owner2.get_pf() == null) {
                var47 = 0.0;
            } else {
                var51 = owner2.cx + owner2.xr;
                if (var37 == -1) {
                    var53 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var53 = pf.left + pf.wid - 1 + 1;
                }
                var60 = var51 - var53;
                var47 = (var60 < 0.0 ? -var60 : var60);
            }
            if (var45 < var47) {
                owner2.bump(var34, 0.0, true);
            }
        }
        this.canCrit = false;
        if (this.owner.cd.fastCheck.exists(1539309568)) {
            this.canCrit = true;
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var70: tool.Team = owner3._team;
            e = var70.opponentsIterator.reset(var70);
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
        if (this.owner.cd.fastCheck.exists(1275068416) || this.owner.cd.fastCheck.exists(1539309568)) {
            this.canCrit = true;
        }
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.canCrit);
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function onOwnerAttackResultDealt(a: tool.atk.AttackData, target: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (a.isSuccess() && a.hasTag(13)) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var26: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1275068416);
            if (get2 == null || !(var26 < get2.frames) || !false) {
                if (var26 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var26;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1275068416, var26);
                        ownerCd.fastCheck.set(1275068416, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            super.setCritFeedback(this.itemInf.props.duration);
        }
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.owner.affects[3].length > 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var29: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var falseFlag: Bool = false;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1539309568);
            if (get2 == null || !(var29 < get2.frames) || falseFlag) {
                if (var29 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1539309568, var29);
                        ownerCd.fastCheck.set(1539309568, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            super.setCritFeedback(this.itemInf.props.duration);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
    }
}
