// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class LeapingDuelyst extends en.Mob {
    public static var __eclids: Array<Int> = [15405, 32068, 38538];

    public var longJumpHitArea: tool.Area;
    public var curLongJumpPower: Dynamic;
    public var dodge: OldSkill;
    public var dodgeDist: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "LeapingDuelyst", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        super.setAffectResist(23, 0.5);
        super.setAffectResist(46, 0.5);
        super.setAffectResist(133, 0.15);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.LeapingDuelyst {
        var e: en.mob.LeapingDuelyst = new en.mob.LeapingDuelyst(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/leapingDuelyst.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.leapingDuelyst_n));
        this.spr.get_anim().registerStateAnim("jumpAtk", 11, null, () -> this.cd.has("jumping"));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var levelMap3: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("land", 2, null, () -> this.dodge != null && this.dodge.chargeF > 0.0);
        this.spr.get_anim().registerStateAnim("walk", 1, 1.5, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("jump1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(cast(inf.props.distance, Float) + 3.0, 3.0, null, null, null);
        atk.canUseOn = (e) -> this.get_pf() != null && e.get_pf() == this.get_pf();
        atk.dynOnExecute = function(value: Float): Void {
            var power: Dynamic = this.getOldSkillInfos("jump1").power;
            this.curLongJumpPower = power;
            this.spr.get_anim().stopWithStateAnims();
            this._level.fx.jumpFrom((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 16711680);
            var fx: HParticle = this._level.fx.playAnimOld("fxAirDash", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 1, 0.5, cast 1, false);
            fx.a = 0.4;
            var fxT: h2d.Tile = fx.t;
            fxT.dx = -Std.int(0.5 * fxT.width);
            fxT.dy = -Std.int(0.7 * fxT.height);
            fx.animXr = 0.5;
            fx.animYr = 0.7;
            this.get_mvWalk().hJump(this.dir * (cast(inf.props.distance, Float) + 3.0), 1.2, 2.5, false);
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("jumping", this.cd.baseFps, false);
            atk.playReleaseSfx(null, null);
        };
        atk.dynOnChargeStart = () -> {
        atk.playChargeSfx(null, null);
        this.spr.get_anim().play("jumpAtkLoad", null, null).loop(null);
        return;
    };
        this.longJumpHitArea = new tool.Area(24.0, null);
        this.longJumpHitArea.setRelativePos(this, this.longJumpHitArea.widPx / 24.0 * 24.0 * 0.5, 0.0);
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("jump2");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk3.addFrontCircle(inf4.radius, false, null);
        atk3.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk3.playChargeSfx(null, null);
        if (ui.Console.ME.flags.exists("area")) {
            var flag: Null<Bool> = true;
            if (flag == null) {
                flag = false;
            }
            if (cast(flag, Bool)) {
                for (area in atk3.areas) {
                    var me: pr.Game = pr.Game.ME;
                    var curLevel: pr.Level = me.curLevel;
                    me.curLevel.fx.debugArea(area, 16711680);
                }
            } else {
                if (atk3.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk3.chargeArea, 16711680);
                }
            }
        }
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var value3: Float;
        var absDiff2: Float;
        var left2: Int;
        this.cancelVelocities();
        this.spr.get_anim().play("atk", null, null);
        atk3.playReleaseSfx(null, null);
        var propsBump: Null<Float> = inf4.props.bump;
        var dir2: Int = this.dir;
        if (this.get_pf() == null) {
            absDiff = 0.0;
        } else {
            var cellX: Float = this.cx + this.xr;
            if (dir2 == -1) {
                left = this.get_pf().left;
            } else {
                var pf: Platform = this.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var diff: Float = cellX - left;
            absDiff = (diff < 0.0 ? -diff : diff);
        }
        if (absDiff <= 1.0) {
            value3 = 0.0;
        } else {
            var dir3: Int = this.dir;
            if (this.get_pf() == null) {
                absDiff2 = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (dir3 == -1) {
                    left2 = this.get_pf().left;
                } else {
                    var pf2: Platform = this.get_pf();
                    left2 = pf2.left + pf2.wid - 1 + 1;
                }
                var diff: Float = cellX - left2;
                absDiff2 = (diff < 0.0 ? -diff : diff);
            }
            value3 = (absDiff2 <= 2.0 ? 0.5 : 1.0);
        }
        var pow: Float = cast(propsBump, Float) * value3;
        this.shortCautiousJump(this.dir, cast(inf4.props.distance, Float), null);
        return;
    };
        atk3.dynOnExecute = (inf) -> {
        var e: tool.Team.TeamIterator;
        var cdInst: tool.Cooldown.ToolCdInst;
        if (ui.Console.ME.flags.exists("area")) {
            var flag3: Null<Bool> = true;
            if (flag3 == null) {
                flag3 = false;
            }
            if (cast(flag3, Bool)) {
                for (area2 in atk3.areas) {
                    var me3: pr.Game = pr.Game.ME;
                    var curLevel: pr.Level = me3.curLevel;
                    me3.curLevel.fx.debugArea(area2, 16711680);
                }
            } else {
                if (atk3.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk3.chargeArea, 16711680);
                }
            }
        }
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (e.life > 0 && !e.destroyed) {
                var this2: en.mob.LeapingDuelyst = this;
                if (e.canBeHitBy(this2) && atk3.getTouchingAreaFor(e) != null) {
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf4.power, null, e);
                    if (a.isSuccess()) {
                        var bump: Float = cast(inf4.props.bump, Float) * this.dir;
                        e.bump(bump, 0.0, null);
                    }
                }
            }
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("allowJump3", 0.5 * this.cd.baseFps, false);
        this._level.fx.playEnmAnim("fxAtkLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk3.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("jump3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "jump3";
        }
        var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        this.queueAttack(downcast, false, null);
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("jump3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.addFrontCircle(inf2.radius, false, null);
        atk2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        if (!this.moveBlocked()) {
            this.lookAt(this.aTarget);
        }
        atk2.playChargeSfx(null, null);
        if (ui.Console.ME.flags.exists("area")) {
            var flag2: Null<Bool> = true;
            if (flag2 == null) {
                flag2 = false;
            }
            if (cast(flag2, Bool)) {
                for (area3 in atk2.areas) {
                    var me2: pr.Game = pr.Game.ME;
                    var curLevel: pr.Level = me2.curLevel;
                    me2.curLevel.fx.debugArea(area3, 16711680);
                }
            } else {
                if (atk2.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk2.chargeArea, 16711680);
                }
            }
        }
        return;
    };
        atk2.dynOnAttackAnim = () -> {
        var absDiff: Float;
        var left: Int;
        var value3: Float;
        var absDiff2: Float;
        var left2: Int;
        this.cancelVelocities();
        this.spr.get_anim().play("atk", null, null);
        atk2.playReleaseSfx(null, null);
        var propsBump: Null<Float> = inf2.props.bump;
        var dir2: Int = this.dir;
        if (this.get_pf() == null) {
            absDiff = 0.0;
        } else {
            var cellX: Float = this.cx + this.xr;
            if (dir2 == -1) {
                left = this.get_pf().left;
            } else {
                var pf: Platform = this.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var diff: Float = cellX - left;
            absDiff = (diff < 0.0 ? -diff : diff);
        }
        if (absDiff <= 1.0) {
            value3 = 0.0;
        } else {
            var dir3: Int = this.dir;
            if (this.get_pf() == null) {
                absDiff2 = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (dir3 == -1) {
                    left2 = this.get_pf().left;
                } else {
                    var pf2: Platform = this.get_pf();
                    left2 = pf2.left + pf2.wid - 1 + 1;
                }
                var diff: Float = cellX - left2;
                absDiff2 = (diff < 0.0 ? -diff : diff);
            }
            value3 = (absDiff2 <= 2.0 ? 0.5 : 1.0);
        }
        var pow: Float = cast(propsBump, Float) * value3;
        this.shortCautiousJump(this.dir, cast(inf2.props.distance, Float), null);
        return;
    };
        atk2.dynOnExecute = (inf) -> {
        var e: tool.Team.TeamIterator;
        if (ui.Console.ME.flags.exists("area")) {
            var flag3: Null<Bool> = true;
            if (flag3 == null) {
                flag3 = false;
            }
            if (cast(flag3, Bool)) {
                for (area2 in atk2.areas) {
                    var me3: pr.Game = pr.Game.ME;
                    var curLevel: pr.Level = me3.curLevel;
                    me3.curLevel.fx.debugArea(area2, 16711680);
                }
            } else {
                if (atk2.chargeArea != null) {
                    pr.Game.ME.curLevel.fx.debugArea(atk2.chargeArea, 16711680);
                }
            }
        }
        this._level.fx.playEnmAnim("fxAtkLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, cast 1, atk2.getCastSpeed(), null);
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (e.life > 0 && !e.destroyed) {
                var this3: en.mob.LeapingDuelyst = this;
                if (e.canBeHitBy(this3) && atk2.getTouchingAreaFor(e) != null) {
                    var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e);
                    if (a.isSuccess()) {
                        var bump: Float = cast(inf2.props.bump, Float) * this.dir;
                        e.bump(bump, 0.0, null);
                    }
                }
            }
        }
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("dodge");
        this.dodgeDist = cast(inf3.props.distance, Float);
        this.dodge = super.createOldSkill(inf3.id, null);
        this.dodge.setTimers(inf3.charge, inf3.coolDown, null);
        this.dodge.useSoundsFromMob(inf3);
        this.dodge.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.ToolCdInst;
        if (!this.moveBlocked()) {
            var dir: Int = (-cast(this.dodge.data, Int) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
        this.disableRepellingForS(1.0, true);
        this.shortCautiousJump(cast(this.dodge.data, Int), this.dodgeDist, null);
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.setF("dodging", 2.0 * this.cd.baseFps, false);
        this.leaveGrenade();
        this.dodge.playReleaseSfx(null, null);
    };
    }

    public function leaveGrenade(): Void {
        var bdir: Int = this.dir;
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("grenade");
        var g: en.gr.EnemyGrenade = new en.gr.EnemyGrenade(this);
        g.init();
        var gSpr: HSprite = g.spr;
        var pivot: SpritePivot;
                gSpr.set(null, "duelystBomb");
        g.cd.setF("gTimer", cast(inf.props.triggerDelay, Float) * g.cd.baseFps, false);
        g.throwFree(this.dir * 0.1, -0.3);
        this._level.lAudio.playEventAt(hxd.Res.load(inf.sfxRelease).toSound(), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        g.onTrigger = () -> {
        var e: tool.Team.TeamIterator;
        var flag: Bool;
        var levelMap: LevelMap;
        var flag2: Bool;
        var flag3: Bool;
        var levelMap2: LevelMap;
        var flag4: Bool;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var flag5: Bool;
        var n: Int;
        var levelMap5: LevelMap;
        var flag6: Bool;
        var fastSpot: LevelMap;
        var levelMap6: LevelMap;
        var flag8: Bool;
        var n3: Int;
        var flag9: Bool;
        var levelMap7: LevelMap;
        var flag10: Bool;
        var fastSpot2: LevelMap;
        var levelMap8: LevelMap;
        var lib3: Bool;
        var n4: Int;
        var levelMap9: LevelMap;
        var flag12: Bool;
        var levelMap10: LevelMap;
        var levelMap11: LevelMap;
        var flag13: Bool;
        var n5: Int;
        var groupName: ((Int, Int) -> Bool);
        var dist: Float;
        var flag14: Bool;
        var inf2: Rows.MobSkillRow;
        var props2: Rows.MobSkillRowProps;
        var inf3: Rows.MobSkillRow;
        var props3: Rows.MobSkillRowProps;
        var power2: Float;
        var value2: Float;
        var dist2: Float;
        var distSq: Float;
        this._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, inf.radius * 24.0, 16711680, 2154421);
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            if (e.canBeHitBy(g)) {
        var sightOneWay: Bool = false;
        var sightSpot: Null<Int> = null;
        var lib2: Entity = g;
        var doorBlocked: Bool;
        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
            var doorMap: LevelMap = (g._level == null ? null : g._level.map);
            var doorCx: Int = e.cx;
            var doorCy: Int = e.cy;
            doorBlocked = doorMap.hasColl(doorCx, doorCy);
        } else {
            doorBlocked = false;
        }
        if (doorBlocked) {
            flag3 = g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
        } else {
        var gCx: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
        var gCenterCy: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (sightSpot != null) {
            var n10: Int = gCx;
            var n11: Int = gCenterCy;
            var n2: Int = eCx;
            var n12: Int = eCenterCy;
            var levelMap12: LevelMap = (lib2._level == null ? null : lib2._level.map);
            var levelMap13: LevelMap;
            var flag7: Bool;
            if (!(gCx >= 0 && gCx < levelMap12.wid && gCenterCy >= 0 && gCenterCy < levelMap12.hei) || levelMap12.hasColl(gCx, gCenterCy) && levelMap12.collisions[gCx + gCenterCy * levelMap12.wid] & 4 == 0) {
                if (sightOneWay) {
                    levelMap13 = (lib2._level == null ? null : lib2._level.map);
                    flag7 = gCx >= 0 && gCx < levelMap13.wid && gCenterCy >= 0 && gCenterCy < levelMap13.hei && (levelMap13.collisions[gCx + gCenterCy * levelMap13.wid] & 8 != 0 && (!(levelMap13.hasColl(gCx, gCenterCy + 1)) || ({ var rtIndex = gCenterCy - 1; gCx >= 0 && gCx < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[gCx + (rtIndex) * levelMap13.wid] & 512 != 0; })));
                } else {
                    flag7 = false;
                }
            } else {
                flag7 = true;
            }
            var flag15: Bool;
            if (!flag7) {
                var levelMap14: LevelMap = (lib2._level == null ? null : lib2._level.map);
                var sightSpot2: Int;
                sightSpot2 = cast(sightSpot, Int);
                var cellIdx: Int;
                cellIdx = gCx + gCenterCy * levelMap14.wid;
                if (cellIdx >= levelMap14.fastSpots.length) {
                    flag15 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap14.fastSpots[cellIdx];
                    if (fastSpot != null && (sightSpot2 > 31 ? fastSpot.high : fastSpot.low) & 1 << sightSpot2 != 0) { flag15 = true; } else { flag15 = false; }
                }
            } else {
                flag15 = true;
            }
            var flag16: Bool;
            if (flag15) {
                var levelMap15: LevelMap = (lib2._level == null ? null : lib2._level.map);
                var levelMap16: LevelMap;
                var flag11: Bool;
                if (!(eCx >= 0 && eCx < levelMap15.wid && eCenterCy >= 0 && eCenterCy < levelMap15.hei) || levelMap15.hasColl(eCx, eCenterCy) && levelMap15.collisions[eCx + eCenterCy * levelMap15.wid] & 4 == 0) {
                    if (sightOneWay) {
                        levelMap16 = (lib2._level == null ? null : lib2._level.map);
                        flag11 = eCx >= 0 && eCx < levelMap16.wid && eCenterCy >= 0 && eCenterCy < levelMap16.hei && (levelMap16.collisions[eCx + eCenterCy * levelMap16.wid] & 8 != 0 && (!(levelMap16.hasColl(eCx, eCenterCy + 1)) || ({ var rtIndex = eCenterCy - 1; eCx >= 0 && eCx < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[eCx + (rtIndex) * levelMap16.wid] & 512 != 0; })));
                    } else {
                        flag11 = false;
                    }
                } else {
                    flag11 = true;
                }
                var flag17: Bool;
                if (!flag11) {
                    var levelMap17: LevelMap = (lib2._level == null ? null : lib2._level.map);
                    var sightSpot3: Int;
                    sightSpot3 = cast(sightSpot, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap17.wid;
                    if (cellIdx >= levelMap17.fastSpots.length) {
                        flag17 = false;
                    } else {
                        var fastSpot3: SpotFlags;
                        fastSpot3 = levelMap17.fastSpots[cellIdx];
                        if (fastSpot3 != null && (sightSpot3 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << sightSpot3 != 0) { flag17 = true; } else { flag17 = false; }
                    }
                } else {
                    flag17 = true;
                }
                flag16 = !flag17;
            } else {
                flag16 = true;
            }
            if (flag16) {
                flag3 = false;
            } else {
            var diff: Int = eCenterCy - gCenterCy;
            var diff2: Int = eCx - gCx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag18: Bool = absDiff > absDiff2;
            if (flag18) {
                n10 = gCenterCy;
                n11 = gCx;
                n2 = eCenterCy;
                n12 = eCx;
            }
            if (n2 < n10) {
                var n19: Int;
                n19 = n10;
                n10 = n2;
                n2 = n19;
                var n20: Int;
                n20 = n11;
                n11 = n12;
                n12 = n20;
            }
            var diff3: Int = n2 - n10;
            var diff4: Int = n12 - n11;
            var absDiff3: Int = Math.floor(((diff4 < 0 ? -diff4 : diff4) : Int));
            var n24: Int = Math.floor(diff3 / 2.0);
            var n25: Int = n11;
            var n26: Int = (n11 < n12 ? 1 : -1);
            var flag19: Bool = true;
            if (flag18) {
                for (i in n10...n2 + 1) {
                    var levelMap18: LevelMap = (lib2._level == null ? null : lib2._level.map);
                    var levelMap19: LevelMap;
                    var flag20: Bool;
                    if (!(n25 >= 0 && n25 < levelMap18.wid && i >= 0 && i < levelMap18.hei) || (n25 >= 0 && n25 < levelMap18.wid && i >= 0 && i < levelMap18.hei ? levelMap18.collisions[n25 + i * levelMap18.wid] & 1 != 0 : true) && levelMap18.collisions[n25 + i * levelMap18.wid] & 4 == 0) {
                        if (sightOneWay) {
                            levelMap19 = (lib2._level == null ? null : lib2._level.map);
                            flag20 = n25 >= 0 && n25 < levelMap19.wid && i >= 0 && i < levelMap19.hei && (levelMap19.collisions[n25 + i * levelMap19.wid] & 8 != 0 && (!(levelMap19.hasColl(n25, i + 1)) || ({ var rtIndex = i - 1; n25 >= 0 && n25 < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[n25 + (rtIndex) * levelMap19.wid] & 512 != 0; })));
                        } else {
                            flag20 = false;
                        }
                    } else {
                        flag20 = true;
                    }
                    var flag21: Bool;
                    if (!flag20) {
                        var levelMap20: LevelMap = (lib2._level == null ? null : lib2._level.map);
                        var sightSpot4: Int;
                        sightSpot4 = cast(sightSpot, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap20.wid;
                        if (cellIdx >= levelMap20.fastSpots.length) {
                            flag21 = false;
                        } else {
                            var fastSpot2: SpotFlags;
                            fastSpot2 = levelMap20.fastSpots[cellIdx];
                            if (fastSpot2 != null && (sightSpot4 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << sightSpot4 != 0) { flag21 = true; } else { flag21 = false; }
                        }
                    } else {
                        flag21 = true;
                    }
                    if (!flag21) {
                        flag19 = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff3;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            } else {
                for (i2 in n10...n2 + 1) {
                    var levelMap21: LevelMap = (lib2._level == null ? null : lib2._level.map);
                    var levelMap22: LevelMap;
                    var flag22: Bool;
                    if (!(i2 >= 0 && i2 < levelMap21.wid && n25 >= 0 && n25 < levelMap21.hei) || (i2 >= 0 && i2 < levelMap21.wid && n25 >= 0 && n25 < levelMap21.hei ? levelMap21.collisions[i2 + n25 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[i2 + n25 * levelMap21.wid] & 4 == 0) {
                        if (sightOneWay) {
                            levelMap22 = (lib2._level == null ? null : lib2._level.map);
                            flag22 = i2 >= 0 && i2 < levelMap22.wid && n25 >= 0 && n25 < levelMap22.hei && (levelMap22.collisions[i2 + n25 * levelMap22.wid] & 8 != 0 && (!(levelMap22.hasColl(i2, n25 + 1)) || ({ var rtIndex = n25 - 1; i2 >= 0 && i2 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[i2 + (rtIndex) * levelMap22.wid] & 512 != 0; })));
                        } else {
                            flag22 = false;
                        }
                    } else {
                        flag22 = true;
                    }
                    var flag23: Bool;
                    if (!flag22) {
                        var levelMap23: LevelMap = (lib2._level == null ? null : lib2._level.map);
                        var sightSpot5: Int;
                        sightSpot5 = cast(sightSpot, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap23.wid;
                        if (cellIdx >= levelMap23.fastSpots.length) {
                            flag23 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap23.fastSpots[cellIdx];
                            if (fastSpot4 != null && (sightSpot5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << sightSpot5 != 0) { flag23 = true; } else { flag23 = false; }
                        }
                    } else {
                        flag23 = true;
                    }
                    if (!flag23) {
                        flag19 = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff3;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            }
            flag3 = flag19;
            }
        } else {
        var n31: Int = gCx;
        var n32: Int = gCenterCy;
        var n33: Int = eCx;
        var n34: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (sightOneWay ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
        if (!(isPositionEmptyWithoutOneWay(gCx, gCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            flag3 = false;
        } else {
        var diff: Int = eCenterCy - gCenterCy;
        var diff2: Int = eCx - gCx;
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
        var flag24: Bool = absDiff > absDiff2;
        if (flag24) {
            n31 = gCenterCy;
            n32 = gCx;
            n33 = eCenterCy;
            n34 = eCx;
        }
        if (n33 < n31) {
            var n39: Int = n31;
            n31 = n33;
            n33 = n39;
            var n40: Int = n32;
            n32 = n34;
            n34 = n40;
        }
        var diff3: Int = n33 - n31;
        var diff4: Int = n34 - n32;
        var absDiff3: Int = Math.floor(((diff4 < 0 ? -diff4 : diff4) : Int));
        var n44: Int = Math.floor(diff3 / 2.0);
        var n45: Int = n32;
        var n46: Int = (n32 < n34 ? 1 : -1);
        var flag25: Bool = true;
        if (flag24) {
            for (i3 in n31...n33 + 1) {
                if (!isPositionEmptyWithoutOneWay(n45, i3)) {
                    flag25 = false;
                    break;
                }
                var diff: Int;
                diff = n44 - absDiff3;
                n44 = diff;
                if (diff < 0) {
                    n45 += n46;
                    n44 += diff3;
                }
            }
        } else {
            for (i4 in n31...n33 + 1) {
                if (!isPositionEmptyWithoutOneWay(i4, n45)) {
                    flag25 = false;
                    break;
                }
                var diff: Int;
                diff = n44 - absDiff3;
                n44 = diff;
                if (diff < 0) {
                    n45 += n46;
                    n44 += diff3;
                }
            }
        }
        flag3 = flag25;
        }
        }
        }
            } else {
                flag3 = false;
            }
            if (flag3) {
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var enemyGrenade: en.gr.EnemyGrenade = g;
                    var cx5: Float = enemyGrenade.cx;
                    var enemyGrenade2: en.gr.EnemyGrenade = g;
                    var value5: Float = (cx5 + enemyGrenade2.xr) * 24.0;
                    var enemyGrenade3: en.gr.EnemyGrenade = g;
                    var cy5: Float = enemyGrenade3.cy;
                    var enemyGrenade4: en.gr.EnemyGrenade = g;
                    var value6: Float = (cy5 + enemyGrenade4.yr) * 24.0;
                    var enemyGrenade5: en.gr.EnemyGrenade = g;
                    var value7: Float = value6 - enemyGrenade5.hei * 0.5;
                    var e1Cx7: Float = e.cx;
                    var value8: Float = (e1Cx7 + e.xr) * 24.0;
                    var e1Cy7: Float = e.cy;
                    var value9: Float = (e1Cy7 + e.yr) * 24.0;
                    var value10: Float = e.hei * 0.5;
                    dist = Math.sqrt((value5 - value8) * (value5 - value8) + (value7 - (value9 - value10)) * (value7 - (value9 - value10)));
                }
                var e1Radius: Float = e.radius;
                var inf4: Rows.MobSkillRow = inf;
                flag14 = dist <= e1Radius + inf4.radius * 24.0;
            } else {
                flag14 = false;
            }
            if (flag14) {
                var this2: en.mob.LeapingDuelyst = this;
                var inf5: Rows.MobSkillRow = inf;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this2, inf5.power, null);
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    inf2 = inf;
                    props2 = inf2.props;
                    e.bump(cast(inf2.props.bump, Float) * bdir, -0.2, null);
                    inf3 = inf;
                    props3 = inf3.props;
                    e.setAffectS(8, cast(inf3.props.duration, Float));
                }
            }
        }
        var radius: Float = inf.radius;
        var power: Dynamic = inf.power;
        var rangeRng: libs.Rand = null;
        var rangeDeterministic: Bool = false;
        if (power == null) {
            power2 = 0.0;
        } else {
            switch (Type.typeof(power)) {
                case TInt, TFloat:
                    power2 = cast(power, Float);
                case TBool:
                    power2 = (cast(power, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var power3: Array<Float> = power;
                    var rng: libs.Rand = rangeRng;
                    var det: Bool = rangeDeterministic;
                    if (power3.length == 1) {
                        if (det || Cdb.NO_RANDOM) {
                            power2 = power3[0];
                        } else {
                            var first: Float = power3[0];
                            var spread: Float;
                            if (rng == null) {
                                spread = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var nextSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                                rng.seed = nextSeed;
                                spread = 0.9 + ((Std.int(nextSeed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var rolled: Float = first * spread;
                            power2 = (Type.typeof(power3[0]) == Type.ValueType.TInt ? Std.int((rolled > 0.0 ? rolled + 0.5 : (rolled < 0.0 ? rolled - 0.5 : 0.0))) : rolled);
                        }
                    } else if (det) {
                        power2 = (power3[0] + power3[1]) * 0.5;
                    } else if (rng == null) {
                        var low: Float = power3[0];
                        var high: Float = power3[1];
                        power2 = low + Math.random() * (high - low);
                    } else {
                        var base: Float = power3[0];
                        var rolledSeed: Float = (rng.seed * 16807.0) % 2147483647.0;
                        rng.seed = rolledSeed;
                        power2 = base + ((Std.int(rolledSeed) & 1073741823) : Int) % 10007 / 10007.0 * (power3[1] - base);
                    }
                case TClass(String):
                    power2 = cast(Std.parseInt("0x" + (power == null ? null : Std.string(power)).substr(1, 999)), Int);
                default:
                    power2 = 0.0;
            }
        }
        if (!(0.0 >= power2) && g._level != null) {
            for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                if (listCurrentQuadElement == null) {
                    dist2 = 99999.0;
                } else {
                    if (listCurrentQuadElement == null) {
                        distSq = 99999.0;
                    } else {
                        var enemyGrenade6: en.gr.EnemyGrenade = g;
                        var cx7: Float = enemyGrenade6.cx;
                        var enemyGrenade7: en.gr.EnemyGrenade = g;
                        var value11: Float = cx7 + enemyGrenade7.xr;
                        var cx9: Float = listCurrentQuadElement.cx;
                        var value12: Float = value11 - (cx9 + listCurrentQuadElement.xr);
                        var enemyGrenade8: en.gr.EnemyGrenade = g;
                        var cy7: Float = enemyGrenade8.cy;
                        var enemyGrenade9: en.gr.EnemyGrenade = g;
                        var value13: Float = cy7 + enemyGrenade9.yr;
                        var enemyGrenade10: en.gr.EnemyGrenade = g;
                        var value14: Float = value13 - 0.020833333333333332 * enemyGrenade10.hei;
                        var cy9: Float = listCurrentQuadElement.cy;
                        var value15: Float = cy9 + listCurrentQuadElement.yr;
                        var value16: Float = value15 - 0.020833333333333332 * listCurrentQuadElement.hei;
                        distSq = value12 * value12 + (value14 - value16) * (value14 - value16);
                    }
                    dist2 = Math.sqrt(distSq);
                }
                if (dist2 < radius) {
                    var intensityFromDist: Float = g.getIntensityFromDist(listCurrentQuadElement, radius);
                    var baseDmg: Float = power2 * intensityFromDist;
                    if (power2 * intensityFromDist <= 0.0) {
                        continue;
                    }
                    var is2: Bool = true;
                    if (g.parent != null) {
                        var enemyGrenade11: en.gr.EnemyGrenade = g;
                        is2 = Std.is(enemyGrenade11.parent, en.Hero);
                    }
                    if (is2) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, baseDmg, null, listCurrentQuadElement);
                    }
                }
            }
        }
        return;
    };
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.has("jumping")) {
            this.spr.get_anim().play("land", null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("jumping");
            super.cancelVelocities();
        }
        if (this.cd.has("queueOnLand")) {
            var oldSkill: OldSkill = super.getOldSkill("jump2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "jump2";
            }
            super.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("queueOnLand");
        }
        if (this.cd.has("dodging")) {
            var cd4: tool.Cooldown = this.cd;
            cd4.unset("dodging");
            var d: Float = super.getOldSkillInfos("dodge").lockAiAfter;
            var cd5: tool.Cooldown = this.cd;
            cd5.setF("land", d * this.cd.baseFps, false);
            super.lockAiS(d);
        }
    }

    public override function behaviourAi(): Void {
        var absDiff: Float;
        var left: Int;
        var flag: Bool;
        var dist: Float;
        var distSq: Float;
        var flag2: Bool;
        var absDiff2: Float;
        var left2: Int;
        var flag3: Bool;
        var absDiff3: Float;
        var left3: Int;
        var tooFar: Bool;
        var value6: Float;
        var distSq2: Float;
        var flag5: Bool;
        super.behaviourAi();
        var unavailableSkill: tool.skill.OldMobSkill = null;
        var flag6: Bool = (this.queuedOldSkill == null ? false : unavailableSkill == null || this.queuedOldSkill.a == unavailableSkill);
        if (!flag6) {
            if (this.aTarget != null && this.dodge.isReady()) {
                var aTarget2: Entity = this.aTarget;
                var dir: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    if (-dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                flag = absDiff >= 3.0;
            } else {
                flag = false;
            }
            if (flag) {
                var aTarget3: Entity = this.aTarget;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    if (aTarget3 == null) {
                        distSq = 99999.0;
                    } else {
                        var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var roundtripScale:Float = 0.020833333333333332;
                        var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                flag2 = dist <= this.dodgeDist * 0.4;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var aTarget4: Entity = this.aTarget;
                var dodge2: OldSkill = this.dodge;
                dodge2.prepare(-(aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)));
            }
            if (this.aTarget != null && this.dodge.isReady()) {
                var aTarget5: Entity = this.aTarget;
                var dir2: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                if (super.get_pf() == null) {
                    absDiff2 = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    if (-dir2 == -1) {
                        left2 = super.get_pf().left;
                    } else {
                        var pf2: Platform = super.get_pf();
                        left2 = pf2.left + pf2.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left2;
                    absDiff2 = (diff < 0.0 ? -diff : diff);
                }
                flag3 = absDiff2 <= 3.0;
            } else {
                flag3 = false;
            }
            if (flag3) {
                var aTarget6: Entity = this.aTarget;
                var dir3: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                if (super.get_pf() == null) {
                    absDiff3 = 0.0;
                } else {
                    var cellX: Float = this.cx + this.xr;
                    if (dir3 == -1) {
                        left3 = super.get_pf().left;
                    } else {
                        var pf3: Platform = super.get_pf();
                        left3 = pf3.left + pf3.wid - 1 + 1;
                    }
                    var diff: Float = cellX - left3;
                    absDiff3 = (diff < 0.0 ? -diff : diff);
                }
                tooFar = absDiff3 >= this.dodgeDist;
            } else {
                tooFar = false;
            }
            if (tooFar) {
                var aTarget7: Entity = this.aTarget;
                if (aTarget7 == null) {
                    value6 = 99999.0;
                } else {
                    if (aTarget7 == null) {
                        distSq2 = 99999.0;
                    } else {
                        var dx: Float = this.cx + this.xr - (aTarget7.cx + aTarget7.xr);
                        var roundtripScale:Float = 0.020833333333333332;
                        var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (aTarget7.cy + aTarget7.yr - roundtripScale * aTarget7.hei);
                        distSq2 = dx * dx + centerY * centerY;
                    }
                    value6 = Math.sqrt(distSq2);
                }
                flag5 = value6 <= this.dodgeDist * 0.4;
            } else {
                flag5 = false;
            }
            if (flag5) {
                var aTarget8: Entity = this.aTarget;
                var dodge3: OldSkill = this.dodge;
                dodge3.prepare(((aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1)) : Int));
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("dodging") && !this.cd.hasSetF("dodgeFx", 0.06 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 7131810);
        }
        if (this.cd.has("jumping") && !this.cd.hasSetF("jumpFx", 0.06 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16711680);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("jumping")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("queueOnLand", 0.15 * this.cd.baseFps, false);
            var lastStablePt: tool.CPoint = this.lastStablePt;
            var cx2: Int = this.cx;
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundY: Int = levelMap.getGroundY(this.cx, this.cy);
            lastStablePt.cx = cx2;
            lastStablePt.cy = groundY;
            this._level.fx.tailLine(this, 16711680, 0.7, 3.0, null);
            if (super.isUnconscious() || super.moveBlocked()) {
                var cd3: tool.Cooldown;
                cd3 = this.cd;
                cd3.unset("jumping");
            }
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var flag: Bool;
                if (e2.life > 0 && !e2.destroyed) {
                    var longJumpHitArea: tool.Area;
                    longJumpHitArea = this.longJumpHitArea;
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
                            if (longJumpHitArea.isCircle) {
                                var value: Float;
                                if (longJumpHitArea.relativeTo == null) {
                                    value = longJumpHitArea.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = longJumpHitArea.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + longJumpHitArea.x * longJumpHitArea.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value >= (e2.cx + e2.xr) * 24.0 - e2.radius - longJumpHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value2 = longJumpHitArea.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = longJumpHitArea.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + longJumpHitArea.x * longJumpHitArea.relativeTo.dir;
                                    }
                                    flag2 = value2 < (e2.cx + e2.xr) * 24.0 + e2.radius + longJumpHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value3: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value3 = longJumpHitArea.y;
                                    } else {
                                        if (longJumpHitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = longJumpHitArea.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - longJumpHitArea.relativeTo.hei * 0.5 + longJumpHitArea.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = longJumpHitArea.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + longJumpHitArea.y;
                                        }
                                    }
                                    flag3 = value3 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - longJumpHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value4: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value4 = longJumpHitArea.y;
                                    } else {
                                        if (longJumpHitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = longJumpHitArea.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - longJumpHitArea.relativeTo.hei * 0.5 + longJumpHitArea.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = longJumpHitArea.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + longJumpHitArea.y;
                                        }
                                    }
                                    flag = value4 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + longJumpHitArea.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value5: Float;
                                if (longJumpHitArea.relativeTo == null) {
                                    value5 = longJumpHitArea.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = longJumpHitArea.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + longJumpHitArea.x * longJumpHitArea.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value5 >= (e2.cx + e2.xr) * 24.0 - e2.radius - longJumpHitArea.widPx * 0.5) {
                                    var value6: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value6 = longJumpHitArea.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = longJumpHitArea.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + longJumpHitArea.x * longJumpHitArea.relativeTo.dir;
                                    }
                                    flag4 = value6 < (e2.cx + e2.xr) * 24.0 + e2.radius + longJumpHitArea.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value7: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value7 = longJumpHitArea.y;
                                    } else {
                                        if (longJumpHitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = longJumpHitArea.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - longJumpHitArea.relativeTo.hei * 0.5 + longJumpHitArea.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = longJumpHitArea.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + longJumpHitArea.y;
                                        }
                                    }
                                    flag5 = value7 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - longJumpHitArea.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value8: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value8 = longJumpHitArea.y;
                                    } else {
                                        if (longJumpHitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = longJumpHitArea.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - longJumpHitArea.relativeTo.hei * 0.5 + longJumpHitArea.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = longJumpHitArea.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + longJumpHitArea.y;
                                        }
                                    }
                                    flag = value8 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + longJumpHitArea.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (longJumpHitArea.isCircle) {
                                var value9: Float;
                                if (longJumpHitArea.relativeTo == null) {
                                    value9 = longJumpHitArea.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = longJumpHitArea.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + longJumpHitArea.x * longJumpHitArea.relativeTo.dir;
                                }
                                var value10: Float;
                                if (longJumpHitArea.relativeTo == null) {
                                    value10 = longJumpHitArea.y;
                                } else {
                                    if (longJumpHitArea.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = longJumpHitArea.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - longJumpHitArea.relativeTo.hei * 0.5 + longJumpHitArea.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = longJumpHitArea.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + longJumpHitArea.y;
                                    }
                                }
                                var eX: Float;
                                eX = (e2.cx + e2.xr) * 24.0;
                                var eCenterY: Float;
                                eCenterY = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                                flag = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (longJumpHitArea.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (longJumpHitArea.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value13: Float;
                                if (longJumpHitArea.relativeTo == null) {
                                    value13 = longJumpHitArea.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = longJumpHitArea.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + longJumpHitArea.x * longJumpHitArea.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if ((e2.cx + e2.xr) * 24.0 >= value13 - longJumpHitArea.widPx * 0.5 - e2.radius * 0.75) {
                                    var value14: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value14 = longJumpHitArea.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = longJumpHitArea.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + longJumpHitArea.x * longJumpHitArea.relativeTo.dir;
                                    }
                                    flag6 = (e2.cx + e2.xr) * 24.0 < value14 + longJumpHitArea.widPx * 0.5 + e2.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value15: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value15 = longJumpHitArea.y;
                                    } else {
                                        if (longJumpHitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = longJumpHitArea.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - longJumpHitArea.relativeTo.hei * 0.5 + longJumpHitArea.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = longJumpHitArea.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + longJumpHitArea.y;
                                        }
                                    }
                                    flag7 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= value15 - longJumpHitArea.heiPx * 0.5 - e2.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value16: Float;
                                    if (longJumpHitArea.relativeTo == null) {
                                        value16 = longJumpHitArea.y;
                                    } else {
                                        if (longJumpHitArea.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = longJumpHitArea.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - longJumpHitArea.relativeTo.hei * 0.5 + longJumpHitArea.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = longJumpHitArea.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + longJumpHitArea.y;
                                        }
                                    }
                                    flag = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < value16 + longJumpHitArea.heiPx * 0.5 + e2.radius * 0.75;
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
                if (flag) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    var n: Int;
                    n = 1728053248 | (e2.__uid & 2097151);
                    var cdBaseFps: Float;
                    cdBaseFps = this.cd.baseFps;
                    var flag9: Bool;
                    if (cd4.fastCheck.exists(n)) {
                        flag9 = true;
                    } else {
                        cd4._setF(n, cdBaseFps, false);
                        flag9 = false;
                    }
                    flag8 = !flag9;
                } else {
                    flag8 = false;
                }
                if (flag8 && !super.moveBlocked()) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMobAndHit(this, this.curLongJumpPower, null, e2);
                    if (a.isSuccess()) {
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        cd5.unset("jumping");
                        var bump: Float;
                        bump = this.dir * cast(super.getOldSkillInfos("jump1").props.bump, Float);
                        e2.bump(bump, -0.04, null);
                    } else {
                        if (a.hitResult == HitResult.Block) {
                            var cd6: tool.Cooldown;
                            cd6 = this.cd;
                            cd6.unset("jumping");
                            super.get_mvWalk().cancelJump();
                            e2.bump(this.dir * 0.03, 0.0, null);
                        }
                    }
                }
            }
            if (!this.cd.has("jumping")) {
                this._level.fx.playEnmAnim("fxJumpAtkLandLeapingDuelyst", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, null, null, null);
                this.spr.get_anim().play("jumpAtkLand", null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.LeapingDuelyst.__eclids;
    }
}
