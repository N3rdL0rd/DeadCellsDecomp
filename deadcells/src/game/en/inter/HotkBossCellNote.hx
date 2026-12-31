// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;

class HotkBossCellNote extends en.Interactive {
    public static var __eclids: Array<Int> = [45082, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int) {
        super(lvl, x, y);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
        e.addActivate(Lang.t.get("Inspecter",null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.create({
            gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 + this.dir * 24, null, (null : (Void -> Void)));
            end("walk");
            100;
            by.lookAt(this);
            by.spr.get_anim().play("remain", null, null).loop(null);
            by.say(Lang.t.get("\"If you read this, it means that I'm dead.\" || 5th BC clue",null), null, null, null);
            end;
            by.say(Lang.t.get("\"You need to investigate the report about the Giant's corpse having disappeared from the Prison.\"",null), null, null, null);
            end;
            by.say(Lang.t.get("\"The King entrusted him with something that mustn't fall in the wrong hands.\"",null), null, null, null);
            end;
            by.closeSay();
            by.spr.get_anim().play("what", null, null);
            600;
            gc.destroyed = true;
        });
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.HotkBossCellNote.__eclids;
    }
}
