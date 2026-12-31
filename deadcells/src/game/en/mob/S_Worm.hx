// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class S_Worm extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int): en.mob.S_Worm {
        var e: en.mob.S_Worm = new en.mob.S_Worm(lvl, x, y, kind, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [29468, 32068, 38538];

    @:s public var scaleDist: Float = 0.0;
    @:s public var oldDir: Int;
    public var volte: Float;
    public var teleportTo: tool.CPoint;
    public var idleAnim: String;
    public var atkLoadAnim: String;
    public var atkAnim: String;
    public var trailColor: Int;
    public var crawl: Float = 0.0;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, kind, dmgTier, lifeTier);
        this.oldDir = this.dir;
        this.volte = -1.0;
        this.radius = 18.0;
        this.hei = 30.0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this.idleAnim == null) {
            this.idleAnim = "worm";
        }
        if (this.atkAnim == null) {
            this.atkAnim = "wormAtk";
        }
        if (this.atkLoadAnim == null) {
            this.atkLoadAnim = "wormAtkLoad";
        }
        this.trailColor = 3238995;
        super.initSprite(Assets.gameElements, this.idleAnim, 0.5, cast 1, null, null, null, null);
        this.spr.get_anim().registerStateAnim(this.idleAnim, 0, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx2: Int;
        var arg0Cy: Int;
        var collision: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if (levelMap2.hasColl(arg0Cx, n)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    if (arg0Yr >= levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        return true;
                    }
                }
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                } else {
                    return false;
                }
                arg0Cx2 = this.cx;
                arg0Cy = this.cy;
                if (arg0Cx2 >= 0 && arg0Cx2 < levelMap4.wid && arg0Cy >= 0 && arg0Cy < levelMap4.hei) {
                    collision = levelMap4.collisions[arg0Cx2 + arg0Cy * levelMap4.wid];
                } else {
                    return false;
                }
                return collision & 512 != 0;
            }
        }
        return false;
    };
        atk.addFrontCircle(inf.radius, null, null);
        atk.dynOnChargeStart = () -> {
        var this2: en.mob.S_Worm = this;
        this2.dx *= 0.25;
        this.spr.get_anim().play(this.atkLoadAnim, null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = () -> {
        atk.playReleaseSfx(null, null);
        var anim: AnimManager = this.spr.get_anim();
        anim.play(this.atkAnim, null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 9.0;
        }
        this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.35, null, null);
        return;
    };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("jump");
        var jump: OldSkill = super.createOldSkill(inf1.id, null);
        jump.dynOnExecute = (this_) -> {
        this.spr.get_anim().play(this.atkLoadAnim, null, null);
        this.get_mvWalk().hJump(this.dir * (cast(inf1.props.distance, Float) + 1.0), 0.7 + Math.random() * 0.30000000000000004, 0.4, true);
        jump.playReleaseSfx(null, null);
        return;
    };
        jump.useSoundsFromMob(inf1);
        jump.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play(this.atkAnim, null, null).loop(null);
};
        jump.dynOnChargeComplete = function(): Void { this.spr.get_anim().stopWithStateAnims(); };
        jump.dynOnInterrupt = function(_arg): Void { this.spr.get_anim().stopWithStateAnims(); };
        jump.setTimers(inf1.charge, inf1.coolDown, null);
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("jumpAbove");
        var s: OldSkill = super.createOldSkill(inf2.id, null);
        s.dynOnExecute = (this_) -> {
        this.get_mvWalk().hJump(this.dir * (cast(inf2.props.distance, Float) + 1.0), 2.0, 0.4, false);
        this.disableRepellingForS(3.0, true);
        s.playReleaseSfx(null, null);
        return;
    };
        s.useSoundsFromMob(inf2);
        s.dynOnChargeStart = function(): Void {
    this.spr.get_anim().play(this.atkAnim, null, null).loop(null);
};
        s.dynOnChargeComplete = function(): Void { this.spr.get_anim().stopWithStateAnims(); };
        s.dynOnInterrupt = function(_arg): Void { this.spr.get_anim().stopWithStateAnims(); };
        s.setTimers(inf2.charge, inf2.coolDown, null);
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var s1: OldSkill = super.createOldSkill(inf3.id, function(_arg: Float) {
        var dir: Int;
        this._level.fx.dirtTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 0.5) * 24.0, 5222535);
        if (this.teleportTo.cx > this.cx) {
            dir = 1;
        } else {
            if (this.teleportTo.cx < this.cx) {
                dir = -1;
            } else {
                dir = this.dir;
            }
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_tp.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    });
        s1.setTimers(inf3.charge, inf3.coolDown, null);
        s1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 9711313); };
        s1.dynOnChargeStart = () -> {
        var value: Float;
        var value2: Float;
        var value3: Float;
        var value4: Float;
        var flag: Bool;
        var eCd: tool.Cooldown;
        var frames: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var this2: en.mob.S_Worm = this;
        this2.dx *= 0.25;
        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_tp_charge.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 29468) : Array<en.mob.S_Worm>)) {
            if (e != this) {
                if (e == null) {
                    value = 99999.0;
                } else {
                    if (e == null) {
                        value2 = 99999.0;
                    } else {
                        value3 = this.cx + this.xr - (e.cx + e.xr);
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                flag = value <= 5.0;
            } else {
                flag = false;
            }
            if (flag) {
                eCd = e.cd;
                var rtSaved = e.cd;
                frames = Math.ffloor(cast(inf3.props.stunTime, Float) * (0.8 + Math.random() * 0.3999999999999999) * rtSaved.baseFps * 1000.0) / 1000.0;
                get2 = eCd.fastCheck.get(-2097152000);
                if (get2 != null && frames < get2.frames && false) {
                    continue;
                }
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(-2097152000, frames);
                        eCd.fastCheck.set(-2097152000, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
        }
        return;
    };
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var flag: Bool;
        if (!(a.source != null && Std.is(a.source, en.Hero) || a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var random: Int = Std.random(100);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            flag = random < cast(this._infos.props.directHitStunChance, Float) * 100.0;
        } else {
            flag = false;
        }
        if (flag && a.dmgType == DamageType.Physical) {
            super.setAffectS(8, 0.2 + Math.random() * 0.3);
        }
    }

    public override function getMovePauseMul(): Float {
        return super.getMovePauseMul() + (this.aTarget != null ? 0.25 : 1.0);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() + (this.aTarget != null ? 2 : 1);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        super.enableRepelling();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.oldDir != this.dir) {
            this.volte = 0.0;
            this.oldDir = this.dir;
        }
        if (this.volte >= 0.0) {
            this.volte += 0.15 * super.get_tmod();
            var spr2: HSprite = this.spr;
            var scaleX: Float = this.dir * (1.0 - 0.45 * Math.sin(3.14 * this.volte));
            spr2.scaleX = scaleX;
            if (this.volte < 0.5) {
                var spr3: HSprite;
                spr3 = this.spr;
                spr3.scaleX *= -1.0;
            }
            if (this.volte >= 1.0) {
                this.volte = -1.0;
            }
        }
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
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
        if (flag && super.isWalking() && this.volte < 0.0) {
            var spr4: HSprite = this.spr;
            var scaleX2: Float = spr4.scaleX + 0.2 * Math.cos(this.scaleDist * 0.3);
            spr4.scaleX = scaleX2;
            var spr5: HSprite = this.spr;
            var sprScaleX: Float = this.spr.scaleX;
            spr5.scaleY = 1.0 / (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
            this.scaleDist += super.get_tmod();
        } else {
            this.scaleDist = 0.0;
        }
        var spr6: HSprite = this.spr;
        var rotation: Float = spr6.rotation;
        var value: Float = (this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab ? 0.0 : -this.dir * 1.6);
        var sprRotation: Float = this.spr.rotation;
        var value2: Float = value;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var sprRotation2: Float = sprRotation;
        while (sprRotation2 < -3.141592653589793) {
            sprRotation2 += 6.283185307179586;
        }
        while (sprRotation2 > 3.141592653589793) {
            sprRotation2 -= 6.283185307179586;
        }
        var value3: Float = value2 - sprRotation2;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        spr6.rotation = rotation + value3 * 0.4;
    }

    public override function behaviourAi(): Void {
        var rpOwner = this;
        var flag: Bool;
        if (super.get_pf() != null) {
            var flag2: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            flag = !flag2;
        } else {
            flag = true;
        }
        if (flag || super.hasSkillCharging()) return;
            if (this.aTarget == null) {
                super.behaviour_platformPatrol();
            } else {
                var flag3: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var flag4: Bool;
                if (flag3 && super.get_mvWalk().curJump == null && this.aTarget.get_pf() != null && super.get_pf() != this.aTarget.get_pf()) {
                    var aTarget3: Entity = this.aTarget;
                var value: Float;
                    var value2: Float;
                    if (aTarget3 == null) {
                        value2 = 99999.0;
                    } else {
                        if (aTarget3 == null) {
                            value = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                            var value4: Float = this.cy + this.yr - ctlHalf * this.hei;
                            var value5: Float = aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei;
                            var rpDy = value4 - value5;
                            value = value3 * value3 + rpDy * rpDy;
                        }
                        value2 = Math.sqrt(value);
                    }
                    flag4 = value2 <= 40.0;
                } else {
                    flag4 = false;
                }
                var flag5: Bool;
                if (flag4 && super.getOldSkill("teleport").isReady() && !this.cd.fastCheck.exists(-2097152000)) {
                    var cd2: tool.Cooldown = this.cd;
                    var rpFrames = 0.3 * this.cd.baseFps;
                    var flag6: Bool;
                    if (cd2.fastCheck.exists(-2092957696)) {
                        flag6 = true;
                    } else {
                        cd2._setF(-2092957696, rpFrames, false);
                        flag6 = false;
                    }
                    flag5 = !flag6;
                } else {
                    flag5 = false;
                }
                if (flag5 && !super.moveBlocked()) {
                    var pfCells: Array<Int> = ([] : Array<Int>);
                    var pf2: Platform = this.aTarget.get_pf();
                    var x: { function hasNext(): Bool; function next(): Int; };
                    x = new IntIterator(pf2.left, pf2.left + pf2.wid - 1 + 1);
                    while (x.hasNext()) {
                        var x2: Int = x.next();
                        pfCells.push(x2);
                    }
                    var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast pfCells : Array<Dynamic>));
                    for (i in 0...dh.elementsCount) {
                        if (!dh.all[i].out) {
                            var all: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i];
                        all.score += (cast(dh.all[i].item, Int) == rpOwner.aTarget.cx ? -10.0 : 0.0);
                        }
                    }
                    for (i2 in 0...dh.elementsCount) {
                        if (!dh.all[i2].out) {
                            var all2: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i2];
                            var item3: Dynamic = all2.item;
                            var item4: Int = cast(item3, Int);
                            var aTarget4: Entity = rpOwner.aTarget;
                            var n: Int = item4 - aTarget4.cx;
                            var all3: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i2];
                            all3.score += ((n < 0 ? -n : n) <= 5 ? -5.0 : 0.0);
                        }
                    }
                    for (i3 in 0...dh.elementsCount) {
                        if (!dh.all[i3].out) {
                            var all4: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i3];
                            var item5: Dynamic = all4.item;
                            var item6: Int = cast(item5, Int);
                            var flag7: Bool;
                            if (rpOwner.aTarget.cx < item6) {
                                var aTarget5: Entity = rpOwner.aTarget;
                                var dir = (aTarget5 == null ? rpOwner.dir : ((rpOwner.cx + rpOwner.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                                flag7 = dir == -1;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (!flag7) {
                                if (item6 < rpOwner.aTarget.cx) {
                                    var aTarget6: Entity = rpOwner.aTarget;
                                var dir6 = (aTarget6 == null ? rpOwner.dir : ((rpOwner.cx + rpOwner.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                                    flag8 = dir6 == 1;
                                } else {
                                    flag8 = false;
                                }
                            } else {
                                flag8 = true;
                            }
                            var all5: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i3];
                            all5.score += (flag8 ? 3.0 : 0.0);
                        }
                    }
                    for (i4 in 0...dh.elementsCount) {
                        if (!dh.all[i4].out) {
                            var all6: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i4];
                            var item7: Dynamic = all6.item;
                            var item8: Int = cast(item7, Int);
                            var aTarget7: Entity = rpOwner.aTarget;
                            var n2: Int = item8 - aTarget7.cx;
                            var all7: tool.DecisionHelper.DecisionElement<Dynamic> = dh.all[i4];
                            all7.score += -(n2 < 0 ? -n2 : n2);
                        }
                    }
                var x1: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
                    if (x1 != null) {
                        if (this.teleportTo == null) {
                            this.teleportTo = new tool.CPoint(0, 0);
                        }
                        var teleportTo: tool.CPoint = this.teleportTo;
                        var walkY2: Int = this.aTarget.get_pf().walkY;
                        teleportTo.cx = cast(x1, Int);
                        teleportTo.cy = walkY2;
                        super.getOldSkill("teleport").prepare(null);
                        return;
                    }
                }
                var flag9: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var flag10: Bool;
                if (flag9) {
                    var aTarget8: Entity = this.aTarget;
                    var dir2: Int = this.dir;
                    var dir7: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                    flag10 = dir2 == dir7;
                } else {
                    flag10 = false;
                }
                var flag11: Bool;
                if (flag10 && super.get_pf() == this.aTarget.get_pf() && !super.getOldSkill("cc").isReady() && super.getOldSkill("jumpAbove").isReady()) {
                    var pf3: Platform = super.get_pf();
                    var cx11: Int = this.cx;
                    var n3: Int = (this.dir == -1 ? cx11 - pf3.left : pf3.left + pf3.wid - 1 - cx11);
                    var rpDistance: Float = n3;
                    var value3 = cast(super.getOldSkillInfos("jumpAbove").props.distance, Float);
                    flag11 = rpDistance >= value3;
                } else {
                    flag11 = false;
                }
                if (flag11) {
                    super.getOldSkill("jumpAbove").prepare(null);
                } else {
                    var flag12: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    var flag13: Bool;
                    if (flag12) {
                        var aTarget9: Entity = this.aTarget;
                        var dir3: Int = this.dir;
                        var dir8: Int = (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1));
                        flag13 = dir3 == dir8;
                    } else {
                        flag13 = false;
                    }
                    var hasColl: Bool;
                    if (flag13) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var n4: Int = this.cx + this.dir;
                        var cy2: Int = this.cy;
                        hasColl = levelMap.hasColl(n4, cy2);
                    } else {
                        hasColl = false;
                    }
                    var flag14: Bool;
                    if (hasColl) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var n5: Int = this.cx + this.dir;
                        var n6: Int = this.cy - 1;
                        flag14 = !(levelMap2.hasColl(n5, n6));
                    } else {
                        flag14 = false;
                    }
                    if (flag14 && !this.cd._hasSetF(-2076180480, this.cd.baseFps, false)) {
                        super.bump(this.dir * 0.3, -0.5, null);
                    } else {
                        var flag15: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                        var flag16: Bool;
                        if (flag15) {
                            var aTarget10: Entity = this.aTarget;
                            var dir4: Int = this.dir;
                            var dir9: Int = (aTarget10 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget10.cx + aTarget10.xr) * 24.0 ? -1 : 1));
                            flag16 = dir4 == dir9;
                        } else {
                            flag16 = false;
                        }
                        var flag17: Bool;
                        if (flag16) {
                            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                            var n7: Int = this.cx + this.dir;
                            var n8: Int = this.cy + 1;
                            flag17 = !(levelMap3.hasColl(n7, n8));
                        } else {
                            flag17 = false;
                        }
                        var hasColl2: Bool;
                        if (flag17) {
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            var n9: Int = this.cx + this.dir;
                            var n10: Int = this.cy + 2;
                            hasColl2 = levelMap4.hasColl(n9, n10);
                        } else {
                            hasColl2 = false;
                        }
                        if (hasColl2 && !this.cd._hasSetF(-2076180480, this.cd.baseFps, false)) {
                            super.bump(this.dir * 0.3, -0.2, null);
                        } else {
                            var aTarget11: Entity = this.aTarget;
                            var dir5: Int = this.dir;
                            var dir10: Int = (aTarget11 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget11.cx + aTarget11.xr) * 24.0 ? -1 : 1));
                            var flag18: Bool;
                            if (dir5 == dir10) {
                                var aTarget2: Entity = this.aTarget;
                                var value6: Float;
                                if (aTarget2 == null) {
                                    value6 = 99999.0;
                                } else {
                                    var value7: Float;
                                    if (aTarget2 == null) {
                                        value7 = 99999.0;
                                    } else {
                                        var ctlHalf = 0.020833333333333332;
                                        var value8: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                                        var value9: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget2.cy + aTarget2.yr - ctlHalf * aTarget2.hei);
                                        value7 = value8 * value8 + value9 * value9;
                                    }
                                    value6 = Math.sqrt(value7);
                                }
                                flag18 = value6 >= cast(super.getOldSkillInfos("jump").props.distance, Float);
                            } else {
                                flag18 = false;
                            }
                            var flag19: Bool;
                            if (flag18 && super.getOldSkill("jump").isReady() && super.get_pf() != null) {
                                var pf4: Platform = super.get_pf();
                                var cx14: Int = this.cx;
                                var n11: Int = (this.dir == -1 ? cx14 - pf4.left : pf4.left + pf4.wid - 1 - cx14);
                                flag19 = n11 > 3;
                            } else {
                                flag19 = false;
                            }
                            if (flag19) {
                                super.getOldSkill("jump").prepare(null);
                            } else {
                                var aTarget12: Entity = this.aTarget;
                                var value10: Float;
                                if (aTarget12 == null) {
                                    value10 = 99999.0;
                                } else {
                                    var value11: Float;
                                    if (aTarget12 == null) {
                                        value11 = 99999.0;
                                    } else {
                                        var ctlHalf = 0.020833333333333332;
                                        var value12: Float = this.cx + this.xr - (aTarget12.cx + aTarget12.xr);
                                        var value13: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget12.cy + aTarget12.yr - ctlHalf * aTarget12.hei);
                                        value11 = value12 * value12 + value13 * value13;
                                    }
                                    value10 = Math.sqrt(value11);
                                }
                                if (value10 > 2.0) {
                var rpGoal = this.aTarget.cx;
                                    if (this.cx < rpGoal) {
                                        var cx15: Int = this.cx;
                                        var pf5: Platform = super.get_pf();
                                        if (cx15 < pf5.left + pf5.wid - 1) {
                                            var move2: tool.AutoMove = this.move;
                                            var pf6: Platform = super.get_pf();
                                            var n12: Int = pf6.left + pf6.wid - 1;
                                            var aTargetCx: Int = this.aTarget.cx;
                                            move2.goto((n12 < aTargetCx ? n12 : aTargetCx), super.get_pf().walkY);
                                        }
                                    } else {
                    var rpHere = this.cx;
                                        if (super.get_pf().left < rpHere) {
                                            var move3: tool.AutoMove = this.move;
                                            var left: Int = super.get_pf().left;
                                            var aTargetCx2: Int = this.aTarget.cx;
                                            move3.goto((aTargetCx2 < left ? left : aTargetCx2), super.get_pf().walkY);
                                        }
                                    }
                                } else {
                                    this.move.stop();
                                }
                            }
                        }
                    }
                }
            }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_Worm.__eclids;
    }
}
