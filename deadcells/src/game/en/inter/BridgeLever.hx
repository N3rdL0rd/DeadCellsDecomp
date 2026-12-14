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
    public static var __clid: Int = hxbit.Serializer.registerClass(BridgeLever);

    public var bridge: en.inter.PurpleBridge;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
    }

    public override function postCreate(): Void {
        super.postCreate();
        this.getBridge();
    }

    public function getBridge(): Void {
        var var54: Int;
        var var15: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var63: Int;
        var var68: Int;
        var var70: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var82: Int;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var32: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var118: LibGroup;
        var var37: FrameData;
        var var45: Room;
        var var169: LevelMap;
        var var46: Room;
        var var175: LevelMap;
        if (this.bridge != null) {
            return;
        }
        var bridges: Array<en.inter.PurpleBridge> = ([] : Array<en.inter.PurpleBridge>);
        for (var49 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4310) : Array<en.inter.PurpleBridge>)) {
            if (var49._level == null) {
                var54 = -1;
            } else {
                if (var49._level == null) {
                    var15 = null;
                } else {
                    var15 = var49._level.map;
                }
                cx2 = var49.cx;
                cy2 = var49.cy;
                if (cx2 >= 0 && cx2 < var15.wid && cy2 >= 0 && cy2 < var15.hei) {
                    var63 = var15.cellToRoom[cx2 + cy2 * var15.wid];
                } else {
                    var63 = -1;
                }
                var54 = var63;
            }
            if (this._level == null) {
                var68 = -1;
            } else {
                if (this._level == null) {
                    var70 = null;
                } else {
                    var70 = this._level.map;
                }
                cx3 = this.cx;
                cy3 = this.cy;
                if (cx3 >= 0 && cx3 < var70.wid && cy3 >= 0 && cy3 < var70.hei) {
                    var82 = var70.cellToRoom[cx3 + cy3 * var70.wid];
                } else {
                    var82 = -1;
                }
                var68 = var82;
            }
            if (var54 == var68) {
                bridges.push(var49);
            }
        }
        this.bridge = bridges[0];
        if (!this.bridge.isBridgeUp) {
            var spr2: HSprite = this.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (spr2.groupName != "End") {
                spr2.groupName = "End";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var32 = lib3.currentGroup;
                } else {
                    var32 = lib3.groups.get(groupName2);
                }
                spr2.group = var32;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var118 = lib2.currentGroup;
                } else {
                    var118 = lib2.groups.get(groupName3);
                }
                if (var118 == null) {
                    var37 = null;
                } else {
                    var37 = var118.frames[0];
                }
                spr2.frameData = var37;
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
            for (var44 in (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)) {
                if (var44._level == null) {
                    var45 = null;
                } else {
                    if (var44._level == null) {
                        var169 = null;
                    } else {
                        var169 = var44._level.map;
                    }
                    var45 = var169.getRoomAt(var44.cx, var44.cy);
                }
                if (this._level == null) {
                    var46 = null;
                } else {
                    if (this._level == null) {
                        var175 = null;
                    } else {
                        var175 = this._level.map;
                    }
                    var46 = var175.getRoomAt(this.cx, this.cy);
                }
                if (var45 == var46) {
                    var44.isActive = false;
                }
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Levier.atlas");
        var var6: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "Start", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Levier0_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var var7: User;
        var gc: GameCinematic = new GameCinematic();
        if (this._level == null) {
            var7 = null;
        } else {
            var7 = this._level.game.user;
        }
        var7.story.counters.set("activatedGardenBridge", 1);
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + this.xr) * 24.0 - 30.0, this.dir, 2.0, null), 0, null);
        gc.cm.__add(__anon_23383, 0, "");
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(() -> by.spr.get_anim().play("activationLevier", null, null), 0, null);
        gc.cm.__add(__anon_23386, 865, null);
        gc.cm.__add(() -> this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_leverBridge.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
        gc.cm.__add(function() {
        var play2: AnimManager = this.spr.get_anim().play("Activation", null, null);
        play2.play("End", 1, true);
        play2.stopOnLastFrame();
    }, 0, null);
        gc.cm.__add(__anon_23389, 3000, null);
        gc.cm.__add(function() {
        var arg0Bridge: en.inter.PurpleBridge = this.bridge;
        var arg0Bridge2: en.inter.PurpleBridge = this.bridge;
        this._level.viewport.goTo((arg0Bridge.cx + arg0Bridge.xr) * 24.0 + this.bridge.dir * 6 * 24, (arg0Bridge2.cy + arg0Bridge2.yr) * 24.0 - arg0Bridge2.hei * 0.5 - 48.0, null);
    }, 0, null);
        gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_23393).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 0.7, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        gc.cm.__add(function() {
        var var43: CdInst;
        var viewport2: Viewport = this._level.viewport;
        viewport2.customSlowSpeed = -1.0;
        var cd2: Cooldown = viewport2.cd;
        var var27: Float = Math.ffloor(4.0 * viewport2.cd.baseFps * 1000.0) / 1000.0;
        var var10: CdInst = cd2._getCdObject(159383552);
        if (var10 == null || var27 >= var10.frames || !false) {
            if (var27 <= 0.0) {
                if (var10 != null) {
                    cd2.cdList.remove(var10);
                    var10.frames = 0.0;
                    var10.cb = null;
                    cd2.fastCheck.remove(var10.k);
                }
            } else {
                cd2.fastCheck.set(159383552, true);
                if (var10 != null) {
                    var10.frames = var27;
                } else {
                    cd2.cdList.push(new CdInst(159383552, var27));
                }
            }
            if (null != null) {
                if (var27 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var43 = cd2._getCdObject(159383552);
                    if (var43 == null) {
                        throw 'cannot bind onComplete(${159383552}): cooldown ${159383552} isn\'t running';
                    }
                    var43.cb = null;
                }
            }
        }
    }, 0, null);
        gc.cm.__add(() -> {
        var bridge2: en.inter.PurpleBridge = this.bridge;
        var var4: Int = Type.enumIndex(bridge2.triggerability);
        switch (var4) {
            case 0:
            case 1:
                bridge2.triggerability = Triggerability.Never;
                var var8: BridgeLever = this;
                var var6: en.Hero = by;
                bridge2.onDistantTrigger(var8, var6);
            case 2:
                var var9: BridgeLever = this;
                var var10: en.Hero = by;
                bridge2.onDistantTrigger(var9, var10);
        }
        return;
    }, 0, null);
        gc.cm.__add(__anon_23396, 4000, null);
        gc.cm.__add(function() {
        var var11: Room;
        var var12: LevelMap;
        var var13: Room;
        var var24: LevelMap;
        for (var9 in (cast this._level.entitiesByClass.get(8781) : Array<en.FocusEntity>)) {
            if (var9._level == null) {
                var11 = null;
            } else {
                if (var9._level == null) {
                    var12 = null;
                } else {
                    var12 = var9._level.map;
                }
                var11 = var12.getRoomAt(var9.cx, var9.cy);
            }
            if (this._level == null) {
                var13 = null;
            } else {
                if (this._level == null) {
                    var24 = null;
                } else {
                    var24 = this._level.map;
                }
                var13 = var24.getRoomAt(this.cx, this.cy);
            }
            if (var11 == var13) {
                var9.isActive = false;
            }
        }
    }, 0, null);
        gc.cm.__add(() -> this._level.viewport.track(this._level.game.hero, null), 0, null);
        gc.cm.__add(function() {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var viewport2: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport2.tw;
        var var6: (Void -> Dynamic) = () -> viewport2.zoom;
        if (var6 == null) {
            var7 = null;
        } else {
            var7 = () -> cast(var6(), Float);
        }
        var var8: ((Dynamic) -> Void) = (__anon_23401).bind(viewport2, _);
        var9 = var8;
        tw2.create_(var7, var9, null, 1.0, null, 500.0).update(viewport2.updateSizes);
    }, 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return BridgeLever.__eclids;
    }

    public override function getCLID(): Int {
        return BridgeLever.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.bridge);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bridge");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.PurpleBridge"));
        schema.isFinal = hxbit.Serializer.isClassFinal(BridgeLever.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.bridge = (cast __ctx.getRef(en.inter.PurpleBridge, en.inter.PurpleBridge.__clid) : en.inter.PurpleBridge);
    }

    public static function __anon_23383(): Void {
    }

    public static function __anon_23386(): Void {
    }

    public static function __anon_23389(): Void {
    }

    public static function __anon_23393(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }

    public static function __anon_23396(): Void {
    }

    public static function __anon_23401(arg0: Viewport, var1: Dynamic): Void {
        arg0.set_zoom(cast(var1, Float));
    }
}
