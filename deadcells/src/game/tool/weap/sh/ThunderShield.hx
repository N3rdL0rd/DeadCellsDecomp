// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Weapon;
import en.Active;

class ThunderShield extends tool.weap.BaseShield {
    public var hitArea: tool.Area;
    public var hitIdx: Int;
    public var isHoldingAndLightning: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitIdx = 0;
        super(o, i);
        this.holdAnimId = "blockLightningShield";
        this.parryAnimId = "blockEndLightningShield";
        this.isHoldingAndLightning = false;
        var item: tool.InventItem = this.item;
        var inf: Data.Item = item.getItemData();
        this.hitArea = new tool.Area(cast(inf.props.width, Float) * 24.0, cast 48);
        this.hitArea.setRelativePos(this.owner, this.hitArea.widPx * 0.5, 0.0);
    }

    public override function onShieldChargeStart(): Void {
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.owner.cd.has("recentThunderParry")) {
            this.damageNearby(true);
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.unset("recentThunderParry");
            super.stopCritFeedback();
        }
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("recentThunderParry", cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
            super.setCritFeedback(this.itemInf.props.duration);
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_electricshield_loop, 0.75, null, null).holdWhile(this.isBuffed, true, 0.15, null);
            if (sourceAtk != null && sourceAtk.source != null) {
                var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, sourceAtk.source, this);
                sourceAtk.source.setAffectS(91, cast(this.itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public function damageNearby(discharge: Bool = false): Void {
        var range: Float = cast(this.itemInf.props.range, Float) * (discharge ? 1.5 : 1.0);
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var tr0_var361_2: Bool;
            if (e.life > 0 && !e.destroyed && e.canBeHitBy(this.owner)) {
                tr0_var361_2 = this.owner.sightCheck(e, true);
            } else {
                tr0_var361_2 = false;
            }
            var inRange: Bool;
            if (tr0_var361_2 && Std.is(e, en.Mob)) {
                var owner5: en.Hero = this.owner;
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var rpHalf = 0.020833333333333332;
                        var rpDX = (owner5.cx + owner5.xr) - (e.cx + e.xr);
                        var rpDY = (owner5.cy + owner5.yr - rpHalf * owner5.hei) - (e.cy + e.yr - rpHalf * e.hei);
                        distSq = rpDX * rpDX + rpDY * rpDY;
                    }
                    dist = Math.sqrt(distSq);
                }
                inRange = dist <= range;
            } else {
                inRange = false;
            }
            if (inRange
                && (discharge || !e.cd.hasSetF("thunderShieldZap", cast(this.itemInf.props.tick, Float) * e.cd.baseFps, false))) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var propsDps: Dynamic = this.itemInf.props.dps;
                var propsDps2: Float;
                var rand: libs.Rand = null;
                var flag: Bool = false;
                if (propsDps == null) {
                    propsDps2 = 0.0;
                } else {
                    var typeof: Type.ValueType = Type.typeof(propsDps);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsDps2 = cast(propsDps, Float);
                        case TBool:
                            propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsDps3: Array<Float> = propsDps;
                            if (propsDps3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsDps2 = propsDps3[0];
                                } else {
                                    var value: Float = propsDps3[0];
                                    var value5: Float;
                                    if (rand == null) {
                                        value5 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value5 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value2: Float = value * value5;
                                    propsDps2 = (Type.typeof(propsDps3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                                }
                            } else {
                                if (flag) {
                                    propsDps2 = (propsDps3[0] + propsDps3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsDp: Float = propsDps3[0];
                                        var propsDp2: Float = propsDps3[1];
                                        propsDps2 = propsDp + Math.random() * (propsDp2 - propsDp);
                                    } else {
                                        var propsDp3: Float = propsDps3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsDps2 = propsDp3 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps3[1] - propsDp3);
                                    }
                                }
                            }
                        case TClass(String):
                            propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                        default:
                            propsDps2 = 0.0;
                    }
                }
                var prct: Null<Float>;
                if (discharge) {
                    var itemInf4: Data.Item = this.itemInf;
                    prct = itemInf4.props.prct;
                } else {
                    var itemInf5: Data.Item = this.itemInf;
                    prct = itemInf5.props.tick;
                }
                var damage: Float = propsDps2 * cast(prct, Float);
                a.overrideBaseDamage(damage);
                a.setTag(2, discharge);
                a.critMul = 1.0;
                a.removeTag(1);
                a.addTag(14);
                a.addTag(12);
                var propsDp: DamageType = DamageType.Electricity;
                a.dmgType = propsDp;
                var curSkillInf: Data.Weapon_strikeChain = super.get_curSkillInf();
                a.breachBonus = curSkillInf.breachBonus;
                tool.atk.AttackUtils.hit(a, e);
                var isSuccess: Bool = a.isSuccess();
                if (isSuccess && discharge) {
                    e.setAffectS(8, cast(this.itemInf.props.duration2, Float));
                    e.setAffectS(91, (Const.value0("ShockAffectDuration"):Int), Const.scaleHeroValueToTier(this.itemInf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), null);
                }
                var i: Int = 0;
                var n: Int = (discharge ? 3 : 1);
                while (i < n) {
                    i++;
                    var fx2 = this.owner._level.fx;
                    var owner7 = this.owner;
                    var fx = (owner7.cx + owner7.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
                    var owner3: en.Hero = this.owner;
                    fx2.shieldLightningBolt(fx, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), (e.cx + e.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), (e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 0.0, (discharge ? 15613457 : 7569860), (discharge ? 16760576 : 4478114), true);
                }
            }
        }
        if (discharge) {
            this.owner._level.fx.electricArea(this.owner, range * 24.0, 15613457, 16760576);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.owner.cd.has("recentThunderParry")) {
            this.damageNearby();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this.owner != null) {
            var owner5: en.Hero = this.owner;
            flag = owner5.life > 0 && !owner5.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.owner.cd.has("recentThunderParry")) {
            if (!this.owner.cd.hasSetF("thunderShieldZapZone", 0.02 * this.owner.cd.baseFps, false)) {
                var p: Float = Math.random() * 2.0 * Math.PI;
                var x: Float = 28.799999999999997 * Math.cos(p);
                var y: Float = 28.799999999999997 * Math.sin(p);
                var fx2: Fx = this.owner._level.fx;
                var owner6: en.Hero = this.owner;
                var ownerCellX: Float = owner6.cx + owner6.xr;
                var owner2: en.Hero = this.owner;
                var fy: Float = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + Math.random() * 24.0 * (Std.random(2) * 2 - 1);
                var owner3: en.Hero = this.owner;
                var tx: Float = (owner3.cx + owner3.xr) * 24.0 + x + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var owner4: en.Hero = this.owner;
                fx2.shieldLightningBolt(ownerCellX * 24.0, fy, tx, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 + y + Math.random() * 5.0 * (Std.random(2) * 2 - 1), 0.0, 7569860, 4478114, false);
            }
        }
    }

    public function isBuffed(): Bool {
        var flag: Bool;
        if (this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            return this.owner.cd.has("recentThunderParry");
        }
        return false;
    }

    public override function onShieldHolding(ratio: Float): Void {
        var omitted: Null<Int> = null;
        var pickFlag: Bool = false;
        var pickLimit: Null<Int> = null;
        super.onShieldHolding(ratio);
        if (ratio <= 0.66) {
            return;
        }
        if (!this.isHoldingAndLightning) {
            this.isHoldingAndLightning = true;
            pr.Game.ME.curLevel.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_electricshield_loop, 0.75, null, null).holdWhile(() -> this.isHoldingAndLightning, true, 0.15, null);
        }
        var item: tool.InventItem = this.item;
        var inf: Data.Item = item.getItemData();
        if (!this.owner.cd.hasSetF("holdShieldTick", cast(inf.props.tick, Float) * this.owner.cd.baseFps, false)) {
            var lastHit: Entity = null;
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var team: tool.Team = owner4._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity = e.next();
                var flag: Bool;
                if (e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this.owner)) {
                    var hitArea: tool.Area;
                    hitArea = this.hitArea;
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
                            if (hitArea.isCircle) {
                                var value: Float;
                                if (hitArea.relativeTo == null) {
                                    value = hitArea.x;
                                } else {
                                    var relativeTo3: Entity = hitArea.relativeTo;
                                    var cx2: Int = relativeTo3.cx;
                                    var cx3: Float = relativeTo3.cx;
                                    var xr2: Float = relativeTo3.xr;
                                    var value2: Float = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity = hitArea.relativeTo;
                                    value = value2 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx: Int = e2.cx;
                                var e1Cx2: Float = e2.cx;
                                var e1Xr: Float = e2.xr;
                                var value3: Float = (e1Cx2 + e2.xr) * 24.0;
                                var e1Radius: Float = e2.radius;
                                var diff: Float = value3 - e2.radius;
                                var widPx2: Float = hitArea.widPx;
                                var flag2: Bool;
                                if (value >= diff - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value5: Float;
                                    if (hitArea.relativeTo == null) {
                                        value5 = hitArea.x;
                                    } else {
                                        var relativeTo4: Entity = hitArea.relativeTo;
                                        var cx4: Int = relativeTo4.cx;
                                        var cx5: Float = relativeTo4.cx;
                                        var xr3: Float = relativeTo4.xr;
                                        var value6: Float = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity = hitArea.relativeTo;
                                        value5 = value6 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx3: Int = e2.cx;
                                    var e1Cx4: Float = e2.cx;
                                    var e1Xr2: Float = e2.xr;
                                    var value7: Float = (e1Cx4 + e2.xr) * 24.0;
                                    var e1Radius2: Float = e2.radius;
                                    var value8: Float = value7 + e2.radius;
                                    var widPx3: Float = hitArea.widPx;
                                    flag2 = value5 < value8 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value9: Float;
                                    if (hitArea.relativeTo == null) {
                                        value9 = hitArea.y;
                                    } else {
                                        var relativeTo6: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity = hitArea.relativeTo;
                                            var cy2: Int = relativeTo7.cy;
                                            var cy3: Float = relativeTo7.cy;
                                            var yr2: Float = relativeTo7.yr;
                                            var value10: Float = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity = hitArea.relativeTo;
                                            value9 = value10 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo9: Entity = hitArea.relativeTo;
                                            var cy4: Int = relativeTo9.cy;
                                            var cy5: Float = relativeTo9.cy;
                                            var yr3: Float = relativeTo9.yr;
                                            var value11: Float = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float = relativeTo9.hei;
                                            value9 = value11 - relativeTo9.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy: Int = e2.cy;
                                    var e1Cy2: Float = e2.cy;
                                    var e1Yr: Float = e2.yr;
                                    var value12: Float = (e1Cy2 + e2.yr) * 24.0;
                                    var e1Hei: Float = e2.hei;
                                    var value13: Float = value12 - e2.hei * 0.5;
                                    var e1Hei2: Float = e2.hei;
                                    var value14: Float = value13 - e2.hei * 0.5;
                                    var widPx4: Float = hitArea.widPx;
                                    flag3 = value9 >= value14 - hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value15: Float;
                                    if (hitArea.relativeTo == null) {
                                        value15 = hitArea.y;
                                    } else {
                                        var relativeTo10: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity = hitArea.relativeTo;
                                            var cy6: Int = relativeTo11.cy;
                                            var cy7: Float = relativeTo11.cy;
                                            var yr4: Float = relativeTo11.yr;
                                            var value16: Float = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity = hitArea.relativeTo;
                                            value15 = value16 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo13: Entity = hitArea.relativeTo;
                                            var cy8: Int = relativeTo13.cy;
                                            var cy9: Float = relativeTo13.cy;
                                            var yr5: Float = relativeTo13.yr;
                                            var value17: Float = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float = relativeTo13.hei;
                                            value15 = value17 - relativeTo13.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy3: Int = e2.cy;
                                    var e1Cy4: Float = e2.cy;
                                    var e1Yr2: Float = e2.yr;
                                    var value18: Float = (e1Cy4 + e2.yr) * 24.0;
                                    var e1Hei3: Float = e2.hei;
                                    var value19: Float = value18 - e2.hei * 0.5;
                                    var e1Hei4: Float = e2.hei;
                                    var value20: Float = value19 + e2.hei * 0.5;
                                    var widPx5: Float = hitArea.widPx;
                                    flag = value15 < value20 + hitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value21: Float;
                                if (hitArea.relativeTo == null) {
                                    value21 = hitArea.x;
                                } else {
                                    var relativeTo14: Entity = hitArea.relativeTo;
                                    var cx6: Int = relativeTo14.cx;
                                    var cx7: Float = relativeTo14.cx;
                                    var xr4: Float = relativeTo14.xr;
                                    var value22: Float = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity = hitArea.relativeTo;
                                    value21 = value22 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx5: Int = e2.cx;
                                var e1Cx6: Float = e2.cx;
                                var e1Xr3: Float = e2.xr;
                                var value23: Float = (e1Cx6 + e2.xr) * 24.0;
                                var e1Radius3: Float = e2.radius;
                                var diff: Float = value23 - e2.radius;
                                var widPx6: Float = hitArea.widPx;
                                var flag4: Bool;
                                if (value21 >= diff - hitArea.widPx * 0.5) {
                                    var value25: Float;
                                    if (hitArea.relativeTo == null) {
                                        value25 = hitArea.x;
                                    } else {
                                        var relativeTo16: Entity = hitArea.relativeTo;
                                        var cx8: Int = relativeTo16.cx;
                                        var cx9: Float = relativeTo16.cx;
                                        var xr5: Float = relativeTo16.xr;
                                        var value26: Float = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity = hitArea.relativeTo;
                                        value25 = value26 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx7: Int = e2.cx;
                                    var e1Cx8: Float = e2.cx;
                                    var e1Xr4: Float = e2.xr;
                                    var value27: Float = (e1Cx8 + e2.xr) * 24.0;
                                    var e1Radius4: Float = e2.radius;
                                    var value28: Float = value27 + e2.radius;
                                    var widPx7: Float = hitArea.widPx;
                                    flag4 = value25 < value28 + hitArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value29: Float;
                                    if (hitArea.relativeTo == null) {
                                        value29 = hitArea.y;
                                    } else {
                                        var relativeTo18: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity = hitArea.relativeTo;
                                            var cy10: Int = relativeTo19.cy;
                                            var cy11: Float = relativeTo19.cy;
                                            var yr6: Float = relativeTo19.yr;
                                            var value30: Float = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity = hitArea.relativeTo;
                                            value29 = value30 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo21: Entity = hitArea.relativeTo;
                                            var cy12: Int = relativeTo21.cy;
                                            var cy13: Float = relativeTo21.cy;
                                            var yr7: Float = relativeTo21.yr;
                                            var value31: Float = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float = relativeTo21.hei;
                                            value29 = value31 - relativeTo21.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy5: Int = e2.cy;
                                    var e1Cy6: Float = e2.cy;
                                    var e1Yr3: Float = e2.yr;
                                    var value32: Float = (e1Cy6 + e2.yr) * 24.0;
                                    var e1Hei5: Float = e2.hei;
                                    var value33: Float = value32 - e2.hei * 0.5;
                                    var e1Hei6: Float = e2.hei;
                                    var value34: Float = value33 - e2.hei * 0.5;
                                    var heiPx2: Float = hitArea.heiPx;
                                    flag5 = value29 >= value34 - hitArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value35: Float;
                                    if (hitArea.relativeTo == null) {
                                        value35 = hitArea.y;
                                    } else {
                                        var relativeTo22: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity = hitArea.relativeTo;
                                            var cy14: Int = relativeTo23.cy;
                                            var cy15: Float = relativeTo23.cy;
                                            var yr8: Float = relativeTo23.yr;
                                            var value36: Float = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity = hitArea.relativeTo;
                                            value35 = value36 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo25: Entity = hitArea.relativeTo;
                                            var cy16: Int = relativeTo25.cy;
                                            var cy17: Float = relativeTo25.cy;
                                            var yr9: Float = relativeTo25.yr;
                                            var value37: Float = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float = relativeTo25.hei;
                                            value35 = value37 - relativeTo25.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy7: Int = e2.cy;
                                    var e1Cy8: Float = e2.cy;
                                    var e1Yr4: Float = e2.yr;
                                    var value38: Float = (e1Cy8 + e2.yr) * 24.0;
                                    var e1Hei7: Float = e2.hei;
                                    var value39: Float = value38 - e2.hei * 0.5;
                                    var e1Hei8: Float = e2.hei;
                                    var value40: Float = value39 + e2.hei * 0.5;
                                    var heiPx3: Float = hitArea.heiPx;
                                    flag = value35 < value40 + hitArea.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (hitArea.isCircle) {
                                var value41: Float;
                                if (hitArea.relativeTo == null) {
                                    value41 = hitArea.x;
                                } else {
                                    var relativeTo26: Entity = hitArea.relativeTo;
                                    var cx10: Int = relativeTo26.cx;
                                    var cx11: Float = relativeTo26.cx;
                                    var xr6: Float = relativeTo26.xr;
                                    var value42: Float = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity = hitArea.relativeTo;
                                    value41 = value42 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var value43: Float;
                                if (hitArea.relativeTo == null) {
                                    value43 = hitArea.y;
                                } else {
                                    var relativeTo28: Entity = hitArea.relativeTo;
                                    if (hitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity = hitArea.relativeTo;
                                        var cy18: Int = relativeTo29.cy;
                                        var cy19: Float = relativeTo29.cy;
                                        var yr10: Float = relativeTo29.yr;
                                        var value44: Float = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity = hitArea.relativeTo;
                                        value43 = value44 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                    } else {
                                        var relativeTo31: Entity = hitArea.relativeTo;
                                        var cy20: Int = relativeTo31.cy;
                                        var cy21: Float = relativeTo31.cy;
                                        var yr11: Float = relativeTo31.yr;
                                        var value45: Float = cy21 + relativeTo31.yr;
                                        var hei6: Float = relativeTo31.hei;
                                        value43 = value45 * 24.0 - relativeTo31.hei * 0.5 + hitArea.y;
                                    }
                                }
                                var e1Cx9: Int = e2.cx;
                                var e1Cx10: Float = e2.cx;
                                var e1Xr5: Float = e2.xr;
                                var value46: Float = (e1Cx10 + e2.xr) * 24.0;
                                var e1Cy9: Int = e2.cy;
                                var e1Cy10: Float = e2.cy;
                                var e1Yr5: Float = e2.yr;
                                var value47: Float = (e1Cy10 + e2.yr) * 24.0;
                                var e1Hei9: Float = e2.hei;
                                var value48: Float = value47 - e2.hei * 0.5;
                                var widPx8: Float = hitArea.widPx;
                                var value49: Float = hitArea.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float = e2.radius;
                                var value50: Float = value49 + e2.radius;
                                var widPx9: Float = hitArea.widPx;
                                var wid: Float = hitArea.widPx / 24.0;
                                var e1Radius6: Float = e2.radius;
                                flag = (value41 - value46) * (value41 - value46) + (value43 - value48) * (value43 - value48) <= value50 * (wid * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value52: Float;
                                if (hitArea.relativeTo == null) {
                                    value52 = hitArea.x;
                                } else {
                                    var relativeTo32: Entity = hitArea.relativeTo;
                                    var cx12: Int = relativeTo32.cx;
                                    var cx13: Float = relativeTo32.cx;
                                    var xr7: Float = relativeTo32.xr;
                                    var value53: Float = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity = hitArea.relativeTo;
                                    value52 = value53 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                }
                                var e1Cx11: Int = e2.cx;
                                var e1Cx12: Float = e2.cx;
                                var e1Xr6: Float = e2.xr;
                                var value54: Float = (e1Cx12 + e2.xr) * 24.0;
                                var widPx10: Float = hitArea.widPx;
                                var value55: Float = value52 - hitArea.widPx * 0.5;
                                var e1Radius7: Float = e2.radius;
                                var flag6: Bool;
                                if (value54 >= value55 - e2.radius * 0.75) {
                                    var value56: Float;
                                    if (hitArea.relativeTo == null) {
                                        value56 = hitArea.x;
                                    } else {
                                        var relativeTo34: Entity = hitArea.relativeTo;
                                        var cx14: Int = relativeTo34.cx;
                                        var cx15: Float = relativeTo34.cx;
                                        var xr8: Float = relativeTo34.xr;
                                        var value57: Float = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity = hitArea.relativeTo;
                                        value56 = value57 * 24.0 + hitArea.x * hitArea.relativeTo.dir;
                                    }
                                    var e1Cx13: Int = e2.cx;
                                    var e1Cx14: Float = e2.cx;
                                    var e1Xr7: Float = e2.xr;
                                    var value58: Float = e1Cx14 + e2.xr;
                                    var widPx11: Float = hitArea.widPx;
                                    var value59: Float = value56 + hitArea.widPx * 0.5;
                                    var e1Radius8: Float = e2.radius;
                                    flag6 = value58 * 24.0 < value59 + e2.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value60: Float;
                                    if (hitArea.relativeTo == null) {
                                        value60 = hitArea.y;
                                    } else {
                                        var relativeTo36: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity = hitArea.relativeTo;
                                            var cy22: Int = relativeTo37.cy;
                                            var cy23: Float = relativeTo37.cy;
                                            var yr12: Float = relativeTo37.yr;
                                            var value61: Float = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity = hitArea.relativeTo;
                                            value60 = value61 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo39: Entity = hitArea.relativeTo;
                                            var cy24: Int = relativeTo39.cy;
                                            var cy25: Float = relativeTo39.cy;
                                            var yr13: Float = relativeTo39.yr;
                                            var value62: Float = cy25 + relativeTo39.yr;
                                            var hei7: Float = relativeTo39.hei;
                                            value60 = value62 * 24.0 - relativeTo39.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy11: Int = e2.cy;
                                    var e1Cy12: Float = e2.cy;
                                    var e1Yr6: Float = e2.yr;
                                    var value63: Float = (e1Cy12 + e2.yr) * 24.0;
                                    var e1Hei10: Float = e2.hei;
                                    var value64: Float = value63 - e2.hei * 0.5;
                                    var heiPx4: Float = hitArea.heiPx;
                                    var value65: Float = value60 - hitArea.heiPx * 0.5;
                                    var e1Radius9: Float = e2.radius;
                                    flag7 = value64 >= value65 - e2.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value66: Float;
                                    if (hitArea.relativeTo == null) {
                                        value66 = hitArea.y;
                                    } else {
                                        var relativeTo40: Entity = hitArea.relativeTo;
                                        if (hitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity = hitArea.relativeTo;
                                            var cy26: Int = relativeTo41.cy;
                                            var cy27: Float = relativeTo41.cy;
                                            var yr14: Float = relativeTo41.yr;
                                            var value67: Float = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity = hitArea.relativeTo;
                                            value66 = value67 * 24.0 - hitArea.relativeTo.hei * 0.5 + hitArea.y;
                                        } else {
                                            var relativeTo43: Entity = hitArea.relativeTo;
                                            var cy28: Int = relativeTo43.cy;
                                            var cy29: Float = relativeTo43.cy;
                                            var yr15: Float = relativeTo43.yr;
                                            var value68: Float = cy29 + relativeTo43.yr;
                                            var hei8: Float = relativeTo43.hei;
                                            value66 = value68 * 24.0 - relativeTo43.hei * 0.5 + hitArea.y;
                                        }
                                    }
                                    var e1Cy13: Int = e2.cy;
                                    var e1Cy14: Float = e2.cy;
                                    var e1Yr7: Float = e2.yr;
                                    var value69: Float = (e1Cy14 + e2.yr) * 24.0;
                                    var e1Hei11: Float = e2.hei;
                                    var value70: Float = value69 - e2.hei * 0.5;
                                    var heiPx5: Float = hitArea.heiPx;
                                    var value71: Float = value66 + hitArea.heiPx * 0.5;
                                    var e1Radius10: Float = e2.radius;
                                    flag = value70 < value71 + e2.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                var flag8: Bool;
                if (flag && !e2.cd.has("holdShieldHit")) {
                    flag8 = this.owner.sightCheck(e2, pickFlag);
                } else {
                    flag8 = false;
                }
                if (flag8) {
                    lastHit = e2;
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var infProps: Data.Item_props = inf.props;
                    var propsDps: Dynamic = inf.props.dps;
                    var propsDps3: Float;
                    if (propsDps == null) {
                        propsDps3 = 0.0;
                    } else {
                        var typeof2: Type.ValueType = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                propsDps3 = cast(propsDps, Float);
                            case TBool:
                                propsDps3 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var112):
                                if (var112 != hl.types.ArrayBase) {
                                    if (var112 != String) {
                                        propsDps3 = 0.0;
                                    } else {
                                        var propsDps4: String = (propsDps == null ? null : Std.string(propsDps));
                                        propsDps3 = cast(Std.parseInt("0x" + propsDps4.substr(1, 999)), Int);
                                    }
                                } else {
                                    var propsDps2: Array<Float> = propsDps;
                                    if (propsDps2.length == 1) {
                                        if (pickFlag || Cdb.NO_RANDOM) {
                                            propsDps3 = propsDps2[0];
                                        } else {
                                            var propsDp: Float = propsDps2[0];
                                            var value74: Float;
                                            if (omitted == null) {
                                                value74 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float = null.seed;
                                                var seed: Float;
                                                seed = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = seed;
                                                value74 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value75: Float = propsDp * value74;
                                            var typeof3: Type.ValueType = Type.typeof(propsDps2[0]);
                                            var tInt: Type.ValueType = Type.ValueType.TInt;
                                            var propsDps: Float = (typeof3 == tInt ? Std.int((value75 > 0.0 ? value75 + 0.5 : (value75 < 0.0 ? value75 - 0.5 : 0.0))) : value75);
                                            propsDps3 = propsDps;
                                        }
                                    } else {
                                        if (pickFlag) {
                                            propsDps3 = (propsDps2[0] + propsDps2[1]) * 0.5;
                                        } else {
                                            if (omitted == null) {
                                                var propsDp2: Float = propsDps2[0];
                                                var propsDp3: Float = propsDps2[1];
                                                propsDps3 = propsDp2 + Math.random() * (propsDp3 - propsDp2);
                                            } else {
                                                var propsDp4: Float = propsDps2[0];
                                                var seed3: Float = null.seed;
                                                var seed4: Float = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = seed4;
                                                propsDps3 = propsDp4 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps2[1] - propsDp4);
                                            }
                                        }
                                    }
                                }
                            default:
                                propsDps3 = 0.0;
                        }
                    }
                    a.overrideBaseDamage(propsDps3 * cast(inf.props.tick, Float));
                    a.removeTag(1);
                    a.addTag(14);
                    a.addTag(12);
                    var electricity: DamageType = DamageType.Electricity;
                    a.dmgType = electricity;
                    var curSkillInf: Data.Weapon_strikeChain = super.get_curSkillInf();
                    var breachBonus: Float;
                    breachBonus = curSkillInf.breachBonus;
                    a.breachBonus = curSkillInf.breachBonus;
                    tool.atk.AttackUtils.hit(a, lastHit);
                    var lastHitCd2: tool.Cooldown = lastHit.cd;
                    var infProps3: Data.Item_props = inf.props;
                    var propsTick: Float = cast(inf.props.tick, Float);
                    var lastHitCd: tool.Cooldown = lastHit.cd;
                    lastHitCd2.setF("holdShieldHit", propsTick * lastHit.cd.baseFps, false);
                }
            }
            var dist: Float = 1.0;
            while (true) {
                var infProps4: Data.Item_props = inf.props;
                var flag29: Bool;
                if (dist < cast(inf.props.width, Float)) {
                    var owner6: en.Hero = this.owner;
                    var levelMap: LevelMap = this.owner._level.map;
                    var owner7: en.Hero = this.owner;
                    var ownerCx: Int = this.owner.cx;
                    var owner8: en.Hero = this.owner;
                    var n56: Int = ownerCx + this.owner.dir * Std.int(dist);
                    var owner9: en.Hero = this.owner;
                    var aboveOwnerCy: Int = this.owner.cy - 1;
                    var flag30: Bool;
                    if (n56 >= 0 && n56 < levelMap.wid && aboveOwnerCy >= 0 && aboveOwnerCy < levelMap.hei) {
                        var wid15: Int = levelMap.wid;
                        flag30 = levelMap.collisions[n56 + aboveOwnerCy * levelMap.wid] & 1 != 0;
                    } else {
                        flag30 = true;
                    }
                    flag29 = !flag30;
                } else {
                    flag29 = false;
                }
                if (!flag29) {
                    break;
                }
                dist += 1.0;
            }
            if ((this.hitIdx : Int) % 2 == 0) {
                dist -= 0.5 + Math.random();
            }
            dist = (dist > 1.0 ? dist : 1.0);
            var level2: pr.Level = this.owner._level;
            var owner10: en.Hero = this.owner;
            var ownerCellX: Float = owner10.cx + owner10.xr;
            var owner11: en.Hero = this.owner;
            var ownerCenterY: Float = (owner11.cy + owner11.yr) * 24.0 - owner11.hei * 0.5;
            var owner2: en.Hero = this.owner;
            var ownerCellX2: Float = owner2.cx + owner2.xr;
            var ownerDir: Int = this.owner.dir;
            var rand: Float = 10.0 + Math.random() * 10.0;
            var owner12: en.Hero = this.owner;
            level2.addTickLineAreaAffectS(ownerCellX * 24.0, ownerCenterY, ownerCellX2 * 24.0 + ownerDir * (24.0 * dist - rand), (owner12.cy + owner12.yr) * 24.0 - owner12.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 93, cast(inf.props.aoeDuration, Float), cast(inf.props.dotDps, Float));
            if (lastHit == null) {
                var fx2: Fx = this.owner._level.fx;
                var owner13: en.Hero = this.owner;
                var ownerCellX: Float = owner13.cx + owner13.xr;
                var ownerDir2: Int = this.owner.dir;
                var rand: Float = 13.0 + Math.random() * 2.0;
                var owner14: en.Hero = this.owner;
                var ownerCenterY: Float = (owner14.cy + owner14.yr) * 24.0 - owner14.hei * 0.5;
                var ftime: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
                var value84: Float = ownerCenterY + Math.cos(ftime * cast(inf.props.speed, Float)) * 6.0;
                var fy: Float = value84 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var owner3: en.Hero = this.owner;
                var ownerCellX2: Float = owner3.cx + owner3.xr;
                var ownerDir3: Int = this.owner.dir;
                var rand2: Float = 10.0 + Math.random() * 25.0;
                var owner15: en.Hero = this.owner;
                var ty: Float = (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                var flag31: Bool;
                if (this.owner != null) {
                    var owner16: en.Hero = this.owner;
                    flag31 = owner16.life > 0 && !owner16.destroyed;
                } else {
                    flag31 = false;
                }
                var coreColor: Int = (flag31 && this.owner.cd.has("recentThunderParry") ? 15613457 : 7569860);
                var flag32: Bool;
                if (this.owner != null) {
                    var owner17: en.Hero = this.owner;
                    flag32 = owner17.life > 0 && !owner17.destroyed;
                } else {
                    flag32 = false;
                }
                fx2.shieldLightningBolt(ownerCellX * 24.0 + ownerDir2 * rand, fy, ownerCellX2 * 24.0 + ownerDir3 * (24.0 * dist - rand2), ty, 0.0, coreColor, (flag32 && this.owner.cd.has("recentThunderParry") ? 16760576 : 4478114), false);
            } else {
                var fx3: Fx = this.owner._level.fx;
                var owner18: en.Hero = this.owner;
                var ownerCellX: Float = owner18.cx + owner18.xr;
                var ownerDir4: Int = this.owner.dir;
                var rand: Float = 13.0 + Math.random() * 2.0;
                var owner19: en.Hero = this.owner;
                var ownerCenterY: Float = (owner19.cy + owner19.yr) * 24.0 - owner19.hei * 0.5;
                var ftime2: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
                var value92: Float = ownerCenterY + Math.cos(ftime2 * cast(inf.props.speed, Float)) * 6.0;
                var fy: Float = value92 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var tx: Float = (lastHit.cx + lastHit.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
                var ty: Float = (lastHit.cy + lastHit.yr) * 24.0 - lastHit.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                var flag33: Bool;
                if (this.owner != null) {
                    var owner20: en.Hero = this.owner;
                    flag33 = owner20.life > 0 && !owner20.destroyed;
                } else {
                    flag33 = false;
                }
                var coreColor: Int = (flag33 && this.owner.cd.has("recentThunderParry") ? 15613457 : 7569860);
                var flag34: Bool;
                if (this.owner != null) {
                    var owner21: en.Hero = this.owner;
                    flag34 = owner21.life > 0 && !owner21.destroyed;
                } else {
                    flag34 = false;
                }
                fx3.shieldLightningBolt(ownerCellX * 24.0 + ownerDir4 * rand, fy, tx, ty, 0.0, coreColor, (flag34 && this.owner.cd.has("recentThunderParry") ? 16760576 : 4478114), true);
            }
            var fx4: Fx = this.owner._level.fx;
            var owner22: en.Hero = this.owner;
            var ownerCellX3: Float = owner22.cx + owner22.xr;
            var ownerDir5: Int = this.owner.dir;
            var rand2: Float = 13.0 + Math.random() * 2.0;
            var owner23: en.Hero = this.owner;
            var ownerCenterY2: Float = (owner23.cy + owner23.yr) * 24.0 - owner23.hei * 0.5;
            var ftime3: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
            var value99: Float = ownerCenterY2 + Math.cos(2.5 + ftime3 * cast(inf.props.speed, Float)) * 6.0;
            var fy: Float = value99 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
            var owner24: en.Hero = this.owner;
            var ownerCellX4: Float = owner24.cx + owner24.xr;
            var ownerDir6: Int = this.owner.dir;
            var rand3: Float = 10.0 + Math.random() * 25.0;
            var owner25: en.Hero = this.owner;
            var ty: Float = (owner25.cy + owner25.yr) * 24.0 - owner25.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
            var flag35: Bool;
            if (this.owner != null) {
                var owner26: en.Hero = this.owner;
                flag35 = owner26.life > 0 && !owner26.destroyed;
            } else {
                flag35 = false;
            }
            var coreColor: Int = (flag35 && this.owner.cd.has("recentThunderParry") ? 15613457 : 7569860);
            var flag36: Bool;
            if (this.owner != null) {
                var owner27: en.Hero = this.owner;
                flag36 = owner27.life > 0 && !owner27.destroyed;
            } else {
                flag36 = false;
            }
            fx4.shieldLightningBolt(ownerCellX3 * 24.0 + ownerDir5 * rand2, fy, ownerCellX4 * 24.0 + ownerDir6 * (24.0 * dist - rand3), ty, 0.0, coreColor, (flag36 && this.owner.cd.has("recentThunderParry") ? 16760576 : 4478114), lastHit != null);
            this.hitIdx++;
        }
    }

    public override function onShieldReleased(): Void {
        super.onShieldReleased();
        this.isHoldingAndLightning = false;
    }
}
