// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
class TwitchDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.TwitchDoor);
    public static var __eclids: Array<Int> = [30160, 30924, 47977, 38538];

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 96.0;
        this.radius = 24.0;
        this.locked = true;
        super.set_breakable(false);
        this.autoClose = false;
        super.set_closed(true);
    }

    public override function minimapTracking(): Void {
        var var3: LevelMap;
        super.minimapTracking();
        if (this._closed) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (!var3.hasMarker("NoMinimap", this.cx, this.cy)) {
                HUD.ME.minimap.track(this, 14300965, "minimapMagicGate", null, null, null, null, null);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin("magicDoor", "magicDoorSide", "hingeBigDoors", "magicDoorGradient", null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var39: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        var var27: String = GetText.inlineL113(Lang.t, "Cette porte s'ouvrira à la fin des votes en cours.", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var27, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var20 = 0.0;
                } else {
                    var20 = get2.frames;
                }
                var39 = Math.ffloor(var20 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || !(var39 < get3.frames) || !false) {
                    if (var39 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var39;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var39);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var26: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1002438656)) {
            var9 = true;
        } else {
            var var29: Float = Math.ffloor(var26 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1002438656);
            if (get2 == null || !(var29 < get2.frames) || !false) {
                if (var29 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var29;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1002438656, var29);
                        cd2.fastCheck.set(1002438656, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var any: Bool = false;
            for (v in this._level.game.twitchVotes) {
                if (!v.isSuspended() && v.locksTwitchDoor) {
                    any = true;
                    break;
                }
            }
            if (any) {
                super.close(0);
            } else {
                super.open(1, null, null);
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.TwitchDoor.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.TwitchDoor.__eclids;
    }
}
