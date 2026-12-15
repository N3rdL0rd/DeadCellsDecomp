// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import shader.NormalMap;
import tool.Cooldown.Weapon;
import en.Active;
import UserStats;
class CursedChest extends en.Interactive {
    public static var __eclids: Array<Int> = [9101, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.CursedChest);

    public var isOpen: Bool;
    public var opener: en.Hero;
    public var contents: Array<tool.InventItem>;
    public var popDir: Int;
    public var popIdx: Int;
    public var originX: Float;
    public var originY: Float;
    public var chainFall: Float;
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
    public var talkId: Int;
    public var isFocused: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, items: Array<tool.InventItem>) {
        this.talkId = 0;
        this.chainFall = 0.0;
        this.isOpen = false;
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
        var var129: LevelMap;
        var pivot13: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var137: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var576: LibGroup;
        var var142: FrameData;
        super.initGfx();
        var var3: hl.NativeArray<String> = new hl.NativeArray<String>(9);
        var langT: GetText = Lang.t;
        var3[0] = GetText.inlineL113(langT, "Hé ! Vous là ! Ouvrez moi !", null);
        var langT2: GetText = Lang.t;
        var3[1] = GetText.inlineL113(langT2, "J'ai été TRÈS vilain.", null);
        var langT3: GetText = Lang.t;
        var3[2] = GetText.inlineL113(langT3, "Ouvrez moi FORT !", null);
        var langT4: GetText = Lang.t;
        var3[3] = GetText.inlineL113(langT4, "Je suis un vilain coffre qui mérite d'être puni...", null);
        var langT5: GetText = Lang.t;
        var3[4] = GetText.inlineL113(langT5, "Hmmm... J'ai tant à vous donner...", null);
        var langT6: GetText = Lang.t;
        var3[5] = GetText.inlineL113(langT6, "Je suis un coffre très cachotier vous savez.", null);
        var langT7: GetText = Lang.t;
        var3[6] = GetText.inlineL113(langT7, "Vous ne voulez pas voir ce que je vous réserve ?", null);
        var langT8: GetText = Lang.t;
        var3[7] = GetText.inlineL113(langT8, "Allez... Je mérite bien une petite fessée...", null);
        var langT9: GetText = Lang.t;
        var3[8] = GetText.inlineL113(langT9, "MAIS FRAPPEZ MOI BON SANG !!", null);
        this.talks = cast hl.types.ArrayObj.alloc(var3);
        var var188: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var langT10: GetText = Lang.t;
        var188[0] = GetText.inlineL113(langT10, "DLCP_CURSEDCHEST_REACT_CAT_1", null);
        var langT11: GetText = Lang.t;
        var188[1] = GetText.inlineL113(langT11, "DLCP_CURSEDCHEST_REACT_CAT_2", null);
        var langT12: GetText = Lang.t;
        var188[2] = GetText.inlineL113(langT12, "DLCP_CURSEDCHEST_REACT_CAT_3", null);
        this.catReacts = cast hl.types.ArrayObj.alloc(var188);
        var var10: Null<Int> = 0;
        var var12: Null<Float> = 0.5;
        var var13: Null<Float> = cast 1;
        if (var13 == null) {
            var13 = 0.0;
        }
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var10 == null) {
            var10 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "chestRockBack", var10, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var12, Float);
        pivot2.centerFactorY = cast(var13, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.rockBack = hSprite;
        this._level.scroller.addChildAt(this.rockBack, Const.DP_ROOM_BACK);
        this.rockBack.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockBack, "MainBackWalls");
        (cast this.rockBack.addShader(new NormalMap(this.rockBack.lib.getNormalMapFromSprite(this.rockBack))) : NormalMap);
        var var221: Null<Int> = 0;
        var var223: Null<Float> = cast 0;
        var var39: Null<Float> = cast 1;
        if (var39 == null) {
            var39 = 0.0;
        }
        if (var223 == null) {
            var223 = 0.0;
        }
        if (var221 == null) {
            var221 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "chestChainLeft", var221, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var223, Float);
        pivot3.centerFactorY = cast(var39, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.chainLeft = hSprite2;
        this._level.scroller.addChildAt(this.chainLeft, Const.DP_ROOM_BACK);
        var chainLeft2: HSprite = this.chainLeft;
        chainLeft2.posChanged = true;
        chainLeft2.x = (this.cx + this.xr) * 24.0 - 85.0;
        chainLeft2.posChanged = true;
        chainLeft2.y = (this.cy + this.yr) * 24.0;
        super.initSprite(Assets.common, "chestBot", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        var var264: Null<Int> = 0;
        var var266: Null<Float> = 0.5;
        var var268: Null<Float> = cast 1;
        if (var268 == null) {
            var268 = 0.0;
        }
        if (var266 == null) {
            var266 = 0.0;
        }
        if (var264 == null) {
            var264 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.common, "chestTop", var264, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var266, Float);
        pivot4.centerFactorY = cast(var268, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.top = hSprite3;
        this._level.scroller.addChildAt(this.top, Const.DP_ROOM_BACK);
        var var288: Null<Int> = 0;
        var var290: Null<Float> = cast 1;
        var var53: Null<Float> = cast 1;
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var290 == null) {
            var290 = 0.0;
        }
        if (var288 == null) {
            var288 = 0;
        }
        var hSprite4: HSprite = new HSprite(Assets.common, "chestChainRight", var288, null);
        if (null != null) {
            null.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var290, Float);
        pivot5.centerFactorY = cast(var53, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (null != null) {
            hSprite4.smooth = null;
        }
        this.chainRight = hSprite4;
        this._level.scroller.addChildAt(this.chainRight, Const.DP_ROOM_BACK);
        var chainRight2: HSprite = this.chainRight;
        chainRight2.posChanged = true;
        chainRight2.x = (this.cx + this.xr) * 24.0 + 80.0;
        chainRight2.posChanged = true;
        chainRight2.y = (this.cy + this.yr) * 24.0;
        var var319: Null<Int> = 0;
        var var321: Null<Float> = 0.5;
        var var61: Null<Float> = cast 0;
        if (var61 == null) {
            var61 = 0.0;
        }
        if (var321 == null) {
            var321 = 0.0;
        }
        if (var319 == null) {
            var319 = 0;
        }
        var hSprite5: HSprite = new HSprite(Assets.common, "chestHeadBot", var319, null);
        if (null != null) {
            null.addChild(hSprite5);
        }
        var pivot6: SpritePivot = hSprite5.pivot;
        pivot6.centerFactorX = cast(var321, Float);
        pivot6.centerFactorY = cast(var61, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (null != null) {
            hSprite5.smooth = null;
        }
        this.headBot = hSprite5;
        this._level.scroller.addChildAt(this.headBot, Const.DP_ROOM_BACK);
        var var340: Null<Int> = 0;
        var var342: Null<Float> = 0.5;
        var var67: Null<Float> = cast 1;
        if (var67 == null) {
            var67 = 0.0;
        }
        if (var342 == null) {
            var342 = 0.0;
        }
        if (var340 == null) {
            var340 = 0;
        }
        var hSprite6: HSprite = new HSprite(Assets.common, "chestHeadTop", var340, null);
        if (null != null) {
            null.addChild(hSprite6);
        }
        var pivot7: SpritePivot = hSprite6.pivot;
        pivot7.centerFactorX = cast(var342, Float);
        pivot7.centerFactorY = cast(var67, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (null != null) {
            hSprite6.smooth = null;
        }
        this.headTop = hSprite6;
        this._level.scroller.addChildAt(this.headTop, Const.DP_ROOM_BACK);
        var var361: Null<Int> = 0;
        var var363: Null<Float> = 0.5;
        var var74: Null<Float> = 0.5;
        if (var74 == null) {
            var74 = 0.0;
        }
        if (var363 == null) {
            var363 = 0.0;
        }
        if (var361 == null) {
            var361 = 0;
        }
        var hSprite7: HSprite = new HSprite(Assets.common, "chestHeadSurprised", var361, null);
        if (null != null) {
            null.addChild(hSprite7);
        }
        var pivot8: SpritePivot = hSprite7.pivot;
        pivot8.centerFactorX = cast(var363, Float);
        pivot8.centerFactorY = cast(var74, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        if (null != null) {
            hSprite7.smooth = null;
        }
        this.headSurprise = hSprite7;
        this._level.scroller.addChildAt(this.headSurprise, Const.DP_ROOM_BACK);
        this.headSurprise.set_visible(false);
        var var385: Null<Int> = 0;
        var var387: Null<Float> = 0.5;
        var var81: Null<Float> = 0.5;
        if (var81 == null) {
            var81 = 0.0;
        }
        if (var387 == null) {
            var387 = 0.0;
        }
        if (var385 == null) {
            var385 = 0;
        }
        var hSprite8: HSprite = new HSprite(Assets.common, "chestHeadEye", var385, null);
        if (null != null) {
            null.addChild(hSprite8);
        }
        var pivot9: SpritePivot = hSprite8.pivot;
        pivot9.centerFactorX = cast(var387, Float);
        pivot9.centerFactorY = cast(var81, Float);
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        if (null != null) {
            hSprite8.smooth = null;
        }
        this.eye0 = hSprite8;
        this.eye0.set_colorAdd(new h3d.Vector(153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 255.0 * 0.00392156862745098));
        var eye02: HSprite = this.eye0;
        var headX: Float = this.get_headX();
        var headY: Float = this.get_headY();
        eye02.posChanged = true;
        eye02.x = headX;
        eye02.posChanged = true;
        eye02.y = headY;
        this._level.scroller.addChildAt(this.eye0, Const.DP_ROOM_BACK);
        var var414: Null<Int> = 0;
        var var416: Null<Float> = 0.5;
        var var99: Null<Float> = 0.5;
        if (var99 == null) {
            var99 = 0.0;
        }
        if (var416 == null) {
            var416 = 0.0;
        }
        if (var414 == null) {
            var414 = 0;
        }
        var hSprite9: HSprite = new HSprite(Assets.common, "chestHeadEye", var414, null);
        if (null != null) {
            null.addChild(hSprite9);
        }
        var pivot10: SpritePivot = hSprite9.pivot;
        pivot10.centerFactorX = cast(var416, Float);
        pivot10.centerFactorY = cast(var99, Float);
        pivot10.usingFactor = true;
        pivot10.isUndefined = false;
        if (null != null) {
            hSprite9.smooth = null;
        }
        this.eye1 = hSprite9;
        this.eye1.set_colorAdd(new h3d.Vector(153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 153.0 * 0.00392156862745098, 255.0 * 0.00392156862745098));
        var eye12: HSprite = this.eye1;
        var headX2: Float = this.get_headX();
        var headY2: Float = this.get_headY();
        eye12.posChanged = true;
        eye12.x = headX2;
        eye12.posChanged = true;
        eye12.y = headY2;
        this._level.scroller.addChildAt(this.eye1, Const.DP_ROOM_BACK);
        var var447: Null<Int> = 0;
        var var449: Null<Float> = 0.5;
        var var111: Null<Float> = cast 1;
        if (var111 == null) {
            var111 = 0.0;
        }
        if (var449 == null) {
            var449 = 0.0;
        }
        if (var447 == null) {
            var447 = 0;
        }
        var hSprite10: HSprite = new HSprite(Assets.common, "chestRockFront", var447, null);
        if (null != null) {
            null.addChild(hSprite10);
        }
        var pivot11: SpritePivot = hSprite10.pivot;
        pivot11.centerFactorX = cast(var449, Float);
        pivot11.centerFactorY = cast(var111, Float);
        pivot11.usingFactor = true;
        pivot11.isUndefined = false;
        if (null != null) {
            hSprite10.smooth = null;
        }
        this.rockFront = hSprite10;
        this._level.scroller.addChildAt(this.rockFront, Const.DP_ROOM_BACK);
        this.rockFront.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.rockFront, "MainProps");
        (cast this.rockFront.addShader(new NormalMap(this.rockFront.lib.getNormalMapFromSprite(this.rockFront))) : NormalMap);
        var rockBack2: HSprite = this.rockBack;
        rockBack2.posChanged = true;
        rockBack2.x = (this.cx + this.xr) * 24.0;
        rockBack2.posChanged = true;
        rockBack2.y = (this.cy + this.yr) * 24.0;
        var rockFront2: HSprite = this.rockFront;
        rockFront2.posChanged = true;
        rockFront2.x = (this.cx + this.xr) * 24.0;
        rockFront2.posChanged = true;
        rockFront2.y = (this.cy + this.yr) * 24.0;
        var assetsFx: SpriteLib = Assets.fx;
        var fxMidAddSb: HSpriteBatch = this._level.fx.midAddSb;
        var var512: Null<Int> = 0;
        var var514: Null<Float> = 0.5;
        var var120: Null<Float> = cast 0;
        if (var120 == null) {
            var120 = 0.0;
        }
        if (var514 == null) {
            var514 = 0.0;
        }
        if (var512 == null) {
            var512 = 0;
        }
        if (fxMidAddSb.tile.isDisposed() && assetsFx.pages.length == 1) {
            fxMidAddSb.tile.setTexture(assetsFx.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(fxMidAddSb, assetsFx, "treasureGodRay", var512);
        var pivot12: SpritePivot = hSpriteBE.pivot;
        pivot12.centerFactorX = cast(var514, Float);
        pivot12.centerFactorY = cast(var120, Float);
        pivot12.usingFactor = true;
        pivot12.isUndefined = false;
        hSpriteBE.updateTile();
        this.godRays = hSpriteBE;
        var headX3: Float = this.get_headX();
        this.godRays.x = headX3 + 10.0;
        if (this._level == null) {
            var129 = null;
        } else {
            var129 = this._level.map;
        }
        var var542: Float = var129.getCeilY(this.cx, this.cy, null, null) - 1.5;
        this.godRays.y = var542 * 24.0;
        this.godRays.a = 1.0;
        if (this.isOpen) {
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
                    pivot13 = spr2.pivot;
                    pivot13.centerFactorX = spr2.lib.defaultCenterX;
                    pivot13.centerFactorY = spr2.lib.defaultCenterY;
                    pivot13.usingFactor = true;
                    pivot13.isUndefined = false;
                }
            }
            if (spr2.groupName != "chestOpen") {
                spr2.groupName = "chestOpen";
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var137 = lib3.currentGroup;
                } else {
                    var137 = lib3.groups.get(groupName2);
                }
                spr2.group = var137;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var576 = lib2.currentGroup;
                } else {
                    var576 = lib2.groups.get(groupName3);
                }
                if (var576 == null) {
                    var142 = null;
                } else {
                    var142 = var576.frames[0];
                }
                spr2.frameData = var142;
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
    }

    public override function get_headX(): Float {
        return (this.cx + this.xr) * 24.0 - 8.0;
    }

    public override function get_headY(): Float {
        return (this.cy + this.yr) * 24.0 - 37.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var rockFront2: HSprite = this.rockFront;
        if (rockFront2 != null && rockFront2.parent != null) {
            rockFront2.parent.removeChild(rockFront2);
        }
        var rockBack2: HSprite = this.rockBack;
        if (rockBack2 != null && rockBack2.parent != null) {
            rockBack2.parent.removeChild(rockBack2);
        }
        var top2: HSprite = this.top;
        if (top2 != null && top2.parent != null) {
            top2.parent.removeChild(top2);
        }
        var headTop2: HSprite = this.headTop;
        if (headTop2 != null && headTop2.parent != null) {
            headTop2.parent.removeChild(headTop2);
        }
        var headBot2: HSprite = this.headBot;
        if (headBot2 != null && headBot2.parent != null) {
            headBot2.parent.removeChild(headBot2);
        }
        var eye02: HSprite = this.eye0;
        if (eye02 != null && eye02.parent != null) {
            eye02.parent.removeChild(eye02);
        }
        var eye12: HSprite = this.eye1;
        if (eye12 != null && eye12.parent != null) {
            eye12.parent.removeChild(eye12);
        }
        var chainLeft2: HSprite = this.chainLeft;
        if (chainLeft2 != null && chainLeft2.parent != null) {
            chainLeft2.parent.removeChild(chainLeft2);
        }
        var chainRight2: HSprite = this.chainRight;
        if (chainRight2 != null && chainRight2.parent != null) {
            chainRight2.parent.removeChild(chainRight2);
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
        var cdInst: tool.Cooldown.CdInst;
        this.opener = by;
        super.closeSay();
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1115684864);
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
                    cdInst = new tool.Cooldown.CdInst(1115684864, var20);
                    cd2.fastCheck.set(1115684864, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        new cine.CursedTreasureOpening(by, this);
    }

    public function reveal(by: en.Hero): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var pivot2: SpritePivot;
        var var41: LibGroup;
        var var200: LibGroup;
        var var46: FrameData;
        var var55: LevelMap;
        var var259: Bool;
        if (this.isOpen) {
            return;
        }
        this._level.game.addScore(this, Std.int(cast 5));
        this.isOpen = true;
        super.set_targetable(false);
        this.baseWeight = 0.0;
        this.popDir = -1;
        this.dx = -this.popDir * 0.1;
        this.dy = -0.1;
        HUD.ME.minimap.stopTracking(this);
        var var13: Null<Float> = 0.3;
        var var14: Null<Float> = 0.6;
        if (var14 == null) {
            var14 = 0.1;
        }
        if (var13 == null) {
            var13 = 0.35;
        }
        this._level.fx.customMask(8936388, cast(var13, Float), 0.04, cast(var14, Float), cast(var14, Float) * 1.5, null);
        var cd2: tool.Cooldown = this.cd;
        var var95: Float = Math.ffloor(1.6 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(855638016);
        if (get2 == null || var95 >= get2.frames || !false) {
            if (var95 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var95;
                } else {
                    cdInst = new tool.Cooldown.CdInst(855638016, var95);
                    cd2.fastCheck.set(855638016, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.delayer.addS(null, () -> FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 49151, 240.0, cast 1, cast 2, null), 0.2);
        this.popIdx = 0;
        var cd3: tool.Cooldown = this.cd;
        var var121: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(859832320);
        if (get3 == null || var121 >= get3.frames || !false) {
            if (var121 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var121;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(859832320, var121);
                    cd3.fastCheck.set(859832320, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        var cd4: tool.Cooldown = this.cd;
        var var150: Float = Math.ffloor(1.9 * this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(1191182336);
        if (get4 == null || var150 >= get4.frames || !false) {
            if (var150 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd4.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd4.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var150;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(1191182336, var150);
                    cd4.fastCheck.set(1191182336, cdInst3);
                    cd4.cdList.push(cdInst3);
                }
            }
        }
        var userUserStats: UserStats = this._level.game.user.userStats;
        userUserStats.cursedChestOpened++;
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
        if (spr2.groupName != "chestOpen") {
            spr2.groupName = "chestOpen";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var41 = lib3.currentGroup;
            } else {
                var41 = lib3.groups.get(groupName2);
            }
            spr2.group = var41;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var200 = lib2.currentGroup;
            } else {
                var200 = lib2.groups.get(groupName3);
            }
            if (var200 == null) {
                var46 = null;
            } else {
                var46 = var200.frames[0];
            }
            spr2.frameData = var46;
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
        this.top.set_visible(this.eye0.set_visible(this.eye1.set_visible(false)));
        this.headSurprise.set_visible(this.headTop.set_visible(this.headBot.set_visible(false)));
        if (this._level == null) {
            var55 = null;
        } else {
            var55 = this._level.map;
        }
        var var58: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var55.infos.flagsProps;
        if (null != null) {
            var259 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var259 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var58 != null) {
                    var259 = infosFlagsProps.gameplayFlags & 1 << cast(var58, Int) != 0;
                } else {
                    if (null != null) {
                        var259 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var259 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var259 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var55.infos.group != 3 && var55.infos.group != 1) {
            var var295: Null<Bool> = true;
            if (var295 == null) {
                var295 = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx - 5, this.cy, cast 9, var295)).init();
        }
    }

    public function gagS(t: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(5.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1186988032);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1186988032, var21);
                    cd2.fastCheck.set(1186988032, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var42: Float = Math.ffloor(t * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1189085184);
        if (get3 == null || var42 >= get3.frames || !false) {
            if (var42 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var42;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1189085184, var42);
                    cd3.fastCheck.set(1189085184, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.headSurprise.set_visible(true);
        this.headTop.set_visible(this.headBot.set_visible(false));
        var eye02: HSprite = this.eye0;
        eye02.posChanged = true;
        eye02.scaleX *= 3.0;
        eye02.posChanged = true;
        eye02.scaleY *= 3.0;
        var eye12: HSprite = this.eye1;
        eye12.posChanged = true;
        eye12.scaleX *= 2.0;
        eye12.posChanged = true;
        eye12.scaleY *= 2.0;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var var84: Int;
        var cKind: tool.InventItemKind;
        var var21: String = "";
        var e: en.loot.GenericCell;
        var e1: en.inter.ItemDrop;
        var var148: Float;
        var var35: Null<Float>;
        var var157: Int;
        var var163: Float;
        var cd2: tool.Cooldown;
        var var185: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var viewport2: Viewport;
        var tw2: Tweenie;
        var var49: (Void -> Dynamic);
        var var50: (Void -> Float);
        var var51: ((Dynamic) -> Void);
        var var52: ((Float) -> Void);
        super.onCooldownEnd(k, idx);
        switch (k) {
            case "curse":
                var gameHero: en.Hero = this._level.game.hero;
                if (this._level.game.data.cgData != null && this._level.game.data.cgData.cursedChestNumCurse >= 0) {
                    var84 = this._level.game.data.cgData.cursedChestNumCurse;
                } else {
                    var84 = Std.int(cast 10);
                }
                gameHero.curse(var84, null);
            case "dropContent":
                var c: tool.InventItem = this.contents.shift();
                if (c != null) {
                    cKind = c.kind;
                    switch (cKind) {
                        case Weapon(enumParam202):
                            var21 = enumParam202;
                        case Active(enumParam203):
                            var21 = enumParam203;
                        case Talisman(enumParam204):
                            var21 = enumParam204;
                        case BagItem(enumParam205):
                            var21 = enumParam205;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam206):
                            var21 = enumParam206;
                        case PreciousLoot(enumParam207):
                            var21 = enumParam207;
                        case Meta(enumParam208):
                            var21 = enumParam208;
                        case Perk(enumParam209):
                            var21 = enumParam209;
                        case Skin(enumParam210):
                            var21 = enumParam210;
                        case Head(enumParam211):
                            var21 = enumParam211;
                        case Aspect(enumParam212):
                            var21 = enumParam212;
                        case BossRushStatueUnlock(enumParam213):
                            var21 = enumParam213;
                    }
                    if (var21 == "Cell") {
                        e = new en.loot.GenericCell(this._level, this.cx, this.cy - 1, true, 0.75 + Math.random() * 0.25, null);
                        e.init();
                        e.dx = Math.random() * 0.5 * (Std.random(2) * 2 - 1);
                        e.dy = -(0.3 + Math.random() * 0.3);
                    } else {
                        e1 = new en.inter.ItemDrop(this._level, this.cx, this.cy - 1, c, this.popIdx == 0, false);
                        e1.init();
                        e1.setPosPixel((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0 - 30.0);
                        e1.dy = -0.15;
                        var148 = (this.popIdx == 0 ? 1.0 : 0.1);
                        if (this.popIdx == 0) {
                            var35 = cast 0;
                        } else {
                            var157 = ((this.popIdx : Int) % 2 == 0 ? 1 : -1);
                            var163 = this.popIdx * (0.02 + Math.random() * 0.030000000000000002);
                            var35 = var157 * (0.35 + var163);
                        }
                        e1.floatForS(var148, var35, -(0.07 + Math.random() * 0.04999999999999999));
                        e1.hitDistort = 1.0;
                        e1.onDropAsLoot();
                        this.popIdx++;
                    }
                }
                if (this.contents.length > 0) {
                    cd2 = this.cd;
                    var185 = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(859832320);
                    if (get2 == null || var185 >= get2.frames || !false) {
                        if (var185 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var185;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(859832320, var185);
                                cd2.fastCheck.set(859832320, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                } else {
                    viewport2 = this._level.viewport;
                    tw2 = viewport2.tw;
                    var49 = () -> viewport2.zoom;
                    if (var49 == null) {
                        var50 = null;
                    } else {
                        var50 = () -> cast(var49(), Float);
                    }
                    var51 = (var1) -> viewport2.set_zoom(cast(var1, Float));
                    var52 = var51;
                    tw2.create_(var50, var52, null, 1.0, null, 500.0).update(viewport2.updateSizes);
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
        e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
    }

    public override function postUpdate(): Void {
        var var17: Bool;
        var var82: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var125: Bool;
        var var130: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var150: Bool;
        var var195: Float;
        var var205: Float;
        var var216: Float;
        var cd5: tool.Cooldown;
        var var239: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var get5: tool.Cooldown.CdInst;
        var var264: Float;
        var var30: Bool;
        var cd6: tool.Cooldown;
        var var278: Float;
        var get6: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var34: Bool;
        var var321: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst5: tool.Cooldown.CdInst;
        var cd3: tool.Cooldown;
        var var352: Float;
        var get8: tool.Cooldown.CdInst;
        var cdInst6: tool.Cooldown.CdInst;
        var top3: HSprite;
        var y2: Float;
        var random2: Float;
        var headBot2: HSprite;
        var headX2: Float;
        var var414: Float;
        var headBot3: HSprite;
        var var432: Float;
        var headBot4: HSprite;
        var headX3: Float;
        var headBot5: HSprite;
        var var451: Float;
        var headBot6: HSprite;
        var var462: Float;
        var headBot7: HSprite;
        var headX4: Float;
        var var468: Float;
        var headBot8: HSprite;
        var var486: Float;
        var ey: Int;
        var var547: LevelMap;
        var var550: LevelMap;
        var cx2: Int;
        var var553: Int;
        var yr2: Float;
        var var40: LevelMap;
        var var47: Bool;
        var var579: LevelMap;
        var var581: Int;
        var var582: Int;
        var cd8: tool.Cooldown;
        var var604: Float;
        var var51: Bool;
        var var611: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst7: tool.Cooldown.CdInst;
        var var631: Bool;
        var cd9: tool.Cooldown;
        var var641: Float;
        var var645: Bool;
        var var650: Float;
        var get10: tool.Cooldown.CdInst;
        var cdInst8: tool.Cooldown.CdInst;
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
        var godRays2: HSpriteBE;
        var godRaysA: Float;
        super.postUpdate();
        if (!this.isOpen) {
            this._level.fx.bigChestDust((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this._level.map.getCeilY(this.cx, this.cy, null, null) * 24, 16762368);
            var cd2: tool.Cooldown = this.cd;
            var var76: Float = (0.1 + Math.random() * 0.1) * this.cd.baseFps;
            if (cd2.fastCheck.exists(146800640)) {
                var17 = true;
            } else {
                var82 = Math.ffloor(var76 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(146800640);
                if (get2 == null || var82 >= get2.frames || !false) {
                    if (var82 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var82;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(146800640, var82);
                            cd2.fastCheck.set(146800640, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            if (!var17) {
                this._level.fx.bigChestShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 80.4, 62.400000000000006);
            }
        }
        if (this.cd.fastCheck.exists(855638016)) {
            var cd4: tool.Cooldown = this.cd;
            var var121: Float = 0.06 * this.cd.baseFps;
            if (cd4.fastCheck.exists(910163968)) {
                var125 = true;
            } else {
                var130 = Math.ffloor(var121 * 1000.0) / 1000.0;
                get3 = cd4.fastCheck.get(910163968);
                if (get3 == null || var130 >= get3.frames || !false) {
                    if (var130 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd4.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd4.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var130;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(910163968, var130);
                            cd4.fastCheck.set(910163968, cdInst2);
                            cd4.cdList.push(cdInst2);
                        }
                    }
                }
                var125 = false;
            }
            var150 = !var125;
        } else {
            var150 = false;
        }
        if (var150) {
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 35.0, 64.80000000000001, 391826);
            this._level.fx.chestOpenShine((this.cx + this.xr) * 24.0 - 14.0, (this.cy + this.yr) * 24.0 - 34.0, 72.0, 8936388);
        }
        if (!this.isOpen) {
            var h: en.Hero = this._level.game.hero;
            if (h == null) {
                var195 = 99999.0;
            } else {
                var205 = this.cx + this.xr - (h.cx + h.xr);
                var216 = this.cy + this.yr - 0.020833333333333332 * this.hei - (h.cy + h.yr - 0.020833333333333332 * h.hei);
                var195 = var205 * var205 + var216 * var216;
            }
            var afraid: Bool = var195 <= 49.0 && !this.cd.fastCheck.exists(1186988032);
            if (afraid) {
                if (!this.cd.fastCheck.exists(1193279488)) {
                    this._level.fx.wakeUp(this);
                }
                cd5 = this.cd;
                var239 = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get4 = cd5.fastCheck.get(1193279488);
                if (get4 == null || var239 >= get4.frames || !false) {
                    if (var239 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd5.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd5.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var239;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1193279488, var239);
                            cd5.fastCheck.set(1193279488, cdInst3);
                            cd5.cdList.push(cdInst3);
                        }
                    }
                }
            }
            if (!afraid) {
                get5 = this.cd.fastCheck.get(1193279488);
                if (get5 == null) {
                    var264 = 0.0;
                } else {
                    var264 = get5.frames;
                }
                var30 = var264 / this.cd.baseFps > 2.0;
            } else {
                var30 = false;
            }
            if (var30) {
                cd6 = this.cd;
                var278 = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
                get6 = cd6.fastCheck.get(1193279488);
                if (get6 == null || var278 >= get6.frames || !false) {
                    if (var278 <= 0.0 && get6 != null) {
                        if (get6 != null) {
                            cd6.cdList.remove(get6);
                            get6.frames = 0.0;
                            cd6.fastCheck.remove(get6.k);
                        }
                    } else {
                        if (get6 != null) {
                            get6.frames = var278;
                        } else {
                            cdInst4 = new tool.Cooldown.CdInst(1193279488, var278);
                            cd6.fastCheck.set(1193279488, cdInst4);
                            cd6.cdList.push(cdInst4);
                        }
                    }
                }
            }
            var top2: HSprite = this.top;
            top2.posChanged = true;
            top2.x = this.spr.x;
            top2.posChanged = true;
            top2.y = this.spr.y - 37.0;
            var cd7: tool.Cooldown = this.cd;
            var var313: Float = (0.7 + Math.random() * 0.5) * this.cd.baseFps;
            if (cd7.fastCheck.exists(1195376640)) {
                var34 = true;
            } else {
                var321 = Math.ffloor(var313 * 1000.0) / 1000.0;
                get7 = cd7.fastCheck.get(1195376640);
                if (get7 == null || var321 >= get7.frames || !false) {
                    if (var321 <= 0.0 && get7 != null) {
                        if (get7 != null) {
                            cd7.cdList.remove(get7);
                            get7.frames = 0.0;
                            cd7.fastCheck.remove(get7.k);
                        }
                    } else {
                        if (get7 != null) {
                            get7.frames = var321;
                        } else {
                            cdInst5 = new tool.Cooldown.CdInst(1195376640, var321);
                            cd7.fastCheck.set(1195376640, cdInst5);
                            cd7.cdList.push(cdInst5);
                        }
                    }
                }
                var34 = false;
            }
            if (!var34) {
                cd3 = this.cd;
                var352 = Math.ffloor((0.1 + Math.random() * 0.19999999999999998) * this.cd.baseFps * 1000.0) / 1000.0;
                get8 = cd3.fastCheck.get(1197473792);
                if (get8 == null || var352 >= get8.frames || !false) {
                    if (var352 <= 0.0 && get8 != null) {
                        if (get8 != null) {
                            cd3.cdList.remove(get8);
                            get8.frames = 0.0;
                            cd3.fastCheck.remove(get8.k);
                        }
                    } else {
                        if (get8 != null) {
                            get8.frames = var352;
                        } else {
                            cdInst6 = new tool.Cooldown.CdInst(1197473792, var352);
                            cd3.fastCheck.set(1197473792, cdInst6);
                            cd3.cdList.push(cdInst6);
                        }
                    }
                }
            }
            if (this.cd.fastCheck.exists(1197473792)) {
                top3 = this.top;
                y2 = top3.y;
                random2 = Math.random();
                top3.posChanged = true;
                top3.y = y2 - random2;
            }
            var headTop2: HSprite = this.headTop;
            var headX: Float = this.get_headX();
            var var385: Float = this.get_headY() + 3.0;
            var var27: Float = Math.sin(pr.Game.ME.ftime * 0.04);
            headTop2.posChanged = true;
            headTop2.x = headX;
            headTop2.posChanged = true;
            headTop2.y = var385 + 2.0 * var27;
            var headSurprise2: HSprite = this.headSurprise;
            var var396: Float = this.get_headX() + 2.0;
            var var399: Float = this.get_headY() - 8.0;
            headSurprise2.posChanged = true;
            headSurprise2.x = var396;
            headSurprise2.posChanged = true;
            headSurprise2.y = var399;
            this.eye0.set_visible(this.eye1.set_visible(!this.cd.fastCheck.exists(1189085184)));
            if (afraid) {
                headBot2 = this.headBot;
                headX2 = this.get_headX();
                var414 = this.get_headY() - 4.0;
                var27 = Math.cos(pr.Game.ME.ftime * 0.2);
                headBot2.posChanged = true;
                headBot2.x = headX2;
                headBot2.posChanged = true;
                headBot2.y = var414 + 4.0 * var27;
                headBot3 = this.headBot;
                var432 = 0.93 + 0.07 * Math.cos(pr.Game.ME.ftime * 0.2);
                headBot3.posChanged = true;
                headBot3.scaleY = var432;
            } else {
                if (this.cd.fastCheck.exists(1189085184)) {
                    headBot4 = this.headBot;
                    headX3 = this.get_headX();
                    headBot4.posChanged = true;
                    headBot4.x = headX3;
                    headBot5 = this.headBot;
                    var451 = headBot5.y + (this.get_headY() - 16.0 - this.headBot.y) * 0.3;
                    headBot5.posChanged = true;
                    headBot5.y = var451;
                    headBot6 = this.headBot;
                    var462 = 0.97 + 0.03 * Math.sin(pr.Game.ME.ftime * 0.6);
                    headBot6.posChanged = true;
                    headBot6.scaleY = var462;
                } else {
                    headBot7 = this.headBot;
                    headX4 = this.get_headX();
                    var468 = this.get_headY() - 2.0;
                    var27 = Math.cos(pr.Game.ME.ftime * 0.03);
                    headBot7.posChanged = true;
                    headBot7.x = headX4;
                    headBot7.posChanged = true;
                    headBot7.y = var468 + 2.0 * var27;
                    headBot8 = this.headBot;
                    var486 = 0.93 + 0.07 * Math.sin(pr.Game.ME.ftime * 0.045);
                    headBot8.posChanged = true;
                    headBot8.scaleY = var486;
                }
            }
            var var498: Float = ((h.cx + h.xr) * 24.0 - this.headTop.x) / 40.0;
            var ex: Float = (var498 < -1.0 ? -1.0 : (var498 > 1.0 ? 1.0 : var498)) * 2.5;
            var eye02: HSprite = this.eye0;
            eye02.posChanged = true;
            var x2: Float = eye02.x;
            var27 = (this.headTop.x - 10.0 + ex - this.eye0.x) * 0.2;
            eye02.x = x2 + var27;
            var eye12: HSprite = this.eye1;
            eye12.posChanged = true;
            var x3: Float = eye12.x;
            var27 = (this.headTop.x + 4.0 + ex - this.eye1.x) * 0.2;
            eye12.x = x3 + var27;
            if ((h.cy + h.yr) * 24.0 < this.headTop.y - 20.0) {
                ey = -1;
            } else {
                ey = (this.headTop.y + 10.0 < (h.cy + h.yr) * 24.0 - h.hei * 0.5 ? 1 : 0);
            }
            var eye03: HSprite = this.eye0;
            eye03.posChanged = true;
            eye03.y = this.headTop.y - 18.0 + ey;
            var eye13: HSprite = this.eye1;
            eye13.posChanged = true;
            eye13.y = this.eye0.y;
            if (this._level != null) {
                if (this._level == null) {
                    var547 = null;
                } else {
                    var547 = this._level.map;
                }
                if (var547 != null) {
                    if (this._level == null) {
                        var550 = null;
                    } else {
                        var550 = this._level.map;
                    }
                    cx2 = this.cx;
                    var553 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var550.wid || var553 < 0 || var553 >= var550.hei || var550.collisions[cx2 + var553 * var550.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var40 = null;
                        } else {
                            var40 = this._level.map;
                        }
                        var27 = var40.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var27 && this.dy == 0.0) {
                            var47 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var579 = null;
                                } else {
                                    var579 = this._level.map;
                                }
                                var581 = this.cx;
                                var582 = this.cy;
                                var47 = var581 >= 0 && var581 < var579.wid && var582 >= 0 && var582 < var579.hei && var579.collisions[var581 + var582 * var579.wid] & 512 != 0;
                            } else {
                                var47 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var579 = null;
                            } else {
                                var579 = this._level.map;
                            }
                            var581 = this.cx;
                            var582 = this.cy;
                            var47 = var581 >= 0 && var581 < var579.wid && var582 >= 0 && var582 < var579.hei && var579.collisions[var581 + var582 * var579.wid] & 512 != 0;
                        } else {
                            var47 = false;
                        }
                    }
                } else {
                    var47 = false;
                }
            } else {
                var47 = false;
            }
            if (var47 && afraid) {
                cd8 = this.cd;
                var604 = (0.1 + Math.random() * 0.19999999999999998) * this.cd.baseFps;
                if (cd8.fastCheck.exists(140509184)) {
                    var51 = true;
                } else {
                    var611 = Math.ffloor(var604 * 1000.0) / 1000.0;
                    get9 = cd8.fastCheck.get(140509184);
                    if (get9 == null || var611 >= get9.frames || !false) {
                        if (var611 <= 0.0 && get9 != null) {
                            if (get9 != null) {
                                cd8.cdList.remove(get9);
                                get9.frames = 0.0;
                                cd8.fastCheck.remove(get9.k);
                            }
                        } else {
                            if (get9 != null) {
                                get9.frames = var611;
                            } else {
                                cdInst7 = new tool.Cooldown.CdInst(140509184, var611);
                                cd8.fastCheck.set(140509184, cdInst7);
                                cd8.cdList.push(cdInst7);
                            }
                        }
                    }
                    var51 = false;
                }
                var631 = !var51;
            } else {
                var631 = false;
            }
            if (var631) {
                cd9 = this.cd;
                var641 = (0.2 + Math.random() * 0.39999999999999997) * this.cd.baseFps;
                if (cd9.fastCheck.exists(1199570944)) {
                    var645 = true;
                } else {
                    var650 = Math.ffloor(var641 * 1000.0) / 1000.0;
                    get10 = cd9.fastCheck.get(1199570944);
                    if (get10 == null || var650 >= get10.frames || !false) {
                        if (var650 <= 0.0 && get10 != null) {
                            if (get10 != null) {
                                cd9.cdList.remove(get10);
                                get10.frames = 0.0;
                                cd9.fastCheck.remove(get10.k);
                            }
                        } else {
                            if (get10 != null) {
                                get10.frames = var650;
                            } else {
                                cdInst8 = new tool.Cooldown.CdInst(1199570944, var650);
                                cd9.fastCheck.set(1199570944, cdInst8);
                                cd9.cdList.push(cdInst8);
                            }
                        }
                    }
                    var645 = false;
                }
                if (!var645) {
                    this.dx = Math.random() * 0.04 * (this.originX < (this.cx + this.xr) * 24.0 ? -1 : 1);
                }
                this.dy = -(0.12 + Math.random() * 0.08000000000000002);
            }
            if (this.cd.fastCheck.exists(1186988032)) {
                ox = Math.random() * (Std.random(2) * 2 - 1);
                oy = Math.random() * (Std.random(2) * 2 - 1);
                spr2 = this.spr;
                spr2.posChanged = true;
                spr2.x += ox;
                spr3 = this.spr;
                spr3.posChanged = true;
                spr3.y += oy;
                top4 = this.top;
                top4.posChanged = true;
                top4.x += ox;
                top5 = this.top;
                top5.posChanged = true;
                top5.y += oy;
                eye04 = this.eye0;
                eye04.posChanged = true;
                eye04.x += ox;
                eye05 = this.eye0;
                eye05.posChanged = true;
                eye05.y += oy;
                eye14 = this.eye1;
                eye14.posChanged = true;
                eye14.x += ox;
                eye15 = this.eye1;
                eye15.posChanged = true;
                eye15.y += oy;
                headTop3 = this.headTop;
                headTop3.posChanged = true;
                headTop3.x += ox;
                headTop4 = this.headTop;
                headTop4.posChanged = true;
                headTop4.y += oy;
                headBot9 = this.headBot;
                headBot9.posChanged = true;
                headBot9.x += ox;
                headBot10 = this.headBot;
                headBot10.posChanged = true;
                headBot10.y += oy;
            }
        }
        var chainLeft2: HSprite = this.chainLeft;
        chainLeft2.posChanged = true;
        chainLeft2.scaleX = 1.0 - (this.originX - (this.cx + this.xr) * 24.0) * 0.02;
        var chainLeft3: HSprite = this.chainLeft;
        chainLeft3.posChanged = true;
        chainLeft3.scaleY = (1.0 + (this.originY - (this.cy + this.yr) * 24.0) * 0.02) * (1.0 - this.chainFall);
        var chainRight2: HSprite = this.chainRight;
        chainRight2.posChanged = true;
        chainRight2.scaleX = 1.0 + (this.originX - (this.cx + this.xr) * 24.0) * 0.02;
        var chainRight3: HSprite = this.chainRight;
        chainRight3.posChanged = true;
        chainRight3.scaleY = (1.0 + (this.originY - (this.cy + this.yr) * 24.0) * 0.02) * (1.0 - this.chainFall);
        if (!this.isOpen) {
            this.godRays.a = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.03);
        } else {
            if (this.isOpen && this.godRays.a > 0.0) {
                godRays2 = this.godRays;
                godRays2.a *= 0.99;
                godRaysA = this.godRays.a;
                if (godRaysA <= 0.02) {
                    this.godRays.a = 0.0;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var13: Float;
        var var126: Float;
        var var139: Float;
        var var20: Bool;
        var var27: Bool;
        var var26: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var176: Bool;
        var var185: Int;
        var var198: Int;
        var var207: Int;
        var var220: Int;
        var var221: Int;
        var var36: Int;
        var var37: Int;
        var var38: Int;
        var var223: LevelMap;
        var var29: LevelMap;
        var var44: Bool;
        var var309: LevelMap;
        var var311: Int;
        var var314: Int;
        var var47: Bool;
        var var48: SpotFlags;
        var var319: Int;
        var var325: LevelMap;
        var var42: LevelMap;
        var var51: Bool;
        var var416: LevelMap;
        var var418: Int;
        var var421: Int;
        var var52: Bool;
        var var426: SpotFlags;
        var var430: Int;
        var var435: Bool;
        var var438: Int;
        var var439: Int;
        var var441: Int;
        var var443: Int;
        var var444: Bool;
        var var445: Int;
        var var446: Int;
        var var447: Int;
        var var448: Int;
        var var450: Int;
        var var454: Int;
        var var56: Int;
        var var57: Int;
        var var455: Bool;
        var var59: Int;
        var var458: LevelMap;
        var wid2: Int;
        var var477: Bool;
        var wid3: Int;
        var var491: LevelMap;
        var var497: Array<Int>;
        var var498: Int;
        var var500: Int;
        var var502: Int;
        var var65: Bool;
        var var545: LevelMap;
        var var547: Int;
        var wid4: Int;
        var var550: Int;
        var var67: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var555: SpotFlags;
        var var559: Int;
        var var565: Int;
        var var571: Int;
        var var574: LevelMap;
        var wid5: Int;
        var var596: Bool;
        var wid6: Int;
        var var610: LevelMap;
        var var616: Array<Int>;
        var var617: Int;
        var var619: Int;
        var var621: Int;
        var var665: Bool;
        var var667: LevelMap;
        var var669: Int;
        var wid7: Int;
        var var672: Int;
        var var675: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var678: SpotFlags;
        var var682: Int;
        var var688: Int;
        var var692: Int;
        var var693: Int;
        var var694: Int;
        var var695: Int;
        var var68: ((Int, Int) -> Bool);
        var var699: Int;
        var var700: Int;
        var var702: Int;
        var var704: Int;
        var var705: Bool;
        var var706: Int;
        var var707: Int;
        var var708: Int;
        var var709: Int;
        var var713: Int;
        var var717: Int;
        var var718: Int;
        var var719: Int;
        var var720: Bool;
        var var723: Int;
        var var725: Bool;
        var var727: Int;
        var var733: Int;
        var var735: Bool;
        var var737: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var791: Float;
        var var851: Bool;
        var var831: LevelMap;
        var cx3: Int;
        var cy3: Int;
        var var867: Bool;
        var var876: Int;
        var var889: Int;
        var var898: Int;
        var var911: Int;
        var var912: Int;
        var var913: Int;
        var var914: Int;
        var var915: Int;
        var var917: LevelMap;
        var var953: LevelMap;
        var var1008: Bool;
        var var1010: LevelMap;
        var var1012: Int;
        var var1015: Int;
        var var1018: Bool;
        var var1021: SpotFlags;
        var var1025: Int;
        var var1031: LevelMap;
        var var1067: LevelMap;
        var var1122: Bool;
        var var1124: LevelMap;
        var var1126: Int;
        var var1129: Int;
        var var1132: Bool;
        var var1135: SpotFlags;
        var var1139: Int;
        var var1145: Bool;
        var var1148: Int;
        var var1149: Int;
        var var1151: Int;
        var var1153: Int;
        var var1154: Bool;
        var var1155: Int;
        var var1156: Int;
        var var1157: Int;
        var var1158: Int;
        var var1162: Int;
        var var1166: Int;
        var var1167: Int;
        var var1168: Int;
        var var1169: Bool;
        var var1172: Int;
        var var1175: LevelMap;
        var wid8: Int;
        var var1197: Bool;
        var wid9: Int;
        var var1211: LevelMap;
        var var1217: Array<Int>;
        var var1218: Int;
        var var1220: Int;
        var var1222: Int;
        var var1266: Bool;
        var var1268: LevelMap;
        var var1270: Int;
        var wid10: Int;
        var var1273: Int;
        var var99: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1278: SpotFlags;
        var var1282: Int;
        var var1288: Int;
        var var1294: Int;
        var var1297: LevelMap;
        var wid11: Int;
        var var1319: Bool;
        var wid12: Int;
        var var1333: LevelMap;
        var var1339: Array<Int>;
        var var1340: Int;
        var var1342: Int;
        var var1344: Int;
        var var1388: Bool;
        var var1390: LevelMap;
        var var1392: Int;
        var wid13: Int;
        var var1395: Int;
        var var1398: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1401: SpotFlags;
        var var1405: Int;
        var var1411: Int;
        var var1415: Int;
        var var1416: Int;
        var var1417: Int;
        var var1418: Int;
        var var1419: ((Int, Int) -> Bool);
        var var1423: Int;
        var var1424: Int;
        var var1426: Int;
        var var1428: Int;
        var var1429: Bool;
        var var1430: Int;
        var var1431: Int;
        var var1432: Int;
        var var1433: Int;
        var var1437: Int;
        var var1441: Int;
        var var1442: Int;
        var var1443: Int;
        var var1444: Bool;
        var var1447: Int;
        var var1449: Bool;
        var var1451: Int;
        var var1457: Int;
        var var1459: Bool;
        var var1461: Int;
        var var104: (Void -> Float);
        var var106: ((Float) -> Void);
        var var1478: Float;
        var var1488: Float;
        var var1502: Float;
        var gameHero6: en.Hero;
        var var1537: Bool;
        var var1517: LevelMap;
        var cx4: Int;
        var cy4: Int;
        var var1553: Bool;
        var var1562: Int;
        var var1575: Int;
        var var1584: Int;
        var var1597: Int;
        var var1598: Int;
        var var1599: Int;
        var var1600: Int;
        var var1601: Int;
        var var1603: LevelMap;
        var var1639: LevelMap;
        var var1694: Bool;
        var var1696: LevelMap;
        var var1698: Int;
        var var1701: Int;
        var var1704: Bool;
        var var1707: SpotFlags;
        var var1711: Int;
        var var1717: LevelMap;
        var var1753: LevelMap;
        var var1808: Bool;
        var var1810: LevelMap;
        var var1812: Int;
        var var1815: Int;
        var var1818: Bool;
        var var1821: SpotFlags;
        var var1825: Int;
        var var1831: Bool;
        var var1834: Int;
        var var1835: Int;
        var var1837: Int;
        var var1839: Int;
        var var1840: Bool;
        var var1841: Int;
        var var1842: Int;
        var var1843: Int;
        var var1844: Int;
        var var1848: Int;
        var var1852: Int;
        var var1853: Int;
        var var1854: Int;
        var var1855: Bool;
        var var1858: Int;
        var var1861: LevelMap;
        var wid14: Int;
        var var1883: Bool;
        var wid15: Int;
        var var1897: LevelMap;
        var var1903: Array<Int>;
        var var1904: Int;
        var var1906: Int;
        var var1908: Int;
        var var1952: Bool;
        var var1954: LevelMap;
        var var1956: Int;
        var wid16: Int;
        var var1959: Int;
        var var112: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var1964: SpotFlags;
        var var1968: Int;
        var var1974: Int;
        var var1980: Int;
        var var1983: LevelMap;
        var wid17: Int;
        var var2005: Bool;
        var wid18: Int;
        var var2019: LevelMap;
        var var2025: Array<Int>;
        var var2026: Int;
        var var2028: Int;
        var var2030: Int;
        var var2074: Bool;
        var var2076: LevelMap;
        var var2078: Int;
        var wid19: Int;
        var var2081: Int;
        var var2084: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var2087: SpotFlags;
        var var2091: Int;
        var var2097: Int;
        var var2101: Int;
        var var2102: Int;
        var var2103: Int;
        var var2104: Int;
        var var2105: ((Int, Int) -> Bool);
        var var2109: Int;
        var var2110: Int;
        var var2112: Int;
        var var2114: Int;
        var var2115: Bool;
        var var2116: Int;
        var var2117: Int;
        var var2118: Int;
        var var2119: Int;
        var var2123: Int;
        var var2127: Int;
        var var2128: Int;
        var var2129: Int;
        var var2130: Bool;
        var var2133: Int;
        var var2135: Bool;
        var var2137: Int;
        var var2143: Int;
        var var2145: Bool;
        var var2147: Int;
        var var2152: Bool;
        var viewport3: Viewport;
        var tw3: Tweenie;
        var var2158: (Void -> Dynamic);
        var var2159: (Void -> Float);
        var var2160: ((Dynamic) -> Void);
        var var2161: ((Float) -> Void);
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var2232: Float;
        var var2244: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(914358272)) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var13 = 99999.0;
            } else {
                var126 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var139 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var13 = var126 * var126 + var139 * var139;
            }
            var20 = var13 <= 169.0;
        } else {
            var20 = false;
        }
        if (var20) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero2, en.inter.Door) && !Std.is(gameHero2, en.active.EtheralDoorSocle)) {
                var27 = false;
            } else {
                if (this._level == null) {
                    var26 = null;
                } else {
                    var26 = this._level.map;
                }
                cx2 = gameHero2.cx;
                cy2 = gameHero2.cy;
                var27 = cx2 < 0 || cx2 >= var26.wid || cy2 < 0 || cy2 >= var26.hei || var26.collisions[cx2 + cy2 * var26.wid] & 1 != 0;
            }
            if (var27) {
                var176 = super.sightCheckCase(gameHero2.cx - 1, gameHero2.cy, false, null) || super.sightCheckCase(gameHero2.cx + 1, gameHero2.cy, false, null);
            } else {
                var185 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var198 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var207 = Std.int((gameHero2.cx + gameHero2.xr) * 24.0 / 24.0);
                var220 = Std.int(((gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5) / 24.0);
                if (null != null) {
                    var221 = var185;
                    var36 = var198;
                    var37 = var207;
                    var38 = var220;
                    if (this._level == null) {
                        var223 = null;
                    } else {
                        var223 = this._level.map;
                    }
                    if (var185 >= 0 && var185 < var223.wid && var198 >= 0 && var198 < var223.hei) {
                        if (var185 < 0 || var185 >= var223.wid || var198 < 0 || var198 >= var223.hei || var223.collisions[var185 + var198 * var223.wid] & 1 != 0 && var223.collisions[var185 + var198 * var223.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var29 = null;
                                } else {
                                    var29 = this._level.map;
                                }
                                if (var185 >= 0 && var185 < var29.wid && var198 >= 0 && var198 < var29.hei) {
                                    if (var29.collisions[var185 + var198 * var29.wid] & 8 != 0) {
                                        if (var185 < 0 || var185 >= var29.wid || var198 + 1 < 0 || var198 + 1 >= var29.hei || var29.collisions[var185 + (var198 + 1) * var29.wid] & 1 != 0) {
                                            var44 = var185 >= 0 && var185 < var29.wid && var198 - 1 >= 0 && var198 - 1 < var29.hei && var29.collisions[var185 + (var198 - 1) * var29.wid] & 512 != 0;
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var29 = null;
                            } else {
                                var29 = this._level.map;
                            }
                            if (var185 >= 0 && var185 < var29.wid && var198 >= 0 && var198 < var29.hei) {
                                if (var29.collisions[var185 + var198 * var29.wid] & 8 != 0) {
                                    if (var185 < 0 || var185 >= var29.wid || var198 + 1 < 0 || var198 + 1 >= var29.hei || var29.collisions[var185 + (var198 + 1) * var29.wid] & 1 != 0) {
                                        var44 = var185 >= 0 && var185 < var29.wid && var198 - 1 >= 0 && var198 - 1 < var29.hei && var29.collisions[var185 + (var198 - 1) * var29.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    }
                    if (!var44) {
                        if (this._level == null) {
                            var309 = null;
                        } else {
                            var309 = this._level.map;
                        }
                        var311 = cast(null, Int);
                        var314 = var185 + var198 * var309.wid;
                        if (var314 >= var309.fastSpots.length) {
                            var47 = false;
                        } else {
                            var48 = var309.fastSpots[var314];
                            if (var48 != null) {
                                if (var311 > 31) {
                                    var319 = var48.high;
                                } else {
                                    var319 = var48.low;
                                }
                                var47 = var319 & 1 << var311 != 0;
                            } else {
                                var47 = false;
                            }
                        }
                    } else {
                        var47 = true;
                    }
                    if (var47) {
                        if (this._level == null) {
                            var325 = null;
                        } else {
                            var325 = this._level.map;
                        }
                        if (var207 >= 0 && var207 < var325.wid && var220 >= 0 && var220 < var325.hei) {
                            if (var207 < 0 || var207 >= var325.wid || var220 < 0 || var220 >= var325.hei || var325.collisions[var207 + var220 * var325.wid] & 1 != 0 && var325.collisions[var207 + var220 * var325.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var42 = null;
                                    } else {
                                        var42 = this._level.map;
                                    }
                                    if (var207 >= 0 && var207 < var42.wid && var220 >= 0 && var220 < var42.hei) {
                                        if (var42.collisions[var207 + var220 * var42.wid] & 8 != 0) {
                                            if (var207 < 0 || var207 >= var42.wid || var220 + 1 < 0 || var220 + 1 >= var42.hei || var42.collisions[var207 + (var220 + 1) * var42.wid] & 1 != 0) {
                                                var51 = var207 >= 0 && var207 < var42.wid && var220 - 1 >= 0 && var220 - 1 < var42.hei && var42.collisions[var207 + (var220 - 1) * var42.wid] & 512 != 0;
                                            } else {
                                                var51 = true;
                                            }
                                        } else {
                                            var51 = false;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var42 = null;
                                } else {
                                    var42 = this._level.map;
                                }
                                if (var207 >= 0 && var207 < var42.wid && var220 >= 0 && var220 < var42.hei) {
                                    if (var42.collisions[var207 + var220 * var42.wid] & 8 != 0) {
                                        if (var207 < 0 || var207 >= var42.wid || var220 + 1 < 0 || var220 + 1 >= var42.hei || var42.collisions[var207 + (var220 + 1) * var42.wid] & 1 != 0) {
                                            var51 = var207 >= 0 && var207 < var42.wid && var220 - 1 >= 0 && var220 - 1 < var42.hei && var42.collisions[var207 + (var220 - 1) * var42.wid] & 512 != 0;
                                        } else {
                                            var51 = true;
                                        }
                                    } else {
                                        var51 = false;
                                    }
                                } else {
                                    var51 = false;
                                }
                            } else {
                                var51 = false;
                            }
                        }
                        if (!var51) {
                            if (this._level == null) {
                                var416 = null;
                            } else {
                                var416 = this._level.map;
                            }
                            var418 = cast(null, Int);
                            var421 = var207 + var220 * var416.wid;
                            if (var421 >= var416.fastSpots.length) {
                                var52 = false;
                            } else {
                                var426 = var416.fastSpots[var421];
                                if (var426 != null) {
                                    if (var418 > 31) {
                                        var430 = var426.high;
                                    } else {
                                        var430 = var426.low;
                                    }
                                    var52 = var430 & 1 << var418 != 0;
                                } else {
                                    var52 = false;
                                }
                            }
                        } else {
                            var52 = true;
                        }
                        var435 = !var52;
                    } else {
                        var435 = true;
                    }
                    if (var435) {
                        var176 = false;
                    } else {
                        var438 = var220 - var198;
                        var439 = var207 - var185;
                        var441 = (var438 < 0 ? -var438 : var438);
                        var443 = (var439 < 0 ? -var439 : var439);
                        var444 = var441 > var443;
                        if (var441 > var443) {
                            var221 = var198;
                            var36 = var185;
                            var37 = var220;
                            var38 = var207;
                        }
                        if (var37 < var221) {
                            var445 = var221;
                            var221 = var37;
                            var37 = var445;
                            var446 = var36;
                            var36 = var38;
                            var38 = var446;
                        }
                        var447 = var37 - var221;
                        var448 = var38 - var36;
                        var450 = Math.floor((var38 - var36 < 0 ? -var448 : var448));
                        var454 = Math.floor(var447 / 2.0);
                        var56 = var36;
                        var57 = (var36 < var38 ? 1 : -1);
                        var455 = true;
                        if (var444) {
                            var59 = var37 + 1;
                            for (var456 in var221...var59) {
                                if (this._level == null) {
                                    var458 = null;
                                } else {
                                    var458 = this._level.map;
                                }
                                if (var56 >= 0 && var56 < var458.wid && var456 >= 0 && var456 < var458.hei) {
                                    if (var56 >= 0 && var56 < var458.wid && var456 >= 0 && var456 < var458.hei) {
                                        wid2 = var458.wid;
                                        var477 = var458.collisions[var56 + var456 * var458.wid] & 1 != 0;
                                    } else {
                                        var477 = true;
                                    }
                                    if (var477) {
                                        wid3 = var458.wid;
                                        if (var458.collisions[var56 + var456 * var458.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var491 = null;
                                                } else {
                                                    var491 = this._level.map;
                                                }
                                                if (var56 >= 0 && var56 < var491.wid && var456 >= 0 && var456 < var491.hei) {
                                                    var497 = var491.collisions;
                                                    var498 = var491.wid;
                                                    var500 = var56 + var456 * var498;
                                                    var502 = var497[var500];
                                                    if (var502 & 8 != 0) {
                                                        if (var56 < 0 || var56 >= var491.wid || var456 + 1 < 0 || var456 + 1 >= var491.hei || var491.collisions[var56 + (var456 + 1) * var491.wid] & 1 != 0) {
                                                            var65 = var56 >= 0 && var56 < var491.wid && var456 - 1 >= 0 && var456 - 1 < var491.hei && var491.collisions[var56 + (var456 - 1) * var491.wid] & 512 != 0;
                                                        } else {
                                                            var65 = true;
                                                        }
                                                    } else {
                                                        var65 = false;
                                                    }
                                                } else {
                                                    var65 = false;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = true;
                                        }
                                    } else {
                                        var65 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var491 = null;
                                        } else {
                                            var491 = this._level.map;
                                        }
                                        if (var56 >= 0 && var56 < var491.wid && var456 >= 0 && var456 < var491.hei) {
                                            var497 = var491.collisions;
                                            var498 = var491.wid;
                                            var500 = var56 + var456 * var498;
                                            var502 = var497[var500];
                                            if (var502 & 8 != 0) {
                                                if (var56 < 0 || var56 >= var491.wid || var456 + 1 < 0 || var456 + 1 >= var491.hei || var491.collisions[var56 + (var456 + 1) * var491.wid] & 1 != 0) {
                                                    var65 = var56 >= 0 && var56 < var491.wid && var456 - 1 >= 0 && var456 - 1 < var491.hei && var491.collisions[var56 + (var456 - 1) * var491.wid] & 512 != 0;
                                                } else {
                                                    var65 = true;
                                                }
                                            } else {
                                                var65 = false;
                                            }
                                        } else {
                                            var65 = false;
                                        }
                                    } else {
                                        var65 = false;
                                    }
                                }
                                if (!var65) {
                                    if (this._level == null) {
                                        var545 = null;
                                    } else {
                                        var545 = this._level.map;
                                    }
                                    var547 = cast(null, Int);
                                    wid4 = var545.wid;
                                    var550 = var56 + var456 * var545.wid;
                                    if (var550 >= var545.fastSpots.length) {
                                        var67 = false;
                                    } else {
                                        fastSpots2 = cast var545.fastSpots;
                                        var555 = var545.fastSpots[var550];
                                        if (var555 != null) {
                                            if (var547 > 31) {
                                                var559 = var555.high;
                                            } else {
                                                var559 = var555.low;
                                            }
                                            var67 = var559 & 1 << var547 != 0;
                                        } else {
                                            var67 = false;
                                        }
                                    }
                                } else {
                                    var67 = true;
                                }
                                if (!var67) {
                                    var455 = false;
                                    break;
                                }
                                var565 = var454 - var450;
                                var454 = var565;
                                if (var565 < 0) {
                                    var56 += var57;
                                    var454 += var447;
                                }
                            }
                        } else {
                            var571 = var37 + 1;
                            for (var572 in var221...var571) {
                                if (this._level == null) {
                                    var574 = null;
                                } else {
                                    var574 = this._level.map;
                                }
                                if (var572 >= 0 && var572 < var574.wid && var56 >= 0 && var56 < var574.hei) {
                                    if (var572 >= 0 && var572 < var574.wid && var56 >= 0 && var56 < var574.hei) {
                                        wid5 = var574.wid;
                                        var596 = var574.collisions[var572 + var56 * var574.wid] & 1 != 0;
                                    } else {
                                        var596 = true;
                                    }
                                    if (var596) {
                                        wid6 = var574.wid;
                                        if (var574.collisions[var572 + var56 * var574.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var610 = null;
                                                } else {
                                                    var610 = this._level.map;
                                                }
                                                if (var572 >= 0 && var572 < var610.wid && var56 >= 0 && var56 < var610.hei) {
                                                    var616 = var610.collisions;
                                                    var617 = var610.wid;
                                                    var619 = var572 + var56 * var617;
                                                    var621 = var616[var619];
                                                    if (var621 & 8 != 0) {
                                                        if (var572 < 0 || var572 >= var610.wid || var56 + 1 < 0 || var56 + 1 >= var610.hei || var610.collisions[var572 + (var56 + 1) * var610.wid] & 1 != 0) {
                                                            var665 = var572 >= 0 && var572 < var610.wid && var56 - 1 >= 0 && var56 - 1 < var610.hei && var610.collisions[var572 + (var56 - 1) * var610.wid] & 512 != 0;
                                                        } else {
                                                            var665 = true;
                                                        }
                                                    } else {
                                                        var665 = false;
                                                    }
                                                } else {
                                                    var665 = false;
                                                }
                                            } else {
                                                var665 = false;
                                            }
                                        } else {
                                            var665 = true;
                                        }
                                    } else {
                                        var665 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var610 = null;
                                        } else {
                                            var610 = this._level.map;
                                        }
                                        if (var572 >= 0 && var572 < var610.wid && var56 >= 0 && var56 < var610.hei) {
                                            var616 = var610.collisions;
                                            var617 = var610.wid;
                                            var619 = var572 + var56 * var617;
                                            var621 = var616[var619];
                                            if (var621 & 8 != 0) {
                                                if (var572 < 0 || var572 >= var610.wid || var56 + 1 < 0 || var56 + 1 >= var610.hei || var610.collisions[var572 + (var56 + 1) * var610.wid] & 1 != 0) {
                                                    var665 = var572 >= 0 && var572 < var610.wid && var56 - 1 >= 0 && var56 - 1 < var610.hei && var610.collisions[var572 + (var56 - 1) * var610.wid] & 512 != 0;
                                                } else {
                                                    var665 = true;
                                                }
                                            } else {
                                                var665 = false;
                                            }
                                        } else {
                                            var665 = false;
                                        }
                                    } else {
                                        var665 = false;
                                    }
                                }
                                if (!var665) {
                                    if (this._level == null) {
                                        var667 = null;
                                    } else {
                                        var667 = this._level.map;
                                    }
                                    var669 = cast(null, Int);
                                    wid7 = var667.wid;
                                    var672 = var572 + var56 * var667.wid;
                                    if (var672 >= var667.fastSpots.length) {
                                        var675 = false;
                                    } else {
                                        fastSpots3 = cast var667.fastSpots;
                                        var678 = var667.fastSpots[var672];
                                        if (var678 != null) {
                                            if (var669 > 31) {
                                                var682 = var678.high;
                                            } else {
                                                var682 = var678.low;
                                            }
                                            var675 = var682 & 1 << var669 != 0;
                                        } else {
                                            var675 = false;
                                        }
                                    }
                                } else {
                                    var675 = true;
                                }
                                if (!var675) {
                                    var455 = false;
                                    break;
                                }
                                var688 = var454 - var450;
                                var454 = var688;
                                if (var688 < 0) {
                                    var56 += var57;
                                    var454 += var447;
                                }
                            }
                        }
                        var176 = var455;
                    }
                } else {
                    var692 = var185;
                    var693 = var198;
                    var694 = var207;
                    var695 = var220;
                    if (false) {
                        var68 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var68 = this.isPositionEmpty;
                    }
                    if (var68(var185, var198) && var68(var207, var220)) {
                        var699 = var220 - var198;
                        var700 = var207 - var185;
                        var702 = (var699 < 0 ? -var699 : var699);
                        var704 = (var700 < 0 ? -var700 : var700);
                        var705 = var702 > var704;
                        if (var702 > var704) {
                            var692 = var198;
                            var693 = var185;
                            var694 = var220;
                            var695 = var207;
                        }
                        if (var694 < var692) {
                            var706 = var692;
                            var692 = var694;
                            var694 = var706;
                            var707 = var693;
                            var693 = var695;
                            var695 = var707;
                        }
                        var708 = var694 - var692;
                        var709 = var695 - var693;
                        var713 = Math.floor((var695 - var693 < 0 ? -var709 : var709));
                        var717 = Math.floor(var708 / 2.0);
                        var718 = var693;
                        var719 = (var693 < var695 ? 1 : -1);
                        var720 = true;
                        if (var705) {
                            var723 = var694 + 1;
                            for (var724 in var692...var723) {
                                var725 = var68(var718, var724);
                                if (!var725) {
                                    var720 = false;
                                    break;
                                }
                                var727 = var717 - var713;
                                var717 = var727;
                                if (var727 < 0) {
                                    var718 += var719;
                                    var717 += var708;
                                }
                            }
                        } else {
                            var733 = var694 + 1;
                            for (var734 in var692...var733) {
                                var735 = var68(var734, var718);
                                if (!var735) {
                                    var720 = false;
                                    break;
                                }
                                var737 = var717 - var713;
                                var717 = var737;
                                if (var737 < 0) {
                                    var718 += var719;
                                    var717 += var708;
                                }
                            }
                        }
                        var176 = var720;
                    } else {
                        var176 = false;
                    }
                }
            }
        } else {
            var176 = false;
        }
        if (var176) {
            var cd2: tool.Cooldown = this.cd;
            var var750: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(914358272);
            if (get2 == null || var750 >= get2.frames || !false) {
                if (var750 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var750;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(914358272, var750);
                        cd2.fastCheck.set(914358272, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this._level.game.log.text(GetText.inlineL113(Lang.t, "Trésor maudit découvert", null), 16777215, Assets.ui.getTile("chestCurse", 0, (null : libs.heaps.slib.TileFlipMode)), 0.6);
            if (this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
                new tool.vote.DoOrDont(GetText.inlineL113(Lang.t, "Un coffre maudit a été trouvé !", null));
            }
            Audio.ME.playJingle((cast hxd.Res.get_loader().loadCache("sfx/gpfeedback/prison_chestroom1.wav", hxd.res.Sound) : hxd.res.Sound));
        }
        var gameHero3: en.Hero = this._level.game.hero;
        if (gameHero3 == null) {
            var791 = 99999.0;
        } else {
            var var801: Float = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
            var var816: Float = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
            var791 = var801 * var801 + var816 * var816;
        }
        if (var791 <= 100.0) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (!Std.is(gameHero4, en.inter.Door) && !Std.is(gameHero4, en.active.EtheralDoorSocle)) {
                var851 = false;
            } else {
                if (this._level == null) {
                    var831 = null;
                } else {
                    var831 = this._level.map;
                }
                cx3 = gameHero4.cx;
                cy3 = gameHero4.cy;
                var851 = cx3 < 0 || cx3 >= var831.wid || cy3 < 0 || cy3 >= var831.hei || var831.collisions[cx3 + cy3 * var831.wid] & 1 != 0;
            }
            if (var851) {
                var867 = super.sightCheckCase(gameHero4.cx - 1, gameHero4.cy, false, null) || super.sightCheckCase(gameHero4.cx + 1, gameHero4.cy, false, null);
            } else {
                var876 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var889 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var898 = Std.int((gameHero4.cx + gameHero4.xr) * 24.0 / 24.0);
                var911 = Std.int(((gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5) / 24.0);
                if (null != null) {
                    var912 = var876;
                    var913 = var889;
                    var914 = var898;
                    var915 = var911;
                    if (this._level == null) {
                        var917 = null;
                    } else {
                        var917 = this._level.map;
                    }
                    if (var876 >= 0 && var876 < var917.wid && var889 >= 0 && var889 < var917.hei) {
                        if (var876 < 0 || var876 >= var917.wid || var889 < 0 || var889 >= var917.hei || var917.collisions[var876 + var889 * var917.wid] & 1 != 0 && var917.collisions[var876 + var889 * var917.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var953 = null;
                                } else {
                                    var953 = this._level.map;
                                }
                                if (var876 >= 0 && var876 < var953.wid && var889 >= 0 && var889 < var953.hei) {
                                    if (var953.collisions[var876 + var889 * var953.wid] & 8 != 0) {
                                        if (var876 < 0 || var876 >= var953.wid || var889 + 1 < 0 || var889 + 1 >= var953.hei || var953.collisions[var876 + (var889 + 1) * var953.wid] & 1 != 0) {
                                            var1008 = var876 >= 0 && var876 < var953.wid && var889 - 1 >= 0 && var889 - 1 < var953.hei && var953.collisions[var876 + (var889 - 1) * var953.wid] & 512 != 0;
                                        } else {
                                            var1008 = true;
                                        }
                                    } else {
                                        var1008 = false;
                                    }
                                } else {
                                    var1008 = false;
                                }
                            } else {
                                var1008 = false;
                            }
                        } else {
                            var1008 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var953 = null;
                            } else {
                                var953 = this._level.map;
                            }
                            if (var876 >= 0 && var876 < var953.wid && var889 >= 0 && var889 < var953.hei) {
                                if (var953.collisions[var876 + var889 * var953.wid] & 8 != 0) {
                                    if (var876 < 0 || var876 >= var953.wid || var889 + 1 < 0 || var889 + 1 >= var953.hei || var953.collisions[var876 + (var889 + 1) * var953.wid] & 1 != 0) {
                                        var1008 = var876 >= 0 && var876 < var953.wid && var889 - 1 >= 0 && var889 - 1 < var953.hei && var953.collisions[var876 + (var889 - 1) * var953.wid] & 512 != 0;
                                    } else {
                                        var1008 = true;
                                    }
                                } else {
                                    var1008 = false;
                                }
                            } else {
                                var1008 = false;
                            }
                        } else {
                            var1008 = false;
                        }
                    }
                    if (!var1008) {
                        if (this._level == null) {
                            var1010 = null;
                        } else {
                            var1010 = this._level.map;
                        }
                        var1012 = cast(null, Int);
                        var1015 = var876 + var889 * var1010.wid;
                        if (var1015 >= var1010.fastSpots.length) {
                            var1018 = false;
                        } else {
                            var1021 = var1010.fastSpots[var1015];
                            if (var1021 != null) {
                                if (var1012 > 31) {
                                    var1025 = var1021.high;
                                } else {
                                    var1025 = var1021.low;
                                }
                                var1018 = var1025 & 1 << var1012 != 0;
                            } else {
                                var1018 = false;
                            }
                        }
                    } else {
                        var1018 = true;
                    }
                    if (var1018) {
                        if (this._level == null) {
                            var1031 = null;
                        } else {
                            var1031 = this._level.map;
                        }
                        if (var898 >= 0 && var898 < var1031.wid && var911 >= 0 && var911 < var1031.hei) {
                            if (var898 < 0 || var898 >= var1031.wid || var911 < 0 || var911 >= var1031.hei || var1031.collisions[var898 + var911 * var1031.wid] & 1 != 0 && var1031.collisions[var898 + var911 * var1031.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1067 = null;
                                    } else {
                                        var1067 = this._level.map;
                                    }
                                    if (var898 >= 0 && var898 < var1067.wid && var911 >= 0 && var911 < var1067.hei) {
                                        if (var1067.collisions[var898 + var911 * var1067.wid] & 8 != 0) {
                                            if (var898 < 0 || var898 >= var1067.wid || var911 + 1 < 0 || var911 + 1 >= var1067.hei || var1067.collisions[var898 + (var911 + 1) * var1067.wid] & 1 != 0) {
                                                var1122 = var898 >= 0 && var898 < var1067.wid && var911 - 1 >= 0 && var911 - 1 < var1067.hei && var1067.collisions[var898 + (var911 - 1) * var1067.wid] & 512 != 0;
                                            } else {
                                                var1122 = true;
                                            }
                                        } else {
                                            var1122 = false;
                                        }
                                    } else {
                                        var1122 = false;
                                    }
                                } else {
                                    var1122 = false;
                                }
                            } else {
                                var1122 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1067 = null;
                                } else {
                                    var1067 = this._level.map;
                                }
                                if (var898 >= 0 && var898 < var1067.wid && var911 >= 0 && var911 < var1067.hei) {
                                    if (var1067.collisions[var898 + var911 * var1067.wid] & 8 != 0) {
                                        if (var898 < 0 || var898 >= var1067.wid || var911 + 1 < 0 || var911 + 1 >= var1067.hei || var1067.collisions[var898 + (var911 + 1) * var1067.wid] & 1 != 0) {
                                            var1122 = var898 >= 0 && var898 < var1067.wid && var911 - 1 >= 0 && var911 - 1 < var1067.hei && var1067.collisions[var898 + (var911 - 1) * var1067.wid] & 512 != 0;
                                        } else {
                                            var1122 = true;
                                        }
                                    } else {
                                        var1122 = false;
                                    }
                                } else {
                                    var1122 = false;
                                }
                            } else {
                                var1122 = false;
                            }
                        }
                        if (!var1122) {
                            if (this._level == null) {
                                var1124 = null;
                            } else {
                                var1124 = this._level.map;
                            }
                            var1126 = cast(null, Int);
                            var1129 = var898 + var911 * var1124.wid;
                            if (var1129 >= var1124.fastSpots.length) {
                                var1132 = false;
                            } else {
                                var1135 = var1124.fastSpots[var1129];
                                if (var1135 != null) {
                                    if (var1126 > 31) {
                                        var1139 = var1135.high;
                                    } else {
                                        var1139 = var1135.low;
                                    }
                                    var1132 = var1139 & 1 << var1126 != 0;
                                } else {
                                    var1132 = false;
                                }
                            }
                        } else {
                            var1132 = true;
                        }
                        var1145 = !var1132;
                    } else {
                        var1145 = true;
                    }
                    if (var1145) {
                        var867 = false;
                    } else {
                        var1148 = var911 - var889;
                        var1149 = var898 - var876;
                        var1151 = (var1148 < 0 ? -var1148 : var1148);
                        var1153 = (var1149 < 0 ? -var1149 : var1149);
                        var1154 = var1151 > var1153;
                        if (var1151 > var1153) {
                            var912 = var889;
                            var913 = var876;
                            var914 = var911;
                            var915 = var898;
                        }
                        if (var914 < var912) {
                            var1155 = var912;
                            var912 = var914;
                            var914 = var1155;
                            var1156 = var913;
                            var913 = var915;
                            var915 = var1156;
                        }
                        var1157 = var914 - var912;
                        var1158 = var915 - var913;
                        var1162 = Math.floor((var915 - var913 < 0 ? -var1158 : var1158));
                        var1166 = Math.floor(var1157 / 2.0);
                        var1167 = var913;
                        var1168 = (var913 < var915 ? 1 : -1);
                        var1169 = true;
                        if (var1154) {
                            var1172 = var914 + 1;
                            for (var1173 in var912...var1172) {
                                if (this._level == null) {
                                    var1175 = null;
                                } else {
                                    var1175 = this._level.map;
                                }
                                if (var1167 >= 0 && var1167 < var1175.wid && var1173 >= 0 && var1173 < var1175.hei) {
                                    if (var1167 >= 0 && var1167 < var1175.wid && var1173 >= 0 && var1173 < var1175.hei) {
                                        wid8 = var1175.wid;
                                        var1197 = var1175.collisions[var1167 + var1173 * var1175.wid] & 1 != 0;
                                    } else {
                                        var1197 = true;
                                    }
                                    if (var1197) {
                                        wid9 = var1175.wid;
                                        if (var1175.collisions[var1167 + var1173 * var1175.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1211 = null;
                                                } else {
                                                    var1211 = this._level.map;
                                                }
                                                if (var1167 >= 0 && var1167 < var1211.wid && var1173 >= 0 && var1173 < var1211.hei) {
                                                    var1217 = var1211.collisions;
                                                    var1218 = var1211.wid;
                                                    var1220 = var1167 + var1173 * var1218;
                                                    var1222 = var1217[var1220];
                                                    if (var1222 & 8 != 0) {
                                                        if (var1167 < 0 || var1167 >= var1211.wid || var1173 + 1 < 0 || var1173 + 1 >= var1211.hei || var1211.collisions[var1167 + (var1173 + 1) * var1211.wid] & 1 != 0) {
                                                            var1266 = var1167 >= 0 && var1167 < var1211.wid && var1173 - 1 >= 0 && var1173 - 1 < var1211.hei && var1211.collisions[var1167 + (var1173 - 1) * var1211.wid] & 512 != 0;
                                                        } else {
                                                            var1266 = true;
                                                        }
                                                    } else {
                                                        var1266 = false;
                                                    }
                                                } else {
                                                    var1266 = false;
                                                }
                                            } else {
                                                var1266 = false;
                                            }
                                        } else {
                                            var1266 = true;
                                        }
                                    } else {
                                        var1266 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1211 = null;
                                        } else {
                                            var1211 = this._level.map;
                                        }
                                        if (var1167 >= 0 && var1167 < var1211.wid && var1173 >= 0 && var1173 < var1211.hei) {
                                            var1217 = var1211.collisions;
                                            var1218 = var1211.wid;
                                            var1220 = var1167 + var1173 * var1218;
                                            var1222 = var1217[var1220];
                                            if (var1222 & 8 != 0) {
                                                if (var1167 < 0 || var1167 >= var1211.wid || var1173 + 1 < 0 || var1173 + 1 >= var1211.hei || var1211.collisions[var1167 + (var1173 + 1) * var1211.wid] & 1 != 0) {
                                                    var1266 = var1167 >= 0 && var1167 < var1211.wid && var1173 - 1 >= 0 && var1173 - 1 < var1211.hei && var1211.collisions[var1167 + (var1173 - 1) * var1211.wid] & 512 != 0;
                                                } else {
                                                    var1266 = true;
                                                }
                                            } else {
                                                var1266 = false;
                                            }
                                        } else {
                                            var1266 = false;
                                        }
                                    } else {
                                        var1266 = false;
                                    }
                                }
                                if (!var1266) {
                                    if (this._level == null) {
                                        var1268 = null;
                                    } else {
                                        var1268 = this._level.map;
                                    }
                                    var1270 = cast(null, Int);
                                    wid10 = var1268.wid;
                                    var1273 = var1167 + var1173 * var1268.wid;
                                    if (var1273 >= var1268.fastSpots.length) {
                                        var99 = false;
                                    } else {
                                        fastSpots4 = cast var1268.fastSpots;
                                        var1278 = var1268.fastSpots[var1273];
                                        if (var1278 != null) {
                                            if (var1270 > 31) {
                                                var1282 = var1278.high;
                                            } else {
                                                var1282 = var1278.low;
                                            }
                                            var99 = var1282 & 1 << var1270 != 0;
                                        } else {
                                            var99 = false;
                                        }
                                    }
                                } else {
                                    var99 = true;
                                }
                                if (!var99) {
                                    var1169 = false;
                                    break;
                                }
                                var1288 = var1166 - var1162;
                                var1166 = var1288;
                                if (var1288 < 0) {
                                    var1167 += var1168;
                                    var1166 += var1157;
                                }
                            }
                        } else {
                            var1294 = var914 + 1;
                            for (var1295 in var912...var1294) {
                                if (this._level == null) {
                                    var1297 = null;
                                } else {
                                    var1297 = this._level.map;
                                }
                                if (var1295 >= 0 && var1295 < var1297.wid && var1167 >= 0 && var1167 < var1297.hei) {
                                    if (var1295 >= 0 && var1295 < var1297.wid && var1167 >= 0 && var1167 < var1297.hei) {
                                        wid11 = var1297.wid;
                                        var1319 = var1297.collisions[var1295 + var1167 * var1297.wid] & 1 != 0;
                                    } else {
                                        var1319 = true;
                                    }
                                    if (var1319) {
                                        wid12 = var1297.wid;
                                        if (var1297.collisions[var1295 + var1167 * var1297.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var1333 = null;
                                                } else {
                                                    var1333 = this._level.map;
                                                }
                                                if (var1295 >= 0 && var1295 < var1333.wid && var1167 >= 0 && var1167 < var1333.hei) {
                                                    var1339 = var1333.collisions;
                                                    var1340 = var1333.wid;
                                                    var1342 = var1295 + var1167 * var1340;
                                                    var1344 = var1339[var1342];
                                                    if (var1344 & 8 != 0) {
                                                        if (var1295 < 0 || var1295 >= var1333.wid || var1167 + 1 < 0 || var1167 + 1 >= var1333.hei || var1333.collisions[var1295 + (var1167 + 1) * var1333.wid] & 1 != 0) {
                                                            var1388 = var1295 >= 0 && var1295 < var1333.wid && var1167 - 1 >= 0 && var1167 - 1 < var1333.hei && var1333.collisions[var1295 + (var1167 - 1) * var1333.wid] & 512 != 0;
                                                        } else {
                                                            var1388 = true;
                                                        }
                                                    } else {
                                                        var1388 = false;
                                                    }
                                                } else {
                                                    var1388 = false;
                                                }
                                            } else {
                                                var1388 = false;
                                            }
                                        } else {
                                            var1388 = true;
                                        }
                                    } else {
                                        var1388 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var1333 = null;
                                        } else {
                                            var1333 = this._level.map;
                                        }
                                        if (var1295 >= 0 && var1295 < var1333.wid && var1167 >= 0 && var1167 < var1333.hei) {
                                            var1339 = var1333.collisions;
                                            var1340 = var1333.wid;
                                            var1342 = var1295 + var1167 * var1340;
                                            var1344 = var1339[var1342];
                                            if (var1344 & 8 != 0) {
                                                if (var1295 < 0 || var1295 >= var1333.wid || var1167 + 1 < 0 || var1167 + 1 >= var1333.hei || var1333.collisions[var1295 + (var1167 + 1) * var1333.wid] & 1 != 0) {
                                                    var1388 = var1295 >= 0 && var1295 < var1333.wid && var1167 - 1 >= 0 && var1167 - 1 < var1333.hei && var1333.collisions[var1295 + (var1167 - 1) * var1333.wid] & 512 != 0;
                                                } else {
                                                    var1388 = true;
                                                }
                                            } else {
                                                var1388 = false;
                                            }
                                        } else {
                                            var1388 = false;
                                        }
                                    } else {
                                        var1388 = false;
                                    }
                                }
                                if (!var1388) {
                                    if (this._level == null) {
                                        var1390 = null;
                                    } else {
                                        var1390 = this._level.map;
                                    }
                                    var1392 = cast(null, Int);
                                    wid13 = var1390.wid;
                                    var1395 = var1295 + var1167 * var1390.wid;
                                    if (var1395 >= var1390.fastSpots.length) {
                                        var1398 = false;
                                    } else {
                                        fastSpots5 = cast var1390.fastSpots;
                                        var1401 = var1390.fastSpots[var1395];
                                        if (var1401 != null) {
                                            if (var1392 > 31) {
                                                var1405 = var1401.high;
                                            } else {
                                                var1405 = var1401.low;
                                            }
                                            var1398 = var1405 & 1 << var1392 != 0;
                                        } else {
                                            var1398 = false;
                                        }
                                    }
                                } else {
                                    var1398 = true;
                                }
                                if (!var1398) {
                                    var1169 = false;
                                    break;
                                }
                                var1411 = var1166 - var1162;
                                var1166 = var1411;
                                if (var1411 < 0) {
                                    var1167 += var1168;
                                    var1166 += var1157;
                                }
                            }
                        }
                        var867 = var1169;
                    }
                } else {
                    var1415 = var876;
                    var1416 = var889;
                    var1417 = var898;
                    var1418 = var911;
                    if (false) {
                        var1419 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var1419 = this.isPositionEmpty;
                    }
                    if (var1419(var876, var889) && var1419(var898, var911)) {
                        var1423 = var911 - var889;
                        var1424 = var898 - var876;
                        var1426 = (var1423 < 0 ? -var1423 : var1423);
                        var1428 = (var1424 < 0 ? -var1424 : var1424);
                        var1429 = var1426 > var1428;
                        if (var1426 > var1428) {
                            var1415 = var889;
                            var1416 = var876;
                            var1417 = var911;
                            var1418 = var898;
                        }
                        if (var1417 < var1415) {
                            var1430 = var1415;
                            var1415 = var1417;
                            var1417 = var1430;
                            var1431 = var1416;
                            var1416 = var1418;
                            var1418 = var1431;
                        }
                        var1432 = var1417 - var1415;
                        var1433 = var1418 - var1416;
                        var1437 = Math.floor((var1418 - var1416 < 0 ? -var1433 : var1433));
                        var1441 = Math.floor(var1432 / 2.0);
                        var1442 = var1416;
                        var1443 = (var1416 < var1418 ? 1 : -1);
                        var1444 = true;
                        if (var1429) {
                            var1447 = var1417 + 1;
                            for (var1448 in var1415...var1447) {
                                var1449 = var1419(var1442, var1448);
                                if (!var1449) {
                                    var1444 = false;
                                    break;
                                }
                                var1451 = var1441 - var1437;
                                var1441 = var1451;
                                if (var1451 < 0) {
                                    var1442 += var1443;
                                    var1441 += var1432;
                                }
                            }
                        } else {
                            var1457 = var1417 + 1;
                            for (var1458 in var1415...var1457) {
                                var1459 = var1419(var1458, var1442);
                                if (!var1459) {
                                    var1444 = false;
                                    break;
                                }
                                var1461 = var1441 - var1437;
                                var1441 = var1461;
                                if (var1461 < 0) {
                                    var1442 += var1443;
                                    var1441 += var1432;
                                }
                            }
                        }
                        var867 = var1444;
                    } else {
                        var867 = false;
                    }
                }
            }
        } else {
            var867 = false;
        }
        if (var867 && !this.isFocused && !this.isOpen) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var103: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var103 == null) {
                var104 = null;
            } else {
                var104 = () -> cast(var103(), Float);
            }
            var var105: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var106 = var105;
            tw2.create_(var104, var106, null, 1.25, null, 500.0).update(viewport2.updateSizes);
            this.isFocused = true;
        } else {
            var gameHero5: en.Hero = this._level.game.hero;
            if (gameHero5 == null) {
                var1478 = 99999.0;
            } else {
                var1488 = this.cx + this.xr - (gameHero5.cx + gameHero5.xr);
                var1502 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero5.cy + gameHero5.yr - 0.020833333333333332 * gameHero5.hei);
                var1478 = var1488 * var1488 + var1502 * var1502;
            }
            if (!(100.0 < var1478)) {
                gameHero6 = this._level.game.hero;
                if (!Std.is(gameHero6, en.inter.Door) && !Std.is(gameHero6, en.active.EtheralDoorSocle)) {
                    var1537 = false;
                } else {
                    if (this._level == null) {
                        var1517 = null;
                    } else {
                        var1517 = this._level.map;
                    }
                    cx4 = gameHero6.cx;
                    cy4 = gameHero6.cy;
                    var1537 = cx4 < 0 || cx4 >= var1517.wid || cy4 < 0 || cy4 >= var1517.hei || var1517.collisions[cx4 + cy4 * var1517.wid] & 1 != 0;
                }
                if (var1537) {
                    var1553 = super.sightCheckCase(gameHero6.cx - 1, gameHero6.cy, false, null) || super.sightCheckCase(gameHero6.cx + 1, gameHero6.cy, false, null);
                } else {
                    var1562 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var1575 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var1584 = Std.int((gameHero6.cx + gameHero6.xr) * 24.0 / 24.0);
                    var1597 = Std.int(((gameHero6.cy + gameHero6.yr) * 24.0 - gameHero6.hei * 0.5) / 24.0);
                    if (null != null) {
                        var1598 = var1562;
                        var1599 = var1575;
                        var1600 = var1584;
                        var1601 = var1597;
                        if (this._level == null) {
                            var1603 = null;
                        } else {
                            var1603 = this._level.map;
                        }
                        if (var1562 >= 0 && var1562 < var1603.wid && var1575 >= 0 && var1575 < var1603.hei) {
                            if (var1562 < 0 || var1562 >= var1603.wid || var1575 < 0 || var1575 >= var1603.hei || var1603.collisions[var1562 + var1575 * var1603.wid] & 1 != 0 && var1603.collisions[var1562 + var1575 * var1603.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var1639 = null;
                                    } else {
                                        var1639 = this._level.map;
                                    }
                                    if (var1562 >= 0 && var1562 < var1639.wid && var1575 >= 0 && var1575 < var1639.hei) {
                                        if (var1639.collisions[var1562 + var1575 * var1639.wid] & 8 != 0) {
                                            if (var1562 < 0 || var1562 >= var1639.wid || var1575 + 1 < 0 || var1575 + 1 >= var1639.hei || var1639.collisions[var1562 + (var1575 + 1) * var1639.wid] & 1 != 0) {
                                                var1694 = var1562 >= 0 && var1562 < var1639.wid && var1575 - 1 >= 0 && var1575 - 1 < var1639.hei && var1639.collisions[var1562 + (var1575 - 1) * var1639.wid] & 512 != 0;
                                            } else {
                                                var1694 = true;
                                            }
                                        } else {
                                            var1694 = false;
                                        }
                                    } else {
                                        var1694 = false;
                                    }
                                } else {
                                    var1694 = false;
                                }
                            } else {
                                var1694 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var1639 = null;
                                } else {
                                    var1639 = this._level.map;
                                }
                                if (var1562 >= 0 && var1562 < var1639.wid && var1575 >= 0 && var1575 < var1639.hei) {
                                    if (var1639.collisions[var1562 + var1575 * var1639.wid] & 8 != 0) {
                                        if (var1562 < 0 || var1562 >= var1639.wid || var1575 + 1 < 0 || var1575 + 1 >= var1639.hei || var1639.collisions[var1562 + (var1575 + 1) * var1639.wid] & 1 != 0) {
                                            var1694 = var1562 >= 0 && var1562 < var1639.wid && var1575 - 1 >= 0 && var1575 - 1 < var1639.hei && var1639.collisions[var1562 + (var1575 - 1) * var1639.wid] & 512 != 0;
                                        } else {
                                            var1694 = true;
                                        }
                                    } else {
                                        var1694 = false;
                                    }
                                } else {
                                    var1694 = false;
                                }
                            } else {
                                var1694 = false;
                            }
                        }
                        if (!var1694) {
                            if (this._level == null) {
                                var1696 = null;
                            } else {
                                var1696 = this._level.map;
                            }
                            var1698 = cast(null, Int);
                            var1701 = var1562 + var1575 * var1696.wid;
                            if (var1701 >= var1696.fastSpots.length) {
                                var1704 = false;
                            } else {
                                var1707 = var1696.fastSpots[var1701];
                                if (var1707 != null) {
                                    if (var1698 > 31) {
                                        var1711 = var1707.high;
                                    } else {
                                        var1711 = var1707.low;
                                    }
                                    var1704 = var1711 & 1 << var1698 != 0;
                                } else {
                                    var1704 = false;
                                }
                            }
                        } else {
                            var1704 = true;
                        }
                        if (var1704) {
                            if (this._level == null) {
                                var1717 = null;
                            } else {
                                var1717 = this._level.map;
                            }
                            if (var1584 >= 0 && var1584 < var1717.wid && var1597 >= 0 && var1597 < var1717.hei) {
                                if (var1584 < 0 || var1584 >= var1717.wid || var1597 < 0 || var1597 >= var1717.hei || var1717.collisions[var1584 + var1597 * var1717.wid] & 1 != 0 && var1717.collisions[var1584 + var1597 * var1717.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var1753 = null;
                                        } else {
                                            var1753 = this._level.map;
                                        }
                                        if (var1584 >= 0 && var1584 < var1753.wid && var1597 >= 0 && var1597 < var1753.hei) {
                                            if (var1753.collisions[var1584 + var1597 * var1753.wid] & 8 != 0) {
                                                if (var1584 < 0 || var1584 >= var1753.wid || var1597 + 1 < 0 || var1597 + 1 >= var1753.hei || var1753.collisions[var1584 + (var1597 + 1) * var1753.wid] & 1 != 0) {
                                                    var1808 = var1584 >= 0 && var1584 < var1753.wid && var1597 - 1 >= 0 && var1597 - 1 < var1753.hei && var1753.collisions[var1584 + (var1597 - 1) * var1753.wid] & 512 != 0;
                                                } else {
                                                    var1808 = true;
                                                }
                                            } else {
                                                var1808 = false;
                                            }
                                        } else {
                                            var1808 = false;
                                        }
                                    } else {
                                        var1808 = false;
                                    }
                                } else {
                                    var1808 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var1753 = null;
                                    } else {
                                        var1753 = this._level.map;
                                    }
                                    if (var1584 >= 0 && var1584 < var1753.wid && var1597 >= 0 && var1597 < var1753.hei) {
                                        if (var1753.collisions[var1584 + var1597 * var1753.wid] & 8 != 0) {
                                            if (var1584 < 0 || var1584 >= var1753.wid || var1597 + 1 < 0 || var1597 + 1 >= var1753.hei || var1753.collisions[var1584 + (var1597 + 1) * var1753.wid] & 1 != 0) {
                                                var1808 = var1584 >= 0 && var1584 < var1753.wid && var1597 - 1 >= 0 && var1597 - 1 < var1753.hei && var1753.collisions[var1584 + (var1597 - 1) * var1753.wid] & 512 != 0;
                                            } else {
                                                var1808 = true;
                                            }
                                        } else {
                                            var1808 = false;
                                        }
                                    } else {
                                        var1808 = false;
                                    }
                                } else {
                                    var1808 = false;
                                }
                            }
                            if (!var1808) {
                                if (this._level == null) {
                                    var1810 = null;
                                } else {
                                    var1810 = this._level.map;
                                }
                                var1812 = cast(null, Int);
                                var1815 = var1584 + var1597 * var1810.wid;
                                if (var1815 >= var1810.fastSpots.length) {
                                    var1818 = false;
                                } else {
                                    var1821 = var1810.fastSpots[var1815];
                                    if (var1821 != null) {
                                        if (var1812 > 31) {
                                            var1825 = var1821.high;
                                        } else {
                                            var1825 = var1821.low;
                                        }
                                        var1818 = var1825 & 1 << var1812 != 0;
                                    } else {
                                        var1818 = false;
                                    }
                                }
                            } else {
                                var1818 = true;
                            }
                            var1831 = !var1818;
                        } else {
                            var1831 = true;
                        }
                        if (var1831) {
                            var1553 = false;
                        } else {
                            var1834 = var1597 - var1575;
                            var1835 = var1584 - var1562;
                            var1837 = (var1834 < 0 ? -var1834 : var1834);
                            var1839 = (var1835 < 0 ? -var1835 : var1835);
                            var1840 = var1837 > var1839;
                            if (var1837 > var1839) {
                                var1598 = var1575;
                                var1599 = var1562;
                                var1600 = var1597;
                                var1601 = var1584;
                            }
                            if (var1600 < var1598) {
                                var1841 = var1598;
                                var1598 = var1600;
                                var1600 = var1841;
                                var1842 = var1599;
                                var1599 = var1601;
                                var1601 = var1842;
                            }
                            var1843 = var1600 - var1598;
                            var1844 = var1601 - var1599;
                            var1848 = Math.floor((var1601 - var1599 < 0 ? -var1844 : var1844));
                            var1852 = Math.floor(var1843 / 2.0);
                            var1853 = var1599;
                            var1854 = (var1599 < var1601 ? 1 : -1);
                            var1855 = true;
                            if (var1840) {
                                var1858 = var1600 + 1;
                                for (var1859 in var1598...var1858) {
                                    if (this._level == null) {
                                        var1861 = null;
                                    } else {
                                        var1861 = this._level.map;
                                    }
                                    if (var1853 >= 0 && var1853 < var1861.wid && var1859 >= 0 && var1859 < var1861.hei) {
                                        if (var1853 >= 0 && var1853 < var1861.wid && var1859 >= 0 && var1859 < var1861.hei) {
                                            wid14 = var1861.wid;
                                            var1883 = var1861.collisions[var1853 + var1859 * var1861.wid] & 1 != 0;
                                        } else {
                                            var1883 = true;
                                        }
                                        if (var1883) {
                                            wid15 = var1861.wid;
                                            if (var1861.collisions[var1853 + var1859 * var1861.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1897 = null;
                                                    } else {
                                                        var1897 = this._level.map;
                                                    }
                                                    if (var1853 >= 0 && var1853 < var1897.wid && var1859 >= 0 && var1859 < var1897.hei) {
                                                        var1903 = var1897.collisions;
                                                        var1904 = var1897.wid;
                                                        var1906 = var1853 + var1859 * var1904;
                                                        var1908 = var1903[var1906];
                                                        if (var1908 & 8 != 0) {
                                                            if (var1853 < 0 || var1853 >= var1897.wid || var1859 + 1 < 0 || var1859 + 1 >= var1897.hei || var1897.collisions[var1853 + (var1859 + 1) * var1897.wid] & 1 != 0) {
                                                                var1952 = var1853 >= 0 && var1853 < var1897.wid && var1859 - 1 >= 0 && var1859 - 1 < var1897.hei && var1897.collisions[var1853 + (var1859 - 1) * var1897.wid] & 512 != 0;
                                                            } else {
                                                                var1952 = true;
                                                            }
                                                        } else {
                                                            var1952 = false;
                                                        }
                                                    } else {
                                                        var1952 = false;
                                                    }
                                                } else {
                                                    var1952 = false;
                                                }
                                            } else {
                                                var1952 = true;
                                            }
                                        } else {
                                            var1952 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1897 = null;
                                            } else {
                                                var1897 = this._level.map;
                                            }
                                            if (var1853 >= 0 && var1853 < var1897.wid && var1859 >= 0 && var1859 < var1897.hei) {
                                                var1903 = var1897.collisions;
                                                var1904 = var1897.wid;
                                                var1906 = var1853 + var1859 * var1904;
                                                var1908 = var1903[var1906];
                                                if (var1908 & 8 != 0) {
                                                    if (var1853 < 0 || var1853 >= var1897.wid || var1859 + 1 < 0 || var1859 + 1 >= var1897.hei || var1897.collisions[var1853 + (var1859 + 1) * var1897.wid] & 1 != 0) {
                                                        var1952 = var1853 >= 0 && var1853 < var1897.wid && var1859 - 1 >= 0 && var1859 - 1 < var1897.hei && var1897.collisions[var1853 + (var1859 - 1) * var1897.wid] & 512 != 0;
                                                    } else {
                                                        var1952 = true;
                                                    }
                                                } else {
                                                    var1952 = false;
                                                }
                                            } else {
                                                var1952 = false;
                                            }
                                        } else {
                                            var1952 = false;
                                        }
                                    }
                                    if (!var1952) {
                                        if (this._level == null) {
                                            var1954 = null;
                                        } else {
                                            var1954 = this._level.map;
                                        }
                                        var1956 = cast(null, Int);
                                        wid16 = var1954.wid;
                                        var1959 = var1853 + var1859 * var1954.wid;
                                        if (var1959 >= var1954.fastSpots.length) {
                                            var112 = false;
                                        } else {
                                            fastSpots6 = cast var1954.fastSpots;
                                            var1964 = var1954.fastSpots[var1959];
                                            if (var1964 != null) {
                                                if (var1956 > 31) {
                                                    var1968 = var1964.high;
                                                } else {
                                                    var1968 = var1964.low;
                                                }
                                                var112 = var1968 & 1 << var1956 != 0;
                                            } else {
                                                var112 = false;
                                            }
                                        }
                                    } else {
                                        var112 = true;
                                    }
                                    if (!var112) {
                                        var1855 = false;
                                        break;
                                    }
                                    var1974 = var1852 - var1848;
                                    var1852 = var1974;
                                    if (var1974 < 0) {
                                        var1853 += var1854;
                                        var1852 += var1843;
                                    }
                                }
                            } else {
                                var1980 = var1600 + 1;
                                for (var1981 in var1598...var1980) {
                                    if (this._level == null) {
                                        var1983 = null;
                                    } else {
                                        var1983 = this._level.map;
                                    }
                                    if (var1981 >= 0 && var1981 < var1983.wid && var1853 >= 0 && var1853 < var1983.hei) {
                                        if (var1981 >= 0 && var1981 < var1983.wid && var1853 >= 0 && var1853 < var1983.hei) {
                                            wid17 = var1983.wid;
                                            var2005 = var1983.collisions[var1981 + var1853 * var1983.wid] & 1 != 0;
                                        } else {
                                            var2005 = true;
                                        }
                                        if (var2005) {
                                            wid18 = var1983.wid;
                                            if (var1983.collisions[var1981 + var1853 * var1983.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var2019 = null;
                                                    } else {
                                                        var2019 = this._level.map;
                                                    }
                                                    if (var1981 >= 0 && var1981 < var2019.wid && var1853 >= 0 && var1853 < var2019.hei) {
                                                        var2025 = var2019.collisions;
                                                        var2026 = var2019.wid;
                                                        var2028 = var1981 + var1853 * var2026;
                                                        var2030 = var2025[var2028];
                                                        if (var2030 & 8 != 0) {
                                                            if (var1981 < 0 || var1981 >= var2019.wid || var1853 + 1 < 0 || var1853 + 1 >= var2019.hei || var2019.collisions[var1981 + (var1853 + 1) * var2019.wid] & 1 != 0) {
                                                                var2074 = var1981 >= 0 && var1981 < var2019.wid && var1853 - 1 >= 0 && var1853 - 1 < var2019.hei && var2019.collisions[var1981 + (var1853 - 1) * var2019.wid] & 512 != 0;
                                                            } else {
                                                                var2074 = true;
                                                            }
                                                        } else {
                                                            var2074 = false;
                                                        }
                                                    } else {
                                                        var2074 = false;
                                                    }
                                                } else {
                                                    var2074 = false;
                                                }
                                            } else {
                                                var2074 = true;
                                            }
                                        } else {
                                            var2074 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var2019 = null;
                                            } else {
                                                var2019 = this._level.map;
                                            }
                                            if (var1981 >= 0 && var1981 < var2019.wid && var1853 >= 0 && var1853 < var2019.hei) {
                                                var2025 = var2019.collisions;
                                                var2026 = var2019.wid;
                                                var2028 = var1981 + var1853 * var2026;
                                                var2030 = var2025[var2028];
                                                if (var2030 & 8 != 0) {
                                                    if (var1981 < 0 || var1981 >= var2019.wid || var1853 + 1 < 0 || var1853 + 1 >= var2019.hei || var2019.collisions[var1981 + (var1853 + 1) * var2019.wid] & 1 != 0) {
                                                        var2074 = var1981 >= 0 && var1981 < var2019.wid && var1853 - 1 >= 0 && var1853 - 1 < var2019.hei && var2019.collisions[var1981 + (var1853 - 1) * var2019.wid] & 512 != 0;
                                                    } else {
                                                        var2074 = true;
                                                    }
                                                } else {
                                                    var2074 = false;
                                                }
                                            } else {
                                                var2074 = false;
                                            }
                                        } else {
                                            var2074 = false;
                                        }
                                    }
                                    if (!var2074) {
                                        if (this._level == null) {
                                            var2076 = null;
                                        } else {
                                            var2076 = this._level.map;
                                        }
                                        var2078 = cast(null, Int);
                                        wid19 = var2076.wid;
                                        var2081 = var1981 + var1853 * var2076.wid;
                                        if (var2081 >= var2076.fastSpots.length) {
                                            var2084 = false;
                                        } else {
                                            fastSpots7 = cast var2076.fastSpots;
                                            var2087 = var2076.fastSpots[var2081];
                                            if (var2087 != null) {
                                                if (var2078 > 31) {
                                                    var2091 = var2087.high;
                                                } else {
                                                    var2091 = var2087.low;
                                                }
                                                var2084 = var2091 & 1 << var2078 != 0;
                                            } else {
                                                var2084 = false;
                                            }
                                        }
                                    } else {
                                        var2084 = true;
                                    }
                                    if (!var2084) {
                                        var1855 = false;
                                        break;
                                    }
                                    var2097 = var1852 - var1848;
                                    var1852 = var2097;
                                    if (var2097 < 0) {
                                        var1853 += var1854;
                                        var1852 += var1843;
                                    }
                                }
                            }
                            var1553 = var1855;
                        }
                    } else {
                        var2101 = var1562;
                        var2102 = var1575;
                        var2103 = var1584;
                        var2104 = var1597;
                        if (false) {
                            var2105 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var2105 = this.isPositionEmpty;
                        }
                        if (var2105(var1562, var1575) && var2105(var1584, var1597)) {
                            var2109 = var1597 - var1575;
                            var2110 = var1584 - var1562;
                            var2112 = (var2109 < 0 ? -var2109 : var2109);
                            var2114 = (var2110 < 0 ? -var2110 : var2110);
                            var2115 = var2112 > var2114;
                            if (var2112 > var2114) {
                                var2101 = var1575;
                                var2102 = var1562;
                                var2103 = var1597;
                                var2104 = var1584;
                            }
                            if (var2103 < var2101) {
                                var2116 = var2101;
                                var2101 = var2103;
                                var2103 = var2116;
                                var2117 = var2102;
                                var2102 = var2104;
                                var2104 = var2117;
                            }
                            var2118 = var2103 - var2101;
                            var2119 = var2104 - var2102;
                            var2123 = Math.floor((var2104 - var2102 < 0 ? -var2119 : var2119));
                            var2127 = Math.floor(var2118 / 2.0);
                            var2128 = var2102;
                            var2129 = (var2102 < var2104 ? 1 : -1);
                            var2130 = true;
                            if (var2115) {
                                var2133 = var2103 + 1;
                                for (var2134 in var2101...var2133) {
                                    var2135 = var2105(var2128, var2134);
                                    if (!var2135) {
                                        var2130 = false;
                                        break;
                                    }
                                    var2137 = var2127 - var2123;
                                    var2127 = var2137;
                                    if (var2137 < 0) {
                                        var2128 += var2129;
                                        var2127 += var2118;
                                    }
                                }
                            } else {
                                var2143 = var2103 + 1;
                                for (var2144 in var2101...var2143) {
                                    var2145 = var2105(var2144, var2128);
                                    if (!var2145) {
                                        var2130 = false;
                                        break;
                                    }
                                    var2147 = var2127 - var2123;
                                    var2127 = var2147;
                                    if (var2147 < 0) {
                                        var2128 += var2129;
                                        var2127 += var2118;
                                    }
                                }
                            }
                            var1553 = var2130;
                        } else {
                            var1553 = false;
                        }
                    }
                }
                var2152 = !var1553;
            } else {
                var2152 = true;
            }
            if (var2152 && this.isFocused) {
                viewport3 = this._level.viewport;
                tw3 = viewport3.tw;
                var2158 = () -> viewport3.zoom;
                if (var2158 == null) {
                    var2159 = null;
                } else {
                    var2159 = () -> cast(var2158(), Float);
                }
                var2160 = (var1) -> viewport3.set_zoom(cast(var1, Float));
                var2161 = var2160;
                tw3.create_(var2159, var2161, null, 1.0, null, 500.0).update(viewport3.updateSizes);
                this.isFocused = false;
            }
        }
        if (this.talkId < this.talks.length && this.isFocused && !this.cd.fastCheck.exists(1115684864)) {
            var cd3: tool.Cooldown = this.cd;
            var var2193: Float = Math.ffloor((4.3 + Math.random() * 0.2999999999999998) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1115684864);
            if (get3 == null || var2193 >= get3.frames || !false) {
                if (var2193 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var2193;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1115684864, var2193);
                        cd3.fastCheck.set(1115684864, cdInst3);
                        cd3.cdList.push(cdInst3);
                    }
                }
            }
            var var2218: String = this.talks[this.talkId++];
            if (this.life > 0 && !this.destroyed) {
                super.say(var2218, null, null, null);
                if (this.lastSay != null) {
                    cd4 = this.cd;
                    cd5 = this.cd;
                    get4 = this.cd.fastCheck.get(226492416);
                    if (get4 == null) {
                        var2232 = 0.0;
                    } else {
                        var2232 = get4.frames;
                    }
                    var2244 = Math.ffloor(var2232 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(226492416);
                    if (get5 == null || var2244 >= get5.frames || !false) {
                        if (var2244 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var2244;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(226492416, var2244);
                                cd4.fastCheck.set(226492416, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function onAttackMissedEarly(atk: tool.atk.AttackData): Void {
        var var13: Bool;
        var var36: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var52: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var100: Float;
        var var112: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var atkSource: Entity = atk.source;
        if (Std.downcast(atkSource, en.mob.S_Cat) != null) {
            var cd2: tool.Cooldown = this.cd;
            var var32: Float = 8.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1201668096)) {
                var13 = true;
            } else {
                var36 = Math.ffloor(var32 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1201668096);
                if (get2 == null || var36 >= get2.frames || !false) {
                    if (var36 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var36;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1201668096, var36);
                            cd2.fastCheck.set(1201668096, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var52 = !var13;
        } else {
            var52 = false;
        }
        if (var52) {
            var cd3: tool.Cooldown = this.cd;
            var var67: Float = Math.ffloor((4.3 + Math.random() * 0.2999999999999998) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1115684864);
            if (get3 == null || var67 >= get3.frames || !false) {
                if (var67 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var67;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1115684864, var67);
                        cd3.fastCheck.set(1115684864, cdInst3);
                        cd3.cdList.push(cdInst3);
                    }
                }
            }
            var var24: String = this.catReacts[Std.random(this.catReacts.length)];
            if (this.life > 0 && !this.destroyed) {
                super.say(var24, null, null, null);
                if (this.lastSay != null) {
                    cd4 = this.cd;
                    cd5 = this.cd;
                    get4 = this.cd.fastCheck.get(226492416);
                    if (get4 == null) {
                        var100 = 0.0;
                    } else {
                        var100 = get4.frames;
                    }
                    var112 = Math.ffloor(var100 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(226492416);
                    if (get5 == null || var112 >= get5.frames || !false) {
                        if (var112 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var112;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(226492416, var112);
                                cd4.fastCheck.set(226492416, cdInst2);
                                cd4.cdList.push(cdInst2);
                            }
                        }
                    }
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.CursedChest.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.CursedChest.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out6: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.isOpen ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.opener);
        var contents2: Array<tool.InventItem> = cast this.contents;
        if (contents2 == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 0;
        } else {
            var var35: Int = contents2.length + 1;
            if (var35 >= 0 && var35 < 128) {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = var35;
            } else {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b5 = (@:privateAccess out5.b);
                pos5 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos5 + 1;
                b5[pos5] = 128;
                out6 = __ctx.out;
                if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                    (@:privateAccess out6.__expand(0));
                }
                (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), var35);
                @:privateAccess out6.pos += 4;
            }
            for (var14 in contents2) {
                __ctx.addKnownRef(var14);
            }
        }
        var popDir2: Int = this.popDir;
        if (popDir2 >= 0 && popDir2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = popDir2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out8.b);
            var pos7: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos7 + 1;
            b7[pos7] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), popDir2);
            @:privateAccess out9.pos += 4;
        }
        var popIdx2: Int = this.popIdx;
        if (popIdx2 >= 0 && popIdx2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = popIdx2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), popIdx2);
            @:privateAccess out12.pos += 4;
        }
        var originX2: Float = this.originX;
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
            (@:privateAccess out13.__expand(0));
        }
        if ((@:privateAccess out13.pos) & 3 == 0) {
            (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), originX2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, originX2);
            ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out13.pos += 4;
        var originY2: Float = this.originY;
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
            (@:privateAccess out14.__expand(0));
        }
        if ((@:privateAccess out14.pos) & 3 == 0) {
            (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), originY2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, originY2);
            ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out14.pos += 4;
        var chainFall2: Float = this.chainFall;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), chainFall2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, chainFall2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        var var209: Int = (this.isFocused ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out16.b);
        var pos10: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos10 + 1;
        b10[pos10] = var209;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isOpen");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("opener");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("contents");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("tool.InventItem") : Dynamic)));
        schema.fieldsNames.push("popDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("popIdx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("originX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("originY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("chainFall");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("isFocused");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.CursedChest.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isOpen = false;
        this.chainFall = 0.0;
        this.talkId = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var13: Array<tool.InventItem>;
        var e0: tool.InventItem;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isOpen = input2.get(inPos2) != 0;
        this.opener = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var31: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var33: Int = input3.get(inPos3);
        if (var33 == 128) {
            var33 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var33 == 0) {
            var13 = null;
        } else {
            var13 = ([] : Array<tool.InventItem>);
            var var44: Int = var33 - 1;
            for (var16 in 0...var44) {
                e0 = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
                var13[var16] = e0;
            }
        }
        this.contents = var13;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var49: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var51: Int = input4.get(inPos4);
        if (var51 == 128) {
            var51 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.popDir = var51;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var61: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var63: Int = input5.get(inPos5);
        if (var63 == 128) {
            var63 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.popIdx = var63;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.originX = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.originY = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.chainFall = float3;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.isFocused = input6.get(inPos6) != 0;
    }
}
