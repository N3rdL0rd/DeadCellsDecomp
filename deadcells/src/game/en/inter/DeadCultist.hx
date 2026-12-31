// This file has been completely decompiled.
package en.inter;

import cine.TakeControlCultist;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class DeadCultist extends en.Interactive {
    public static var __eclids: Array<Int> = [31951, 47977, 38538];

    @:s public var hasBlueprintToDrop: Bool = true;
    @:s public var hasBeenActivated: Bool = false;
    @:s public var deadCultistID: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, deadCultistID: Int, dir: Int) {
        super(lvl, x, y);
        super.disableAllPhysics();
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.deadCultistID = deadCultistID;
    }

    public override function init(): Void {
        super.init();
        var user: User = (this._level == null ? null : this._level.game.user);
        this.hasBlueprintToDrop = !user.itemMeta.hasRevealedItem("Cultist");
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DeadCultist.atlas");
        var str: String = "dead" + this.deadCultistID;
        var dpRoomMainBack: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, str, 0.5, 0.5, dpRoomMainBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DeadCultist0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("dead" + this.deadCultistID, null, null).stopOnLastFrame();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && this.hasBlueprintToDrop) {
            return !by.hasBlueprint("Cultist");
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.hasBeenActivated || !this.hasBlueprintToDrop) {
            return;
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        this.hasBlueprintToDrop = !user.itemMeta.hasRevealedItem("Cultist");
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Inspecter", null), null, null);
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        if (this._level.game.hero.hasSkin(null, "Cultist")) {
            return;
        }
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Posséder", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.hasBeenActivated) {
            return;
        }
        HUD.ME.minimap.stopTracking(this);
        this.dropSkin();
        this.hasBeenActivated = true;
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return !this._level.game.hero.hasSkin(null, "Cultist");
    }

    public override function onActivateHomunculus(hom: en.Homunculus): Void {
        super.onActivateHomunculus(hom);
        new TakeControlCultist(this._level.game.hero, hom, this, () -> this.destroy());
    }

    public function dropSkin(): Void {
        var e: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy, "Cultist");
        e.init();
        e.dx = this.dir * 0.2;
        e.dy = -0.2;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(840957952, 0.3 * this.cd.baseFps, false)) {
            var offsetX: Int = 0;
            var offsetY: Int = 0;
            var deadCultistID2: Int = this.deadCultistID;
            switch (deadCultistID2) {
                case 1:
                    offsetX = 0;
                    offsetY = 0;
                case 2:
                    offsetX = 12 * this.dir;
                    offsetY = 0;
                case 3:
                    offsetX = 0;
                    offsetY = -24;
            }
            this._level.fx.bloodDrop(this, (this.cx + this.xr) * 24.0 + offsetX + Math.random() * 9.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY + (-10.0 + Math.random() * 20.0));
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DeadCultist.__eclids;
    }
}
