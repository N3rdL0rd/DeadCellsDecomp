// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.Platform;
import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;

class S_HeroWorm extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.S_HeroWorm {
        var e: en.mob.S_HeroWorm = new en.mob.S_HeroWorm(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [43454, 32068, 38538];

    @:s public var tcx: Int;
    @:s public var tcy: Int;
    @:s public var ratSpeed: Float;
    @:s public var distort: Float;
    @:s public var sourceItem: tool.InventItem;
    @:s public var maxParentDist: Float = -1.0;
    public var teleport: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "S_HeroWorm", dmgTier, lifeTier);
        this.baseWeight = 5.0;
        this.radius = 12.0;
        this.hei = 28.799999999999997;
        super.set_team(this._level.teamHero);
        this.distort = 0.0;
        var cd2: tool.Cooldown = this.cd;
        this.cd._setF(138412032, Math.random() * 1.5 * cd2.baseFps, false);
        this.ratSpeed = 0.8 + Math.random() * 0.3999999999999999;
        var cd3: tool.Cooldown = this.cd;
        this.cd._setF(132120576, 99999.0 * cd3.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        this.cd._setF(140509184, (1.0 + Math.random() * 7.0) * cd4.baseFps, false);
        super.setAffectS(5, 1.0);
        this.dontStopBullets = true;
        this.colLayer = 32;
        var gameData: tool.GameData = this._level.game.data;
        var headCheckHelperBlobbyGumHeadFlagName: String = tool.HeadCheckHelper.blobbyGumHeadFlagName;
        if (gameData.gameFlags.exists(headCheckHelperBlobbyGumHeadFlagName)) {
            gameData.gameFlags.set(headCheckHelperBlobbyGumHeadFlagName, tool.GameData.inlineL300(cast(gameData.gameFlags.get(headCheckHelperBlobbyGumHeadFlagName), Int)));
        } else {
            gameData.gameFlags.set(headCheckHelperBlobbyGumHeadFlagName, 1);
        }
        if (tool.HeadCheckHelper.checkBlobbyGum()) {
            this._level.game.log.head("BlobbyFlameGum");
        }
    }

    public function setDurationS(t: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(132120576, t * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, null, 0.5, 0.9, null, null, null, null);
        this.spr.get_anim().registerStateAnim("friendlyWorm", 0, null, null);
        this.sprScaleX = this.sprScaleY = 0.9 + Math.random() * 0.09999999999999998;
        super.disableBar();
    }

