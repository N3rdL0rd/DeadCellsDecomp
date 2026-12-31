// This file has been completely decompiled.
package en.inter.button;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Button extends en.Interactive {
    public static var __eclids: Array<Int> = [62836, 47977, 38538];

    @:s public var activated: Bool;
    @:s public var spriteReady: String;
    @:s public var spriteActivated: String;
    @:s public var activationFxColor: Int;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.activated = false;
        this.spriteReady = "empty";
        this.spriteActivated = "empty";
        this.activationFxColor = 16711935;
    }

    public function getSpriteLib(): SpriteLib {
        return Assets.gameElements;
    }

    public function getLightTipStr(): String {
        return GetText.inlineL113(Lang.t, "Activer", null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this.getSpriteLib(), this.spriteReady, null, null, null, null, null, null);
        if (this.activated) {
            this.spr.set(null, this.spriteActivated);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.activated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(this.getLightTipStr(), null, null);
    }

    public function canActivate(by: en.Hero): Bool {
        return true;
    }

    public function onActivationFail(by: en.Hero): Void {
    }

    public function onActivationSuccess(by: en.Hero): Void {
    }

    public function setActivated(): Void {
    this.activated = true;
    this.spr.set(null, this.spriteActivated);
}

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.canActivate(by)) {
            this.onActivationFail(by);
            return;
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.setActivated();
        this._level.fx.activateATSwitch(this, this.activationFxColor);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), this.activationFxColor);
        this.onActivationSuccess(by);
    }

    public function isActivated(): Bool {
        return this.activated;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.button.Button.__eclids;
    }
}
