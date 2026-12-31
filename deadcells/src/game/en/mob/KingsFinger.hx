// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class KingsFinger extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.KingsFinger {
        var e: en.mob.KingsFinger = new en.mob.KingsFinger(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [6347, 32068, 38538];

    @:s public var stompStart: Float = -1.0;
    @:s public var stompRight: Float = -1.0;
    @:s public var stompLeft: Float = -1.0;
    @:s public var stompY: Int = -1;
    public var atkFx: HParticle;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "KingsFinger", dmgTier, lifeTier);
        this.hei = 59.400000000000006;
        this.radius = 16.200000000000003;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/fingerOfTheKing.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/fingerOfTheKing0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("runShield", 12, null, function(): Bool {
        if (this.cd.fastCheck.exists(134217728)) {
            return !this.cd.fastCheck.exists(1845493760);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap2 = (this._level == null ? null : this._level.map);
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("runShieldLoad", 2, null, () -> this.cd.fastCheck.exists(1845493760));
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        {
            var anim: AnimManager = this.spr.get_anim();
            var list: Array<String> = ["stomp"];
            var list2: Array<String> = ["idle", "walk"];
            for (item in list) {
                for (item2 in list2) {
                    anim.registerTransition(item, item2, "stompIdle", 1.0, false, null);
                }
            }
        }
        {
            var anim: AnimManager = this.spr.get_anim();
            var list3: Array<String> = ["runShield"];
            var list4: Array<String> = ["idle", "walk"];
            for (item3 in list3) {
                for (item4 in list4) {
                    anim.registerTransition(item3, item4, "runShieldIdle", 1.0, false, null);
                }
            }
        }
        {
            var anim: AnimManager = this.spr.get_anim();
            var list5: Array<String> = ["jump"];
            var list6: Array<String> = ["idle", "walk"];
            for (item5 in list5) {
                for (item6 in list6) {
                    anim.registerTransition(item5, item6, "jumpIdle", 1.0, false, null);
                }
            }
        }
        {
            var anim: AnimManager = this.spr.get_anim();
            var list7: Array<String> = ["stun"];
            var list8: Array<String> = ["idle", "walk"];
            for (item7 in list7) {
                for (item8 in list8) {
                    anim.registerTransition(item7, item8, "stunIdle", 1.0, false, null);
                }
            }
        }
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shieldCharge");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var a: tool.Area = new tool.Area(24 * (cast(inf.props.range, Int) : Int), cast 72);
        a.setRelativePos(this, a.widPx * 0.5 + cast(inf.props.distance, Float) * 24.0, 12.0);
        atk.areas.push(a);
        atk.canUse = () -> this.aTarget.get_pf() == this.get_pf();
        atk.dynOnChargeStart = () -> {
        if (this.delayedVolte != null) {
            this.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.lookAt(this.aTarget);
        var play: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        atk.playChargeSfx(null, null);
        this.setAffectS(96, 0.2, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var flag: Bool;
        this.lookAtDelayed(this.aTarget);
        this.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
        var arg0Cd: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(1851785216)) {
            flag = true;
        } else {
            var frames: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1851785216);
            if (get2 == null || !(frames < get2.frames) || !false) {
                if (frames <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1851785216, frames);
                        arg0Cd.fastCheck.set(1851785216, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            flag = false;
        }
        if (!flag) {
            this._level.fx.electricCharge((this.cx + this.xr) * 24.0 + this.dir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, 15373589, r);
        }
    };
        atk.dynOnAttackAnim = () -> {
        this.spr.get_anim().stopWithStateAnims();
        atk.playReleaseSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var cd2: tool.Cooldown = this.cd;
        var frames2: Float = Math.ffloor(cast(inf.props.x, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(134217728);
        if (get2 == null || !(frames2 < get2.frames) || !false) {
            if (frames2 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames2;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(134217728, frames2);
                    cd2.fastCheck.set(134217728, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var frames3: Float = Math.ffloor(0.9 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.ToolCdInst = cd3.fastCheck.get(1853882368);
        if (get3 == null || !(frames3 < get3.frames) || !false) {
            if (frames3 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = frames3;
                } else {
                    var cdInst2: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1853882368, frames3);
                    cd3.fastCheck.set(1853882368, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(134217728);
        this.lockAiS((get4 == null ? 0.0 : get4.frames) / this.cd.baseFps);
        this.setAffectResist(8, 1.0);
        this.removeAllAffects(15);
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("stomp");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        var propsRange: Float = cast(inf1.props.range, Int);
        var propsRange2: Null<Int> = inf1.props.range;
        atk1.addFrontRect(propsRange, 3.0, ((propsRange2 != null ? (cast(propsRange2, Int) : Float) : null) : Null<Float>), null, null);
        atk1.canUse = function(): Bool {
        if (this.aTarget.get_pf() == this.get_pf()) {
            return !this.cd.fastCheck.exists(2067791872);
        }
        return false;
    };
        atk1.dynOnChargeStart = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        play.stopOnLastFrame();
        atk1.playChargeSfx(null, null);
        this.lookAt(this.aTarget);
        return;
    };
        atk1.dynOnAttackAnim = () -> {
        var value2: Float;
        var left: Int;
        this.setDepth(Const.DP_FOREGROUND);
        var aTarget2: Entity = this.aTarget;
        var value3: Float = (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) * cast(inf1.props.move, Float);
        if (this.life > 0 && !this.destroyed) {
            var n: Int = (value3 > 0.0 ? 1 : -1);
            var value4: Float = 0.5 + (this.dx + this.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
            if (this.get_pf() == null) {
                value2 = 0.0;
            } else {
                var value5: Float = this.cx + this.xr;
                if (n == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value6: Float = value5 - left;
                value2 = (value6 < 0.0 ? -value6 : value6);
            }
            if (value4 < value2) {
                this.bump(value3, 0.0, true);
            }
        }
        this.setAffectS(5, inf1.charge * 0.9);
        en.loot.Ammo.dropFromEntity(this, null, null);
        this.disableRepellingForS(inf1.charge * 0.9, true);
        var play: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        play.stopOnLastFrame();
        var cd2: tool.Cooldown = this.cd;
        var frames4: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(2069889024);
        if (get2 == null || !(frames4 < get2.frames) || !false) {
            if (frames4 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames4;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(2069889024, frames4);
                    cd2.fastCheck.set(2069889024, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        atk1.playReleaseSfx(null, null);
        return;
    };
        atk1.dynOnChargeComplete = () -> {
        var fx2: Fx = this._level.fx;
        var value7: Float = this.cx + this.xr;
        var value8: Float = this.cy + this.yr;
        var dir: Int = this.dir;
        var castSpeed: Float = atk1.getCastSpeed();
        this.atkFx = fx2.playEnmAnim("fxFotkStomp", value7 * 24.0, value8 * 24.0, dir, cast 1, castSpeed, null);
        this.setDepth(Const.DP_ROOM_MAIN);
        this.stompLeft = this.stompRight = this.stompStart = (this.cx : Float) + (this.dir * cast(inf1.props.x, Float));
        this.stompY = (this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy);
        return;
    };
        atk1.dynOnInterrupt = function(r: Float) {
        if (this.atkFx != null) {
            this.atkFx.kill();
            this.atkFx = null;
        }
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("jumpBack");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontRect(cast(inf2.props.range, Int), 3.0, null, null, null);
        atk2.canUse = () -> this.aTarget.get_pf() == this.get_pf();
        atk2.dynOnChargeStart = () -> {
        var dir3: Int;
        var flag2: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            dir3 = this.dir;
        } else {
            dir3 = ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
        }
        var frames3: Int = (dir3 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != frames3) {
            this.onDirChange(frames3);
        }
        @:bypassAccessor this.dir = frames3;
        if (this.get_pf() != null) {
            var pf: Platform = this.get_pf();
            var cx2: Int = this.cx;
            var aTarget3: Entity = this.aTarget;
            flag2 = (-(aTarget3 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2) >= 5;
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.cd._setF(2067791872, cast(inf2.props.duration, Float) * this.cd.baseFps, false);
            this.lookAt(this.aTarget);
            var play: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
        } else {
            atk2.interrupt();
            var oldSkill: OldSkill = this.getOldSkill("shieldCharge");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shieldCharge";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
        return;
    };
        atk2.dynOnChargeComplete = () -> {
        var dir3: Int;
        var value9: Float;
        var left2: Int;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            dir3 = this.dir;
        } else {
            dir3 = ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
        }
        var dir4: Int = (dir3 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir4) {
            this.onDirChange(dir4);
        }
        @:bypassAccessor this.dir = dir4;
        var aTarget3: Entity = this.aTarget;
        var value10: Float = -(aTarget3 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) * cast(inf2.props.move, Float);
        var value11: Float = -cast(inf2.props.height, Float);
        if (this.life > 0 && !this.destroyed) {
            var value5: Int = (value10 > 0.0 ? 1 : -1);
            var value12: Float = 0.5 + (this.dx + this.bdx + (value10 < 0.0 ? -value10 : value10)) * 5.0;
            if (this.get_pf() == null) {
                value9 = 0.0;
            } else {
                var value13: Float = this.cx + this.xr;
                if (value5 == -1) {
                    left2 = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                var value14: Float = value13 - left2;
                value9 = (value14 < 0.0 ? -value14 : value14);
            }
            if (value12 < value9) {
                this.bump(value10, value11, true);
            }
        }
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        return;
    };
    }

    public function stompHit(inf: Rows.MobSkillRow, scx: Float, scy: Int): Void {
        var value: Float = scx - this.stompStart;
        var value2: Float = (inf.props.distance == null ? 1.0 : 1.0 - (value < 0.0 ? -value : value) / cast(inf.props.distance, Float));
        this._level.fx.khStomp((scx + 0.5) * 24.0, (scy + 1) * 24, 5840463, 16204843, null, null);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/stomp_char3.wav", hxd.res.Sound) : hxd.res.Sound), scx * 24.0, scy * 24, null, null, null);
        this._level.viewport.shakeS(0.0, 0.3, 1.0);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !(e1.cy + e1.yr < scy - (cast(inf.props.height, Float) - 1.0)) && scy >= e1.cy) {
                var value3: Float = (e1.cx + e1.xr) * 24.0 - scx * 24.0;
                if ((value3 < 0.0 ? -value3 : value3) <= 48.0 && !e1.cd._hasSetF(1386217472, cast(inf.props.effectCD, Float) * e1.cd.baseFps, false)) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    a.addTag(7);
                    a.addTag(9);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        var dir: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        e1.bump(dir * cast(inf.props.bump, Float), 0.3, null);
                    }
                    if (Std.is(e1, en.Hero)) {
                        (cast e1 : en.Hero).cancelMainSkills(null);
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
            var inf = super.getOldSkillInfos("shieldCharge");
            super.removeAllAffects(15);
            if (this.delayedVolte == null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var spotK: Int = 17;
                var n: Int;
                n = this.cx + this.dir + this.cy * levelMap.wid;
                var flag: Bool;
                if (n >= levelMap.fastSpots.length) {
                    flag = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap.fastSpots[n];
                    if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
                }
                var flag2: Bool;
                if (!flag) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK2: Int = 17;
                    var n2: Int;
                    n2 = this.cx + this.dir * 2 + this.cy * levelMap2.wid;
                    if (n2 >= levelMap2.fastSpots.length) {
                        flag2 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap2.fastSpots[n2];
                        if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag2 = true; } else { flag2 = false; }
                    }
                } else {
                    flag2 = true;
                }
                var flag3: Bool;
                if (!flag2) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK3: Int = 17;
                    var n3: Int;
                    n3 = this.cx + this.dir + (this.cy - 1) * levelMap3.wid;
                    if (n3 >= levelMap3.fastSpots.length) {
                        flag3 = false;
                    } else {
                        var fastSpot3: SpotFlags;
                        fastSpot3 = levelMap3.fastSpots[n3];
                        if (fastSpot3 != null && (spotK3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << spotK3 != 0) { flag3 = true; } else { flag3 = false; }
                    }
                } else {
                    flag3 = true;
                }
                var flag4: Bool;
                if (!flag3) {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    var spotK4: Int = 17;
                    var n4: Int;
                    n4 = this.cx + this.dir * 2 + (this.cy - 1) * levelMap4.wid;
                    if (n4 >= levelMap4.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot4: SpotFlags;
                        fastSpot4 = levelMap4.fastSpots[n4];
                        if (fastSpot4 != null && (spotK4 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << spotK4 != 0) { flag4 = true; } else { flag4 = false; }
                    }
                } else {
                    flag4 = true;
                }
                var flag5: Bool;
                if (!flag4) {
                    if (super.get_pf() != null) {
                        var pf: Platform;
                        pf = super.get_pf();
                        var cx2: Int;
                        cx2 = this.cx;
                        var n5: Int = (this.dir == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2);
                        flag5 = n5 <= 1;
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = true;
                }
                if (flag5) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._unsetK(134217728);
                    this.dx /= 2.0;
                } else {
                    this.dx += cast(inf.props.speed, Float) * this.dir * super.getMoveSpeedMul();
                }
            }
            super.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var flag6: Bool;
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this)) {
                    var dir: Int;
                    dir = this.dir;
                    var dir3: Int = (e1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1));
                    if (dir == dir3) {
                        var value: Float;
                        value = (this.cx + this.xr) * 24.0 - (e1.cx + e1.xr) * 24.0;
                        flag6 = (value < 0.0 ? -value : value) <= 86.4;
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = false;
                }
                if (flag6 && e1.cy >= this.cy - 2 && e1.cy <= this.cy + 1) {
                    var eCd: tool.Cooldown = e1.cd;
                    if (!eCd._hasSetF(1887436800, cast(inf.props.effectCD, Float) * e1.cd.baseFps, false)) {
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                        tool.atk.AttackUtils.hit(a, e1);
                        if (a.isSuccess()) {
                            e1.setAffectS(8, cast(inf.props.duration, Float));
                            e1.bump(this.dir * 1.2, 0.0, null);
                        } else {
                            if (a.hitResult == HitResult.Block) {
                                e1.bump(this.dir * 0.6, 0.3, null);
                                super.cancelVelocities();
                                super.bump(-this.dir * 0.3, 0.0, null);
                                var cd3: tool.Cooldown;
                                cd3 = this.cd;
                                cd3._setF(1845493760, 0.1 * this.cd.baseFps, false);
                            }
                        }
                    } else {
                        if (e1.affects[3].length <= 0) {
                            e1.bump(this.dir * 0.4, 0.0, null);
                        }
                    }
                }
            }
            var aTarget: Entity = this.aTarget;
            var dir4: Int = (aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1));
            if (dir4 != this.dir) {
                var cd4: tool.Cooldown;
                cd4 = this.cd;
                var value2: Float;
                value2 = cast(inf.props.stayDuration, Float) * this.cd.baseFps;
                if (!cd4.fastCheck.exists(2071986176)) {
                    cd4._setF(2071986176, value2, false);
                }
            }
        } else {
            if (!this.cd.fastCheck.exists(134217728)) {
                super.setAffectResist(8, 0.0);
            }
        }
        if (!super.aiLocked() && this.spr.groupName == "stomp") {
            this.spr.get_anim().stopWithStateAnims();
        }
        var inf = super.getOldSkillInfos("stomp");
        var flag7: Bool;
        if (this.stompLeft == -1.0 && this.stompRight == -1.0) {
            flag7 = false;
        } else {
            var cd5: tool.Cooldown = this.cd;
            var value3: Float = cast(inf.props.tick, Float) * this.cd.baseFps;
            var flag8: Bool;
            if (cd5.fastCheck.exists(1384120320)) {
                flag8 = true;
            } else {
                cd5._setF(1384120320, value3, false);
                flag8 = false;
            }
            flag7 = !flag8;
        }
        if (flag7) {
            this.stompHit(inf, this.stompLeft, this.stompY);
            this.stompHit(inf, this.stompRight, this.stompY);
            if (this.stompLeft != -1.0) {
                this.stompLeft -= cast(inf.props.speed, Float);
                var hasColl: Bool;
                if (!(this.stompStart - cast(inf.props.distance, Float) >= this.stompLeft)) {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    var stompLeft2: Int;
                    stompLeft2 = Std.int(this.stompLeft);
                    var stompY2: Int;
                    stompY2 = this.stompY;
                    hasColl = levelMap5.hasColl(stompLeft2, stompY2);
                } else {
                    hasColl = true;
                }
                var flag9: Bool;
                if (!hasColl) {
                    var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                    var stompLeft3: Int;
                    stompLeft3 = Std.int(this.stompLeft);
                    var n6: Int;
                    n6 = this.stompY + 1;
                    flag9 = !(levelMap6.hasColl(stompLeft3, n6));
                } else {
                    flag9 = true;
                }
                if (flag9) {
                    this.stompLeft = -1.0;
                }
            }
            if (this.stompRight != -1.0) {
                this.stompRight += cast(inf.props.speed, Float);
                var hasColl2: Bool;
                if (!(this.stompRight >= this.stompStart + cast(inf.props.distance, Float))) {
                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                    var stompRight2: Int;
                    stompRight2 = Std.int(this.stompRight);
                    var stompY3: Int;
                    stompY3 = this.stompY;
                    hasColl2 = levelMap7.hasColl(stompRight2, stompY3);
                } else {
                    hasColl2 = true;
                }
                var flag10: Bool;
                if (!hasColl2) {
                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                    var stompRight3: Int;
                    stompRight3 = Std.int(this.stompRight);
                    var n7: Int;
                    n7 = this.stompY + 1;
                    flag10 = !(levelMap8.hasColl(stompRight3, n7));
                } else {
                    flag10 = true;
                }
                if (flag10) {
                    this.stompRight = -1.0;
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        switch (k) {
            case "dodgedCharge":
                var cd2: tool.Cooldown = this.cd;
                cd2._unsetK(134217728);
            case "toIdle":
                this.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.affects[96].length > 0) {
            if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
                this._level.fx.khFrontShieldCharge(this, 24.0, 16767232, 14104348);
            } else {
                this._level.fx.khFrontShield(this, 12.0, (super.isChargingSkill("shieldCharge") ? 16089098 : 3115216));
            }
        }
        if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760) && !this.cd._hasSetF(1876951040, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.khSparkTrail(this);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.KingsFinger.__eclids;
    }
}
