// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.MLib;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class Enforcer extends en.Mob {
    public static var __eclids: Array<Int> = [25112, 32068, 38538];

    @:s public var shielded: Bool = true;
    @:s public var shieldHealth: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Enforcer", dmgTier, lifeTier);
        this.hei = 43.2;
        this.radius = 24.0;
        var maxLife: Int = this.maxLife;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        this.shieldHealth = maxLife * cast(this._infos.props.prct, Float);
        super.setAffectS(96, 99999.0, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Enforcer {
        var e: en.mob.Enforcer = new en.mob.Enforcer(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/Enforcer.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.Enforcer0_n));
        this.spr.get_anim().registerStateAnim("stunSHIELD", 110, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fallSHIELD", 104, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var list: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n: Int;
        var n2: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("landSHIELD", 103, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var list: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n: Int;
        var n2: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag && this.cd.has("land")) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walkSHIELD", 101, null, function(): Bool {
        if (this.isWalking()) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idleSHIELD", 100, null, () -> this.shielded);
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 4, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var list: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n: Int;
        var n2: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !flag2;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 3, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var list: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n: Int;
        var n2: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("run", 2, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        {
            var anim: AnimManager = this.spr.get_anim();
            var value = ["landSHIELD"];
            var list: Array<String> = ["idleSHIELD", "walkSHIELD"];
            for (item in value) {
                for (item2 in list) {
                    anim.registerTransition(item, item2, "riseSHIELD", 1.0, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("stunSHIELD", "idleSHIELD", "stunIdleSHIELD", null, null, null);
        {
            var anim2: AnimManager = this.spr.get_anim();
            var value2 = ["land"];
            var list2: Array<String> = ["idle", "walk"];
            for (item3 in value2) {
                for (item4 in list2) {
                    anim2.registerTransition(item3, item4, "rise", 1.0, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        {
            var anim3: AnimManager = this.spr.get_anim();
            var value3 = ["idleSHIELD", "walkSHIELD"];
            var list3: Array<String> = ["loadAtkASHIELD"];
            for (item5 in value3) {
                for (item6 in list3) {
                    anim3.registerTransition(item5, item6, "idleLoadAtkASHIELD", 1.0, false, null);
                }
            }
        }
        {
            var anim4: AnimManager = this.spr.get_anim();
            var value4 = ["idleSHIELD", "walkSHIELD"];
            var list4: Array<String> = ["loadAtkB"];
            for (item7 in value4) {
                for (item8 in list4) {
                    anim4.registerTransition(item7, item8, "idleLoadAtkB", 1.0, false, null);
                }
            }
        }
        {
            var anim5: AnimManager = this.spr.get_anim();
            var value5 = ["idle", "run"];
            var list5: Array<String> = ["loadAtkC1"];
            var spd: Null<Float> = cast 2;
            if (spd == null) {
                spd = 1.0;
            }
            for (item9 in value5) {
                for (item10 in list5) {
                    anim5.registerTransition(item9, item10, "idleLoadAtkC1", spd, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("atkC1", "loadAtkC2", "atkC1LoadAtkC2", null, null, null);
        this.spr.get_anim().registerTransition("atkB", "idle", "atkBIdle", null, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var fxs: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        fxs.set("shieldedSlash", "fxEnforcerAtkA/fxEnforcerAtkA");
        fxs.set("shieldlessSlash1", "fxEnforcerAtkC1/fxEnforcerAtkC1");
        fxs.set("shieldlessSlash2", "fxEnforcerAtkC2/fxEnforcerAtkC2");
        var initAtk: ((String, Bool, Bool, String) -> ((Entity) -> Void)) = (skillName, bump2, needShield2, followUp) -> {
        var inf: Rows.MobSkillRow = this.getOldSkillInfos(skillName);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded == needShield2;
        atk.dynOnChargeStart = () -> {
        var group: Int;
        var value: Float;
        if (!needShield2 && this.aTarget != null && !this.moveBlocked()) {
            var aTarget: Entity = this.aTarget;
            if (aTarget == null) {
                group = this.dir;
            } else {
                var rpPosX = (this.cx + this.xr) * 24.0;
                group = ((aTarget.cx + aTarget.xr) * 24.0 < rpPosX ? -1 : 1);
            }
            var dir: Int = (group >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
        };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        atk.playReleaseSfx(null, null);
        this._level.fx.landDirt((this.cx + this.xr) * 24.0 + this.dir * inf.radius * 24.0, (this.cy + this.yr) * 24.0);
        this._level.viewport.shakeS(0.0, 0.4, 0.6);
        return;
        };
        atk.dynOnChargeComplete = () -> {
        var p: HParticle = this._level.fx.playEnmAnimTop(fxs.get(skillName), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.2, atk.getCastSpeed(), null);
        if (!this.shielded) {
            var rtRgbMix: Float = 1.0;
            var red: Float = (((16777215 : UInt) >>> 16) : UInt);
            var mixedRed: Float = red + ((((14756869 : UInt) >>> 16) : UInt) - red) * rtRgbMix;
            p.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
            var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var mixedGreen: Float = green + ((((14756869 : UInt) >>> 8 & 255) : UInt) - green) * rtRgbMix;
            p.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = (((16777215 : UInt) & 255) : UInt);
            var mixedBlue: Float = blue + ((((14756869 : UInt) & 255) : UInt) - blue) * rtRgbMix;
            p.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
        }
        if (followUp != null) {
            var oldSkill: OldSkill = this.getOldSkill(followUp);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + followUp;
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
        }
        return;
        };
        var dynOnTouchEntity: ((Entity) -> Void) = function(skillName: Entity): Void {
                    var flag: Bool;
            var tr0_var361_2: Bool;
            var tr0_rtFlag0:Bool = false;
            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var hasColl: Bool;
            if (Std.is(skillName, en.inter.Door) || Std.is(skillName, en.active.EtheralDoorSocle)) {
                var levelMap: level.LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var tr0_eCx: Int = skillName.cx;
                var tr0_eCy: Int = skillName.cy;
                hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                tr0_var361_2 = this.sightCheckCase(skillName.cx - 1, skillName.cy, (null : Null<Int>)) || this.sightCheckCase(skillName.cx + 1, skillName.cy, (null : Null<Int>));
            } else {
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var skillNameCx: Int = Std.int((skillName.cx + skillName.xr) * 24.0 / 24.0);
                var skillNameCenterCy: Int = Std.int(((skillName.cy + skillName.yr) * 24.0 - skillName.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = cx;
                    var tr0_var29: Int = centerCy;
                    var tr0_var30: Int = skillNameCx;
                    var tr0_var31: Int = skillNameCenterCy;
                    var levelMap: level.LevelMap;
                    if (tr0_rtOwner0._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = tr0_rtOwner0._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            var levelMap: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = tr0_rtOwner0._level.map;
                            }
                            if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                    if (levelMap.hasColl(cx, centerCy + 1)) {
                                        var tr0_rtIndex = centerCy - 1;
                                        tr0_var37 = cx >= 0 && cx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                        var levelMap: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = tr0_rtOwner0._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var cellIdx: Int = cx + centerCy * levelMap.wid;
                        if (cellIdx >= levelMap.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                            if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        var levelMap: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = tr0_rtOwner0._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(skillNameCx >= 0 && skillNameCx < levelMap.wid && skillNameCenterCy >= 0 && skillNameCenterCy < levelMap.hei) || levelMap.hasColl(skillNameCx, skillNameCenterCy) && levelMap.collisions[skillNameCx + skillNameCenterCy * levelMap.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                if (skillNameCx >= 0 && skillNameCx < levelMap.wid && skillNameCenterCy >= 0 && skillNameCenterCy < levelMap.hei) {
                                    if (levelMap.collisions[skillNameCx + skillNameCenterCy * levelMap.wid] & 8 != 0) {
                                        if (levelMap.hasColl(skillNameCx, skillNameCenterCy + 1)) {
                                            var tr0_rtIndex = skillNameCenterCy - 1;
                                            tr0_var44 = skillNameCx >= 0 && skillNameCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[skillNameCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                            var levelMap: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = tr0_rtOwner0._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = skillNameCx + skillNameCenterCy * levelMap.wid;
                            if (cellIdx >= levelMap.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                        var diff: Int = skillNameCenterCy - centerCy;
                        var diff2: Int = skillNameCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var350: Bool = absDiff > absDiff2;
                        if (tr0_var350) {
                            tr0_var127 = centerCy;
                            tr0_var29 = cx;
                            tr0_var30 = skillNameCenterCy;
                            tr0_var31 = skillNameCx;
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
                        var tr0_var354: Int;
                        var diff4: Int = tr0_var31 - tr0_var29;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        var absDiff4: Int = Math.floor(absDiff3);
                        var tr0_var360: Int = Math.floor(diff3 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (i in tr0_var127...(tr0_var30 + 1)) {
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                            if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                    var tr0_rtIndex = i - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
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
                                var levelMap: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                            if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                    if (cellIdx >= levelMap.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                        if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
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
                    var tr0_var600: Int = skillNameCx;
                    var tr0_var601: Int = skillNameCenterCy;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(cx, centerCy) && tr0_var61(skillNameCx, skillNameCenterCy))) {
                        tr0_var361_2 = false;
                    } else {
                        var diff: Int = skillNameCenterCy - centerCy;
                        var diff2: Int = skillNameCx - cx;
                        var absDiff: Int = (diff < 0 ? -diff : diff);
                        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                        var tr0_var611: Bool = absDiff > absDiff2;
                        if (tr0_var611) {
                            tr0_var598 = centerCy;
                            tr0_var599 = cx;
                            tr0_var600 = skillNameCenterCy;
                            tr0_var601 = skillNameCx;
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
                        var tr0_var615: Int;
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
            if (!tr0_var361_2) {
                return;
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, skillName);
            if (a.isSuccess() && bump2) {
                skillName.bump(this.dir * cast(inf.props.bump, Float), 0.2, null);
            }
        };
        atk.dynOnTouchEntity = dynOnTouchEntity;
        return dynOnTouchEntity;
    };
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shieldBash");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded;
        atk.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
                var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
                }
                atk.playReleaseSfx(null, null);
                this.delayer.addS(null, function() {
                var anim: AnimManager = this.spr.get_anim();
                var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
                if (group == inf.execAnim) {
                    this.spr.get_anim().play("atkBIdle", null, null);
                }
            }, inf.lockAiAfter);
        };
        atk.dynOnChargeComplete = () -> {
        var flag2: Bool;
        var levelMap: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var wid2: Int;
        var enforcer: en.mob.Enforcer;
        var e1Cx2: Int;
        var n7: Int;
        var e1Cy2: Int;
        var sightCheckCase: Bool;
        var enforcer2: en.mob.Enforcer;
        var e1Cx3: Int;
        var n8: Int;
        var e1Cy3: Int;
        var flag7: Bool;
        var enforcer3: en.mob.Enforcer;
        var cx3: Int;
        var cx2: Float;
        var enforcer4: en.mob.Enforcer;
        var xr2: Float;
        var n9: Int;
        var enforcer5: en.mob.Enforcer;
        var cy2: Int;
        var cy3: Float;
        var enforcer6: en.mob.Enforcer;
        var yr2: Float;
        var value7: Float;
        var enforcer7: en.mob.Enforcer;
        var hei: Float;
        var n10: Int;
        var e1Cx4: Float;
        var e1Xr: Float;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr: Float;
        var value8: Float;
        var e1Hei: Float;
        var n11: Int;
        var n12: Int;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var levelMap4: LevelMap;
        var wid3: Int;
        var flag8: Bool;
        var wid5: Int;
        var levelMap2: LevelMap;
        var flag9: Bool;
        var levelMap5: LevelMap;
        var n13: Int;
        var wid6: Int;
        var n14: Int;
        var value3: Bool;
        var spotFlags: SpotFlags;
        var n15: Int;
        var levelMap6: LevelMap;
        var wid7: Int;
        var flag10: Bool;
        var wid8: Int;
        var levelMap7: LevelMap;
        var flag3: Bool;
        var levelMap8: LevelMap;
        var n16: Int;
        var wid9: Int;
        var n17: Int;
        var flag4: Bool;
        var spotFlags2: SpotFlags;
        var n18: Int;
        var flag11: Bool;
        var n19: Int;
        var n: Int;
        var n20: Int;
        var n21: Int;
        var flag12: Bool;
        var n22: Int;
        var n23: Int;
        var n24: Int;
        var n25: Int;
        var n26: Int;
        var n27: Int;
        var n28: Int;
        var n29: Int;
        var flag13: Bool;
        var n30: Int;
        var levelMap9: LevelMap;
        var wid4: Int;
        var flag14: Bool;
        var wid10: Int;
        var levelMap10: LevelMap;
        var flag15: Bool;
        var levelMap11: LevelMap;
        var n31: Int;
        var wid11: Int;
        var n32: Int;
        var flag16: Bool;
        var spotFlags3: SpotFlags;
        var n33: Int;
        var n34: Int;
        var n35: Int;
        var levelMap12: LevelMap;
        var wid12: Int;
        var flag17: Bool;
        var wid13: Int;
        var levelMap13: LevelMap;
        var flag5: Bool;
        var levelMap3: LevelMap;
        var n36: Int;
        var wid14: Int;
        var n5: Int;
        var flag6: Bool;
        var spotFlags4: SpotFlags;
        var n6: Int;
        var n37: Int;
        var n38: Int;
        var n39: Int;
        var n40: Int;
        var n41: Int;
        var fn: ((Int, Int) -> Bool);
        var n42: Int;
        var n43: Int;
        var n44: Int;
        var n45: Int;
        var flag18: Bool;
        var n46: Int;
        var n47: Int;
        var n48: Int;
        var n49: Int;
        var n50: Int;
        var n51: Int;
        var n52: Int;
        var n53: Int;
        var flag19: Bool;
        var n54: Int;
        var n55: Int;
        var n56: Int;
        var n57: Int;
        var mobSkill: Rows.MobSkillRow;
        var props2: Rows.MobSkillRowProps;
        var mobSkill2: Rows.MobSkillRow;
        var props3: Rows.MobSkillRowProps;
        tool.OnionSkin.fromEntity(this, null, 15902208, 0.4);
        var res: HitResult = HitResult.Miss;
        var radius: Float = inf.radius;
        var x: Int = this.cx + (Std.int(radius) - 2) * this.dir;
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var tr1_var361_2: Bool;
            if (atk.getTouchingAreaFor(e) != null) {
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var hasColl: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: level.LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr1_eCx: Int = e.cx;
                    var tr1_eCy: Int = e.cy;
                    hasColl = levelMap.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr1_var361_2 = this.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || this.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = cx;
                        var tr1_var29: Int = centerCy;
                        var tr1_var30: Int = eCx;
                        var tr1_var31: Int = eCenterCy;
                        var levelMap: level.LevelMap;
                        if (tr1_rtOwner0._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = tr1_rtOwner0._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var levelMap: level.LevelMap;
                                if (tr1_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr1_rtOwner0._level.map;
                                }
                                if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                    if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                        if (levelMap.hasColl(cx, centerCy + 1)) {
                                            var tr1_rtIndex = centerCy - 1;
                                            tr1_var37 = cx >= 0 && cx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
                                        } else {
                                            tr1_var37 = true;
                                        }
                                    } else {
                                        tr1_var37 = false;
                                    }
                                } else {
                                    tr1_var37 = false;
                                }
                            } else {
                                tr1_var37 = false;
                            }
                        } else {
                            tr1_var37 = true;
                        }
                        var tr1_var40: Bool;
                        if (!tr1_var37) {
                            var levelMap: level.LevelMap;
                            if (tr1_rtOwner0._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = tr1_rtOwner0._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var cellIdx: Int = cx + centerCy * levelMap.wid;
                            if (cellIdx >= levelMap.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                if (fastSpot != null && (tr1_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var levelMap: level.LevelMap;
                            if (tr1_rtOwner0._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = tr1_rtOwner0._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) || levelMap.hasColl(eCx, eCenterCy) && levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr1_rtOwner0._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap.wid && eCenterCy >= 0 && eCenterCy < levelMap.hei) {
                                        if (levelMap.collisions[eCx + eCenterCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(eCx, eCenterCy + 1)) {
                                                var tr1_rtIndex = eCenterCy - 1;
                                                tr1_var44 = eCx >= 0 && eCx < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[eCx + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
                                            } else {
                                                tr1_var44 = true;
                                            }
                                        } else {
                                            tr1_var44 = false;
                                        }
                                    } else {
                                        tr1_var44 = false;
                                    }
                                } else {
                                    tr1_var44 = false;
                                }
                            } else {
                                tr1_var44 = true;
                            }
                            var tr1_var45: Bool;
                            if (!tr1_var44) {
                                var levelMap: level.LevelMap;
                                if (tr1_rtOwner0._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = tr1_rtOwner0._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var cellIdx: Int = eCx + eCenterCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr1_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
                                }
                            } else {
                                tr1_var45 = true;
                            }
                            tr1_var341 = !tr1_var45;
                        } else {
                            tr1_var341 = true;
                        }
                        if (tr1_var341) {
                            tr1_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - centerCy;
                            var diff2: Int = eCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr1_var350: Bool = absDiff > absDiff2;
                            if (tr1_var350) {
                                tr1_var127 = centerCy;
                                tr1_var29 = cx;
                                tr1_var30 = eCenterCy;
                                tr1_var31 = eCx;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var diff3: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var diff4: Int = tr1_var31 - tr1_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr1_var360: Int = Math.floor(diff3 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (i in tr1_var127...(tr1_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr1_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr1_var49 + i * levelMap.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                if (levelMap.collisions[tr1_var49 + i * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(tr1_var49, i + 1)) {
                                                        var tr1_rtIndex = i - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[tr1_var49 + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var58 = true;
                                                    }
                                                } else {
                                                    tr1_var58 = false;
                                                }
                                            } else {
                                                tr1_var58 = false;
                                            }
                                        } else {
                                            tr1_var58 = false;
                                        }
                                    } else {
                                        tr1_var58 = true;
                                    }
                                    var tr1_var60: Bool;
                                    if (!tr1_var58) {
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var cellIdx: Int = tr1_var49 + i * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr1_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var360 - absDiff4;
                                    tr1_var360 = diff;
                                    if (diff < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr1_var127...(tr1_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei ? levelMap.collisions[i + tr1_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr1_var49 * levelMap.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr1_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap.wid && tr1_var49 >= 0 && tr1_var49 < levelMap.hei) {
                                                if (levelMap.collisions[i + tr1_var49 * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(i, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = i >= 0 && i < levelMap.wid && tr1_rtIndex >= 0 && tr1_rtIndex < levelMap.hei && levelMap.collisions[i + (tr1_rtIndex) * levelMap.wid] & 512 != 0;
                                                    } else {
                                                        tr1_var571 = true;
                                                    }
                                                } else {
                                                    tr1_var571 = false;
                                                }
                                            } else {
                                                tr1_var571 = false;
                                            }
                                        } else {
                                            tr1_var571 = false;
                                        }
                                    } else {
                                        tr1_var571 = true;
                                    }
                                    var tr1_var581: Bool;
                                    if (!tr1_var571) {
                                        var levelMap: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var cellIdx: Int = i + tr1_var49 * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr1_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var360 - absDiff4;
                                    tr1_var360 = diff;
                                    if (diff < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += diff3;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = cx;
                        var tr1_var599: Int = centerCy;
                        var tr1_var600: Int = eCx;
                        var tr1_var601: Int = eCenterCy;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(cx, centerCy) && tr1_var61(eCx, eCenterCy))) {
                            tr1_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - centerCy;
                            var diff2: Int = eCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr1_var611: Bool = absDiff > absDiff2;
                            if (tr1_var611) {
                                tr1_var598 = centerCy;
                                tr1_var599 = cx;
                                tr1_var600 = eCenterCy;
                                tr1_var601 = eCx;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var diff3: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var diff4: Int = tr1_var601 - tr1_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr1_var623: Int = Math.floor(diff3 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (i in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, i)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var623 - absDiff4;
                                    tr1_var623 = diff;
                                    if (diff < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(i, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr1_var623 - absDiff4;
                                    tr1_var623 = diff;
                                    if (diff < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += diff3;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var626;
                        }
                    }
                }
            } else {
                tr1_var361_2 = false;
            }
            if (tr1_var361_2) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
                    if (a.isSuccess()) {
                        e.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
                        e.setAffectS(8, cast(inf.props.stunTime, Float));
                    }
                    if (Std.is(e, en.Hero)) {
                    res = a.hitResult;
                    if (res != HitResult.Miss) {
                        x = e.cx - this.dir * 2;
                    }
                }
            }
        }
        if (this.get_pf() != null) {
            var fn2: ((Int, Int) -> Int) = (this.dir == -1 ? MLib.max : MLib.min);
            var pf: Platform = this.get_pf();
            x = fn2(this.dir == -1 ? pf.left : pf.left + pf.wid - 1, x);
        }
        this.setPosCase(x, this.cy, null, null);
        if (res != HitResult.Block) {
            var dx: Float = this.dir * 0.4;

            if (this.life > 0 && !this.destroyed) {
                var signDx: Int = (dx > 0.0 ? 1 : -1);
                var value10: Float = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                var absDiff: Float;
                if (this.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    var left: Int;
                    if (signDx == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf2: Platform = this.get_pf();
                        left = pf2.left + pf2.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value10 < absDiff) {
                    this.bump(dx, 0.0, true);
                }
            }
        }
        this._level.fx.dash(this, this.dir, 7628951, -50);
        return;
    };
        initAtk("shieldedSlash", false, true, null);
        initAtk("shieldlessSlash1", false, false, "shieldlessSlash2");
        initAtk("shieldlessSlash2", true, false, null);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (!this.cd.hasSetS("blockedFx", 0.2, false)) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
            if (this.shielded && this.affects[28].length <= 0 && (this.shieldHealth -= a.finalMissedDmg) <= 0.0) {
                this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_enforcer_shield_break, this, null, null, null);
                var value: Null<Float>;
                value = 0.1;
                if (value == null) {
                    value = 0.35;
                }
                this._level.fx.customMask(2142719, cast(value, Float), 0.04, 0.1, 0.15000000000000002, null);
                this._level.fx.wood((this.cx + this.xr) * 24.0 + 20.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, 25, this.dir);
                if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                    a.source.bump(-a.source.dir * 0.1, -0.3, null);
                }
                this.shielded = false;
                super.interruptSkills();
                super.removeAllAffects(96);
                super.lockAiS(0.5);
                var play: AnimManager;
                play = this.spr.get_anim().play("hit", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 0.3;
                }
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3.unset("blocking");
                var dx: Float;
                dx = -this.dir * 0.5;
                if (this.life > 0 && !this.destroyed) {
                    var signDx: Int;
                    signDx = (dx > 0.0 ? 1 : -1);
                    var value3: Float;
                    value3 = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float;
                        cellX = this.cx + this.xr;
                        var left: Int;
                        if (signDx == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = super.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = cellX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value3 < absDiff) {
                        super.bump(dx, 0.0, true);
                    }
                }
                super.setGlowColor(16347714, 14756869, null, null);
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function contactAttack(e: Entity): Void {
        if (this.shielded && super.isFacing(e)) {
            this.ccRepel(e);
        } else {
            super.contactAttack(e);
        }
    }

    public function ccRepel(e: Entity): Void {
        e.removeAllAffects(3);
        e.cancelVelocities();
        e.bump(-e.dir * 0.3, 0.0, null);
    }

    public override function getMoveSpeedMul(): Float {
        var moveSpeedMul: Float = super.getMoveSpeedMul();
        var maxSpeed: Null<Float>;
        if (!this.shielded) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            maxSpeed = this._infos.props.maxSpeed;
        } else {
            maxSpeed = cast 1;
        }
        return moveSpeedMul * cast(maxSpeed, Float);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.affects[23].length > 0) {
            return;
        }
        if (!this.shielded && !this.cd.hasSetF("smokeFx", 0.2 * this.cd.baseFps, false)) {
            this._level.fx.simpleSmoke(super.get_headX(), super.get_headY(), 1447446);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.shielded) {
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var belowCy: Int;
                    belowCy = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        } else {
            flag = false;
        }
        var flag2: Bool;
        if ((flag && !super.isUnconscious() && !super.moveBlocked() && (this.isHeroDirectAttacking() || this.isArrowIncoming() || this.isBarrelIncoming())) && !this.cd.hasSetS("blockedRecently", 2.0, false)) {
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = 0.6 * this.cd.baseFps;
            var flag3: Bool;
            if (cd3.has("blocking")) {
                flag3 = true;
            } else {
                cd3.setF("blocking", frames, false);
                flag3 = false;
            }
            flag2 = !flag3;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.stopEverything();
            super.lockAiS(1.0);
            var play: AnimManager = this.spr.get_anim().play("hitSHIELD", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = 0.0;
            }
            this.spr.setFrame(3);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "blocking") {
            this.spr.get_anim().stopWithStateAnims();
        }
    }

    public function isHeroDirectAttacking(): Bool {
        var flag: Bool;
        if (this.aTarget != null) {
            var aTarget3: Entity = this.aTarget;
            flag = !(aTarget3.life > 0 && !aTarget3.destroyed);
        } else {
            flag = true;
        }
        if (!flag && Std.is(this.aTarget, en.Hero)) {
            var hero: en.Hero = (cast this.aTarget : en.Hero);
            if (!hero.isChargingSkill()) {
                return false;
            }
            for (weapon in hero.weaponsManager.mainWeapons) {
                if (weapon != null && weapon.isCharging() && weapon.itemInf.group == 6) {
                    return false;
                }
            }
            var aTarget4: Entity = this.aTarget;
            var dir: Int = this.dir;
            var dir3: Int = (aTarget4 == null ? this.dir : ((aTarget4.cx + aTarget4.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var inRange: Bool;
            if (dir == dir3) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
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
                        centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                inRange = dist <= cast(this._infos.props.near, Float);
            } else {
                inRange = false;
            }
            var absDy: Float;
            if (inRange) {
                var dy: Float;
                dy = this.cy - this.aTarget.cy;
                absDy = (dy < 0.0 ? -dy : dy);
            } else {
                return false;
            }
            return absDy <= 2.0;
        }
        return false;
    }

    public function isArrowIncoming(): Bool {
        for (b in (cast this._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
            var dir: Int;
            dir = this.dir;
            var dir3: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var inRange: Bool;
            if (dir == dir3) {
                var dx: Float;
                dx = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                inRange = (dx < 0.0 ? -dx : dx) <= cast(this._infos.props.near, Float);
            } else {
                inRange = false;
            }
            var inRange2: Bool;
            if (inRange) {
                var dy: Float;
                dy = b.cy + b.yr - (this.cy + this.yr);
                inRange2 = (dy < 0.0 ? -dy : dy) <= 2.0;
            } else {
                inRange2 = false;
            }
            if (inRange2) {
                return true;
            }
        }
        return false;
    }

    public function isBarrelIncoming(): Bool {
        for (b in (cast this._level.entitiesByClass.get(51275) : Array<en.inter.ExplosiveBarrel>)) {
            var dir: Int;
            dir = this.dir;
            var dir3: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var inRange: Bool;
            if (dir == dir3) {
                var dx: Float;
                dx = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                inRange = (dx < 0.0 ? -dx : dx) <= cast(this._infos.props.near, Float);
            } else {
                inRange = false;
            }
            var inRange2: Bool;
            if (inRange) {
                var dy: Float;
                dy = b.cy + b.yr - (this.cy + this.yr);
                inRange2 = (dy < 0.0 ? -dy : dy) <= 4.0;
            } else {
                inRange2 = false;
            }
            if (inRange2 && b.dir == -this.dir && (b.bdx != 0.0 || b.dx != 0.0)) {
                return true;
            }
        }
        return false;
    }

    public function stopEverything(): Void {
        ui.Console.ME.flags.exists("aggTel");
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                s.interrupt();
                s.resetCoolDown();
            }
        }
        this.move.stop();
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        super.resetQueuedOldSkill();
        this.spr.get_anim().stopWithStateAnims();
        this.spr.get_anim().clearOverlapAnim();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Enforcer.__eclids;
    }
}
