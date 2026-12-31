// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.Cooldown;
import Viewport;
import libs.Cooldown.CdInst;
import ui.LightTip;

class BridgeLever extends en.Interactive {
    public static var __eclids: Array<Int> = [53248, 47977, 38538];

    @:s public var bridge: en.inter.PurpleBridge;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
    }

    public override function postCreate(): Void {
        super.postCreate();
        this.getBridge();
    }

    public function getBridge(): Void {
        var pivot: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var libGroup: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        if (this.bridge != null) {
            return;
        }
        var bridges: Array<en.inter.PurpleBridge> = ([] : Array<en.inter.PurpleBridge>);
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4310) : Array<en.inter.PurpleBridge>)) {
            var n: Int;
            if (item._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap;
                if (item._level == null) {
                    levelMap = null;
                } else {
                    levelMap = item._level.map;
                }
                var cx2: Int = item.cx;
                var cy2: Int = item.cy;
                var cellToRoom: Int;
                if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                    cellToRoom = levelMap.cellToRoom[cx2 + cy2 * levelMap.wid];
                } else {
                    cellToRoom = -1;
                }
                n = cellToRoom;
            }
            var n2: Int;
            if ((this : BridgeLever)._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap;
                if ((this : BridgeLever)._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = (this : BridgeLever)._level.map;
                }
                var cx3: Int = (this : BridgeLever).cx;
                var cy3: Int = (this : BridgeLever).cy;
                var cellToRoom2: Int;
                if (cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei) {
                    cellToRoom2 = levelMap2.cellToRoom[cx3 + cy3 * levelMap2.wid];
                } else {
                    cellToRoom2 = -1;
                }
                n2 = cellToRoom2;
            }
            if (n == n2) {
                bridges.push(item);
            }
        }
        this.bridge = bridges[0];
        if (!this.bridge.isBridgeUp) {
            this.spr.set(null, "End");
            for (entitiesByCla in (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)) {
                var roomAt: Room;
                if (entitiesByCla._level == null) {
                    roomAt = null;
                } else {
                    var levelMap3: LevelMap;
                    if (entitiesByCla._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = entitiesByCla._level.map;
                    }
                    roomAt = levelMap3.getRoomAt(entitiesByCla.cx, entitiesByCla.cy);
                }
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap4: LevelMap;
                    if (this._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = this._level.map;
                    }
                    roomAt2 = levelMap4.getRoomAt(this.cx, this.cy);
                }
                if (roomAt == roomAt2) {
                    entitiesByCla.isActive = false;
                }
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Levier.atlas");
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "Start", 0.5, 0.5, dpRoomBack, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Levier0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setGlowColor(9459750, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.bridge.isBridgeUp) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "DLCP_BRIDGE_LEVER", null), null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return this.bridge.isBridgeUp;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var gc: GameCinematic = new GameCinematic();
        (this._level == null ? null : this._level.game.user).story.counters.set("activatedGardenBridge", 1);
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 - 30.0, this.dir, (null : (Void -> Void))), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("activationLevier", null, null); }, 0, null);
        gc.cm.__add(function() {}, 865, null);
        gc.cm.__add(function() { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/purpleDLC_leverBridge.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
        gc.cm.__add(function() {
        var play: AnimManager = this.spr.get_anim().play("Activation", null, null);
        play.play("End", 1, true);
        play.stopOnLastFrame();
    }, 0, null);
        gc.cm.__add(function() {}, 3000, null);
        gc.cm.__add(function() {
        var arg0Bridge: en.inter.PurpleBridge = this.bridge;
        var arg0Bridge2: en.inter.PurpleBridge = this.bridge;
        this._level.viewport.goTo((arg0Bridge.cx + arg0Bridge.xr) * 24.0 + this.bridge.dir * 6 * 24, (arg0Bridge2.cy + arg0Bridge2.yr) * 24.0 - arg0Bridge2.hei * 0.5 - 48.0, null);
    }, 0, null);
        gc.cm.__add(function() {
        var viewport: Viewport = this._level.viewport;
        viewport.tw.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 0.7, null, 500.0).update(viewport.updateSizes);
    }, 0, null);
        gc.cm.__add(function() {
        var viewport: Viewport = this._level.viewport;
        viewport.customSlowSpeed = -1.0;
        viewport.cd._setCd(159383552, 4.0 * viewport.cd.baseFps, false, null);
    }, 0, null);
        gc.cm.__add(() -> {
        var bridge: en.inter.PurpleBridge = this.bridge;
        var enumIndex: Int = Type.enumIndex(bridge.triggerability);
        switch (enumIndex) {
            case 0:
            case 1:
                bridge.triggerability = Triggerability.Never;
                var this2: BridgeLever = this;
                var by2: en.Hero = by;
                bridge.onDistantTrigger(this2, by2);
            case 2:
                var this3: BridgeLever = this;
                var by3: en.Hero = by;
                bridge.onDistantTrigger(this3, by3);
        }
        return;
    }, 0, null);
        gc.cm.__add(function() {}, 4000, null);
        gc.cm.__add(function() {
        var roomAt: Room;
        var levelMap: LevelMap;
        var roomAt2: Room;
        var levelMap2: LevelMap;
        for (this3 in (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)) {
            if (this3._level == null) {
                roomAt = null;
            } else {
                if (this3._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this3._level.map;
                }
                roomAt = levelMap.getRoomAt(this3.cx, this3.cy);
            }
            if (this._level == null) {
                roomAt2 = null;
            } else {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt == roomAt2) {
                this3.isActive = false;
            }
        }
    }, 0, null);
        gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
        gc.cm.__add(function() {
        var viewport: Viewport = this._level.viewport;
        viewport.tw.create_(function(): Dynamic { return viewport.zoom; }, function(obj: Dynamic): Void { viewport.set_zoom(cast(obj, Float)); }, null, 1.0, null, 500.0).update(viewport.updateSizes);
    }, 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return BridgeLever.__eclids;
    }
}
