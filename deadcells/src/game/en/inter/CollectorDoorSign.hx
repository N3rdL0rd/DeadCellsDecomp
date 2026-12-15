// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;

class CollectorDoorSign extends en.Interactive {
    public static var __eclids: Array<Int> = [55827, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.CollectorDoorSign);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.activationPriority = 1.0;
        this.radius = 12.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.fx, "collectorDoorSign", null, null, null, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get("Inspecter", null), null, null);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 - this.dir * 24, null, 2.0, null), 0, null);
        gc.cm.__add(function() {}, 0, "walk");
        gc.cm.__add(function() {}, 100, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "\"Please DO NOT break that door!\" || Collector's door sign", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.closeSay(), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("what", null, null); }, 0, null);
        gc.cm.__add(function() {}, 600, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
    }

    public override function init(): Void {
        var var16: Int;
        super.init();
        var var8: en.inter.door.TriggeredDoor = (pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<Dynamic>)[0];
        if (var8 == null) {
            var16 = this.dir;
        } else {
            var16 = ((var8.cx + var8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var27: Int = (var16 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var27) {
            this.onDirChange(var27);
        }
        this.dir = var27;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CollectorDoorSign.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.CollectorDoorSign.__clid;
    }

    public static function __anon_23555(): Void {
    }

    public static function __anon_23556(): Void {
    }

    public static function __anon_23560(): Void {
    }

    public static function __anon_23563(): Void {
    }
}
