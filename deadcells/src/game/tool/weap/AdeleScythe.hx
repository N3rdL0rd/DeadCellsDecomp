// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import tool.weap.AdeleScythe.SprData;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.heaps.slib.AnimManager.StateAnim;
import libs.heaps.slib.SpriteLib;

class AdeleScythe extends tool.Weapon {
    public var delayer: Delayer;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.owner._level.levelSignals.bossTryToPreventDeath.add(this.onBossPreventDeath, null, null, null);
        this.owner.heroSignals.attackDealtSignal.add(this.onOwnerAttackDealt, null, null, null);
        this.delayer = new Delayer(60.0);
    }

    public static function isExclude(mob: en.Mob): Bool {
        var flag: Bool = mob.isTrashMob() || mob.infos.genTags.has(Data.Mob_genTags.WorldBoss);
        var cannotChangeDir: Bool;
        cannotChangeDir = flag || cast(mob.infos.props.cannotChangeDir, Bool);
        if (cannotChangeDir) {
            return true;
        }
        return false;
    }

    public static function createGhost(mob: en.Mob, item: tool.InventItem): Void {
    if (!(mob != null && mob._level != null && mob._level.fx != null && mob._level.game != null) || tool.weap.AdeleScythe.isExclude(mob)) {
        return;
    }
    var lvl: pr.Level = mob._level;
    lvl.lAudio.playEventAt(hxd.Res.sfx.enm.purpleDLC_scytheGhost_spawn, (mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5, null, null, null);
    var plays: Null<Int> = 1;
    var queueAnim: Null<Bool> = true;
    if (queueAnim == null) {
        queueAnim = false;
    }
    if (plays == null) {
        plays = 99999;
    }
    var p: HSprite = Assets.fxWeapon.h_get("FXghostTransformation");
    p.get_anim().play("FXghostTransformation", plays, null);
    if (cast(queueAnim, Bool)) {
        p.get_anim().killAfterPlay();
    }
    var pPivot2: SpritePivot = p.pivot;
    pPivot2.centerFactorX = 0.5;
    pPivot2.centerFactorY = 0.5;
    pPivot2.usingFactor = true;
    pPivot2.isUndefined = false;
    var anim: AnimManager = p.get_anim();
    if (!anim.destroyed && anim.stack.length > 0) {
        anim.stack[anim.stack.length - 1].speed = 0.5;
    }
    p.get_anim().killAfterPlay();
    var mobCellX: Float = mob.cx + mob.xr;
    p.x = mobCellX * 24.0;
    var y: Float = (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5;
    p.y = y;
    lvl.scroller.addChildAt(p, Const.DP_ROOM_BACK_FX);
    var sprData: SprData = new SprData();
    sprData.mob = mob;
    sprData.lib = mob.spr.lib;
    sprData.pivotY = mob.spr.pivot.centerFactorY;
    sprData.stateAnims = mob.spr.get_anim().stateAnims;
    lvl.delayer.addF(null, () -> {
        lvl.viewport.shakeS(0.45, 0.45, 0.2);
        var tier: Int = lvl.game.hero.getRelevantTierFor(item);
        var ghost: en.pet.AdeleScytheGhost = new en.pet.AdeleScytheGhost(lvl, mob.cx, mob.cy, tier, tier, lvl.game.hero, item, sprData);
        ghost.init();
        ghost.dir = mob.dir;
        ghost.setPosPixel((mob.cx + mob.xr) * 24.0, (mob.cy + mob.yr) * 24.0 - 1.0);
        ghost.set_sprAlpha(0.0);
        ghost.tw.createMs(ghost.sprAlpha, 0>0.85, 300.0);
        return;
    }, 22.0);
}

    public override function onExecute(): Bool {
    var f: (Entity, Int) -> Void;
    var anyHit: Bool = false;
    super.onExecute();
    super.playReleaseSfx(null, null);
    switch (super.get_cycle()) {
        case 0:
            this.owner._level.viewport.bumpDir(this.owner.dir, 1.3);
        case 1:
            this.owner._level.viewport.shakeS(0.3, 0.3, 0.2);
        case 2:
            this.owner._level.viewport.shakeS(0.65, 0.65, 0.2);
        case 3:
            this.owner._level.viewport.shakeS(0.4, 0.4, 0.2);
    }
    var owner2: en.Hero = this.owner;
    var value: Float = (super.isLastCycle() ? 0.25 : 0.15) * this.owner.dir;
    if (owner2.life > 0 && !owner2.destroyed) {
        var n: Int = (value > 0.0 ? 1 : -1);
        var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
        var absDiff: Float;
        if (owner2.get_pf() == null) {
            absDiff = 0.0;
        } else {
            var ownerCellX: Float = owner2.cx + owner2.xr;
            var left: Int;
            if (n == -1) {
                left = owner2.get_pf().left;
            } else {
                var pf: Platform = owner2.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var diff: Float = ownerCellX - left;
            absDiff = (diff < 0.0 ? -diff : diff);
        }
        if (value2 < absDiff) {
            (cast owner2 : Entity).bump(value, 0.0, true);
        }
    }
    this.owner.tryToPlayAtkSound();
    if (super.get_cycle() == 3) {
        for (i in 1...cast(super.get_curSkillInf().props.count, Int) + 1) {
            this.delayer.addF("scythe_atk_Shake" + i, () -> this.owner._level.viewport.shakeS(0.4, 0.4, 0.2), i * cast(super.get_curSkillInf().props.tick, Float));
        }
    }
    var owner3: en.Hero = this.owner;
    var e: tool.Team.TeamIterator;
    if (owner3._team == null) {
        e = null;
    } else {
        var t: tool.Team = owner3._team;
        e = t.opponentsIterator.reset(t);
    }
    while (e.hasNext()) {
        var e: Entity = e.next();
        if (super.get_cycle() == 3) {
            for (i in 1...cast(super.get_curSkillInf().props.count, Int) + 1) {
                var d: Delayer = this.delayer;
                f = this.checkAreahit;
                var previousCycle: Int = super.get_cycle();
                d.addF("scythe_atk" + i, () -> f(e, previousCycle), i * cast(super.get_curSkillInf().props.tick, Float));
            }
        }
        if (super.canHit(e, null)) {
            this.hitFromWeapon(e);
            anyHit = true;
        }
    }
    return anyHit;
}

    public function onOwnerAttackDealt(atk: tool.atk.AttackData, target: Entity): Void {
        if ((atk.sourceWeapon == this || atk.sourceItem == this.item) && Std.is(target, en.Mob) && !Std.is(target, en.mob.Boss) && target.life <= 0 && !atk.hasTag(14)) {
            tool.weap.AdeleScythe.createGhost((cast target : en.Mob), this.item);
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        Splatter.singleHeavy(e);
        if (_cycle != -1) {
            super.incrementCycle();
        }
        if (super.get_cycle() != 3 && _cycle == -1) {
            var owner: en.Hero = this.owner;
            var dir: Int = (e == null ? owner.dir : ((e.cx + e.xr) * 24.0 < (owner.cx + owner.xr) * 24.0 ? -1 : 1));
            var value: Float = dir * 0.15;
            if (e.life > 0 && !e.destroyed) {
                var n: Int = (value > 0.0 ? 1 : -1);
                var value2: Float = 0.5 + (e.dx + e.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (e.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var eCellX: Float = e.cx + e.xr;
                    var left: Int;
                    if (n == -1) {
                        left = e.get_pf().left;
                    } else {
                        var pf: Platform = e.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = eCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    e.bump(value, 0.0, true);
                }
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        super.dynOnAttackAnim(s, cinf);
        if (super.get_cycle() == 3) {
            this.lastFx = this.owner._level.fx.playWeaponFx(this.owner, "FXAtkReaperToolD", cinf.animSpd, null, null, null);
        }
    }

    public function checkAreahit(e: Entity, previousCycle: Int): Void {
        if (this.destroyed || this.owner == null || this.owner.destroyed || this.owner.isUnconscious() || pr.Game.ME.hasCinematic()) {
            return;
        }
        var cInfos: Data.Weapon_strikeChain = this.wInfos.strikeChain[previousCycle];
        var a: tool.Area = new tool.Area(0.5 * cInfos.area.width * 24.0, null);
        a.setRelativePos(this.owner, a.widPx * 0.5 + cInfos.area.offsetCaseX * 24.0, cInfos.area.offsetCaseY * 24.0);
        if (ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(a, null);
        }
            var flag: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var owner2: en.Hero = this.owner;
            flag = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag = false;
        }
            var flag2: Bool;
        if (flag) {
            if (e.life <= 0 || e.destroyed) {
                flag2 = false;
            } else {
                if (e.useRectHitbox) {
                    if (a.isCircle) {
                        var value: Float;
                        if (a.relativeTo == null) {
                            value = a.x;
                        } else {
                            var aRelativeTo: Entity = a.relativeTo;
                            value = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var flag3: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (a.relativeTo == null) {
                                value2 = a.x;
                            } else {
                                var aRelativeTo2: Entity = a.relativeTo;
                                value2 = (aRelativeTo2.cx + aRelativeTo2.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            flag3 = value2 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var value3: Float;
                            if (a.relativeTo == null) {
                                value3 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo3: Entity = a.relativeTo;
                                    value3 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo4: Entity = a.relativeTo;
                                    value3 = (aRelativeTo4.cy + aRelativeTo4.yr) * 24.0 - aRelativeTo4.hei * 0.5 + a.y;
                                }
                            }
                            flag4 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            var value4: Float;
                            if (a.relativeTo == null) {
                                value4 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo5: Entity = a.relativeTo;
                                    value4 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo6: Entity = a.relativeTo;
                                    value4 = (aRelativeTo6.cy + aRelativeTo6.yr) * 24.0 - aRelativeTo6.hei * 0.5 + a.y;
                                }
                            }
                            flag2 = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        var value5: Float;
                        if (a.relativeTo == null) {
                            value5 = a.x;
                        } else {
                            var aRelativeTo7: Entity = a.relativeTo;
                            value5 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx * 0.5) {
                            var value6: Float;
                            if (a.relativeTo == null) {
                                value6 = a.x;
                            } else {
                                var aRelativeTo8: Entity = a.relativeTo;
                                value6 = (aRelativeTo8.cx + aRelativeTo8.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            flag5 = value6 < (e.cx + e.xr) * 24.0 + e.radius + a.widPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var value7: Float;
                            if (a.relativeTo == null) {
                                value7 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo9: Entity = a.relativeTo;
                                    value7 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo10: Entity = a.relativeTo;
                                    value7 = (aRelativeTo10.cy + aRelativeTo10.yr) * 24.0 - aRelativeTo10.hei * 0.5 + a.y;
                                }
                            }
                            flag6 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - a.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value8: Float;
                            if (a.relativeTo == null) {
                                value8 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo11: Entity = a.relativeTo;
                                    value8 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo12: Entity = a.relativeTo;
                                    value8 = (aRelativeTo12.cy + aRelativeTo12.yr) * 24.0 - aRelativeTo12.hei * 0.5 + a.y;
                                }
                            }
                            flag2 = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + a.heiPx * 0.5;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    if (a.isCircle) {
                        var value9: Float;
                        if (a.relativeTo == null) {
                            value9 = a.x;
                        } else {
                            var aRelativeTo13: Entity = a.relativeTo;
                            value9 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var value10: Float;
                        if (a.relativeTo == null) {
                            value10 = a.y;
                        } else {
                            if (a.relativeTo.affects[0].length > 0) {
                                var aRelativeTo14: Entity = a.relativeTo;
                                value10 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                var aRelativeTo15: Entity = a.relativeTo;
                                value10 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                            }
                        }
                        var eX: Float = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag2 = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (a.relativeTo == null) {
                            value13 = a.x;
                        } else {
                            var aRelativeTo16: Entity = a.relativeTo;
                            value13 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if ((e.cx + e.xr) * 24.0 >= value13 - a.widPx * 0.5 - e.radius * 0.75) {
                            var value14: Float;
                            if (a.relativeTo == null) {
                                value14 = a.x;
                            } else {
                                var aRelativeTo17: Entity = a.relativeTo;
                                value14 = (aRelativeTo17.cx + aRelativeTo17.xr) * 24.0 + a.x * a.relativeTo.dir;
                            }
                            flag7 = (e.cx + e.xr) * 24.0 < value14 + a.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        var flag9: Bool;
                        if (flag7) {
                            var value15: Float;
                            if (a.relativeTo == null) {
                                value15 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo18: Entity = a.relativeTo;
                                    value15 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo19: Entity = a.relativeTo;
                                    value15 = (aRelativeTo19.cy + aRelativeTo19.yr) * 24.0 - aRelativeTo19.hei * 0.5 + a.y;
                                }
                            }
                            flag9 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - a.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            flag9 = false;
                        }
                        if (flag9) {
                            var value16: Float;
                            if (a.relativeTo == null) {
                                value16 = a.y;
                            } else {
                                if (a.relativeTo.affects[0].length > 0) {
                                    var aRelativeTo20: Entity = a.relativeTo;
                                    value16 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo21: Entity = a.relativeTo;
                                    value16 = (aRelativeTo21.cy + aRelativeTo21.yr) * 24.0 - aRelativeTo21.hei * 0.5 + a.y;
                                }
                            }
                            flag2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + a.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            }
        } else {
            flag2 = false;
        }
            var flag10: Bool;
        if (flag2 && e.canBeHit()) {
            var levelMap: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!(levelMap.hasColl(eCx, eCy))) {
                flag10 = this.owner.sightCheck(e);
            } else {
                flag10 = true;
            }
        } else {
            flag10 = false;
        }
        if (flag10) {
            this.hitFromWeapon(e, previousCycle);
        }
    }

    public function onBossPreventDeath(boss: en.mob.Boss, a: tool.atk.AttackData): Void {
        if (!Std.is(boss, en.mob.boss.Collector)) {
            this.owner.setAffectS(86, 99999.0);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.delayer != null && pr.Game.ME != null) {
            this.delayer.update(pr.Game.ME.tmod);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.delayer != null) {
            this.delayer.cancelEverything();
        }
        this.owner.heroSignals.attackDealtSignal.remove(this.onOwnerAttackDealt);
        this.owner._level.levelSignals.bossTryToPreventDeath.remove(this.onBossPreventDeath);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}

class SprData {
    public var lib: SpriteLib;
    public var mob: en.Mob;
    public var pivotY: Float;
    public var stateAnims: Array<StateAnim>;

    public function new() {
        this.stateAnims = ([] : Array<StateAnim>);
    }
}
