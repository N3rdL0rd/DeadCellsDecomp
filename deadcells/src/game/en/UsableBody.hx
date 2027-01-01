// This file has been completely decompiled.
package en;

import cine.HomunculusAnal;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import shader.ColorMap;
import ui.Tooltip;

class UsableBody extends en.Interactive {
    public static function createFromExistingHero(h: en.Hero): en.UsableBody {
        var e: en.UsableBody = new en.UsableBody(h._level, h.cx, h.cy, h.dir, ((h._level == null ? null : h._level.game.user) : User).heroSkin);
        e.init();
        e.xr = h.xr;
        e.yr = h.yr;
        return e;
    }

    public static var __eclids: Array<Int> = [10111, 47977, 38538];

    @:s public var skinId: String;
    @:s public var skin: CdbRow<Data.Skin>;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int, sk: String) {
        super(lvl, x, y);
        this.skinId = sk;
        this.skin = cast Cdb.getSkinInfo(this.skinId);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.xr = 0.5;
        super.set_targetable(true);
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var animGroup: String = "dead";
        var spriteLib: SpriteLib = Assets.getHeroLib(cast this.skin);
        var normalTexture: h3d.mat.Texture = spriteLib.getNormalMapFromGroup(animGroup);
        super.initSprite(spriteLib, animGroup, 0.5, 0.5, Const.DP_ROOM_BACK, true, null, normalTexture);
        super.setGlowColor(0, null, null, null);
        var map: h3d.mat.Texture = Assets.getHeroColorMap(cast this.skin);
        if (map != null) {
            (cast this.spr.addShader(new ColorMap(map)) : ColorMap);
        }
        super.createConfLight("Hero");
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return this._targetable;
    }

    public override function onActivateHomunculus(by: en.Homunculus): Void {
        super.onActivateHomunculus(by);
        super.removeLightTip();
        super.removeLargeTip();
        new HomunculusAnal(by, this, true, this.skinId);
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        if (this.cd.has("tip")) {
            return;
        }
        var e: Tooltip = super.createLargeTip(null);
        e.title(Lang.t._("Corps décapité"));
        e.activate(Lang.t._("Pénétrer"), null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.UsableBody.__eclids;
    }
}
