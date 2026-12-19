// This file has been completely decompiled.
package tool.weap.sh;
class ParryShield extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockParryShield";
        this.parryAnimId = "blockEndParryShield";
    }

    public override function counterBullet(a: tool.atk.AttackData, cBullet: en.Bullet, fullParry: Bool): en.Bullet {
        super.counterBullet(a, cBullet, fullParry);
        var dirAng: Int = (this.owner.dir == 1 ? -1 : 1);
        var var11: Array<Float> = [80.0];
        var var60: Float;
        if (var11.length == 1) {
            if (Cdb.NO_RANDOM) {
                var60 = var11[0];
            } else {
                var var63: Float;
                var63 = var11[0];
                var var20: Float;
                if (null == null) {
                    var20 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var var73: Float;
                    var73 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var73;
                    var20 = 0.9 + ((Std.int(var73) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var var85: Float;
                var85 = var63 * var20;
                var var98: Float;
                if (Type.typeof(var11[0]) == Type.ValueType.TInt) {
                    var98 = Std.int((var85 > 0.0 ? var85 + 0.5 : (var85 < 0.0 ? var85 - 0.5 : 0.0)));
                } else {
                    var98 = var85;
                }
                var60 = var98;
            }
        } else {
            if (null == null) {
                var var101: Float;
                var101 = var11[0];
                var60 = var101 + Math.random() * (var11[1] - var101);
            } else {
                var var117: Float;
                var117 = var11[0];
                var var125: Float;
                var125 = (null.seed * 16807.0) % 2147483647.0;
                null.seed = var125;
                var60 = var117 + ((Std.int(var125) & 1073741823) : Int) % 10007 / 10007.0 * (var11[1] - var117);
            }
        }
        var var143: Dynamic = var60;
        var var146: Float;
        if (var143 == null) {
            var146 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(var143);
            switch (typeof2) {
                case TInt, TFloat:
                    var146 = cast(var143, Float);
                case TBool:
                    var146 = (cast(var143, Bool) == true ? 1.0 : 0.0);
                case TClass(var31):
                    if (var31 != hl.types.ArrayBase) {
                        if (var31 != String) {
                            var146 = 0.0;
                        } else {
                            var var38: String;
                            if (var143 == null) {
                                var38 = null;
                            } else {
                                var38 = Std.string(var143);
                            }
                            var146 = cast(Std.parseInt("0x" + var38.substr(1, 999)), Int);
                        }
                    } else {
                        var var16: Array<Float>;
                        var16 = var143;
                        if (var16.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var165: Float;
                                var165 = var16[0];
                                var var174: Float;
                                if (null == null) {
                                    var174 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var179: Float;
                                    var179 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var179;
                                    var174 = 0.9 + ((Std.int(var179) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var191: Float;
                                var191 = var165 * var174;
                                var var205: Float;
                                if (Type.typeof(var16[0]) == Type.ValueType.TInt) {
                                    var205 = Std.int((var191 > 0.0 ? var191 + 0.5 : (var191 < 0.0 ? var191 - 0.5 : 0.0)));
                                } else {
                                    var205 = var191;
                                }
                                var146 = var205;
                            } else {
                                var146 = var16[0];
                            }
                        } else {
                            if (false) {
                                var146 = (var16[0] + var16[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var223: Float;
                                    var223 = var16[0];
                                    var146 = var223 + Math.random() * (var16[1] - var223);
                                } else {
                                    var var239: Float;
                                    var239 = var16[0];
                                    var var247: Float;
                                    var247 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var247;
                                    var146 = var239 + ((Std.int(var247) & 1073741823) : Int) % 10007 / 10007.0 * (var16[1] - var239);
                                }
                            }
                        }
                    }
                default:
                    var146 = 0.0;
            }
        }
        var dmg: Float = var146 * cast(super.get_curSkillInf().props.pct, Float);
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        (new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.03 * (Std.random(2) * 2 - 1) + dirAng * 0.4, 1.0, 15167512)).init();
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        (new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.03 * (Std.random(2) * 2 - 1) + dirAng * 0.2, 1.0, 15167512)).init();
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        (new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) - dirAng * 0.03, 1.0, 15167512)).init();
        a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
        a.addTag(1);
        var counteredBullet: en.bu.CounteredBullet = new en.bu.CounteredBullet(this.owner, cBullet, a, (this.owner.dir == 1 ? 0.0 : 3.14) + Math.random() * 0.03 * (Std.random(2) * 2 - 1) - dirAng * 0.1, 1.0, 15167512);
        counteredBullet.init();
        return counteredBullet;
    }

    public override function counterGrenade(source: en.Grenade): Void {
        super.counterGrenade(source);
        if (Std.is(source, en.gr.EnemyGrenadeHardy)) {
            return;
        }
        for (e in source.counter(this.item, this.owner.getRelevantTierFor(this.item), false)) {
            var eDx: Float;
            eDx = e.dx;
            var eDx2: Float;
            eDx2 = e.dx;
            e.dx = (eDx > 0.0 ? 1 : (eDx < 0.0 ? -1 : 0)) * ((eDx2 < 0.0 ? -eDx2 : eDx2) <= 0.3 ? 0.6 : 0.25);
            if (Std.is(e, en.Grenade)) {
                var var3: en.Grenade;
                var3 = (cast e : en.Grenade);
                var var52: Float;
                var52 = (0.1 + Math.random() * 0.04999999999999999) * (Std.random(2) * 2 - 1);
                var cd2: tool.Cooldown;
                cd2 = var3.cd;
                var cd3: tool.Cooldown;
                cd3 = var3.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = var3.cd.fastCheck.get(369098752);
                var var55: Float;
                if (get2 == null) {
                    var55 = 0.0;
                } else {
                    var55 = get2.frames;
                }
                var var65: Float;
                var65 = Math.ffloor((var55 / var3.cd.baseFps + var52) * cd3.baseFps * 1000.0) / 1000.0;
                var get3: tool.Cooldown.CdInst;
                get3 = cd2.fastCheck.get(369098752);
                if (get3 != null && var65 < get3.frames && false) {
                    continue;
                }
                if (var65 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var65;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(369098752, var65);
                        cd2.fastCheck.set(369098752, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }
}
