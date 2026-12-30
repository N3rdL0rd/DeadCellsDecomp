// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;

class Comb extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        var anyHit: Bool = false;
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var22: tool.Team = owner2._team;
            e = var22.opponentsIterator.reset(var22);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (anyHit && super.get_cycle() == 0) {
            this.owner._level.viewport.bumpAng(0.5 * Math.PI, 1.0);
            this.owner._level.viewport.shakeS(0.5, 0.5, 0.2);
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var25: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        atk.setTag(2, !var25);
        atk.setTag(15, true);
        e.setAffectS(63, 3.0);
        var var31: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        atk.setTag(2, !var31);
        if (this.item.hasAffix("DevilMayComb")) {
            var owner2: en.Hero = this.owner;
            var var38: Bool = owner2._level != null && (owner2._level == null ? null : owner2._level.map) != null && ((owner2._level == null ? null : owner2._level.map).hasColl(owner2.cx, owner2.cy + 1) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0 || !owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner2._level == null ? null : owner2._level.map); var slopeX: Int = owner2.cx; var slopeY: Int = owner2.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            var var315: Bool;
            if (!var38) {
                var var41: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var315 = !var41;
            } else {
                var315 = false;
            }
            if (var315) {
                var atkDmgMultiplier: Float = atk.dmgMultiplier;
                var propsPrct2: Dynamic = (cast Data.affix.byId.get("DevilMayComb") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct2;
                var var40: Float;
                var var2A: libs.Rand = null;
                var var3A: Bool = false;
                if (propsPrct2 == null) {
                    var40 = 0.0;
                } else {
                    var typeof2A: Type.ValueType = Type.typeof(propsPrct2);
                    switch (typeof2A) {
                        case TInt, TFloat:
                            var40 = cast(propsPrct2, Float);
                        case TBool:
                            var40 = (cast(propsPrct2, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var15A: Array<Float>;
                            var15A = propsPrct2;
                            if (var15A.length == 1) {
                                if (var3A || Cdb.NO_RANDOM) {
                                    var40 = var15A[0];
                                } else {
                                    var var41A: Float = var15A[0];
                                    var var19A: Float;
                                    if (var2A == null) {
                                        var19A = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var51A: Float = (var2A.seed * 16807.0) % 2147483647.0;
                                        var2A.seed = var51A;
                                        var19A = 0.9 + ((Std.int(var51A) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var63A: Float = var41A * var19A;
                                    var40 = (Type.typeof(var15A[0]) == Type.ValueType.TInt ? Std.int((var63A > 0.0 ? var63A + 0.5 : (var63A < 0.0 ? var63A - 0.5 : 0.0))) : var63A);
                                }
                            } else {
                                if (var3A) {
                                    var40 = (var15A[0] + var15A[1]) * 0.5;
                                } else {
                                    if (var2A == null) {
                                        var var94A: Float = var15A[0];
                                        var var100A: Float = var15A[1];
                                        var40 = var94A + Math.random() * (var100A - var94A);
                                    } else {
                                        var var110A: Float = var15A[0];
                                        var var118A: Float = (var2A.seed * 16807.0) % 2147483647.0;
                                        var2A.seed = var118A;
                                        var40 = var110A + ((Std.int(var118A) & 1073741823) : Int) % 10007 / 10007.0 * (var15A[1] - var110A);
                                    }
                                }
                            }
                        case TClass(String):
                            var40 = cast(Std.parseInt("0x" + (propsPrct2 == null ? null : Std.string(propsPrct2)).substr(1, 999)), Int);
                        default:
                            var40 = 0.0;
                    }
                }
                atk.dmgMultiplier = atkDmgMultiplier + var40;
            } else {
                var owner3: en.Hero = this.owner;
                var var483: Bool = owner3._level != null && (owner3._level == null ? null : owner3._level.map) != null && ((owner3._level == null ? null : owner3._level.map).hasColl(owner3.cx, owner3.cy + 1) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0 || !owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1 && ({ var slopeMap: LevelMap = (owner3._level == null ? null : owner3._level.map); var slopeX: Int = owner3.cx; var slopeY: Int = owner3.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!var483) {
                    var var546: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    if (var546) {
                        atk.setTag(2, true);
                        atk.critMul = 1.0;
                    }
                    var atkDmgMultiplier2: Float = atk.dmgMultiplier;
                    var propsPrct: Dynamic = (cast Data.affix.byId.get("DevilMayComb") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
                    var var63: Float;
                    var var2B: libs.Rand = null;
                    var var3B: Bool = false;
                    if (propsPrct == null) {
                        var63 = 0.0;
                    } else {
                        var typeof2B: Type.ValueType = Type.typeof(propsPrct);
                        switch (typeof2B) {
                            case TInt, TFloat:
                                var63 = cast(propsPrct, Float);
                            case TBool:
                                var63 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var var15B: Array<Float>;
                                var15B = propsPrct;
                                if (var15B.length == 1) {
                                    if (var3B || Cdb.NO_RANDOM) {
                                        var63 = var15B[0];
                                    } else {
                                        var var41B: Float = var15B[0];
                                        var var19B: Float;
                                        if (var2B == null) {
                                            var19B = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var51B: Float = (var2B.seed * 16807.0) % 2147483647.0;
                                            var2B.seed = var51B;
                                            var19B = 0.9 + ((Std.int(var51B) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var63B: Float = var41B * var19B;
                                        var63 = (Type.typeof(var15B[0]) == Type.ValueType.TInt ? Std.int((var63B > 0.0 ? var63B + 0.5 : (var63B < 0.0 ? var63B - 0.5 : 0.0))) : var63B);
                                    }
                                } else {
                                    if (var3B) {
                                        var63 = (var15B[0] + var15B[1]) * 0.5;
                                    } else {
                                        if (var2B == null) {
                                            var var94B: Float = var15B[0];
                                            var var100B: Float = var15B[1];
                                            var63 = var94B + Math.random() * (var100B - var94B);
                                        } else {
                                            var var110B: Float = var15B[0];
                                            var var118B: Float = (var2B.seed * 16807.0) % 2147483647.0;
                                            var2B.seed = var118B;
                                            var63 = var110B + ((Std.int(var118B) & 1073741823) : Int) % 10007 / 10007.0 * (var15B[1] - var110B);
                                        }
                                    }
                                }
                            case TClass(String):
                                var63 = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                            default:
                                var63 = 0.0;
                        }
                    }
                    atk.dmgMultiplier = atkDmgMultiplier2 + var63;
                }
            }
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            if (super.get_cycle() == 0) {
                var var752: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                e.bump(0.0, var752 ? cast(super.get_curSkillInf().props.bump, Float) : cast(super.get_curSkillInf().props.bump2, Float), null);
            } else {
                var var824: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (!var824) {
                    var propsBump2: Null<Float> = super.get_curSkillInf().props.bump2;
                    var owner4: en.Hero = this.owner;
                    var var829: Float = cast(propsBump2, Float);
                    var var830: Int = (e == null ? owner4.dir : ((owner4.cx + owner4.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
                    var var844: Float = var829 * var830;
                    var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
                    e.bump(var844, propsBump, null);
                }
            }
            this.owner.disableRepellingForS(0.5, null);
        }
    }
}