    public override function initSkills(): Void {
        super.initSkills();
        {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
            var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
            atk.addFrontCircle(inf.radius, null, null);
            atk.dynOnChargeStart = () -> {
            this.spr.get_anim().play("friendlyWormAtkLoad", null, null).loop(null);
            atk.playChargeSfx(0.2, null);
            return;
        };
            atk.dynOnChargeComplete = function(): Void { atk.playReleaseSfx(null, null); };
            atk.dynOnAttackAnim = function() {
            var cooldown = this.cd;
            var timer = this.cd;
            if (!cooldown._hasSetF(1728053248, (2.0 + Math.random() * 6.0) * timer.baseFps, false)) {
                var bumpX = this.dir * (0.1 + Math.random() * 0.1);
                var bumpY = 0.2 + Math.random() * 0.09999999999999998;
                if (this.life > 0 && !this.destroyed) {
                    var dir = bumpX > 0.0 ? 1 : -1;
                    var distance = 0.5 + (this.dx + this.bdx + (bumpX < 0.0 ? -bumpX : bumpX)) * 5.0;
                    var available: Float;
                    if (this.get_pf() == null) {
                        available = 0.0;
                    } else {
                        var cx = this.cx + this.xr;
                        var edge = if (dir == -1) this.get_pf().left else {
                            var pf = this.get_pf();
                            pf.left + pf.wid - 1 + 1;
                        };
                        var diff = cx - edge;
                        available = (diff < 0.0 ? -diff : diff);
                    }
                    if (distance < available) {
                        this.bump(bumpX, -bumpY, true);
                    }
                }
            }
            var anim: AnimManager = this.spr.get_anim();
            anim.play("friendlyWormAtk", null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = 9.0;
            }
            var p: HParticle = this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0 + this.dir * 25, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.35, null, null);
            p.a = 0.5;
        };
            atk.dynOnTouchEntity = (this_) -> {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, inf.power, null);
            if (this.sourceItem != null) {
                a.useItemAffixes(this.sourceItem);
            }
            a.addTag(5);
            a.addTag(4);
            a.breachBonus = -1.0;
            tool.atk.AttackUtils.hit(a, this_);
            return;
        };
        }
        {
            var inf1: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
            this.teleport = new OldSkill(inf1.id, this, function(_arg: Float) {
            var var22: Int = ((this.tcx > this.cx ? 1 : this.tcx < this.cx ? -1 : this.dir) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var22) {
                this.onDirChange(var22);
            }
            @:bypassAccessor this.dir = var22;
            this._level.fx.dash(this, this.dir, 16528240);
            this.setPosCase(this.tcx, this.tcy, null, null);
            this.teleport.playReleaseSfx(0.1, null);
        });
            this.teleport.useSoundsFromMob(inf1);
            this.teleport.setTimers(inf1.charge + Math.random() * 0.3, inf1.coolDown, null);
            this.teleport.dynOnChargeStart = function(): Void { this.teleport.playChargeSfx(0.2, null); };
            this.teleport.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16528240); };
            var teleport2: OldSkill = this.teleport;
            var secToFrames2: Float = teleport2.secToFrames(inf1.coolDown * 2.0);
            teleport2.coolDownF = secToFrames2;
            teleport2.onSetCooldown(secToFrames2);
        }
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.cd.fastCheck.exists(1730150400) ? 2.1 : 1.0) * this.ratSpeed;
    }

    public override function onHorizontalStep(): Void {
        super.onHorizontalStep();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(222298112, 0.2 * this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(1730150400) && !this.cd._hasSetF(2097152000, 0.06 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var var56: Float = this.cx + this.xr;
            var var62: Float = this.cy + this.yr;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            var flesh12: Null<Int> = this._infos.flesh1;
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            fx2.slimeGroundWalk(var56 * 24.0, var62 * 24.0, cast(flesh12, Int), cast(this._infos.flesh2, Int));
        }
        if (this.cd.fastCheck.exists(222298112)) {
            this.distort += 0.3 * super.get_tmod();
            var spr2: HSprite = this.spr;
            var var93: Float = spr2.scaleX * (1.0 + 0.15 * Math.cos(this.distort));
            spr2.scaleX = var93;
            var spr3: HSprite = this.spr;
            var var103: Float = spr3.scaleY * (1.0 + 0.15 * Math.sin(this.distort));
            spr3.scaleY = var103;
        } else {
            this.distort += 0.07 * super.get_tmod();
            var spr4: HSprite = this.spr;
            var var118: Float = spr4.scaleX * (1.0 + 0.08 * Math.cos(this.distort));
            spr4.scaleX = var118;
            var spr5: HSprite = this.spr;
            var var128: Float = spr5.scaleY * (1.0 + 0.08 * Math.sin(this.distort));
            spr5.scaleY = var128;
        }
    }

    public override function addThreat(source: Entity, v: Float, max: Float = 999.0): Void {
        if (Std.is(source, en.Interactive)) {
            return;
        }
        var var8: Float;
        if (source == null) {
            var8 = 99999.0;
        } else {
            var var17: Float;
            if (source == null) {
                var17 = 99999.0;
            } else {
                var var11: Float;
                var11 = this.cx + this.xr - (source.cx + source.xr);
                var var34: Float;
                var34 = this.cy + this.yr - 0.020833333333333332 * this.hei - (source.cy + source.yr - 0.020833333333333332 * source.hei);
                var17 = var11 * var11 + var34 * var34;
            }
            var8 = Math.sqrt(var17);
        }
        var var41: Float = 1.0 - var8 / 12.0;
        super.addThreat(source, v * (0.25 + 0.75 * (var41 < 0.0 ? 0.0 : (var41 > 1.0 ? 1.0 : var41))), max);
    }

    public function teleportTo(x: Int, y: Int): Bool {
        var s: OldSkill = this.teleport;
        if (!s.isReady() || super.aiLocked() || super.isUnconscious()) {
            return false;
        }
        this.tcx = x;
        this.tcy = y;
        if (this.delayedVolte != null) {
            super.onDelayedVolteCancel();
            this.delayedVolte = null;
        }
        this.move.stop();
        s.prepare(null);
        return true;
    }

    public override function behaviourAi(): Void {
        if (super.get_pf() == null) {
            return;
        }
        var t: Entity = (this.aTarget == null ? this.parent : this.aTarget);
        var var5: Float;
        if (t == null) {
            var5 = 99999.0;
        } else {
            var var43: Float;
            if (t == null) {
                var43 = 99999.0;
            } else {
                var var49: Float = this.cx + this.xr - (t.cx + t.xr);
                var var62: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (t.cy + t.yr - 0.020833333333333332 * t.hei);
                var43 = var49 * var49 + var62 * var62;
            }
            var5 = Math.sqrt(var43);
        }
        if (var5 >= 3.0 && !this.cd.fastCheck.exists(138412032)) {
            this.cd._setF(1730150400, 2.0 * this.cd.baseFps, false);
            this.cd._setF(138412032, ({ var cdFps: tool.Cooldown = this.cd; (2.0 + Math.random() * 2.0) * cdFps.baseFps; }), false);
        }
        if (t == null) {
            super.behaviour_platformPatrol();
        } else {
            var range: Int = cast 4;
            if (t == this.parent) {
                if (t.get_pf() != null && t.get_pf() != super.get_pf() && super.canTeleportNow() && this.teleport.isReady() && !super.moveBlocked()) {
                    var h: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast t.get_pf().getPoints() : Array<tool.CPoint>));
                    h.score(function(element1) {
                        var var144: Float = t.cx + t.xr;
                        var var152: Float = t.cy + t.yr - 0.020833333333333332 * t.hei;
                        var var156: Float = element1.cx + 0.5;
                        var var160: Float = element1.cy + 0.5;
                        return -Math.sqrt((var144 - var156) * (var144 - var156) + (var152 - var160) * (var152 - var160));
                    });
                    h.score(function(element2) {
                        element2;
                        return Math.random() * 2.0;
                    });
                    var best: tool.CPoint = h.getBest();
                    if (best != null) {
                        this.teleportTo(best.cx, best.cy);
                    }
                } else {
                    if (t.get_pf() != null && t.get_pf() == super.get_pf()) {
                        if (!this.cd._hasSetF(1732247552, ({ var cdFps: tool.Cooldown = this.cd; (1.0 + Math.random()) * cdFps.baseFps; }), false)) {
                            var move2: tool.AutoMove = this.move;
                            var var254: Int = t.cx + Std.random(range + 1) * (Std.random(2) * 2 - 1);
                            var left2: Int = super.get_pf().left;
                            var pf: Platform = super.get_pf();
                            var var262: Int = pf.left + pf.wid - 1;
                            move2.goto(var254 < left2 ? left2 : (var262 < var254 ? var262 : var254), super.get_pf().walkY);
                        }
                    }
                }
            } else {
                var var270: Float = t.cx - this.cx;
                if ((var270 < 0.0 ? -var270 : var270) > 2.0 && !this.cd.fastCheck.exists(140509184)) {
                    var inf: Rows.MobSkillRow;
                    inf = super.getOldSkillInfos("jump");
                    var var282: Int = ((t.cx > this.cx ? 1 : -1) >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != var282) {
                        this.onDirChange(var282);
                    }
                    @:bypassAccessor this.dir = var282;
                    var var288: Float = this.dir * cast(inf.props.bump, Float);
                    if (this.life > 0 && !this.destroyed) {
                        var sgn: Int = (var288 > 0.0 ? 1 : -1);
                        if ((0.5 + (this.dx + this.bdx + (var288 < 0.0 ? -var288 : var288)) * 5.0) < ({
                        var var306: Float;
                        if (super.get_pf() == null) {
                            var306 = 0.0;
                        } else {
                            var px: Float = this.cx + this.xr;
                            var var313: Int;
                            if (sgn == -1) {
                                var313 = super.get_pf().left;
                            } else {
                                var pf3: Platform = super.get_pf();
                                var313 = pf3.left + pf3.wid - 1 + 1;
                            }
                            var var322: Float = px - var313;
                            var306 = (var322 < 0.0 ? -var322 : var322);
                        }
var306;
                        })) {
                            super.bump(var288, -0.3, true);
                        }
                    }
                    this.frict = cast(inf.props.frict, Float);
                    this.cd._setF(140509184, ({ var cdFps: tool.Cooldown = this.cd; inf.coolDown * (0.8 + Math.random() * 0.3999999999999999) * cdFps.baseFps; }), false);
                    this.cd._setF(1226833920, cast(inf.props.duration, Float) * this.cd.baseFps, false);
                } else {
                    if (t.cx > this.cx) {
                        var move3: tool.AutoMove = this.move;
                        var pf4: Platform = super.get_pf();
                        var var404: Int = pf4.left + pf4.wid - 1;
                        var tCx: Int = t.cx;
                        move3.goto(var404 < tCx ? var404 : tCx, super.get_pf().walkY);
                    } else {
                        var move4: tool.AutoMove = this.move;
                        var left3: Int = super.get_pf().left;
                        var tCx2: Int = t.cx;
                        move4.goto(tCx2 < left3 ? left3 : tCx2, super.get_pf().walkY);
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(1226833920)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1226833920);
            this.frict = 0.3;
        }
    }

    public function depop(): Void {
        if (this.destroyed) {
            return;
        }
        var fx2: Fx = this._level.fx;
        var var21: Float = (this.cx + this.xr) * 24.0;
        var var31: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var flesh12: Null<Int> = this._infos.flesh1;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        fx2.dirtExplosion(var21, var31, 24.0, cast(flesh12, Int), cast(this._infos.flesh2, Int));
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var12: Bool;
        if (this.maxParentDist > 0.0) {
            var parent2: Entity = this.parent;
            var var26: Float;
            if (parent2 == null) {
                var26 = 99999.0;
            } else {
                var var27: Float;
                if (parent2 == null) {
                    var27 = 99999.0;
                } else {
                    var var33: Float;
                    var33 = this.cx + this.xr - (parent2.cx + parent2.xr);
                    var var46: Float;
                    var46 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent2.cy + parent2.yr - 0.020833333333333332 * parent2.hei);
                    var27 = var33 * var33 + var46 * var46;
                }
                var26 = Math.sqrt(var27);
            }
            var12 = var26 > this.maxParentDist;
        } else {
            var12 = false;
        }
        if (var12) {
            this.depop();
        }
        if (!this.cd.fastCheck.exists(132120576)) {
            this.depop();
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_sidekick_worm_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function getDamageReduction(a: tool.atk.AttackData): Float {
        if (a.source != null && Std.is(a.source, en.Mob)) {
            var mobTarget: Entity = (cast a.source : en.Mob).aTarget;
            if (mobTarget != null && mobTarget.__uid != this.__uid && !a.hasAnyTag([3, 9, 14, 24])) {
                if (this._infos == null) {
                    this._infos = Data.mob.byId.get(this.type);
                }
                return cast(this._infos.props.prct, Float);
            }
        }
        return super.getDamageReduction(a);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.S_HeroWorm.__eclids;
    }
}
