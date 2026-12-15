// This file has been completely decompiled.
package en.inter.door;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class BossDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.BossDoor);
    public static var __eclids: Array<Int> = [30847, 30924, 47977, 38538];

    public var isMain: Bool;
    public var shine: Bool;
    public var bgFx: HSprite;

    public function new(lvl: pr.Level, cx: Int, cy: Int, isMain: Bool) {
        this.bgFx = null;
        this.shine = true;
        super(lvl, cx, cy);
        this.isMain = isMain;
        this.hei = 96.0;
        this.radius = 24.0;
        super.set_closed(true);
        this.autoClose = false;
    }

    public function get_isADlcPLevel(): Bool {
        return this._level.map.infos.dlc == "Purple";
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("prisonBossDoor", "prisonBossDoorSide", "hingeBigDoors", null, null, null);
    }

    public function closeAndLock(onEnd: (Void -> Void)): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.closeFast(onEnd);
        if (this.shine) {
            var cd2: tool.Cooldown = this.cd;
            var var37: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(146800640);
            if (get2 == null || !(var37 < get2.frames) || !false) {
                if (var37 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var37;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(146800640, var37);
                        cd2.fastCheck.set(146800640, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        this._level.game.hero.resetTpItems();
        this.locked = true;
        if (this.get_isADlcPLevel()) {
            this.bgFx = new HSprite(super.getLevelAtlas("prisonBossDoorSideFx"), "prisonBossDoorSideFx", 0, null);
            var bgFx2: HSprite = this.bgFx;
            bgFx2.posChanged = true;
            bgFx2.x = (this.cx + this.xr) * 24.0;
            bgFx2.posChanged = true;
            bgFx2.y = (this.cy + this.yr) * 24.0;
            var loop2: AnimManager = this.bgFx.get_anim().play("prisonBossDoorSideFx", null, null).loop(null);
            if (!loop2.destroyed && loop2.stack.length > 0) {
                loop2.stack[loop2.stack.length - 1].speed = 0.2;
            }
            var bgFxPivot: SpritePivot = this.bgFx.pivot;
            bgFxPivot.centerFactorX = 0.5;
            bgFxPivot.centerFactorY = 0.865;
            bgFxPivot.usingFactor = true;
            bgFxPivot.isUndefined = false;
            this._level.scroller.addChildAt(this.bgFx, Const.DP_ROOM_MAIN_BACK);
        }
    }

    public function openAndUnlock(dir: Int = 1): Void {
        super.open(dir, null, null);
        this.locked = false;
        if (this.bgFx != null) {
            var bgFx2: HSprite = this.bgFx;
            if (bgFx2 != null && bgFx2.parent != null) {
                bgFx2.parent.removeChild(bgFx2);
            }
            this.bgFx = null;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.bgFx != null) {
            var bgFx2: HSprite = this.bgFx;
            if (bgFx2 != null && bgFx2.parent != null) {
                bgFx2.parent.removeChild(bgFx2);
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed && !this.locked) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var var4: Float;
        var var9: Bool;
        var var26: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var42: Bool;
        super.postUpdate();
        if (this.shine) {
            if (this._closed && this.locked) {
                cd2 = this.cd;
                var4 = 1.4 * this.cd.baseFps;
                if (cd2.fastCheck.exists(146800640)) {
                    var9 = true;
                } else {
                    var26 = Math.ffloor(var4 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(146800640);
                    if (get2 == null || !(var26 < get2.frames) || !false) {
                        if (var26 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var26;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(146800640, var26);
                                cd2.fastCheck.set(146800640, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var9 = false;
                }
                var42 = !var9;
            } else {
                var42 = false;
            }
            if (var42) {
                this._level.fx.doorShine(this, 3342335, 0.6, 0.8);
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.BossDoor.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.shine = true;
        this.bgFx = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.BossDoor.__eclids;
    }
}
