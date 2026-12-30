// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class DancingGhosts extends en.Interactive {
    public static var __eclids: Array<Int> = [4251, 47977, 38538];
    public var hero: en.Hero;
    public var yOffsetToRoomCenter: Float = 72.0;
    public var yOffset: Float = 48.0;
    public var xOffset: Float = 120.0;
    public var baseY: Float;
    @:s public var mobius: Bool = false;
    @:s public var mobiusTime: Float = 0.0;
    @:s public var canTrigger: Bool = true;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hasEntityTouchChecks = false;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.lDisp.level.slib, "dancingGhosts", 0.5, 0.5, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        var loop2: AnimManager = this.spr.get_anim().play("dancingGhosts", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.1;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.mobius) {
            var newSprX: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.mobiusTime + Math.PI / 2.0) * this.xOffset;
            var newSprY: Float = (this.cy + this.yr) * 24.0 + Math.sin(this.mobiusTime / 2.0) * this.yOffset;
            var spr2: HSprite = this.spr;
            spr2.x = newSprX;
            spr2.y = newSprY;
            this.mobiusTime += super.get_tmod() / 60.0;
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Regarder", null), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.canTrigger;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.canTrigger = false;
        this.hero = by;
        this.baseY = (this.cy + this.yr) * 24.0;
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> by.cancelVelocities(), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 - this.dir * 6 * 24 * 0.5, -this.dir, (null : Null<Float>), null), 0, null);
        gc.cm.__add(function() {}, 0, "walk");
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() {}, 500, null);
        gc.cm.__add(function(): Void { by.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true); }, 0, null);
        gc.cm.__add(function() {}, 2500, null);
        gc.cm.__add(function() { by.spr.get_anim().play("remainIdle", null, null); }, 0, null);
        gc.cm.__add(function() {}, 500, null);
        gc.cm.__add(() -> Audio.ME.overrideMusic(tool.MusicManager.get("ghost_dance", null), null, 1.5), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("sit", null, null).stopOnLastFrame(); }, 0, null);
        gc.cm.__add(function() {}, 2000, null);
        gc.cm.__add(function(): Void {
        
        
        
        

        this.tw.create_(function(): Dynamic { return (this.cy + this.yr) * 24.0; }, function(_setV: Dynamic): Void { var rtValue: Float = cast(_setV, Float); this.setPosPixel((this.cx + this.xr) * 24.0, rtValue); }, null, this.baseY - this.yOffsetToRoomCenter, TType.TEase, cast 3000);
    }, 0, null);
        gc.cm.__add(() -> this._level.fx.surprise(by, null), 0, null);
        gc.cm.__add(function() {}, 4000, null);
        gc.cm.__add(function() { this.mobius = true; }, 0, null);
        gc.cm.__add(function() {}, 2500, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() {}, 250, null);
        gc.cm.__add(function() { by.spr.get_anim().play("sit", null, null).reverse(); }, 0, null);
        gc.cm.__add(() -> this._level.viewport.track(by, null), 0, null);
        gc.cm.__add(function() {}, 1000, null);
        gc.cm.__add(() -> by.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(() -> this.onEndCinematic(gc), 0, null);
        gc.onSkip = () -> this.onEndCinematic(gc);
    }

    public function onEndCinematic(gc: GameCinematic): Void {
        Audio.ME.stopOverrideMusic(1.5);
        super.setPosPixel((this.cx + this.xr) * 24.0, this.baseY - this.yOffsetToRoomCenter);
        this.mobius = true;
        this.hero.spr.get_anim().stopWithStateAnims();
        this._level.viewport.track(this.hero, null);
        gc.destroyed = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DancingGhosts.__eclids;
    }

    @:generated public static function __anon_23597(): Void {
    }

    @:generated public static function __anon_23599(): Void {
    }

    @:generated public static function __anon_23601(): Void {
    }

    @:generated public static function __anon_23603(): Void {
    }

    @:generated public static function __anon_23606(): Void {
    }

    @:generated public static function __anon_23611(): Void {
    }

    @:generated public static function __anon_23613(): Void {
    }

    @:generated public static function __anon_23614(): Void {
    }

    @:generated public static function __anon_23615(): Void {
    }

    @:generated public static function __anon_23618(): Void {
    }
}
