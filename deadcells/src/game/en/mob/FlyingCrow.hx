// This file has been completely decompiled.
package en.mob;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;

class FlyingCrow extends en.Mob {
    public static var flyingMagnitude: Float = 0.05;
    public static var flyingSpeedFactor: Float = 0.1;

    public static function create(level_: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int, dx: Float, hero: en.Hero, crowManager: en.CrowManager): en.mob.FlyingCrow {
        var e: en.mob.FlyingCrow = new en.mob.FlyingCrow(level_, cx, cy, dmgTier, lifeTier, dx, hero, crowManager);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [50959, 32068, 38538];

    public var hero: en.Hero;
    public var crowManager: en.CrowManager;
    @:s public var syncGroup: Float;
    public var isNew: Bool;
    public var initDx: Float;

    public function new(level_: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int, dx: Float, hero: en.Hero, crowManager: en.CrowManager) {
        super(level_, cx, cy, "FlyingCrow", dmgTier, lifeTier);
        this.hero = hero;
        this.crowManager = crowManager;
        super.setPosCase(cx, cy, cast 0, cast 1);
        this.hei = 24.0;
        this.radius = 14.399999999999999;
        super.set_targetable(true);
        super.set_team(level_.teamMob);
        super.removeAllAffects(5);
        super.disableAllPhysics(true);
        this.initDx = dx;
        this.dx = dx;
        var dir: Int = ((dx > 0.0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.frict = 1.0;
        this.isAlwaysUpdated = true;
        this.syncGroup = Math.random() * 30.0;
    }

    public override function init(): Void {
        super.init();
        var innerColor: Int = 16711932;
        var outerColor: Int = 16580863;
        super.setGlowColor(innerColor, outerColor, null, null);
        var fadeOutTime: Null<Float> = null;
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/env/trap_crow_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, "crow_loop").holdWhile(this.isAlive, true, fadeOutTime, null);
        this.isNew = true;
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "crow", 0.6, 0.7, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var loop: AnimManager = this.spr.get_anim().play("crow", null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = 0.4;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.crowManager == null) {
            for (entity in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51893) : Array<en.CrowManager>)) {
                if (entity != null) {
                    this.crowManager = entity;
                    this.crowManager.decrementCrow();
                    return;
                }
            }
        } else {
            this.crowManager.decrementCrow();
        }
    }

    public override function aiLocked(): Bool {
        return true;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (!Std.is(e, en.Hero)) {
            return;
        }
        var cd: Float;
        if (!e.cd.fastCheck.exists(1155530752)) {
            if (e.affects[11].length <= 0) {
                var values: Array<Float>;
                values = [5.0];
                var dmg: Float;
                var rangeRng: libs.Rand = null;
                if (values.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        dmg = values[0];
                    } else {
                        var value: Float;
                        value = values[0];
                        var value2: Float;
                        if (rangeRng == null) {
                            value2 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var seed: Float;
                            seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                            rangeRng.seed = seed;
                            value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var value3: Float;
                        value3 = value * value2;
                        var value4: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3);
                        dmg = value4;
                    }
                } else {
                    if (rangeRng == null) {
                        var value5: Float;
                        value5 = values[0];
                        var rangeUpper: Float = values[1];
                        dmg = value5 + Math.random() * (rangeUpper - value5);
                    } else {
                        var value6: Float;
                        value6 = values[0];
                        var seed2: Float;
                        seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                        rangeRng.seed = seed2;
                        dmg = value6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value6);
                    }
                }
                cd = cast 1;
                var a: tool.atk.AttackData;
                a = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                a.addTag(19);
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    var eCd: tool.Cooldown;
                    eCd = e.cd;
                    eCd._setF(1155530752, cd * e.cd.baseFps, false);
                    e.setAffectS(8, 0.3);
                    e.bump(this.dir, 0.0, null);
                    this._level.fx.featherExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, 6955315);
                    var audioTmp2 = this._level.lAudio;
                    var loaderTmp2 = hxd.Res.get_loader();
                    audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/enm/enm_fly_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    super.destroy();
                }
                return;
            }
        }
        this._level.fx.featherExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, 6955315);
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventAt((cast loaderTmp3.loadCache("sfx/enm/enm_crow_dead.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var hero: en.Hero = this.hero;
        var value: Float;
        if (hero == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (hero == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (hero.cx + hero.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero.cy + hero.yr - 0.020833333333333332 * hero.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        if (value > 30.0) {
            super.destroy();
        }
        if (this.isNew) {
            this._level.fx.attackAnnounceOutOfScreen(this, null, null, this._level.viewport);
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventOn((cast loaderTmp.loadCache("sfx/env/trap_crow_announce.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, "crowAnnounce");
            this.isNew = false;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.dy = Math.cos((pr.Game.ME.ftime + this.syncGroup) * en.mob.FlyingCrow.flyingSpeedFactor) * en.mob.FlyingCrow.flyingMagnitude;
    }

    public override function onDie(): Void {
        this._level.fx.featherExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0, 6955315);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/env/trap_crow_death.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        super.onDie();
    }

    public override function beforeRender(): Void {
        super.beforeRender();
        if (!this.cd._hasSetF(377487360, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.tailLine(this, 16777215, 1.0, 1.0, cast 1, -this.dir * 24, cast 0);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.dx = this.initDx;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FlyingCrow.__eclids;
    }
}
