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
        var values: Array<Float> = [80.0];
        var rand: libs.Rand = null;
        var value: Float;
        if (values.length == 1) {
            if (Cdb.NO_RANDOM) {
                value = values[0];
            } else {
                var value2: Float;
                value2 = values[0];
                var value3: Float;
                if (rand == null) {
                    value3 = 0.9 + Math.random() * 0.20000000000000007;
                } else {
                    var seed: Float;
                    seed = (rand.seed * 16807.0) % 2147483647.0;
                    rand.seed = seed;
                    value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                }
                var value4: Float;
                value4 = value2 * value3;
                value = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
            }
        } else {
            if (rand == null) {
                var value5: Float;
                value5 = values[0];
                var value6: Float;
                value6 = values[1];
                value = value5 + Math.random() * (value6 - value5);
            } else {
                var value7: Float;
                value7 = values[0];
                var seed2: Float;
                seed2 = (rand.seed * 16807.0) % 2147483647.0;
                rand.seed = seed2;
                value = value7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value7);
            }
        }
        var value8: Dynamic = value;
        var rand2: libs.Rand = null;
        var flag: Bool = false;
        var value9: Float;
        if (value8 == null) {
            value9 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(value8);
            switch (typeof) {
                case TInt, TFloat:
                    value9 = cast(value8, Float);
                case TBool:
                    value9 = (cast(value8, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var value10: Array<Float>;
                    value10 = value8;
                    if (value10.length == 1) {
                        if (flag || Cdb.NO_RANDOM) {
                            value9 = value10[0];
                        } else {
                            var value11: Float = value10[0];
                            var value12: Float;
                            if (rand2 == null) {
                                value12 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed3: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                rand2.seed = seed3;
                                value12 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value13: Float = value11 * value12;
                            value9 = (Type.typeof(value10[0]) == Type.ValueType.TInt ? Std.int((value13 > 0.0 ? value13 + 0.5 : (value13 < 0.0 ? value13 - 0.5 : 0.0))) : value13);
                        }
                    } else {
                        if (flag) {
                            value9 = (value10[0] + value10[1]) * 0.5;
                        } else {
                            if (rand2 == null) {
                                var value14: Float = value10[0];
                                var value15: Float = value10[1];
                                value9 = value14 + Math.random() * (value15 - value14);
                            } else {
                                var value16: Float = value10[0];
                                var seed4: Float = (rand2.seed * 16807.0) % 2147483647.0;
                                rand2.seed = seed4;
                                value9 = value16 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (value10[1] - value16);
                            }
                        }
                    }
                case TClass(String):
                    value9 = cast(Std.parseInt("0x" + (value8 == null ? null : Std.string(value8)).substr(1, 999)), Int);
                default:
                    value9 = 0.0;
            }
        }
        var dmg: Float = value9 * cast(super.get_curSkillInf().props.pct, Float);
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
                var grenade: en.Grenade;
                grenade = (cast e : en.Grenade);
                var rand: Float;
                rand = (0.1 + Math.random() * 0.04999999999999999) * (Std.random(2) * 2 - 1);
                var cd2: tool.Cooldown;
                cd2 = grenade.cd;
                var cd3: tool.Cooldown;
                cd3 = grenade.cd;
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = grenade.cd.fastCheck.get(grenade.cd.key("gTimer"));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                var frames2: Float;
                frames2 = Math.ffloor((frames / grenade.cd.baseFps + rand) * cd3.baseFps * 1000.0) / 1000.0;
                var toolCdInst2: tool.Cooldown.ToolCdInst;
                toolCdInst2 = cd2.fastCheck.get(cd2.key("gTimer"));
                if (toolCdInst2 != null && frames2 < toolCdInst2.frames && false) {
                    continue;
                }
                if (frames2 <= 0.0 && toolCdInst2 != null) {
                    if (toolCdInst2 != null) {
                        cd2.cdList.remove(toolCdInst2);
                        toolCdInst2.frames = 0.0;
                        cd2.fastCheck.remove(toolCdInst2.k);
                    }
                } else {
                    if (toolCdInst2 != null) {
                        toolCdInst2.frames = frames2;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(369098752, frames2);
                        cd2.fastCheck.set(cd2.key("gTimer"), cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }
}
