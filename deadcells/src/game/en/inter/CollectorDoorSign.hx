// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;

class CollectorDoorSign extends en.Interactive {
    public static var __eclids: Array<Int> = [55827, 47977, 38538];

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
        gc.cm.create({
            gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 - this.dir * 24, null, (null : (Void -> Void)));
            end("walk");
            100;
            by.lookAt(this);
            by.spr.get_anim().play("remain", null, null).loop(null);
            by.say(Lang.t.get("\"Please DO NOT break that door!\" || Collector's door sign",null), null, null, null);
            end;
            by.closeSay();
            by.spr.get_anim().play("what", null, null);
            600;
            gc.destroyed = true;
        });
    }

    public override function init(): Void {
        super.init();
        var door = (pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)[0];
        var direction = if (door == null) this.dir else {
            var x = (this.cx + this.xr) * 24.0;
            (door.cx + door.xr) * 24.0 < x ? -1 : 1;
        };
        var dir = direction >= 0 ? 1 : -1;
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CollectorDoorSign.__eclids;
    }
}
