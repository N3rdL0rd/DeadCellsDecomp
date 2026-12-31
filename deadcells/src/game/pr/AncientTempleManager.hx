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
            this.lvl.cm.__beginNewQueue();
            this.lvl.cm.__add(function(): Void {
        }, 1000, null);
            this.lvl.cm.__add(function(): Void {
        this.isOpened = true;
    }, 0, null);
            this.lvl.cm.__add(function() {
        var value2: Null<Float> = 0.5;
        var value: Null<Float> = 0.25;
        if (value == null) {
            value = 0.1;
        }
        if (value2 == null) {
            value2 = 0.35;
        }
        this.lvl.fx.customMask(16744448, cast(value2, Float), 0.04, cast(value, Float), cast(value, Float) * 1.5, null);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {
        this.lvl.viewport.shakeS(0.0, 1.0, 5.5);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {
        disp.switchColors(this.isOpened);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {
        var audioTmp = this.lvl.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEvent((cast loaderTmp.loadCache("sfx/cine/temple_change.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {
        }, 5500, null);
            this.lvl.cm.__add(function(): Void {
        Audio.ME.playMusic(tool.MusicManager.get("templecutpart2", null), null);
    }, 0, null);
            for (atd in (cast pr.Level.inlineL41(this.lvl.entitiesByClass, 9227) : Array<en.inter.door.ATDoor>)) {
                atd.toggle();
            }
            for (atst in (cast pr.Level.inlineL41(this.lvl.entitiesByClass, 51765) : Array<en.inter.ATStatue>)) {
                if (atst.lMob.outOfStoneInstantly) {
                    atst.isReleased = true;
                    var atstCd: tool.Cooldown;
                    atstCd = atst.cd;
                    var value3: Float;
                    atstCd._setF(52428800, 0.2 * atst.cd.baseFps, false);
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
