// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import tool.Cooldown.__ClosureCtx_13511;
class Morpher extends en.Mob {
    public static var __eclids: Array<Int> = [35982, 32068, 38538];
    @:s public var mobACount: Int = 0;
    @:s public var mobBCount: Int = 0;
    @:s public var shootCount: Int = 0;
    @:s public var phase: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Morpher", dmgTier, lifeTier);
        this.hei = 48.0;
        this.radius = 16.32;
        this.phase = 0;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Morpher {
        var e: en.mob.Morpher = new en.mob.Morpher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function willMorph(): Bool {
        var phase2: Int = this.phase;
        switch (phase2) {
            case 0:
                return false;
            case 1, 2, 3:
                return true;
            default:
                return false;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/morpher.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/morpher_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("explodeLoad", 21, 2.5, () -> this.phase == 3);
        this.spr.get_anim().registerStateAnim("explodeLoad", 20, cast 1, () -> this.phase == 2);
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var var71: Bool;
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return false;
        }
        return !(this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab);
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Cx: Int;
        var var28: Int;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var53: Int;
        var var54: Int;
        var18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var51 = (this._level == null ? null : this._level.map); var var53 = this.cx; var var54 = this.cy; var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0; });
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        this.spr.get_anim().registerTransition("idle", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("idle", "explodeLoad", "idleExplodeLoad", null, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
    }

    public override function setElite(disableEliteSkill: Bool): Void {
        super.setElite(disableEliteSkill);
        this.spr.get_anim().setStateAnimSpeed("walk", 2.0);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = () -> this.phase == 0;
        atk.addFrontCircle(inf.radius, false, null);
        atk.dynOnChargeStart = () -> {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        atk.playChargeSfx(null, null);
        return;
    };
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
            atk.playReleaseSfx(null, null);
            this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("morph");
        var durationS: Null<Float> = inf1.props.duration;
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.dynOnInterrupt = function(_arg): Void { this.phase = 0; };
        s.dynOnChargeStart = function(): Void { this.phase = 2; };
        s.dynOnCharging = function(inf): Void { this._level.fx.morpherAnnounce((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, inf1.radius * 24.0, inf, 14361636, 16760576); };
        s.dynOnExecute = (inf) -> {
        this.spr.get_anim().stopWithStateAnims();
        this.lockAiS(99999.0);
        this.phase = 3;
        this.setLocksAround(cast 10);
        var cd2: tool.Cooldown = this.cd;
        var var34: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(664797184);
        if (get2 == null || !(var34 < get2.frames) || !false) {
            if (var34 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var34;
                } else {
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(664797184, var34);
                    cd2.fastCheck.set(664797184, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        this.shootCount = libs.MLib.round(cast(inf2.props.max, Int) / cast(inf2.props.count, Int));
        s = super.createOldSkill(inf2.id, null);
        s.setTimers(0.0, 0.85 * cast(durationS, Float) / this.shootCount, null);
        var baseAng: Float = Math.random() * 6.28;
        s.dynOnExecute = (inf) -> {
        var var57: Rows.MobSkillRow;
        var props2: Rows.MobSkillRowProps;
        var n: Null<Int> = inf2.props.count;
        for (i in 0...cast(n, Int)) {
            var power3: Dynamic = inf2.power;
            var brutalityTier2: Int = this.brutalityTier;
            var var28: en.mob.Morpher = this;
            var var29: Int = brutalityTier2 + var28.survivalTier;
            var var30: en.mob.Morpher = this;
            var var33: Float = (var29 + var30.tacticTier) / 3.0;
            var var34: Int = Std.int(var33);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power3, var34);
            var var56: Float = baseAng + 6.28 * i / cast(n, Int) + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
            var57 = inf2;
            props2 = var57.props;
            var propsSpeed: Null<Float> = var57.props.speed;
            var var62: Float = 0.9 + Math.random() * 0.20000000000000007;
            var b: en.bu.MagicBall = new en.bu.MagicBall(this, atk, var56, cast(propsSpeed, Float) * var62, 10771309);
            b.init();
            b.maxDist = (cast 11) * 1.5 * 24.0;
            b.ignoreWalls = true;
        }
        var var73: en.mob.Morpher = this;
        var73.shootCount--;
        baseAng += (0.3 + Math.random() * 0.2);
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("mobA");
        this.mobACount = cast(inf3.props.count, Int);
        s = super.createOldSkill(inf3.id, null);
        s.setTimers(0.0, 0.8 * cast(durationS, Float) / cast(inf3.props.count, Int), null);
        s.dynOnExecute = (inf) -> {
        var var19: Float = 0.4 + Math.random() * 0.7999999999999999;
        var g: en.gr.MorpherPop = new en.gr.MorpherPop(this, var19);
        g.init();
        g.throwFree(Math.random() * 0.7 * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.39999999999999997));
        var h: en.Hero = this._level.game.hero;
        g.onTrigger = () -> {
        this._level.fx.gibExplosion((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        var var43: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var e: en.Mob = en.Mob.create(inf3.props.mob, h._level, g.cx, g.cy, Std.int(var43));
        e.setNemesisTarget(h);
        return;
        };
        var var35: en.mob.Morpher = this;
        var35.mobACount--;
        return;
    };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("mobB");
        this.mobBCount = cast(inf4.props.count, Int);
        s = super.createOldSkill(inf4.id, null);
        s.setTimers(0.0, 0.8 * cast(durationS, Float) / cast(inf4.props.count, Int), null);
        s.dynOnExecute = (inf) -> {
        var var19: Float = 0.4 + Math.random() * 0.7999999999999999;
        var g: en.gr.MorpherPop = new en.gr.MorpherPop(this, var19);
        g.init();
        g.throwFree(Math.random() * 0.7 * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.39999999999999997));
        var h: en.Hero = this._level.game.hero;
        g.onTrigger = () -> {
        this._level.fx.gibExplosion((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        var var43: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var e: en.Mob = en.Mob.create(inf4.props.mob, h._level, g.cx, g.cy, Std.int(var43));
        e.setNemesisTarget(h);
        return;
        };
        var var35: en.mob.Morpher = this;
        var35.mobBCount--;
        return;
    };
        super.getOldSkill("morph").active = false;
    }

    public override function setAffectS(x: Int, sec: Float, v: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (x == 8) {
            this.setLocksAround();
        }
        super.setAffectS(x, sec, v, ignoreResist);
    }

    public override function behaviourAi(): Void {
        var h: en.Hero = this._level.game.hero;
        if (h != null && h.life > 0 && !h.destroyed && this.willMorph()) {
            var var8: Float;
            if (h == null) {
                var8 = 99999.0;
            } else {
                var var20: Float;
                if (h == null) {
                    var20 = 99999.0;
                } else {
                    var var27: Float;
                    var27 = this.cx + this.xr - (h.cx + h.xr);
                    var var40: Float;
                    var40 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    var20 = var27 * var27 + var40 * var40;
                }
                var8 = Math.sqrt(var20);
            }
            if (var8 <= 10.0 && super.get_pf() != null) {
                var pf: Platform;
                pf = super.get_pf();
                var var47: Int = (h == null ? this.dir : ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var tx: Int = (-var47 == -1 ? pf.left : pf.left + pf.wid - 1);
                if (this.cx == tx && this.cy == this.cy) {
                    super.lookAtDelayed(h);
                } else {
                    this.move.goto(tx, this.cy);
                }
            }
        } else {
            super.behaviourAi();
        }
    }

    public function setLocksAround(sec: Float = 0.0): Void {
        if (this.willMorph()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35982) : Array<en.mob.Morpher>)) {
                if (!e.willMorph()) {
                    if (sec <= 0.0) {
                        var eCd: tool.Cooldown;
                        eCd = e.cd;
                        eCd._unsetK(662700032);
                    } else {
                        var eCd2: tool.Cooldown;
                        eCd2 = e.cd;
                        var var38: Float;
                        var38 = Math.ffloor(sec * e.cd.baseFps * 1000.0) / 1000.0;
                        var get3: tool.Cooldown.ToolCdInst;
                        get3 = eCd2.fastCheck.get(662700032);
                        if (get3 != null && var38 < get3.frames && false) {
                            continue;
                        }
                        if (var38 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                eCd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                eCd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var38;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst;
                                cdInst = new tool.Cooldown.ToolCdInst(662700032, var38);
                                eCd2.fastCheck.set(662700032, cdInst);
                                eCd2.cdList.push(cdInst);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function onDie(): Void {
        this.setLocksAround();
        super.onDie();
    }

    public override function fixedUpdate(): Void {
        var var33: LevelMap;
        var var212: LevelMap;
        var cx2: Int;
        var var217: Int;
        var yr2: Float;
        var var35: LevelMap;
        var var242: LevelMap;
        var var244: Int;
        var var245: Int;
        var var308: LevelMap;
        var var311: LevelMap;
        var cx3: Int;
        var var316: Int;
        var yr3: Float;
        var var336: LevelMap;
        var var350: LevelMap;
        var var352: Int;
        var var353: Int;
        super.fixedUpdate();
        var var17: Bool;
        if (!this.willMorph() && super.getOldSkill("morph").active) {
            var gameHero: en.Hero = this._level.game.hero;
            var var8: Float;
            var var9: Float;
            if (gameHero == null) {
                var8 = 99999.0;
            } else {
                if (gameHero == null) {
                    var9 = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var var11: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var65: Float = this.cy + this.yr - ctlHalf * this.hei - (gameHero.cy + gameHero.yr - ctlHalf * gameHero.hei);
                    var9 = var11 * var11 + var65 * var65;
                }
                var8 = Math.sqrt(var9);
            }
            var17 = var8 <= 15.0;
        } else {
            var17 = false;
        }
        var var20: Bool;
        if (var17) {
            var viewport2: Viewport = this._level.viewport;
            var var76: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
            if ((var76 < 0.0 ? -var76 : var76) <= (viewport2.wid >> 1) + -5) {
                var var9: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
                var20 = (var9 < 0.0 ? -var9 : var9) <= ((viewport2.hei >> 1) + -5 : Float);
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20 && !this.cd.fastCheck.exists(662700032)) {
            var ctlCD = this.cd;
            var ctlRate = this.cd;
            ctlCD._setF(696254464, (0.5 + Math.random() * 0.5) * ctlRate.baseFps, false);
            this.phase = 1;
            var ctlCD = this.cd;
            var ctlRate = this.cd;
            ctlCD._setF(662700032, (7.0 + Math.random()) * ctlRate.baseFps, false);
            super.lookAt(this._level.game.hero);
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35982) : Array<en.mob.Morpher>)) {
                var var32: Bool;
                if (e != this) {
                    var var155: Float;
                var var9: Float;
                    if (e == null) {
                        var155 = 99999.0;
                    } else {
                        if (e == null) {
                            var9 = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var var11: Float = this.cx + this.xr - (e.cx + e.xr);
                            var var178: Float = this.cy + this.yr - ctlHalf * this.hei - (e.cy + e.yr - ctlHalf * e.hei);
                            var9 = var11 * var11 + var178 * var178;
                        }
                        var155 = Math.sqrt(var9);
                    }
                    var32 = var155 <= 20.0;
                } else {
                    var32 = false;
                }
                if (var32) {
                    var ctlCD = e.cd;
                    var ctlRate = e.cd;
                    ctlCD._setF(662700032, (9.0 + Math.random()) * ctlRate.baseFps, false);
                }
            }
        }
        var var260: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (var260 && this.cd.fastCheck.exists(696254464) && !this.cd._hasSetF(698351616, 99999.0 * this.cd.baseFps, false)) {
            this._level.fx.warnSpecialSkill(this);
            super.lockAiS(0.6);
            this.move.stop();
        }
        var var370: Bool;
        if (this.phase == 1 && !this.cd.fastCheck.exists(696254464)) {
            var370 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var370 = false;
        }
        if (var370 && !super.hasSkillCharging() && !super.isUnconscious()) {
            super.getOldSkill("morph").prepare(null);
        }
        if (this.phase == 3) {
            this._level.viewport.shakeS(0.2, 0.2, 0.1);
            this.sprScaleX = 0.9 + Math.random() * 0.20000000000000007;
            this.sprScaleY = 0.9 + Math.random() * 0.20000000000000007;
            if (this.mobACount > 0 && super.getOldSkill("mobA").isReady()) {
                super.getOldSkill("mobA").prepare(null);
            }
            if (this.mobBCount > 0 && super.getOldSkill("mobB").isReady()) {
                super.getOldSkill("mobB").prepare(null);
            }
            if (this.shootCount > 0 && super.getOldSkill("shoot").isReady()) {
                super.getOldSkill("shoot").prepare(null);
            }
            if (!this.cd.fastCheck.exists(664797184)) {
                super.kill();
                for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 35982) : Array<en.mob.Morpher>)) {
                    if (e.life > 0 && !e.destroyed) {
                        var ctlCD = e.cd;
                        var ctlRate = e.cd;
                        ctlCD._setF(662700032, (10.0 + Math.random() * 3.0) * ctlRate.baseFps, false);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Morpher.__eclids;
    }

    @:generated public static function __anon_28324(atk: __ClosureCtx_13511): Void {
        (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_13511.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
        (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; })._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", ((switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).cx + (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).xr) * 24.0, ((switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).cy + (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).yr) * 24.0 - (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).hei * 0.5, (switch (atk) { case __ClosureCtx_13511.Ctx(_, __param): __param; }).dir, 0.75, (switch (atk) { case __ClosureCtx_13511.Ctx(__param, _): __param; }).getCastSpeed(), null);
    }
}
