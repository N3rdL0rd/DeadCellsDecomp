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
        super(lvl, x, y, destMap, linkId);
        this.hei = 168.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
        this.visited = true;
        this.isExit = isExit;
        var var15: User = (this._level == null ? null : this._level.game.user);
        var story2: tool.StoryManager = var15.story;
        var var17: Null<Int> = (story2.counters.exists("kingKilled") ? story2.counters.get("kingKilled") : 0);
        var var46: Bool;
        if (var17 != 1) {
            var var34: User = (this._level == null ? null : this._level.game.user);
            var story3: tool.StoryManager = var34.story;
            var var42: Null<Int> = (story3.counters.exists("kickedBackByBerserk") ? story3.counters.get("kickedBackByBerserk") : 0);
            var46 = var42 == 1;
        } else {
            var46 = true;
        }
        this.isBroken = var46;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.defLight.killed = true;
        var var5: Null<Int> = 0;
        var var7: Null<Float> = 0.5;
        var var8: Null<Float> = cast 1;
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        if (var8 == null) {
            var8 = 0.0;
        }
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var5 == null) {
            var5 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "monsterDoorBack", var5);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var7, Float);
        pivot2.centerFactorY = cast(var8, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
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
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        if (var122 == null) {
            var122 = 0.0;
        }
        if (var120 == null) {
            var120 = 0.0;
        }
        if (var118 == null) {
            var118 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "monsterDoorCircleShadow", var118);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var120, Float);
        pivot3.centerFactorY = cast(var122, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.shadow = hSprite2;
        this._level.scroller.addChildAt(this.shadow, Const.DP_ROOM_WALLS);
        this.shadow.alpha = 0.4;
        var var144: Null<Int> = 0;
        var var146: Null<Float> = 0.5;
        var var40: Null<Float> = 0.1;
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object<Dynamic>> = null;
        if (var40 == null) {
            var40 = 0.0;
        }
        if (var146 == null) {
            var146 = 0.0;
        }
        if (var144 == null) {
            var144 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "monsterDoorCircle", var144);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var146, Float);
        pivot4.centerFactorY = cast(var40, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (__dcNs != null) {
            hSprite3.smooth = __dcNs;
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
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object<Dynamic>> = null;
            if (var49 == null) {
                var49 = 0.0;
            }
            if (var183 == null) {
                var183 = 0.0;
            }
            if (var181 == null) {
                var181 = 0;
            }
            var w1: HSprite = new HSprite(loreAtlas, "woodJunk1", var181);
            if (__dcNp != null) {
                __dcNp.addChild(w1);
            }
            var w1Pivot: SpritePivot = w1.pivot;
            w1Pivot.centerFactorX = cast(var183, Float);
            w1Pivot.centerFactorY = cast(var49, Float);
            w1Pivot.usingFactor = true;
            w1Pivot.isUndefined = false;
            if (__dcNs != null) {
                w1.smooth = __dcNs;
            }
            var var196: Null<Int> = 0;
            var var198: Null<Float> = 0.0;
            var var55: Null<Float> = 0.0;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object<Dynamic>> = null;
            if (var55 == null) {
                var55 = 0.0;
            }
            if (var198 == null) {
                var198 = 0.0;
            }
            if (var196 == null) {
                var196 = 0;
            }
            var w2: HSprite = new HSprite(loreAtlas, "woodJunk2", var196);
            if (__dcNp != null) {
                __dcNp.addChild(w2);
            }
            var w2Pivot: SpritePivot = w2.pivot;
            w2Pivot.centerFactorX = cast(var198, Float);
            w2Pivot.centerFactorY = cast(var55, Float);
            w2Pivot.usingFactor = true;
            w2Pivot.isUndefined = false;
            if (__dcNs != null) {
                w2.smooth = __dcNs;
            }
            var var211: Null<Int> = 0;
            var var213: Null<Float> = 0.0;
            var var61: Null<Float> = 0.0;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object<Dynamic>> = null;
            if (var61 == null) {
                var61 = 0.0;
            }
            if (var213 == null) {
                var213 = 0.0;
            }
            if (var211 == null) {
                var211 = 0;
            }
            var w3: HSprite = new HSprite(loreAtlas, "woodJunk3", var211);
            if (__dcNp != null) {
                __dcNp.addChild(w3);
            }
            var w3Pivot: SpritePivot = w3.pivot;
            w3Pivot.centerFactorX = cast(var213, Float);
            w3Pivot.centerFactorY = cast(var61, Float);
            w3Pivot.usingFactor = true;
            w3Pivot.isUndefined = false;
            if (__dcNs != null) {
                w3.smooth = __dcNs;
            }
            this._level.scroller.addChildAt(w1, Const.DP_FOREGROUND);
            this._level.scroller.addChildAt(w2, Const.DP_FOREGROUND);
            this._level.scroller.addChildAt(w3, Const.DP_FOREGROUND);
            this._level.lDisp.applyLayerConf(w1, "MainFrontWalls");
            this._level.lDisp.applyLayerConf(w2, "MainFrontWalls");
            this._level.lDisp.applyLayerConf(w3, "MainFrontWalls");
            var var67: Room;
            if (this._level == null) {
                var67 = null;
            } else {
                var var68: LevelMap = (this._level == null ? null : this._level.map);
                var67 = var68.getRoomAt(this.cx, this.cy);
            }
            var var261: Float = (var67.x + 13) * 24;
            var var263: Room;
            if (this._level == null) {
                var263 = null;
            } else {
                var var265: LevelMap = (this._level == null ? null : this._level.map);
                var263 = var265.getRoomAt(this.cx, this.cy);
            }
            w1.posChanged = true;
            w1.x = var261;
            w1.posChanged = true;
            var var275: Int = (var263.y + 13) * 24;
            w1.y = var275;
            var var277: Room;
            if (this._level == null) {
                var277 = null;
            } else {
                var var279: LevelMap = (this._level == null ? null : this._level.map);
                var277 = var279.getRoomAt(this.cx, this.cy);
            }
            var var288: Float = (var277.x + 1) * 24;
            var var290: Room;
            if (this._level == null) {
                var290 = null;
            } else {
                var var292: LevelMap = (this._level == null ? null : this._level.map);
                var290 = var292.getRoomAt(this.cx, this.cy);
            }
            w2.posChanged = true;
            w2.x = var288;
            w2.posChanged = true;
            var var302: Int = (var290.y + 14) * 24;
            w2.y = var302;
            var var305: Room;
            if (this._level == null) {
                var305 = null;
            } else {
                var var307: LevelMap = (this._level == null ? null : this._level.map);
                var305 = var307.getRoomAt(this.cx, this.cy);
            }
            var var316: Float = (var305.x + 5) * 24;
            var var318: Room;
            if (this._level == null) {
                var318 = null;
            } else {
                var var320: LevelMap = (this._level == null ? null : this._level.map);
                var318 = var320.getRoomAt(this.cx, this.cy);
            }
            w3.posChanged = true;
            w3.x = var316;
            w3.posChanged = true;
            var var330: Int = (var318.y + 14) * 24;
            w3.y = var330;
            if (this.isExit) {
                var fx2: Fx = this._level.fx;
                var var342: Null<Float> = (this.cx + this.xr) * 24.0 - 48.0;
                var var72: Null<Float> = (this.cy + this.yr) * 24.0;
                var e: Emitter = new Emitter("monsterDoorSmoke0", 60);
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
                    var viewport2 = fx2.viewport;
                    var x2 = e.x;
                    var y2 = e.y;
                    var padding2 = e.padding;
                    if (viewport2.x + (viewport2.wid >> 1) + padding2 < x2 || viewport2.x - (viewport2.wid >> 1) - padding2 > x2 + e.wid) return false;
                    if (viewport2.y + (viewport2.hei >> 1) + padding2 < y2 || viewport2.y - (viewport2.hei >> 1) - padding2 > y2 + e.hei) return false;
                    return true;
                };
                e.onUpdate = function(): Void { this._level.fx.dustSmoke(e.x + Math.random() * 40.0 * (Std.random(2) * 2 - 1), e.y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1); };
                var fx3: Fx = this._level.fx;
                var var74: Null<Float> = (this.cx + this.xr) * 24.0 - 48.0;
                var var82: Null<Float> = (this.cy + this.yr) * 24.0;
                var e1 = new Emitter("monsterDoorFire0", 60);
                if (var74 != null) {
                    e1.x = cast(var74, Float);
                }
                if (var82 != null) {
                    e1.y = cast(var82, Float);
                }
                e1.tickS = 0.06;
                e1.padding = 100;
                fx3.emitters.push(e1);
                e1.activeCond = () -> {
                    var viewport2 = fx3.viewport;
                    var x2 = e1.x;
                    var y2 = e1.y;
                    var padding2 = e1.padding;
                    if (viewport2.x + (viewport2.wid >> 1) + padding2 < x2 || viewport2.x - (viewport2.wid >> 1) - padding2 > x2 + e1.wid) return false;
                    if (viewport2.y + (viewport2.hei >> 1) + padding2 < y2 || viewport2.y - (viewport2.hei >> 1) - padding2 > y2 + e1.hei) return false;
                    return true;
                };
                e1.onUpdate = function(): Void {
                    this._level.fx.aoeFire(e1.x + Math.random() * 50.0 * (Std.random(2) * 2 - 1), e1.y, false);
                };
            } else {
                var fx4: Fx = this._level.fx;
                var var390: Null<Float> = (this.cx + this.xr) * 24.0;
                var var397: Null<Float> = (this.cy + this.yr) * 24.0;
                var e1 = new Emitter("monsterDoorSmoke0", 60);
                if (var390 != null) {
                    e1.x = cast(var390, Float);
                }
                if (var397 != null) {
                    e1.y = cast(var397, Float);
                }
                e1.tickS = 0.12;
                e1.padding = 100;
                fx4.emitters.push(e1);
                e1.activeCond = () -> {
                    var viewport2 = fx4.viewport;
                    var x2 = e1.x;
                    var y2 = e1.y;
                    var padding2 = e1.padding;
                    if (viewport2.x + (viewport2.wid >> 1) + padding2 < x2 || viewport2.x - (viewport2.wid >> 1) - padding2 > x2 + e1.wid) return false;
                    if (viewport2.y + (viewport2.hei >> 1) + padding2 < y2 || viewport2.y - (viewport2.hei >> 1) - padding2 > y2 + e1.hei) return false;
                    return true;
                };
                e1.onUpdate = function(): Void {
                    this._level.fx.dustSmoke(e1.x - 144.0 + Math.random() * 40.0 * (Std.random(2) * 2 - 1), e1.y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1);
                    this._level.fx.dustSmoke(e1.x + 120.0 + Math.random() * 40.0 * (Std.random(2) * 2 - 1), e1.y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1);
                };
                var fx5: Fx = this._level.fx;
                var var418: Null<Float> = (this.cx + this.xr) * 24.0;
                var var425: Null<Float> = (this.cy + this.yr) * 24.0;
                var e11: Emitter = new Emitter("monsterDoorFire0", 60);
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
                    var viewport2 = fx5.viewport;
                    var x2 = e11.x;
                    var y2 = e11.y;
                    var padding2 = e11.padding;
                    if (viewport2.x + (viewport2.wid >> 1) + padding2 < x2 || viewport2.x - (viewport2.wid >> 1) - padding2 > x2 + e11.wid) return false;
                    if (viewport2.y + (viewport2.hei >> 1) + padding2 < y2 || viewport2.y - (viewport2.hei >> 1) - padding2 > y2 + e11.hei) return false;
                    return true;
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
        this.shakePow = pow_;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, t * this.cd.baseFps, false);
        if (push) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(920649728, t * this.cd.baseFps, false);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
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
                var var13: Int;
                var13 = 0;
                var var14: Int;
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
            var var24: Bool;
            if (var43) {
                var24 = true;
            } else {
                var get2: String;
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(var11) });
                var get3: String;
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var var27: pr.Game;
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
        super.onFocus();
        super.createLightTip(null).addActivate(this.isBroken ? GetText.inlineL113(Lang.t, "Entrer", null) : GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function postUpdate(): Void {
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
                var doorBack2: HSprite;
                doorBack2 = this.doorBack;
                var var43: Float;
                var43 = 1.0 - (0.02 + Math.random() * 0.039999999999999994) * r;
                doorBack2.posChanged = true;
                doorBack2.scaleX = var43;
                doorBack2.posChanged = true;
                doorBack2.scaleY = var43;
                var circle3: HSprite;
                circle3 = this.circle;
                circle3.posChanged = true;
                circle3.x += r;
                var circle4: HSprite;
                circle4 = this.circle;
                circle4.posChanged = true;
                circle4.rotation = r * 0.12;
                var circle5: HSprite;
                circle5 = this.circle;
                var var69: Float;
                var69 = circle5.y + (1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1) * r;
                circle5.posChanged = true;
                circle5.y = var69;
                var shadow3: HSprite;
                shadow3 = this.shadow;
                shadow3.posChanged = true;
                shadow3.y += 3.0 * r;
            } else {
                var doorBack3: HSprite;
                doorBack3 = this.doorBack;
                var var85: Float;
                var85 = 1.0 + (0.02 + Math.random() * 0.039999999999999994) * r;
                doorBack3.posChanged = true;
                doorBack3.scaleX = var85;
                doorBack3.posChanged = true;
                doorBack3.scaleY = var85;
                var circle6: HSprite;
                circle6 = this.circle;
                circle6.posChanged = true;
                circle6.x -= r;
                var circle7: HSprite;
                circle7 = this.circle;
                circle7.posChanged = true;
                circle7.rotation = r * 0.12;
                var circle8: HSprite;
                circle8 = this.circle;
                var var112: Float;
                var112 = circle8.y + (0.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1) * r;
                circle8.posChanged = true;
                circle8.y = var112;
                var shadow4: HSprite;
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
        this.isBroken = __ctx.input.get(__ctx.inPos++) != 0;
        this.isExit = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.MonsterDoor.__eclids;
    }

    public static function __anon_24232(arg0: __ClosureCtx_5315): Bool {
        var viewport2: Viewport = (switch (arg0) { case __ClosureCtx_5315.Ctx(__param, _): __param; }).viewport;
        var x2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).x;
        var y2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).y;
        var padding2: Int = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var var44: Float;
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    var hei2: Float;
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
        var viewport2: Viewport = (switch (arg0) { case __ClosureCtx_5315.Ctx(__param, _): __param; }).viewport;
        var x2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).x;
        var y2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).y;
        var padding2: Int = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).padding;
        if (!(viewport2.x + (viewport2.wid >> 1) + padding2 < x2)) {
            var var25: Float = viewport2.x - (viewport2.wid >> 1) - padding2;
            var wid2: Float = (switch (arg0) { case __ClosureCtx_5315.Ctx(_, __param): __param; }).wid;
            if (x2 + wid2 >= var25) {
                if (!(viewport2.y + (viewport2.hei >> 1) + padding2 < y2)) {
                    var var44: Float;
                    var44 = viewport2.y - (viewport2.hei >> 1) - padding2;
                    var hei2: Float;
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
