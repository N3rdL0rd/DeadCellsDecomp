// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import level.LevelAudio.Event;

class PurpleElevatorButton extends en.Interactive {
    public static var __eclids: Array<Int> = [5048, 47977, 38538];

    @:s public var isActivated(default, set): Bool = false;
    public var elevatorTarget: en.inter.elevator.PurpleElevator;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
    }

    public function set_isActivated(v: Bool): Bool {
        if (v != this.isActivated && this.spr != null) {
            this.spr.set(null, v ? "switchPurpleDown" : "switchPurpleUp");
        }
        this.isActivated = v;
        return v;
    }

    public override function init(): Void {
        super.init();
        for (elevator in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24519) : Array<en.inter.elevator.PurpleElevator>)) {
            var roomAt: Room;
            if (elevator._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (elevator._level == null ? null : elevator._level.map);
                roomAt = levelMap.getRoomAt(elevator.cx, elevator.cy);
            }
            if (roomAt.rGroup == 116) {
                this.elevatorTarget = elevator;
                break;
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, (this.isActivated ? "switchPurpleDown" : "switchPurpleUp"), null, null, null, null, null, null);
        super.setGlowColor(7420426, null, null, null);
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
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/purpleDLC_callElevator.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.set_isActivated(true);
        this._level.fx.activateATSwitch(this, 10946356);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), 10946356);
        if (this.elevatorTarget != null) {
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            var m: Marker = roomAt.getMarker("SpecialEquipment", null);
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            var nextCy: Int = roomAt2.y + m.cy;
            if (m.height > 1) {
                nextCy = this.cy;
            }
            if (nextCy < this.elevatorTarget.getYTop()) {
                this.elevatorTarget.setYTop(nextCy);
            }
            var elevatorTarget: en.inter.elevator.PurpleElevator = this.elevatorTarget;
            elevatorTarget.ty = (this.cy + 1) * 24;
            elevatorTarget.moveDir = ((elevatorTarget.cy + elevatorTarget.yr) * 24.0 < elevatorTarget.ty ? 1 : -1);
            if ((elevatorTarget.cy + elevatorTarget.yr) * 24.0 != elevatorTarget.ty) {
                elevatorTarget._level.lAudio.playEventAt(elevatorTarget.sfxElevatorStart, (elevatorTarget.cx + elevatorTarget.xr) * 24.0, (elevatorTarget.cy + elevatorTarget.yr) * 24.0, null, null, null);
                var playEventOn: Event;
                playEventOn = elevatorTarget._level.lAudio.playEventOn(elevatorTarget.sfxElevatorLoop, elevatorTarget, null, null, null);
                playEventOn.fadeInTime = 1.5;
                playEventOn.holdWhile(elevatorTarget.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.elevatorTarget.isReady()) {
            this.set_isActivated(this.elevatorTarget.cy == this.cy || this.elevatorTarget.isGoingTo(this.cy));
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return PurpleElevatorButton.__eclids;
    }
}
