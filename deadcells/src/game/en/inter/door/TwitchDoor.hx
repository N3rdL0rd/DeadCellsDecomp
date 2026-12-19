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
        super.minimapTracking();
        if (this._closed) {
            var var3: LevelMap;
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
        super.onActivate(by, lp);
        var var27: String = GetText.inlineL113(Lang.t, "Cette porte s'ouvrira à la fin des votes en cours.", null);
        if (by.life > 0 && !by.destroyed) {
            by.say(var27, null, null, null);
            if (by.lastSay != null) {
                var byCd: tool.Cooldown;
                byCd = by.cd;
                var byCd2: tool.Cooldown;
                byCd2 = by.cd;
                var get2: tool.Cooldown.CdInst;
                get2 = by.cd.fastCheck.get(226492416);
                var var20: Float;
                if (get2 == null) {
                    var20 = 0.0;
                } else {
                    var20 = get2.frames;
                }
                byCd._setF(226492416, var20 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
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
        super.fixedUpdate();
        if (!this.cd._hasSetF(1002438656, 0.2 * this.cd.baseFps, false)) {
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
