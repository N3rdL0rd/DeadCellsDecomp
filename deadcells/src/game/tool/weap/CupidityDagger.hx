// This file has been completely decompiled.
package tool.weap;

import level.Platform;
class CupidityDagger extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner.heroSignals.moneyGainedSignal.add(this.onOwnerGainedMoney, null, null, null);
    }

    public override function onExecute(): Bool {
        var var46: Float;
        var var50: Float;
        var var52: Int;
        var pf: Platform;
        var var59: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.65);
        var owner2: en.Hero = this.owner;
        var var33: Float = (super.isLastCycle() ? 0.35 : 0.2) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var36: Int = (var33 > 0.0 ? 1 : -1);
            var var44: Float = 0.5 + (owner2.dx + owner2.bdx + (var33 < 0.0 ? -var33 : var33)) * 5.0;
            if (owner2.get_pf() == null) {
                var46 = 0.0;
            } else {
                var50 = owner2.cx + owner2.xr;
                if (var36 == -1) {
                    var52 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var52 = pf.left + pf.wid - 1 + 1;
                }
                var59 = var50 - var52;
                var46 = (var59 < 0.0 ? -var59 : var59);
            }
            if (var44 < var46) {
                owner2.bump(var33, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var64: tool.Team = owner3._team;
            e = var64.opponentsIterator.reset(var64);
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
        atk.setTag(2, super.get_curSkillInf().canCrit && this.owner.cd.fastCheck.exists(1306525696));
        tool.atk.AttackUtils.hit(atk, e);
        var ownerDir: Float = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        e.bump(ownerDir * propsBump, 0.0, null);
        if (super.isLastCycle()) {
            if (Std.is(e, en.Mob) && e.life <= 0 && this.item.hasAffix("GoldRain")) {
                this.dropAdditionalGold((cast e : en.Mob));
            }
            var propsBump2: Float = cast(super.get_curSkillInf().props.bump, Float);
            e.bump(0.0, 0.0 - propsBump2, null);
            this.owner._level.viewport.shakeS(0.0, 0.8, 0.4);
        }
    }

    public function dropAdditionalGold(m: en.Mob): Void {
        if (m.cd.fastCheck.exists(668991488) || m.isTrashMob()) {
            return;
        }
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("GoldRain");
        var doDrop: ((Int, Float) -> Void) = (this_, amount) -> {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGoldCombo(this_), this.owner._level, m.cx, m.cy);
        droppedGold.dy = Math.random() * amount * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * amount * (Std.random(2) * 2 - 1);
        return;
    };
        var goldAmount: Null<Int> = inf.props.count;
        var speed: Int = 1;
        var totalDropped: Int = 0;
        var dropNumber: Int = Std.int(cast(inf.props.count, Int) / 10.0);
        var i: Int = 0;
        var var23: Int = dropNumber - 1;
        while (i < var23) {
            i++;
            var droppedAmount: Int = Math.floor(cast(goldAmount, Int) / dropNumber);
            totalDropped += droppedAmount;
            doDrop(droppedAmount, speed);
        }
        if (cast(goldAmount, Int) - totalDropped > 0) {
            doDrop(cast(goldAmount, Int) - totalDropped, speed);
        }
    }

    public function onOwnerGainedMoney(v: Int): Void {
        var cdInst: tool.Cooldown.CdInst;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var24: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1306525696);
        if (get2 == null || !(var24 < get2.frames) || !false) {
            if (var24 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var24;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1306525696, var24);
                    ownerCd.fastCheck.set(1306525696, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        super.setCritFeedback(this.itemInf.props.duration);
    }

    public override function dispose(): Void {
        super.dispose();
        this.owner.heroSignals.moneyGainedSignal.remove(this.onOwnerGainedMoney);
    }
}
