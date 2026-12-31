// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Harpoon extends en.Interactive {
    public static var __eclids: Array<Int> = [6581, 47977, 38538];

    @:s public var isActivated: Bool;
    @:s public var target: en.Mob;
    @:s public var door: en.inter.door.TriggeredDoor;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "todoRed", null, null, null, null, null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.isActivated = true;
        var bu: en.inter.Harpoon.HarpoonBullet = new en.inter.Harpoon.HarpoonBullet(this, this.target, this.door);
        bu.init();
        this.door.open(((this.cx + this.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1), null, null);
        this._level.viewport.track(this, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Harpoon.__eclids;
    }
}

class HarpoonBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [29989, 1428, 38538];

    public function new(from: Entity, target: Entity, door: en.inter.door.TriggeredDoor) {
        var dx: Float = (target.cx + target.xr) * 24.0 - (from.cx + from.xr) * 24.0;
        var dy: Float = (target.cy + target.yr) * 24.0 - target.hei * 0.5 - ((from.cy + from.yr) * 24.0 - from.hei * 0.5);
        var da: Float = Math.atan2(dy, dx);
        super(from, tool.atk.AttackUtils.createFromHero(pr.Game.ME.hero, 1, null), da, null, null);
        this.ignoreWalls = true;
        this.maxDist = 99999.0;
        this.isAlwaysUpdated = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
                spr2.set(null, "saw");
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Harpoon.HarpoonBullet.__eclids;
    }
}
