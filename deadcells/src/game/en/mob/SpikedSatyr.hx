// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class SpikedSatyr extends en.Mob {
    public static var __eclids: Array<Int> = [8361, 32068, 38538];

    public var spin: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "SpikedSatyr", dmgTier, lifeTier);
        this.hei = 52.800000000000004;
        this.radius = 18.240000000000002;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.SpikedSatyr {
        var e: en.mob.SpikedSatyr = new en.mob.SpikedSatyr(lvl, x, y, dmgTier, lifeTier);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var lib: SpriteLib = Assets.lib.get("atlas/satyrSpike.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.satyrSpike_n));
        this.spr.get_anim().registerStateAnim("roll", 12, null, () -> this.cd.has("rolling"));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n2: Int;
        var n3: Int;
        var flag2: Bool;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
            return !flag2;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.has("crouching"));
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var n2: Int;
        var n3: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag) {
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("defend", 2, null, () -> this.cd.has("defending") && this.delayedVolte == null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        {
            var groupAnim: AnimManager = this.spr.get_anim();
            var value = ["land"];
            var list: Array<String> = ["idle"];
            for (item in value) {
                for (item2 in list) {
                    groupAnim.registerTransition(item, item2, "rise", 1.0, false, null);
                }
            }
        }
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "chill", "idleChill", null, null, null);
        this.spr.get_anim().registerTransition("defend", "idle", "defendIdle", null, null, null);
        var n4: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var smoothSprite = null;
        var parentSprite: h2d.Object = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n4 == null) {
            n4 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSpin", n4);
        if (parentSprite != null) {
            parentSprite.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smoothSprite != null) {
            hSprite.smooth = smoothSprite;
        }
        this.spin = hSprite;
        this._level.scroller.addChildAt(this.spin, Const.DP_ROOM_MAIN_FX);
        var spin: HSprite = this.spin;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowOuterColor: Int = cast(this._infos.glowOuterColor, Int);
        var color: h3d.Vector = spin.color;
        var value2: Null<Float> = 1.0;
        if (value2 == null) {
            value2 = 1.0;
        }
        var color2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | glowOuterColor;
        color.x = (color2 >> 16 & 255) / 255.0;
        color.y = (color2 >> 8 & 255) / 255.0;
        color.z = (color2 & 255) / 255.0;
        color.w = (color2 >>> 24) / 255.0;
        var value3: Float = Math.random() * 0.09999999999999998;
        this.sprScaleX = this.sprScaleY = 0.9 + value3;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public function turnBackAt(e: Entity): Void {
        for (s in this.oldSkills) {
            if (s.chargeF > 0.0) {
                return;
            }
        }
        var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this._level.fx.wakeUp(this);
        super.getOldSkill("turnBack").prepare(null);
        var oldSkill: OldSkill = super.getOldSkill("turnBack");
        var value: Float = super.getOldSkillInfos("turnBack").charge - 0.5;
        if (oldSkill.chargeF > 0.0) {
            var value2: Float = oldSkill.chargeF - oldSkill.secToFrames(value);
            oldSkill.chargeF = (value2 > 1.0 ? value2 : 1.0);
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getEliteSkillInfos("aggressiveTeleport");
        var sfxRelease: hxd.res.Sound = hxd.Res.load(inf.sfxRelease).toSound();
        this.aggrTeleport.dynOnExecute = function(rtLiftedArg: Float): Void {
            ui.Console.ME.flags.exists("aggTel");
            this.setPosCase(this.btTarget.cx, this.btTarget.cy, null, null);
            var game: pr.Game = this._level.game;
            if (game.hero != null) {
                var heroLife: Int = this._level.game.hero.life;
                if (heroLife > 0) {
                    var gameHero2: en.Hero = this._level.game.hero;
                    var gameHeroX: Float = (gameHero2.cx + gameHero2.xr) * 24.0;
                    var dir: Int;
                    if ((this.btTarget.cx + 0.5) * 24.0 < gameHeroX) {
                        dir = 1;
                    } else {
                        var gameHero: en.Hero = this._level.game.hero;
                        if ((gameHero.cx + gameHero.xr) * 24.0 < (this.btTarget.cx + 0.5) * 24.0) {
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
                }
            }
            this._level.lAudio.playEventAt(sfxRelease, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            cd2.setF("land", this.getAiLockS() * 0.8 * cd3.baseFps, false);
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var pf: Platform = levelMap.platformGrid[this.cx + this.cy * levelMap.wid];
            if (pf != null && pf.wid <= 7) {
                var aggrTeleport2: OldSkill = this.aggrTeleport;
                var secToFrames2: Float = aggrTeleport2.secToFrames(inf.coolDown * 0.5 * (0.9 + Math.random() * 0.20000000000000007));
                aggrTeleport2.coolDownF = secToFrames2;
                aggrTeleport2.onSetCooldown(secToFrames2);
            } else {
                var aggrTeleport3: OldSkill = this.aggrTeleport;
                var secToFrames3: Float = aggrTeleport3.secToFrames(inf.coolDown * (0.8 + Math.random() * 0.3999999999999999));
                aggrTeleport3.coolDownF = secToFrames3;
                aggrTeleport3.onSetCooldown(secToFrames3);
            }
            this.interruptRunningEliteSkills();
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("roll");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk.addFrontRect(cast(inf4.props.distance, Float), 6.0, cast 4, null, null);
        atk.canUse = function(): Bool {
        var pf: Platform;
        var tooFar: Bool;
        if (!this.cd.has("defending") && this.get_pf() != null) {
            var arg0Dir: Int = this.dir;
            var absDiff: Float;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                var left: Int;
                if (arg0Dir == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            tooFar = absDiff >= 4.0;
        } else {
            tooFar = false;
        }
        return tooFar && this.get_mvWalk().curJump == null;
    };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16711680); };
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnChargeComplete = function(): Void {
                atk.playReleaseSfx(null, null);
                this.bump(this.dir * 0.2, -0.1, null);
                this.spr.get_anim().stopWithStateAnims();
                var cd2: tool.Cooldown = this.cd;
                cd2.setF("rolling", cast(inf4.props.duration, Float) * this.cd.baseFps, false);
                this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_satyr_roll_loop, this, 0.5, null, null).holdWhile(function(): Bool {
                if (!this.destroyed) {
                    return this.cd.has("rolling");
                }
                return false;
            }, true, (null : hxd.snd.Channel -> Void));
        };
        var inf4 = super.getOldSkillInfos("turnBack");
        var s: OldSkill = super.createOldSkill(inf4.id, null);
        s.useSoundsFromMob(inf4);
        s.dynOnExecute = function(inf: Float): Void {
            if (!this.moveBlocked()) {
                var this2: en.mob.SpikedSatyr = this;
                var dir3: Int = (this2.dir * -1 >= 0 ? 1 : -1);
                if (this2.onDirChange != null && this2.dir != dir3) {
                    this2.onDirChange(dir3);
                }
                @:bypassAccessor this2.dir = dir3;
                this.spr.get_anim().play("chillDefend", null, null);
                var cd2: tool.Cooldown = this.cd;
                cd2.setF("defending", cast(inf4.props.duration, Float) * this.cd.baseFps, false);
                s.playReleaseSfx(null, null);
            }
        };
        s.dynOnCharging = function(rtLiftedArg: Float): Void {
            if (this.moveBlocked()) {
                s.interrupt();
                return;
            }
            var chargeF2: Float = s.chargeF;
            var framesToSec: Float = (chargeF2 > 0.0 ? s.framesToSec(s.chargeF) : 0.0);
            if (framesToSec <= Const.value0("MobAttackAnnounce") && !this.cd.hasSetF("turnAnnounce", this.cd.baseFps, false)) {
                this._level.fx.attackAnnounce(this);
            }
        };
        s.setTimers(inf4.charge, inf4.coolDown, null);
        s.dynOnChargeStart = function(): Void {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("turnAnnounce");
            this.spr.get_anim().play("chill", null, null).loop(null);
            s.playChargeSfx(null, null);
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("jumpBack");
        var s = super.createOldSkill(inf2.id, null);
        s.useSoundsFromMob(inf2);
        s.dynOnExecute = (this_) -> {
        this.spr.get_anim().stopWithStateAnims();
        this.get_mvWalk().hJump(-this.dir * cast(inf2.props.distance, Float), 0.6, 1.4, false);
        s.playReleaseSfx(null, null);
        return;
    };
        s.dynOnChargeStart = () -> {
        this.spr.get_anim().play("stun", null, null).loop(null);
        s.playChargeSfx(null, null);
        return;
    };
        s.setTimers(inf2.charge, inf2.coolDown, null);
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("jumpOver");
        var s2: OldSkill = super.createOldSkill(inf3.id, null);
        s2.useSoundsFromMob(inf3);
        s2.dynOnExecute = (inf) -> {
        this.spr.get_anim().stopWithStateAnims();
        this.get_mvWalk().hJump(this.dir * cast(inf3.props.distance, Float), 2.4, 1.6, false);
        this.disableRepellingForS(1.0, null);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("defending", 1.7 * this.cd.baseFps, false);
        this.lockAiS(1.7);
        s2.playReleaseSfx(null, null);
        return;
    };
        s2.dynOnChargeStart = () -> {
        this.spr.get_anim().play("stun", null, null).loop(null);
        s2.playChargeSfx(null, null);
        return;
    };
        s2.setTimers(inf3.charge, inf3.coolDown, null);
    }

    public override function dispose(): Void {
        super.dispose();
        var spin: HSprite = this.spin;
        if (spin != null && spin.parent != null) {
            spin.parent.removeChild(spin);
        }
        this.spin = null;
    }

    public override function aiLocked(): Bool {
        if (!super.aiLocked() && !this.cd.has("defending")) {
            return this.cd.has("rolling");
        }
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "rolling") {
            this.stopRoll(true, null);
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (this.cd.has("rolling")) {
            this.stopRoll(true, -this.dir);
            this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_satyr_roll_hit, this, cast 1, null, null);
        }
    }

    public function stopRoll(turnBack: Bool, bumpDir: Null<Int> = 0): Void {
        if (!this.cd.has("rolling")) {
            return;
        }
        if (turnBack) {
            var self = this;
            var dir: Int = (self.dir * -1 >= 0 ? 1 : -1);
            if (self.onDirChange != null && self.dir != dir) {
                self.onDirChange(dir);
            }
            @:bypassAccessor self.dir = dir;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("rolling");
        super.setAffectS(8, (bumpDir != 0 ? 0.6 : 0.4));
        if (bumpDir != 0) {
            this._level.viewport.shakeS(0.8, 0.4, 0.5);
            super.bump(cast(bumpDir, Int) * 0.3, -0.25, null);
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var flag: Bool;
        if (!a.hasAnyTag([13, 18, 7, 12, 30]) && (a.hasTag(18) || a.source != null && Std.is(a.source, en.Hero) && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource: Entity = a.source;
            var dir2: Int = this.dir;
            var dir: Int = (aSource == null ? this.dir : ((aSource.cx + aSource.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            flag = dir2 != dir;
        } else {
            flag = false;
        }
        if (flag && !this.cd.has("rolling")) {
            if (this._level.game.hero != null && this._level.game.hero.inventory.hasItem("P_Backpack_Melee") && this._level.game.hero.inventory.hasWeaponInBackpack() && a.sourceWeapon != null && a.sourceWeapon.item == this._level.game.hero.inventory.getBackpackWeapon()) {
                return;
            }
            a.removeTag(1);
            var ar: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("spikes").power, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
            ar.addTag(9);
            tool.atk.AttackUtils.hit(ar, a.source);
            if (ar.isSuccess()) {
                a.source.bump(-this.dir * 0.06, 0.0, null);
            }
            super.lockAiS(1.0);
            if (this.delayedVolte != null) {
                super.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.move.stop();
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("defending", this.cd.baseFps, false);
        }
        var flag2: Bool;
        if (a.source != null && (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29))) {
            var aSource2: Entity = a.source;
            var dir3: Int = this.dir;
            var dir4: Int = (aSource2 == null ? this.dir : ((aSource2.cx + aSource2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            flag2 = dir3 == dir4;
        } else {
            flag2 = false;
        }
        if (flag2 && super.get_mvWalk().curJump == null && !super.moveBlocked() && !super.isUnconscious() && !this.cd.has("rolling") && super.getOldSkill("turnBack").isReady()) {
            super.interruptSkills();
            super.unlockAi();
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("defending");
            super.getOldSkill("turnBack").prepare(null);
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.has("defending")) {
            return;
        }
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag || super.get_pf() == null) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            if (this.aTarget.get_pf() == super.get_pf()) {
                var aTarget3: Entity;
                aTarget3 = this.aTarget;
                var dist: Float;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget3 == null) {
                        distSq = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var dx: Float;
                        dx = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var centerY: Float;
                        centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (dist <= 6.0) {
                    super.lookAtDelayed(this.aTarget);
                    this.move.stop();
                    var inRange: Bool;
                    if (!this.cd.has("defending") && !super.hasSkillCharging()) {
                        var aTarget4: Entity;
                        aTarget4 = this.aTarget;
                        var dist: Float;
                        if (aTarget4 == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (aTarget4 == null) {
                                distSq = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var dx: Float;
                                dx = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                                var centerY: Float;
                                centerY = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                                distSq = dx * dx + centerY * centerY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        inRange = dist <= 5.0;
                    } else {
                        inRange = false;
                    }
                    var flag3: Bool;
                    if (inRange) {
                        var aTarget5: Entity;
                        aTarget5 = this.aTarget;
                        var dir: Int;
                        dir = this.dir;
                        var dir3: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                        flag3 = dir == dir3;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
                        var aTarget6: Entity;
                        aTarget6 = this.aTarget;
                        var dir4: Int = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX: Float;
                            cellX = this.cx + this.xr;
                            var left: Int;
                            if (-dir4 == -1) {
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
                        var flag4: Bool;
                        if (absDiff <= 2.0) {
                            var aTarget2: Entity;
                            aTarget2 = this.aTarget;
                            var dir5: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                            var absDiff: Float;
                            if (super.get_pf() == null) {
                                absDiff = 0.0;
                            } else {
                                var cellX: Float;
                                cellX = this.cx + this.xr;
                                var left2: Int;
                                if (dir5 == -1) {
                                    left2 = super.get_pf().left;
                                } else {
                                    var pf2: Platform;
                                    pf2 = super.get_pf();
                                    left2 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var diff: Float;
                                diff = cellX - left2;
                                absDiff = (diff < 0.0 ? -diff : diff);
                            }
                            flag4 = absDiff >= 6.0;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            super.getOldSkill("jumpOver").prepare(null);
                        } else {
                            var aTarget7: Entity;
                            aTarget7 = this.aTarget;
                            var dir6: Int = (aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1));
                            var absDiff: Float;
                            if (super.get_pf() == null) {
                                absDiff = 0.0;
                            } else {
                                var cellX: Float;
                                cellX = this.cx + this.xr;
                                var left3: Int;
                                if (-dir6 == -1) {
                                    left3 = super.get_pf().left;
                                } else {
                                    var pf3: Platform;
                                    pf3 = super.get_pf();
                                    left3 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var diff: Float;
                                diff = cellX - left3;
                                absDiff = (diff < 0.0 ? -diff : diff);
                            }
                            if (absDiff > 2.0) {
                                super.getOldSkill("jumpBack").prepare(null);
                            }
                        }
                    }
                } else {
                    this.move.goto(this.aTarget.cx, this.aTarget.cy);
                }
            } else {
                var dx: Float;
                dx = this.cx - this.aTarget.cx;
                if ((dx < 0.0 ? -dx : dx) <= 4.0) {
                    this.move.stop();
                } else {
                    var aTarget8: Entity;
                    aTarget8 = this.aTarget;
                    var dir7: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                    var absDiff: Float;
                    if (super.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX: Float;
                        cellX = this.cx + this.xr;
                        var left4: Int;
                        if (dir7 == -1) {
                            left4 = super.get_pf().left;
                        } else {
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            left4 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var diff: Float;
                        diff = cellX - left4;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (absDiff <= 1.0) {
                        super.lookAtDelayed(this.aTarget);
                        super.reduceThreat(this.aTarget, (cast 3) * 2.0 / 30.0);
                    } else {
                        var move: tool.AutoMove;
                        move = this.move;
                        var pf5: Platform;
                        pf5 = super.get_pf();
                        var aTarget9: Entity;
                        aTarget9 = this.aTarget;
                        move.goto(((aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1)) == -1 ? pf5.left : pf5.left + pf5.wid - 1), super.get_pf().walkY);
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this.spr != null && this.nrmShader != null) {
            var anim: AnimManager = this.spr.get_anim();
            var anim2: AnimManager;
            if (!anim.destroyed && anim.stack.length > 0) {
                if (anim.stack[0].group != "idleChill") {
                    anim2 = this.spr.get_anim();
                    flag = !anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "chill";
                } else {
                    flag = true;
                }
            } else {
                anim2 = this.spr.get_anim();
                flag = !anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "chill";
            }
        } else {
            flag = false;
        }
        if (flag) {
            var spr: HSprite = this.spr;
            spr.scaleX *= -1.0;
            var nrmShaderScale__: h3d.Vector = this.nrmShader.scale;
            nrmShaderScale__.x = (this.dir < 0 ? 1.0 : -1.0);
            nrmShaderScale__.y = 1.0;
            nrmShaderScale__.z = 1.0;
            nrmShaderScale__.w = 1.0;
        }
        this.spin.set_visible(this.cd.has("rolling"));
        if (this.spin.visible) {
            var spin2: HSprite = this.spin;
            spin2.scaleX = 1.85;
            spin2.scaleY = 1.85;
            var spin3: HSprite = this.spin;
            spin3.scaleX *= -this.dir;
            var spin4: HSprite = this.spin;
            spin4.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
            var spin5: HSprite = this.spin;
            spin5.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei * 0.5;
            var value: Float = this.dx + this.bdx;
            var value2: Float = (value < 0.0 ? -value : value) * 2.0;
            this.spin.alpha = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            var spin6: HSprite = this.spin;
            var value3: Float = this.dx + this.bdx;
            var value4: Float = (value3 < 0.0 ? -value3 : value3) * 0.8 * this.dir * super.get_tmod();
            spin6.rotation += value4;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("rolling") && (super.moveBlocked() || super.isUnconscious())) {
            this.stopRoll(false, null);
        }
        if (this.cd.has("rolling")) {
            var flag: Bool;
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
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
            if (flag || this.cd.has("onGroundRecent")) {
                this.dx += this.dir * 0.3;
            }
            var inRange: Bool;
            if (super.get_pf() != null) {
                var dir: Int;
                dir = this.dir;
                var absDiff: Float;
                if (super.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var cellX: Float;
                    cellX = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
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
                inRange = absDiff <= 1.5;
            } else {
                inRange = false;
            }
            var noColl: Bool;
            if (inRange) {
                var pf2: Platform;
                pf2 = super.get_pf();
                if (this.dir == -1) {
                    var lMap2: LevelMap;
                    lMap2 = pf2.lMap;
                    var prevLeft: Int;
                    prevLeft = pf2.left - 1;
                    var walkY2: Int;
                    walkY2 = pf2.walkY;
                    if (!(lMap2.hasColl(prevLeft, walkY2))) {
                        var lMap3: LevelMap;
                        lMap3 = pf2.lMap;
                        var prevLeft: Int;
                        prevLeft = pf2.left - 1;
                        var belowWalkY: Int;
                        belowWalkY = pf2.walkY + 1;
                        noColl = !(lMap3.hasColl(prevLeft, belowWalkY));
                    } else {
                        noColl = false;
                    }
                } else {
                    var lMap4: LevelMap;
                    lMap4 = pf2.lMap;
                    var cx: Int;
                    cx = pf2.left + pf2.wid - 1 + 1;
                    var walkY3: Int;
                    walkY3 = pf2.walkY;
                    if (!(lMap4.hasColl(cx, walkY3))) {
                        var lMap5: LevelMap;
                        lMap5 = pf2.lMap;
                        var cx: Int;
                        cx = pf2.left + pf2.wid - 1 + 1;
                        var belowWalkY: Int;
                        belowWalkY = pf2.walkY + 1;
                        noColl = !(lMap5.hasColl(cx, belowWalkY));
                    } else {
                        noColl = false;
                    }
                }
            } else {
                noColl = false;
            }
            if (noColl) {
                var d: Float;
                d = 0.8;
                this.stopRoll(true, null);
                super.lockAiS(d);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2.setF("crouching", d * this.cd.baseFps, false);
            }
        }
        if (this.cd.has("rolling")) {
            if (this.affects[23].length <= 0) {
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
                    var flag4: Bool;
                    if (e2.canBeHitBy(this)) {
                        var dist: Float;
                        if (e2 == null) {
                            dist = 99999.0;
                        } else {
                            var xPx: Float;
                            xPx = (this.cx + this.xr) * 24.0;
                            var centerY: Float;
                            centerY = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                            var eX: Float;
                            eX = (e2.cx + e2.xr) * 24.0;
                            var eCenterY: Float;
                            eCenterY = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                            dist = Math.sqrt((xPx - eX) * (xPx - eX) + (centerY - eCenterY) * (centerY - eCenterY));
                        }
                        flag4 = dist <= this.radius + e2.radius;
                    } else {
                        flag4 = false;
                    }
                    if (flag4 && !this.cd.has("rollHit" + e2.__uid)) {
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("roll").power, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                        tool.atk.AttackUtils.hit(a, e2);
                        if (a.isSuccess()) {
                            var dir3: Int = (e2 == null ? this.dir : ((e2.cx + e2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                            e2.bump(dir3 * 0.3, 0.0, null);
                        }
                        if (a.hitResult != HitResult.Miss && !Std.is(e2, en.PerfectDodgeCollision)) {
                            var dir4: Int = (e2 == null ? this.dir : ((e2.cx + e2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                            this.stopRoll(true, -dir4);
                            this._level.lAudio.playEventOn(hxd.Res.sfx.enm.enm_satyr_roll_hit, this, cast 1, null, null);
                            break;
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.SpikedSatyr.__eclids;
    }
}
