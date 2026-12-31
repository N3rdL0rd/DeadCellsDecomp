// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Defender extends en.Mob {
    public static var __eclids: Array<Int> = [8471, 32068, 38538];

    public var shieldInfos: Rows.MobSkillRow;
    public var runInfos: Rows.MobSkillRow;
    @:s public var protege: en.Mob;
    @:s public var lastTCx: Int;
    public var shieldingSomeone: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Defender", dmgTier, lifeTier);
        this.lastTCx = this.cx;
        this.hei = 48.0;
        this.radius = 16.32;
        this.onScreenPadding = 250;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Defender {
        var e: en.mob.Defender = new en.mob.Defender(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.isSuccess() && (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setAffectS(8, cast(this._infos.props.directHitStunDuration, Float));
        }
    }

    public override function init(): Void {
        this.runInfos = super.getOldSkillInfos("run");
        super.init();
        var activeLoop: Event = this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_shielder_loop2, this, null, null, null);
        activeLoop.holdWhile(this.isAlive, true, 0.25, function(chan: hxd.snd.Channel) {
        var target: Float = (this.shieldingSomeone ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/defender.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.defender0_n));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            levelMap4 = this._level == null ? null : this._level.map;
            if (levelMap4 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var flag: Bool;
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        if (this._level != null) {
            levelMap4 = this._level == null ? null : this._level.map;
            if (levelMap4 != null) {
                levelMap = this._level == null ? null : this._level.map;
                if (levelMap.hasColl(this.cx, this.cy + 1)) {
                    levelMap2 = this._level == null ? null : this._level.map;
                    if (this.yr >= levelMap2.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap3 = this._level == null ? null : this._level.map;
                            flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap3 = this._level == null ? null : this._level.map;
                        flag = this.cx >= 0 && this.cx < levelMap3.wid && this.cy >= 0 && this.cy < levelMap3.hei && levelMap3.collisions[this.cx + this.cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 8, cast 2, function(): Bool {
        if (this.dx + this.bdx != 0.0) {
            return this.cd.has("running");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, cast 4, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("atk", "idle", "atkIdle", 0.5, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", 0.75, null, null);
        this.spr.get_anim().registerTransition("walk", "atkLoad", "idleAtkLoad", 0.75, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.protege = null;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.shieldInfos = super.getOldSkillInfos("shield");
        var inf = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> !this.cd.has("running") && this.protege == null;
        atk.addFrontRect(inf.radius, 2.0, null, null, null);
        atk.dynOnChargeStart = function(): Void {
            var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
            }
            atk.playChargeSfx(null, null);
        };
        atk.dynOnAttackAnim = function(): Void {
            var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
            }
            atk.playReleaseSfx(null, null);
        };
        atk.dynOnTouchEntity = function(e: Entity): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
        };
        var inf2 = super.getOldSkillInfos("run");
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.setTimers(inf2.charge, inf2.coolDown, inf2.lockAiAfter);
        s.useSoundsFromMob(inf2);
        s.dynOnExecute = function(ratio: Float): Void {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("running", cast(inf2.props.duration, Float) * this.cd.baseFps, false);
            s.playReleaseSfx(null, null);
            this.disableRepellingForS(0.1, true);
        };
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var speed: Null<Float> = (this.cd.has("running") ? this.runInfos.props.speed : cast 1);
        return moveSpeedMul * cast(speed, Float);
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked()) {
            return this.cd.has("rolling");
        }
        return true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("running") && !this.cd.hasSetF("onion", 0.03 * this.cd.baseFps, false) && this.dx + this.bdx != 0.0) {
            tool.OnionSkin.fromEntity(this, null, 33023);
        }
    }

    public override function behaviourAi(): Void {
        if (this.aTarget == null && this.protege == null) {
            super.behaviourAi();
        }
        var inRange: Bool;
        if (this.aTarget != null && this.protege != null) {
            var aTarget2: Entity = this.aTarget;
            var dist: Float;
            if (aTarget2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget2 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var centerY: Float;
                    var ctlRatio = 0.020833333333333332;
                    centerY = this.cy + this.yr - ctlRatio * this.hei - (aTarget2.cy + aTarget2.yr - ctlRatio * aTarget2.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= cast(this.runInfos.props.triggerDistance, Float);
        } else {
            inRange = false;
        }
        if (inRange && super.getOldSkill("run").isReady()) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("repos");
            super.getOldSkill("run").prepare(null);
            return;
        }
        var flag2: Bool;
        if (this.protege != null) {
            var diff: Float = this.cx - this.lastTCx;
            var absDiff = (diff < 0.0 ? -diff : diff);
            flag2 = absDiff >= cast(this.runInfos.props.max, Int);
        } else {
            flag2 = false;
        }
        if (flag2 && super.getOldSkill("run").isReady()) {
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("repos");
            super.getOldSkill("run").prepare(null);
            return;
        }
        if (this.aTarget != null && this.protege == null) {
            var aTarget3: Entity = this.aTarget;
            var dist: Float;
            if (aTarget3 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget3 == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                    var centerY: Float;
                    var ctlRatio = 0.020833333333333332;
                    centerY = this.cy + this.yr - ctlRatio * this.hei - (aTarget3.cy + aTarget3.yr - ctlRatio * aTarget3.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (dist > 2.0) {
                this.move.goto(this.aTarget.cx, this.cy);
                this.lastTCx = this.aTarget.cx;
            } else {
                this.move.stop();
            }
        }
        var flag3: Bool;
        flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag3 && super.get_pf() != null && this.protege != null && !this.cd.hasSetS("repos", 0.2, false)) {
            var pf: Platform = super.get_pf();
            var list: Array<Int> = ([] : Array<Int>);
            var intIterator: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (intIterator.hasNext()) {
                var ctlX = intIterator.next();
                list.push(ctlX);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast list : Array<Dynamic>));
            for (i in 0...(dh.elementsCount)) {
                var flag4: Bool;
                if (!dh.all[i].out) {
                    var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all = dh.all[i];
                    var item3: Int;
                    item3 = cast(all.item, Int);
                    var protege2: en.Mob;
                    protege2 = (this : Defender).protege;
                    var diff: Float;
                    diff = item3 - (this : Defender).protege.cx;
                    var absDiff: Float;
                    absDiff = (diff < 0.0 ? -diff : diff);
                    var shieldInfos2: Rows.MobSkillRow;
                    shieldInfos2 = (this : Defender).shieldInfos;
                    flag4 = !(absDiff < (this : Defender).shieldInfos.radius);
                } else {
                    flag4 = false;
                }
                if (flag4) {
                    dh.all[i].out = true;
                }
            }
            for (i2 in 0...(dh.elementsCount)) {
                if (!dh.all[i2].out) {
                    var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all2 = dh.all[i2];
                    var item5: Int;
                    item5 = cast(all2.item, Int);
                    var protege3: en.Mob;
                    protege3 = (this : Defender).protege;
                    var diff: Float;
                    diff = item5 - (this : Defender).protege.cx;
                    var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all3 = dh.all[i2];
                    var score2: Float;
                    score2 = all3.score;
                    var absDiff: Float;
                    absDiff = (diff < 0.0 ? -diff : diff);
                    var shieldInfos3: Rows.MobSkillRow;
                    shieldInfos3 = (this : Defender).shieldInfos;
                    all3.score = score2 + ((this : Defender).shieldInfos.radius * 0.5 >= absDiff ? 3.0 : 0.0);
                }
            }
            for (i3 in 0...(dh.elementsCount)) {
                if (!dh.all[i3].out) {
                    var all4: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all4 = dh.all[i3];
                    var item7: Int;
                    item7 = cast(all4.item, Int);
                    var protege4: en.Mob;
                    protege4 = (this : Defender).protege;
                    var diff: Float;
                    diff = item7 - (this : Defender).protege.cx;
                    var all5: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all5 = dh.all[i3];
                    all5.score += (diff < 0.0 ? -diff : diff) * 0.2;
                }
            }
            for (i4 in 0...(dh.elementsCount)) {
                if (!dh.all[i4].out) {
                    var all6: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all6 = dh.all[i4];
                    var score3: Float;
                    score3 = all6.score;
                    var all7: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all7 = dh.all[i4];
                    var item9: Int;
                    item9 = cast(all7.item, Int);
                    var tr0_var361_2: Bool;
                    if ((this : Defender).aTarget != null) {
                        var aTarget4: Entity;
                        aTarget4 = (this : Defender).aTarget;
                        var is2: Bool;
                        var levelMap: level.LevelMap;
                        var levelMap2: level.LevelMap;
                        var levelMap3: level.LevelMap;
                        var levelMap4: level.LevelMap;
                        var fastSpot: level.LevelTypes.SpotFlags;
                        var levelMap5: level.LevelMap;
                        var levelMap6: level.LevelMap;
                        var levelMap7: level.LevelMap;
                        var fastSpot2: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var levelMap8: level.LevelMap;
                        var levelMap9: level.LevelMap;
                        var levelMap10: level.LevelMap;
                        var fastSpot3: level.LevelTypes.SpotFlags;
                        var levelMap11: level.LevelMap;
                        var levelMap12: level.LevelMap;
                        var levelMap13: level.LevelMap;
                        var fastSpot4: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var hasColl: Bool;
                        if (Std.is(aTarget4, en.inter.Door) || Std.is(aTarget4, en.active.EtheralDoorSocle)) {
                            if ((this : Defender)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Defender)._level.map;
                            }
                            var tr0_eCx: Int = aTarget4.cx;
                            var tr0_eCy: Int = aTarget4.cy;
                            hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            hasColl = false;
                        }
                        if (hasColl) {
                            tr0_var361_2 = super.sightCheckCase(aTarget4.cx - 1, aTarget4.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget4.cx + 1, aTarget4.cy, (null : Null<Int>));
                        } else {
                            var cx: Int = Std.int(((this : Defender).cx + (this : Defender).xr) * 24.0 / 24.0);
                            var centerCy: Int = Std.int((((this : Defender).cy + (this : Defender).yr) * 24.0 - (this : Defender).hei * 0.5) / 24.0);
                            var aTargetCx: Int = Std.int((aTarget4.cx + aTarget4.xr) * 24.0 / 24.0);
                            var aTargetCenterCy: Int = Std.int(((aTarget4.cy + aTarget4.yr) * 24.0 - aTarget4.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = cx;
                                var tr0_var29: Int = centerCy;
                                var tr0_var30: Int = aTargetCx;
                                var tr0_var31: Int = aTargetCenterCy;
                                if ((this : Entity)._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = (this : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) || levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            levelMap3 = null;
                                        } else {
                                            levelMap3 = (this : Entity)._level.map;
                                        }
                                        if (cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) {
                                            if (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0) {
                                                if (levelMap3.hasColl(cx, centerCy + 1)) {
                                                    var tr0_rtIndex = centerCy - 1;
                                                    tr0_var37 = cx >= 0 && cx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[cx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    if ((this : Entity)._level == null) {
                                        levelMap4 = null;
                                    } else {
                                        levelMap4 = (this : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = cx + centerCy * levelMap4.wid;
                                    if (cellIdx >= levelMap4.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        fastSpot = levelMap4.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((this : Entity)._level == null) {
                                        levelMap5 = null;
                                    } else {
                                        levelMap5 = (this : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(aTargetCx >= 0 && aTargetCx < levelMap5.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap5.hei) || levelMap5.hasColl(aTargetCx, aTargetCenterCy) && levelMap5.collisions[aTargetCx + aTargetCenterCy * levelMap5.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                levelMap6 = null;
                                            } else {
                                                levelMap6 = (this : Entity)._level.map;
                                            }
                                            if (aTargetCx >= 0 && aTargetCx < levelMap6.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap6.hei) {
                                                if (levelMap6.collisions[aTargetCx + aTargetCenterCy * levelMap6.wid] & 8 != 0) {
                                                    if (levelMap6.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                                        var tr0_rtIndex = aTargetCenterCy - 1;
                                                        tr0_var44 = aTargetCx >= 0 && aTargetCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[aTargetCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        if ((this : Entity)._level == null) {
                                            levelMap7 = null;
                                        } else {
                                            levelMap7 = (this : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = aTargetCx + aTargetCenterCy * levelMap7.wid;
                                        if (cellIdx >= levelMap7.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            fastSpot2 = levelMap7.fastSpots[cellIdx];
                                            if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    tr0_var361_2 = false;
                                } else {
                                    var diff: Int = aTargetCenterCy - centerCy;
                                    var diff2: Int = aTargetCx - cx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var tr0_var350: Bool = absDiff > absDiff2;
                                    if (tr0_var350) {
                                        tr0_var127 = centerCy;
                                        tr0_var29 = cx;
                                        tr0_var30 = aTargetCenterCy;
                                        tr0_var31 = aTargetCx;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var diff3: Int = tr0_var30 - tr0_var127;
                                    var diff4: Int = tr0_var31 - tr0_var29;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    var absDiff4: Int = Math.floor(absDiff3);
                                    var tr0_var360: Int = Math.floor(diff3 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (i in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap8 = null;
                                            } else {
                                                levelMap8 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                            if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                                var tr0_rtIndex = i - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap10 = null;
                                                } else {
                                                    levelMap10 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                                if (cellIdx >= levelMap10.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    fastSpot3 = levelMap10.fastSpots[cellIdx];
                                                    if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var360 - absDiff4;
                                            tr0_var360 = diff;
                                            if (diff < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += diff3;
                                            }
                                        }
                                    } else {
                                        for (i in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap11 = null;
                                            } else {
                                                levelMap11 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                        if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                            if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                if (tr0_rtOwner0._level == null) {
                                                    levelMap13 = null;
                                                } else {
                                                    levelMap13 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                                if (cellIdx >= levelMap13.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    fastSpot4 = levelMap13.fastSpots[cellIdx];
                                                    if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var360 - absDiff4;
                                            tr0_var360 = diff;
                                            if (diff < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += diff3;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = cx;
                                var tr0_var599: Int = centerCy;
                                var tr0_var600: Int = aTargetCx;
                                var tr0_var601: Int = aTargetCenterCy;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? (this : Defender).isPositionEmptyWithoutOneWay : (this : Defender).isPositionEmpty);
                                if (!(tr0_var61(cx, centerCy) && tr0_var61(aTargetCx, aTargetCenterCy))) {
                                    tr0_var361_2 = false;
                                } else {
                                    var diff: Int = aTargetCenterCy - centerCy;
                                    var diff2: Int = aTargetCx - cx;
                                    var absDiff: Int = (diff < 0 ? -diff : diff);
                                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                                    var tr0_var611: Bool = absDiff > absDiff2;
                                    if (tr0_var611) {
                                        tr0_var598 = centerCy;
                                        tr0_var599 = cx;
                                        tr0_var600 = aTargetCenterCy;
                                        tr0_var601 = aTargetCx;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var diff3: Int = tr0_var600 - tr0_var598;
                                    var diff4: Int = tr0_var601 - tr0_var599;
                                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                                    var absDiff4: Int = Math.floor(absDiff3);
                                    var tr0_var623: Int = Math.floor(diff3 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (i in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, i)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var623 - absDiff4;
                                            tr0_var623 = diff;
                                            if (diff < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += diff3;
                                            }
                                        }
                                    } else {
                                        for (i in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(i, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var diff: Int = tr0_var623 - absDiff4;
                                            tr0_var623 = diff;
                                            if (diff < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += diff3;
                                            }
                                        }
                                    }
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        tr0_var361_2 = false;
                    }
                    var value14: Float;
                    if (tr0_var361_2) {
                        var aTarget5: Entity;
                        aTarget5 = (this : Defender).aTarget;
                        var diff: Float;
                        diff = item9 - (this : Defender).aTarget.cx;
                        value14 = (diff < 0.0 ? -diff : diff) * 0.33;
                    } else {
                        value14 = 0.0;
                    }
                    all6.score = score3 + value14;
                }
            }
            for (i5 in 0...(dh.elementsCount)) {
                if (!dh.all[i5].out) {
                    var all8: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all8 = dh.all[i5];
                    var item11: Int;
                    item11 = cast(all8.item, Int);
                    var all9: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all9 = dh.all[i5];
                    all9.score += ((this : Defender).cx < (this : Defender).protege.cx && item11 < (this : Defender).protege.cx || (this : Defender).protege.cx < (this : Defender).cx && (this : Defender).protege.cx < item11 ? 1.0 : 0.0);
                }
            }
            for (i6 in 0...(dh.elementsCount)) {
                if (!dh.all[i6].out) {
                    var all10: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all10 = dh.all[i6];
                    var item13: Int;
                    item13 = cast(all10.item, Int);
                    var all11: tool.DecisionHelper.DecisionElement<Dynamic>;
                    all11 = dh.all[i6];
                    var score4: Float;
                    score4 = all11.score;
                    var protege5: en.Mob;
                    protege5 = (this : Defender).protege;
                    all11.score = score4 + ((this : Defender).protege.dir == 1 && item13 < (this : Defender).protege.cx || (this : Defender).protege.dir == -1 && (this : Defender).protege.cx < item13 ? 2.0 : 0.0);
                }
            }
            if (this.aTarget != null) {
                var dhElementsCount7: Int;
                dhElementsCount7 = dh.elementsCount;
                for (i7 in 0...dhElementsCount7) {
                    if (!dh.all[i7].out) {
                        var all12: tool.DecisionHelper.DecisionElement<Dynamic>;
                        all12 = dh.all[i7];
                        var item15: Int;
                        item15 = cast(all12.item, Int);
                        var aTarget6: Entity;
                        aTarget6 = (this : Defender).aTarget;
                        var diff: Float;
                        diff = item15 - (this : Defender).aTarget.cx;
                        var all13: tool.DecisionHelper.DecisionElement<Dynamic>;
                        all13 = dh.all[i7];
                        all13.score += (diff < 0.0 ? -diff : diff) * 0.75;
                    }
                }
                var dhElementsCount8: Int;
                dhElementsCount8 = dh.elementsCount;
                for (i8 in 0...dhElementsCount8) {
                    if (!dh.all[i8].out) {
                        var all14: tool.DecisionHelper.DecisionElement<Dynamic>;
                        all14 = dh.all[i8];
                        var item17: Int;
                        item17 = cast(all14.item, Int);
                        var aTarget7: Entity;
                        aTarget7 = (this : Defender).aTarget;
                        var dir = (aTarget7 == null ? (this : Defender).dir : (((this : Defender).cx + (this : Defender).xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1));
                        var flag5: Bool;
                        if (dir == 1 && item17 < (this : Defender).protege.cx) {
                            flag5 = true;
                        } else {
                            var aTarget8: Entity;
                            aTarget8 = (this : Defender).aTarget;
                            var dir2 = (aTarget8 == null ? (this : Defender).dir : (((this : Defender).cx + (this : Defender).xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                            flag5 = dir2 == -1 && (this : Defender).protege.cx < item17;
                        }
                        var all15: tool.DecisionHelper.DecisionElement<Dynamic>;
                        all15 = dh.all[i8];
                        all15.score += (flag5 ? 10.0 : 0.0);
                    }
                }
            }
            var x: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            if (x != null) {
                this.move.goto(cast(x, Int), this.cy);
                this.lastTCx = cast(x, Int);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var pickFlag0: Bool = false;
        var pickFlag1: Bool = false;
        var pickLimit: Null<Int> = null;
        super.fixedUpdate();
        if (this.cd.has("running")) {
            super.disableRepellingForS(0.1, true);
        }
        var flag: Bool;
        if (this.protege != null) {
            var protege3: en.Mob = this.protege;
            if (protege3.life > 0 && !protege3.destroyed) {
                var protege2: en.Mob;
                protege2 = this.protege;
                var hasColl: Bool;
                if (!Std.is(protege2, en.inter.Door) && !Std.is(protege2, en.active.EtheralDoorSocle)) {
                    hasColl = false;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = protege2.cx;
                    var cy2: Int;
                    cy2 = protege2.cy;
                    hasColl = levelMap.hasColl(cx2, cy2);
                }
                var flag2: Bool;
                if (hasColl) {
                    flag2 = super.sightCheckCase(protege2.cx - 1, protege2.cy, (null : Null<Int>)) || super.sightCheckCase(protege2.cx + 1, protege2.cy, (null : Null<Int>));
                } else {
                    var cx: Int;
                    cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int;
                    centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var protegeCx: Int;
                    protegeCx = Std.int((protege2.cx + protege2.xr) * 24.0 / 24.0);
                    var protegeCenterCy: Int;
                    protegeCenterCy = Std.int(((protege2.cy + protege2.yr) * 24.0 - protege2.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int;
                        n5 = cx;
                        var n6: Int;
                        n6 = centerCy;
                        var n7: Int;
                        n7 = protegeCx;
                        var n8: Int;
                        n8 = protegeCenterCy;
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var levelMap3: LevelMap;
                        var flag3: Bool;
                        if ((cx >= 0 && cx < levelMap2.wid && centerCy >= 0 && centerCy < levelMap2.hei) && (!(levelMap2.hasColl(cx, centerCy) && levelMap2.collisions[cx + centerCy * levelMap2.wid] & 4 == 0))) {
                            flag3 = true;
                        } else {
                            if (pickFlag0) {
                                if (this._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = this._level.map;
                                }
                                if ((cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) && (levelMap3.collisions[cx + centerCy * levelMap3.wid] & 8 != 0)) {
                                    if (levelMap3.hasColl(cx, centerCy + 1)) {
                                        flag3 = ({ var probeY: Int = centerCy - 1; cx >= 0 && cx < levelMap3.wid && probeY >= 0 && probeY < levelMap3.hei && levelMap3.collisions[cx + probeY * levelMap3.wid] & 512 != 0; });
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        }
                        var flag4: Bool;
                        if (!flag3) {
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var cellIdx: Int;
                            cellIdx = cx + centerCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag4 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                            }
                        } else {
                            flag4 = true;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap6: LevelMap;
                            var flag6: Bool;
                            if ((protegeCx >= 0 && protegeCx < levelMap5.wid && protegeCenterCy >= 0 && protegeCenterCy < levelMap5.hei) && (!(levelMap5.hasColl(protegeCx, protegeCenterCy) && levelMap5.collisions[protegeCx + protegeCenterCy * levelMap5.wid] & 4 == 0))) {
                                flag6 = true;
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = this._level.map;
                                    }
                                    if ((protegeCx >= 0 && protegeCx < levelMap6.wid && protegeCenterCy >= 0 && protegeCenterCy < levelMap6.hei) && (levelMap6.collisions[protegeCx + protegeCenterCy * levelMap6.wid] & 8 != 0)) {
                                        if (levelMap6.hasColl(protegeCx, protegeCenterCy + 1)) {
                                            flag6 = ({ var probeY: Int = protegeCenterCy - 1; protegeCx >= 0 && protegeCx < levelMap6.wid && probeY >= 0 && probeY < levelMap6.hei && levelMap6.collisions[protegeCx + probeY * levelMap6.wid] & 512 != 0; });
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            }
                            var flag7: Bool;
                            if (!flag6) {
                                var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var cellIdx: Int;
                                cellIdx = protegeCx + protegeCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag7 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag7 = true; } else { flag7 = false; }
                                }
                            } else {
                                flag7 = true;
                            }
                            flag5 = !flag7;
                        } else {
                            flag5 = true;
                        }
                        if (flag5) {
                            flag2 = false;
                        } else {
                            var diff: Int;
                            diff = protegeCenterCy - centerCy;
                            var diff2: Int;
                            diff2 = protegeCx - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag8: Bool;
                            flag8 = absDiff > absDiff2;
                            if (flag8) {
                                n5 = centerCy;
                                n6 = cx;
                                n7 = protegeCenterCy;
                                n8 = protegeCx;
                            }
                            if (n7 < n5) {
                                var n15: Int;
                                n15 = n5;
                                n5 = n7;
                                n7 = n15;
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                            }
                            var diff3: Int;
                            diff3 = n7 - n5;
                            var diff4: Int;
                            diff4 = n8 - n6;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n21: Int;
                            n21 = Math.floor(diff3 / 2.0);
                            var n22: Int;
                            n22 = n6;
                            var n23: Int;
                            n23 = (n6 < n8 ? 1 : -1);
                            var flag9: Bool;
                            flag9 = true;
                            if (flag8) {
                                var n24: Int;
                                n24 = n7 + 1;
                                for (i in n5...n24) {
                                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap9: LevelMap;
                                    var collisions: Array<Int>;
                                    var wid: Int;
                                    var n25: Int;
                                    var collision: Int;
                                    var flag10: Bool;
                                    if (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                        var flag11: Bool;
                                        if (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) {
                                            var wid2: Int;
                                            wid2 = levelMap8.wid;
                                            flag11 = levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0;
                                        } else {
                                            flag11 = true;
                                        }
                                        if (flag11) {
                                            var wid3: Int;
                                            wid3 = levelMap8.wid;
                                            if (levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        levelMap9 = null;
                                                    } else {
                                                        levelMap9 = this._level.map;
                                                    }
                                                    if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                        collisions = cast levelMap9.collisions;
                                                        wid = levelMap9.wid;
                                                        n25 = n22 + i * wid;
                                                        collision = collisions[n25];
                                                        if (collision & 8 != 0) {
                                                            if (levelMap9.hasColl(n22, i + 1)) {
                                                                flag10 = ({ var probeY: Int = i - 1; n22 >= 0 && n22 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n22 + probeY * levelMap9.wid] & 512 != 0; });
                                                            } else {
                                                                flag10 = true;
                                                            }
                                                        } else {
                                                            flag10 = false;
                                                        }
                                                    } else {
                                                        flag10 = false;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = true;
                                            }
                                        } else {
                                            flag10 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = this._level.map;
                                            }
                                            if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collisions = cast levelMap9.collisions;
                                                wid = levelMap9.wid;
                                                n25 = n22 + i * wid;
                                                collision = collisions[n25];
                                                if (collision & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i + 1)) {
                                                        flag10 = ({ var probeY: Int = i - 1; n22 >= 0 && n22 < levelMap9.wid && probeY >= 0 && probeY < levelMap9.hei && levelMap9.collisions[n22 + probeY * levelMap9.wid] & 512 != 0; });
                                                    } else {
                                                        flag10 = true;
                                                    }
                                                } else {
                                                    flag10 = false;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    }
                                    var flag12: Bool;
                                    if (!flag10) {
                                        var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var wid4: Int;
                                        wid4 = levelMap10.wid;
                                        var cellIdx: Int;
                                        cellIdx = n22 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            fastSpots2 = cast levelMap10.fastSpots;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag9 = false;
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
                                var n28: Int;
                                n28 = n7 + 1;
                                for (i2 in n5...n28) {
                                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                                    var levelMap12: LevelMap;
                                    var collisions2: Array<Int>;
                                    var wid21: Int;
                                    var n29: Int;
                                    var collision2: Int;
                                    var flag13: Bool;
                                    if (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) {
                                        var flag14: Bool;
                                        if (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) {
                                            var wid5: Int;
                                            wid5 = levelMap11.wid;
                                            flag14 = levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0;
                                        } else {
                                            flag14 = true;
                                        }
                                        if (flag14) {
                                            var wid6: Int;
                                            wid6 = levelMap11.wid;
                                            if (levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                                if (pickFlag0) {
                                                    if (this._level == null) {
                                                        levelMap12 = null;
                                                    } else {
                                                        levelMap12 = this._level.map;
                                                    }
                                                    if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                        collisions2 = cast levelMap12.collisions;
                                                        wid21 = levelMap12.wid;
                                                        n29 = i2 + n22 * wid21;
                                                        collision2 = collisions2[n29];
                                                        if (collision2 & 8 != 0) {
                                                            if (levelMap12.hasColl(i2, n22 + 1)) {
                                                                flag13 = ({ var probeY: Int = n22 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                            } else {
                                                                flag13 = true;
                                                            }
                                                        } else {
                                                            flag13 = false;
                                                        }
                                                    } else {
                                                        flag13 = false;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = true;
                                            }
                                        } else {
                                            flag13 = true;
                                        }
                                    } else {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = this._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                collisions2 = cast levelMap12.collisions;
                                                wid21 = levelMap12.wid;
                                                n29 = i2 + n22 * wid21;
                                                collision2 = collisions2[n29];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n22 + 1)) {
                                                        flag13 = ({ var probeY: Int = n22 - 1; i2 >= 0 && i2 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[i2 + probeY * levelMap12.wid] & 512 != 0; });
                                                    } else {
                                                        flag13 = true;
                                                    }
                                                } else {
                                                    flag13 = false;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    }
                                    var flag15: Bool;
                                    if (!flag13) {
                                        var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var wid7: Int;
                                        wid7 = levelMap13.wid;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n22 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag15 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast levelMap13.fastSpots;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag15 = true; } else { flag15 = false; }
                                        }
                                    } else {
                                        flag15 = true;
                                    }
                                    if (!flag15) {
                                        flag9 = false;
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
                            flag2 = flag9;
                        }
                    } else {
                        var n32: Int;
                        n32 = cx;
                        var n33: Int;
                        n33 = centerCy;
                        var n34: Int;
                        n34 = protegeCx;
                        var n35: Int;
                        n35 = protegeCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(protegeCx, protegeCenterCy)) {
                            var diff: Int;
                            diff = protegeCenterCy - centerCy;
                            var diff2: Int;
                            diff2 = protegeCx - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag16: Bool;
                            flag16 = absDiff > absDiff2;
                            if (flag16) {
                                n32 = centerCy;
                                n33 = cx;
                                n34 = protegeCenterCy;
                                n35 = protegeCx;
                            }
                            if (n34 < n32) {
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                                var n41: Int;
                                n41 = n33;
                                n33 = n35;
                                n35 = n41;
                            }
                            var diff3: Int;
                            diff3 = n34 - n32;
                            var diff4: Int;
                            diff4 = n35 - n33;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n46: Int;
                            n46 = Math.floor(diff3 / 2.0);
                            var n47: Int;
                            n47 = n33;
                            var n48: Int;
                            n48 = (n33 < n35 ? 1 : -1);
                            var flag17: Bool;
                            flag17 = true;
                            if (flag16) {
                                var n49: Int;
                                n49 = n34 + 1;
                                for (i3 in n32...n49) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n47, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n46 - absDiff4;
                                    n46 = diff;
                                    if (diff < 0) {
                                        n47 += n48;
                                        n46 += diff3;
                                    }
                                }
                            } else {
                                var n51: Int;
                                n51 = n34 + 1;
                                for (i4 in n32...n51) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n47);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag17 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n46 - absDiff4;
                                    n46 = diff;
                                    if (diff < 0) {
                                        n47 += n48;
                                        n46 += diff3;
                                    }
                                }
                            }
                            flag2 = flag17;
                        } else {
                            flag2 = false;
                        }
                    }
                }
                flag = !flag2;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.protege = null;
        }
        var flag20: Bool;
        if ((this.protege == null && !this.isOutOfGame && !super.isUnconscious()) && (this.affects[23].length <= 0)) {
            var cd2: tool.Cooldown;
            cd2 = this.cd;
            var frames: Float;
            frames = cast(this.shieldInfos.props.tick, Float) * this.cd.baseFps;
            var flag21: Bool;
            if (cd2.has("shield")) {
                flag21 = true;
            } else {
                cd2.setF("shield", frames, false);
                flag21 = false;
            }
            flag20 = !flag21;
        } else {
            flag20 = false;
        }
        if (flag20) {
            for (e in (cast this._level.entitiesByClass.get(32068) : Array<en.Mob>)) {
                var flag22: Bool;
                if (e.life > 0 && !e.destroyed && e != this) {
                    var dist: Float;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var cx3: Int;
                            cx3 = this.cx;
                            var cx4: Float;
                            cx4 = this.cx;
                            var xr2: Float;
                            xr2 = this.xr;
                            var value4: Float;
                            value4 = cx4 + this.xr;
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var value5: Float;
                            value5 = value4 - (eCx2 + e.xr);
                            var cy3: Int;
                            cy3 = this.cy;
                            var cy4: Float;
                            cy4 = this.cy;
                            var yr2: Float;
                            yr2 = this.yr;
                            var value6: Float;
                            value6 = cy4 + this.yr;
                            var hei2: Float;
                            hei2 = this.hei;
                            var value7: Float;
                            value7 = value6 - 0.020833333333333332 * this.hei;
                            var eCy: Int;
                            eCy = e.cy;
                            var eCy2: Float;
                            eCy2 = e.cy;
                            var eYr: Float;
                            eYr = e.yr;
                            var value8: Float;
                            value8 = eCy2 + e.yr;
                            var eHei: Float;
                            eHei = e.hei;
                            var value9: Float;
                            value9 = value8 - 0.020833333333333332 * e.hei;
                            distSq = value5 * value5 + (value7 - value9) * (value7 - value9);
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag22 = dist > this.shieldInfos.radius;
                } else {
                    flag22 = true;
                }
                var flag23: Bool;
                if (!flag22 && !Std.is(e, en.mob.Defender)) {
                    var is2: Bool;
                    is2 = Std.is(e, en.inter.Door);
                    var flag24: Bool;
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        flag24 = false;
                    } else {
                        var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < levelMap14.wid && eCy3 >= 0 && eCy3 < levelMap14.hei) {
                            var wid8: Int;
                            wid8 = levelMap14.wid;
                            flag24 = levelMap14.collisions[eCx3 + eCy3 * levelMap14.wid] & 1 != 0;
                        } else {
                            flag24 = true;
                        }
                    }
                    var flag27: Bool;
                    if (flag24) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var leftECx: Int;
                        leftECx = e.cx - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        flag27 = super.sightCheckCase(leftECx, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                    } else {
                        var cx5: Int;
                        cx5 = this.cx;
                        var cx6: Float;
                        cx6 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var cx: Int;
                        cx = Std.int((cx6 + this.xr) * 24.0 / 24.0);
                        var cy5: Int;
                        cy5 = this.cy;
                        var cy6: Float;
                        cy6 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var value10: Float;
                        value10 = (cy6 + this.yr) * 24.0;
                        var hei3: Float;
                        hei3 = this.hei;
                        var n55: Int;
                        n55 = Std.int((value10 - this.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var cx2: Int;
                        cx2 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var value11: Float;
                        value11 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var n57: Int;
                        n57 = Std.int((value11 - e.hei * 0.5) / 24.0);
                        if (pickLimit != null) {
                            var n58: Int;
                            n58 = cx;
                            var n59: Int;
                            n59 = n55;
                            var n60: Int;
                            n60 = cx2;
                            var n61: Int;
                            n61 = n57;
                            var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                            var levelMap16: LevelMap;
                            var collisions3: Array<Int>;
                            var wid22: Int;
                            var n62: Int;
                            var collision3: Int;
                            var flag28: Bool;
                            if (cx >= 0 && cx < levelMap15.wid && n55 >= 0 && n55 < levelMap15.hei) {
                                var flag29: Bool;
                                if (cx >= 0 && cx < levelMap15.wid && n55 >= 0 && n55 < levelMap15.hei) {
                                    var wid9: Int;
                                    wid9 = levelMap15.wid;
                                    flag29 = levelMap15.collisions[cx + n55 * levelMap15.wid] & 1 != 0;
                                } else {
                                    flag29 = true;
                                }
                                if (flag29) {
                                    var wid10: Int;
                                    wid10 = levelMap15.wid;
                                    if (levelMap15.collisions[cx + n55 * levelMap15.wid] & 4 == 0) {
                                        if (pickFlag0) {
                                            if (this._level == null) {
                                                levelMap16 = null;
                                            } else {
                                                levelMap16 = this._level.map;
                                            }
                                            if (cx >= 0 && cx < levelMap16.wid && n55 >= 0 && n55 < levelMap16.hei) {
                                                collisions3 = cast levelMap16.collisions;
                                                wid22 = levelMap16.wid;
                                                n62 = cx + n55 * wid22;
                                                collision3 = collisions3[n62];
                                                if (collision3 & 8 != 0) {
                                                    if (levelMap16.hasColl(cx, n55 + 1)) {
                                                        flag28 = ({ var probeY: Int = n55 - 1; cx >= 0 && cx < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[cx + probeY * levelMap16.wid] & 512 != 0; });
                                                    } else {
                                                        flag28 = true;
                                                    }
                                                } else {
                                                    flag28 = false;
                                                }
                                            } else {
                                                flag28 = false;
                                            }
                                        } else {
                                            flag28 = false;
                                        }
                                    } else {
                                        flag28 = true;
                                    }
                                } else {
                                    flag28 = true;
                                }
                            } else {
                                if (pickFlag0) {
                                    if (this._level == null) {
                                        levelMap16 = null;
                                    } else {
                                        levelMap16 = this._level.map;
                                    }
                                    if (cx >= 0 && cx < levelMap16.wid && n55 >= 0 && n55 < levelMap16.hei) {
                                        collisions3 = cast levelMap16.collisions;
                                        wid22 = levelMap16.wid;
                                        n62 = cx + n55 * wid22;
                                        collision3 = collisions3[n62];
                                        if (collision3 & 8 != 0) {
                                            if (levelMap16.hasColl(cx, n55 + 1)) {
                                                flag28 = ({ var probeY: Int = n55 - 1; cx >= 0 && cx < levelMap16.wid && probeY >= 0 && probeY < levelMap16.hei && levelMap16.collisions[cx + probeY * levelMap16.wid] & 512 != 0; });
                                            } else {
                                                flag28 = true;
                                            }
                                        } else {
                                            flag28 = false;
                                        }
                                    } else {
                                        flag28 = false;
                                    }
                                } else {
                                    flag28 = false;
                                }
                            }
                            var flag30: Bool;
                            if (!flag28) {
                                var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                                var pickLimit6: Int;
                                pickLimit6 = cast(pickLimit, Int);
                                var wid11: Int;
                                wid11 = levelMap17.wid;
                                var cellIdx: Int;
                                cellIdx = cx + n55 * levelMap17.wid;
                                if (cellIdx >= levelMap17.fastSpots.length) {
                                    flag30 = false;
                                } else {
                                    var fastSpots4: Array<SpotFlags>;
                                    fastSpots4 = cast levelMap17.fastSpots;
                                    var fastSpot5: SpotFlags;
                                    fastSpot5 = levelMap17.fastSpots[cellIdx];
                                    if (fastSpot5 != null && (pickLimit6 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << pickLimit6 != 0) { flag30 = true; } else { flag30 = false; }
                                }
                            } else {
                                flag30 = true;
                            }
                            var flag31: Bool;
                            if (flag30) {
                                var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
                                var levelMap19: LevelMap;
                                var collisions4: Array<Int>;
                                var wid23: Int;
                                var n64: Int;
                                var collision4: Int;
                                var flag32: Bool;
                                if (cx2 >= 0 && cx2 < levelMap18.wid && n57 >= 0 && n57 < levelMap18.hei) {
                                    var flag33: Bool;
                                    if (cx2 >= 0 && cx2 < levelMap18.wid && n57 >= 0 && n57 < levelMap18.hei) {
                                        var wid12: Int;
                                        wid12 = levelMap18.wid;
                                        flag33 = levelMap18.collisions[cx2 + n57 * levelMap18.wid] & 1 != 0;
                                    } else {
                                        flag33 = true;
                                    }
                                    if (flag33) {
                                        var wid13: Int;
                                        wid13 = levelMap18.wid;
                                        if (levelMap18.collisions[cx2 + n57 * levelMap18.wid] & 4 == 0) {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap19 = null;
                                                } else {
                                                    levelMap19 = this._level.map;
                                                }
                                                if (cx2 >= 0 && cx2 < levelMap19.wid && n57 >= 0 && n57 < levelMap19.hei) {
                                                    collisions4 = cast levelMap19.collisions;
                                                    wid23 = levelMap19.wid;
                                                    n64 = cx2 + n57 * wid23;
                                                    collision4 = collisions4[n64];
                                                    if (collision4 & 8 != 0) {
                                                        if (levelMap19.hasColl(cx2, n57 + 1)) {
                                                            flag32 = ({ var probeY: Int = n57 - 1; cx2 >= 0 && cx2 < levelMap19.wid && probeY >= 0 && probeY < levelMap19.hei && levelMap19.collisions[cx2 + probeY * levelMap19.wid] & 512 != 0; });
                                                        } else {
                                                            flag32 = true;
                                                        }
                                                    } else {
                                                        flag32 = false;
                                                    }
                                                } else {
                                                    flag32 = false;
                                                }
                                            } else {
                                                flag32 = false;
                                            }
                                        } else {
                                            flag32 = true;
                                        }
                                    } else {
                                        flag32 = true;
                                    }
                                } else {
                                    if (pickFlag0) {
                                        if (this._level == null) {
                                            levelMap19 = null;
                                        } else {
                                            levelMap19 = this._level.map;
                                        }
                                        if (cx2 >= 0 && cx2 < levelMap19.wid && n57 >= 0 && n57 < levelMap19.hei) {
                                            collisions4 = cast levelMap19.collisions;
                                            wid23 = levelMap19.wid;
                                            n64 = cx2 + n57 * wid23;
                                            collision4 = collisions4[n64];
                                            if (collision4 & 8 != 0) {
                                                if (levelMap19.hasColl(cx2, n57 + 1)) {
                                                    flag32 = ({ var probeY: Int = n57 - 1; cx2 >= 0 && cx2 < levelMap19.wid && probeY >= 0 && probeY < levelMap19.hei && levelMap19.collisions[cx2 + probeY * levelMap19.wid] & 512 != 0; });
                                                } else {
                                                    flag32 = true;
                                                }
                                            } else {
                                                flag32 = false;
                                            }
                                        } else {
                                            flag32 = false;
                                        }
                                    } else {
                                        flag32 = false;
                                    }
                                }
                                var flag34: Bool;
                                if (!flag32) {
                                    var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                                    var pickLimit7: Int;
                                    pickLimit7 = cast(pickLimit, Int);
                                    var wid14: Int;
                                    wid14 = levelMap20.wid;
                                    var cellIdx: Int;
                                    cellIdx = cx2 + n57 * levelMap20.wid;
                                    if (cellIdx >= levelMap20.fastSpots.length) {
                                        flag34 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        fastSpots5 = cast levelMap20.fastSpots;
                                        var fastSpot6: SpotFlags;
                                        fastSpot6 = levelMap20.fastSpots[cellIdx];
                                        if (fastSpot6 != null && (pickLimit7 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << pickLimit7 != 0) { flag34 = true; } else { flag34 = false; }
                                    }
                                } else {
                                    flag34 = true;
                                }
                                flag31 = !flag34;
                            } else {
                                flag31 = true;
                            }
                            if (flag31) {
                                flag27 = false;
                            } else {
                                var diff: Int;
                                diff = n57 - n55;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var flag35: Bool;
                                flag35 = absDiff > absDx;
                                if (flag35) {
                                    n58 = n55;
                                    n59 = cx;
                                    n60 = n57;
                                    n61 = cx2;
                                }
                                if (n60 < n58) {
                                    var n70: Int;
                                    n70 = n58;
                                    n58 = n60;
                                    n60 = n70;
                                    var n71: Int;
                                    n71 = n59;
                                    n59 = n61;
                                    n61 = n71;
                                }
                                var diff2: Int;
                                diff2 = n60 - n58;
                                var diff3: Int;
                                diff3 = n61 - n59;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n76: Int;
                                n76 = Math.floor(diff2 / 2.0);
                                var n77: Int;
                                n77 = n59;
                                var n78: Int;
                                n78 = (n59 < n61 ? 1 : -1);
                                var flag36: Bool;
                                flag36 = true;
                                if (flag35) {
                                    var n79: Int;
                                    n79 = n60 + 1;
                                    for (i5 in n58...n79) {
                                        var levelMap21: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap22: LevelMap;
                                        var collisions5: Array<Int>;
                                        var wid24: Int;
                                        var n80: Int;
                                        var collision5: Int;
                                        var flag26: Bool;
                                        if (n77 >= 0 && n77 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) {
                                            var flag37: Bool;
                                            if (n77 >= 0 && n77 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) {
                                                var wid15: Int;
                                                wid15 = levelMap21.wid;
                                                flag37 = levelMap21.collisions[n77 + i5 * levelMap21.wid] & 1 != 0;
                                            } else {
                                                flag37 = true;
                                            }
                                            if (flag37) {
                                                var wid16: Int;
                                                wid16 = levelMap21.wid;
                                                if (levelMap21.collisions[n77 + i5 * levelMap21.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (this._level == null) {
                                                            levelMap22 = null;
                                                        } else {
                                                            levelMap22 = this._level.map;
                                                        }
                                                        if (n77 >= 0 && n77 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                                            collisions5 = cast levelMap22.collisions;
                                                            wid24 = levelMap22.wid;
                                                            n80 = n77 + i5 * wid24;
                                                            collision5 = collisions5[n80];
                                                            if (collision5 & 8 != 0) {
                                                                if (levelMap22.hasColl(n77, i5 + 1)) {
                                                                    flag26 = ({ var probeY: Int = i5 - 1; n77 >= 0 && n77 < levelMap22.wid && probeY >= 0 && probeY < levelMap22.hei && levelMap22.collisions[n77 + probeY * levelMap22.wid] & 512 != 0; });
                                                                } else {
                                                                    flag26 = true;
                                                                }
                                                            } else {
                                                                flag26 = false;
                                                            }
                                                        } else {
                                                            flag26 = false;
                                                        }
                                                    } else {
                                                        flag26 = false;
                                                    }
                                                } else {
                                                    flag26 = true;
                                                }
                                            } else {
                                                flag26 = true;
                                            }
                                        } else {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap22 = null;
                                                } else {
                                                    levelMap22 = this._level.map;
                                                }
                                                if (n77 >= 0 && n77 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                                    collisions5 = cast levelMap22.collisions;
                                                    wid24 = levelMap22.wid;
                                                    n80 = n77 + i5 * wid24;
                                                    collision5 = collisions5[n80];
                                                    if (collision5 & 8 != 0) {
                                                        if (levelMap22.hasColl(n77, i5 + 1)) {
                                                            flag26 = ({ var probeY: Int = i5 - 1; n77 >= 0 && n77 < levelMap22.wid && probeY >= 0 && probeY < levelMap22.hei && levelMap22.collisions[n77 + probeY * levelMap22.wid] & 512 != 0; });
                                                        } else {
                                                            flag26 = true;
                                                        }
                                                    } else {
                                                        flag26 = false;
                                                    }
                                                } else {
                                                    flag26 = false;
                                                }
                                            } else {
                                                flag26 = false;
                                            }
                                        }
                                        var flag25: Bool;
                                        if (!flag26) {
                                            var levelMap23: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit8: Int;
                                            pickLimit8 = cast(pickLimit, Int);
                                            var wid17: Int;
                                            wid17 = levelMap23.wid;
                                            var cellIdx: Int;
                                            cellIdx = n77 + i5 * levelMap23.wid;
                                            if (cellIdx >= levelMap23.fastSpots.length) {
                                                flag25 = false;
                                            } else {
                                                var fastSpots6: Array<SpotFlags>;
                                                fastSpots6 = cast levelMap23.fastSpots;
                                                var fastSpot7: SpotFlags;
                                                fastSpot7 = levelMap23.fastSpots[cellIdx];
                                                if (fastSpot7 != null && (pickLimit8 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << pickLimit8 != 0) { flag25 = true; } else { flag25 = false; }
                                            }
                                        } else {
                                            flag25 = true;
                                        }
                                        if (!flag25) {
                                            flag36 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n76 - absDiff3;
                                        n76 = diff;
                                        if (diff < 0) {
                                            n77 += n78;
                                            n76 += diff2;
                                        }
                                    }
                                } else {
                                    var n83: Int;
                                    n83 = n60 + 1;
                                    for (i6 in n58...n83) {
                                        var levelMap24: LevelMap = (this._level == null ? null : this._level.map);
                                        var levelMap25: LevelMap;
                                        var collisions6: Array<Int>;
                                        var wid25: Int;
                                        var n84: Int;
                                        var collision6: Int;
                                        var flag38: Bool;
                                        if (i6 >= 0 && i6 < levelMap24.wid && n77 >= 0 && n77 < levelMap24.hei) {
                                            var flag39: Bool;
                                            if (i6 >= 0 && i6 < levelMap24.wid && n77 >= 0 && n77 < levelMap24.hei) {
                                                var wid18: Int;
                                                wid18 = levelMap24.wid;
                                                flag39 = levelMap24.collisions[i6 + n77 * levelMap24.wid] & 1 != 0;
                                            } else {
                                                flag39 = true;
                                            }
                                            if (flag39) {
                                                var wid19: Int;
                                                wid19 = levelMap24.wid;
                                                if (levelMap24.collisions[i6 + n77 * levelMap24.wid] & 4 == 0) {
                                                    if (pickFlag0) {
                                                        if (this._level == null) {
                                                            levelMap25 = null;
                                                        } else {
                                                            levelMap25 = this._level.map;
                                                        }
                                                        if (i6 >= 0 && i6 < levelMap25.wid && n77 >= 0 && n77 < levelMap25.hei) {
                                                            collisions6 = cast levelMap25.collisions;
                                                            wid25 = levelMap25.wid;
                                                            n84 = i6 + n77 * wid25;
                                                            collision6 = collisions6[n84];
                                                            if (collision6 & 8 != 0) {
                                                                if (levelMap25.hasColl(i6, n77 + 1)) {
                                                                    flag38 = ({ var probeY: Int = n77 - 1; i6 >= 0 && i6 < levelMap25.wid && probeY >= 0 && probeY < levelMap25.hei && levelMap25.collisions[i6 + probeY * levelMap25.wid] & 512 != 0; });
                                                                } else {
                                                                    flag38 = true;
                                                                }
                                                            } else {
                                                                flag38 = false;
                                                            }
                                                        } else {
                                                            flag38 = false;
                                                        }
                                                    } else {
                                                        flag38 = false;
                                                    }
                                                } else {
                                                    flag38 = true;
                                                }
                                            } else {
                                                flag38 = true;
                                            }
                                        } else {
                                            if (pickFlag0) {
                                                if (this._level == null) {
                                                    levelMap25 = null;
                                                } else {
                                                    levelMap25 = this._level.map;
                                                }
                                                if (i6 >= 0 && i6 < levelMap25.wid && n77 >= 0 && n77 < levelMap25.hei) {
                                                    collisions6 = cast levelMap25.collisions;
                                                    wid25 = levelMap25.wid;
                                                    n84 = i6 + n77 * wid25;
                                                    collision6 = collisions6[n84];
                                                    if (collision6 & 8 != 0) {
                                                        if (levelMap25.hasColl(i6, n77 + 1)) {
                                                            flag38 = ({ var probeY: Int = n77 - 1; i6 >= 0 && i6 < levelMap25.wid && probeY >= 0 && probeY < levelMap25.hei && levelMap25.collisions[i6 + probeY * levelMap25.wid] & 512 != 0; });
                                                        } else {
                                                            flag38 = true;
                                                        }
                                                    } else {
                                                        flag38 = false;
                                                    }
                                                } else {
                                                    flag38 = false;
                                                }
                                            } else {
                                                flag38 = false;
                                            }
                                        }
                                        var flag40: Bool;
                                        if (!flag38) {
                                            var levelMap26: LevelMap = (this._level == null ? null : this._level.map);
                                            var pickLimit9: Int;
                                            pickLimit9 = cast(pickLimit, Int);
                                            var wid20: Int;
                                            wid20 = levelMap26.wid;
                                            var cellIdx: Int;
                                            cellIdx = i6 + n77 * levelMap26.wid;
                                            if (cellIdx >= levelMap26.fastSpots.length) {
                                                flag40 = false;
                                            } else {
                                                var fastSpots7: Array<SpotFlags>;
                                                fastSpots7 = cast levelMap26.fastSpots;
                                                var fastSpot8: SpotFlags;
                                                fastSpot8 = levelMap26.fastSpots[cellIdx];
                                                if (fastSpot8 != null && (pickLimit9 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << pickLimit9 != 0) { flag40 = true; } else { flag40 = false; }
                                            }
                                        } else {
                                            flag40 = true;
                                        }
                                        if (!flag40) {
                                            flag36 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n76 - absDiff3;
                                        n76 = diff;
                                        if (diff < 0) {
                                            n77 += n78;
                                            n76 += diff2;
                                        }
                                    }
                                }
                                flag27 = flag36;
                            }
                        } else {
                            var n87: Int;
                            n87 = cx;
                            var n88: Int;
                            n88 = n55;
                            var n89: Int;
                            n89 = cx2;
                            var n90: Int;
                            n90 = n57;
                            var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (pickFlag1 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                            if (isPositionEmptyWithoutOneWay2(cx, n55) && isPositionEmptyWithoutOneWay2(cx2, n57)) {
                                var diff: Int;
                                diff = n57 - n55;
                                var dx: Int;
                                dx = cx2 - cx;
                                var absDiff: Int;
                                absDiff = (diff < 0 ? -diff : diff);
                                var absDx: Int;
                                absDx = (dx < 0 ? -dx : dx);
                                var flag41: Bool;
                                flag41 = absDiff > absDx;
                                if (flag41) {
                                    n87 = n55;
                                    n88 = cx;
                                    n89 = n57;
                                    n90 = cx2;
                                }
                                if (n89 < n87) {
                                    var n95: Int;
                                    n95 = n87;
                                    n87 = n89;
                                    n89 = n95;
                                    var n96: Int;
                                    n96 = n88;
                                    n88 = n90;
                                    n90 = n96;
                                }
                                var diff2: Int;
                                diff2 = n89 - n87;
                                var diff3: Int;
                                diff3 = n90 - n88;
                                var absDiff3: Int;
                                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                                absDiff3 = Math.floor(absDiff2);
                                var n101: Int;
                                n101 = Math.floor(diff2 / 2.0);
                                var n102: Int;
                                n102 = n88;
                                var n103: Int;
                                n103 = (n88 < n90 ? 1 : -1);
                                var flag42: Bool;
                                flag42 = true;
                                if (flag41) {
                                    var n104: Int;
                                    n104 = n89 + 1;
                                    for (i7 in n87...n104) {
                                        var flag43: Bool;
                                        flag43 = isPositionEmptyWithoutOneWay2(n102, i7);
                                        if (!flag43) {
                                            flag42 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n101 - absDiff3;
                                        n101 = diff;
                                        if (diff < 0) {
                                            n102 += n103;
                                            n101 += diff2;
                                        }
                                    }
                                } else {
                                    var n106: Int;
                                    n106 = n89 + 1;
                                    for (i8 in n87...n106) {
                                        var flag44: Bool;
                                        flag44 = isPositionEmptyWithoutOneWay2(i8, n102);
                                        if (!flag44) {
                                            flag42 = false;
                                            break;
                                        }
                                        var diff: Int;
                                        diff = n101 - absDiff3;
                                        n101 = diff;
                                        if (diff < 0) {
                                            n102 += n103;
                                            n101 += diff2;
                                        }
                                    }
                                }
                                flag27 = flag42;
                            } else {
                                flag27 = false;
                            }
                        }
                    }
                    flag23 = !flag27;
                } else {
                    flag23 = true;
                }
                if (!flag23 && e._team == this._team && !e.cd.has("malaiseSpawnedMob")) {
                    this.protege = e;
                }
            }
        }
        if (!this.cd.hasSetS("shieldTick", 0.1, false)) {
            this.shieldingSomeone = false;
            var flag45: Bool;
            if (this.protege != null) {
                var protege4: en.Mob;
                protege4 = this.protege;
                var dist: Float;
                if (protege4 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (protege4 == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float;
                        dx = this.cx + this.xr - (protege4.cx + protege4.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (protege4.cy + protege4.yr - 0.020833333333333332 * protege4.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag45 = dist <= this.shieldInfos.radius;
            } else {
                flag45 = false;
            }
            if (flag45) {
                this.protege.setAffectS(28, cast(this.shieldInfos.props.duration, Float));
                var protege5: en.Mob;
                protege5 = this.protege;
                var protege6: en.Mob;
                protege6 = this.protege;
                this._level.fx.shielderLink((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (protege5.cx + protege5.xr) * 24.0, (protege6.cy + protege6.yr) * 24.0 - protege6.hei * 0.5, Math.random() * 10.0 * (Std.random(2) * 2 - 1), 3635440);
                super.setAffectS(120, cast(this.shieldInfos.props.duration, Float), this.shieldInfos.props.power2, null);
                this.shieldingSomeone = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Defender.__eclids;
    }
}
