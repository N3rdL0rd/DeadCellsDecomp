// This file has been completely decompiled.
package en.inter;

import libs.data.GetText;
import libs.misc.Tweenie;
import ui.sel.SkinSelector;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import ui.HUD;
import ui.LightTip;
class Skinner extends en.Interactive {
    public static var __eclids: Array<Int> = [29558, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(Skinner);

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
        this.xr = 0.5;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.tryGetAtlas(DynamicLoadAtlas.Lore), "tailorRoomCurtain", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Se changer", null), null, null);
    }

    public function onCloseUI(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
        this._level.viewport.closeFocus();
        this._level.viewport.track(this._level.game.hero, null);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        gc.cm.__add(() -> audioRecv.playEvent((cast loader.loadCache("sfx/npc/skinner_exit.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        gc.cm.__add(() -> gc.heroWalkUntil(this._level.game.hero, (this.cx + this.xr) * 24.0 - 72.0, null, 2.0, null), 0, null);
        gc.cm.__add(function() {}, 0, "walk");
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.disableBars();
        (pr.Level.inlineL41(this._level.entitiesByClass, 21542) : Array<Dynamic>)[0].dance();
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var14: (Void -> Float);
        var var16: ((Float) -> Void);
        var var84: (Void -> Float);
        var var86: ((Float) -> Void);
        var var95: (Void -> Float);
        var var97: ((Float) -> Void);
        var var128: CdInst;
        super.onActivate(by, lp);
        HUD.ME.hide(null);
        by.lockControlsS(1.0);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var13: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
        var16 = var15;
        tw2.create_(var14, var16, null, 1.25, null, 200.0).update(viewport2.updateSizes);
        this._level.viewport.showFocus((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 144.0);
        var viewport3: Viewport = this._level.viewport;
        var var69: Float = (this.cx + this.xr) * 24.0;
        var var81: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 144.0;
        var tw3: Tweenie = viewport3.tw;
        var var83: (Void -> Dynamic) = () -> viewport3.realX;
        if (var83 == null) {
            var84 = null;
        } else {
            var84 = () -> cast(var83(), Float);
        }
        var var85: ((Dynamic) -> Void) = (var1) -> viewport3.realX = cast(var1, Float);
        var86 = var85;
        tw3.create_(var84, var86, null, var69, null, 500.0);
        var tw4: Tweenie = viewport3.tw;
        var var94: (Void -> Dynamic) = () -> viewport3.realY;
        if (var94 == null) {
            var95 = null;
        } else {
            var95 = () -> cast(var94(), Float);
        }
        var var96: ((Dynamic) -> Void) = (var1) -> viewport3.realY = cast(var1, Float);
        var97 = var96;
        tw4.create_(var95, var97, null, var81, null, 500.0);
        var cd2: Cooldown = viewport3.cd;
        var var111: Float = Math.ffloor(0.5 * viewport3.cd.baseFps * 1000.0) / 1000.0;
        var var31: CdInst = cd2._getCdObject(155189248);
        if (var31 == null || !(var111 < var31.frames) || !false) {
            if (var111 <= 0.0) {
                if (var31 != null) {
                    cd2.cdList.remove(var31);
                    var31.frames = 0.0;
                    var31.cb = null;
                    cd2.fastCheck.remove(var31.k);
                }
            } else {
                cd2.fastCheck.set(155189248, true);
                if (var31 != null) {
                    var31.frames = var111;
                } else {
                    cd2.cdList.push(new CdInst(155189248, var111));
                }
            }
            if (null != null) {
                if (var111 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var128 = cd2._getCdObject(155189248);
                    if (var128 == null) {
                        throw 'cannot bind onComplete(${155189248}): cooldown ${155189248} isn\'t running';
                    }
                    var128.cb = null;
                }
            }
        }
        viewport3.goTo(var69, var81, true);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> gc.heroWalkUntil(this._level.game.hero, (this.cx + this.xr) * 24.0, null, 2.0, null), 0, null);
        gc.cm.__add(function() {}, 0, "walk");
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/npc/skinner_enter.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.disableBars();
        gc.disableShowHUD = true;
        gc.onDisposeCb = () -> this.delayer.addS(null, () -> new SkinSelector(1, this), 0.5);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.skinnerDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return Skinner.__eclids;
    }

    public override function getCLID(): Int {
        return Skinner.__clid;
    }

    public static function __anon_24552(): Void {
    }

    public static function __anon_24561(): Void {
    }
}
