// This file has been completely decompiled.
package en.mob.boss.collector;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;

class CollectorEnergyBall extends Entity {
    @:generated public static var __eclids: Array<Int> = [48156, 38538];

    public var coll: en.mob.boss.Collector;
    public var inf: Rows.MobSkillRow;
    public var inWall: Bool;

    public function new(coll: en.mob.boss.Collector, cx: Int, cy: Int) {
        super(coll._level, cx, cy);
        this.coll = coll;
        this.inf = coll.getOldSkillInfos("energyBall");
        super.set_team(coll._team);
        this.hasGravity = false;
        this.baseWeight = 0.0;
        this.radius = this.inf.radius * 24.0;
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        this.inWall = levelMap.hasColl(cx, cy);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxCollector: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxCollector);
        super.initSprite(fxCollector, "fxEnergyBall", 0.5, 0.5, null, null, null, null);
        this.spr.get_anim().play("fxEnergyBall", null, null).loop(null);
        var spr2: HSprite = this.spr;
        spr2.scaleX = 0.0;
        var spr3: HSprite = this.spr;
        spr3.scaleY = 0.0;
        super.set_easeSpritePos(true);
    }

    public function launchTo(e: Entity): Void {
        var value: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        this.dx = Math.cos(value) * cast(this.inf.props.speed, Float);
        var value2: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0));
        this.dy = Math.sin(value2) * cast(this.inf.props.speed, Float);
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        if (!this.inWall) {
            this.kill();
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.kill();
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (e._targetable && super.isOpponent(e)) {
            if (e.affects[3].length <= 0) {
                var ad: tool.atk.AttackData;
                ad = tool.atk.AttackUtils.createFromCollector(this.coll, this.inf.power, null);
                ad.addTag(14);
                tool.atk.AttackUtils.hit(ad, e);
                this.kill();
            }
        }
    }

    public override function kill(): Void {
        super.kill();
        this._level.viewport.shakeS(Math.random(), Math.random(), 1.0);
        this._level.fx.radiusExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 16773012);
        var lAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        lAudio.playEventAt((cast loader.loadCache("sfx/env/explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var coll: en.mob.boss.Collector = this.coll;
        if (coll.life <= 0 || coll.destroyed) {
            super.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        if (this.inWall) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            flag = !(levelMap.hasColl(cx2, cy2));
        } else {
            flag = false;
        }
        if (flag) {
            this.inWall = false;
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.radius;
        if (this.cd._hasSetF(597688320, 0.1 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 16773012, 0.3, 0.2);
        }
        this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.collector.CollectorEnergyBall.__eclids;
    }
}
