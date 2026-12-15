// This file has been completely decompiled.
package tool.weap;

import level.Platform;
class Crowbar extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackResultDealt, null, null, null);
    }

    public override function onExecute(): Bool {
        var var41: Int;
        var var49: Float;
        var var51: Float;
        var var55: Float;
        var var57: Int;
        var pf: Platform;
        var var64: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var38: Float = ownerDir * propsBump;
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
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var69: tool.Team = owner3._team;
            e = var69.opponentsIterator.reset(var69);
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
        atk.setTag(2, this.owner.cd.fastCheck.exists(1302331392) || Std.is(e, en.Mob) && (cast e : en.Mob).hasTag("Monster"));
        tool.atk.AttackUtils.hit(atk, e);
    }

    public function onOwnerAttackResultDealt(a: tool.atk.AttackData, target: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        if (Std.is(target, en.inter.Door) || Std.is(target, en.inter.door.EtheralDoor)) {
            var duration: Null<Float> = this.itemInf.props.duration;
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var28: Float = Math.ffloor(cast(duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1302331392);
            if (get2 == null || !(var28 < get2.frames) || !false) {
                if (var28 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var28;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1302331392, var28);
                        ownerCd.fastCheck.set(1302331392, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            super.setCritFeedback(duration);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackResultDealt);
    }
}
