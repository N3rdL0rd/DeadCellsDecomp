// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;

class QuickFists extends tool.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        super.dynOnFxFrame(s, cinf);
        var p: HSprite = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        var cycle: Int = super.get_cycle();
        switch (cycle) {
            case 0:
                p.x += 16.0;
            case 1:
                p.x += 19.0;
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.animId != null) {
            var cinfAnimId: String = cinf.animId;
            var a: AnimManager;
            if (cinfAnimId == null) {
                a = this.owner.spr.get_anim().play(cinf.animId, null, null);
            } else {
                a = switch (cinfAnimId) {
                    case "atkPunchA": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 7, null);
                    case "atkPunchB": this.owner.spr.get_anim().playCustomSequence(cinf.animId, 0, 5, null);
                    default: this.owner.spr.get_anim().play(cinf.animId, null, null);
                }
            }
            var stopOnLastFrame: AnimManager = a.stopOnLastFrame();
            if (!stopOnLastFrame.destroyed && stopOnLastFrame.stack.length > 0) {
                var stack: AnimInstance;
                stack = stopOnLastFrame.stack[stopOnLastFrame.stack.length - 1];
                stack.speed = (cinf.animSpd != null ? cast(cinf.animSpd, Float) : 1.0);
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var e: tool.Team.TeamIterator;
        if (super.get_cycle() <= 1) {
            var cinf = super.get_curSkillInf();
            var cachedCurSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.5;
        var x: Float = e.x + ((10 + Std.random(4) * (Std.random(2) * 2 - 1)) : Float);
        e.x = x;
        var eY: Float = e.y;
        var rand: Int = 4 + Std.random(3);
        e.y = eY - rand;
        return;
    }, 0.03);
            this.owner.delayer.addS(null, () -> {
        var fx2: Fx = this.owner._level.fx;
        var owner2: en.Hero = this.owner;
        var castSpeed: Float = cachedCurSkill.getCastSpeed();
        var e: HSprite = fx2.playWeaponAnim(owner2, cinf, castSpeed, null, null, null);
        e.alpha = 0.25;
        var x: Float = e.x + ((5 + Std.random(4) * (Std.random(2) * 2 - 1)) : Float);
        e.x = x;
        var eY: Float = e.y;
        var rand: Int = 4 + Std.random(3);
        e.y = eY + rand;
        return;
    }, 0.06);
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        if (super.get_curSkillInf().props.bump != null) {
            var owner3: en.Hero = this.owner;
            var value: Float = this.owner.dir * cast(super.get_curSkillInf().props.bump, Float) * (super.isLastCycle() ? 0.8 : 1.0);
            if (owner3.life > 0 && !owner3.destroyed) {
                var n2: Int = (value > 0.0 ? 1 : -1);
                var value2: Float = 0.5 + (owner3.dx + owner3.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner3.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float = owner3.cx + owner3.xr;
                    var left: Int;
                    if (n2 == -1) {
                        left = owner3.get_pf().left;
                    } else {
                        var pf: Platform = owner3.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner3 : Entity).bump(value, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var e: tool.Team.TeamIterator;
        var owner4: en.Hero = this.owner;
        if (owner4._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner4._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit && e.getLifeRatio() <= cast(this.itemInf.props.prct, Float));
        tool.atk.AttackUtils.hit(atk, e);
        if (this.item.hasAffix("OmaeWaMou") && atk.isSuccess() && e.life <= 0) {
            this.explode(e);
        }
        if (atk.isSuccess() && super.isLastCycle() && super.get_curSkillInf().props.bump != null) {
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
        }
    }

    public function explode(e: Entity): Void {
        var affInf = Data.affix.byId.get("OmaeWaMou");
        var range: Null<Float> = affInf.props.radius;
        this.owner._level.fx.minorDeflagration((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(range, Float) * 24.0, 16777215, 0.5);
        this.owner._level.viewport.shakeS(0.6, 0.6, 0.2);
        this.owner._level.fx.dispShockWave((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 1.0, null, null);
        var entitiesToHit: Array<Entity> = ([] : Array<Entity>);
        var typeof: Type.ValueType;
        var rtLimit2: Float;
        var canHitEntity: ((Entity) -> Bool) = (e) -> {
        var dist: Float;
        var distSq: Float;
        var owner2: en.Hero = this.owner;
        if (e == null) {
            dist = 99999.0;
        } else {
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = owner2.cx + owner2.xr - (e.cx + e.xr);
                var ownerCenterY: Float = owner2.cy + owner2.yr - 0.020833333333333332 * owner2.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + ownerCenterY * ownerCenterY;
            }
            dist = Math.sqrt(distSq);
        }
        var closeEnough: Bool = dist <= cast(range, Float);
        var canHit: Bool = e.canBeHitBy(this.owner);
        var sightCheck: Bool;
        sightCheck = this.owner.sightCheck(e, true);
        return (closeEnough && canHit ? sightCheck : false);
    };
        var owner4: en.Hero = this.owner;
        var opponent: tool.Team.TeamIterator;
        if (owner4._team == null) {
            opponent = null;
        } else {
            var team: tool.Team = owner4._team;
            opponent = team.opponentsIterator.reset(team);
        }
        while (opponent.hasNext()) {
            var opponent: Entity = opponent.next();
            if (canHitEntity(opponent)) {
                entitiesToHit.push(opponent);
            }
        }
        var n13: Null<Int> = 5;
        var infosFlagsProps: Data.Level_flagsProps = this.owner._level.map.infos.flagsProps;
        var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n13 != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n13, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        if (hasFlag) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (canHitEntity(entity)) {
                    entitiesToHit.push(entity);
                }
            }
        }
        for (target in entitiesToHit) {
            var propsPower: Dynamic = affInf.props.power;
            var rand: libs.Rand = null;
            var flag16: Bool = false;
            var dmg: Float;
            if (propsPower == null) {
                dmg = 0.0;
            } else {
                typeof = Type.typeof(propsPower);
                switch (typeof) {
                    case TInt, TFloat:
                        dmg = cast(propsPower, Float);
                    case TBool:
                        dmg = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(flag2):
                        if (flag2 != hl.types.ArrayBase) {
                            if (flag2 != String) {
                                dmg = 0.0;
                            } else {
                                var propsPower2: String = (propsPower == null ? null : Std.string(propsPower));
                                dmg = cast(Std.parseInt("0x" + propsPower2.substr(1, 999)), Int);
                            }
                        } else {
                            var propsPower3: Array<Float> = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag16 || Cdb.NO_RANDOM) {
                                    dmg = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value5: Float;
                                    if (rand == null) {
                                        value5 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value5 = 0.9 + rand.rand() * 0.20000000000000007;
                                    }
                                    var value6: Float = propsPower4 * value5;
                                    var dmg2: Float = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
                                    dmg = dmg2;
                                }
                            } else {
                                if (flag16) {
                                    dmg = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float = propsPower3[1];
                                        dmg = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        rtLimit2 = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = rtLimit2;
                                        dmg = propsPower7 + ((Std.int(rtLimit2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        }
                    default:
                        dmg = 0.0;
                }
            }
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, dmg);
            atk.addTag(14);
            atk.addTag(2);
            tool.atk.AttackUtils.hit(atk, target);
        }
    }
}
