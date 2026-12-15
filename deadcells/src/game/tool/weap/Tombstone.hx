// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.RandDeck;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.__ClosureCtx_23226;
class Tombstone extends tool.Cooldown.Weapon {
    public var modelNum: Int;
    public var modelNumRandDeck: RandDeck;
    public var doomSfx: hxd.res.Sound;

    public function new(o: en.Hero, i: tool.InventItem) {
        var doomSfxName: String;
        super(o, i);
        this.modelNumRandDeck = new RandDeck(null);
        var propsCount: Null<Int> = this.itemInf.props.count;
        for (i1 in 1...cast(propsCount, Int)) {
            this.modelNumRandDeck.push(i1);
        }
        this.modelNumRandDeck.shuffle();
        this.modelNum = cast(this.modelNumRandDeck.pop(), Int);
        if (this.wInfos.strikeChain[2] != null) {
            doomSfxName = this.wInfos.strikeChain[2].sfxProps.sfxAlt;
        } else {
            doomSfxName = "sfx/weapon/absorb.wav";
        }
        if (doomSfxName == null) {
            doomSfxName = "sfx/weapon/absorb.wav";
        }
        this.doomSfx = hxd.Res.load(doomSfxName).toSound();
    }

    public override function onExecute(): Bool {
        var var81: Int;
        var var87: Float;
        var var88: Float;
        var var16: Float;
        var var92: Int;
        var pf: Platform;
        var var99: Float;
        var var25: LevelMap;
        var var140: LevelMap;
        var cx2: Int;
        var var145: Int;
        var yr2: Float;
        var var27: LevelMap;
        var var33: Bool;
        var var172: LevelMap;
        var var174: Int;
        var var175: Int;
        var owner5: en.Hero;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        if (super.isLastCycle()) {
            this.owner._level.viewport.shakeS(0.3, 0.8, 0.4);
            this.owner._level.viewport.bumpAng(Math.PI * 0.5, cast 1);
            this.owner.cancelVelocities();
        } else {
            this.owner._level.viewport.shakeS(0.5, 0.3, 0.4);
            this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsSpeed: Float = cast(super.get_curSkillInf().props.speed, Float);
            var var76: Float = ownerDir * propsSpeed;
            if (owner2.life > 0 && !owner2.destroyed) {
                var81 = (var76 > 0.0 ? 1 : -1);
                var87 = 0.5 + (owner2.dx + owner2.bdx + (var76 < 0.0 ? -var76 : var76)) * 5.0;
                if (owner2.get_pf() == null) {
                    var88 = 0.0;
                } else {
                    var16 = owner2.cx + owner2.xr;
                    if (var81 == -1) {
                        var92 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var92 = pf.left + pf.wid - 1 + 1;
                    }
                    var99 = var16 - var92;
                    var88 = (var99 < 0.0 ? -var99 : var99);
                }
                if (var87 < var88) {
                    owner2.bump(var76, 0.0, true);
                }
            }
        }
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.offsetX != null) {
            var ownerCx: Float = this.owner.cx;
            var ownerDir2: Int = this.owner.dir;
            var propsOffsetX: Float = cast(super.get_curSkillInf().props.offsetX, Float);
            var var117: Float = ownerCx + ownerDir2 * propsOffsetX;
            var targetCX: Int = Std.int(var117);
            var owner3: en.Hero = this.owner;
            var var122: Float = owner3.cx + owner3.xr;
            var ownerDir3: Int = this.owner.dir;
            var16 = cast(super.get_curSkillInf().props.offsetX, Float);
            var targetPX: Float = var122 * 24.0 + ownerDir3 * var16 * 24.0;
            this.owner.breakBreakableGround(targetCX, this.owner.cy);
            var owner4: en.Hero = this.owner;
            if (owner4._level != null) {
                if (owner4._level == null) {
                    var25 = null;
                } else {
                    var25 = owner4._level.map;
                }
                if (var25 != null) {
                    if (owner4._level == null) {
                        var140 = null;
                    } else {
                        var140 = owner4._level.map;
                    }
                    cx2 = owner4.cx;
                    var145 = owner4.cy + 1;
                    if (cx2 < 0 || cx2 >= var140.wid || var145 < 0 || var145 >= var140.hei || var140.collisions[cx2 + var145 * var140.wid] & 1 != 0) {
                        yr2 = owner4.yr;
                        if (owner4._level == null) {
                            var27 = null;
                        } else {
                            var27 = owner4._level.map;
                        }
                        var16 = var27.getGroundYr(owner4.cx, owner4.cy, owner4.xr, owner4.yr);
                        if (yr2 >= var16 && owner4.dy == 0.0) {
                            var33 = true;
                        } else {
                            if (!owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1) {
                                if (owner4._level == null) {
                                    var172 = null;
                                } else {
                                    var172 = owner4._level.map;
                                }
                                var174 = owner4.cx;
                                var175 = owner4.cy;
                                var33 = var174 >= 0 && var174 < var172.wid && var175 >= 0 && var175 < var172.hei && var172.collisions[var174 + var175 * var172.wid] & 512 != 0;
                            } else {
                                var33 = false;
                            }
                        }
                    } else {
                        if (!owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1) {
                            if (owner4._level == null) {
                                var172 = null;
                            } else {
                                var172 = owner4._level.map;
                            }
                            var174 = owner4.cx;
                            var175 = owner4.cy;
                            var33 = var174 >= 0 && var174 < var172.wid && var175 >= 0 && var175 < var172.hei && var172.collisions[var174 + var175 * var172.wid] & 512 != 0;
                        } else {
                            var33 = false;
                        }
                    }
                } else {
                    var33 = false;
                }
            } else {
                var33 = false;
            }
            if (var33 && this.owner.sightCheckCase(targetCX, this.owner.cy, false, null)) {
                owner5 = this.owner;
                this.owner._level.fx.groundStones(targetPX, (owner5.cy + owner5.yr) * 24.0, null, super.get_curSkillInf().props.scale);
            }
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var var207: tool.Team = owner6._team;
            e = var207.opponentsIterator.reset(var207);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (anyHit) {
            Boot.ME.slowMo(cast(super.get_curSkillInf().props.duration, Float), cast(super.get_curSkillInf().props.duration2, Float), false, null);
        }
        return anyHit;
    }

