// This file has been completely decompiled.
package en.mob;

import level.LevelAudio;
import level.LevelAudio.Event;
import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;

class U28_Steal extends en.Mob {
    public static var __eclids: Array<Int> = [17725, 32068, 38538];

    public var jumpBack: OldSkill;
    public var jumpIn: OldSkill;
    public var runSkl: tool.skill.OldMobSkill;
    public var nextIsJumpBack: Bool = false;
    public var jumpInDir: Int = 0;
    public var comboHit: Bool = false;
    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleJump: tool.skill.mobSkill.TeleJump;
    public var onGoldPile: Bool = false;
    public var goldPile: en.inter.PileOfGold;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "U28_Steal", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.U28_Steal {
        var e: en.mob.U28_Steal = new en.mob.U28_Steal(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function init(): Void {
        super.init();
        this.getGoldPile();
    }

    public override function initGfx(): Void { super.initGfx(); var lib: SpriteLib = Assets.lib.get("atlas/guillainThief.atlas"); super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.guillainThief0_n)); this.spr.get_anim().registerStateAnim("fly", 12, null, function(): Bool { var onGround: Bool; if (this._level != null) { if ((this._level == null ? null : this._level.map) != null) { if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) { if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) { onGround = true; } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var m1: LevelMap = (this._level == null ? null : this._level.map); onGround = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0; } else { onGround = false; } } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var m2: LevelMap = (this._level == null ? null : this._level.map); onGround = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0; } else { onGround = false; } } else { onGround = false; } } else { onGround = false; } if (!onGround && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && this.cd.has("jump")) { return this.affects[8].length <= 0; } return false; }); this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool { var onGround: Bool; if (this._level != null) { if ((this._level == null ? null : this._level.map) != null) { if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) { if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) { onGround = true; } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var m1: LevelMap = (this._level == null ? null : this._level.map); onGround = this.cx >= 0 && this.cx < m1.wid && this.cy >= 0 && this.cy < m1.hei && m1.collisions[this.cx + this.cy * m1.wid] & 512 != 0; } else { onGround = false; } } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) { var m2: LevelMap = (this._level == null ? null : this._level.map); onGround = this.cx >= 0 && this.cx < m2.wid && this.cy >= 0 && this.cy < m2.hei && m2.collisions[this.cx + this.cy * m2.wid] & 512 != 0; } else { onGround = false; } } else { onGround = false; } } else { onGround = false; } var onLadder: Bool; if (!onGround) { onLadder = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab; } else { return false; } return !onLadder; }); this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15); this.spr.get_anim().registerStateAnim("frisk", 3, 0.8 + Math.random() * 0.3999999999999999, () -> this.onGoldPile); this.spr.get_anim().registerStateAnim("run", 2, null, () -> this.cd.has("run") && this.dx != 0.0, true); this.spr.get_anim().registerStateAnim("walk", 1, null, () -> this.isWalking() && this.queuedOldSkill == null, true); this.spr.get_anim().registerStateAnim("idle", 0, null, null, true); this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null); this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null); this.spr.get_anim().registerTransition("frisk", "idle", "friskIdle", null, null, null); this.spr.get_anim().onEnterFrame = function(f: Int) { var anim: AnimManager = this.spr.get_anim(); if (!anim.destroyed && anim.stack.length > 0) { if (anim.stack[0].group == "run" && (f == 3 || f == 9)) { this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_steal_step, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.getOldSkillInfos("run").props.height, null, null); } } }; }

    public function getGoldPile(): Void {
        for (pile in (cast this._level.entitiesByClass.get(43511) : Array<en.inter.PileOfGold>)) {
            var cx2: Float;
            cx2 = this.cx;
            var cy2: Float;
            cy2 = this.cy;
            var pileCx: Float;
            pileCx = pile.cx;
            var pileCy: Float;
            pileCy = pile.cy;
            if (Math.sqrt((cx2 - pileCx) * (cx2 - pileCx) + (cy2 - pileCy) * (cy2 - pileCy)) < 5.0) {
                super.lookAt(pile);
                this.goldPile = pile;
                this.onGoldPile = true;
                var lAudio: LevelAudio;
                lAudio = this._level.lAudio;
                var loadCache: hxd.res.Sound;
                loadCache = hxd.Res.sfx.enm.bank_steal_rummage;
                var goldPile2: en.inter.PileOfGold;
                goldPile2 = this.goldPile;
                var goldPile3: en.inter.PileOfGold;
                goldPile3 = this.goldPile;
                var s: Event;
                s = lAudio.playEventAt(loadCache, (goldPile2.cx + goldPile2.xr) * 24.0, (goldPile3.cy + goldPile3.yr) * 24.0 - goldPile3.hei * 0.5, null, null, null);
                s.holdWhile(function(): Bool {
        if (this.onGoldPile) {
            if (this.life > 0) {
                return !this.destroyed;
            }
            return false;
        }
        return false;
    }, true, (null : Null<(hxd.snd.Channel) -> Void>));
                return;
            }
        }
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.listAlikes = function(): Array<Entity> {
        var result: Array<Entity> = ([] : Array<Entity>);
        for (item in (cast this._level.entitiesByClass.get(17725) : Array<en.mob.U28_Steal>)) {
            result.push(item);
        }
        return result;
    };
        var teleJumpExec: ((Float) -> Void) = this.teleJump.dynOnExecute;
        this.teleJump.dynOnExecute = function(value: Float): Void {
            this.cancelChain();
            this.spr.get_anim().play("teleportStart", null, null).stopOnLastFrame();
            teleJumpExec(value);
        };
        var e: Rows.MobSkillRow = super.getOldSkillInfos("run");
        this.runSkl = super.createOldMobSkill(e);
        this.runSkl.dynOnChargeStart = function() {
        this.cancelChain();
        this.runSkl.playChargeSfx(null, function(): Bool {
        if (this.life > 0 && !this.destroyed && !this.isUnconscious()) {
            return this.cd.has("run");
        }
        return false;
        });
        var arg0ATarget: Entity = this.aTarget;
        this.jumpInDir = (arg0ATarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (arg0ATarget.cx + arg0ATarget.xr) * 24.0 ? -1 : 1));
        this.spr.get_anim().play("rage", null, null);
        this._level.fx.wakeUp(this);
        this.comboHit = false;
    };
        this.runSkl.dynOnExecute = function(value: Float): Void {
            this.cd.setF("run", e.coolDown * this.cd.baseFps, false);
            this.runSkl.playReleaseSfx(null, null);
            this._level.fx.dispShockWave(this.get_headX(), this.get_headY(), 24.0, cast 1, 0.15);
        };
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atkCCJump: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atkCCJump.addFrontCircle(inf.radius, false, null);
        atkCCJump.canUse = function(): Bool {
        if (!this.cd.has("run")) {
            return this.cd.has("jump");
        }
        return true;
    };
        atkCCJump.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atkCCJump.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA_fly", null, null);
        atkCCJump.playChargeSfx(null, null);
        return;
    };
        atkCCJump.dynOnChargeComplete = () -> {
        var absDiff: Float;
        var left: Int;
        this.cd.unset("run");
        this.cd.unset("jump");
        this.spr.get_anim().play("atkA", null, null);
        atkCCJump.playReleaseSfx(null, null);
        var bump: Float = cast(inf.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value4: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value4 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atkCCJump.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        return;
    };
        atkCCJump.dynOnTouchEntity = (e) -> {
        if (tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e).isSuccess() && Std.is(e, en.Hero)) {
            this.stealMoneyToHero(e, cast(inf.props.count, Int));
            this.comboHit = true;
            this.nextIsJumpBack = true;
        }
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("ccWithoutRun");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk.addFrontCircle(inf2.radius, false, null);
        atk.canUse = () -> {
        if (!this.cd.has("run") && !this.cd.has("jump")) {
            return atkCCJump.coolDownF == 0.0;
        }
        return false;
    };
        atk.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoadA", null, null).loop(null);
        atk.playChargeSfx(null, null);
        this._level.fx.attackAnnounceFree(this.get_headX(), this.get_headY(), this);
        return;
    };
        atk.dynOnChargeComplete = () -> {
        var absDiff: Float;
        var left: Int;
        this.cd.unset("run");
        this.cd.unset("jump");
        this.spr.get_anim().play("atkA", null, null);
        atk.playReleaseSfx(null, null);
        var bump: Float = cast(inf2.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value4: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value4 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("cc2");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc2";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        return;
    };
        atk.dynOnTouchEntity = (e) -> {
        if (tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, e).isSuccess() && Std.is(e, en.Hero)) {
            this.stealMoneyToHero(e, cast(inf2.props.count, Int));
            this.comboHit = true;
            this.nextIsJumpBack = true;
        }
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("cc2");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontCircle(inf3.radius, false, null);
        atk3.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atk3.dynOnChargeComplete = () -> {
        var absDiff: Float;
        var left2: Int;
        var bump: Float = cast(inf3.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value9: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left2 = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left2 = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left2;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value9 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk3.getCastSpeed(), null);
        var oldSkill: OldSkill = this.getOldSkill("cc3");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "cc3";
        }
        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
        return;
    };
        atk3.dynOnAttackAnim = () -> {
        this.spr.get_anim().play("atkB", null, null);
        atk3.playReleaseSfx(null, null);
        return;
    };
        atk3.dynOnTouchEntity = (e) -> {
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
        if (this.comboHit) {
            a.addTag(10);
        }
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess() && Std.is(e, en.Hero)) {
            this.comboHit = true;
            this.stealMoneyToHero(e, cast(inf3.props.count, Int));
            this.nextIsJumpBack = true;
        }
        return;
    };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("cc3");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk2.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        atk2.addFrontCircle(inf4.radius, false, null);
        atk2.dynOnChargeComplete = () -> {
        var absDiff: Float;
        var left3: Int;
        var flag: Bool;
        this.spr.get_anim().play("atkC", null, null);
        atk2.playReleaseSfx(null, null);
        var bump: Float = cast(inf4.props.bump, Float) * this.dir;
        if (this.life > 0 && !this.destroyed) {
            var signBump: Int = (bump > 0.0 ? 1 : -1);
            var value14: Float = 0.5 + (this.dx + this.bdx + (bump < 0.0 ? -bump : bump)) * 5.0;
            if (this.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var cellX: Float = this.cx + this.xr;
                if (signBump == -1) {
                    left3 = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left3 = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = cellX - left3;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value14 < absDiff) {
                this.bump(bump, 0.0, true);
            }
        }
        this._level.fx.playEnmAnim("guillainThiefAtkFx/fxGuillainThiefAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, atk2.getCastSpeed(), null);
        if (this.nextIsJumpBack) {
            if (this.aTarget != null) {
                if (!(0.0 < (this.jumpBack.chargeF : Float))) {
                    var cx2: Float = this.cx;
                    var cy2: Float = this.cy;
                    var aTargetCx: Float = this.aTarget.cx;
                    var aTargetCy: Float = this.aTarget.cy;
                    flag = Math.sqrt((cx2 - aTargetCx) * (cx2 - aTargetCx) + (cy2 - aTargetCy) * (cy2 - aTargetCy)) < 6.0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag) {
                var aTarget2: Entity = this.aTarget;
                this.jumpBack.prepare(-(aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)));
            }
        }
        return;
    };
        atk2.dynOnTouchEntity = (e) -> {
        var flag2: Bool;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
        if (this.comboHit) {
            a.addTag(7);
            a.addTag(8);
        }
        tool.atk.AttackUtils.hit(a, e);
        this.comboHit = false;
        if (a.isSuccess() && Std.is(e, en.Hero)) {
            this.stealMoneyToHero(e, cast(inf4.props.count, Int));
            if (this.aTarget != null) {
                if (!(0.0 < (this.jumpBack.chargeF : Float))) {
                    var cx2: Float = this.cx;
                    var cy2: Float = this.cy;
                    var aTargetCx: Float = this.aTarget.cx;
                    var aTargetCy: Float = this.aTarget.cy;
                    flag2 = Math.sqrt((cx2 - aTargetCx) * (cx2 - aTargetCx) + (cy2 - aTargetCy) * (cy2 - aTargetCy)) < 6.0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            if (flag2) {
                var aTarget2: Entity = this.aTarget;
                this.jumpBack.prepare(-(aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)));
            }
        }
        return;
    };
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("jumpOut");
        this.jumpBack = new OldSkill(inf5.id, this, (e) -> {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag3: Bool;
        flag3 = this.cd.has("tJumpLock") && this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && (this.dy : Float) == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var levelMap2: LevelMap = (this._level == null ? null : this._level.map); var cx: Int = this.cx; var cy: Int = this.cy; cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0; }));
        if (flag3) {
            return;
        }
        this._level.fx.dash(this, cast(this.jumpBack.data, Int), 7628951);
        this.get_mvWalk().cancelJump();
        this.get_mvWalk().hJump(cast(this.jumpBack.data, Int) * cast(inf5.props.move, Float), cast(inf5.props.height, Float), 3.0 / (cast(inf5.props.move, Float) / 5.0), true);
        this.jumpBack.playReleaseSfx(null, null);
        this.setAffectS(63, 0.6);
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = Math.ffloor(0.8 * this.cd.baseFps * 1000.0) / 1000.0;
        var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("wait"));
        if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
            if (frames <= 0.0 && toolCdInst != null) {
                if (toolCdInst != null) {
                    cd2.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    cd2.fastCheck.remove(toolCdInst.k);
                }
            } else {
                if (toolCdInst != null) {
                    toolCdInst.frames = frames;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(618659840, frames);
                    cd2.fastCheck.set(cd2.key("wait"), cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.cd.setF("jump", 0.8 * this.cd.baseFps, false);
        this.comboHit = false;
        this.nextIsJumpBack = false;
        return;
    });
        this.jumpBack.dynOnChargeComplete = function() {
        if (this.aTarget != null) {
            var arg0ATarget: Entity = this.aTarget;
            var dir: Int = ((arg0ATarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (arg0ATarget.cx + arg0ATarget.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
    };
        this.jumpBack.dynOnInterrupt = function(r: Float) {
        if (this.aTarget != null) {
            var arg0ATarget: Entity = this.aTarget;
            var dir2: Int = ((arg0ATarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (arg0ATarget.cx + arg0ATarget.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
        }
    };
        this.jumpBack.useSoundsFromMob(inf5);
        this.jumpBack.setTimers(inf5.charge, inf5.coolDown, null);
        var inf6: Rows.MobSkillRow = super.getOldSkillInfos("jumpIn");
        this.jumpIn = new OldSkill(inf6.id, this, (e) -> {
        var flag4: Bool;
        this.cd.unset("run");
        this.comboHit = false;
        if (this.aTarget != null) {
            var aTarget2: Entity = this.aTarget;
            flag4 = this.jumpInDir != (aTarget2 == null ? this.dir : ((this.cx + this.xr : Float) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1)) || Math.abs(this.cx - this.aTarget.cx) < 3.5;
        } else {
            flag4 = true;
        }
        if (flag4) {
            this.jumpIn.interrupt();
            return;
        }
        this.setAffectS(63, 0.6);
        this.cd.setF("jump", 0.8 * this.cd.baseFps, false);
        this._level.fx.dash(this, cast(this.jumpBack.data, Int), 7628951);
        this.get_mvWalk().cancelJump();
        var mvWalk: tool.mv.MobWalk = this.get_mvWalk();
        var aTarget3: Entity = this.aTarget;
        mvWalk.hJumpTo((aTarget3.cx + aTarget3.xr) * 24.0 + this.aTarget.dx * 144.0, cast(inf6.props.height, Float), cast(inf6.props.move, Float));
        this.jumpIn.playReleaseSfx(null, null);
        return;
    });
        this.jumpIn.dynOnInterrupt = function(_arg): Void { this.cancelChain(); };
        this.jumpIn.useSoundsFromMob(inf6);
        this.jumpIn.setTimers(inf6.charge, inf6.coolDown, null);
    }

    public override function getMoveSpeedMul(): Float {
        var speedMul: Float = 1.0;
        if (this.cd.has("run") && super.get_mvWalk().curJump == null) {
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            speedMul = cast(this._infos.props.speed, Float);
        } else {
            if (this.aTarget != null) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                speedMul = cast(this._infos.props.speed, Float) / 2.5;
            }
        }
        speedMul = (this.onGoldPile ? 0.0 : speedMul);
        return super.getMoveSpeedMul() * speedMul;
    }

    public function stealMoneyToHero(hero: Entity, count: Int): Void {
        if (hero._level.game.data.money == 0) {
            return;
        }
        var loosedGoldFact: Float = 0.0;
        if (hero._level.game.data.money < count) {
            loosedGoldFact = count / hero._level.game.data.money;
            (cast hero : en.Hero).substractMoney(hero._level.game.data.money);
        } else {
            loosedGoldFact = 1.0;
            (cast hero : en.Hero).substractMoney(count);
        }
        if (loosedGoldFact > 0.0) {
            var aTarget2: Entity = this.aTarget;
            var aTarget3: Entity = this.aTarget;
            var aTarget4: Entity = this.aTarget;
            this._level.fx.hitLooseGold((aTarget2.cx + aTarget2.xr) * 24.0, (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5, (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1)), Std.int(loosedGoldFact * 7.0), Std.int(loosedGoldFact * 20.0));
        }
    }

    public override function behaviourAi(): Void {
        if (this.cd.has("teleJumping") || this.cd.has("wait")) {
            return;
        }
        super.behaviourAi();
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var belowCy: Int = this.cy + 1;
            if (!(levelMap.hasColl(cx2, belowCy) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag && this.aTarget != null && this.cd.has("run") && !this.cd.has("jump") && !this.cd.has("tJumpLock")) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap3.getRoomAt(this.cx, this.cy);
            }
            var aTarget2: Entity = this.aTarget;
            var roomAt2: Room;
            if (aTarget2._level == null) {
                roomAt2 = null;
            } else {
                var levelMap4: LevelMap = (aTarget2._level == null ? null : aTarget2._level.map);
                roomAt2 = levelMap4.getRoomAt(aTarget2.cx, aTarget2.cy);
            }
            flag2 = roomAt == roomAt2;
        } else {
            flag2 = false;
        }
        var inRange: Bool;
        if (flag2) {
            var cx3: Float = this.cx;
            var cy4: Float = this.cy;
            var aTargetCx: Float = this.aTarget.cx;
            var cy5: Float = this.aTarget.cy;
            inRange = Math.sqrt((cx3 - aTargetCx) * (cx3 - aTargetCx) + (cy4 - cy5) * (cy4 - cy5)) < 7.0;
        } else {
            inRange = false;
        }
        if (inRange && Math.abs(this.cx - this.aTarget.cx) > 3.5) {
            var aTarget3: Entity = this.aTarget;
            var jumpIn: OldSkill = this.jumpIn;
            jumpIn.prepare(((aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1)) : Int));
        }
        var flag4: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        var flag5: Bool;
        if (flag4 && this.aTarget != null && this.aTarget.canBeDetected() && !super.moveBlocked() && !this.cd.has("tJumpLock") && this.teleJump.isReady()) {
            var aTarget4: Entity = this.aTarget;
            flag5 = aTarget4._level != null && (aTarget4._level == null ? null : aTarget4._level.map) != null && ((aTarget4._level == null ? null : aTarget4._level.map).hasColl(aTarget4.cx, aTarget4.cy + 1) && aTarget4.yr >= (aTarget4._level == null ? null : aTarget4._level.map).getGroundYr(aTarget4.cx, aTarget4.cy, aTarget4.xr, aTarget4.yr) && aTarget4.dy == 0.0 || !aTarget4.ignoreSlopes && Math.abs(aTarget4.dy) < 0.1 && ({ var slopeMap: LevelMap = (aTarget4._level == null ? null : aTarget4._level.map); var slopeX: Int = aTarget4.cx; var slopeY: Int = aTarget4.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag5 = false;
        }
        if (flag5 && this.aTarget.get_pf() != super.get_pf() && this._level.game.user.br_hasAggressiveMobs()) {
            this.teleJump.prepare(null);
        }
        var flag6: Bool;
        if (!this.cd.has("run") && !this.cd.has("tJumpLock")) {
            var flag7: Bool;
            if ((pr.Game.ME.curLevel == this._level) && (this._level.viewport != null)) {
                var viewport: Viewport = this._level.viewport;
                var cellX: Float = this.cx + this.xr;
                var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                var propsNear: Int = Std.int(cast(this._infos.props.near, Float));
                var value3: Float = cellX * 24.0 - viewport.x;
                if (((viewport.wid >> 1) + propsNear : Float) >= (value3 < 0.0 ? -value3 : value3)) {
                    var dy: Float = centerY - viewport.y;
                    flag7 = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + propsNear : Float);
                } else {
                    flag7 = false;
                }
            } else {
                flag7 = false;
            }
            var flag8: Bool;
            if (flag7) {
                flag8 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag8 = false;
            }
            flag6 = flag8 && !this.cd.has("land");
        } else {
            flag6 = false;
        }
        var tooFar: Bool;
        if (flag6) {
            var flag10: Bool;
            if ((!(0.0 < this.runSkl.chargeF)) && ((this.affects[8].length <= 0) && (this.affects[23].length <= 0 && this.aTarget != null))) {
                var aTarget5: Entity = this.aTarget;
                var dir: Int = (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1));
                flag10 = dir == this.dir;
            } else {
                flag10 = false;
            }
            var flag11: Bool;
            if (flag10 && this.aTarget.get_pf() == super.get_pf()) {
                var aTarget6: Entity = this.aTarget;
                var hasColl: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = this;
                if (Std.is(aTarget6, en.inter.Door) || Std.is(aTarget6, en.active.EtheralDoorSocle)) {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    var cx7: Int = aTarget6.cx;
                    var cy2: Int = aTarget6.cy;
                    hasColl = levelMap5.hasColl(cx7, cy2);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    flag11 = super.sightCheckCase(aTarget6.cx - 1, aTarget6.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget6.cx + 1, aTarget6.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var aTargetCx: Int = Std.int((aTarget6.cx + aTarget6.xr) * 24.0 / 24.0);
                    var aTargetCenterCy: Int = Std.int(((aTarget6.cy + aTarget6.yr) * 24.0 - aTarget6.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n6: Int = cx;
                        var n7: Int = centerCy;
                        var n8: Int = aTargetCx;
                        var n9: Int = aTargetCenterCy;
                        var levelMap6: LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = (this : Entity)._level.map;
                        }
                        var levelMap7: LevelMap;
                        var flag12: Bool;
                        if (!(cx >= 0 && cx < levelMap6.wid && centerCy >= 0 && centerCy < levelMap6.hei) || levelMap6.hasColl(cx, centerCy) && levelMap6.collisions[cx + centerCy * levelMap6.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (this : Entity)._level.map;
                                }
                                if ((cx >= 0 && cx < levelMap7.wid && centerCy >= 0 && centerCy < levelMap7.hei) && (levelMap7.collisions[cx + centerCy * levelMap7.wid] & 8 != 0)) {
                                    if (levelMap7.hasColl(cx, centerCy + 1)) {
                                        var rtIndex = centerCy - 1;
                                        flag12 = cx >= 0 && cx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[cx + (rtIndex) * levelMap7.wid] & 512 != 0;
                                    } else {
                                        flag12 = true;
                                    }
                                } else {
                                    flag12 = false;
                                }
                            } else {
                                flag12 = false;
                            }
                        } else {
                            flag12 = true;
                        }
                        var flag13: Bool;
                        if (!flag12) {
                            var levelMap8: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = (this : Entity)._level.map;
                            }
                            var rtLimit2: Int = cast(rtLimit, Int);
                            var cellIdx: Int = cx + centerCy * levelMap8.wid;
                            if (cellIdx >= levelMap8.fastSpots.length) {
                                flag13 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap8.fastSpots[cellIdx];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag13 = true; } else { flag13 = false; }
                            }
                        } else {
                            flag13 = true;
                        }
                        var flag14: Bool;
                        if (flag13) {
                            var levelMap9: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = (this : Entity)._level.map;
                            }
                            var levelMap10: LevelMap;
                            var flag15: Bool;
                            if (!(aTargetCx >= 0 && aTargetCx < levelMap9.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap9.hei) || levelMap9.hasColl(aTargetCx, aTargetCenterCy) && levelMap9.collisions[aTargetCx + aTargetCenterCy * levelMap9.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if ((this : Entity)._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = (this : Entity)._level.map;
                                    }
                                    if ((aTargetCx >= 0 && aTargetCx < levelMap10.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap10.hei) && (levelMap10.collisions[aTargetCx + aTargetCenterCy * levelMap10.wid] & 8 != 0)) {
                                        if (levelMap10.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                            var rtIndex = aTargetCenterCy - 1;
                                            flag15 = aTargetCx >= 0 && aTargetCx < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[aTargetCx + (rtIndex) * levelMap10.wid] & 512 != 0;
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
                                flag15 = true;
                            }
                            var flag16: Bool;
                            if (!flag15) {
                                var levelMap11: LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = (this : Entity)._level.map;
                                }
                                var rtLimit3: Int = cast(rtLimit, Int);
                                var cellIdx: Int = aTargetCx + aTargetCenterCy * levelMap11.wid;
                                if (cellIdx >= levelMap11.fastSpots.length) {
                                    flag16 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap11.fastSpots[cellIdx];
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
                            flag11 = false;
                        } else {
                            var diff: Int = aTargetCenterCy - centerCy;
                            var diff2: Int = aTargetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var flag17: Bool = absDiff > absDiff2;
                            if (flag17) {
                                n6 = centerCy;
                                n7 = cx;
                                n8 = aTargetCenterCy;
                                n9 = aTargetCx;
                            }
                            if (n8 < n6) {
                                var n16: Int = n6;
                                n6 = n8;
                                n8 = n16;
                                var n17: Int = n7;
                                n7 = n9;
                                n9 = n17;
                            }
                            var diff3: Int = n8 - n6;
                            var diff4: Int = n9 - n7;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var n22: Int;
                            n22 = Math.floor(diff3 / 2.0);
                            var n23: Int;
                            n23 = n7;
                            var n24: Int;
                            n24 = (n7 < n9 ? 1 : -1);
                            var flag18: Bool;
                            flag18 = true;
                            if (flag17) {
                                for (i in n6...n8 + 1) {
                                    var levelMap12: LevelMap;
                                    levelMap12 = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap13: LevelMap;
                                    var list: Array<Int>;
                                    var n25: Int;
                                    var n26: Int;
                                    var collision: Int;
                                    var flag19: Bool;
                                    if (!(n23 >= 0 && n23 < levelMap12.wid && i >= 0 && i < levelMap12.hei) || (n23 >= 0 && n23 < levelMap12.wid && i >= 0 && i < levelMap12.hei ? levelMap12.collisions[n23 + i * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[n23 + i * levelMap12.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            levelMap13 = (rtOwner._level == null ? null : rtOwner._level.map);
                                            if (n23 >= 0 && n23 < levelMap13.wid && i >= 0 && i < levelMap13.hei) {
                                                collision = levelMap13.collisions[n23 + i * levelMap13.wid];
                                                if (collision & 8 != 0) {
                                                    if (levelMap13.hasColl(n23, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag19 = n23 >= 0 && n23 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[n23 + (rtIndex) * levelMap13.wid] & 512 != 0;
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
                                        var levelMap14: LevelMap;
                                        levelMap14 = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var cellIdx: Int;
                                        cellIdx = n23 + i * levelMap14.wid;
                                        if (cellIdx >= levelMap14.fastSpots.length) {
                                            flag20 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap14.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag20 = true; } else { flag20 = false; }
                                        }
                                    } else {
                                        flag20 = true;
                                    }
                                    if (!flag20) {
                                        flag18 = false;
                                        break;
                                    }
                                    n22 -= absDiff4;
                                    if (n22 < 0) {
                                        n23 += n24;
                                        n22 += diff3;
                                    }
                                }
                            } else {
                                for (i2 in n6...n8 + 1) {
                                    var levelMap15: LevelMap;
                                    levelMap15 = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap16: LevelMap;
                                    var list2: Array<Int>;
                                    var n28: Int;
                                    var n29: Int;
                                    var collision2: Int;
                                    var flag21: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap15.wid && n23 >= 0 && n23 < levelMap15.hei) || (i2 >= 0 && i2 < levelMap15.wid && n23 >= 0 && n23 < levelMap15.hei ? levelMap15.collisions[i2 + n23 * levelMap15.wid] & 1 != 0 : true) && levelMap15.collisions[i2 + n23 * levelMap15.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            levelMap16 = (rtOwner._level == null ? null : rtOwner._level.map);
                                            if (i2 >= 0 && i2 < levelMap16.wid && n23 >= 0 && n23 < levelMap16.hei) {
                                                collision2 = levelMap16.collisions[i2 + n23 * levelMap16.wid];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap16.hasColl(i2, n23 + 1)) {
                                                        var rtIndex = n23 - 1;
                                                        flag21 = i2 >= 0 && i2 < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[i2 + (rtIndex) * levelMap16.wid] & 512 != 0;
                                                    } else {
                                                        flag21 = true;
                                                    }
                                                } else {
                                                    flag21 = false;
                                                }
                                            } else {
                                                flag21 = false;
                                            }
                                        } else {
                                            flag21 = false;
                                        }
                                    } else {
                                        flag21 = true;
                                    }
                                    var flag22: Bool;
                                    if (!flag21) {
                                        var levelMap17: LevelMap;
                                        levelMap17 = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n23 * levelMap17.wid;
                                        if (cellIdx >= levelMap17.fastSpots.length) {
                                            flag22 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap17.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag22 = true; } else { flag22 = false; }
                                        }
                                    } else {
                                        flag22 = true;
                                    }
                                    if (!flag22) {
                                        flag18 = false;
                                        break;
                                    }
                                    n22 -= absDiff4;
                                    if (n22 < 0) {
                                        n23 += n24;
                                        n22 += diff3;
                                    }
                                }
                            }
                            flag11 = flag18;
                        }
                    } else {
                        var n31: Int;
                        n31 = cx;
                        var n32: Int;
                        n32 = centerCy;
                        var n33: Int;
                        n33 = aTargetCx;
                        var n34: Int;
                        n34 = aTargetCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                        if (rtFlag) {
                            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                        } else {
                            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                        }
                        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(aTargetCx, aTargetCenterCy))) {
                            flag11 = false;
                        } else {
                            var diff: Int;
                            diff = aTargetCenterCy - centerCy;
                            var diff2: Int;
                            diff2 = aTargetCx - cx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag23: Bool;
                            flag23 = absDiff > absDiff2;
                            if (flag23) {
                                n31 = centerCy;
                                n32 = cx;
                                n33 = aTargetCenterCy;
                                n34 = aTargetCx;
                            }
                            if (n33 < n31) {
                                var n39: Int;
                                n39 = n31;
                                n31 = n33;
                                n33 = n39;
                                var n40: Int;
                                n40 = n32;
                                n32 = n34;
                                n34 = n40;
                            }
                            var diff3: Int;
                            diff3 = n33 - n31;
                            var diff4: Int;
                            diff4 = n34 - n32;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n45: Int;
                            n45 = Math.floor(diff3 / 2.0);
                            var n46: Int;
                            n46 = n32;
                            var n47: Int;
                            n47 = (n32 < n34 ? 1 : -1);
                            var flag24: Bool;
                            flag24 = true;
                            if (flag23) {
                                for (i3 in n31...n33 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n46, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag24 = false;
                                        break;
                                    }
                                    n45 -= absDiff4;
                                    if (n45 < 0) {
                                        n46 += n47;
                                        n45 += diff3;
                                    }
                                }
                            } else {
                                for (i4 in n31...n33 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n46);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag24 = false;
                                        break;
                                    }
                                    n45 -= absDiff4;
                                    if (n45 < 0) {
                                        n46 += n47;
                                        n45 += diff3;
                                    }
                                }
                            }
                            flag11 = flag24;
                        }
                    }
                }
            } else {
                flag11 = false;
            }
            if (flag11 && this.aTarget.canBeDetected()) {
                var cx8: Float;
                cx8 = this.cx;
                var cy3: Float;
                cy3 = this.cy;
                var aTargetCx2: Float;
                aTargetCx2 = this.aTarget.cx;
                var aTargetCy: Float;
                aTargetCy = this.aTarget.cy;
                tooFar = Math.sqrt((cx8 - aTargetCx2) * (cx8 - aTargetCx2) + (cy3 - aTargetCy) * (cy3 - aTargetCy)) > 7.5;
            } else {
                tooFar = false;
            }
        } else {
            tooFar = false;
        }
        var flag27: Bool;
        if (tooFar && this.aTarget != null) {
            var roomAt3: Room;
            if (this._level == null) {
                roomAt3 = null;
            } else {
                var levelMap18: LevelMap;
                levelMap18 = (this._level == null ? null : this._level.map);
                roomAt3 = levelMap18.getRoomAt(this.cx, this.cy);
            }
            var aTarget7: Entity = this.aTarget;
            var roomAt4: Room;
            if (aTarget7._level == null) {
                roomAt4 = null;
            } else {
                var levelMap19: LevelMap;
                levelMap19 = (aTarget7._level == null ? null : aTarget7._level.map);
                roomAt4 = levelMap19.getRoomAt(aTarget7.cx, aTarget7.cy);
            }
            flag27 = roomAt3 == roomAt4;
        } else {
            flag27 = false;
        }
        if (flag27) {
            this.runSkl.prepare(null);
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.has("teleJumping");
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this.cd.has("jump") && this.cd.has("run") && this.aTarget != null) {
            var aTarget: Entity = this.aTarget;
            var dir: Int = (aTarget == null ? this.dir : ((aTarget.cx + aTarget.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            flag = dir != this.dir;
        } else {
            flag = false;
        }
        if (flag && !this.cd.has("tJumpLock")) {
            this.cancelChain();
            this.jumpIn.interrupt();
        }
        this.teleJump.updateJump();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("leavePf", 10.0 * this.cd.baseFps, false);
        if (this.onGoldPile && !this.cd.has("HitGoldPile")) {
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            cd3.setF("HitGoldPile", (0.3 + (0.1 + Math.random() * 0.19999999999999998)) * cd4.baseFps, false);
            var goldPile2: en.inter.PileOfGold = this.goldPile;
            var goldPile3: en.inter.PileOfGold = this.goldPile;
            var goldPile4: Entity = this.goldPile;
            var fx2: Fx = this._level.fx;
            fx2.hitLooseGold((goldPile2.cx + goldPile2.xr) * 24.0, (goldPile3.cy + goldPile3.yr) * 24.0 - goldPile3.hei * 0.5, -((goldPile4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (goldPile4.cx + goldPile4.xr) * 24.0 ? -1 : 1))), 5, 10);
        }
        if (this.aTarget != null) {
            if (this.aTarget.affects[48].length > 0 && this.cd.has("run")) {
                this.cancelChain();
            }
        }
    }

    public override function setAttackTarget(target: Entity): Void {
        super.setAttackTarget(target);
        if (this.onGoldPile) {
            if (this.aTarget != null) {
                super.lookAt(this.aTarget);
            }
            this.onGoldPile = false;
        }
        if (!this.elite) {
            if (target != null && Std.is(target, en.Hero)) {
                super.get_mvWalk().speed = 2.0;
                this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
            } else {
                super.get_mvWalk().speed = 1.0;
                this.spr.get_anim().setStateAnimSpeed("walk", 1.0);
            }
        }
    }

    public override function isFacing(e: Entity): Bool {
        if (this.onGoldPile) {
            return true;
        }
        return super.isFacing(e);
    }

    public override function setNemesisTarget(e: Entity): Void {
        super.setNemesisTarget(e);
        this.onGoldPile = false;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "run") {
            this.move.stop();
        }
    }

    public function cancelChain(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("run");
        super.resetQueuedOldSkill();
    }

    public override function onDelayedVolteStart(): Void {
        super.onDelayedVolteStart();
        this.cancelChain();
    }

    public override function onBreach(a: tool.atk.AttackData): Void {
        super.onBreach(a);
        this.cancelChain();
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        if (x == 8) {
            if (this.affects[8].length > 0) {
                this.cancelChain();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.U28_Steal.__eclids;
    }
}
