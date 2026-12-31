// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;

class WorkInProgress extends en.Interactive {
    public static var __eclids: Array<Int> = [28983, 47977, 38538];

    @:s public var text: String;

    public function new(lvl: pr.Level, x: Int, y: Int, text: String) {
        super(lvl, x, y);
        this.text = text;
        this.radius = 36.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.common, "workInProgress", null, null, null, null, null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.cd._hasSetF(1182793728, this.cd.baseFps, false)) {
            super.say(this.text, null, null, null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Examiner", null), null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.WorkInProgress.__eclids;
    }
}
