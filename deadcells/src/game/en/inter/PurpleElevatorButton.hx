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
    public static var __clid: Int = hxbit.Serializer.registerClass(PurpleElevatorButton);

    public var isActivated: Bool;
    public var elevatorTarget: en.inter.elevator.PurpleElevator;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.isActivated = false;
        super(lvl, x, y);
        this.hei = 31.200000000000003;
    }

    public function set_isActivated(v: Bool): Bool {
        if (v != this.isActivated && this.spr != null) {
            var spr2: HSprite = this.spr;
            var var7: String = (v ? "switchPurpleDown" : "switchPurpleUp");
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var7 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (var7 != null && var7 != spr2.groupName) {
                spr2.groupName = var7;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                var lib3: SpriteLib;
                lib3 = spr2.lib;
                var groupName2: String;
                groupName2 = spr2.groupName;
                var var52: LibGroup;
                if (groupName2 == null) {
                    var52 = lib3.currentGroup;
                } else {
                    var52 = lib3.groups.get(groupName2);
                }
                spr2.group = var52;
                var lib2: SpriteLib;
                lib2 = spr2.lib;
                var groupName3: String;
                groupName3 = spr2.groupName;
                var var54: LibGroup;
                if (groupName3 == null) {
                    var54 = lib2.currentGroup;
                } else {
                    var54 = lib2.groups.get(groupName3);
                }
                var var57: FrameData;
                if (var54 == null) {
                    var57 = null;
                } else {
                    var57 = var54.frames[0];
                }
                spr2.frameData = var57;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
                }
                if (spr2.rawTile == null) {
                    spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                } else {
                    spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                }
                if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                    spr2.onPageChange();
                }
                spr2.lastPage = spr2.frameData.page;
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
        }
        this.isActivated = v;
        return v;
    }

    public override function init(): Void {
        super.init();
        for (elevator in (cast pr.Level.inlineL41(this._level.entitiesByClass, 24519) : Array<en.inter.elevator.PurpleElevator>)) {
            var var11: Room;
            if (elevator._level == null) {
                var11 = null;
            } else {
                var var12: LevelMap;
                if (elevator._level == null) {
                    var12 = null;
                } else {
                    var12 = elevator._level.map;
                }
                var11 = var12.getRoomAt(elevator.cx, elevator.cy);
            }
            if (var11.rGroup == 116) {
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
            var var23: Room;
            if (this._level == null) {
                var23 = null;
            } else {
                var var24: LevelMap;
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                var23 = var24.getRoomAt(this.cx, this.cy);
            }
            var m: Marker = var23.getMarker("SpecialEquipment", null);
            var var54: Room;
            if (this._level == null) {
                var54 = null;
            } else {
                var var56: LevelMap;
                if (this._level == null) {
                    var56 = null;
                } else {
                    var56 = this._level.map;
                }
                var54 = var56.getRoomAt(this.cx, this.cy);
            }
            var nextCy: Int = var54.y + m.cy;
            if (m.height > 1) {
                nextCy = this.cy;
            }
            if (nextCy < this.elevatorTarget.getYTop()) {
                this.elevatorTarget.setYTop(nextCy);
            }
            var elevatorTarget2: en.inter.elevator.PurpleElevator = this.elevatorTarget;
            elevatorTarget2.ty = (this.cy + 1) * 24;
            elevatorTarget2.moveDir = ((elevatorTarget2.cy + elevatorTarget2.yr) * 24.0 < elevatorTarget2.ty ? 1 : -1);
            if ((elevatorTarget2.cy + elevatorTarget2.yr) * 24.0 != elevatorTarget2.ty) {
                elevatorTarget2._level.lAudio.playEventAt(elevatorTarget2.sfxElevatorStart, (elevatorTarget2.cx + elevatorTarget2.xr) * 24.0, (elevatorTarget2.cy + elevatorTarget2.yr) * 24.0, null, null, null);
                var playEventOn2: Event;
                playEventOn2 = elevatorTarget2._level.lAudio.playEventOn(elevatorTarget2.sfxElevatorLoop, elevatorTarget2, null, null, null);
                playEventOn2.fadeInTime = 1.5;
                playEventOn2.holdWhile(elevatorTarget2.isMoving, true, 0.0, null);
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

    public override function getCLID(): Int {
        return PurpleElevatorButton.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isActivated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(PurpleElevatorButton.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.set_isActivated(false);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.set_isActivated(__ctx.input.get(__ctx.inPos++) != 0);
    }
}
