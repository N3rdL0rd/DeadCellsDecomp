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
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_12944;
import tool.Cooldown.__ClosureCtx_12948;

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
        var get2: SpriteLib = Assets.lib.get("atlas/Enforcer.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Enforcer0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("stunSHIELD", 110, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return this.shielded;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("fallSHIELD", 104, null, function(): Bool {
        var get2: LevelMap;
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
        var get2: LevelMap;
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
        if (flag && this.cd.fastCheck.exists(65011712)) {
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
        var get2: LevelMap;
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
        var get2: LevelMap;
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
            return this.cd.fastCheck.exists(65011712);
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
            var value6: Null<Float> = cast 2;
            if (value6 == null) {
                value6 = 1.0;
            }
            for (item9 in value5) {
                for (item10 in list5) {
                    anim5.registerTransition(item9, item10, "idleLoadAtkC1", value6, false, null);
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
        var initAtk: ((String, Bool, Bool, String) -> ((Entity) -> Void)) = (this_, skillName, bump, needShield) -> {
        var inf: Rows.MobSkillRow = this.getOldSkillInfos(this_);
        var atk: tool.skill.OldMobSkill = this.createOldMobSkill(inf);
        atk.addFrontRect(inf.radius, this.hei / 24.0 * 1.5, null, null, null);
        atk.canUse = () -> this.shielded == bump;
        atk.dynOnChargeStart = () -> {
        var group: Int;
        var value: Float;
        if (!bump && this.aTarget != null && !this.moveBlocked()) {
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
        var p: HParticle = this._level.fx.playEnmAnimTop(fxs.get(this_), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.2, atk.getCastSpeed(), null);
        if (!this.shielded) {
            var rtRgbMix: Float = 1.0;
            var value2: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value3: Float = value2 + ((((14756869 : UInt) >>> 16) : UInt) - value2) * rtRgbMix;
            p.r = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) / 255.0;
            var value4: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value5: Float = value4 + ((((14756869 : UInt) >>> 8 & 255) : UInt) - value4) * rtRgbMix;
            p.g = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / 255.0;
            var value6: Float = (((16777215 : UInt) & 255) : UInt);
            var tr0_var361_2: Float = value6 + ((((14756869 : UInt) & 255) : UInt) - value6) * rtRgbMix;
            p.b = Std.int((tr0_var361_2 > 0.0 ? tr0_var361_2 + 0.5 : (tr0_var361_2 < 0.0 ? tr0_var361_2 - 0.5 : 0.0))) / 255.0;
        }
        if (needShield != null) {
            var oldSkill: OldSkill = this.getOldSkill(needShield);
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + needShield;
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
        }
        return;
        };
        var dynOnTouchEntity: ((Entity) -> Void) = function(this_: Entity): Void {
                    var flag: Bool;
            var tr0_var361_2: Bool;
            var tr0_rtFlag0:Bool = false;
            var tr0_rtLimit0:Null<Int> = null;
            var tr0_rtOwner0:Entity = this;
            var tr0_var13: Bool;
            if (Std.is(this_, en.inter.Door) || Std.is(this_, en.active.EtheralDoorSocle)) {
                var tr0_var9: level.LevelMap;
                if (this._level == null) {
                    tr0_var9 = null;
                } else {
                    tr0_var9 = this._level.map;
                }
                var tr0_eCx: Int = this_.cx;
                var tr0_eCy: Int = this_.cy;
                tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
            } else {
                tr0_var13 = false;
            }
            if (tr0_var13) {
                tr0_var361_2 = this.sightCheckCase(this_.cx - 1, this_.cy, (null : Null<Int>)) || this.sightCheckCase(this_.cx + 1, this_.cy, (null : Null<Int>));
            } else {
                var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var tr0_var115: Int = Std.int((this_.cx + this_.xr) * 24.0 / 24.0);
                var tr0_var126: Int = Std.int(((this_.cy + this_.yr) * 24.0 - this_.hei * 0.5) / 24.0);
                if (tr0_rtLimit0 != null) {
                    var tr0_var127: Int = tr0_var95;
                    var tr0_var29: Int = tr0_var106;
                    var tr0_var30: Int = tr0_var115;
                    var tr0_var31: Int = tr0_var126;
                    var tr0_var129: level.LevelMap;
                    if (tr0_rtOwner0._level == null) {
                        tr0_var129 = null;
                    } else {
                        tr0_var129 = tr0_rtOwner0._level.map;
                    }
                    var tr0_var37: Bool;
                    if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                        if (tr0_rtFlag0) {
                            var tr0_var16: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var16 = null;
                            } else {
                                tr0_var16 = tr0_rtOwner0._level.map;
                            }
                            if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                    if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                        var tr0_rtIndex = tr0_var106 - 1;
                                        tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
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
                        var tr0_var215: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var215 = null;
                        } else {
                            tr0_var215 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                        var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                        if (tr0_var220 >= tr0_var215.fastSpots.length) {
                            tr0_var40 = false;
                        } else {
                            var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                            if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                        }
                    } else {
                        tr0_var40 = true;
                    }
                    var tr0_var341: Bool;
                    if (tr0_var40) {
                        var tr0_var231: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var231 = null;
                        } else {
                            tr0_var231 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var44: Bool;
                        if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var35: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var35 = null;
                                } else {
                                    tr0_var35 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                    if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                        if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                            var tr0_rtIndex = tr0_var126 - 1;
                                            tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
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
                            var tr0_var322: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var322 = null;
                            } else {
                                tr0_var322 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                            if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                tr0_var45 = false;
                            } else {
                                var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                        var tr0_var344: Int = tr0_var126 - tr0_var106;
                        var tr0_var345: Int = tr0_var115 - tr0_var95;
                        var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                        var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                        var tr0_var350: Bool = tr0_var347 > tr0_var349;
                        if (tr0_var350) {
                            tr0_var127 = tr0_var106;
                            tr0_var29 = tr0_var95;
                            tr0_var30 = tr0_var126;
                            tr0_var31 = tr0_var115;
                        }
                        if (tr0_var30 < tr0_var127) {
                            var tr0_var351: Int = tr0_var127;
                            tr0_var127 = tr0_var30;
                            tr0_var30 = tr0_var351;
                            var tr0_var352: Int = tr0_var29;
                            tr0_var29 = tr0_var31;
                            tr0_var31 = tr0_var352;
                        }
                        var tr0_var353: Int = tr0_var30 - tr0_var127;
                        var tr0_var354: Int;
                        var tr0_var354: Int = tr0_var31 - tr0_var29;
                        var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                        var tr0_var356: Int = Math.floor(tr0_var356T);
                        var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                        var tr0_var49: Int = tr0_var29;
                        var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                        var tr0_var361: Bool = true;
                        if (tr0_var350) {
                            for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                var tr0_var364: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var364 = null;
                                } else {
                                    tr0_var364 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var58: Bool;
                                if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var397: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var397 = null;
                                        } else {
                                            tr0_var397 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                            if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                    var tr0_rtIndex = tr0_var362 - 1;
                                                    tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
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
                                    var tr0_var451: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var451 = null;
                                    } else {
                                        tr0_var451 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                    if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                        tr0_var60 = false;
                                    } else {
                                        var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                        if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                    }
                                } else {
                                    tr0_var60 = true;
                                }
                                if (!tr0_var60) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var471: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var471;
                                if (tr0_var471 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        } else {
                            for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                var tr0_var480: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var480 = null;
                                } else {
                                    tr0_var480 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var571: Bool;
                                if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        var tr0_var516: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var516 = null;
                                        } else {
                                            tr0_var516 = tr0_rtOwner0._level.map;
                                        }
                                        if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                            if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                    var tr0_rtIndex = tr0_var49 - 1;
                                                    tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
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
                                    var tr0_var573: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var573 = null;
                                    } else {
                                        tr0_var573 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                    if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                        tr0_var581 = false;
                                    } else {
                                        var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                        if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                    }
                                } else {
                                    tr0_var581 = true;
                                }
                                if (!tr0_var581) {
                                    tr0_var361 = false;
                                    break;
                                }
                                var tr0_var594: Int = tr0_var360 - tr0_var356;
                                tr0_var360 = tr0_var594;
                                if (tr0_var594 < 0) {
                                    tr0_var49 += tr0_var50;
                                    tr0_var360 += tr0_var353;
                                }
                            }
                        }
                        tr0_var361_2 = tr0_var361;
                    }
                } else {
                    var tr0_var598: Int = tr0_var95;
                    var tr0_var599: Int = tr0_var106;
                    var tr0_var600: Int = tr0_var115;
                    var tr0_var601: Int = tr0_var126;
                    var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                        tr0_var361_2 = false;
                    } else {
                        var tr0_var605: Int = tr0_var126 - tr0_var106;
                        var tr0_var606: Int = tr0_var115 - tr0_var95;
                        var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                        var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                        var tr0_var611: Bool = tr0_var608 > tr0_var610;
                        if (tr0_var611) {
                            tr0_var598 = tr0_var106;
                            tr0_var599 = tr0_var95;
                            tr0_var600 = tr0_var126;
                            tr0_var601 = tr0_var115;
                        }
                        if (tr0_var600 < tr0_var598) {
                            var tr0_var612: Int = tr0_var598;
                            tr0_var598 = tr0_var600;
                            tr0_var600 = tr0_var612;
                            var tr0_var613: Int = tr0_var599;
                            tr0_var599 = tr0_var601;
                            tr0_var601 = tr0_var613;
                        }
                        var tr0_var614: Int = tr0_var600 - tr0_var598;
                        var tr0_var615: Int;
                        var tr0_var615: Int = tr0_var601 - tr0_var599;
                        var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                        var tr0_var619: Int = Math.floor(tr0_var619T);
                        var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                        var tr0_var624: Int = tr0_var599;
                        var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                        var tr0_var626: Bool = true;
                        if (tr0_var611) {
                            for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var624, tr0_var630)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var633: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var633;
                                if (tr0_var633 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
                                }
                            }
                        } else {
                            for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                if (!tr0_var61(tr0_var640, tr0_var624)) {
                                    tr0_var626 = false;
                                    break;
                                }
                                var tr0_var643: Int = tr0_var623 - tr0_var619;
                                tr0_var623 = tr0_var643;
                                if (tr0_var643 < 0) {
                                    tr0_var624 += tr0_var625;
                                    tr0_var623 += tr0_var614;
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
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            if (a.isSuccess() && skillName) {
                this_.bump(this.dir * cast(inf.props.bump, Float), 0.2, null);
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
            var e1: Entity = e.next();
            var tr1_var361_2: Bool;
            if (atk.getTouchingAreaFor(e1) != null) {
                var tr1_rtFlag0:Bool = false;
                var tr1_rtLimit0:Null<Int> = null;
                var tr1_rtOwner0:Entity = this;
                var tr1_var13: Bool;
                if (Std.is(e1, en.inter.Door) || Std.is(e1, en.active.EtheralDoorSocle)) {
                    var tr1_var9: level.LevelMap;
                    if (this._level == null) {
                        tr1_var9 = null;
                    } else {
                        tr1_var9 = this._level.map;
                    }
                    var tr1_eCx: Int = e1.cx;
                    var tr1_eCy: Int = e1.cy;
                    tr1_var13 = tr1_var9.hasColl(tr1_eCx, tr1_eCy);
                } else {
                    tr1_var13 = false;
                }
                if (tr1_var13) {
                    tr1_var361_2 = this.sightCheckCase(e1.cx - 1, e1.cy, (null : Null<Int>)) || this.sightCheckCase(e1.cx + 1, e1.cy, (null : Null<Int>));
                } else {
                    var tr1_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr1_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr1_var115: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                    var tr1_var126: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                    if (tr1_rtLimit0 != null) {
                        var tr1_var127: Int = tr1_var95;
                        var tr1_var29: Int = tr1_var106;
                        var tr1_var30: Int = tr1_var115;
                        var tr1_var31: Int = tr1_var126;
                        var tr1_var129: level.LevelMap;
                        if (tr1_rtOwner0._level == null) {
                            tr1_var129 = null;
                        } else {
                            tr1_var129 = tr1_rtOwner0._level.map;
                        }
                        var tr1_var37: Bool;
                        if (!(tr1_var95 >= 0 && tr1_var95 < tr1_var129.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var129.hei) || tr1_var129.hasColl(tr1_var95, tr1_var106) && tr1_var129.collisions[tr1_var95 + tr1_var106 * tr1_var129.wid] & 4 == 0) {
                            if (tr1_rtFlag0) {
                                var tr1_var16: level.LevelMap;
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var16 = null;
                                } else {
                                    tr1_var16 = tr1_rtOwner0._level.map;
                                }
                                if (tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_var106 >= 0 && tr1_var106 < tr1_var16.hei) {
                                    if (tr1_var16.collisions[tr1_var95 + tr1_var106 * tr1_var16.wid] & 8 != 0) {
                                        if (tr1_var16.hasColl(tr1_var95, tr1_var106 + 1)) {
                                            var tr1_rtIndex = tr1_var106 - 1;
                                            tr1_var37 = tr1_var95 >= 0 && tr1_var95 < tr1_var16.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var16.hei && tr1_var16.collisions[tr1_var95 + (tr1_rtIndex) * tr1_var16.wid] & 512 != 0;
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
                            var tr1_var215: level.LevelMap;
                            if (tr1_rtOwner0._level == null) {
                                tr1_var215 = null;
                            } else {
                                tr1_var215 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var217: Int = cast(tr1_rtLimit0, Int);
                            var tr1_var220: Int = tr1_var95 + tr1_var106 * tr1_var215.wid;
                            if (tr1_var220 >= tr1_var215.fastSpots.length) {
                                tr1_var40 = false;
                            } else {
                                var tr1_var41: level.LevelTypes.SpotFlags = tr1_var215.fastSpots[tr1_var220];
                                if (tr1_var41 != null && (tr1_var217 > 31 ? tr1_var41.high : tr1_var41.low) & 1 << tr1_var217 != 0) { tr1_var40 = true; } else { tr1_var40 = false; }
                            }
                        } else {
                            tr1_var40 = true;
                        }
                        var tr1_var341: Bool;
                        if (tr1_var40) {
                            var tr1_var231: level.LevelMap;
                            if (tr1_rtOwner0._level == null) {
                                tr1_var231 = null;
                            } else {
                                tr1_var231 = tr1_rtOwner0._level.map;
                            }
                            var tr1_var44: Bool;
                            if (!(tr1_var115 >= 0 && tr1_var115 < tr1_var231.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var231.hei) || tr1_var231.hasColl(tr1_var115, tr1_var126) && tr1_var231.collisions[tr1_var115 + tr1_var126 * tr1_var231.wid] & 4 == 0) {
                                if (tr1_rtFlag0) {
                                    var tr1_var35: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var35 = null;
                                    } else {
                                        tr1_var35 = tr1_rtOwner0._level.map;
                                    }
                                    if (tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_var126 >= 0 && tr1_var126 < tr1_var35.hei) {
                                        if (tr1_var35.collisions[tr1_var115 + tr1_var126 * tr1_var35.wid] & 8 != 0) {
                                            if (tr1_var35.hasColl(tr1_var115, tr1_var126 + 1)) {
                                                var tr1_rtIndex = tr1_var126 - 1;
                                                tr1_var44 = tr1_var115 >= 0 && tr1_var115 < tr1_var35.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var35.hei && tr1_var35.collisions[tr1_var115 + (tr1_rtIndex) * tr1_var35.wid] & 512 != 0;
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
                                var tr1_var322: level.LevelMap;
                                if (tr1_rtOwner0._level == null) {
                                    tr1_var322 = null;
                                } else {
                                    tr1_var322 = tr1_rtOwner0._level.map;
                                }
                                var tr1_var324: Int = cast(tr1_rtLimit0, Int);
                                var tr1_var327: Int = tr1_var115 + tr1_var126 * tr1_var322.wid;
                                if (tr1_var327 >= tr1_var322.fastSpots.length) {
                                    tr1_var45 = false;
                                } else {
                                    var tr1_var332: level.LevelTypes.SpotFlags = tr1_var322.fastSpots[tr1_var327];
                                    if (tr1_var332 != null && (tr1_var324 > 31 ? tr1_var332.high : tr1_var332.low) & 1 << tr1_var324 != 0) { tr1_var45 = true; } else { tr1_var45 = false; }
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
                            var tr1_var344: Int = tr1_var126 - tr1_var106;
                            var tr1_var345: Int = tr1_var115 - tr1_var95;
                            var tr1_var347: Int = (tr1_var344 < 0 ? -tr1_var344 : tr1_var344);
                            var tr1_var349: Int = (tr1_var345 < 0 ? -tr1_var345 : tr1_var345);
                            var tr1_var350: Bool = tr1_var347 > tr1_var349;
                            if (tr1_var350) {
                                tr1_var127 = tr1_var106;
                                tr1_var29 = tr1_var95;
                                tr1_var30 = tr1_var126;
                                tr1_var31 = tr1_var115;
                            }
                            if (tr1_var30 < tr1_var127) {
                                var tr1_var351: Int = tr1_var127;
                                tr1_var127 = tr1_var30;
                                tr1_var30 = tr1_var351;
                                var tr1_var352: Int = tr1_var29;
                                tr1_var29 = tr1_var31;
                                tr1_var31 = tr1_var352;
                            }
                            var tr1_var353: Int = tr1_var30 - tr1_var127;
                            var tr1_var354: Int;
                            var tr1_var354: Int = tr1_var31 - tr1_var29;
                            var tr1_var356T: Int = (tr1_var354 < 0 ? -tr1_var354 : tr1_var354);
                            var tr1_var356: Int = Math.floor(tr1_var356T);
                            var tr1_var360: Int = Math.floor(tr1_var353 / 2.0);
                            var tr1_var49: Int = tr1_var29;
                            var tr1_var50: Int = (tr1_var29 < tr1_var31 ? 1 : -1);
                            var tr1_var361: Bool = true;
                            if (tr1_var350) {
                                for (tr1_var362 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var364: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var364 = null;
                                    } else {
                                        tr1_var364 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var58: Bool;
                                    if (!(tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei) || (tr1_var49 >= 0 && tr1_var49 < tr1_var364.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var364.hei ? tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 1 != 0 : true) && tr1_var364.collisions[tr1_var49 + tr1_var362 * tr1_var364.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var397: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var397 = null;
                                            } else {
                                                tr1_var397 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_var362 >= 0 && tr1_var362 < tr1_var397.hei) {
                                                if (tr1_var397.collisions[tr1_var49 + tr1_var362 * tr1_var397.wid] & 8 != 0) {
                                                    if (tr1_var397.hasColl(tr1_var49, tr1_var362 + 1)) {
                                                        var tr1_rtIndex = tr1_var362 - 1;
                                                        tr1_var58 = tr1_var49 >= 0 && tr1_var49 < tr1_var397.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var397.hei && tr1_var397.collisions[tr1_var49 + (tr1_rtIndex) * tr1_var397.wid] & 512 != 0;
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
                                        var tr1_var451: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var451 = null;
                                        } else {
                                            tr1_var451 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var453: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var456: Int = tr1_var49 + tr1_var362 * tr1_var451.wid;
                                        if (tr1_var456 >= tr1_var451.fastSpots.length) {
                                            tr1_var60 = false;
                                        } else {
                                            var tr1_var461: level.LevelTypes.SpotFlags = tr1_var451.fastSpots[tr1_var456];
                                            if (tr1_var461 != null && (tr1_var453 > 31 ? tr1_var461.high : tr1_var461.low) & 1 << tr1_var453 != 0) { tr1_var60 = true; } else { tr1_var60 = false; }
                                        }
                                    } else {
                                        tr1_var60 = true;
                                    }
                                    if (!tr1_var60) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var471: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var471;
                                    if (tr1_var471 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            } else {
                                for (tr1_var478 in tr1_var127...(tr1_var30 + 1)) {
                                    var tr1_var480: level.LevelMap;
                                    if (tr1_rtOwner0._level == null) {
                                        tr1_var480 = null;
                                    } else {
                                        tr1_var480 = tr1_rtOwner0._level.map;
                                    }
                                    var tr1_var571: Bool;
                                    if (!(tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei) || (tr1_var478 >= 0 && tr1_var478 < tr1_var480.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var480.hei ? tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 1 != 0 : true) && tr1_var480.collisions[tr1_var478 + tr1_var49 * tr1_var480.wid] & 4 == 0) {
                                        if (tr1_rtFlag0) {
                                            var tr1_var516: level.LevelMap;
                                            if (tr1_rtOwner0._level == null) {
                                                tr1_var516 = null;
                                            } else {
                                                tr1_var516 = tr1_rtOwner0._level.map;
                                            }
                                            if (tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_var49 >= 0 && tr1_var49 < tr1_var516.hei) {
                                                if (tr1_var516.collisions[tr1_var478 + tr1_var49 * tr1_var516.wid] & 8 != 0) {
                                                    if (tr1_var516.hasColl(tr1_var478, tr1_var49 + 1)) {
                                                        var tr1_rtIndex = tr1_var49 - 1;
                                                        tr1_var571 = tr1_var478 >= 0 && tr1_var478 < tr1_var516.wid && tr1_rtIndex >= 0 && tr1_rtIndex < tr1_var516.hei && tr1_var516.collisions[tr1_var478 + (tr1_rtIndex) * tr1_var516.wid] & 512 != 0;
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
                                        var tr1_var573: level.LevelMap;
                                        if (tr1_rtOwner0._level == null) {
                                            tr1_var573 = null;
                                        } else {
                                            tr1_var573 = tr1_rtOwner0._level.map;
                                        }
                                        var tr1_var575: Int = cast(tr1_rtLimit0, Int);
                                        var tr1_var578: Int = tr1_var478 + tr1_var49 * tr1_var573.wid;
                                        if (tr1_var578 >= tr1_var573.fastSpots.length) {
                                            tr1_var581 = false;
                                        } else {
                                            var tr1_var584: level.LevelTypes.SpotFlags = tr1_var573.fastSpots[tr1_var578];
                                            if (tr1_var584 != null && (tr1_var575 > 31 ? tr1_var584.high : tr1_var584.low) & 1 << tr1_var575 != 0) { tr1_var581 = true; } else { tr1_var581 = false; }
                                        }
                                    } else {
                                        tr1_var581 = true;
                                    }
                                    if (!tr1_var581) {
                                        tr1_var361 = false;
                                        break;
                                    }
                                    var tr1_var594: Int = tr1_var360 - tr1_var356;
                                    tr1_var360 = tr1_var594;
                                    if (tr1_var594 < 0) {
                                        tr1_var49 += tr1_var50;
                                        tr1_var360 += tr1_var353;
                                    }
                                }
                            }
                            tr1_var361_2 = tr1_var361;
                        }
                    } else {
                        var tr1_var598: Int = tr1_var95;
                        var tr1_var599: Int = tr1_var106;
                        var tr1_var600: Int = tr1_var115;
                        var tr1_var601: Int = tr1_var126;
                        var tr1_var61: ((Int, Int) -> Bool) = (tr1_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr1_var61(tr1_var95, tr1_var106) && tr1_var61(tr1_var115, tr1_var126))) {
                            tr1_var361_2 = false;
                        } else {
                            var tr1_var605: Int = tr1_var126 - tr1_var106;
                            var tr1_var606: Int = tr1_var115 - tr1_var95;
                            var tr1_var608: Int = (tr1_var605 < 0 ? -tr1_var605 : tr1_var605);
                            var tr1_var610: Int = (tr1_var606 < 0 ? -tr1_var606 : tr1_var606);
                            var tr1_var611: Bool = tr1_var608 > tr1_var610;
                            if (tr1_var611) {
                                tr1_var598 = tr1_var106;
                                tr1_var599 = tr1_var95;
                                tr1_var600 = tr1_var126;
                                tr1_var601 = tr1_var115;
                            }
                            if (tr1_var600 < tr1_var598) {
                                var tr1_var612: Int = tr1_var598;
                                tr1_var598 = tr1_var600;
                                tr1_var600 = tr1_var612;
                                var tr1_var613: Int = tr1_var599;
                                tr1_var599 = tr1_var601;
                                tr1_var601 = tr1_var613;
                            }
                            var tr1_var614: Int = tr1_var600 - tr1_var598;
                            var tr1_var615: Int;
                            var tr1_var615: Int = tr1_var601 - tr1_var599;
                            var tr1_var619T: Int = (tr1_var615 < 0 ? -tr1_var615 : tr1_var615);
                            var tr1_var619: Int = Math.floor(tr1_var619T);
                            var tr1_var623: Int = Math.floor(tr1_var614 / 2.0);
                            var tr1_var624: Int = tr1_var599;
                            var tr1_var625: Int = (tr1_var599 < tr1_var601 ? 1 : -1);
                            var tr1_var626: Bool = true;
                            if (tr1_var611) {
                                for (tr1_var630 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var624, tr1_var630)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var633: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var633;
                                    if (tr1_var633 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
                                    }
                                }
                            } else {
                                for (tr1_var640 in tr1_var598...(tr1_var600 + 1)) {
                                    if (!tr1_var61(tr1_var640, tr1_var624)) {
                                        tr1_var626 = false;
                                        break;
                                    }
                                    var tr1_var643: Int = tr1_var623 - tr1_var619;
                                    tr1_var623 = tr1_var643;
                                    if (tr1_var643 < 0) {
                                        tr1_var624 += tr1_var625;
                                        tr1_var623 += tr1_var614;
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
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e1);
                    if (a.isSuccess()) {
                        e1.bump(this.dir * cast(inf.props.bump, Float), 0.0, null);
                        e1.setAffectS(8, cast(inf.props.stunTime, Float));
                    }
                    if (Std.is(e1, en.Hero)) {
                    res = a.hitResult;
                    if (res != HitResult.Miss) {
                        x = e1.cx - this.dir * 2;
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
            var value9: Float = this.dir * 0.4;

            if (this.life > 0 && !this.destroyed) {
                var n58: Int = (value9 > 0.0 ? 1 : -1);
                var value10: Float = 0.5 + (this.dx + this.bdx + (value9 < 0.0 ? -value9 : value9)) * 5.0;
                var value11: Float;
                if (this.get_pf() == null) {
                    value11 = 0.0;
                } else {
                    var value12: Float = this.cx + this.xr;
                    var left: Int;
                    if (n58 == -1) {
                        left = this.get_pf().left;
                    } else {
                        var pf2: Platform = this.get_pf();
                        left = pf2.left + pf2.wid - 1 + 1;
                    }
                    var value13: Float = value12 - left;
                    value11 = (value13 < 0.0 ? -value13 : value13);
                }
                if (value10 < value11) {
                    this.bump(value9, 0.0, true);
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
            if (!this.cd._hasSetF(515899392, 0.2 * this.cd.baseFps, false)) {
                this._level.fx.hitLines((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 16777215, null);
            }
            if (this.shielded && this.affects[28].length <= 0 && (this.shieldHealth -= a.finalMissedDmg) <= 0.0) {
                var audioTmp = this._level.lAudio;
                var loaderTmp = hxd.Res.get_loader();
                audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_enforcer_shield_break.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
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
                cd3._unsetK(1944059904);
                var value2: Float;
                value2 = -this.dir * 0.5;
                if (this.life > 0 && !this.destroyed) {
                    var n: Int;
                    n = (value2 > 0.0 ? 1 : -1);
                    var value3: Float;
                    value3 = 0.5 + (this.dx + this.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
                    var value4: Float;
                    if (super.get_pf() == null) {
                        value4 = 0.0;
                    } else {
                        var value5: Float;
                        value5 = this.cx + this.xr;
                        var left: Int;
                        if (n == -1) {
                            left = super.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = super.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var value6: Float;
                        value6 = value5 - left;
                        value4 = (value6 < 0.0 ? -value6 : value6);
                    }
                    if (value3 < value4) {
                        super.bump(value2, 0.0, true);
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
        if (!this.shielded && !this.cd._hasSetF(1946157056, 0.2 * this.cd.baseFps, false)) {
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
        } else {
            flag = false;
        }
        var flag2: Bool;
        if ((flag && !super.isUnconscious() && !super.moveBlocked() && (this.isHeroDirectAttacking() || this.isArrowIncoming() || this.isBarrelIncoming())) && !this.cd._hasSetF(1948254208, 2.0 * this.cd.baseFps, false)) {
            var cd3: tool.Cooldown = this.cd;
            var value: Float = 0.6 * this.cd.baseFps;
            var flag3: Bool;
            if (cd3.fastCheck.exists(1944059904)) {
                flag3 = true;
            } else {
                cd3._setF(1944059904, value, false);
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
            var flag2: Bool;
            if (dir == dir3) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var value: Float;
                if (aTarget2 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget2 == null) {
                        value2 = 99999.0;
                    } else {
                        var value3: Float;
                        value3 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget2.cy + aTarget2.yr - 0.020833333333333332 * aTarget2.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                flag2 = value <= cast(this._infos.props.near, Float);
            } else {
                flag2 = false;
            }
            var value5: Float;
            if (flag2) {
                var value6: Float;
                value6 = this.cy - this.aTarget.cy;
                value5 = (value6 < 0.0 ? -value6 : value6);
            } else {
                return false;
            }
            return value5 <= 2.0;
        }
        return false;
    }

    public function isArrowIncoming(): Bool {
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
            var dir: Int;
            dir = this.dir;
            var dir3: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var flag: Bool;
            if (dir == dir3) {
                var value: Float;
                value = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                flag = (value < 0.0 ? -value : value) <= cast(this._infos.props.near, Float);
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var value2: Float;
                value2 = b.cy + b.yr - (this.cy + this.yr);
                flag2 = (value2 < 0.0 ? -value2 : value2) <= 2.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                return true;
            }
        }
        return false;
    }

    public function isBarrelIncoming(): Bool {
        for (b in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51275) : Array<en.inter.ExplosiveBarrel>)) {
            var dir: Int;
            dir = this.dir;
            var dir3: Int = (b == null ? this.dir : ((b.cx + b.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var flag: Bool;
            if (dir == dir3) {
                var value: Float;
                value = b.cx + b.xr - (this.cx + this.xr);
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                flag = (value < 0.0 ? -value : value) <= cast(this._infos.props.near, Float);
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                var value2: Float;
                value2 = b.cy + b.yr - (this.cy + this.yr);
                flag2 = (value2 < 0.0 ? -value2 : value2) <= 4.0;
            } else {
                flag2 = false;
            }
            if (flag2 && b.dir == -this.dir && (b.bdx != 0.0 || b.dx != 0.0)) {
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
