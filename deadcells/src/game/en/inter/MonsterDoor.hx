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
    @:generated public static var __eclids: Array<Int> = [32100, 3929, 47977, 38538];

    public var doorBack: HSprite;
    public var circle: HSprite;
    public var shadow: HSprite;
    public var shakePow: Float;
    @:s public var isBroken: Bool;
    @:s public var isExit: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isExit: Bool) {
        super(lvl, x, y, destMap, linkId);
        this.hei = 168.0;
        this.radius = this.hei * 0.5;
        super.set_targetable(false);
        this.visited = true;
        this.isExit = isExit;
        var user: User = (this._level == null ? null : this._level.game.user);
        var story2: tool.StoryManager = user.story;
        var counter: Null<Int> = (story2.counters.exists("kingKilled") ? story2.counters.get("kingKilled") : 0);
        var isBroken: Bool;
        if (counter != 1) {
            var user2: User = (this._level == null ? null : this._level.game.user);
            var story3: tool.StoryManager = user2.story;
            var counter2: Null<Int> = (story3.counters.exists("kickedBackByBerserk") ? story3.counters.get("kickedBackByBerserk") : 0);
            isBroken = counter2 == 1;
        } else {
            isBroken = true;
        }
        this.isBroken = isBroken;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.defLight.killed = true;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object> = null;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "monsterDoorBack", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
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
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.1;
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object> = null;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "monsterDoorCircleShadow", n2);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.shadow = hSprite2;
        this._level.scroller.addChildAt(this.shadow, Const.DP_ROOM_WALLS);
        this.shadow.alpha = 0.4;
        var n3: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.1;
        var __dcNs: Null<Bool> = null;
        var __dcNp: Null<h2d.Object> = null;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite3: HSprite = new HSprite(this._level.slib, "monsterDoorCircle", n3);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX3, Float);
        pivot4.centerFactorY = cast(centerFactorY3, Float);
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
        var doorBack: HSprite = this.doorBack;
        doorBack.x = this.spr.x;
        doorBack.y = this.spr.y;
        this.updateDoorSkin();
        if (this.isBroken) {
            var loreAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
            var n4: Null<Int> = 0;
            var centerFactorX4: Null<Float> = 0.0;
            var centerFactorY4: Null<Float> = 0.0;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object> = null;
            if (centerFactorY4 == null) {
                centerFactorY4 = 0.0;
            }
            if (centerFactorX4 == null) {
                centerFactorX4 = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            var w1: HSprite = new HSprite(loreAtlas, "woodJunk1", n4);
            if (__dcNp != null) {
                __dcNp.addChild(w1);
            }
            var w1Pivot: SpritePivot = w1.pivot;
            w1Pivot.centerFactorX = cast(centerFactorX4, Float);
            w1Pivot.centerFactorY = cast(centerFactorY4, Float);
            w1Pivot.usingFactor = true;
            w1Pivot.isUndefined = false;
            if (__dcNs != null) {
                w1.smooth = __dcNs;
            }
            var n5: Null<Int> = 0;
            var centerFactorX5: Null<Float> = 0.0;
            var centerFactorY5: Null<Float> = 0.0;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object> = null;
            if (centerFactorY5 == null) {
                centerFactorY5 = 0.0;
            }
            if (centerFactorX5 == null) {
                centerFactorX5 = 0.0;
            }
            if (n5 == null) {
                n5 = 0;
            }
            var w2: HSprite = new HSprite(loreAtlas, "woodJunk2", n5);
            if (__dcNp != null) {
                __dcNp.addChild(w2);
            }
            var w2Pivot: SpritePivot = w2.pivot;
            w2Pivot.centerFactorX = cast(centerFactorX5, Float);
            w2Pivot.centerFactorY = cast(centerFactorY5, Float);
            w2Pivot.usingFactor = true;
            w2Pivot.isUndefined = false;
            if (__dcNs != null) {
                w2.smooth = __dcNs;
            }
            var n6: Null<Int> = 0;
            var centerFactorX6: Null<Float> = 0.0;
            var centerFactorY6: Null<Float> = 0.0;
            var __dcNs: Null<Bool> = null;
            var __dcNp: Null<h2d.Object> = null;
            if (centerFactorY6 == null) {
                centerFactorY6 = 0.0;
            }
            if (centerFactorX6 == null) {
                centerFactorX6 = 0.0;
            }
            if (n6 == null) {
                n6 = 0;
            }
            var w3: HSprite = new HSprite(loreAtlas, "woodJunk3", n6);
            if (__dcNp != null) {
                __dcNp.addChild(w3);
            }
            var w3Pivot: SpritePivot = w3.pivot;
            w3Pivot.centerFactorX = cast(centerFactorX6, Float);
            w3Pivot.centerFactorY = cast(centerFactorY6, Float);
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
            var roomAt: Room;
            if (this._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                roomAt = levelMap.getRoomAt(this.cx, this.cy);
            }
            var x: Float = (roomAt.x + 13) * 24;
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            w1.x = x;
            w1.y = (roomAt2.y + 13) * 24;
            var roomAt3: Room;
            if (this._level == null) {
                roomAt3 = null;
            } else {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
            }
            var x3: Float = (roomAt3.x + 1) * 24;
            var roomAt4: Room;
            if (this._level == null) {
                roomAt4 = null;
            } else {
                var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
            }
            w2.x = x3;
            w2.y = (roomAt4.y + 14) * 24;
            var roomAt5: Room;
            if (this._level == null) {
                roomAt5 = null;
            } else {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                roomAt5 = levelMap5.getRoomAt(this.cx, this.cy);
            }
            var x4: Float = (roomAt5.x + 5) * 24;
            var roomAt6: Room;
            if (this._level == null) {
                roomAt6 = null;
            } else {
                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                roomAt6 = levelMap6.getRoomAt(this.cx, this.cy);
            }
            w3.x = x4;
            w3.y = (roomAt6.y + 14) * 24;
            if (this.isExit) {
                var fx2: Fx = this._level.fx;
                var x5: Null<Float> = (this.cx + this.xr) * 24.0 - 48.0;
                var y: Null<Float> = (this.cy + this.yr) * 24.0;
                var e: Emitter = new Emitter("monsterDoorSmoke0", 60);
                if (x5 != null) {
                    e.x = cast(x5, Float);
                }
                if (y != null) {
                    e.y = cast(y, Float);
                }
                e.tickS = 0.12;
                e.padding = 100;
                fx2.emitters.push(e);
                e.activeCond = () -> {
                    var viewport = fx2.viewport;
                    var x2 = e.x;
                    var y2 = e.y;
                    var padding = e.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e.hei) return false;
                    return true;
                };
                e.onUpdate = function(): Void { this._level.fx.dustSmoke(e.x + Math.random() * 40.0 * (Std.random(2) * 2 - 1), e.y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1); };
                var fx3: Fx = this._level.fx;
                var x6: Null<Float> = (this.cx + this.xr) * 24.0 - 48.0;
                var y3: Null<Float> = (this.cy + this.yr) * 24.0;
                var e1 = new Emitter("monsterDoorFire0", 60);
                if (x6 != null) {
                    e1.x = cast(x6, Float);
                }
                if (y3 != null) {
                    e1.y = cast(y3, Float);
                }
                e1.tickS = 0.06;
                e1.padding = 100;
                fx3.emitters.push(e1);
                e1.activeCond = () -> {
                    var viewport = fx3.viewport;
                    var x2 = e1.x;
                    var y2 = e1.y;
                    var padding = e1.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e1.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e1.hei) return false;
                    return true;
                };
                e1.onUpdate = function(): Void {
                    this._level.fx.aoeFire(e1.x + Math.random() * 50.0 * (Std.random(2) * 2 - 1), e1.y, false);
                };
            } else {
                var fx4: Fx = this._level.fx;
                var x7: Null<Float> = (this.cx + this.xr) * 24.0;
                var y4: Null<Float> = (this.cy + this.yr) * 24.0;
                var e1 = new Emitter("monsterDoorSmoke0", 60);
                if (x7 != null) {
                    e1.x = cast(x7, Float);
                }
                if (y4 != null) {
                    e1.y = cast(y4, Float);
                }
                e1.tickS = 0.12;
                e1.padding = 100;
                fx4.emitters.push(e1);
                e1.activeCond = () -> {
                    var viewport = fx4.viewport;
                    var x2 = e1.x;
                    var y2 = e1.y;
                    var padding = e1.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e1.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e1.hei) return false;
                    return true;
                };
                e1.onUpdate = function(): Void {
                    this._level.fx.dustSmoke(e1.x - 144.0 + Math.random() * 40.0 * (Std.random(2) * 2 - 1), e1.y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1);
                    this._level.fx.dustSmoke(e1.x + 120.0 + Math.random() * 40.0 * (Std.random(2) * 2 - 1), e1.y + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 24.0 * (1.5 + Math.random() * 0.5), 0, cast 1);
                };
                var fx5: Fx = this._level.fx;
                var x8: Null<Float> = (this.cx + this.xr) * 24.0;
                var y5: Null<Float> = (this.cy + this.yr) * 24.0;
                var e11: Emitter = new Emitter("monsterDoorFire0", 60);
                if (x8 != null) {
                    e11.x = cast(x8, Float);
                }
                if (y5 != null) {
                    e11.y = cast(y5, Float);
                }
                e11.tickS = 0.06;
                e11.padding = 100;
                fx5.emitters.push(e11);
                e11.activeCond = () -> {
                    var viewport = fx5.viewport;
                    var x2 = e11.x;
                    var y2 = e11.y;
                    var padding = e11.padding;
                    if (viewport.x + (viewport.wid >> 1) + padding < x2 || viewport.x - (viewport.wid >> 1) - padding > x2 + e11.wid) return false;
                    if (viewport.y + (viewport.hei >> 1) + padding < y2 || viewport.y - (viewport.hei >> 1) - padding > y2 + e11.hei) return false;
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
            var riseOfTheGiant: tool.DLCId = tool.DLCId.RiseOfTheGiant;
            tool.DLC.installMaskCacheDirty = true;
            var installMaskCacheDirty: Bool = tool.DLC.installMaskCacheDirty;
            if (installMaskCacheDirty) {
                var installMask: Int;
                installMask = 0;
                var n: Int;
                n = 1;
                for (allEnum in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(allEnum))) {
                        installMask = installMask | n;
                    }
                    n = n << 1;
                }
                tool.DLC.installMask = installMask;
                installMaskCacheDirty = false;
                tool.DLC.installMaskCacheDirty = false;
            }
            switch (riseOfTheGiant) {
                case RiseOfTheGiant:
                    installMaskCacheDirty = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                    installMaskCacheDirty = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                    installMaskCacheDirty = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                    installMaskCacheDirty = tool.DLC.installMask & 8 != 0;
                case Purple:
                    installMaskCacheDirty = tool.DLC.installMask & 16 != 0;
            }
            var flag: Bool;
            if (installMaskCacheDirty) {
                flag = true;
            } else {
                var get2: String;
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(riseOfTheGiant) });
                var get3: String;
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var me: pr.Game;
                me = pr.Game.ME;
                if (me != null && tool.DLC.canShowStore()) {
                    me.modalPause();
                    new Confirmation(null, get2, () -> {
        me.resume();
        tool.DLC.showStore(riseOfTheGiant);
        return;
    }, () -> me.resume(), get3, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(get2, null);
                }
                flag = false;
            }
            if (!flag) {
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
        circle2.x = this.doorBack.x - 2.0;
        circle2.y = this.doorBack.y - 72.0;
        var shadow2: HSprite = this.shadow;
        shadow2.x = this.circle.x + 3.0;
        shadow2.y = this.circle.y;
        if (this.cd.fastCheck.exists(413138944)) {
            var r: Float = this.cd._getRatio(413138944) * this.shakePow;
            if (this.cd.fastCheck.exists(920649728)) {
                var doorBack2: HSprite;
                doorBack2 = this.doorBack;
                var scaleX: Float;
                scaleX = 1.0 - (0.02 + Math.random() * 0.039999999999999994) * r;
                doorBack2.scaleX = scaleX;
                doorBack2.scaleY = scaleX;
                var circle3: HSprite;
                circle3 = this.circle;
                circle3.x += r;
                var circle4: HSprite;
                circle4 = this.circle;
                circle4.rotation = r * 0.12;
                var circle5: HSprite;
                circle5 = this.circle;
                var y: Float;
                y = circle5.y + (1.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1) * r;
                circle5.y = y;
                var shadow3: HSprite;
                shadow3 = this.shadow;
                shadow3.y += 3.0 * r;
            } else {
                var doorBack3: HSprite;
                doorBack3 = this.doorBack;
                var scaleX2: Float;
                scaleX2 = 1.0 + (0.02 + Math.random() * 0.039999999999999994) * r;
                doorBack3.scaleX = scaleX2;
                doorBack3.scaleY = scaleX2;
                var circle6: HSprite;
                circle6 = this.circle;
                circle6.x -= r;
                var circle7: HSprite;
                circle7 = this.circle;
                circle7.rotation = r * 0.12;
                var circle8: HSprite;
                circle8 = this.circle;
                var y2: Float;
                y2 = circle8.y + (0.5 + Math.random() * 0.5) * (Std.random(2) * 2 - 1) * r;
                circle8.y = y2;
                var shadow4: HSprite;
                shadow4 = this.shadow;
                shadow4.y += r;
            }
        }
        this.arrow.set_visible(false);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.MonsterDoor.__eclids;
    }
}
