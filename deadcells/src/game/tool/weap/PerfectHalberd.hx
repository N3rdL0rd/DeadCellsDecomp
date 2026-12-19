// This file has been completely decompiled.
package tool.weap;

import level.Platform;
class PerfectHalberd extends tool.Cooldown.Weapon {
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
        var var42: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var45: Int = (var42 > 0.0 ? 1 : -1);
            var var53: Float = 0.5 + (owner2.dx + owner2.bdx + (var42 < 0.0 ? -var42 : var42)) * 5.0;
            var var55: Float;
            if (owner2.get_pf() == null) {
                var55 = 0.0;
            } else {
                var var59: Float;
                var59 = owner2.cx + owner2.xr;
                var var61: Int;
                if (var45 == -1) {
                    var61 = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    var61 = pf.left + pf.wid - 1 + 1;
                }
                var var68: Float;
                var68 = var59 - var61;
                var55 = (var68 < 0.0 ? -var68 : var68);
            }
            if (var53 < var55) {
                owner2.bump(var42, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var var73: tool.Team = owner3._team;
            e = var73.opponentsIterator.reset(var73);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (super.isLastCycle()) {
            var owner4: en.Hero = this.owner;
            var owner5: en.Hero = this.owner;
            var fx2: Fx = this.owner._level.fx;
            var var85: Float = owner4.cx + owner4.xr;
            var var97: Float = (owner5.cy + owner5.yr) * 24.0 - owner5.hei * 0.5;
            var fxProps2: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; } = super.get_curSkillInf().fxProps;
            var var104: Int;
            if (fxProps2.fxOffset != null) {
                var104 = cast(super.get_curSkillInf().fxProps.fxOffset[1], Int);
            } else {
                var104 = 0;
            }
            fx2.longHitLine(var85 * 24.0, var97 + var104, this.owner.dir, super.get_curSkillInf().area.width * 24.0, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit && !this.owner.cd.fastCheck.exists(1296039936));
        atk.addTag(15);
        tool.atk.AttackUtils.hit(atk, e);
        if (e.life <= 0 && this.owner.cd.fastCheck.exists(1293942784)) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._unsetK(1293942784);
        }
    }

    public function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        var propsPrct2: Null<Float>;
        var var15: Float;
        var typeof2: Type.ValueType;
        var var36: String;
        var var25: Array<Float>;
        var var60: Float;
        var var29: Float;
        var var70: Float;
        var var82: Float;
        var var95: Float;
        var var113: Float;
        var var129: Float;
        var var137: Float;
        var almostPerfectDelay: Float;
        var ownerCd: tool.Cooldown;
        if (a.isSuccess()) {
            if (this.item.hasAffix("AlmostPerfect")) {
                propsPrct2 = (cast Data.affix.byId.get("DevilMayComb") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct2;
                if (propsPrct2 == null) {
                    var15 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsPrct2);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var15 = cast(propsPrct2, Float);
                        case TBool:
                            var15 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                        case TClass(var22):
                            if (var22 != hl.types.ArrayBase) {
                                if (var22 != String) {
                                    var15 = 0.0;
                                } else {
                                    if (propsPrct2 == null) {
                                        var36 = null;
                                    } else {
                                        var36 = Std.string(propsPrct2);
                                    }
                                    var15 = cast(Std.parseInt("0x" + var36.substr(1, 999)), Int);
                                }
                            } else {
                                var25 = cast cast propsPrct2;
                                if (var25.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var60 = var25[0];
                                        if (null == null) {
                                            var29 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var70 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var70;
                                            var29 = 0.9 + ((Std.int(var70) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var82 = var60 * var29;
                                        if (Type.typeof(var25[0]) == Type.ValueType.TInt) {
                                            var95 = Std.int((var82 > 0.0 ? var82 + 0.5 : (var82 < 0.0 ? var82 - 0.5 : 0.0)));
                                        } else {
                                            var95 = var82;
                                        }
                                        var15 = var95;
                                    } else {
                                        var15 = var25[0];
                                    }
                                } else {
                                    if (false) {
                                        var15 = (var25[0] + var25[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var113 = var25[0];
                                            var15 = var113 + Math.random() * (var25[1] - var113);
                                        } else {
                                            var129 = var25[0];
                                            var137 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var137;
                                            var15 = var129 + ((Std.int(var137) & 1073741823) : Int) % 10007 / 10007.0 * (var25[1] - var129);
                                        }
                                    }
                                }
                            }
                        default:
                            var15 = 0.0;
                    }
                }
                almostPerfectDelay = var15 + 0.5;
                ownerCd = this.owner.cd;
                ownerCd._setF(1293942784, almostPerfectDelay * this.owner.cd.baseFps, false);
            } else {
                this.stopCrit();
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var9: Bool;
        if (this.owner.cd.fastCheck.exists(1293942784)) {
            var get2: tool.Cooldown.CdInst = this.owner.cd.fastCheck.get(1293942784);
            var var10: Float;
            if (get2 == null) {
                var10 = 0.0;
            } else {
                var10 = get2.frames;
            }
            var9 = var10 / this.owner.cd.baseFps < 0.5;
        } else {
            var9 = false;
        }
        if (var9) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._unsetK(1293942784);
            this.stopCrit();
        }
        if (!this.owner.cd.fastCheck.exists(1296039936)) {
            super.setCritFeedback(cast 99999);
        }
    }

    public function stopCrit(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._setF(1296039936, cast(this.itemInf.props.lock, Float) * this.owner.cd.baseFps, false);
        super.stopCritFeedback();
    }
}
