// This file has been completely decompiled.
package cine.queen;

import ui.LightTip;

class EndQueenPreSmash extends GameCinematic {
    public var queen: en.mob.boss.Queen;
    public var hero: en.Hero;

    public function new(_queen: en.mob.boss.Queen) {
        super();
        this.queen = _queen;
        this.hero = pr.Game.ME.hero;
        var lt: LightTip = this.queen.createLightTip(Direction.Up);
        var label: String = Lang.t.get("DLC3_FINISH_QUEEN || Prompt for killing Queen", null);
        lt.addControlLabel([14], label, null);
        lt.hide();
        pr.Game.ME.curLevel.viewport.track(this.queen, null);
        this.cm.create({
            this.walkUntil(this.hero, this.queen.getFootX() + 24 * this.queen.dir * 2, null, 0.15, true, 2.0, null);
            end("walk");
            this.hero.dir = this.hero.dirTo(this.queen);
            lt.show();
            lt.setDelayS(1.5);
            1500;
            end;
            lt.hide();
            this.destroyed = true;
        });
        this.onDisposeCb = function() {
        this.queen.ambiantChannel.stop();
        this.disableBars();
        this.hero.visible = false;
        this.queen.kill();
    };
    }
}
