// This file has been completely decompiled.
package en.inter;

import cine.LighthousePipeExit;
import ui.LightTip;
import libs.data.GetText;

class TopLighthouseGetAway extends en.Interactive {
    public static var __eclids: Array<Int> = [51492, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TopLighthouseGetAway);

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 84.0;
        this.radius = 36.0;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return true;
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Sortir", null), null, null);
    }

    public override function onActivateHomunculus(by: en.Homunculus): Void {
        super.onActivateHomunculus(by);
        if (by.attachedToHero && this._level.game.hero.inventory.countItemKind("LighthouseKey") > 0) {
            by.say(GetText.inlineL113(Lang.t, "L'évacuation semble être bouchée...Il doit sûrement y avoir une autre issue.", null), null, null, null);
        } else {
            new LighthousePipeExit();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TopLighthouseGetAway.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TopLighthouseGetAway.__clid;
    }
}
