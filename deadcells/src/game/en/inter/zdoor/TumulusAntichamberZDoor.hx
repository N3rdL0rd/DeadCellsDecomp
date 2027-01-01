// This file has been completely decompiled.
package en.inter.zdoor;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import level.ZDoorType;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.DefLighted;
import shader.NormalMap;

class TumulusAntichamberZDoor extends en.inter.ZDoor {
    @:generated public static var __eclids: Array<Int> = [48490, 3929, 47977, 38538];

    public var hsFront: HSprite;
    public var hsDoor: HSprite;
    public var hsDarkDoor: HSprite;
    @:s public var state: Int;
    public var type: ZDoorType;
    @:s public var frozenLabelValue: String;
    @:s public var currentNumberOfDefenders: Int;
    @:s public var fxLockFactor: Float;
    @:s public var lockFactor: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isArrival: Bool, type: ZDoorType, nbOfDefenders: Int) {
        super(lvl, x, y, destMap, linkId);
        this.type = type;
        this.state = 0;
        this.xr = 0.5;
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
        this.currentNumberOfDefenders = nbOfDefenders;
        this.fxLockFactor = this.lockFactor = 1.0;
    }

    public function decrementNbOfDefenders(): Void {
        this.currentNumberOfDefenders--;
        this.currentNumberOfDefenders = (this.currentNumberOfDefenders : Int);
        this.checkChallengeCondition();
    }

    public function checkChallengeCondition(): Void {
        if (this.type != ZDoorType.TumulusAntichamber) {
            ui.Console.ME.logError("Unexpected ZDoor with " + Std.string(this.type) + " type");
            return;
        }
        var flag: Bool = this.currentNumberOfDefenders == 0;
        if (flag) {
            this.open(null);
        } else {
            this.close(0);
        }
    }

    public function close(delayMs: Null<Int> = 2000): Void {
        this.state = 2;
        this.lockFactor = 1.0;
        this.tw.createMs(this.fxLockFactor, this.lockFactor, TType.TLinear, delayMs != null ? (cast(delayMs, Int) : Float) : null);
        if (cast(delayMs, Int) > 0) {
            this._level.lAudio.playEventAt(hxd.Res.sfx.env.tumulus_statue_door_open, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function init(): Void {
        super.init();
        this.type = ZDoorType.TumulusAntichamber;
        var flag: Bool = this.currentNumberOfDefenders == 0;
        if (flag) {
            this.open(cast 0);
        } else {
            this.close(0);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var arrow: HSprite = this.arrow;
        if (arrow != null && arrow.parent != null) {
            arrow.parent.removeChild(arrow);
        }
        this.arrow = null;
        super.removeAllLights(true);
        super.initSprite(Assets.common, "smallDoorMetaBack", 0.5, cast 1, this.backLayer, true, 0.85, Assets.common.getNormalMapFromGroup("smallDoorMetaBack"));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var hSprite: HSprite = this._level.slib.h_get("statuePorteContour", 0, 0.5, 1);
        this.hsFront = hSprite;
        super.setGlowColor(this.getGlowColorAccordingCurrentRoom(), null, null, this.hsFront);
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var hSprite2: HSprite = this._level.slib.h_get("fxTumulusTresorDoor", 0, 1, 1);
        this.hsDoor = hSprite2;
        this.hsDoor.blendMode = h2d.BlendMode.None;
        (cast this.hsDoor.addShader(new DefLighted(0.85)) : DefLighted);
        this._level.lDisp.applyLayerConf(this.hsDoor, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsDoor, this.curLayer);
        if (this.frozenLabelValue != null) {
            this.pText.set_text(this.frozenLabelValue);
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsDoor != null) {
            var hsDoor: HSprite = this.hsDoor;
            if (hsDoor != null && hsDoor.parent != null) {
                hsDoor.parent.removeChild(hsDoor);
            }
            this.hsDoor = null;
        }
        if (this.hsFront != null) {
            var hsFront: HSprite = this.hsFront;
            if (hsFront != null && hsFront.parent != null) {
                hsFront.parent.removeChild(hsFront);
            }
            this.hsFront = null;
        }
    }

    public function getGlowColorAccordingCurrentRoom(): Int {
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = this.getLevelMap();
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (roomAt.rGroup != 88) {
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = this.getLevelMap();
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt2.rGroup != 90) {
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap = this.getLevelMap();
                    roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                }
                if (roomAt3.rTemplate != "TumulusSalleTresor") {
                    var roomAt4: Room;
                    if (this._level == null) {
                        roomAt4 = null;
                    } else {
                        var levelMap4: LevelMap = this.getLevelMap();
                        roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
                    }
                    if (roomAt4.rTemplate != "TumulusSalleTresorLoot") {
                        var roomAt5: Room;
                        if (this._level == null) {
                            roomAt5 = null;
                        } else {
                            var levelMap5: LevelMap = this.getLevelMap();
                            roomAt5 = levelMap5.getRoomAt(this.cx, this.cy);
                        }
                        if (roomAt5.rTemplate != "TumulusPlantsBlood") {
                            var roomAt6: Room;
                            if (this._level == null) {
                                roomAt6 = null;
                            } else {
                                var levelMap6: LevelMap = this.getLevelMap();
                                roomAt6 = levelMap6.getRoomAt(this.cx, this.cy);
                            }
                            if (roomAt6.rTemplate != "FlyingSword") {
                                var roomAt7: Room;
                                if (this._level == null) {
                                    roomAt7 = null;
                                } else {
                                    var levelMap7: LevelMap = this.getLevelMap();
                                    roomAt7 = levelMap7.getRoomAt(this.cx, this.cy);
                                }
                                if (roomAt7.rTemplate != "TU_SwordArena") {
                                    return 0;
                                }
                            }
                            return Const.color("AntichamberZDoorFlyingSword");
                        }
                    }
                }
            }
        }
        return Const.color("AntichamberZDoorTresor");
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.hsFront != null) {
            this.hsFront.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDoor != null) {
            this.hsDoor.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.hsDarkDoor != null) {
            this.hsDarkDoor.set_visible(this.state == 1 && !this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        var levelMap: LevelMap = this._level.map;
        var cellIdx: Int = this.cx + this.cy * levelMap.wid;
        var flag: Bool;
        if (cellIdx >= levelMap.fastSpots.length) {
            flag = false;
        } else {
            var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
            var spotK: Int = 24;
            flag = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
        }
        if (flag) {
            return;
        }
        super.minimapTracking();
    }

    public override function enter(h: en.Hero): Void {
        if (this.state == 1) {
            cine.LevelTransition.gotoSub(this.destMap, this.linkId);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
    }

    public function open(delayMs: Null<Float> = 2000.0): Void {
        this.lockFactor = 0.0;
        var tween = this.tw.createMs(this.fxLockFactor, this.lockFactor, TType.TLinear, delayMs);
        tween.onEnd = function(): Void { this.state = 1; };
        if (cast(delayMs, Float) > 0.0) {
            this._level.lAudio.playEventAt(hxd.Res.sfx.env.tumulus_statue_door_open, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.state == 1) {
            e.addActivate(Lang.t._("Entrer"), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var hsFront2: HSprite = this.hsFront;
        hsFront2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        hsFront2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var hsFront3: HSprite = this.hsFront;
        hsFront3.scaleX = this.dir;
        if (this.hsDoor != null) {
            var hsDoor: HSprite = this.hsDoor;
            hsDoor.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + 131.0;
            hsDoor.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 1.0;
            var animLength: Int = this.hsDoor.group.anim.length;
            var frame2: Int = Math.round(animLength * (1.0 - this.fxLockFactor));
            var prevAnimLength: Int = animLength - 1;
            var frame: Int;
            if (frame2 < 0) {
                frame = 0;
            } else {
                if (prevAnimLength < frame2) {
                    frame = prevAnimLength;
                } else {
                    frame = frame2;
                }
            }
            if (frame != this.hsDoor.frame) {
                this.hsDoor.setFrame(frame);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var h: en.Hero = this._level.game.hero;
        var flag: Bool;
        if (h != null && h.life > 0 && !h.destroyed && this.state == 0) {
            flag = this.sightCheck(h);
        } else {
            flag = false;
        }
        var inRange: Bool;
        if (flag) {
            var dist: Float;
            if (h == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (h == null) {
                    distSq = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (h.cx + h.xr);
                    var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            inRange = dist <= 4.5;
        } else {
            inRange = false;
        }
        if (inRange) {
            this.checkChallengeCondition();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.TumulusAntichamberZDoor.__eclids;
    }
}
