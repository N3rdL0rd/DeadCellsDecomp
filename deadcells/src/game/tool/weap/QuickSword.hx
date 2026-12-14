// This file has been completely decompiled.
package tool.weap;

import level.Platform;
class QuickSword extends tool.Cooldown.Weapon {
    public var chainHits: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.chainHits = 0;
        super(o, i);
        this.owner.heroSignals.damagedSignal.add(this.onOwnerDamaged, null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.damagedSignal.remove(this.onOwnerDamaged);
    }

    public override function onExecute(): Bool {
        var var46: Int;
        var var54: Float;
        var var56: Float;
        var var60: Float;
        var var62: Int;
        var pf: Platform;
        var var69: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        if (!this.cd.fastCheck.exists(1270874112)) {
            this.chainHits = 0;
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var43: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var46 = (var43 > 0.0 ? 1 : -1);
                var54 = 0.5 + (owner2.dx + owner2.bdx + (var43 < 0.0 ? -var43 : var43)) * 5.0;
                if (owner2.get_pf() == null) {
                    var56 = 0.0;
                } else {
                    var60 = owner2.cx + owner2.xr;
                    if (var46 == -1) {
                        var62 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var62 = pf.left + pf.wid - 1 + 1;
                    }
                    var69 = var60 - var62;
                    var56 = (var69 < 0.0 ? -var69 : var69);
                }
                if (var54 < var56) {
                    owner2.bump(var43, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var74: tool.Team = owner3._team;
            e = var74.opponentsIterator.reset(var74);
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
        var cdInst: tool.Cooldown.CdInst;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var29: Float = this.chainHits / cast(this.itemInf.props.count, Int);
        atk.dmgMultiplier += cast(this.itemInf.props.prct, Float) * (var29 < 0.0 ? 0.0 : (var29 > 1.0 ? 1.0 : var29));
        atk.setTag(2, super.get_curSkillInf().canCrit && cast(this.itemInf.props.count, Int) < this.chainHits);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.chainHits++;
            var cd2: tool.Cooldown = this.cd;
            var var55: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1270874112);
            if (get2 == null || var55 >= get2.frames || !false) {
                if (var55 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var55;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1270874112, var55);
                        cd2.fastCheck.set(1270874112, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            if (cast(this.itemInf.props.count, Int) < this.chainHits) {
                super.setCritFeedback(this.itemInf.props.duration);
            }
        }
    }

    public function onOwnerDamaged(a: tool.atk.AttackData): Void {
        if (a.isSuccess()) {
            this.chainHits = 0;
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1270874112);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            super.stopCritFeedback();
        }
    }
}
