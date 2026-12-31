// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;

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
        var phase: Int = this.phase;
        switch (phase) {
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
        var lib: SpriteLib = Assets.lib.get("atlas/morpher.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.morpher_n));
        this.spr.get_anim().registerStateAnim("explodeLoad", 21, 2.5, () -> this.phase == 3);
        this.spr.get_anim().registerStateAnim("explodeLoad", 20, cast 1, () -> this.phase == 2);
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
        atk.dynOnTouchEntity = function(e): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, e);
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
        var frames: Float = Math.ffloor(cast(inf1.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("suicide"));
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
                    var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(664797184, frames);
                    cd2.fastCheck.set(cd2.key("suicide"), cdInst);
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
        var inf5: Rows.MobSkillRow;
        var props: Rows.MobSkillRowProps;
        var n: Null<Int> = inf2.props.count;
        for (i in 0...cast(n, Int)) {
            var power: Dynamic = inf2.power;
            var brutalityTier: Int = this.brutalityTier;
            var this2: en.mob.Morpher = this;
            var n2: Int = brutalityTier + this2.survivalTier;
            var this3: en.mob.Morpher = this;
            var value: Float = (n2 + this3.tacticTier) / 3.0;
            var frames: Int = Std.int(value);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, power, frames);
            var ang: Float = baseAng + 6.28 * i / cast(n, Int) + Math.random() * 0.4 * (Std.random(2) * 2 - 1);
            inf5 = inf2;
            props = inf5.props;
            var propsSpeed: Null<Float> = inf5.props.speed;
            var rand: Float = 0.9 + Math.random() * 0.20000000000000007;
            var b: en.bu.MagicBall = new en.bu.MagicBall(this, atk, ang, cast(propsSpeed, Float) * rand, 10771309);
            b.init();
            b.maxDist = (cast 11) * 1.5 * 24.0;
            b.ignoreWalls = true;
        }
        var this4: en.mob.Morpher = this;
        this4.shootCount--;
        baseAng += (0.3 + Math.random() * 0.2);
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("mobA");
        this.mobACount = cast(inf3.props.count, Int);
        s = super.createOldSkill(inf3.id, null);
        s.setTimers(0.0, 0.8 * cast(durationS, Float) / cast(inf3.props.count, Int), null);
        s.dynOnExecute = (inf) -> {
        var rand: Float = 0.4 + Math.random() * 0.7999999999999999;
        var g: en.gr.MorpherPop = new en.gr.MorpherPop(this, rand);
        g.init();
        g.throwFree(Math.random() * 0.7 * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.39999999999999997));
        var h: en.Hero = this._level.game.hero;
        g.onTrigger = () -> {
        this._level.fx.gibExplosion((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        var value5: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var e: en.Mob = en.Mob.create(inf3.props.mob, h._level, g.cx, g.cy, Std.int(value5));
        e.setNemesisTarget(h);
        return;
        };
        var this5: en.mob.Morpher = this;
        this5.mobACount--;
        return;
    };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("mobB");
        this.mobBCount = cast(inf4.props.count, Int);
        s = super.createOldSkill(inf4.id, null);
        s.setTimers(0.0, 0.8 * cast(durationS, Float) / cast(inf4.props.count, Int), null);
        s.dynOnExecute = (inf) -> {
        var rand: Float = 0.4 + Math.random() * 0.7999999999999999;
        var g: en.gr.MorpherPop = new en.gr.MorpherPop(this, rand);
        g.init();
        g.throwFree(Math.random() * 0.7 * (Std.random(2) * 2 - 1), -(0.3 + Math.random() * 0.39999999999999997));
        var h: en.Hero = this._level.game.hero;
        g.onTrigger = () -> {
        this._level.fx.gibExplosion((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5);
        var value5: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
        var e: en.Mob = en.Mob.create(inf4.props.mob, h._level, g.cx, g.cy, Std.int(value5));
        e.setNemesisTarget(h);
        return;
        };
        var this5: en.mob.Morpher = this;
        this5.mobBCount--;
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
            var dist: Float;
            if (h == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (h == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (h.cx + h.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (dist <= 10.0 && super.get_pf() != null) {
                var pf: Platform;
                pf = super.get_pf();
                var dir: Int = (h == null ? this.dir : ((h.cx + h.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                var tx: Int = (-dir == -1 ? pf.left : pf.left + pf.wid - 1);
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
            for (e in (cast this._level.entitiesByClass.get(35982) : Array<en.mob.Morpher>)) {
                if (!e.willMorph()) {
                    if (sec <= 0.0) {
                        var eCd: tool.Cooldown;
                        eCd = e.cd;
                        eCd.unset("triggerLock");
                    } else {
                        var eCd2: tool.Cooldown;
                        eCd2 = e.cd;
                        var frames: Float;
                        frames = Math.ffloor(sec * e.cd.baseFps * 1000.0) / 1000.0;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = eCd2.fastCheck.get(eCd2.key("triggerLock"));
                        if (toolCdInst != null && frames < toolCdInst.frames && false) {
                            continue;
                        }
                        if (frames <= 0.0 && toolCdInst != null) {
                            if (toolCdInst != null) {
                                eCd2.cdList.remove(toolCdInst);
                                toolCdInst.frames = 0.0;
                                eCd2.fastCheck.remove(toolCdInst.k);
                            }
                        } else {
                            if (toolCdInst != null) {
                                toolCdInst.frames = frames;
                            } else {
                                var cdInst: tool.Cooldown.ToolCdInst;
                                cdInst = new tool.Cooldown.ToolCdInst(662700032, frames);
                                eCd2.fastCheck.set(eCd2.key("triggerLock"), cdInst);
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
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var cx2: Int;
        var n: Int;
        var yr2: Float;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var n2: Int;
        var n3: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var cx3: Int;
        var n4: Int;
        var yr3: Float;
        var levelMap7: LevelMap;
        var levelMap8: LevelMap;
        var n5: Int;
        var n6: Int;
        super.fixedUpdate();
        var inRange: Bool;
        if (!this.willMorph() && super.getOldSkill("morph").active) {
            var gameHero: en.Hero = this._level.game.hero;
            var dist: Float;
            var distSq: Float;
            if (gameHero == null) {
                dist = 99999.0;
            } else {
                if (gameHero == null) {
                    distSq = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (gameHero.cy + gameHero.yr - ctlHalf * gameHero.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 15.0;
        } else {
            inRange = false;
        }
        var flag2: Bool;
        if (inRange) {
            var viewport: Viewport = this._level.viewport;
            var dx: Float = (this.cx + this.xr) * 24.0 - viewport.x;
            if ((dx < 0.0 ? -dx : dx) <= (viewport.wid >> 1) + -5) {
                var dy: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
                flag2 = (dy < 0.0 ? -dy : dy) <= ((viewport.hei >> 1) + -5 : Float);
            } else {
                flag2 = false;
            }
        } else {
            flag2 = false;
        }
        if (flag2 && !this.cd.has("triggerLock")) {
            var ctlCD = this.cd;
            var ctlRate = this.cd;
            ctlCD.setF("delayedMorph", (0.5 + Math.random() * 0.5) * ctlRate.baseFps, false);
            this.phase = 1;
            var ctlCD = this.cd;
            var ctlRate = this.cd;
            ctlCD.setF("triggerLock", (7.0 + Math.random()) * ctlRate.baseFps, false);
            super.lookAt(this._level.game.hero);
            for (e in (cast this._level.entitiesByClass.get(35982) : Array<en.mob.Morpher>)) {
                var inRange: Bool;
                if (e != this) {
                    var dist: Float;
                var distSq: Float;
                    if (e == null) {
                        dist = 99999.0;
                    } else {
                        if (e == null) {
                            distSq = 99999.0;
                        } else {
                            var ctlHalf = 0.020833333333333332;
                            var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                            var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (e.cy + e.yr - ctlHalf * e.hei);
                            distSq = dx * dx + centerY * centerY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    inRange = dist <= 20.0;
                } else {
                    inRange = false;
                }
                if (inRange) {
                    var ctlCD = e.cd;
                    var ctlRate = e.cd;
                    ctlCD.setF("triggerLock", (9.0 + Math.random()) * ctlRate.baseFps, false);
                }
            }
        }
        var flag4: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag4 && this.cd.has("delayedMorph") && !this.cd.hasSetS("announceMorphOnce", 99999.0, false)) {
            this._level.fx.warnSpecialSkill(this);
            super.lockAiS(0.6);
            this.move.stop();
        }
        var flag5: Bool;
        if (this.phase == 1 && !this.cd.has("delayedMorph")) {
            flag5 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag5 = false;
        }
        if (flag5 && !super.hasSkillCharging() && !super.isUnconscious()) {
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
            if (!this.cd.has("suicide")) {
                super.kill();
                for (e in (cast this._level.entitiesByClass.get(35982) : Array<en.mob.Morpher>)) {
                    if (e.life > 0 && !e.destroyed) {
                        var ctlCD = e.cd;
                        var ctlRate = e.cd;
                        ctlCD.setF("triggerLock", (10.0 + Math.random() * 3.0) * ctlRate.baseFps, false);
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Morpher.__eclids;
    }
}
