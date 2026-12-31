// This file has been completely decompiled.
package pr;

import level.LevelDisp;
import level.disp.AncientTemple;
import libs.Process;

class AncientTempleManager extends Process implements hxbit.Serializable {
    @:s public var lvl: pr.Level;
    @:s public var isOpened: Bool;

    public function new(lvl: pr.Level) {
        super(lvl);
        this.lvl = lvl;
        this.isOpened = false;
    }

    public function onResume(): Void {
        var lDisp: LevelDisp;
        var disp: AncientTemple;
        if (!this.isOpened) {
            if (this.lvl.game.subLevels[0] != this.lvl) {
                if (this.lvl.game.subLevels[0].atManager.isOpened) {
                    lDisp = this.lvl.lDisp;
                    disp = Std.downcast(lDisp, AncientTemple);
                    if (disp == null) {
                        throw "nope, should be disp.AncientTemple";
                    }
                    this.isOpened = true;
                    disp.switchColors(this.isOpened);
                    if (!tool.MusicManager.isCurrentMusic("templecutpart2")) {
                        Audio.ME.playMusic(tool.MusicManager.get("templecutpart2", null), null);
                    }
                }
            }
        } else {
            lDisp = this.lvl.lDisp;
            disp = Std.downcast(lDisp, AncientTemple);
            if (disp == null) {
                throw "nope, should be disp.AncientTemple";
            }
            this.isOpened = true;
            disp.switchColors(this.isOpened);
            if (!tool.MusicManager.isCurrentMusic("templecutpart2")) {
                Audio.ME.playMusic(tool.MusicManager.get("templecutpart2", null), null);
            }
        }
    }

    public function onReload(): Void {
        super.init();
        this.onResume();
    }

    public function updateState(): Void {
        var flag: Bool;
        if (!this.isOpened) {
            var length: Int = (cast this.lvl.entitiesByClass.get(54511) : Array<en.inter.button.ATSwitch>).length;
            var atSwitches: Array<en.inter.button.ATSwitch> = ([] : Array<en.inter.button.ATSwitch>);
            for (entitiesByCla in (cast this.lvl.entitiesByClass.get(54511) : Array<en.inter.button.ATSwitch>)) {
                if (entitiesByCla.isActivated()) {
                    atSwitches.push(entitiesByCla);
                }
            }
            flag = length - atSwitches.length <= 0;
        } else {
            flag = false;
        }
        if (flag) {
            Audio.ME.stopMusic(cast 1);
            var disp: AncientTemple = Std.downcast(this.lvl.lDisp, AncientTemple);
            if (disp == null) {
                throw "nope, should be disp.AncientTemple";
            }
            this.lvl.cm.create({
                1000;
                this.isOpened = true;
                this.lvl.fx.flashMask(16744448, 0.5, 0.25);
                this.lvl.viewport.shakeS(0.0, 1.0, 5.5);
                disp.switchColors(this.isOpened);
                this.lvl.lAudio.playEvent(hxd.Res.sfx.cine.temple_change, null, null, null);
                5500;
                Audio.ME.playMusic(tool.MusicManager.get("templecutpart2", null), null);
            });
            for (atd in (cast this.lvl.entitiesByClass.get(9227) : Array<en.inter.door.ATDoor>)) {
                atd.toggle();
            }
            for (atst in (cast this.lvl.entitiesByClass.get(51765) : Array<en.inter.ATStatue>)) {
                if (atst.lMob.outOfStoneInstantly) {
                    atst.isReleased = true;
                    var atstCd: tool.Cooldown;
                    atstCd = atst.cd;
                    var value3: Float;
                    atstCd.setF("destroy", 0.2 * atst.cd.baseFps, false);
                    var attachMob: en.Mob;
                    attachMob = atst._level.attachMob(atst.lMob);
                    attachMob.setPosCase(atst.cx, atst.cy, null, null);
                    var dir: Int;
                    dir = (atst.dir >= 0 ? 1 : -1);
                    if (attachMob.onDirChange != null && attachMob.dir != dir) {
                        attachMob.onDirChange(dir);
                    }
                    @:bypassAccessor attachMob.dir = dir;
                    attachMob.hidden = false;
                    attachMob.enableRepelling();
                    attachMob.visible = true;
                }
            }
        }
    }

    public override function update(): Void {
        super.update();
    }
}
