// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.NormalMap;
import tool.Weapon;
import en.Active;
import UserStats;

class CursedChest extends en.Interactive {
    public static var __eclids: Array<Int> = [9101, 47977, 38538];

    @:s public var isOpen: Bool = false;
    @:s public var opener: en.Hero;
    @:s public var contents: Array<tool.InventItem>;
    @:s public var popDir: Int;
    @:s public var popIdx: Int;
    @:s public var originX: Float;
    @:s public var originY: Float;
    @:s public var chainFall: Float = 0.0;
    public var rockFront: HSprite;
    public var rockBack: HSprite;
    public var top: HSprite;
    public var headTop: HSprite;
    public var headBot: HSprite;
    public var headSurprise: HSprite;
    public var eye0: HSprite;
    public var eye1: HSprite;
    public var chainLeft: HSprite;
    public var chainRight: HSprite;
    public var godRays: HSpriteBE;
    public var talks: Array<String>;
    public var catReacts: Array<String>;
    public var talkId: Int = 0;
    @:s public var isFocused: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, items: Array<tool.InventItem>) {
        super(lvl, x, y);
        this.frict = 0.7;
        this.radius = 26.400000000000002;
        this.hei = 64.80000000000001;
        this.baseWeight = 1000.0;
        super.initLife(9999.0, null);
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        this.activationPriority = 3.0;
        this.originX = (this.cx + this.xr) * 24.0;
        this.originY = (this.cy + this.yr) * 24.0;
        this.isFocused = false;
        this.contents = ([] : Array<tool.InventItem>);
        if (items != null) {
            for (i in items) {
                this.addContent(i);
            }
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function get_globalUiX(): Float {
        return this.originX * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public override function get_globalUiY(): Float {
        return this.originY * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public function hasContent(): Bool {
        return this.contents.length > 0;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(9);
        var langT: GetText = Lang.t;
        nativeArray[0] = langT._("Hé ! Vous là ! Ouvrez moi !");
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2._("J'ai été TRÈS vilain.");
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3._("Ouvrez moi FORT !");
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4._("Je suis un vilain coffre qui mérite d'être puni...");
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5._("Hmmm... J'ai tant à vous donner...");
        var langT6: GetText = Lang.t;
        nativeArray[5] = langT6._("Je suis un coffre très cachotier vous savez.");
        var langT7: GetText = Lang.t;
        nativeArray[6] = langT7._("Vous ne voulez pas voir ce que je vous réserve ?");
        var langT8: GetText = Lang.t;
        nativeArray[7] = langT8._("Allez... Je mérite bien une petite fessée...");
        var langT9: GetText = Lang.t;
        nativeArray[8] = langT9._("MAIS FRAPPEZ MOI BON SANG !!");
        this.talks = cast hl.types.ArrayObj.alloc(nativeArray);
        var nativeArray2: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT10: GetText = Lang.t;
        nativeArray2[0] = langT10._("DLCP_CURSEDCHEST_REACT_CAT_1");
        var langT11: GetText = Lang.t;
        nativeArray2[1] = langT11._("DLCP_CURSEDCHEST_REACT_CAT_2");
        var langT12: GetText = Lang.t;
        nativeArray2[2] = langT12._("DLCP_CURSEDCHEST_REACT_CAT_3");
        this.catReacts = cast hl.types.ArrayObj.alloc(nativeArray2);
        var hSprite: HSprite = Assets.common.h_get("chestRockBack", 0, 0.5, 1, __dcNs, __dcNp);
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        var hSprite2: HSprite = Assets.common.h_get("chestChainLeft", 0, 0, 1, __dcNs, __dcNp);
        this.chainLeft = hSprite2;
        this._level.scroller.addChildAt(this.chainLeft, Const.DP_ROOM_BACK);
        var chainLeft: HSprite = this.chainLeft;
        chainLeft.x = (this.cx + this.xr) * 24.0 - 85.0;
        chainLeft.y = (this.cy + this.yr) * 24.0;
        super.initSprite(Assets.common, "chestBot", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var hSprite3: HSprite = Assets.common.h_get("chestTop", 0, 0.5, 1, __dcNs, __dcNp);
        this.top = hSprite3;
        this._level.scroller.addChildAt(this.top, Const.DP_ROOM_BACK);
        var hSprite4: HSprite = Assets.common.h_get("chestChainRight", 0, 1, 1, __dcNs, __dcNp);
        this.chainRight = hSprite4;
        this._level.scroller.addChildAt(this.chainRight, Const.DP_ROOM_BACK);
        var chainRight: HSprite = this.chainRight;
        chainRight.x = (this.cx + this.xr) * 24.0 + 80.0;
        chainRight.y = (this.cy + this.yr) * 24.0;
        var hSprite5: HSprite = Assets.common.h_get("chestHeadBot", 0, 0.5, 0, __dcNs, __dcNp);
        this.headBot = hSprite5;
        this._level.scroller.addChildAt(this.headBot, Const.DP_ROOM_BACK);
        var hSprite6: HSprite = Assets.common.h_get("chestHeadTop", 0, 0.5, 1, __dcNs, __dcNp);
        this.headTop = hSprite6;
        this._level.scroller.addChildAt(this.headTop, Const.DP_ROOM_BACK);
        var hSprite7: HSprite = Assets.common.h_get("chestHeadSurprised", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.headSurprise = hSprite7;
        this._level.scroller.addChildAt(this.headSurprise, Const.DP_ROOM_BACK);
        this.headSurprise.set_visible(false);
        var hSprite8: HSprite = Assets.common.h_get("chestHeadEye", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.eye0 = hSprite8;
        this.eye0.set_colorAdd(new h3d.Vector(153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 255.0 * 0.00392156862745098));
        var eye02: HSprite = this.eye0;
        var headX: Float = this.get_headX();
        var headY: Float = this.get_headY();
        eye02.x = headX;
        eye02.y = headY;
        this._level.scroller.addChildAt(this.eye0, Const.DP_ROOM_BACK);
        var hSprite9: HSprite = Assets.common.h_get("chestHeadEye", 0, 0.5, 0.5, __dcNs, __dcNp);
        this.eye1 = hSprite9;
        this.eye1.set_colorAdd(new h3d.Vector(153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 255.0 * 0.00392156862745098));
        var eye12: HSprite = this.eye1;
        var headX2: Float = this.get_headX();
        var headY2: Float = this.get_headY();
        eye12.x = headX2;
        eye12.y = headY2;
        this._level.scroller.addChildAt(this.eye1, Const.DP_ROOM_BACK);
        var hSprite10: HSprite = Assets.common.h_get("chestRockFront", 0, 0.5, 1, __dcNs, __dcNp);
        this.rockFront = hSprite10;
        this._level.scroller.addChildAt(this.rockFront, Const.DP_ROOM_BACK);
        this.rockFront.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockFront, "MainProps");
        (cast this.rockFront.addShader(new NormalMap(this.rockFront.lib.getNormalMapFromSprite(this.rockFront))) : NormalMap);
        var rockBack: HSprite = this.rockBack;
        rockBack.x = (this.cx + this.xr) * 24.0;
        rockBack.y = (this.cy + this.yr) * 24.0;
        var rockFront: HSprite = this.rockFront;
        rockFront.x = (this.cx + this.xr) * 24.0;
        rockFront.y = (this.cy + this.yr) * 24.0;
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var hSpriteBE: HSpriteBE = assetsFx.hbe_get(fxMidAddSb, "treasureGodRay", 0, 0.5, 0);
        this.godRays = hSpriteBE;
        var headX3: Float = this.get_headX();
        this.godRays.x = headX3 + 10.0;
        var levelMap: LevelMap = this.getLevelMap();
        var value: Float = levelMap.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = value * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
            var spr: HSprite = this.spr;
                        spr.set(null, "chestOpen");
        }
    }

    public override function get_headX(): Float {
        return (this.cx + this.xr) * 24.0 - 8.0;
    }

    public override function get_headY(): Float {
        return (this.cy + this.yr) * 24.0 - 37.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var rockFront: HSprite = this.rockFront;
        if (rockFront != null && rockFront.parent != null) {
            rockFront.parent.removeChild(rockFront);
        }
        var rockBack: HSprite = this.rockBack;
        if (rockBack != null && rockBack.parent != null) {
            rockBack.parent.removeChild(rockBack);
        }
        var top: HSprite = this.top;
        if (top != null && top.parent != null) {
            top.parent.removeChild(top);
        }
        var headTop: HSprite = this.headTop;
        if (headTop != null && headTop.parent != null) {
            headTop.parent.removeChild(headTop);
        }
        var headBot: HSprite = this.headBot;
        if (headBot != null && headBot.parent != null) {
            headBot.parent.removeChild(headBot);
        }
        var eye02: HSprite = this.eye0;
        if (eye02 != null && eye02.parent != null) {
            eye02.parent.removeChild(eye02);
        }
        var eye12: HSprite = this.eye1;
        if (eye12 != null && eye12.parent != null) {
            eye12.parent.removeChild(eye12);
        }
        var chainLeft: HSprite = this.chainLeft;
        if (chainLeft != null && chainLeft.parent != null) {
            chainLeft.parent.removeChild(chainLeft);
        }
        var chainRight: HSprite = this.chainRight;
        if (chainRight != null && chainRight.parent != null) {
            chainRight.parent.removeChild(chainRight);
        }
        this.godRays.remove();
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16774943, (this.isOpen ? "minimapGoldChestOpen" : "minimapCursedChest"), null, null, null, null, null);
    }

    public function addContent(i: tool.InventItem): Void {
        if (i == null) {
            return;
        }
        this.contents.push(i);
    }

    public function isFullOfContent(): Bool {
        return this.contents.length == 3;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isOpen;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.isOpen) {
            this.open(by);
        }
    }

    public override function bump(dx: Float, dy: Float, ?ignoreResist: Null<Bool>): Void {
        super.bump(dx, dy, ignoreResist);
        this.bdx *= 0.25;
    }

    public function open(by: en.Hero): Void {
        this.opener = by;
        super.closeSay();
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("talk", 99999.0 * this.cd.baseFps, false);
        new cine.CursedTreasureOpening(by, this);
    }

    public function reveal(by: en.Hero): Void {
        if (this.isOpen) {
            return;
        }
        this._level.game.addScore(this, Std.int(cast Const.value0("ScoreCursedChest")));
        this.isOpen = true;
        super.set_targetable(false);
        this.baseWeight = 0.0;
        this.popDir = -1;
        this.dx = -this.popDir * 0.1;
        this.dy = -0.1;
        HUD.ME.minimap.stopTracking(this);
        var value: Null<Float> = 0.3;
        var value2: Null<Float> = 0.6;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(8936388, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("openShining", 1.6 * this.cd.baseFps, false);
        this.delayer.addS(null, function() {
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null);
        }, 0.2);
        this.popIdx = 0;
        var cd3: tool.Cooldown = this.cd;
        cd3.setF("dropContent", 0.4 * this.cd.baseFps, false);
        var cd4: tool.Cooldown = this.cd;
        cd4.setF("curse", 1.9 * this.cd.baseFps, false);
        var userUserStats: UserStats = this._level.game.user.userStats;
        userUserStats.cursedChestOpened++;
        var spr: HSprite = this.spr;
        spr.set(null, "chestOpen");
        this.top.set_visible(this.eye0.set_visible(this.eye1.set_visible(false)));
        this.headSurprise.set_visible(this.headTop.set_visible(this.headBot.set_visible(false)));
        var levelMap: LevelMap = this.getLevelMap();
        var n: Null<Int> = 3;
        var infosFlagsProps: Data.Level_flagsProps = levelMap.infos.flagsProps;
        var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != Data.Level_group.Challenge && levelMap.infos.group != Data.Level_group.Transition) {
            var perma: Null<Bool> = true;
            if (perma == null) {
                perma = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx - 5, this.cy, cast 9, perma)).init();
        }
    }

    public function gagS(t: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("convulse", 5.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3.setF("gag", t * this.cd.baseFps, false);
        this.headSurprise.set_visible(true);
        this.headTop.set_visible(this.headBot.set_visible(false));
        var eye02: HSprite = this.eye0;
        eye02.scaleX *= 3.0;
        eye02.scaleY *= 3.0;
        var eye12: HSprite = this.eye1;
        eye12.scaleX *= 2.0;
        eye12.scaleY *= 2.0;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var e: en.loot.GenericCell;
        var e2: en.inter.ItemDrop;
        var value: Float;
        var value2: Null<Float>;
        var n2: Int;
        var rand: Float;
        var cd2: tool.Cooldown;
        var viewport: Viewport;
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "curse":
                this._level.game.hero.curse(this._level.game.data.cgData != null && this._level.game.data.cgData.cursedChestNumCurse >= 0 ? this._level.game.data.cgData.cursedChestNumCurse : Std.int(cast Const.value1("CursedChest")), null);
            case "dropContent":
                var c: tool.InventItem = this.contents.shift();
                if (c != null) {
                    if (c.getKindId() == "Cell") {
                        e = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                        e.init();
                        e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                        e.dy = -(0.3 + Math.random() * 0.3);
                    } else {
                        e2 = new en.inter.ItemDrop(this._level, this.cx, this.cy - 1, c, this.popIdx == 0, false);
                        e2.init();
                        e2.setPosPixel((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0 - 30.0);
                        e2.dy = -0.15;
                        value = (this.popIdx == 0 ? 1.0 : 0.1);
                        if (this.popIdx == 0) {
                            value2 = cast 0;
                        } else {
                            n2 = ((this.popIdx : Int) % 2 == 0 ? 1 : -1);
                            rand = this.popIdx * (0.02 + Math.random() * 0.030000000000000002);
                            value2 = n2 * (0.35 + rand);
                        }
                        e2.floatForS(value, value2, -(0.07 + Math.random() * 0.04999999999999999));
                        e2.hitDistort = 1.0;
                        e2.onDropAsLoot();
                        this.popIdx++;
                    }
                }
                if (this.contents.length > 0) {
                    cd2 = this.cd;
                    cd2.setF("dropContent", 0.15 * this.cd.baseFps, false);
                } else {
                    viewport = this._level.viewport;
                    viewport.tw.createMs(viewport.zoom, 1.0, 500.0).update(viewport.updateSizes);
                    this.isFocused = false;
                }
            case "gag":
                this.headSurprise.set_visible(false);
                this.headTop.set_visible(this.headBot.set_visible(true));
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Ouvrir"), null, null);
    }

    public override function postUpdate(): Void {
        var distSq: Float;
        var dx: Float;
        var centerY: Float;
        var frames: Float;
        var top3: HSprite;
        var y2: Float;
        var random: Float;
        var headBot2: HSprite;
        var headX2: Float;
        var value4: Float;
        var headBot3: HSprite;
        var scaleY: Float;
        var headBot4: HSprite;
        var headX3: Float;
        var headBot5: HSprite;
        var y: Float;
        var headBot6: HSprite;
        var scaleY2: Float;
        var headBot7: HSprite;
        var headX4: Float;
        var value5: Float;
        var headBot8: HSprite;
        var scaleY3: Float;
        var ey: Int;
        var ox: Float;
        var oy: Float;
        var spr2: HSprite;
        var spr3: HSprite;
        var top4: HSprite;
        var top5: HSprite;
        var eye04: HSprite;
        var eye05: HSprite;
        var eye14: HSprite;
        var eye15: HSprite;
        var headTop3: HSprite;
        var headTop4: HSprite;
        var headBot9: HSprite;
        var headBot10: HSprite;
        var godRays: HSpriteBE;
        var godRaysA: Float;
        super.postUpdate();
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            if (!this.cd.hasSetS("shine", (0.1 + Math.random() * 0.1), false)) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (this.cd.has("openShining") && !this.cd.hasSetS("openShineFx", 0.06, false)) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 391826);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 8936388);
        }
        if (!this.isOpen) {
            var h: en.Hero = this._level.game.hero;
            if (h == null) {
                distSq = 99999.0;
            } else {
                dx = this.cx + this.xr - (h.cx + h.xr);
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                distSq = dx * dx + centerY * centerY;
            }
            var afraid: Bool = distSq <= 49.0 && !this.cd.has("convulse");
            if (afraid) {
                if (!this.cd.has("afraidFx")) {
                    this._level.fx.wakeUp(this);
                }
                this.cd.setS("afraidFx", 99999.0, false);
            }
            var flag: Bool;
            if (!afraid) {
                frames = this.cd.getF("afraidFx");
                flag = frames / this.cd.baseFps > 2.0;
            } else {
                flag = false;
            }
            if (flag) {
                this.cd.setS("afraidFx", 2.0, false);
            }
            var top2: HSprite = this.top;
            top2.posChanged = true;
            @:bypassAccessor top2.x = this.spr.x;
            top2.posChanged = true;
            @:bypassAccessor top2.y = this.spr.y - 37.0;
            if (!this.cd.hasSetS("topShake", (0.7 + Math.random() * 0.5), false)) {
                this.cd.setS("topShaking", (0.1 + Math.random() * 0.19999999999999998), false);
            }
            if (this.cd.has("topShaking")) {
                top3 = this.top;
                y2 = top3.y;
                random = Math.random();
                top3.posChanged = true;
                @:bypassAccessor top3.y = y2 - random;
            }
            var headTop2: HSprite = this.headTop;
            var headX: Float = this.get_headX();
            var value6: Float = this.get_headY() + 3.0;
            var value7: Float = Math.sin(pr.Game.ME.ftime * 0.04);
            headTop2.posChanged = true;
            @:bypassAccessor headTop2.x = headX;
            headTop2.posChanged = true;
            @:bypassAccessor headTop2.y = value6 + 2.0 * value7;
            var headSurprise: HSprite = this.headSurprise;
            var x: Float = this.get_headX() + 2.0;
            var y3: Float = this.get_headY() - 8.0;
            headSurprise.posChanged = true;
            @:bypassAccessor headSurprise.x = x;
            headSurprise.posChanged = true;
            @:bypassAccessor headSurprise.y = y3;
            this.eye0.set_visible(this.eye1.set_visible(!this.cd.has("gag")));
            if (afraid) {
                headBot2 = this.headBot;
                headX2 = this.get_headX();
                value4 = this.get_headY() - 4.0;
                value7 = Math.cos(pr.Game.ME.ftime * 0.2);
                headBot2.posChanged = true;
                @:bypassAccessor headBot2.x = headX2;
                headBot2.posChanged = true;
                @:bypassAccessor headBot2.y = value4 + 4.0 * value7;
                headBot3 = this.headBot;
                scaleY = 0.93 + 0.07 * Math.cos(pr.Game.ME.ftime * 0.2);
                headBot3.posChanged = true;
                @:bypassAccessor headBot3.scaleY = scaleY;
            } else {
                if (this.cd.has("gag")) {
                    headBot4 = this.headBot;
                    headX3 = this.get_headX();
                    headBot4.posChanged = true;
                    @:bypassAccessor headBot4.x = headX3;
                    headBot5 = this.headBot;
                    y = headBot5.y + (this.get_headY() - 16.0 - this.headBot.y) * 0.3;
                    headBot5.posChanged = true;
                    @:bypassAccessor headBot5.y = y;
                    headBot6 = this.headBot;
                    scaleY2 = 0.97 + 0.03 * Math.sin(pr.Game.ME.ftime * 0.6);
                    headBot6.posChanged = true;
                    @:bypassAccessor headBot6.scaleY = scaleY2;
                } else {
                    headBot7 = this.headBot;
                    headX4 = this.get_headX();
                    value5 = this.get_headY() - 2.0;
                    value7 = Math.cos(pr.Game.ME.ftime * 0.03);
                    headBot7.posChanged = true;
                    @:bypassAccessor headBot7.x = headX4;
                    headBot7.posChanged = true;
                    @:bypassAccessor headBot7.y = value5 + 2.0 * value7;
                    headBot8 = this.headBot;
                    scaleY3 = 0.93 + 0.07 * Math.sin(pr.Game.ME.ftime * 0.045);
                    headBot8.posChanged = true;
                    @:bypassAccessor headBot8.scaleY = scaleY3;
                }
            }
            var value8: Float = ((h.cx + h.xr) * 24.0 - this.headTop.x) / 40.0;
            var ex: Float = (value8 < -1.0 ? -1.0 : (value8 > 1.0 ? 1.0 : value8)) * 2.5;
            var eye02: HSprite = this.eye0;
            eye02.posChanged = true;
            var x2: Float = eye02.x;
            value7 = (this.headTop.x - 10.0 + ex - this.eye0.x) * 0.2;
            @:bypassAccessor eye02.x = x2 + value7;
            var eye12: HSprite = this.eye1;
            eye12.posChanged = true;
            var x3: Float = eye12.x;
            value7 = (this.headTop.x + 4.0 + ex - this.eye1.x) * 0.2;
            @:bypassAccessor eye12.x = x3 + value7;
            if ((h.cy + h.yr) * 24.0 < this.headTop.y - 20.0) {
                ey = -1;
            } else {
                ey = (this.headTop.y + 10.0 < (h.cy + h.yr) * 24.0 - h.hei * 0.5 ? 1 : 0);
            }
            var eye03: HSprite = this.eye0;
            eye03.posChanged = true;
            @:bypassAccessor eye03.y = this.headTop.y - 18.0 + ey;
            var eye13: HSprite = this.eye1;
            eye13.posChanged = true;
            @:bypassAccessor eye13.y = this.eye0.y;
            var flag2: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag2 && afraid && !this.cd.hasSetS("jump", (0.1 + Math.random() * 0.19999999999999998), false)) {
                if (!this.cd.hasSetS("jumpX", (0.2 + Math.random() * 0.39999999999999997), false)) {
                    this.dx = Math.random() * 0.04 * (this.originX < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                this.dy = -(0.12 + Math.random() * 0.08000000000000002);
            }
            if (this.cd.has("convulse")) {
                ox = Math.random() * (Std.random(2) * 2 - 1);
                oy = Math.random() * (Std.random(2) * 2 - 1);
                spr2 = this.spr;
                spr2.posChanged = true;
                @:bypassAccessor spr2.x += ox;
                spr3 = this.spr;
                spr3.posChanged = true;
                @:bypassAccessor spr3.y += oy;
                top4 = this.top;
                top4.posChanged = true;
                @:bypassAccessor top4.x += ox;
                top5 = this.top;
                top5.posChanged = true;
                @:bypassAccessor top5.y += oy;
                eye04 = this.eye0;
                eye04.posChanged = true;
                @:bypassAccessor eye04.x += ox;
                eye05 = this.eye0;
                eye05.posChanged = true;
                @:bypassAccessor eye05.y += oy;
                eye14 = this.eye1;
                eye14.posChanged = true;
                @:bypassAccessor eye14.x += ox;
                eye15 = this.eye1;
                eye15.posChanged = true;
                @:bypassAccessor eye15.y += oy;
                headTop3 = this.headTop;
                headTop3.posChanged = true;
                @:bypassAccessor headTop3.x += ox;
                headTop4 = this.headTop;
                headTop4.posChanged = true;
                @:bypassAccessor headTop4.y += oy;
                headBot9 = this.headBot;
                headBot9.posChanged = true;
                @:bypassAccessor headBot9.x += ox;
                headBot10 = this.headBot;
                headBot10.posChanged = true;
                @:bypassAccessor headBot10.y += oy;
            }
        }
        var chainLeft2: HSprite = this.chainLeft;
        chainLeft2.posChanged = true;
        @:bypassAccessor chainLeft2.scaleX = 1.0 - (this.originX - (this.cx + this.xr) * 24.0) * 0.02;
        var chainLeft3: HSprite = this.chainLeft;
        chainLeft3.posChanged = true;
        @:bypassAccessor chainLeft3.scaleY = (1.0 + (this.originY - (this.cy + this.yr) * 24.0) * 0.02) * (1.0 - this.chainFall);
        var chainRight2: HSprite = this.chainRight;
        chainRight2.posChanged = true;
        @:bypassAccessor chainRight2.scaleX = 1.0 + (this.originX - (this.cx + this.xr) * 24.0) * 0.02;
        var chainRight3: HSprite = this.chainRight;
        chainRight3.posChanged = true;
        @:bypassAccessor chainRight3.scaleY = (1.0 + (this.originY - (this.cy + this.yr) * 24.0) * 0.02) * (1.0 - this.chainFall);
        if (!this.isOpen) {
            var ctlRays = this.godRays; ctlRays.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (this.isOpen && this.godRays.a > 0.0) {
                godRays = this.godRays;
                godRays.a *= 0.99;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        this.dir = 1;
        super.fixedUpdate();
        var flag: Bool;
        if (!this.cd.has("announce")) {
            var gameHero: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero.cy + gameHero.yr - roundtripScale * gameHero.hei);
                distSq = dx * dx + centerY * centerY;
            }
            flag = distSq <= 169.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var gameHero2: en.Hero = this._level.game.hero;
            flag2 = this.sightCheck(gameHero2);
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.cd.setS("announce", 99999.0, false);
            this._level.game.log.text(Lang.t._("Trésor maudit découvert"), 16777215, Assets.ui.getTile("chestCurse"), 0.6);
            if (this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
                new tool.vote.DoOrDont(Lang.t._("Un coffre maudit a été trouvé !"));
            }
            Audio.ME.playJingle(hxd.Res.sfx.gpfeedback.prison_chestroom1);
        }
        var gameHero3: en.Hero = this._level.game.hero;
        var distSq: Float;
        if (gameHero3 == null) {
            distSq = 99999.0;
        } else {
            var roundtripScale:Float = 0.020833333333333332;
            var dx: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
            distSq = dx * dx + centerY * centerY;
        }
        var flag18: Bool;
        if (distSq <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            flag18 = this.sightCheck(gameHero4);
        } else {
            flag18 = false;
        }
        if (flag18 && !this.isFocused && !this.isOpen) {
            this._level.viewport.tweenZoom(1.25, 500.0);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            var distSq: Float;
            if (gameHero5 == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var centerY: Float = this.cy + this.yr - roundtripScale * this.hei - (gameHero5.cy + gameHero5.yr - roundtripScale * gameHero5.hei);
                distSq = dx * dx + centerY * centerY;
            }
            var flag35: Bool;
            if (!(100.0 < distSq)) {
                var gameHero6: en.Hero = this._level.game.hero;
                var flag36: Bool;
                flag36 = this.sightCheck(gameHero6);
                flag35 = !flag36;
            } else {
                flag35 = true;
            }
            if (flag35 && this.isFocused) {
                this._level.viewport.tweenZoom(1.0, 500.0);
                this.isFocused = false;
            }
        }
        if (this.talkId < this.talks.length && this.isFocused && !this.cd.has("talk")) {
            this.cd.setS("talk", (4.3 + Math.random() * 0.2999999999999998), false);
            var talk: String = this.talks[this.talkId++];
            this.sayAside(talk);
        }
    }

    public override function onAttackMissedEarly(atk: tool.atk.AttackData): Void {
        var atkSource: Entity = atk.source;
        if (Std.downcast(atkSource, en.mob.S_Cat) != null && !this.cd.hasSetS("lastCatReact", 8.0, false)) {
            this.cd.setS("talk", (4.3 + Math.random() * 0.2999999999999998), false);
            this.sayAside(this.catReacts[Std.random(this.catReacts.length)]);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CursedChest.__eclids;
    }
}
