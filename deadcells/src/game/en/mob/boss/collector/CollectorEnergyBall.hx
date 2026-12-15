// This file has been completely decompiled.
package en.mob.boss.collector;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class CollectorEnergyBall extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.collector.CollectorEnergyBall);
    public static var __eclids: Array<Int> = [48156, 38538];

    public var coll: en.mob.boss.Collector;
    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var inWall: Bool;

    public function new(coll: en.mob.boss.Collector, cx: Int, cy: Int) {
        var var14: LevelMap;
        super(coll._level, cx, cy);
        this.coll = coll;
        this.inf = coll.getOldSkillInfos("energyBall");
        super.set_team(coll._team);
        this.hasGravity = false;
        this.baseWeight = 0.0;
        this.radius = this.inf.radius * 24.0;
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        this.inWall = cx < 0 || cx >= var14.wid || cy < 0 || cy >= var14.hei || var14.collisions[cx + cy * var14.wid] & 1 != 0;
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
        spr2.posChanged = true;
        spr2.scaleX = 0.0;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleY = 0.0;
        super.set_easeSpritePos(true);
    }

    public function launchTo(e: Entity): Void {
        var var2: Float;
        var var44: Float;
        if (e == null) {
            var2 = 0.0;
        } else {
            var2 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        this.dx = Math.cos(var2) * cast(this.inf.props.speed, Float);
        if (e == null) {
            var44 = 0.0;
        } else {
            var44 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        this.dy = Math.sin(var44) * cast(this.inf.props.speed, Float);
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
        var ad: tool.atk.AttackData;
        super.onTouch(e);
        if (e._targetable && super.isOpponent(e)) {
            if (e.affects[3].length <= 0) {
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
        var coll2: en.mob.boss.Collector = this.coll;
        if (coll2.life <= 0 || coll2.destroyed) {
            super.destroy();
        }
    }

    public override function fixedUpdate(): Void {
        var var3: LevelMap;
        var var25: Bool;
        if (this.inWall) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var25 = !(cx2 < 0 || cx2 >= var3.wid || cy2 < 0 || cy2 >= var3.hei || var3.collisions[cx2 + cy2 * var3.wid] & 1 != 0);
        } else {
            var25 = false;
        }
        if (var25) {
            this.inWall = false;
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var11: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.y;
        } else {
            var4 = (this.cy + this.yr) * 24.0;
        }
        spr2.y = var4 - this.radius;
        var cd2: tool.Cooldown = this.cd;
        var var37: Float = 0.1 * this.cd.baseFps;
        if (cd2.fastCheck.exists(597688320)) {
            var11 = true;
        } else {
            var var12: Float = Math.ffloor(var37 * 1000.0);
            var12 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(597688320);
            if (get2 == null || !(var12 < get2.frames) || !false) {
                if (var12 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var12;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(597688320, var12);
                        cd2.fastCheck.set(597688320, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var11 = false;
        }
        if (var11) {
            tool.OnionSkin.fromEntity(this, null, 16773012, 0.3, 0.2);
        }
        this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
    }

    public override function getCLID(): Int {
        return en.mob.boss.collector.CollectorEnergyBall.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.collector.CollectorEnergyBall.__eclids;
    }
}
