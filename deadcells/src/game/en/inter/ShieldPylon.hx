// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;

class ShieldPylon extends en.Interactive {
    public static function countFor(e: Entity): Int {
        if (e.life <= 0 || e.destroyed) {
            return 0;
        }
        var n: Int = 0;
        var shieldPylons: Array<en.inter.ShieldPylon> = e._level.getEntities(en.inter.ShieldPylon);
        for (se in shieldPylons) {
            if (se.life > 0 && !se.destroyed && se.parent == e) {
                n++;
            }
        }
        return n;
    }

    public static var __eclids: Array<Int> = [55878, 47977, 38538];

    @:s public var shieldTarget: Entity;
    @:s public var color: Int = 2415519;

    public function new(lvl: pr.Level, x: Int, y: Int, t: Entity) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 48.0;
        this.radius = 12.0;
        super.initLife(100.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.onScreenPadding = 200;
        this.bumpResistance = 1.0;
        super.disableAllPhysics(true);
        this.parent = t;
        this.shieldTarget = t;
        var la: level.LevelAudio = this._level.lAudio;
        la.playEventAt(hxd.Res.sfx.inter.crystal_trap_open, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.heroRespawnArrival((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.color);
        this.colLayer = 1073741824;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        super.enableBar(this.color, false);
        this.colLayer = 1073741824;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16777215, cast 1, 0.25);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("recentPylonHit", 0.1 * this.cd.baseFps, false);
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.lAudio.playEventAt(hxd.Res.sfx.inter.glass_break, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this._level.fx.brokenGlass(super.get_headX(), super.get_headY());
        this.onPyloneDestroyed();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y -= this.hei * 0.75;
        var spr2: HSprite = this.spr;
        var x1: Float = spr2.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr2.x = x1;
        var spr3: HSprite = this.spr;
        var y1: Float = spr3.y + Math.sin(pr.Game.ME.ftime * 0.041) * 4.0;
        spr3.y = y1;
        if (this.cd.has("recentPylonHit")) {
            var spr4: HSprite = this.spr;
            var x2: Float = spr4.x + (2.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd.getRatio("recentPylonHit");
            spr4.x = x2;
            var spr5: HSprite = this.spr;
            var y2: Float = spr5.y + (2.0 + Math.random()) * (Std.random(2) * 2 - 1) * this.cd.getRatio("recentPylonHit");
            spr5.y = y2;
        }
        if (!this.cd.hasSetS("shieldFx", 0.03, false)) {
            this._level.fx.groundLightBeam((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, (this.cd.has("recentPylonHit") ? 16711680 : this.color));
            this._level.fx.subTeleporter((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), (this.cd.has("recentPylonHit") ? 16711680 : this.color));
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var shieldTarget2: Entity = this.shieldTarget;
        var flag: Bool;
        if (shieldTarget2.life > 0 && !shieldTarget2.destroyed) {
            var shieldTarget3: Entity = this.shieldTarget;
            var flag3: Bool;
            flag3 = this.sightCheck(shieldTarget3);
            flag = !flag3;
        } else {
            flag = true;
        }
        if (flag) {
            super.kill();
        }
        var flag17: Bool;
        if (this.life > 0 && !this.destroyed && !super.isUnconscious() && this.affects[23].length <= 0) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 0.1 * this.cd.baseFps;
            var flag18: Bool;
            if (cd2.has("shieldTick")) {
                flag18 = true;
            } else {
                cd2.setF("shieldTick", frames, false);
                flag18 = false;
            }
            flag17 = !flag18;
        } else {
            flag17 = false;
        }
        if (flag17) {
            this.shieldTarget.setAffectS(28, 0.2);
            var shieldTarget4: Entity = this.shieldTarget;
            var shieldTarget5: Entity = this.shieldTarget;
            this._level.fx.shielderLink((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), (shieldTarget4.cx + shieldTarget4.xr) * 24.0, (shieldTarget5.cy + shieldTarget5.yr) * 24.0 - shieldTarget5.hei * 0.5, Math.random() * 10.0 * (Std.random(2) * 2 - 1), this.color);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShieldPylon.__eclids;
    }

    public dynamic function onPyloneDestroyed(): Void {
    }
}
