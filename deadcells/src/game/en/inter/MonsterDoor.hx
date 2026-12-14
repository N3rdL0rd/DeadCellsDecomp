// This file has been completely decompiled.
package en.inter;

import cine.MonsterDoor as Pkg_cine_MonsterDoor;
import level.LevelMap;
import level.Room;
import ui.Confirmation;
import libs.heaps.Emitter;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
import steam.Api;
import tool.Cooldown.__ClosureCtx_10273;
import tool.Cooldown.__ClosureCtx_5315;
class MonsterDoor extends en.inter.ZDoor {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.MonsterDoor);
    public static var __eclids: Array<Int> = [32100, 3929, 47977, 38538];

    public var doorBack: HSprite;
    public var circle: HSprite;
    public var shadow: HSprite;
    public var shakePow: Float;
    public var isBroken: Bool;
    public var isExit: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isExit: Bool) {
        var var15: User;
        var var17: Null<Int>;
        var var34: User;
        var var42: Null<Int>;
        var var46: Bool;
        super(lvl, x, y, destMap, linkId);
        this.hei = 168.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
        this.visited = true;
        this.isExit = isExit;
        if (this._level == null) {
            var15 = null;
        } else {
            var15 = this._level.game.user;
        }
        var story2: tool.StoryManager = var15.story;
        if (story2.counters.exists("kingKilled")) {
            var17 = story2.counters.get("kingKilled");
        } else {
            var17 = 0;
        }
        if (var17 != 1) {
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.game.user;
            }
            var story3: tool.StoryManager = var34.story;
            if (story3.counters.exists("kickedBackByBerserk")) {
                var42 = story3.counters.get("kickedBackByBerserk");
            } else {
                var42 = 0;
            }
            var46 = var42 == 1;
        } else {
            var46 = true;
        }
        this.isBroken = var46;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        var var67: Room;
        var var68: LevelMap;
        var var263: Room;
        var var265: LevelMap;
        var var277: Room;
        var var279: LevelMap;
        var var290: Room;
        var var292: LevelMap;
        var var305: Room;
        var var307: LevelMap;
        var var318: Room;
        var var320: LevelMap;
        var fx2: Fx;
        var var342: Null<Float>;
        var var72: Null<Float>;
        var e: Emitter;
        var fx3: Fx;
        var var74: Null<Float>;
        var var82: Null<Float>;
        var e1: Emitter;
        var fx4: Fx;
        var var390: Null<Float>;
        var var397: Null<Float>;
        var fx5: Fx;
        var var418: Null<Float>;
        var var425: Null<Float>;
        var e11: Emitter;
        super.initGfx();
        this.defLight.killed = true;
        var var5: Null<Int> = 0;
        var var7: Null<Float> = 0.5;
        var var8: Null<Float> = cast 1;
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "monsterDoorBack", var5, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var7, Float);
        pivot2.centerFactorY = cast(var8, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.doorBack = hSprite;
        this.doorBack.blendMode = h2d.BlendMode.None;
        (cast this.doorBack.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.doorBack, "MainBackWalls");
        this._level.scroller.addChildAt(this.doorBack, Const.DP_ROOM_WALLS);
        var tileName: String = (this.isExit ? "monsterDoorOpenedB" : (this.isBroken ? "monsterDoorOpenedA" : "monsterDoorFront"));
        super.initSprite(this._level.slib, tileName, 0.5, cast 1, Const.DP_ROOM_BACK, true, 1.0, this._level.norm);
        this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        var var118: Null<Int> = 0;
        var var120: Null<Float> = 0.5;
        var var122: Null<Float> = 0.1;
        if (var122 == null) {
            var122 = 0.0;
        }
        if (var120 == null) {
            var120 = 0.0;
        }
        if (var118 == null) {
            var118 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "monsterDoorCircleShadow", var118, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var120, Float);
        pivot3.centerFactorY = cast(var122, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.shadow = hSprite2;
        this._level.scroller.addChildAt(this.shadow, Const.DP_ROOM_WALLS);
        this.shadow.alpha = 0.4;
        var var144: Null<Int> = 0;
        var var146: Null<Float> = 0.5;
        var var40: Null<Float> = 0.1;
        if (var40 == null) {
            var40 = 0.0;
        }
        if (var146 == null) {
            var146 = 0.0;
        }
        if (var144 == null) {
            var144 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "monsterDoorCircle", var144, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var146, Float);
        pivot4.centerFactorY = cast(var40, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.circle = hSprite3;
        this._level.scroller.addChildAt(this.circle, Const.DP_ROOM_WALLS);
        this.circle.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.circle, "MainBackProps");
        this.shakePow = 0.0;
        var doorBack2: HSprite = this.doorBack;
        doorBack2.posChanged = true;
        doorBack2.x = this.spr.x;
        doorBack2.posChanged = true;
        doorBack2.y = this.spr.y;
        this.updateDoorSkin();
        if (this.isBroken) {
            var loreAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
            var var181: Null<Int> = 0;
            var var183: Null<Float> = 0.0;
            var var49: Null<Float> = 0.0;
            if (var49 == null) {
                var49 = 0.0;
            }
            if (var183 == null) {
                var183 = 0.0;
            }
            if (var181 == null) {
                var181 = 0;
            }
            var w1: HSprite = new HSprite(loreAtlas, "woodJunk1", var181, null);
            if (null != null) {
                null.addChild(w1);
            }
            var w1Pivot: SpritePivot = w1.pivot;
            w1Pivot.centerFactorX = cast(var183, Float);
            w1Pivot.centerFactorY = cast(var49, Float);
            w1Pivot.usingFactor = true;
            w1Pivot.isUndefined = false;
            if (null != null) {
                w1.smooth = null;
            }
            var var196: Null<Int> = 0;
            var var198: Null<Float> = 0.0;
            var var55: Null<Float> = 0.0;
            if (var55 == null) {
                var55 = 0.0;
            }
            if (var198 == null) {
                var198 = 0.0;
            }
            if (var196 == null) {
                var196 = 0;
            }
            var w2: HSprite = new HSprite(loreAtlas, "woodJunk2", var196, null);
            if (null != null) {
                null.addChild(w2);
            }
            var w2Pivot: SpritePivot = w2.pivot;
            w2Pivot.centerFactorX = cast(var198, Float);
            w2Pivot.centerFactorY = cast(var55, Float);
            w2Pivot.usingFactor = true;
            w2Pivot.isUndefined = false;
            if (null != null) {
                w2.smooth = null;
            }
            var var211: Null<Int> = 0;
            var var213: Null<Float> = 0.0;
            var var61: Null<Float> = 0.0;
            if (var61 == null) {
                var61 = 0.0;
            }
            if (var213 == null) {
                var213 = 0.0;
            }
            if (var211 == null) {
                var211 = 0;
            }
            var w3: HSprite = new HSprite(loreAtlas, "woodJunk3", var211, null);
            if (null != null) {
                null.addChild(w3);
            }
            var w3Pivot: SpritePivot = w3.pivot;
            w3Pivot.centerFactorX = cast(var213, Float);
            w3Pivot.centerFactorY = cast(var61, Float);
            w3Pivot.usingFactor = true;
            w3Pivot.isUndefined = false;
            if (null != null) {
                w3.smooth = null;
            }
            this._level.scroller.addChildAt(w1, Const.DP_FOREGROUND);
            this._level.scroller.addChildAt(w2, Const.DP_FOREGROUND);
            this._level.scroller.addChildAt(w3, Const.DP_FOREGROUND);
            this._level.lDisp.applyLayerConf(w1, "MainFrontWalls");
            this._level.lDisp.applyLayerConf(w2, "MainFrontWalls");
            this._level.lDisp.applyLayerConf(w3, "MainFrontWalls");
            if (this._level == null) {
                var67 = null;
            } else {
                if (this._level == null) {
                    var68 = null;
                } else {
                    var68 = this._level.map;
                }
                var67 = var68.getRoomAt(this.cx, this.cy);
            }
            var var261: Float = (var67.x + 13) * 24;
            if (this._level == null) {
                var263 = null;
            } else {
                if (this._level == null) {
                    var265 = null;
                } else {
                    var265 = this._level.map;
                }
                var263 = var265.getRoomAt(this.cx, this.cy);
            }
            w1.posChanged = true;
            w1.x = var261;
            w1.posChanged = true;
            var var275: Int = (var263.y + 13) * 24;
            w1.y = var275;
            if (this._level == null) {
                var277 = null;
            } else {
                if (this._level == null) {
                    var279 = null;
                } else {
                    var279 = this._level.map;
                }
                var277 = var279.getRoomAt(this.cx, this.cy);
            }
            var var288: Float = (var277.x + 1) * 24;
            if (this._level == null) {
                var290 = null;
            } else {
                if (this._level == null) {
                    var292 = null;
                } else {
                    var292 = this._level.map;
                }
                var290 = var292.getRoomAt(this.cx, this.cy);
            }
            w2.posChanged = true;
            w2.x = var288;
            w2.posChanged = true;
            var var302: Int = (var290.y + 14) * 24;
            w2.y = var302;
            if (this._level == null) {
                var305 = null;
            } else {
                if (this._level == null) {
                    var307 = null;
                } else {
                    var307 = this._level.map;
                }
                var305 = var307.getRoomAt(this.cx, this.cy);
            }
            var var316: Float = (var305.x + 5) * 24;
            if (this._level == null) {
                var318 = null;
            } else {
                if (this._level == null) {
                    var320 = null;
                } else {
                    var320 = this._level.map;
                }
                var318 = var320.getRoomAt(this.cx, this.cy);
            }
            w3.posChanged = true;
            w3.x = var316;
            w3.posChanged = true;
            var var330: Int = (var318.y + 14) * 24;
            w3.y = var330;
            if (this.isExit) {
                fx2 = this._level.fx;
                var342 = (this.cx + this.xr) * 24.0 - 48.0;
                var72 = (this.cy + this.yr) * 24.0;
                e = new Emitter("monsterDoorSmoke0", 60);
                if (var342 != null) {
                    e.x = cast(var342, Float);
                }
                if (var72 != null) {
                    e.y = cast(var72, Float);
                }
                e.tickS = 0.12;
                e.padding = 100;
                fx2.emitters.push(e);
                e.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx2.viewport;
        var x2: Float = e.x;
        var y2: Float = e.y;
        var padding2: Int = e.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e.onUpdate = () -> this._level.fx.dustSmoke(e.x + Math.random() * 40.0 * (Std.random(2) * 2 - 1), e.y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1);
                fx3 = this._level.fx;
                var74 = (this.cx + this.xr) * 24.0 - 48.0;
                var82 = (this.cy + this.yr) * 24.0;
                e1 = new Emitter("monsterDoorFire0", 60);
                if (var74 != null) {
                    e1.x = cast(var74, Float);
                }
                if (var82 != null) {
                    e1.y = cast(var82, Float);
                }
                e1.tickS = 0.06;
                e1.padding = 100;
                fx3.emitters.push(e1);
                e1.activeCond = (__anon_24232).bind(__ClosureCtx_5315.Ctx(fx3, e1));
                e1.onUpdate = (__anon_24233).bind(__ClosureCtx_10273.Ctx(this, e1));
            } else {
                fx4 = this._level.fx;
                var390 = (this.cx + this.xr) * 24.0;
                var397 = (this.cy + this.yr) * 24.0;
                e1 = new Emitter("monsterDoorSmoke0", 60);
                if (var390 != null) {
                    e1.x = cast(var390, Float);
                }
                if (var397 != null) {
                    e1.y = cast(var397, Float);
                }
                e1.tickS = 0.12;
                e1.padding = 100;
                fx4.emitters.push(e1);
                e1.activeCond = (__anon_24234).bind(__ClosureCtx_5315.Ctx(fx4, e1));
                e1.onUpdate = (__anon_24235).bind(__ClosureCtx_10273.Ctx(this, e1));
                fx5 = this._level.fx;
                var418 = (this.cx + this.xr) * 24.0;
                var425 = (this.cy + this.yr) * 24.0;
                e11 = new Emitter("monsterDoorFire0", 60);
                if (var418 != null) {
                    e11.x = cast(var418, Float);
                }
                if (var425 != null) {
                    e11.y = cast(var425, Float);
                }
                e11.tickS = 0.06;
                e11.padding = 100;
                fx5.emitters.push(e11);
                e11.activeCond = () -> {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = fx5.viewport;
        var x2: Float = e11.x;
        var y2: Float = e11.y;
        var padding2: Int = e11.padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = e11.wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = e11.hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    };
                e11.onUpdate = () -> {
        this._level.fx.aoeFire(e11.x - 144.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1), e11.y, false);
        this._level.fx.aoeFire(e11.x + 120.0 + Math.random() * 50.0 * (Std.random(2) * 2 - 1), e11.y, false);
        return;
    };
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.doorBack != null) {
            this.doorBack.set_visible(!this.isOutOfGame && this.visible && !this.isBroken);
        }
        if (this.circle != null) {
            this.circle.set_visible(!this.isOutOfGame && this.visible && !this.isBroken);
        }
        if (this.shadow != null) {
            this.shadow.set_visible(!this.isOutOfGame && this.visible && !this.isBroken);
        }
    }

    public function updateDoorSkin(): Void {
        this.doorBack.set_visible(!this.isBroken);
        this.circle.set_visible(!this.isBroken);
        this.shadow.set_visible(!this.isBroken);
    }

    public function shake(pow_: Float, t: Float, push: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.shakePow = pow_;
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var20);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (push) {
            var cd3: tool.Cooldown = this.cd;
            var var41: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(920649728);
            if (get3 == null || var41 >= get3.frames || !false) {
                if (var41 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var41;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(920649728, var41);
                        cd3.fastCheck.set(920649728, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var13: Int;
        var var14: Int;
        var var24: Bool;
        var get2: String;
        var get3: String;
        var var27: pr.Game;
        if (by.inDanger()) {
            by.popError(GetText.inlineL113(Lang.t, "Eliminez d'abord les ennemis proches !", null), null);
            return;
        }
        by.cancelMainSkills(null);
        by.cancelVelocities();
        if (this.isBroken) {
            var var11: tool.DLCId = tool.DLCId.RiseOfTheGiant;
            tool.DLC.installMaskCacheDirty = true;
            var var43: Bool = tool.DLC.installMaskCacheDirty;
            if (var43) {
                var13 = 0;
                var14 = 1;
                for (var21 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var21))) {
                        var13 = var13 | var14;
                    }
                    var14 = var14 << 1;
                }
                tool.DLC.installMask = var13;
                var43 = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (var11) {
                case RiseOfTheGiant:
                    var43 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    var43 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    var43 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    var43 = tool.DLC.installMask & 8 != 0;
                case Purple:
                    var43 = tool.DLC.installMask & 16 != 0;
            }
            if (var43) {
                var24 = true;
            } else {
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(var11) });
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var27 = pr.Game.ME;
                if (var27 != null && tool.DLC.canShowStore()) {
                    var27.modalPause();
                    new Confirmation(null, get2, () -> {
        var27.resume();
        tool.DLC.showStore(var11);
        return;
    }, () -> var27.resume(), get3, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(get2, null);
                }
                var24 = false;
            }
            if (!var24) {
                return;
            }
            super.enter(by);
        } else {
            new Pkg_cine_MonsterDoor(by, this);
        }
    }

    public override function onFocus(): Void {
        var var11: String;
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        if (this.isBroken) {
            var11 = GetText.inlineL113(Lang.t, "Entrer", null);
        } else {
            var11 = GetText.inlineL113(Lang.t, "Ouvrir", null);
        }
        e.addActivate(var11, null, null);
    }

    public override function postUpdate(): Void {
        var doorBack2: HSprite;
        var var43: Float;
        var circle3: HSprite;
        var circle4: HSprite;
        var circle5: HSprite;
        var var69: Float;
        var shadow3: HSprite;
        var doorBack3: HSprite;
        var var85: Float;
        var circle6: HSprite;
        var circle7: HSprite;
        var circle8: HSprite;
        var var112: Float;
        var shadow4: HSprite;
        super.postUpdate();
        var circle2: HSprite = this.circle;
        circle2.posChanged = true;
        circle2.x = this.doorBack.x - 2.0;
        circle2.posChanged = true;
        circle2.y = this.doorBack.y - 72.0;
        var shadow2: HSprite = this.shadow;
        shadow2.posChanged = true;
        shadow2.x = this.circle.x + 3.0;
        shadow2.posChanged = true;
        shadow2.y = this.circle.y;
        if (this.cd.fastCheck.exists(413138944)) {
            var r: Float = this.cd._getRatio(413138944) * this.shakePow;
            if (this.cd.fastCheck.exists(920649728)) {
                doorBack2 = this.doorBack;
                var43 = 1.0 - (0.02 + Math.random() * 0.039999999999999994) * r;
                doorBack2.posChanged = true;
                doorBack2.scaleX = var43;
                doorBack2.posChanged = true;
                doorBack2.scaleY = var43;
                circle3 = this.circle;
                circle3.posChanged = true;
                circle3.x += r;
                circle4 = this.circle;
                circle4.posChanged = true;
                circle4.rotation = r * 0.12;
                circle5 = this.circle;
                var69 = circle5.y + (1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1) * r;
                circle5.posChanged = true;
                circle5.y = var69;
                shadow3 = this.shadow;
                shadow3.posChanged = true;
                shadow3.y += 3.0 * r;
            } else {
                doorBack3 = this.doorBack;
                var85 = 1.0 + (0.02 + Math.random() * 0.039999999999999994) * r;
                doorBack3.posChanged = true;
                doorBack3.scaleX = var85;
                doorBack3.posChanged = true;
                doorBack3.scaleY = var85;
                circle6 = this.circle;
                circle6.posChanged = true;
                circle6.x -= r;
                circle7 = this.circle;
                circle7.posChanged = true;
                circle7.rotation = r * 0.12;
                circle8 = this.circle;
                var112 = circle8.y + (0.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1) * r;
                circle8.posChanged = true;
                circle8.y = var112;
                shadow4 = this.shadow;
                shadow4.posChanged = true;
                shadow4.y += r;
            }
        }
        this.arrow.set_visible(false);
    }

    public override function getCLID(): Int {
        return en.inter.MonsterDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isBroken ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.isExit ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isBroken");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isExit");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.MonsterDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isBroken = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.isExit = input3.get(inPos3) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.MonsterDoor.__eclids;
    }

    public static function __anon_24232(arg0: __ClosureCtx_5315): Bool {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = (switch (arg0) { case __ClosureCtx_5315.Ctx(__param, _): __param; }).viewport;
        var x2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).x;
        var y2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).y;
        var padding2: Int = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    }

    public static function __anon_24233(arg0: __ClosureCtx_10273): Void {
        (switch (arg0) { case __ClosureCtx_10273.Ctx(__param, _): __param; })._level.fx.aoeFire((switch (arg0) { case __ClosureCtx_10273.Ctx(_, __param): __param; }).x + Math.random() * 50.0 * (Std.random(2) * 2 - 1), (switch (arg0) { case __ClosureCtx_10273.Ctx(_, __param): __param; }).y, false);
    }

    public static function __anon_24234(arg0: __ClosureCtx_5315): Bool {
        var var44: Float;
        var hei2: Float;
        var viewport2: Viewport = (switch (arg0) { case __ClosureCtx_5315.Ctx(__param, _): __param; }).viewport;
        var x2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).x;
        var y2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).y;
        var padding2: Int = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    hei2 = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).hei;
                    if (y2 + hei2 >= var44) {
                        return true;
                    }
                }
                return false;
            }
        }
        return false;
    }

    public static function __anon_24235(arg0: __ClosureCtx_10273): Void {
        (switch (arg0) { case __ClosureCtx_10273.Ctx(__param, _): __param; })._level.fx.dustSmoke((switch (arg0) { case __ClosureCtx_10273.Ctx(_, __param): __param; }).x - 144.0 + Math.random() * 40.0 * (Std.random(2) * 2 - 1), (switch (arg0) { case __ClosureCtx_10273.Ctx(_, __param): __param; }).y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1);
        (switch (arg0) { case __ClosureCtx_10273.Ctx(__param, _): __param; })._level.fx.dustSmoke((switch (arg0) { case __ClosureCtx_10273.Ctx(_, __param): __param; }).x + 120.0 + Math.random() * 40.0 * (Std.random(2) * 2 - 1), (switch (arg0) { case __ClosureCtx_10273.Ctx(_, __param): __param; }).y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1);
    }
}
