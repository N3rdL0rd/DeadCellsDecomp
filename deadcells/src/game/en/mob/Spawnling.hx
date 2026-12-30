// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.__ClosureCtx_14119;
class Spawnling extends en.Mob {
    public static var __eclids: Array<Int> = [13170, 32068, 38538];
    @:s public var arrived: Bool = false;
    @:s public var source: en.mob.Spawner;
    @:s public var oldDir: Int = 0;
    @:s public var volteAnim: Float = 1.0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Spawnling", dmgTier, lifeTier);
        this.hei = 30.0;
        this.radius = 16.799999999999997;
        this.cd._setS(125829120, 0.3, false);
        var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(125829120);
        var var56: Float = (get3 == null ? 0.0 : get3.frames);
        super.lockAiS(var56 / this.cd.baseFps);
        this.oldDir = this.dir;
        this._level.lAudio.playEventOn((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_spawner_pop.wav", hxd.res.Sound); }) : hxd.res.Sound), this, null, null, null);
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Spawnling {
        var e: en.mob.Spawnling = new en.mob.Spawnling(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    @:generated public static function preloadGfx(): SpriteLib {
        return Assets.lib.get("atlas/limon.atlas");
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/limon.atlas"), null, 0.5, 0.5, null, true, null, null);
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var arg0Dx: Float = this.dx;
        return (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) > 0.0;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("cc");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addFrontRect(2.0, 1.0, 0.5, null, null);
        atk.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play("atk", null, null);
            atk.playReleaseSfx(null, null, (null : Null<Bool>), (null : Null<Float>), null);
        };
        atk.dynOnChargeComplete = function(): Void {
            this._level.fx.playEnmAnim("trackerAtkFx/fxTrackerAtk", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dir, 0.75, atk.getCastSpeed(), null);
        };
        atk.dynOnTouchEntity = function(this_): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
        };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(125829120)) {
            var r: Float = 1.0 - this.cd._getRatio(125829120);
            this.spr.alpha = 0.5 + 0.5 * r;
            var spr2: HSprite = this.spr;
            spr2.scaleX = this.sprScaleX * this.dir * (0.5 + 0.5 * r);
            var spr3: HSprite = this.spr;
            spr3.scaleY = this.sprScaleY * r;
        }
        if (this.oldDir != this.dir) {
            this.volteAnim = 0.0;
            this.oldDir = this.dir;
        }
        if (this.volteAnim < 1.0) {
            var spr4: HSprite = this.spr;
            var scaleX2: Float = spr4.scaleX;
            var var43: Float = Math.sin(1.57 + this.volteAnim * 3.14);
            spr4.scaleX = scaleX2 * -var43;
            this.volteAnim += 0.16 * super.get_tmod();
        }
    }

    public override function behaviourAi(): Void {
        super.behaviourAi();
        var var86: Bool;
        if (!this.destroyed && this.source != null && !this.source.destroyed) {
            var var20: Bool;
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap2: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        var20 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                } else {
                    var20 = true;
                }
            } else {
                var20 = false;
            }
            var86 = !var20;
        } else {
            var86 = true;
        }
        if (var86 || this.source.get_pf() == null) {
            return;
        }
        var var151: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    var151 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    var151 = false;
                }
            } else {
                var151 = true;
            }
        } else {
            var151 = false;
        }
        var var35: Bool;
        if (var151 && this.source.get_pf() == super.get_pf()) {
            var source2: en.mob.Spawner = this.source;
            var var156: Float;
            if (source2 == null) {
                var156 = 99999.0;
            } else {
                var var157: Float;
                if (source2 == null) {
                    var157 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var164: Float;
                    var164 = this.cx + this.xr - (source2.cx + source2.xr);
                    var var177: Float;
                    var177 = this.cy + this.yr - roundtripScale * this.hei - (source2.cy + source2.yr - roundtripScale * source2.hei);
                    var157 = var164 * var164 + var177 * var177;
                }
                var156 = Math.sqrt(var157);
            }
            var35 = var156 >= 8.0;
        } else {
            var35 = false;
        }
        var var36: Bool;
        if (var35 && this.aTarget == null) {
            var source3: en.mob.Spawner = this.source;
            var dir2: Int = this.dir;
            var var185: Int = (source3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (source3.cx + source3.xr) * 24.0 ? -1 : 1));
            var36 = dir2 != var185;
        } else {
            var36 = false;
        }
        if (var36) {
            this.move.stop();
            var source4: en.mob.Spawner = this.source;
            var var199: Int = (source4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (source4.cx + source4.xr) * 24.0 ? -1 : 1));
            super.setDirDelayed(var199);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.arrived) {
            this.arrived = true;
            super.lockAiS(this.spr.get_anim().getDurationS(60.0));
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Spawnling.__eclids;
    }

    @:generated public static function __anon_28757(atk: __ClosureCtx_14119): Void {
        (switch (atk) { case __ClosureCtx_14119.Ctx(_, __param): __param; }).spr.get_anim().play("atk", null, null);
        (switch (atk) { case __ClosureCtx_14119.Ctx(__param, _): __param; }).playReleaseSfx(null, null);
    }
}
