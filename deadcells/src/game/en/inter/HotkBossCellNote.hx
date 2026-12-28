// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;

class HotkBossCellNote extends en.Interactive {
    public static var __eclids: Array<Int> = [45082, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.HotkBossCellNote);

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int) {
        super(lvl, x, y);
        var var6: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var6) {
            this.onDirChange(var6);
        }
        this.dir = var6;
    }

    public override function init(): Void {
        super.init();
        super.enableAllPhysics();
        super.bump(1.2 * this.dir, -0.5, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "Letter", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Inspecter", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 + this.dir * 24, null, (null : (Void -> Void))), 0, null);
        gc.cm.__add(function() {}, 0, "walk");
        gc.cm.__add(function() {}, 100, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "\"If you read this, it means that I'm dead.\" || 5th BC clue", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "\"You need to investigate the report about the Giant's corpse having disappeared from the Prison.\"", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "\"The King entrusted him with something that mustn't fall in the wrong hands.\"", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.closeSay(), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("what", null, null); }, 0, null);
        gc.cm.__add(function() {}, 600, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.HotkBossCellNote.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.HotkBossCellNote.__clid;
    }

    public static function __anon_24131(): Void {
    }

    public static function __anon_24132(): Void {
    }

    public static function __anon_24136(): Void {
    }

    public static function __anon_24138(): Void {
    }

    public static function __anon_24140(): Void {
    }

    public static function __anon_24143(): Void {
    }
}
