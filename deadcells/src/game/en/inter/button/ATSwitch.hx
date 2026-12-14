// This file has been completely decompiled.
package en.inter.button;

import ui.HUD;
import libs.data.GetText;

class ATSwitch extends en.inter.button.Button {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.button.ATSwitch);
    public static var __eclids: Array<Int> = [54511, 62836, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.spriteReady = "switchBlue";
        this.spriteActivated = "switchOrange";
        this.activationFxColor = 16744448;
    }

    public override function init(): Void {
        super.init();
        if (this._level.atManager == null) {
            this._level.atManager = new pr.AncientTempleManager(this._level);
        }
        if (this._level.atManager.isOpened) {
            this.setActivated();
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (!this.activated) {
            super.setGlowColor(44287, null, null, null);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 443129, (this.activated ? "minimapATSwitchOrange" : "minimapATSwitch"), null, null, null, null, null);
    }

    public override function canActivate(by: en.Hero): Bool {
        return !by.inDanger();
    }

    public override function onActivationFail(by: en.Hero): Void {
        by.popError(GetText.inlineL113(Lang.t, "Eliminez d'abord les ennemis proches !", null), null);
    }

    public override function setActivated(): Void {
        super.setActivated();
        super.setGlowColor(16744448, null, null, null);
    }

    public override function onActivationSuccess(by: en.Hero): Void {
        this._level.atManager.updateState();
        this.minimapTracking();
    }

    public override function getCLID(): Int {
        return en.inter.button.ATSwitch.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.button.ATSwitch.__eclids;
    }
}
