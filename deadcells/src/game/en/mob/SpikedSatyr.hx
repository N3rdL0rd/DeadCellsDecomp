// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.__ClosureCtx_14132;
import tool.Cooldown.__ClosureCtx_14137;
import tool.Cooldown.__ClosureCtx_14140;
import tool.Cooldown.__ClosureCtx_14142;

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
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/satyrSpike.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/satyrSpike_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("roll", 12, null, () -> this.cd.fastCheck.exists(595591168));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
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
        this.spr.get_anim().registerStateAnim("stun", 9, null, () -> this.cd.fastCheck.exists(555745280));
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var get2: LevelMap;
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
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 4, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("defend", 2, null, () -> this.cd.fastCheck.exists(2113929216) && this.delayedVolte == null);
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
        var n5: Int = Std.int(cast(value2, Float) * 255.0) << 24 | glowOuterColor;
        color.x = (n5 >> 16 & 255) / 255.0;
        color.y = (n5 >> 8 & 255) / 255.0;
        color.z = (n5 & 255) / 255.0;
        color.w = (n5 >>> 24) / 255.0;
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
                    var value: Float = (gameHero2.cx + gameHero2.xr) * 24.0;
                    var dir: Int;
                    if ((this.btTarget.cx + 0.5) * 24.0 < value) {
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
            cd2._setF(65011712, this.getAiLockS() * 0.8 * cd3.baseFps, false);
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
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("roll");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        atk.addFrontRect(cast(inf1.props.distance, Float), 6.0, cast 4, null, null);
        atk.canUse = function(): Bool {
        var pf: Platform;
        var flag: Bool;
        if (!this.cd.fastCheck.exists(2113929216) && this.get_pf() != null) {
            var arg0Dir: Int = this.dir;
            var value2: Float;
            if (this.get_pf() == null) {
                value2 = 0.0;
            } else {
                var value3: Float = this.cx + this.xr;
                var left: Int;
                if (arg0Dir == -1) {
                    left = this.get_pf().left;
                } else {
                    pf = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value4: Float = value3 - left;
                value2 = (value4 < 0.0 ? -value4 : value4);
            }
            flag = value2 >= 4.0;
        } else {
            flag = false;
        }
        return flag && this.get_mvWalk().curJump == null;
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
                cd2._setF(595591168, cast(inf1.props.duration, Float) * this.cd.baseFps, false);
                this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_satyr_roll_loop.wav", hxd.res.Sound); }) : hxd.res.Sound), this, 0.5, null, null).holdWhile(function(): Bool {
                if (!this.destroyed) {
                    return this.cd.fastCheck.exists(595591168);
                }
                return false;
            }, true, (null : hxd.snd.Channel -> Void));
        };
        var inf1 = super.getOldSkillInfos("turnBack");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.useSoundsFromMob(inf1);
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
                cd2._setF(2113929216, cast(inf1.props.duration, Float) * this.cd.baseFps, false);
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
            if (framesToSec <= 0.32 && !this.cd._hasSetF(2116026368, this.cd.baseFps, false)) {
                this._level.fx.attackAnnounce(this);
            }
        };
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.dynOnChargeStart = function(): Void {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(2116026368);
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
        var s1: OldSkill = super.createOldSkill(inf3.id, null);
        s1.useSoundsFromMob(inf3);
        s1.dynOnExecute = (inf) -> {
        this.spr.get_anim().stopWithStateAnims();
        this.get_mvWalk().hJump(this.dir * cast(inf3.props.distance, Float), 2.4, 1.6, false);
        this.disableRepellingForS(1.0, null);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(2113929216, 1.7 * this.cd.baseFps, false);
        this.lockAiS(1.7);
        s1.playReleaseSfx(null, null);
        return;
    };
        s1.dynOnChargeStart = () -> {
        this.spr.get_anim().play("stun", null, null).loop(null);
        s1.playChargeSfx(null, null);
        return;
    };
        s1.setTimers(inf3.charge, inf3.coolDown, null);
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
        if (!super.aiLocked() && !this.cd.fastCheck.exists(2113929216)) {
            return this.cd.fastCheck.exists(595591168);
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
        if (this.cd.fastCheck.exists(595591168)) {
            this.stopRoll(true, -this.dir);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_satyr_roll_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, cast 1, null, null);
        }
    }

    public function stopRoll(turnBack: Bool, bumpDir: Null<Int> = 0): Void {
        if (!this.cd.fastCheck.exists(595591168)) {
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
        cd2._unsetK(595591168);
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
        if (flag && !this.cd.fastCheck.exists(595591168)) {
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
            cd2._setF(2113929216, this.cd.baseFps, false);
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
        if (flag2 && super.get_mvWalk().curJump == null && !super.moveBlocked() && !super.isUnconscious() && !this.cd.fastCheck.exists(595591168) && super.getOldSkill("turnBack").isReady()) {
            super.interruptSkills();
            super.unlockAi();
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(2113929216);
            super.getOldSkill("turnBack").prepare(null);
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.fastCheck.exists(2113929216)) {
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
                var value: Float;
                if (aTarget3 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget3 == null) {
                        value2 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value3: Float;
                        value3 = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var value4: Float;
                        value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget3.cy + aTarget3.yr - roundtripScale * aTarget3.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (value <= 6.0) {
                    super.lookAtDelayed(this.aTarget);
                    this.move.stop();
                    var flag2: Bool;
                    if (!this.cd.fastCheck.exists(2113929216) && !super.hasSkillCharging()) {
                        var aTarget4: Entity;
                        aTarget4 = this.aTarget;
                        var value5: Float;
                        if (aTarget4 == null) {
                            value5 = 99999.0;
                        } else {
                            var value6: Float;
                            if (aTarget4 == null) {
                                value6 = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var value7: Float;
                                value7 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                                var value8: Float;
                                value8 = this.cy + this.yr - roundtripScale * this.hei - (aTarget4.cy + aTarget4.yr - roundtripScale * aTarget4.hei);
                                value6 = value7 * value7 + value8 * value8;
                            }
                            value5 = Math.sqrt(value6);
                        }
                        flag2 = value5 <= 5.0;
                    } else {
                        flag2 = false;
                    }
                    var flag3: Bool;
                    if (flag2) {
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
                        var value9: Float;
                        if (super.get_pf() == null) {
                            value9 = 0.0;
                        } else {
                            var value10: Float;
                            value10 = this.cx + this.xr;
                            var left: Int;
                            if (-dir4 == -1) {
                                left = super.get_pf().left;
                            } else {
                                var pf: Platform;
                                pf = super.get_pf();
                                left = pf.left + pf.wid - 1 + 1;
                            }
                            var value11: Float;
                            value11 = value10 - left;
                            value9 = (value11 < 0.0 ? -value11 : value11);
                        }
                        var flag4: Bool;
                        if (value9 <= 2.0) {
                            var aTarget2: Entity;
                            aTarget2 = this.aTarget;
                            var dir5: Int = (aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1));
                            var value12: Float;
                            if (super.get_pf() == null) {
                                value12 = 0.0;
                            } else {
                                var value13: Float;
                                value13 = this.cx + this.xr;
                                var left2: Int;
                                if (dir5 == -1) {
                                    left2 = super.get_pf().left;
                                } else {
                                    var pf2: Platform;
                                    pf2 = super.get_pf();
                                    left2 = pf2.left + pf2.wid - 1 + 1;
                                }
                                var value14: Float;
                                value14 = value13 - left2;
                                value12 = (value14 < 0.0 ? -value14 : value14);
                            }
                            flag4 = value12 >= 6.0;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            super.getOldSkill("jumpOver").prepare(null);
                        } else {
                            var aTarget7: Entity;
                            aTarget7 = this.aTarget;
                            var dir6: Int = (aTarget7 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget7.cx + aTarget7.xr) * 24.0 ? -1 : 1));
                            var value15: Float;
                            if (super.get_pf() == null) {
                                value15 = 0.0;
                            } else {
                                var value16: Float;
                                value16 = this.cx + this.xr;
                                var left3: Int;
                                if (-dir6 == -1) {
                                    left3 = super.get_pf().left;
                                } else {
                                    var pf3: Platform;
                                    pf3 = super.get_pf();
                                    left3 = pf3.left + pf3.wid - 1 + 1;
                                }
                                var value17: Float;
                                value17 = value16 - left3;
                                value15 = (value17 < 0.0 ? -value17 : value17);
                            }
                            if (value15 > 2.0) {
                                super.getOldSkill("jumpBack").prepare(null);
                            }
                        }
                    }
                } else {
                    this.move.goto(this.aTarget.cx, this.aTarget.cy);
                }
            } else {
                var value18: Float;
                value18 = this.cx - this.aTarget.cx;
                if ((value18 < 0.0 ? -value18 : value18) <= 4.0) {
                    this.move.stop();
                } else {
                    var aTarget8: Entity;
                    aTarget8 = this.aTarget;
                    var dir7: Int = (aTarget8 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget8.cx + aTarget8.xr) * 24.0 ? -1 : 1));
                    var value19: Float;
                    if (super.get_pf() == null) {
                        value19 = 0.0;
                    } else {
                        var value20: Float;
                        value20 = this.cx + this.xr;
                        var left4: Int;
                        if (dir7 == -1) {
                            left4 = super.get_pf().left;
                        } else {
                            var pf4: Platform;
                            pf4 = super.get_pf();
                            left4 = pf4.left + pf4.wid - 1 + 1;
                        }
                        var value21: Float;
                        value21 = value20 - left4;
                        value19 = (value21 < 0.0 ? -value21 : value21);
                    }
                    if (value19 <= 1.0) {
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
        this.spin.set_visible(this.cd.fastCheck.exists(595591168));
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
        if (this.cd.fastCheck.exists(595591168) && (super.moveBlocked() || super.isUnconscious())) {
            this.stopRoll(false, null);
        }
        if (this.cd.fastCheck.exists(595591168)) {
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
            if (flag || this.cd.fastCheck.exists(39845888)) {
                this.dx += this.dir * 0.3;
            }
            var flag2: Bool;
            if (super.get_pf() != null) {
                var dir: Int;
                dir = this.dir;
                var value: Float;
                if (super.get_pf() == null) {
                    value = 0.0;
                } else {
                    var value2: Float;
                    value2 = this.cx + this.xr;
                    var left: Int;
                    if (dir == -1) {
                        left = super.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = super.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value3: Float;
                    value3 = value2 - left;
                    value = (value3 < 0.0 ? -value3 : value3);
                }
                flag2 = value <= 1.5;
            } else {
                flag2 = false;
            }
            var flag3: Bool;
            if (flag2) {
                var pf2: Platform;
                pf2 = super.get_pf();
                if (this.dir == -1) {
                    var lMap2: LevelMap;
                    lMap2 = pf2.lMap;
                    var n2: Int;
                    n2 = pf2.left - 1;
                    var walkY2: Int;
                    walkY2 = pf2.walkY;
                    if (!(lMap2.hasColl(n2, walkY2))) {
                        var lMap3: LevelMap;
                        lMap3 = pf2.lMap;
                        var n3: Int;
                        n3 = pf2.left - 1;
                        var n4: Int;
                        n4 = pf2.walkY + 1;
                        flag3 = !(lMap3.hasColl(n3, n4));
                    } else {
                        flag3 = false;
                    }
                } else {
                    var lMap4: LevelMap;
                    lMap4 = pf2.lMap;
                    var n5: Int;
                    n5 = pf2.left + pf2.wid - 1 + 1;
                    var walkY3: Int;
                    walkY3 = pf2.walkY;
                    if (!(lMap4.hasColl(n5, walkY3))) {
                        var lMap5: LevelMap;
                        lMap5 = pf2.lMap;
                        var n6: Int;
                        n6 = pf2.left + pf2.wid - 1 + 1;
                        var n7: Int;
                        n7 = pf2.walkY + 1;
                        flag3 = !(lMap5.hasColl(n6, n7));
                    } else {
                        flag3 = false;
                    }
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                var d: Float;
                d = 0.8;
                this.stopRoll(true, null);
                super.lockAiS(d);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(555745280, d * this.cd.baseFps, false);
            }
        }
        if (this.cd.fastCheck.exists(595591168)) {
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
                    var e1: Entity;
                    e1 = e.next();
                    var flag4: Bool;
                    if (e1.canBeHitBy(this)) {
                        var value4: Float;
                        if (e1 == null) {
                            value4 = 99999.0;
                        } else {
                            var value5: Float;
                            value5 = (this.cx + this.xr) * 24.0;
                            var value6: Float;
                            value6 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                            var value7: Float;
                            value7 = (e1.cx + e1.xr) * 24.0;
                            var value8: Float;
                            value8 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            value4 = Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8));
                        }
                        flag4 = value4 <= this.radius + e1.radius;
                    } else {
                        flag4 = false;
                    }
                    if (flag4 && !this.cd.fastCheck.exists(421527552 | (e1.__uid & 2097151))) {
                        var a: tool.atk.AttackData;
                        a = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("roll").power, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
                        tool.atk.AttackUtils.hit(a, e1);
                        if (a.isSuccess()) {
                            var dir3: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                            e1.bump(dir3 * 0.3, 0.0, null);
                        }
                        if (a.hitResult != HitResult.Miss && !Std.is(e1, en.PerfectDodgeCollision)) {
                            var dir4: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                            this.stopRoll(true, -dir4);
                            var audioTmp = this._level.lAudio;
                            var loaderTmp = hxd.Res.get_loader();
                            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/enm/enm_satyr_roll_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, cast 1, null, null);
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
