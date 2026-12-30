// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class BootlegHomunculus extends en.mob.BootlegBase {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.BootlegHomunculus {
        var e: en.mob.BootlegHomunculus = new en.mob.BootlegHomunculus(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public var homunculusOut: Bool;
    public var homunculus: en.mob.WeakHomunculusHead;
    public var throwHead: tool.skill.OldMobSkill;
    public var throwHeadInf: Rows.MobSkillRow;
    public var recallHead: tool.skill.OldMobSkill;
    public var recallHeadInf: Rows.MobSkillRow;
    @:s public var dmgTier: Int;
    @:s public var lifeTier: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "BootlegHomunculus", dmgTier, lifeTier, reveal);
        this.dmgTier = dmgTier;
        this.lifeTier = lifeTier;
        this.hei = 48.0;
        this.radius = 16.32;
    }

    @:generated public static var __eclids: Array<Int> = [37865, 16926, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/BootlegBeheaded.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/BootlegBeheaded0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        var var71: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                if (var26.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (!var18) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var var26: LevelMap;
        var arg0Yr: Float;
        var var8: LevelMap;
        var groundYr: Float;
        var var18: Bool;
        var var51: LevelMap;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                if (var26.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    if (this._level == null) {
                        var8 = null;
                    } else {
                        var8 = this._level.map;
                    }
                    groundYr = var8.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        var18 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var51 = null;
                            } else {
                                var51 = this._level.map;
                            }
                            var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                        } else {
                            var18 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var18 = this.cx >= 0 && this.cx < var51.wid && this.cy >= 0 && this.cy < var51.hei && var51.collisions[this.cx + this.cy * var51.wid] & 512 != 0;
                    } else {
                        var18 = false;
                    }
                }
            } else {
                var18 = false;
            }
        } else {
            var18 = false;
        }
        if (var18) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("bootlegWalk", 2, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("headPopLoop", 1, null, () -> this.homunculusOut);
        this.spr.get_anim().registerStateAnim("bootlegIdle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "bootlegIdle", "bootlegRaise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "bootlegIdle", "stunIdle", null, null, null);
        this.throwHeadInf = super.getOldSkillInfos("throwHead");
        var weakHomunculusHead: en.mob.WeakHomunculusHead = new en.mob.WeakHomunculusHead(this._level, this.cx, this.cy - 2, this, this.throwHeadInf, true);
        weakHomunculusHead.init();
        this.homunculus = weakHomunculusHead;
    }

    public override function initSkills(): Void {
        super.initSkills();
        this.throwHeadInf = super.getOldSkillInfos("throwHead");
        this.throwHead = super.createOldMobSkill(this.throwHeadInf);
        this.throwHead.addFrontRect((11 : Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
        this.throwHead.canUse = () -> !this.homunculusOut;
        this.throwHead.dynOnAttackAnim = function() {
        this.lookAt(this.aTarget);
        this.throwHead.playChargeSfx(null, null);
        var play2: AnimManager = this.spr.get_anim().play(this.throwHeadInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.throwHeadInf.execAnimSpd, Float);
        }
    };
        this.throwHead.dynOnExecute = function(_arg: Float) {
        this.throwHead.playReleaseSfx(null, null);
        this.homunculus.onHead = false;
        this.homunculus.bodyScale = 1.0;
        this.homunculus.dash(this.dir);
        this.homunculusOut = true;
        this._level.fx.dirtExplosion(this.get_headX(), this.get_headY(), 24.0, 6725166, 4026967);
        this._level.fx.bloodHitFree(this.get_headX(), this.get_headY(), this.dir);
    };
        this.recallHeadInf = super.getOldSkillInfos("recallHead");
        this.recallHead = super.createOldMobSkill(this.recallHeadInf);
        this.recallHead.dynOnAnnounce = function(): Void { this._level.fx.attackAnnounce(this.homunculus); };
        this.recallHead.dynOnAttackAnim = function() {
        this.recallHead.playChargeSfx(null, null);
        var play2: AnimManager = this.spr.get_anim().play(this.recallHeadInf.execAnim, null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(this.recallHeadInf.execAnimSpd, Float);
        }
    };
        this.recallHead.dynOnExecute = function(_arg: Float) {
        var var11: (Void -> Void);
        this.recallHead.playReleaseSfx(null, null);
        this.homunculus.comeBack();
        var arg0Homunculus: en.mob.WeakHomunculusHead = this.homunculus;
        var var10: (Void -> Float) = function(): Float {
        this.homunculusOut = false;
        this.homunculus.onHead = true;
        this.homunculus.bodyScale = 0.5;
        return 0.5;
        };
        var11 = var10;
        arg0Homunculus.onReattach = var11;
    };
    }

    public override function behaviourAi(): Void {
        if (this.homunculusOut) {
            this.move.stop();
            if (this.homunculus.victim == null && !super.aiLocked() && !(0.0 < this.recallHead.coolDownF)) {
                this.recallHead.prepare(null);
            }
        } else {
            super.behaviourAi();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.homunculusOut) {
            this.homunculus.setPosPixel(super.get_headX(), super.get_headY());
            this.homunculus.bodyScale = 0.5;
            var homunculus2: en.mob.WeakHomunculusHead = this.homunculus;
            var var14: Int = (this.dir >= 0 ? 1 : -1);
            if (homunculus2.onDirChange != null && homunculus2.dir != var14) {
                homunculus2.onDirChange(var14);
            }
            @:bypassAccessor homunculus2.dir = var14;
            this.homunculus.rotation = Math.cos(pr.Game.ME.ftime * 0.09);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.BootlegHomunculus.__eclids;
    }
}
