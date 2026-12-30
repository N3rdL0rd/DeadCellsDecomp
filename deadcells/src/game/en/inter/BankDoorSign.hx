// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;

class BankDoorSign extends en.Interactive {
    public static var __eclids: Array<Int> = [35093, 47977, 38538];
    @:s public var droppedKey: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.activationPriority = 1.0;
        this.radius = 12.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
        var door = (pr.Level.inlineL41(this._level.entitiesByClass, 28307) : Array<en.inter.door.BankNpcDoor>)[0];
        var direction = if (door == null) this.dir else {
            var x = (this.cx + this.xr) * 24.0;
            (door.cx + door.xr) * 24.0 < x ? -1 : 1;
        };
        var var45 = direction >= 0 ? 1 : -1;
        if (this.onDirChange != null && this.dir != var45) {
            this.onDirChange(var45);
        }
        @:bypassAccessor this.dir = var45;
        if (cast(pr.Game.ME.getBiomeVisitCount("Bank"), Int) > 1 && !this.droppedKey) {
            this.droppedKey = true;
            var key: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("BankFloor1Keycard", null), true, false);
            key.init();
            key.dx = 0.65;
            key.dy = -0.6;
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
        }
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
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U28_BANKER_SIGN_DIALOG_1", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() { by.spr.get_anim().play("what", null, null); }, 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U28_BANKER_SIGN_DIALOG_2", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U28_BANKER_SIGN_DIALOG_3", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.closeSay(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BankDoorSign.__eclids;
    }

    @:generated public static function __anon_23221(): Void {
    }

    @:generated public static function __anon_23224(): Void {
    }

    @:generated public static function __anon_23226(): Void {
    }
}
