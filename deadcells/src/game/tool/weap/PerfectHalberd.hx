// This file has been completely decompiled.
package tool.weap;

import level.Platform;

class PerfectHalberd extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.attackReceivedSignal.add(this.onOwnerAttackResultReceived, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackReceivedSignal.remove(this.onOwnerAttackResultReceived);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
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
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        if (super.isLastCycle()) {
            var owner4: en.Hero = this.owner;
            var owner5: en.Hero = this.owner;
            var fx2: Fx = this.owner._level.fx;
            fx2.longHitLine((owner4.cx + owner4.xr) * 24.0, (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5 + (super.get_curSkillInf().fxProps.fxOffset != null ? cast(super.get_curSkillInf().fxProps.fxOffset[1], Int) : 0), this.owner.dir, super.get_curSkillInf().area.width * 24.0, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit && !this.owner.cd.has("perfectHalberdRecentHit"));
        atk.addTag(15);
        tool.atk.AttackUtils.hit(atk, e);
        if (e.life <= 0 && this.owner.cd.has("perfectHalberdHitDelay")) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.unset("perfectHalberdHitDelay");
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        var propsPrct: Null<Float>;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        var propsPrct3: Float;
        var typeof: Type.ValueType;
        var propsPrct4: String;
        var propsPrct5: Array<Float>;
        var propsPrct6: Float;
        var value: Float;
        var seed: Float;
        var value2: Float;
        var value3: Float;
        var propsPrct7: Float;
        var propsPrct8: Float;
        var seed2: Float;
        var almostPerfectDelay: Float;
        var ownerCd: tool.Cooldown;
        if (a.isSuccess()) {
            if (this.item.hasAffix("AlmostPerfect")) {
                propsPrct = Data.affix.byId.get("DevilMayComb").props.prct2;
                propsPrct3 = Const.toFloat(propsPrct, flag);
                almostPerfectDelay = propsPrct3 + 0.5;
                ownerCd = this.owner.cd;
                ownerCd.setF("perfectHalberdHitDelay", almostPerfectDelay * this.owner.cd.baseFps, false);
            } else {
                this.stopCrit();
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.owner.cd.has("perfectHalberdHitDelay")) {
            var frames: Float = this.owner.cd.getF("perfectHalberdHitDelay");
            flag = frames / this.owner.cd.baseFps < 0.5;
        } else {
            flag = false;
        }
        if (flag) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.unset("perfectHalberdHitDelay");
            this.stopCrit();
        }
        if (!this.owner.cd.has("perfectHalberdRecentHit")) {
            super.setCritFeedback(cast 99999);
        }
    }

    public function stopCrit(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd.setF("perfectHalberdRecentHit", cast(this.itemInf.props.lock, Float) * this.owner.cd.baseFps, false);
        super.stopCritFeedback();
    }
}
