// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
class HookWhip extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var anyHit: Bool = false;
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var18: tool.Team = owner2._team;
            e = var18.opponentsIterator.reset(var18);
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

    public override function prepare(attackSpeed: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var bumpVal: Float;
        var caltrop: en.CaltropRetiarus;
        super.prepare(attackSpeed);
        if (this.item.hasAffix("Retiarus") && !this.owner.cd.fastCheck.exists(1541406720)) {
            for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 31366) : Array<en.CaltropRetiarus>)) {
                e.destroy();
            }
            var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; } = Data.affix.byId.get("Retiarus");
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var51: Float = Math.ffloor(cast(inf.props.coolDown, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1541406720);
            if (get2 == null || var51 >= get2.frames || !false) {
                if (var51 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var51;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1541406720, var51);
                        ownerCd.fastCheck.set(1541406720, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var count: Null<Int> = inf.props.count;
            for (i in 0...cast(count, Int)) {
                bumpVal = this.owner.dir * (i + 1) * cast(inf.props.multiplier, Float);
                caltrop = new en.CaltropRetiarus(this.owner, this.owner.cx, this.owner.cy, inf.props.power, cast(inf.props.duration, Float), cast(inf.props.power2, Int));
                caltrop.init();
                caltrop.bump(bumpVal, 0.0, null);
            }
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var var10: Int;
        var var22: en.Mob;
        var var29: Bool;
        var var33: LevelMap;
        var var90: LevelMap;
        var cx2: Int;
        var var95: Int;
        var yr2: Float;
        var var35: LevelMap;
        var groundYr: Float;
        var var139: Bool;
        var var121: LevelMap;
        var var123: Int;
        var var124: Int;
        var var141: Float;
        var var142: Float;
        var var149: Float;
        var var162: Float;
        var var50: Bool;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var owner2: en.Hero = this.owner;
        if (e == null) {
            var10 = owner2.dir;
        } else {
            var10 = ((e.cx + e.xr) * 24.0 < (owner2.cx + owner2.xr) * 24.0 ? -1 : 1);
        }
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        var bumpX: Float = var10 * propsBump;
        atk.setTag(7, !super.isLastCycle());
        atk.setTag(2, super.isLastCycle());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var t: Float = cast(super.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(41, 1, 2, null);
            e.setAffectS(9, t, 0.0, null);
            if (Std.is(e, en.Mob)) {
                var22 = (cast e : en.Mob);
                if (var22._infos == null) {
                    var22._infos = Data.mob.byId.get(var22.type);
                }
                var29 = var22._infos.genTags & 1 << 2 == 0;
            } else {
                var29 = false;
            }
            if (var29 && !Std.is(e, en.mob.AmazonBase)) {
                (cast e : en.Mob).lockAiS(t);
            }
        } else {
            bumpX *= 0.5;
        }
        var owner3: en.Hero = this.owner;
        if (owner3._level != null) {
            if (owner3._level == null) {
                var33 = null;
            } else {
                var33 = owner3._level.map;
            }
            if (var33 != null) {
                if (owner3._level == null) {
                    var90 = null;
                } else {
                    var90 = owner3._level.map;
                }
                cx2 = owner3.cx;
                var95 = owner3.cy + 1;
                if (cx2 < 0 || cx2 >= var90.wid || var95 < 0 || var95 >= var90.hei || var90.collisions[cx2 + var95 * var90.wid] & 1 != 0) {
                    yr2 = owner3.yr;
                    if (owner3._level == null) {
                        var35 = null;
                    } else {
                        var35 = owner3._level.map;
                    }
                    groundYr = var35.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                    if (yr2 >= groundYr && owner3.dy == 0.0) {
                        var139 = true;
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                var121 = null;
                            } else {
                                var121 = owner3._level.map;
                            }
                            var123 = owner3.cx;
                            var124 = owner3.cy;
                            var139 = var123 >= 0 && var123 < var121.wid && var124 >= 0 && var124 < var121.hei && var121.collisions[var123 + var124 * var121.wid] & 512 != 0;
                        } else {
                            var139 = false;
                        }
                    }
                } else {
                    if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                        if (owner3._level == null) {
                            var121 = null;
                        } else {
                            var121 = owner3._level.map;
                        }
                        var123 = owner3.cx;
                        var124 = owner3.cy;
                        var139 = var123 >= 0 && var123 < var121.wid && var124 >= 0 && var124 < var121.hei && var121.collisions[var123 + var124 * var121.wid] & 512 != 0;
                    } else {
                        var139 = false;
                    }
                }
            } else {
                var139 = false;
            }
        } else {
            var139 = false;
        }
        if (var139) {
            var owner4: en.Hero = this.owner;
            if (e == null) {
                var141 = 99999.0;
            } else {
                if (e == null) {
                    var142 = 99999.0;
                } else {
                    var149 = owner4.cx + owner4.xr - (e.cx + e.xr);
                    var162 = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var142 = var149 * var149 + var162 * var162;
                }
                var141 = Math.sqrt(var142);
            }
            var50 = var141 > cast(super.get_curSkillInf().props.limit, Float);
        } else {
            var50 = true;
        }
        if ((var50 || super.isLastCycle()) && !Std.is(e, en.inter.ExplosiveBarrel)) {
            e.bump(bumpX, 0.0, null);
        }
    }
}