    public function doGlas(wave: Int, targetMobs: Array<en.Mob>): Void {
        var maxDiminishingFactor: Null<Float>;
        var var78: Int;
        var tombstone: en.TombstoneEntity;
        var mobCd: tool.Cooldown;
        var var100: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var owner2: en.Hero = this.owner;
        owner2.diminishingReturns[69] = 0;
        owner2.diminishingReturnsTimers[69] = 0.0;
        var ratio: Float = 1.0;
        if (this.item.hasAffix("CascadingTomb")) {
            maxDiminishingFactor = cast(this.itemInf.props.limit, Float) + cast(this.itemInf.props.buff, Float);
        } else {
            maxDiminishingFactor = this.itemInf.props.limit;
        }
        var i: Int = 0;
        var var8: Int = wave + 1;
        while (i < var8) {
            i++;
            ratio = this.owner.getDiminishingFactor(69, 1, Std.int(cast(maxDiminishingFactor, Float)), null);
        }
        var doomedOne: Bool = false;
        for (mob in targetMobs) {
            if (ratio > 0.0 && mob.life > 0 && !mob.destroyed && !mob.cd.fastCheck.exists(1428160512)) {
                if (this.modelNumRandDeck != null) {
                    var78 = cast(this.modelNumRandDeck.pop(), Int);
                } else {
                    var78 = 1;
                }
                this.modelNum = var78;
                tombstone = new en.TombstoneEntity(mob._level, mob.cx, mob.cy - 2, this.item, this.owner, this.modelNum, Std.random(3), mob, ratio, wave, targetMobs);
                tombstone.init();
                mobCd = mob.cd;
                var100 = Math.ffloor(cast(this.itemInf.props.duration2, Float) * 0.5 * mob.cd.baseFps * 1000.0) / 1000.0;
                get2 = mobCd.fastCheck.get(1428160512);
                if (get2 == null || !(var100 < get2.frames) || !false) {
                    if (var100 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            mobCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            mobCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var100;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1428160512, var100);
                            mobCd.fastCheck.set(1428160512, cdInst);
                            mobCd.cdList.push(cdInst);
                        }
                    }
                }
                doomedOne = true;
            } else {
                if (ratio <= 0.0) {
                    mob.customStatuses.remove("affectTombstone");
                    mob.refreshIcons();
                }
            }
        }
        if (doomedOne) {
            var owner4: en.Hero = this.owner;
            var owner3: en.Hero = this.owner;
            this.owner._level.lAudio.playEventAt(this.doomSfx, (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, null, null, null);
            Boot.ME.slowMo(0.15, 0.75, null, null);
        }
    }

    public function checkMobStatus(): Void {
        var var15: tool.Team.TeamMobIterator;
        var targetedMobs: Array<en.Mob> = ([] : Array<en.Mob>);
        for (tombstone in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 16736) : Array<en.TombstoneEntity>)) {
            tombstone.addTargetedMobs(targetedMobs);
        }
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            var15 = null;
        } else {
            var var26: tool.Team = owner2._team;
            var15 = var26.opponentMobsIterator.reset(var26);
        }
        while (var15.team.opposingTeams != null) {
            if (var15.teamIdx >= var15.team.opposingTeams.length) {
                break;
            }
            if (var15.team.opposingTeams[var15.teamIdx] != null) {
                if (var15.memberIdx >= var15.team.opposingTeams[var15.teamIdx].asMobs.length) {
                    break;
                }
                var mob: en.Mob = var15.next();
                if (targetedMobs.indexOf(mob, null) == -1) {
                    mob.customStatuses.remove("affectTombstone");
                    mob.refreshIcons();
                }
            } else {
                break;
            }
        }
    }

    public override function initSkill(idx: Int, chainInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }, skill: tool.Weapon.WeaponSkill): Void {
        var var15: (Void -> Void);
        super.initSkill(idx, chainInf, skill);
        if (idx >= this.wInfos.strikeChain.length - 1) {
            var bumped: Array<Dynamic> = [false];
            var var14: (Void -> Bool) = function(): Bool {
        bumped[0] = false;
        return false;
    };
            var15 = var14;
            skill.dynOnChargeStart = var15;
            skill.dynOnCharging = function(__lam0: Float): Void { __anon_36288(__ClosureCtx_23226.Ctx(chainInf, skill, bumped, this), __lam0); };
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var var18: en.Mob;
        var var25: Bool;
        var var29: Bool;
        var var84: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var101: Bool;
        var var55: tool.Team.TeamMobIterator;
        var var162: tool.Team;
        var mob: en.Mob;
        var var189: Float;
        var var195: Float;
        var var204: Float;
        var var210: Float;
        var var218: Float;
        var var232: Bool;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(7, super.isLastCycle());
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess() && super.get_curSkillInf().props.bump != null) {
            e.bump(this.owner.dir * cast(super.get_curSkillInf().props.bump, Float), 0.0, null);
        }
        if (super.isLastCycle() && Std.is(e, en.Mob)) {
            if (e.life > 0) {
                var18 = (cast e : en.Mob);
                if (var18._infos == null) {
                    var18._infos = Data.mob.byId.get(var18.type);
                }
                var25 = var18._infos.genTags & 1 << 2 != 0;
            } else {
                var25 = true;
            }
        } else {
            var25 = false;
        }
        if (var25) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            if (ownerCd.fastCheck.exists(1423966208)) {
                var29 = true;
            } else {
                var84 = Math.ffloor(1.0 * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(1423966208);
                if (get2 == null || !(var84 < get2.frames) || !false) {
                    if (var84 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var84;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1423966208, var84);
                            ownerCd.fastCheck.set(1423966208, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var29 = false;
            }
            var101 = !var29;
        } else {
            var101 = false;
        }
        if (var101) {
            var tombstone: en.TombstoneEntity = new en.TombstoneEntity(this.owner._level, e.cx, e.cy, this.item, this.owner, this.modelNum, this.owner.dir, null, 0.0, -1, null);
            tombstone.init();
            var ratio: Float = this.owner.spr.get_anim().getPlayRatio();
            var play2: AnimManager = this.owner.spr.get_anim().play(super.get_curSkillInf().animId + "without", null, null);
            var animSpd2: Float = cast(super.get_curSkillInf().animSpd, Float);
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = animSpd2;
            }
            this.owner.spr.get_anim().setPlayRatio(ratio);
            this.owner._level.fx.radiusExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(super.get_curSkillInf().props.range, Float) - 0.5, 5587165);
            var targets: Array<en.Mob> = ([] : Array<en.Mob>);
            var owner2: en.Hero = this.owner;
            if (owner2._team == null) {
                var55 = null;
            } else {
                var162 = owner2._team;
                var55 = var162.opponentMobsIterator.reset(var162);
            }
            while (var55.team.opposingTeams != null) {
                if (var55.teamIdx >= var55.team.opposingTeams.length) {
                    break;
                }
                if (var55.team.opposingTeams[var55.teamIdx] != null) {
                    if (var55.memberIdx >= var55.team.opposingTeams[var55.teamIdx].asMobs.length) {
                        break;
                    }
                    mob = var55.next();
                    if (mob != e) {
                        if (e == null) {
                            var189 = 99999.0;
                        } else {
                            var195 = (mob.cx + mob.xr) * 24.0;
                            var204 = (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5;
                            var210 = (e.cx + e.xr) * 24.0;
                            var218 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            var189 = Math.sqrt((var195 - var210) * (var195 - var210) + (var204 - var218) * (var204 - var218));
                        }
                        var232 = var189 <= cast(super.get_curSkillInf().props.range, Float) * 24.0;
                    } else {
                        var232 = false;
                    }
                    if (var232) {
                        targets.push(mob);
                        mob.customStatuses.remove("affectTombstone");
                        mob.refreshIcons();
                        mob.customStatuses.push("affectTombstone");
                        mob.refreshIcons();
                    }
                } else {
                    break;
                }
            }
            this.doGlas(0, targets);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var cinfAnimSpd: Float;
        var var17: Float;
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId + this.modelNum, null, null).stopOnLastFrame();
            if (cinf.animSpd != null) {
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var17 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var17 = 1.0;
            }
            var var35: Float = var17 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var35;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function set_cycle(v: Int): Int {
        var var2: Int;
        if (v == 0) {
            if (this.modelNumRandDeck != null) {
                var2 = cast(this.modelNumRandDeck.pop(), Int);
            } else {
                var2 = 1;
            }
            this.modelNum = var2;
        }
        return super.set_cycle(v);
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        if (k == "checkTombstoneStatuses") {
            this.checkMobStatus();
        }
    }

    public static function __anon_36288(chainInf: __ClosureCtx_23226, skill: Float): Void {
        var var14: Boot;
        var chargeF2: Float;
        var var27: Float;
        var owner2: en.Hero;
        var ownerDir: Int;
        var propsSpeed: Float;
        var owner3: en.Hero;
        var chargeF3: Float;
        var var48: Float;
        var var50: Array<Dynamic>;
        var propsFullCharge: Float = cast((switch (chainInf) { case __ClosureCtx_23226.Ctx(__param, _, _, _): __param; }).props.fullCharge, Float);
        if (skill >= propsFullCharge) {
            var var11: Bool = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, _, __param, _): __param; })[0];
            if (!var11) {
                var14 = Boot.ME;
                chargeF2 = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, __param, _, _): __param; }).chargeF;
                if (chargeF2 > 0.0) {
                    var27 = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, __param, _, _): __param; }).framesToSec((switch (chainInf) { case __ClosureCtx_23226.Ctx(_, __param, _, _): __param; }).chargeF);
                } else {
                    var27 = 0.0;
                }
                var14.slowMo(var27, 0.7, null, null);
                owner2 = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, _, _, __param): __param; }).owner;
                ownerDir = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, _, _, __param): __param; }).owner.dir;
                propsSpeed = cast((switch (chainInf) { case __ClosureCtx_23226.Ctx(__param, _, _, _): __param; }).props.speed, Float);
                owner2.bump(ownerDir * propsSpeed, 0.0, null);
                owner3 = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, _, _, __param): __param; }).owner;
                chargeF3 = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, __param, _, _): __param; }).chargeF;
                if (chargeF3 > 0.0) {
                    var48 = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, __param, _, _): __param; }).framesToSec((switch (chainInf) { case __ClosureCtx_23226.Ctx(_, __param, _, _): __param; }).chargeF);
                } else {
                    var48 = 0.0;
                }
                owner3.setAffectS(4, var48);
                var50 = (switch (chainInf) { case __ClosureCtx_23226.Ctx(_, _, __param, _): __param; });
                var50[0] = true;
            }
        }
    }
}
