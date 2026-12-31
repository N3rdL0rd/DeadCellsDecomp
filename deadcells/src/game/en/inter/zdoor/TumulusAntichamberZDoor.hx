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
        var openTw: Tween = this.tw.create_(function(): Dynamic { return this.fxLockFactor; }, function(v: Dynamic): Void { this.fxLockFactor = cast(v, Float); }, null, this.lockFactor, TType.TLinear, delayMs != null ? (cast(delayMs, Int) : Float) : null);
        if (cast(delayMs, Int) > 0) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/env/tumulus_statue_door_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "statuePorteContour", n);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.hsFront = hSprite;
        super.setGlowColor(this.getGlowColorAccordingCurrentRoom(), null, null, this.hsFront);
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = cast 1;
        var centerFactorY2: Null<Float> = cast 1;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "fxTumulusTresorDoor", n2);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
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
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        if (roomAt.rGroup != 88) {
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt2.rGroup != 90) {
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                }
                if (roomAt3.rTemplate != "TumulusSalleTresor") {
                    var roomAt4: Room;
                    if (this._level == null) {
                        roomAt4 = null;
                    } else {
                        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                        roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
                    }
                    if (roomAt4.rTemplate != "TumulusSalleTresorLoot") {
                        var roomAt5: Room;
                        if (this._level == null) {
                            roomAt5 = null;
                        } else {
                            var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                            roomAt5 = levelMap5.getRoomAt(this.cx, this.cy);
                        }
                        if (roomAt5.rTemplate != "TumulusPlantsBlood") {
                            var roomAt6: Room;
                            if (this._level == null) {
                                roomAt6 = null;
                            } else {
                                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                                roomAt6 = levelMap6.getRoomAt(this.cx, this.cy);
                            }
                            if (roomAt6.rTemplate != "FlyingSword") {
                                var roomAt7: Room;
                                if (this._level == null) {
                                    roomAt7 = null;
                                } else {
                                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                                    roomAt7 = levelMap7.getRoomAt(this.cx, this.cy);
                                }
                                if (roomAt7.rTemplate != "TU_SwordArena") {
                                    return 0;
                                }
                            }
                            return 9053710;
                        }
                    }
                }
            }
        }
        return 16529682;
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
        var map: LevelMap = this._level.map;
        var n: Int = this.cx + this.cy * map.wid;
        var flag: Bool;
        if (n >= map.fastSpots.length) {
            flag = false;
        } else {
            var fastSpot: SpotFlags = map.fastSpots[n];
            var spotK: Int = 24;
            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag = true; } else { flag = false; }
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
        var tween = this.tw.create_(
            function(): Dynamic { return this.fxLockFactor; },
            function(value: Dynamic): Void { this.fxLockFactor = cast(value, Float); },
            null, this.lockFactor, TType.TLinear, delayMs
        );
        tween.onEnd = function(): Void { this.state = 1; };
        if (cast(delayMs, Float) > 0.0) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/env/tumulus_statue_door_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.state == 1) {
            e.addActivate(GetText.inlineL113(Lang.t, "Entrer", null), null, null);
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
            var n: Int = Math.round(animLength * (1.0 - this.fxLockFactor));
            var n2: Int = animLength - 1;
            var frame: Int;
            if (n < 0) {
                frame = 0;
            } else {
                if (n2 < n) {
                    frame = n2;
                } else {
                    frame = n;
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
            var flag2:Bool = false;
            var n:Null<Int> = null;
            var roundtripReceiver:Entity = this;
            var hasColl: Bool;
            if (Std.is(h, en.inter.Door) || Std.is(h, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var hCx: Int;
                hCx = h.cx;
                var hCy: Int;
                hCy = h.cy;
                hasColl = levelMap.hasColl(hCx, hCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(h.cx - 1, h.cy, (null : Null<Int>)) || super.sightCheckCase(h.cx + 1, h.cy, (null : Null<Int>));
            } else {
                var n2: Int;
                n2 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n3: Int;
                n3 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n4: Int;
                n4 = Std.int((h.cx + h.xr) * 24.0 / 24.0);
                var n5: Int;
                n5 = Std.int(((h.cy + h.yr) * 24.0 - h.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var n9: Int;
                    n9 = n5;
                    var levelMap2: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(n2 >= 0 && n2 < levelMap2.wid && n3 >= 0 && n3 < levelMap2.hei) || levelMap2.hasColl(n2, n3) && levelMap2.collisions[n2 + n3 * levelMap2.wid] & 4 == 0) {
                        if (flag2) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n2 >= 0 && n2 < levelMap3.wid && n3 >= 0 && n3 < levelMap3.hei) {
                                if (levelMap3.collisions[n2 + n3 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n2, n3 + 1)) {
                                        var roundtripIndex = n3 - 1;
                                        flag3 = n2 >= 0 && n2 < levelMap3.wid && roundtripIndex >= 0 && roundtripIndex < levelMap3.hei && levelMap3.collisions[n2 + (roundtripIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap4: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var n10: Int;
                        n10 = cast(n, Int);
                        var n11: Int;
                        n11 = n2 + n3 * levelMap4.wid;
                        if (n11 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n11];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap5: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(n4 >= 0 && n4 < levelMap5.wid && n5 >= 0 && n5 < levelMap5.hei) || levelMap5.hasColl(n4, n5) && levelMap5.collisions[n4 + n5 * levelMap5.wid] & 4 == 0) {
                            if (flag2) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n4 >= 0 && n4 < levelMap6.wid && n5 >= 0 && n5 < levelMap6.hei) {
                                    if (levelMap6.collisions[n4 + n5 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n4, n5 + 1)) {
                                            var roundtripIndex = n5 - 1;
                                            flag6 = n4 >= 0 && n4 < levelMap6.wid && roundtripIndex >= 0 && roundtripIndex < levelMap6.hei && levelMap6.collisions[n4 + (roundtripIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag6 = true;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = false;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = true;
                        }
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap7: LevelMap = ((this : Entity)._level == null ? null : (this : Entity)._level.map);
                            var n12: Int;
                            n12 = cast(n, Int);
                            var n13: Int;
                            n13 = n4 + n5 * levelMap7.wid;
                            if (n13 >= levelMap7.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n13];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        flag = false;
                    } else {
                        var n14: Int;
                        n14 = n5 - n3;
                        var n15: Int;
                        n15 = n4 - n2;
                        var n16: Int;
                        n16 = (n14 < 0 ? -n14 : n14);
                        var n17: Int;
                        n17 = (n15 < 0 ? -n15 : n15);
                        var flag8: Bool;
                        flag8 = n16 > n17;
                        if (flag8) {
                            n6 = n3;
                            n7 = n2;
                            n8 = n5;
                            n9 = n4;
                        }
                        if (n8 < n6) {
                            var n18: Int;
                            n18 = n6;
                            n6 = n8;
                            n8 = n18;
                            var n19: Int;
                            n19 = n7;
                            n7 = n9;
                            n9 = n19;
                        }
                        var n20: Int;
                        n20 = n8 - n6;
                        var n21: Int;
                        n21 = n9 - n7;
                        var n22: Int;
                        var n23: Int = (n21 < 0 ? -n21 : n21);
                        n22 = Math.floor(n23);
                        var n24: Int;
                        n24 = Math.floor(n20 / 2.0);
                        var n25: Int;
                        n25 = n7;
                        var n26: Int;
                        n26 = (n7 < n9 ? 1 : -1);
                        var flag9: Bool;
                        flag9 = true;
                        if (flag8) {
                            for (i in n6...(n8 + 1)) {
                                var levelMap8: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap9: LevelMap;
                                var flag10: Bool;
                                if (!(n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n25 >= 0 && n25 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n25 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n25 + i * levelMap8.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = roundtripReceiver._level.map;
                                        }
                                        if (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n25 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n25, i + 1)) {
                                                    var roundtripIndex = i - 1;
                                                    flag10 = n25 >= 0 && n25 < levelMap9.wid && roundtripIndex >= 0 && roundtripIndex < levelMap9.hei && levelMap9.collisions[n25 + (roundtripIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag10 = true;
                                                }
                                            } else {
                                                flag10 = false;
                                            }
                                        } else {
                                            flag10 = false;
                                        }
                                    } else {
                                        flag10 = false;
                                    }
                                } else {
                                    flag10 = true;
                                }
                                var flag11: Bool;
                                if (!flag10) {
                                    var levelMap10: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n27: Int;
                                    n27 = cast(n, Int);
                                    var n28: Int;
                                    n28 = n25 + i * levelMap10.wid;
                                    if (n28 >= levelMap10.fastSpots.length) {
                                        flag11 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n28];
                                        if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag11 = true; } else { flag11 = false; }
                                    }
                                } else {
                                    flag11 = true;
                                }
                                if (!flag11) {
                                    flag9 = false;
                                    break;
                                }
                                var n29: Int;
                                n29 = n24 - n22;
                                n24 = n29;
                                if (n29 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        } else {
                            for (i2 in n6...(n8 + 1)) {
                                var levelMap11: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                var levelMap12: LevelMap;
                                var flag12: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n25 >= 0 && n25 < levelMap11.hei ? levelMap11.collisions[i2 + n25 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n25 * levelMap11.wid] & 4 == 0) {
                                    if (flag2) {
                                        if (roundtripReceiver._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = roundtripReceiver._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n25 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n25 + 1)) {
                                                    var roundtripIndex = n25 - 1;
                                                    flag12 = i2 >= 0 && i2 < levelMap12.wid && roundtripIndex >= 0 && roundtripIndex < levelMap12.hei && levelMap12.collisions[i2 + (roundtripIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag12 = true;
                                                }
                                            } else {
                                                flag12 = false;
                                            }
                                        } else {
                                            flag12 = false;
                                        }
                                    } else {
                                        flag12 = false;
                                    }
                                } else {
                                    flag12 = true;
                                }
                                var flag13: Bool;
                                if (!flag12) {
                                    var levelMap13: LevelMap = (roundtripReceiver._level == null ? null : roundtripReceiver._level.map);
                                    var n30: Int;
                                    n30 = cast(n, Int);
                                    var n31: Int;
                                    n31 = i2 + n25 * levelMap13.wid;
                                    if (n31 >= levelMap13.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n31];
                                        if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag9 = false;
                                    break;
                                }
                                var n32: Int;
                                n32 = n24 - n22;
                                n24 = n32;
                                if (n32 < 0) {
                                    n25 += n26;
                                    n24 += n20;
                                }
                            }
                        }
                        flag = flag9;
                    }
                } else {
                    var n33: Int;
                    n33 = n2;
                    var n34: Int;
                    n34 = n3;
                    var n35: Int;
                    n35 = n4;
                    var n36: Int;
                    n36 = n5;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n2, n3) && isPositionEmptyWithoutOneWay(n4, n5))) {
                        flag = false;
                    } else {
                        var n37: Int;
                        n37 = n5 - n3;
                        var n38: Int;
                        n38 = n4 - n2;
                        var n39: Int;
                        n39 = (n37 < 0 ? -n37 : n37);
                        var n40: Int;
                        n40 = (n38 < 0 ? -n38 : n38);
                        var flag14: Bool;
                        flag14 = n39 > n40;
                        if (flag14) {
                            n33 = n3;
                            n34 = n2;
                            n35 = n5;
                            n36 = n4;
                        }
                        if (n35 < n33) {
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                            var n42: Int;
                            n42 = n34;
                            n34 = n36;
                            n36 = n42;
                        }
                        var n43: Int;
                        n43 = n35 - n33;
                        var n44: Int;
                        n44 = n36 - n34;
                        var n45: Int;
                        var n46: Int = (n44 < 0 ? -n44 : n44);
                        n45 = Math.floor(n46);
                        var n47: Int;
                        n47 = Math.floor(n43 / 2.0);
                        var n48: Int;
                        n48 = n34;
                        var n49: Int;
                        n49 = (n34 < n36 ? 1 : -1);
                        var flag15: Bool;
                        flag15 = true;
                        if (flag14) {
                            for (i3 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                                    flag15 = false;
                                    break;
                                }
                                var n50: Int;
                                n50 = n47 - n45;
                                n47 = n50;
                                if (n50 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        } else {
                            for (i4 in n33...(n35 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                                    flag15 = false;
                                    break;
                                }
                                var n51: Int;
                                n51 = n47 - n45;
                                n47 = n51;
                                if (n51 < 0) {
                                    n48 += n49;
                                    n47 += n43;
                                }
                            }
                        }
                        flag = flag15;
                    }
                }
            }
        } else {
            flag = false;
        }
        var flag16: Bool;
        if (flag) {
            var value: Float;
            if (h == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (h == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (h.cx + h.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (h.cy + h.yr - roundtripScale * h.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag16 = value <= 4.5;
        } else {
            flag16 = false;
        }
        if (flag16) {
            this.checkChallengeCondition();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.TumulusAntichamberZDoor.__eclids;
    }
}
