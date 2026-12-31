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
        var value: Float = cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float;
                ownerCellX = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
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
            var e2: Entity;
            e2 = e.next();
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
        var rand: libs.Rand;
        rand = null;
        var flag: Bool;
        flag = false;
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
                propsPrct = (cast Data.affix.byId.get("DevilMayComb") : Rows.AffixRow).props.prct2;
                if (propsPrct == null) {
                    propsPrct3 = 0.0;
                } else {
                    typeof = Type.typeof(propsPrct);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPrct3 = cast(propsPrct, Float);
                        case TBool:
                            propsPrct3 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                        case TClass(var22):
                            if (var22 != hl.types.ArrayBase) {
                                if (var22 != String) {
                                    propsPrct3 = 0.0;
                                } else {
                                    if (propsPrct == null) {
                                        propsPrct4 = null;
                                    } else {
                                        propsPrct4 = Std.string(propsPrct);
                                    }
                                    propsPrct3 = cast(Std.parseInt("0x" + propsPrct4.substr(1, 999)), Int);
                                }
                            } else {
                                propsPrct5 = cast cast propsPrct;
                                if (propsPrct5.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        propsPrct3 = propsPrct5[0];
                                    } else {
                                        propsPrct6 = propsPrct5[0];
                                        if (rand == null) {
                                            value = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            seed = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        value2 = propsPrct6 * value;
                                        if (Type.typeof(propsPrct5[0]) == Type.ValueType.TInt) {
                                            value3 = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0)));
                                        } else {
                                            value3 = value2;
                                        }
                                        propsPrct3 = value3;
                                    }
                                } else {
                                    if (flag) {
                                        propsPrct3 = (propsPrct5[0] + propsPrct5[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            propsPrct7 = propsPrct5[0];
                                            var propsPrct9: Float = propsPrct5[1];
                                            propsPrct3 = propsPrct7 + Math.random() * (propsPrct9 - propsPrct7);
                                        } else {
                                            propsPrct8 = propsPrct5[0];
                                            seed2 = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            propsPrct3 = propsPrct8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPrct5[1] - propsPrct8);
                                        }
                                    }
                                }
                            }
                        default:
                            propsPrct3 = 0.0;
                    }
                }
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
            var toolCdInst: tool.Cooldown.ToolCdInst = this.owner.cd.fastCheck.get(this.owner.cd.key("perfectHalberdHitDelay"));
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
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
