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
        var flag: Bool;
        if (!mob.isTrashMob()) {
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            flag = mob._infos.genTags & (cast 1 : Int) << 2 != 0;
        } else {
            flag = true;
        }
        var cannotChangeDir: Bool;
        if (!flag) {
            if (mob._infos == null) {
                mob._infos = Data.mob.byId.get(mob.type);
            }
            cannotChangeDir = cast(mob._infos.props.cannotChangeDir, Bool);
        } else {
            cannotChangeDir = true;
        }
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
    var p: HSprite = new HSprite(Assets.fxWeapon, "FXghostTransformation", 0, null);
    if (null != null) {
        null.addChild(p);
    }
    var pPivot: SpritePivot = p.pivot;
    pPivot.centerFactorX = 0.0;
    pPivot.centerFactorY = 0.0;
    pPivot.usingFactor = true;
    pPivot.isUndefined = false;
    if (null != null) {
        p.smooth = null;
    }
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
        var dir: Int = (mob.dir >= 0 ? 1 : -1);
        if (ghost.onDirChange != null && ghost.dir != dir) {
            ghost.onDirChange(dir);
        }
        @:bypassAccessor ghost.dir = dir;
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
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (e.dx + e.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (e.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var eCellX: Float;
                    eCellX = e.cx + e.xr;
                    var left: Int;
                    if (n == -1) {
                        left = e.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = e.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = eCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    e.bump(value, 0.0, true);
                }
            }
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnAttackAnim(s, cinf);
        if (super.get_cycle() == 3) {
            this.lastFx = this.owner._level.fx.playWeaponFx(this.owner, "FXAtkReaperToolD", cinf.animSpd, null, null, null);
        }
    }

    public function checkAreahit(e: Entity, previousCycle: Int): Void {
        if (this.destroyed || this.owner == null || this.owner.destroyed || this.owner.isUnconscious() || pr.Game.ME.hasCinematic()) {
            return;
        }
        var cInfos: Rows.StrikeRow = this.wInfos.strikeChain[previousCycle];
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
                            var aRelativeTo: Entity;
                            aRelativeTo = a.relativeTo;
                            value = (aRelativeTo.cx + aRelativeTo.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var flag3: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (a.relativeTo == null) {
                                value2 = a.x;
                            } else {
                                var aRelativeTo2: Entity;
                                aRelativeTo2 = a.relativeTo;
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
                                    var aRelativeTo3: Entity;
                                    aRelativeTo3 = a.relativeTo;
                                    value3 = (aRelativeTo3.cy + aRelativeTo3.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo4: Entity;
                                    aRelativeTo4 = a.relativeTo;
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
                                    var aRelativeTo5: Entity;
                                    aRelativeTo5 = a.relativeTo;
                                    value4 = (aRelativeTo5.cy + aRelativeTo5.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo6: Entity;
                                    aRelativeTo6 = a.relativeTo;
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
                            var aRelativeTo7: Entity;
                            aRelativeTo7 = a.relativeTo;
                            value5 = (aRelativeTo7.cx + aRelativeTo7.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - a.widPx * 0.5) {
                            var value6: Float;
                            if (a.relativeTo == null) {
                                value6 = a.x;
                            } else {
                                var aRelativeTo8: Entity;
                                aRelativeTo8 = a.relativeTo;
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
                                    var aRelativeTo9: Entity;
                                    aRelativeTo9 = a.relativeTo;
                                    value7 = (aRelativeTo9.cy + aRelativeTo9.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo10: Entity;
                                    aRelativeTo10 = a.relativeTo;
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
                                    var aRelativeTo11: Entity;
                                    aRelativeTo11 = a.relativeTo;
                                    value8 = (aRelativeTo11.cy + aRelativeTo11.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo12: Entity;
                                    aRelativeTo12 = a.relativeTo;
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
                            var aRelativeTo13: Entity;
                            aRelativeTo13 = a.relativeTo;
                            value9 = (aRelativeTo13.cx + aRelativeTo13.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var value10: Float;
                        if (a.relativeTo == null) {
                            value10 = a.y;
                        } else {
                            if (a.relativeTo.affects[0].length > 0) {
                                var aRelativeTo14: Entity;
                                aRelativeTo14 = a.relativeTo;
                                value10 = (aRelativeTo14.cy + aRelativeTo14.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                            } else {
                                var aRelativeTo15: Entity;
                                aRelativeTo15 = a.relativeTo;
                                value10 = (aRelativeTo15.cy + aRelativeTo15.yr) * 24.0 - aRelativeTo15.hei * 0.5 + a.y;
                            }
                        }
                        var eX: Float;
                        eX = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float;
                        eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag2 = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (a.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (a.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (a.relativeTo == null) {
                            value13 = a.x;
                        } else {
                            var aRelativeTo16: Entity;
                            aRelativeTo16 = a.relativeTo;
                            value13 = (aRelativeTo16.cx + aRelativeTo16.xr) * 24.0 + a.x * a.relativeTo.dir;
                        }
                        var flag7: Bool;
                        if ((e.cx + e.xr) * 24.0 >= value13 - a.widPx * 0.5 - e.radius * 0.75) {
                            var value14: Float;
                            if (a.relativeTo == null) {
                                value14 = a.x;
                            } else {
                                var aRelativeTo17: Entity;
                                aRelativeTo17 = a.relativeTo;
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
                                    var aRelativeTo18: Entity;
                                    aRelativeTo18 = a.relativeTo;
                                    value15 = (aRelativeTo18.cy + aRelativeTo18.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo19: Entity;
                                    aRelativeTo19 = a.relativeTo;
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
                                    var aRelativeTo20: Entity;
                                    aRelativeTo20 = a.relativeTo;
                                    value16 = (aRelativeTo20.cy + aRelativeTo20.yr) * 24.0 - a.relativeTo.hei * 0.5 + a.y;
                                } else {
                                    var aRelativeTo21: Entity;
                                    aRelativeTo21 = a.relativeTo;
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
                var owner3: en.Hero;
                owner3 = this.owner;
                var hasColl: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = owner3;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    hasColl = levelMap.hasColl(eCx2, eCy2);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag10 = owner3.sightCheckCase(e.cx - 1, e.cy, (null:Null<Int>)) || owner3.sightCheckCase(e.cx + 1, e.cy, (null:Null<Int>));
                } else {
                    var ownerCx: Int;
                    ownerCx = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                    var ownerCenterCy: Int;
                    ownerCenterCy = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                    var eCx: Int;
                    eCx = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int;
                    eCenterCy = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n6: Int;
                        n6 = ownerCx;
                        var n7: Int;
                        n7 = ownerCenterCy;
                        var n8: Int;
                        n8 = eCx;
                        var n: Int;
                        n = eCenterCy;
                        var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var levelMap3: LevelMap;
                        var flag8: Bool;
                        if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (owner3._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = owner3._level.map;
                                }
                                if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                    if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                            var rtIndex = ownerCenterCy - 1;
                                            flag8 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            flag8 = true;
                                        }
                                    } else {
                                        flag8 = false;
                                    }
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = false;
                            }
                        } else {
                            flag8 = true;
                        }
                        var flag13: Bool;
                        if (!flag8) {
                            var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit, Int);
                            var cellIdx: Int;
                            cellIdx = ownerCx + ownerCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag13 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag13 = true; } else { flag13 = false; }
                            }
                        } else {
                            flag13 = true;
                        }
                        var flag14: Bool;
                        if (flag13) {
                            var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var levelMap6: LevelMap;
                            var flag15: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if (owner3._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner3._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var rtIndex = eCenterCy - 1;
                                                flag15 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag15 = true;
                                            }
                                        } else {
                                            flag15 = false;
                                        }
                                    } else {
                                        flag15 = false;
                                    }
                                } else {
                                    flag15 = false;
                                }
                            } else {
                                flag15 = true;
                            }
                            var flag16: Bool;
                            if (!flag15) {
                                var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                var rtLimit3: Int;
                                rtLimit3 = cast(rtLimit, Int);
                                var cellIdx: Int;
                                cellIdx = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag16 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag16 = true; } else { flag16 = false; }
                                }
                            } else {
                                flag16 = true;
                            }
                            flag14 = !flag16;
                        } else {
                            flag14 = true;
                        }
                        if (flag14) {
                            flag10 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - ownerCenterCy;
                            var diff2: Int;
                            diff2 = eCx - ownerCx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag17: Bool;
                            flag17 = absDiff > absDiff2;
                            if (flag17) {
                                n6 = ownerCenterCy;
                                n7 = ownerCx;
                                n8 = eCenterCy;
                                n = eCx;
                            }
                            if (n8 < n6) {
                                var n15: Int;
                                n15 = n6;
                                n6 = n8;
                                n8 = n15;
                                var n16: Int;
                                n16 = n7;
                                n7 = n;
                                n = n16;
                            }
                            var diff3: Int;
                            diff3 = n8 - n6;
                            var diff4: Int;
                            diff4 = n - n7;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n21: Int;
                            n21 = Math.floor(diff3 / 2.0);
                            var n22: Int;
                            n22 = n7;
                            var n23: Int;
                            n23 = (n7 < n ? 1 : -1);
                            var flag18: Bool;
                            flag18 = true;
                            if (flag17) {
                                var n24: Int;
                                for (i in n6...(n8 + 1)) {
                                    var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap9: LevelMap;
                                    var list: Array<Int>;
                                    var n25: Int;
                                    var n26: Int;
                                    var collision: Int;
                                    var flag11: Bool;
                                    if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = rtOwner._level.map;
                                            }
                                            if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                                if (collision & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag11 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag11 = true;
                                                    }
                                                } else {
                                                    flag11 = false;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = true;
                                    }
                                    var flag12: Bool;
                                    if (!flag11) {
                                        var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var cellIdx: Int;
                                        cellIdx = n22 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag18 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n21 - absDiff4;
                                    n21 = diff;
                                    if (diff < 0) {
                                        n22 += n23;
                                        n21 += diff3;
                                    }
                                }
                            } else {
                                var n29: Int;
                                for (i2 in n6...(n8 + 1)) {
                                    var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap12: LevelMap;
                                    var list2: Array<Int>;
                                    var n30: Int;
                                    var n31: Int;
                                    var collision2: Int;
                                    var flag19: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = rtOwner._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n22 + 1)) {
                                                        var rtIndex = n22 - 1;
                                                        flag19 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag19 = true;
                                                    }
                                                } else {
                                                    flag19 = false;
                                                }
                                            } else {
                                                flag19 = false;
                                            }
                                        } else {
                                            flag19 = false;
                                        }
                                    } else {
                                        flag19 = true;
                                    }
                                    var flag20: Bool;
                                    if (!flag19) {
                                        var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n22 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag20 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag20 = true; } else { flag20 = false; }
                                        }
                                    } else {
                                        flag20 = true;
                                    }
                                    if (!flag20) {
                                        flag18 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n21 - absDiff4;
                                    n21 = diff;
                                    if (diff < 0) {
                                        n22 += n23;
                                        n21 += diff3;
                                    }
                                }
                            }
                            flag10 = flag18;
                        }
                    } else {
                        var n34: Int;
                        n34 = ownerCx;
                        var n35: Int;
                        n35 = ownerCenterCy;
                        var n36: Int;
                        n36 = eCx;
                        var n37: Int;
                        n37 = eCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag10 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - ownerCenterCy;
                            var diff2: Int;
                            diff2 = eCx - ownerCx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag21: Bool;
                            flag21 = absDiff > absDiff2;
                            if (flag21) {
                                n34 = ownerCenterCy;
                                n35 = ownerCx;
                                n36 = eCenterCy;
                                n37 = eCx;
                            }
                            if (n36 < n34) {
                                var n42: Int;
                                n42 = n34;
                                n34 = n36;
                                n36 = n42;
                                var n43: Int;
                                n43 = n35;
                                n35 = n37;
                                n37 = n43;
                            }
                            var diff3: Int;
                            diff3 = n36 - n34;
                            var diff4: Int;
                            diff4 = n37 - n35;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n48: Int;
                            n48 = Math.floor(diff3 / 2.0);
                            var n49: Int;
                            n49 = n35;
                            var n50: Int;
                            n50 = (n35 < n37 ? 1 : -1);
                            var flag22: Bool;
                            flag22 = true;
                            if (flag21) {
                                var n51: Int;
                                for (i3 in n34...(n36 + 1)) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n49, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag22 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n48 - absDiff4;
                                    n48 = diff;
                                    if (diff < 0) {
                                        n49 += n50;
                                        n48 += diff3;
                                    }
                                }
                            } else {
                                var n53: Int;
                                for (i4 in n34...(n36 + 1)) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n49);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag22 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n48 - absDiff4;
                                    n48 = diff;
                                    if (diff < 0) {
                                        n49 += n50;
                                        n48 += diff3;
                                    }
                                }
                            }
                            flag10 = flag22;
                        }
                    }
                }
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

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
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
