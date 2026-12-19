// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Bar;
import ui.ControlLabel;
import ui.FlowBox;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.hud.Count;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class ForgeLegendary extends Process {
    public var controller: tool.Controller.ControllerAccess;
    public var fb: FlowBox;
    public var title: Text;
    public var subText: Text;
    public var line: HSprite;
    public var fxSb: h2d.SpriteBatch;
    public var fxPool: ParticlePool;
    public var cursor: h2d.TileGroup.ScaleGrid;
    public var fBars: h2d.Flow;
    public var fCount: h2d.Flow;
    public var count: Count;
    public var choices: Array<{ var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; }>;
    public var currentIdx: Int;
    public var isPush: Bool;
    public var cpBaseX: Float;
    public var invests: Int;

    public function new() {
        this.invests = 0;
        this.cpBaseX = Math.NaN;
        this.isPush = false;
        super(Main.ME);
        if (pr.Game.ME == null) {
            throw "A game is needed for this UI!";
        }
        var var13: Bool;
        if (pr.Game.ME.hero != null) {
            var hero2: en.Hero = pr.Game.ME.hero;
            var13 = !(hero2.life > 0 && !hero2.destroyed);
        } else {
            var13 = true;
        }
        if (var13) {
            throw "A hero is needed for this UI!";
        }
        Main.ME.user.story.counters.set("sawForge", 1);
        pr.Game.ME.modalPause(false);
        pr.Game.ME.hud.hide(null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        var controller2: tool.Controller = Boot.ME.controller;
        this.controller = controller2.createAccess("forge", true);
        this.choices = ([] : Array<{ var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; }>);
        this.currentIdx = 0;
        var cd2: Cooldown = this.cd;
        var var34: Float = Math.ffloor(0.15 * this.cd.baseFps * 1000.0);
        var34 /= 1000.0;
        var var38: CdInst = cd2._getCdObject(33554432);
        if (var38 == null || !(var34 < var38.frames) || !false) {
            if (var34 <= 0.0) {
                if (var38 != null) {
                    cd2.cdList.remove(var38);
                    var38.frames = 0.0;
                    var38.cb = null;
                    cd2.fastCheck.remove(var38.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var38 != null) {
                    var38.frames = var34;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var34));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var34 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var var125: CdInst;
                    var125 = cd2._getCdObject(33554432);
                    if (var125 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var125.cb = null;
                }
            }
        }
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 10, cast 10);
        this.root.addChildAt(this.fb, 1);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.fb.padBot = cast 10;
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "FORGE LÉGENDAIRE", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Align.MultilineCenter);
        var fb2: FlowBox = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (fb2 != null) {
            fb2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        this.line.alpha = cast(v02, Float);
        this.subText = Assets.makeText(null, null, true, this.fb);
        this.cursor = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        var var177: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(2);
        var177[0] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: null };
        var177[1] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var177));
        this.fCount = new h2d.Flow(null);
        this.fCount.set_horizontalAlign(h2d.FlowAlign.Right);
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconCell", 0, (null : libs.heaps.slib.TileFlipMode)), this.fCount);
        this.choices = ([] : Array<{ var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; }>);
        this.fBars = new h2d.Flow(this.fb);
        this.fBars.set_isVertical(true);
        this.fBars.set_horizontalAlign(h2d.FlowAlign.Left);
        this.fBars.onBeforeReflow = () -> this.fBars.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        this.count.setValue(pr.Game.ME.hero.cells, false);
        this.title.set_text(GetText.inlineL113(Lang.t, "FORGE LÉGENDAIRE", null));
        this.subText.set_text(GetText.inlineL113(Lang.t, "Investir des cellules augmente de façon {permanente@PE} la fréquence des objets de qualité.", null));
        var count2: Count = this.count;
        var get2: Int = cast(Text.COLORS.get("CE"), Int);
        count2.text.set_textColor(get2);
        this.initLegendaryForge();
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new h2d.SpriteBatch(assetsFx2.pages[0], null);
        this.root.addChildAt(this.fxSb, 999);
        this.fxSb.blendMode = h2d.BlendMode.Add;
        this.fxSb.hasRotationScale = true;
        this.fxSb.smooth = false;
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxPool = new ParticlePool(assetsFx.pages[0], 2048, 30);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        this.currentIdx = 0;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var var307: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var307 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var307 = hxd.Window.getInstance().get_height();
        }
        fb3.posChanged = true;
        fb3.y -= var307;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var97: (Void -> Dynamic) = () -> this.fb.y;
        var var98: (Void -> Float);
        if (var97 == null) {
            var98 = null;
        } else {
            var98 = () -> cast(var97(), Float);
        }
        var var99: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var var100: ((Float) -> Void);
        var100 = var99;
        var fbY: Float = this.fb.y;
        var var320: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var320 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var320 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var98, var100, null, fbY + var320, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var var17: (Void -> Float);
        var var19: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fCount.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.fCount.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 100.0);
        var arg0Tw2: Tweenie = this.tw;
        var var16: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var16 == null) {
            var17 = null;
        } else {
            var17 = () -> cast(var16(), Float);
        }
        var var18: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var19 = var18;
        _tween = Tweenie.inlineL357(arg0Tw2, var17, var19, null, 1.0, 100.0);
    };
    }

    public function initLegendaryForge(): Void {
        var var76: Int = Main.ME.user.itemMeta.f_getMaxUpgradeLevel() + 1;
        for (upLevel in 1...var76) {
            var f: FlowBox;
            f = FlowBox.createBoxMain(this.fBars, 10, 10, 0);
            var fBox: UIBox;
            fBox = f.box;
            f.box.alpha = 0.2;
            f.set_horizontalAlign(h2d.FlowAlign.Left);
            f.set_verticalAlign(h2d.FlowAlign.Middle);
            var lFlow: h2d.Flow;
            lFlow = new h2d.Flow(f);
            lFlow.set_isVertical(true);
            var tf: Text;
            tf = Assets.makeText(null, null, true, lFlow);
            var subTf: Text;
            subTf = Assets.makeText(null, null, false, lFlow);
            var var88: Main;
            var88 = Main.ME;
            var user2: User;
            user2 = var88.user;
            var bar2: Bar;
            bar2 = new Bar((var88.user.itemMeta.f_isBarComplete(upLevel) ? "life" : "cell"), f);
            var ch: { var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; };
            ch = this.registerChoice(f, bar2, this.onTryToInvest.bind(upLevel), upLevel);
            f.set_enableInteractive(true);
            var fInteractive: h2d.Interactive;
            fInteractive = f.interactive;
            f.interactive.set_cursor(hxd.Cursor.Button);
            f.interactive.onPush = (this_) -> {
        var indexOf2: Int = this.choices.indexOf(ch, null);
        this.updateCursor(indexOf2);
        this.isPush = true;
        return;
    };
            var fInteractive3: h2d.Interactive;
            fInteractive3 = f.interactive;
            var fInteractive2: h2d.Interactive;
            fInteractive2 = f.interactive;
            fInteractive3.onRelease = f.interactive.onOut = (e) -> this.isPush = false;
            f.interactive.onMove = (this_) -> {
        var indexOf2: Int = this.choices.indexOf(ch, null);
        this.updateCursor(indexOf2);
        return;
    };
            var quantityText: Text;
            quantityText = Assets.makeText(null, null, true, f);
            f.getProperties(quantityText).set_isAbsolute(true);
            var steps: Array<h2d.Graphics>;
            steps = ([] : Array<h2d.Graphics>);
            if (0.0 < 0.05) {
                var f_getIngameLootRatio5: Float;
                f_getIngameLootRatio5 = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
                var var124: Float;
                if (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) < f_getIngameLootRatio5) {
                    var124 = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
                } else {
                    var124 = Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel);
                }
                var var129: Float;
                var129 = var124 / 0.05;
                var var134: Int;
                var134 = Std.int((var129 > 0.0 ? var129 + 0.5 : (var129 < 0.0 ? var129 - 0.5 : 0.0)));
                var var138: Float;
                var138 = bar2.innerWid / var134;
                for (var43 in 1...var134) {
                    var var144: h2d.Graphics;
                    if (steps[var43 - 1] != null) {
                        var144 = steps[var43 - 1];
                    } else {
                        var144 = new h2d.Graphics(bar2);
                    }
                    var144.clear();
                    var144.lineStyle(Std.int(this.get_pixelScale()), 16777215, 0.4);
                    var var154: Float;
                    var154 = bar2.padX + var138 * var43 - (Std.int(this.get_pixelScale()) >> 1);
                    var var160: Float;
                    var160 = bar2.padY + Std.int(this.get_pixelScale() * 2.0);
                    var144.flush();
                    var var66: Float;
                    var66 = var154 * var144.ma;
                    var66 += var160 * var144.mc;
                    var66 += var144.mx;
                    var144.addVertex(var154, var160, var144.curR, var144.curG, var144.curB, var144.curA, var66, var154 * var144.mb + var160 * var144.md + var144.my);
                    var var179: Float;
                    var179 = bar2.padX + var138 * var43 - (Std.int(this.get_pixelScale()) >> 1);
                    var var189: Float;
                    var189 = bar2.padY + bar2.innerHei - Std.int(this.get_pixelScale() * 2.0);
                    var var68: Float;
                    var68 = var179 * var144.ma;
                    var68 += var189 * var144.mc;
                    var68 += var144.mx;
                    var144.addVertex(var179, var189, var144.curR, var144.curG, var144.curB, var144.curA, var68, var179 * var144.mb + var189 * var144.md + var144.my);
                    if (steps[var43 - 1] == null) {
                        steps.push(var144);
                    }
                }
            }
            f.onBeforeReflow = () -> {
        var maxRatio: Float;
        var maxCellsOnCurrentBC: Float;
        var var169: String;
        var var177: Int;
        var var181: Int;
        var t: h2d.col.Point;
        var i: Int;
        var var34: tool.FxTileCache;
        var var36: Array<Dynamic>;
        var var37: Array<Dynamic>;
        var var186: Int;
        var var187: Int;
        var var39: tool.FxTileCache.FxTile;
        var var188: Float;
        var var195: Float;
        var var42: Float;
        var var43: Float;
        var var202: Float;
        var var46: Float;
        var p: HParticle;
        var var209: Int;
        var var38: UInt;
        var var51: Float;
        var var61: Float;
        var var52: Float;
        var var215: Float;
        var var218: Float;
        var var220: Float;
        var var223: Float;
        var var63: Float;
        var var228: Float;
        var var230: Float;
        var var233: Float;
        var var235: Float;
        var var237: Float;
        var var65: Float;
        var var241: Float;
        var var243: Float;
        var var246: Float;
        var var248: Float;
        var var251: Float;
        var var253: Int;
        var var254: Int;
        var var255: Int;
        var var259: Float;
        var var261: Int;
        var var262: Int;
        var var263: Int;
        var var269: Float;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var308: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var312: LibGroup;
        var var315: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var382: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var387: LibGroup;
        var var390: FrameData;
        var pivot4: SpritePivot;
        var lib6: SpriteLib;
        var groupName6: String;
        var var466: LibGroup;
        var lib7: SpriteLib;
        var groupName7: String;
        var var471: LibGroup;
        var var474: FrameData;
        var text: Text;
        var var649: Float;
        var var675: h2d.Graphics;
        var var679: ForgeLegendary;
        var pixelScale: (Void -> Float);
        var var685: Bar;
        var padX2: Int;
        var var690: Float;
        var var691: ForgeLegendary;
        var pixelScale2: (Void -> Float);
        var var697: Float;
        var padY2: Int;
        var var700: ForgeLegendary;
        var pixelScale3: (Void -> Float);
        var var706: Float;
        var ma2: Float;
        var var106: Float;
        var mx2: Float;
        var var714: Bar;
        var padX3: Int;
        var var719: Float;
        var var720: ForgeLegendary;
        var pixelScale4: (Void -> Float);
        var var727: Float;
        var padY3: Int;
        var var730: Bar;
        var innerHei2: Int;
        var var732: Int;
        var var733: ForgeLegendary;
        var pixelScale5: (Void -> Float);
        var var740: Float;
        var ma3: Float;
        var var108: Float;
        var mc2: Float;
        var mx3: Float;
        var mb2: Float;
        var var750: Float;
        var md2: Float;
        var var752: Float;
        var my2: Float;
        var r: Float = Main.ME.user.itemMeta.f_getRawInvestedRatio(upLevel);
        var f_getIngameLootRatio2: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
        if (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) < f_getIngameLootRatio2) {
            maxRatio = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
        } else {
            maxRatio = Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel);
        }
        var maxWidth2: Null<Int> = f.set_maxWidth(this.fb.minWidth);
        f.set_minWidth(maxWidth2);
        var pct: Int = Std.int(Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel) * 100.0);
        var cellInvested: Float = Main.ME.user.itemMeta.f_getInvestedCells(upLevel);
        if (cellInvested < Main.ME.user.itemMeta.f_getMaxCellsOnCurrentBC(upLevel)) {
            maxCellsOnCurrentBC = Main.ME.user.itemMeta.f_getMaxCellsOnCurrentBC(upLevel);
        } else {
            maxCellsOnCurrentBC = cellInvested;
        }
        tf.set_text("");
        subTf.set_text("");
        if (pct <= 0) {
            if (Main.ME.user.itemMeta.f_canInvestOn(upLevel)) {
                var169 = GetText.inlineL113(Lang.t, "::pct::% des objets trouvés seront de qualité \"::q::\".", { _pct: pct, _q: Lang.getRawItemUpgradeSuffix(upLevel, false) });
                tf.set_text(var169);
                tf.set_textColor(16777215);
                var177 = Std.int(this.get_pixelScale() * 280.0);
                tf.maxWidthWanted = var177;
                tf.onResize();
                var181 = ch.previousPrct;
                if (var181 != -1 && ch.previousPrct < pct) {
                    t = this.root.globalToLocal(tf.localToGlobal(null));
                    i = 0;
                    while (i < 200) {
                        i++;
                        var34 = Assets.fxTile;
                        var36 = var34._fxDotWhite;
                        var37 = var34._fxDotWhite;
                        var186 = var37.length;
                        var187 = Std.random(var37.length);
                        var39 = var36[var187];
                        var188 = t.x;
                        var195 = Std.int(tf.get_textWidth() * tf.scaleX);
                        var42 = Math.random();
                        var43 = t.y;
                        var202 = Std.int(tf.get_textHeight() * tf.scaleY);
                        var46 = Math.random();
                        p = this.fxPool.alloc(this.fxSb, var39, var188 + var42 * var195, var43 + var46 * var202, false, null, null);
                        var209 = cast(Text.COLORS.get("CE"), Int);
                        var38 = 16777215;
                        var38 = var38 >>> 16;
                        var51 = var38;
                        var38 = var209 >>> 16;
                        var61 = var38;
                        var52 = var51 + (var61 - var51) * 1.0;
                        var215 = (var51 + (var61 - var51) * 1.0 > 0.0 ? var52 + 0.5 : (var52 < 0.0 ? var52 - 0.5 : 0.0));
                        var38 = Std.int(var215);
                        var218 = var38;
                        var220 = var218 / 255.0;
                        p.r = var220;
                        var38 = 16777215;
                        var38 = var38 >>> 8;
                        var38 = var38 & 255;
                        var223 = var38;
                        var38 = var209 >>> 8;
                        var38 = var38 & 255;
                        var63 = var38;
                        var228 = var223 + (var63 - var223) * 1.0;
                        var230 = (var223 + (var63 - var223) * 1.0 > 0.0 ? var228 + 0.5 : (var228 < 0.0 ? var228 - 0.5 : 0.0));
                        var38 = Std.int(var230);
                        var233 = var38;
                        var235 = var233 / 255.0;
                        p.g = var235;
                        var38 = 16777215;
                        var38 = var38 & 255;
                        var237 = var38;
                        var38 = var209 & 255;
                        var65 = var38;
                        var241 = var237 + (var65 - var237) * 1.0;
                        var243 = (var237 + (var65 - var237) * 1.0 > 0.0 ? var241 + 0.5 : (var241 < 0.0 ? var241 - 0.5 : 0.0));
                        var38 = Std.int(var243);
                        var246 = var38;
                        var248 = var246 / 255.0;
                        p.b = var248;
                        var51 = Math.random();
                        var51 *= 2.9;
                        var251 = 0.1 + var51;
                        var253 = Std.random(2);
                        var38 = 2;
                        var254 = var253 * var38;
                        var38 = 1;
                        var255 = var254 - var38;
                        var51 = var255;
                        p.dx = var251 * var51;
                        var51 = Math.random();
                        var51 *= 2.9;
                        var259 = 0.1 + var51;
                        var261 = Std.random(2);
                        var38 = 2;
                        var262 = var261 * var38;
                        var38 = 1;
                        var263 = var262 - var38;
                        var51 = var263;
                        p.dy = var259 * var51;
                        var269 = (1.0 + Math.random()) * this.get_pixelScale();
                        p.setScale(var269);
                        var51 = Math.random();
                        var51 *= 0.4;
                        p.set_lifeS(0.1 + var51);
                    }
                }
                ch.previousPrct = pct;
            }
        } else {
            var169 = GetText.inlineL113(Lang.t, "::pct::% des objets trouvés seront de qualité \"::q::\".", { _pct: pct, _q: Lang.getRawItemUpgradeSuffix(upLevel, false) });
            tf.set_text(var169);
            tf.set_textColor(16777215);
            var177 = Std.int(this.get_pixelScale() * 280.0);
            tf.maxWidthWanted = var177;
            tf.onResize();
            var181 = ch.previousPrct;
            if (var181 != -1 && ch.previousPrct < pct) {
                t = this.root.globalToLocal(tf.localToGlobal(null));
                i = 0;
                while (i < 200) {
                    i++;
                    var34 = Assets.fxTile;
                    var36 = var34._fxDotWhite;
                    var37 = var34._fxDotWhite;
                    var186 = var37.length;
                    var187 = Std.random(var37.length);
                    var39 = var36[var187];
                    var188 = t.x;
                    var195 = Std.int(tf.get_textWidth() * tf.scaleX);
                    var42 = Math.random();
                    var43 = t.y;
                    var202 = Std.int(tf.get_textHeight() * tf.scaleY);
                    var46 = Math.random();
                    p = this.fxPool.alloc(this.fxSb, var39, var188 + var42 * var195, var43 + var46 * var202, false, null, null);
                    var209 = cast(Text.COLORS.get("CE"), Int);
                    var38 = 16777215;
                    var38 = var38 >>> 16;
                    var51 = var38;
                    var38 = var209 >>> 16;
                    var61 = var38;
                    var52 = var51 + (var61 - var51) * 1.0;
                    var215 = (var51 + (var61 - var51) * 1.0 > 0.0 ? var52 + 0.5 : (var52 < 0.0 ? var52 - 0.5 : 0.0));
                    var38 = Std.int(var215);
                    var218 = var38;
                    var220 = var218 / 255.0;
                    p.r = var220;
                    var38 = 16777215;
                    var38 = var38 >>> 8;
                    var38 = var38 & 255;
                    var223 = var38;
                    var38 = var209 >>> 8;
                    var38 = var38 & 255;
                    var63 = var38;
                    var228 = var223 + (var63 - var223) * 1.0;
                    var230 = (var223 + (var63 - var223) * 1.0 > 0.0 ? var228 + 0.5 : (var228 < 0.0 ? var228 - 0.5 : 0.0));
                    var38 = Std.int(var230);
                    var233 = var38;
                    var235 = var233 / 255.0;
                    p.g = var235;
                    var38 = 16777215;
                    var38 = var38 & 255;
                    var237 = var38;
                    var38 = var209 & 255;
                    var65 = var38;
                    var241 = var237 + (var65 - var237) * 1.0;
                    var243 = (var237 + (var65 - var237) * 1.0 > 0.0 ? var241 + 0.5 : (var241 < 0.0 ? var241 - 0.5 : 0.0));
                    var38 = Std.int(var243);
                    var246 = var38;
                    var248 = var246 / 255.0;
                    p.b = var248;
                    var51 = Math.random();
                    var51 *= 2.9;
                    var251 = 0.1 + var51;
                    var253 = Std.random(2);
                    var38 = 2;
                    var254 = var253 * var38;
                    var38 = 1;
                    var255 = var254 - var38;
                    var51 = var255;
                    p.dx = var251 * var51;
                    var51 = Math.random();
                    var51 *= 2.9;
                    var259 = 0.1 + var51;
                    var261 = Std.random(2);
                    var38 = 2;
                    var262 = var261 * var38;
                    var38 = 1;
                    var263 = var262 - var38;
                    var51 = var263;
                    p.dy = var259 * var51;
                    var269 = (1.0 + Math.random()) * this.get_pixelScale();
                    p.setScale(var269);
                    var51 = Math.random();
                    var51 *= 0.4;
                    p.set_lifeS(0.1 + var51);
                }
            }
            ch.previousPrct = pct;
        }
        if (Main.ME.user.itemMeta.f_isBarComplete(upLevel)) {
            var primaryLeft2: HSprite = bar2.primaryLeft;
            var var283: String = "life" + "StartEnd";
            var zzLib0: Dynamic = null;
            if (zzLib0 != null) {
                if (zzLib0.pages == null || zzLib0.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var283 == null) {
                    primaryLeft2.groupName = null;
                    primaryLeft2.group = null;
                    primaryLeft2.frameData = null;
                }
                if (primaryLeft2.allocated && primaryLeft2.lib != null) {
                    primaryLeft2.lib.removeChild(primaryLeft2);
                }
                primaryLeft2.lib = zzLib0;
                if (primaryLeft2.allocated) {
                    primaryLeft2.lib.addChild(primaryLeft2);
                }
                if (primaryLeft2.pivot.isUndefined) {
                    pivot2 = primaryLeft2.pivot;
                    pivot2.centerFactorX = primaryLeft2.lib.defaultCenterX;
                    pivot2.centerFactorY = primaryLeft2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (var283 != null && var283 != primaryLeft2.groupName) {
                primaryLeft2.groupName = var283;
            }
            if (!primaryLeft2.destroyed && primaryLeft2.lib != null && primaryLeft2.groupName != null) {
                lib3 = primaryLeft2.lib;
                groupName2 = primaryLeft2.groupName;
                if (groupName2 == null) {
                    var308 = lib3.currentGroup;
                } else {
                    var308 = lib3.groups.get(groupName2);
                }
                primaryLeft2.group = var308;
                lib2 = primaryLeft2.lib;
                groupName3 = primaryLeft2.groupName;
                if (groupName3 == null) {
                    var312 = lib2.currentGroup;
                } else {
                    var312 = lib2.groups.get(groupName3);
                }
                if (var312 == null) {
                    var315 = null;
                } else {
                    var315 = var312.frames[0];
                }
                primaryLeft2.frameData = var315;
                if (primaryLeft2.frameData == null) {
                    throw 'Unknown frame: ${primaryLeft2.groupName}(${0})';
                }
                if (primaryLeft2.rawTile == null) {
                    primaryLeft2.rawTile = primaryLeft2.lib.pages[primaryLeft2.frameData.page].clone();
                } else {
                    primaryLeft2.rawTile.setTexture(primaryLeft2.lib.pages[primaryLeft2.frameData.page].innerTex);
                }
                if (primaryLeft2.lastPage != primaryLeft2.frameData.page && primaryLeft2.onPageChange != null) {
                    primaryLeft2.onPageChange();
                }
                primaryLeft2.lastPage = primaryLeft2.frameData.page;
                primaryLeft2.setFrame(0);
            } else {
                primaryLeft2.setEmptyTexture();
            }
            var primaryRight2: HSprite = bar2.primaryRight;
            var var351: String = "life" + "StartEnd";
            var zzLib1: Dynamic = null;
            if (zzLib1 != null) {
                if (zzLib1.pages == null || zzLib1.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var351 == null) {
                    primaryRight2.groupName = null;
                    primaryRight2.group = null;
                    primaryRight2.frameData = null;
                }
                if (primaryRight2.allocated && primaryRight2.lib != null) {
                    primaryRight2.lib.removeChild(primaryRight2);
                }
                primaryRight2.lib = zzLib1;
                if (primaryRight2.allocated) {
                    primaryRight2.lib.addChild(primaryRight2);
                }
                if (primaryRight2.pivot.isUndefined) {
                    pivot3 = primaryRight2.pivot;
                    pivot3.centerFactorX = primaryRight2.lib.defaultCenterX;
                    pivot3.centerFactorY = primaryRight2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (var351 != null && var351 != primaryRight2.groupName) {
                primaryRight2.groupName = var351;
            }
            if (!primaryRight2.destroyed && primaryRight2.lib != null && primaryRight2.groupName != null) {
                lib4 = primaryRight2.lib;
                groupName4 = primaryRight2.groupName;
                if (groupName4 == null) {
                    var382 = lib4.currentGroup;
                } else {
                    var382 = lib4.groups.get(groupName4);
                }
                primaryRight2.group = var382;
                lib5 = primaryRight2.lib;
                groupName5 = primaryRight2.groupName;
                if (groupName5 == null) {
                    var387 = lib5.currentGroup;
                } else {
                    var387 = lib5.groups.get(groupName5);
                }
                if (var387 == null) {
                    var390 = null;
                } else {
                    var390 = var387.frames[0];
                }
                primaryRight2.frameData = var390;
                if (primaryRight2.frameData == null) {
                    throw 'Unknown frame: ${primaryRight2.groupName}(${0})';
                }
                if (primaryRight2.rawTile == null) {
                    primaryRight2.rawTile = primaryRight2.lib.pages[primaryRight2.frameData.page].clone();
                } else {
                    primaryRight2.rawTile.setTexture(primaryRight2.lib.pages[primaryRight2.frameData.page].innerTex);
                }
                if (primaryRight2.lastPage != primaryRight2.frameData.page && primaryRight2.onPageChange != null) {
                    primaryRight2.onPageChange();
                }
                primaryRight2.lastPage = primaryRight2.frameData.page;
                primaryRight2.setFrame(0);
            } else {
                primaryRight2.setEmptyTexture();
            }
            var primary2: HSprite = bar2.primary;
            var var435: String = "life" + "Full";
            var zzLib2: Dynamic = null;
            if (zzLib2 != null) {
                if (zzLib2.pages == null || zzLib2.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var435 == null) {
                    primary2.groupName = null;
                    primary2.group = null;
                    primary2.frameData = null;
                }
                if (primary2.allocated && primary2.lib != null) {
                    primary2.lib.removeChild(primary2);
                }
                primary2.lib = zzLib2;
                if (primary2.allocated) {
                    primary2.lib.addChild(primary2);
                }
                if (primary2.pivot.isUndefined) {
                    pivot4 = primary2.pivot;
                    pivot4.centerFactorX = primary2.lib.defaultCenterX;
                    pivot4.centerFactorY = primary2.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                }
            }
            if (var435 != null && var435 != primary2.groupName) {
                primary2.groupName = var435;
            }
            if (!primary2.destroyed && primary2.lib != null && primary2.groupName != null) {
                lib6 = primary2.lib;
                groupName6 = primary2.groupName;
                if (groupName6 == null) {
                    var466 = lib6.currentGroup;
                } else {
                    var466 = lib6.groups.get(groupName6);
                }
                primary2.group = var466;
                lib7 = primary2.lib;
                groupName7 = primary2.groupName;
                if (groupName7 == null) {
                    var471 = lib7.currentGroup;
                } else {
                    var471 = lib7.groups.get(groupName7);
                }
                if (var471 == null) {
                    var474 = null;
                } else {
                    var474 = var471.frames[0];
                }
                primary2.frameData = var474;
                if (primary2.frameData == null) {
                    throw 'Unknown frame: ${primary2.groupName}(${0})';
                }
                if (primary2.rawTile == null) {
                    primary2.rawTile = primary2.lib.pages[primary2.frameData.page].clone();
                } else {
                    primary2.rawTile.setTexture(primary2.lib.pages[primary2.frameData.page].innerTex);
                }
                if (primary2.lastPage != primary2.frameData.page && primary2.onPageChange != null) {
                    primary2.onPageChange();
                }
                primary2.lastPage = primary2.frameData.page;
                primary2.setFrame(0);
            } else {
                primary2.setEmptyTexture();
            }
            tf.set_textColor(2415488);
        } else {
            var textLength: Int = tf.text.length;
            if (textLength == 0) {
                text = tf;
            } else {
                text = subTf;
            }
            var userItemMeta: tool.ItemMetaManager = Main.ME.user.itemMeta;
            var f_getIngameLootRatio3: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
            var nReq: Int = userItemMeta.f_getMinBCRequiredCurrent(upLevel, f_getIngameLootRatio3);
            if (upLevel > 1) {
                if (!Main.ME.user.itemMeta.f_isBarComplete(upLevel - 1)) {
                    text.set_textColor(16711680);
                    text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( Jauge précédente incomplète )", null));
                } else {
                    if (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) != 0.0) {
                        if (pct > 0 && !Main.ME.user.itemMeta.f_canInvestOn(upLevel)) {
                            text.set_textColor(16711680);
                            if (nReq == 1) {
                                text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellule de boss requise )", { _num: nReq }));
                            } else {
                                text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellules de boss requises )", { _num: nReq }));
                            }
                        }
                    } else {
                        text.set_textColor(16711680);
                        if (nReq == 1) {
                            text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellule de boss requise )", { _num: nReq }));
                        } else {
                            text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellules de boss requises )", { _num: nReq }));
                        }
                    }
                }
            } else {
                if (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) != 0.0) {
                    if (pct > 0 && !Main.ME.user.itemMeta.f_canInvestOn(upLevel)) {
                        text.set_textColor(16711680);
                        if (nReq == 1) {
                            text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellule de boss requise )", { _num: nReq }));
                        } else {
                            text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellules de boss requises )", { _num: nReq }));
                        }
                    }
                } else {
                    text.set_textColor(16711680);
                    if (nReq == 1) {
                        text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellule de boss requise )", { _num: nReq }));
                    } else {
                        text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellules de boss requises )", { _num: nReq }));
                    }
                }
            }
        }
        tf.onResize();
        subTf.onResize();
        var var575: Int = Std.int(cast(f.maxWidth, Int) * 0.6);
        lFlow.getProperties(tf).minWidth = var575;
        var var21: Int = Std.int(cast(f.maxWidth, Int) * 0.6);
        lFlow.getProperties(subTf).minWidth = var21;
        var var592: Int = Std.int(this.get_pixelScale() * 7.0);
        var38 = lFlow.set_verticalSpacing(var592);
        lFlow.reflow();
        var langT: GetText = Lang.t;
        var var597: hl.Ref<Int> = new hl.Ref(var38);
        var var601: String = (@:privateAccess String.__alloc__(Native.n19131_ftos(cellInvested, var597), var38)) + "/";
        var var602: hl.Ref<Int> = new hl.Ref(var38);
        var var605: String = var601 + (@:privateAccess String.__alloc__(Native.n19131_ftos(maxCellsOnCurrentBC, var602), var38));
        var untranslated2: String = langT.untranslated(var605);
        quantityText.set_text(untranslated2);
        quantityText.onResize();
        var38 = cast(f.minWidth, Int);
        var var612: Float = var38;
        var38 = Std.int(var612 * 0.35 * maxRatio);
        var var621: Int = Std.int(this.get_pixelScale() * 12.0);
        bar2.setInnerSize(var38, var621);
        bar2.updatePrimary(0.0, cellInvested / maxCellsOnCurrentBC);
        var visible: Bool = bar2.set_visible(maxRatio != 0.0);
        quantityText.set_visible(visible);
        if (0.0 < 0.05) {
            var f_getIngameLootRatio4: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
            if (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) < f_getIngameLootRatio4) {
                var649 = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
            } else {
                var649 = Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel);
            }
            var var656: Float = var649 / 0.05;
            var var662: Int = Std.int((var656 > 0.0 ? var656 + 0.5 : (var656 < 0.0 ? var656 - 0.5 : 0.0)));
            var var666: Float = bar2.innerWid / var662;
            for (var94 in 1...var662) {
                if (steps[var94 - 1] != null) {
                    var675 = steps[var94 - 1];
                } else {
                    var675 = new h2d.Graphics(bar2);
                }
                var675.clear();
                var679 = this;
                pixelScale = var679.get_pixelScale;
                var675.lineStyle(Std.int(var679.get_pixelScale()), 16777215, 0.4);
                var685 = bar2;
                padX2 = var685.padX;
                var690 = var685.padX + var666 * var94;
                var691 = this;
                pixelScale2 = var691.get_pixelScale;
                var697 = var690 - (Std.int(var691.get_pixelScale()) >> 1);
                padY2 = bar2.padY;
                var700 = this;
                pixelScale3 = var700.get_pixelScale;
                var706 = padY2 + Std.int(var700.get_pixelScale() * 2.0);
                var675.flush();
                ma2 = var675.ma;
                var106 = var697 * var675.ma;
                var106 += var706 * var675.mc;
                mx2 = var675.mx;
                var106 += var675.mx;
                var675.addVertex(var697, var706, var675.curR, var675.curG, var675.curB, var675.curA, var106, var697 * var675.mb + var706 * var675.md + var675.my);
                var714 = bar2;
                padX3 = var714.padX;
                var719 = var714.padX + var666 * var94;
                var720 = this;
                pixelScale4 = var720.get_pixelScale;
                var727 = var719 - (Std.int(var720.get_pixelScale()) >> 1);
                padY3 = bar2.padY;
                var730 = bar2;
                innerHei2 = var730.innerHei;
                var732 = padY3 + var730.innerHei;
                var733 = this;
                pixelScale5 = var733.get_pixelScale;
                var740 = var732 - Std.int(var733.get_pixelScale() * 2.0);
                ma3 = var675.ma;
                var108 = var727 * var675.ma;
                mc2 = var675.mc;
                var108 += var740 * var675.mc;
                mx3 = var675.mx;
                var108 += var675.mx;
                mb2 = var675.mb;
                var750 = var727 * var675.mb;
                md2 = var675.md;
                var752 = var750 + var740 * var675.md;
                my2 = var675.my;
                var675.addVertex(var727, var740, var675.curR, var675.curG, var675.curB, var675.curA, var108, var752 + var675.my);
                if (steps[var94 - 1] == null) {
                    steps.push(var675);
                }
            }
        }
        return;
    };
            f.onAfterReflow = () -> {
        var var26: Float = bar2.x - Std.int(quantityText.get_textWidth() * quantityText.scaleX) - Std.int(this.get_pixelScale() * 3.0);
        var y2: Float = bar2.y;
        var outerHei2: Int = bar2.outerHei;
        var textHeight: Int = quantityText.get_textHeight();
        var var32: Text = quantityText;
        var var37: Float = y2 + (outerHei2 - Std.int(textHeight * var32.scaleY) >> 1);
        quantityText.posChanged = true;
        quantityText.x = var26;
        quantityText.posChanged = true;
        quantityText.y = var37;
        return;
    };
        }
        this.fBars.addChild(this.cursor);
        this.fBars.getProperties(this.cursor).set_isAbsolute(true);
    }

    public function updateChoice(): Void {
        for (c in this.choices) {
            c.f.reflow();
        }
    }

    public function registerChoice(f: FlowBox, bar: Bar, cb: (Void -> Bool), upLevel: Int): { var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; } {
        var c: { var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; } = { f: f, bar: bar, cb: cb, previousPrct: -1, upLevel: upLevel };
        this.choices.push(c);
        return c;
    }

    public function updateCursor(id: Int): Void {
        if (id < 0) {
            id = this.choices.length - 1;
        }
        if (id >= this.choices.length) {
            id = 0;
        }
        if (id != this.currentIdx) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.currentIdx = id;
        this.tw.completeAll();
        if (this.choices[this.currentIdx] != null) {
            var pt: h2d.col.Point = this.cursor.parent.globalToLocal(this.choices[this.currentIdx].f.localToGlobal(null));
            var var24: h2d.Tile;
            if (Main.ME.user.itemMeta.f_canInvestOn(this.choices[this.currentIdx].upLevel)) {
                var24 = Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode));
            } else {
                var24 = Assets.ui.getTile("boxSelectRed", 0, (null : libs.heaps.slib.TileFlipMode));
            }
            this.cursor.tile = var24;
            var cursor3: h2d.TileGroup.ScaleGrid = this.cursor;
            var var86: Float = pt.x - Std.int(this.get_pixelScale() * 3.0);
            var var91: Float = pt.y - Std.int(this.get_pixelScale() * 3.0);
            cursor3.posChanged = true;
            cursor3.x = var86;
            cursor3.posChanged = true;
            cursor3.y = var91;
            var cursor4: h2d.TileGroup.ScaleGrid = this.cursor;
            var fBox: UIBox = this.choices[this.currentIdx].f.box;
            var var109: Int = fBox.wid + Std.int(fBox.padH * fBox.get_pixelScale()) * 2;
            var var114: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale: Float = this.get_pixelScale();
            cursor4.set_width(Std.int((var109 + var114) / pixelScale));
            var cursor2: h2d.TileGroup.ScaleGrid = this.cursor;
            var fBox2: UIBox = this.choices[this.currentIdx].f.box;
            var var136: Int = fBox2.hei + Std.int(fBox2.padV * fBox2.get_pixelScale()) * 2;
            var var141: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale2: Float = this.get_pixelScale();
            cursor2.set_height(Std.int((var136 + var141) / pixelScale2));
        }
    }

    public function onTryToInvest(upLevel: Int): Bool {
        if (pr.Game.ME.hero.cells <= 0) {
            return false;
        }
        if (!Main.ME.user.itemMeta.f_canInvestOn(upLevel)) {
            return false;
        }
        var old: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
        pr.Game.ME.hero.substractCells(1);
        Main.ME.user.itemMeta.f_investOn(upLevel);
        this.count.setValue(pr.Game.ME.hero.cells, false);
        var cd2: Cooldown = this.cd;
        var var91: Float = 0.05 * this.cd.baseFps;
        var var23: Bool;
        if (cd2.fastCheck.exists(50331648)) {
            var23 = true;
        } else {
            var var25: Float = Math.ffloor(var91 * 1000.0);
            var25 /= 1000.0;
            var var27: CdInst = cd2._getCdObject(50331648);
            if (var27 == null || !(var25 < var27.frames) || !false) {
                if (var25 <= 0.0) {
                    if (var27 != null) {
                        cd2.cdList.remove(var27);
                        var27.frames = 0.0;
                        var27.cb = null;
                        cd2.fastCheck.remove(var27.k);
                    }
                } else {
                    cd2.fastCheck.set(50331648, true);
                    if (var27 != null) {
                        var27.frames = var25;
                    } else {
                        cd2.cdList.push(new CdInst(50331648, var25));
                    }
                }
                var zzCb1: (Void -> Dynamic) = null;
                if (zzCb1 != null) {
                    if (var25 <= 0.0) {
                        (zzCb1 : () -> Dynamic)();
                    } else {
                        var var100: CdInst;
                        var100 = cd2._getCdObject(50331648);
                        if (var100 == null) {
                            throw 'cannot bind onComplete(${50331648}): cooldown ${50331648} isn\'t running';
                        }
                        var100.cb = null;
                    }
                }
            }
            var23 = false;
        }
        if (!var23) {
            var bar: Bar = this.choices[this.currentIdx].bar;
            var from: h2d.col.Point = this.root.globalToLocal(this.count.icon.localToGlobal(null));
            var to: h2d.col.Point = this.root.globalToLocal(bar.localToGlobal(null));
            var tx: Float = to.x + bar.padX + bar.innerWid * bar.primaryPos.to;
            var icon: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile("iconCell", 0, (null : libs.heaps.slib.TileFlipMode)), null);
            var pixelScale2: Float = this.get_pixelScale();
            icon.posChanged = true;
            icon.scaleX = pixelScale2;
            icon.posChanged = true;
            icon.scaleY = pixelScale2;
            icon.blendMode = h2d.BlendMode.Add;
            this.root.addChildAt(icon, 10);
            icon.posChanged = true;
            icon.x = from.x;
            icon.posChanged = true;
            icon.y = from.y;
            var tw2: Tweenie = this.tw;
            var var56: (Void -> Dynamic) = () -> icon.scaleX;
            var var127: (Void -> Float);
            if (var56 == null) {
                var127 = null;
            } else {
                var127 = () -> cast(var56(), Float);
            }
            var var57: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleX = cast(_setV, Float);
    };
            var var58: ((Float) -> Void);
            var58 = var57;
            var _tween: Tween = Tweenie.inlineL357(tw2, var127, var58, null, icon.scaleX * 0.75, 100.0);
            var tw3: Tweenie = this.tw;
            var var133: (Void -> Dynamic) = () -> icon.scaleY;
            var var134: (Void -> Float);
            if (var133 == null) {
                var134 = null;
            } else {
                var134 = () -> cast(var133(), Float);
            }
            var var135: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.scaleY = cast(_setV, Float);
    };
            var var136: ((Float) -> Void);
            var136 = var135;
            _tween = Tweenie.inlineL357(tw3, var134, var136, null, icon.scaleY * 0.75, 100.0);
            var tw4: Tweenie = this.tw;
            var var146: (Void -> Dynamic) = () -> icon.x;
            var var147: (Void -> Float);
            if (var146 == null) {
                var147 = null;
            } else {
                var147 = () -> cast(var146(), Float);
            }
            var var148: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.x = cast(_setV, Float);
    };
            var var149: ((Float) -> Void);
            var149 = var148;
            _tween = Tweenie.inlineL357(tw4, var147, var149, null, tx, 100.0);
            var tw5: Tweenie = this.tw;
            var var156: (Void -> Dynamic) = () -> icon.y;
            var var157: (Void -> Float);
            if (var156 == null) {
                var157 = null;
            } else {
                var157 = () -> cast(var156(), Float);
            }
            var var158: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        icon.posChanged = true;
        icon.y = cast(_setV, Float);
    };
            var var159: ((Float) -> Void);
            var159 = var158;
            _tween = Tweenie.inlineL357(tw5, var157, var159, null, to.y, 100.0);
            var tween: Tween = _tween;
            _tween.onEnd = () -> {
        var assetsFxTile: tool.FxTileCache;
        var var19: Array<Dynamic>;
        var var21: tool.FxTileCache.FxTile;
        var tX: Float;
        var tY: Float;
        var var62: Bar;
        var innerHei2: Int;
        var var67: Float;
        var var70: Float;
        var p: HParticle;
        var get2: Int;
        var var79: Float;
        var var41: Float;
        var var31: Float;
        var var97: Float;
        var var43: Float;
        var var104: Float;
        var var116: Float;
        var var45: Float;
        var var121: Float;
        var var156: ForgeLegendary;
        var pixelScale: (Void -> Float);
        var root2: h2d.Layers = this.root;
        var var4: Bar = bar;
        var var5: Float = bar.padX;
        var5 += bar.innerWid * bar.primaryPos.to;
        var t: h2d.col.Point = root2.globalToLocal(var4.localToGlobal(new h2d.col.Point(var5, bar.padY)));
        for (i in 0...20) {
            assetsFxTile = Assets.fxTile;
            var19 = assetsFxTile._fxDotWhite;
            var21 = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
            tX = t.x;
            tY = t.y;
            var62 = bar;
            innerHei2 = var62.innerHei;
            var67 = tY + var62.innerHei / 20.0 * i;
            var70 = Math.random() * 3.0;
            p = this.fxPool.alloc(this.fxSb, var21, tX, var67 + var70, false, null, null);
            get2 = cast(Text.COLORS.get("CE"), Int);
            var79 = 16777215 >>> 16;
            var41 = get2 >>> 16;
            var31 = var79 + (var41 - var79) * 1.0;
            p.r = Std.int((var79 + (var41 - var79) * 1.0 > 0.0 ? var31 + 0.5 : (var31 < 0.0 ? var31 - 0.5 : 0.0))) / 255.0;
            var97 = 16777215 >>> 8 & 255;
            var43 = get2 >>> 8 & 255;
            var104 = var97 + (var43 - var97) * 1.0;
            p.g = Std.int((var97 + (var43 - var97) * 1.0 > 0.0 ? var104 + 0.5 : (var104 < 0.0 ? var104 - 0.5 : 0.0))) / 255.0;
            var116 = 16777215 & 255;
            var45 = get2 & 255;
            var121 = var116 + (var45 - var116) * 1.0;
            p.b = Std.int((var116 + (var45 - var116) * 1.0 > 0.0 ? var121 + 0.5 : (var121 < 0.0 ? var121 - 0.5 : 0.0))) / 255.0;
            p.dx = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            p.dy = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            var156 = this;
            pixelScale = var156.get_pixelScale;
            p.scaleX = p.scaleY = var156.get_pixelScale();
            p.set_lifeS(0.1 + Math.random() * 0.19999999999999998);
        }
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        return;
    };
        }
        if (0.0 < 0.05 && Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel) != old) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/upgrade_new_item.wav", hxd.res.Sound) : hxd.res.Sound), null);
        } else {
            var cd3: Cooldown = this.cd;
            var var179: Float = 0.09 * this.cd.baseFps;
            var var74: Bool;
            if (cd3.fastCheck.exists(71303168)) {
                var74 = true;
            } else {
                cd3._setCd(71303168, var179, null);
                var74 = false;
            }
            if (!var74) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/upgrade_invest.wav", hxd.res.Sound) : hxd.res.Sound), null);
            }
        }
        this.invests++;
        return true;
    }

    public function getAddsPerFrame(): Int {
        if (this.invests >= 500) {
            return 25;
        }
        if (this.invests >= 200) {
            return 6;
        }
        if (this.invests >= 50) {
            return 3;
        }
        return (this.invests >= 15 ? 2 : 1);
    }

    public function investAutoFire(): Bool {
        if (this.cd.fastCheck.exists(494927872)) {
            return false;
        }
        var cd3: Cooldown = this.cd;
        var cd2: Cooldown = this.cd;
        var var36: Float;
        if (this.cd.fastCheck.exists(499122176)) {
            var var31: Float = this.invests / 30.0;
            var36 = 0.06 * (1.0 - 0.95 * (var31 < 0.0 ? 0.0 : (var31 > 1.0 ? 1.0 : var31)));
        } else {
            var36 = 0.2;
        }
        cd3._setCd(494927872, var36 * cd2.baseFps, null);
        var cd4: Cooldown = this.cd;
        cd4._setCd(499122176, 0.3 * this.cd.baseFps, null);
        return true;
    }

    public function onValidate(): Void {
        if (this.investAutoFire()) {
            var n: Int = 0;
            var addsPerFrame: Int = this.getAddsPerFrame();
            while (n < addsPerFrame) {
                n++;
                var cb2: Bool;
                cb2 = this.choices[this.currentIdx].cb();
                if (!cb2) {
                    if (!this.cd.fastCheck.exists(75497472)) {
                        this.cpBaseX = this.choices[this.currentIdx].f.x;
                        var cd2: Cooldown;
                        cd2 = this.cd;
                        var var56: Float;
                        var56 = 0.4 * this.cd.baseFps;
                        var var19: (Void -> Float);
                        var19 = function(): Float {
        var f2: FlowBox = this.choices[this.currentIdx].f;
        var arg0CpBaseX: Float = this.cpBaseX;
        f2.posChanged = true;
        f2.x = arg0CpBaseX;
        return arg0CpBaseX;
    };
                        var var20: (Void -> Void);
                        var20 = var19;
                        var var60: Float;
                        var60 = Math.ffloor(var56 * 1000.0) / 1000.0;
                        var var61: Float;
                        var61 = var60;
                        var var22: CdInst;
                        var22 = cd2._getCdObject(75497472);
                        if (var22 == null || !(var60 < var22.frames) || !false) {
                            if (var60 <= 0.0) {
                                if (var22 != null) {
                                    cd2.cdList.remove(var22);
                                    var22.frames = 0.0;
                                    var22.cb = null;
                                    cd2.fastCheck.remove(var22.k);
                                }
                            } else {
                                cd2.fastCheck.set(75497472, true);
                                if (var22 != null) {
                                    var22.frames = var60;
                                } else {
                                    cd2.cdList.push(new CdInst(75497472, var60));
                                }
                            }
                            if (var20 != null) {
                                if (var61 <= 0.0) {
                                    var f3: FlowBox;
                                    f3 = this.choices[this.currentIdx].f;
                                    var cpBaseX2: Float;
                                    cpBaseX2 = this.cpBaseX;
                                    f3.posChanged = true;
                                    f3.x = cpBaseX2;
                                } else {
                                    var var90: CdInst;
                                    var90 = cd2._getCdObject(75497472);
                                    if (var90 == null) {
                                        throw 'cannot bind onComplete(${75497472}): cooldown ${75497472} isn\'t running';
                                    }
                                    var90.cb = var20;
                                }
                            }
                        }
                    }
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var var106: Float;
                    var106 = 0.1 * this.cd.baseFps;
                    var var29: Bool;
                    if (cd3.fastCheck.exists(79691776)) {
                        var29 = true;
                    } else {
                        cd3._setCd(79691776, var106, null);
                        var29 = false;
                    }
                    if (!var29) {
                        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound) : hxd.res.Sound), cast 1);
                    }
                    break;
                }
            }
            this.updateChoice();
            pr.Game.ME.hud.cellsCount.setValue(pr.Game.ME.hero.cells, true);
        }
    }

    public override function onResize(): Void {
        super.onResize();
        this.count.onResize();
        this.fCount.reflow();
        var fCount2: h2d.Flow = this.fCount;
        var var61: Float = this.fControlLabel.x + this.fControlLabel.get_outerWidth() - this.fCount.get_outerWidth();
        var var70: Float = this.fControlLabel.y - this.fCount.get_outerHeight() - Std.int(this.get_pixelScale() * 10.0);
        fCount2.posChanged = true;
        fCount2.x = var61;
        fCount2.posChanged = true;
        fCount2.y = var70;
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var var74: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var74 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var74 = hxd.Window.getInstance().get_width();
        }
        var v02: Null<Float> = (cast Data.gui.byId.get("co_windowWid") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_windowWid";
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(var74 * (cast(v02, Float) * 0.01))));
        this.updateChoice();
        this.title.onResize();
        var var88: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = var88;
        this.subText.onResize();
        var var31: Int = Std.int(this.get_pixelScale() * 10.0);
        var properties: h2d.Flow.FlowProperties = this.fb.getProperties(this.subText);
        this.fb.getProperties(this.subText).paddingBottom = var31;
        properties.paddingTop = var31;
        var line2: HSprite = this.line;
        var fbMinWidth: Null<Int> = this.fb.minWidth;
        var var105: Float = this.get_pixelScale() * 12.0;
        var var106: Int = cast(fbMinWidth, Int) - Std.int(var105);
        var line3: HSprite = this.line;
        var var44: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var44 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var44.x = -Std.int(line3.pivot.coordX + realX2);
                var44.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var44.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var44.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var44 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var44.x = -Std.int(line3.pivot.coordX);
                var44.y = -Std.int(line3.pivot.coordY);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var44.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var44.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var44.x;
        line3.rawTile.dy = var44.y;
        line2.posChanged = true;
        line2.scaleX = var106 / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        var var199: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var199 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var199 = hxd.Window.getInstance().get_width();
        }
        var var205: Float = var199 - this.fb.get_outerWidth() >> 1;
        var var214: Int = Std.int(this.fCount.y - this.fb.get_outerHeight()) >> 1;
        fb4.posChanged = true;
        fb4.x = var205;
        fb4.posChanged = true;
        fb4.y = var214;
        var cursor2: h2d.TileGroup.ScaleGrid = this.cursor;
        var pixelScale2: Float = this.get_pixelScale();
        cursor2.posChanged = true;
        cursor2.scaleX = pixelScale2;
        cursor2.posChanged = true;
        cursor2.scaleY = pixelScale2;
        this.updateCursor(this.currentIdx);
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (pr.Game.ME != null) {
            pr.Game.ME.hud.show(null);
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        this.fxPool.dispose();
        this.fxPool = null;
    }

    public override function update(): Void {
        super.update();
        this.fxPool.update(this.tmod * 0.5, null);
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var var180: Bool;
            if (this.currentIdx < this.choices.length - 1) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var var173: Bool;
                if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                    var parent2: tool.Controller;
                    parent2 = controller5.parent;
                    var var153: Bool;
                    if (!parent2.padIsDown(parent2.get_bindings().padA[12]) && !parent2.padIsDown(parent2.get_bindings().padB[12]) && !parent2.padIsDown(parent2.get_bindings().padC[12])) {
                        var var119: Int;
                        var119 = parent2.get_bindings().primary[12];
                        var var127: Bool;
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var119 >= 0) {
                            var127 = hxd.Key.isDown(var119);
                        } else {
                            var127 = false;
                        }
                        var var23: Bool;
                        if (!var127) {
                            var var131: Int;
                            var131 = parent2.get_bindings().secondary[12];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var131 >= 0) {
                                var23 = hxd.Key.isDown(var131);
                            } else {
                                var23 = false;
                            }
                        } else {
                            var23 = true;
                        }
                        if (!var23) {
                            var var143: Int;
                            var143 = parent2.get_bindings().third[12];
                            var var25: Bool;
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var143 >= 0) {
                                var25 = hxd.Key.isDown(var143);
                            } else {
                                var25 = false;
                            }
                            var153 = var25;
                        } else {
                            var153 = true;
                        }
                    } else {
                        var153 = true;
                    }
                    var173 = var153 || parent2.padIsDown(parent2.defaultInputsForDir(12)[0]) || parent2.padIsDown(parent2.defaultInputsForDir(12)[1]);
                } else {
                    var173 = false;
                }
                var180 = var173 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                    var parent3: tool.Controller;
                    parent3 = controller6.parent;
                    var var260: Bool;
                    if (!parent3.padIsPressed(parent3.get_bindings().padA[12]) && !parent3.padIsPressed(parent3.get_bindings().padB[12]) && !parent3.padIsPressed(parent3.get_bindings().padC[12])) {
                        var var222: Int;
                        var222 = parent3.get_bindings().primary[12];
                        var var232: Bool;
                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var222 >= 0) {
                            var232 = hxd.Key.isPressed(var222);
                        } else {
                            var232 = false;
                        }
                        var var246: Bool;
                        if (!var232) {
                            var var236: Int;
                            var236 = parent3.get_bindings().secondary[12];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var236 >= 0) {
                                var246 = hxd.Key.isPressed(var236);
                            } else {
                                var246 = false;
                            }
                        } else {
                            var246 = true;
                        }
                        if (!var246) {
                            var var250: Int;
                            var250 = parent3.get_bindings().third[12];
                            var var26: Bool;
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var250 >= 0) {
                                var26 = hxd.Key.isPressed(var250);
                            } else {
                                var26 = false;
                            }
                            var260 = var26;
                        } else {
                            var260 = true;
                        }
                    } else {
                        var260 = true;
                    }
                    var180 = var260 || parent3.padIsPressed(parent3.defaultInputsForDir(12)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(12)[1]);
                } else {
                    var180 = false;
                }
            }
            if (var180) {
                var var282: Bool;
                var282 = Math.isNaN(this.cpBaseX);
                if (!var282) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    for (var29 in cd2.cdList) {
                        if (var29.k == 75497472) {
                            var cdList2: Array<CdInst>;
                            cdList2 = cast cd2.cdList;
                            cd2.cdList.remove(var29);
                            var29.frames = 0.0;
                            var29.cb = null;
                            var k2: Int;
                            k2 = var29.k;
                            cd2.fastCheck.remove(var29.k);
                            break;
                        }
                    }
                    var f2: FlowBox;
                    f2 = this.choices[this.currentIdx].f;
                    f2.posChanged = true;
                    f2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.updateCursor(this.currentIdx + 1);
                var cd3: Cooldown;
                cd3 = this.cd;
                cd3._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd4: Cooldown;
                cd4 = this.cd;
                cd4._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var var513: Bool;
            if (this.currentIdx > 0) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var var506: Bool;
                if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                    var parent4: tool.Controller;
                    parent4 = controller7.parent;
                    var var486: Bool;
                    if (!parent4.padIsDown(parent4.get_bindings().padA[10]) && !parent4.padIsDown(parent4.get_bindings().padB[10]) && !parent4.padIsDown(parent4.get_bindings().padC[10])) {
                        var var447: Int;
                        var447 = parent4.get_bindings().primary[10];
                        var var457: Bool;
                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var447 >= 0) {
                            var457 = hxd.Key.isDown(var447);
                        } else {
                            var457 = false;
                        }
                        var var471: Bool;
                        if (!var457) {
                            var var461: Int;
                            var461 = parent4.get_bindings().secondary[10];
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var461 >= 0) {
                                var471 = hxd.Key.isDown(var461);
                            } else {
                                var471 = false;
                            }
                        } else {
                            var471 = true;
                        }
                        if (!var471) {
                            var var475: Int;
                            var475 = parent4.get_bindings().third[10];
                            var var485: Bool;
                            if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var475 >= 0) {
                                var485 = hxd.Key.isDown(var475);
                            } else {
                                var485 = false;
                            }
                            var486 = var485;
                        } else {
                            var486 = true;
                        }
                    } else {
                        var486 = true;
                    }
                    var506 = var486 || parent4.padIsDown(parent4.defaultInputsForDir(10)[0]) || parent4.padIsDown(parent4.defaultInputsForDir(10)[1]);
                } else {
                    var506 = false;
                }
                var513 = var506 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                    var parent5: tool.Controller;
                    parent5 = controller8.parent;
                    var var593: Bool;
                    if (!parent5.padIsPressed(parent5.get_bindings().padA[10]) && !parent5.padIsPressed(parent5.get_bindings().padB[10]) && !parent5.padIsPressed(parent5.get_bindings().padC[10])) {
                        var var555: Int;
                        var555 = parent5.get_bindings().primary[10];
                        var var565: Bool;
                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var555 >= 0) {
                            var565 = hxd.Key.isPressed(var555);
                        } else {
                            var565 = false;
                        }
                        var var579: Bool;
                        if (!var565) {
                            var var569: Int;
                            var569 = parent5.get_bindings().secondary[10];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var569 >= 0) {
                                var579 = hxd.Key.isPressed(var569);
                            } else {
                                var579 = false;
                            }
                        } else {
                            var579 = true;
                        }
                        if (!var579) {
                            var var583: Int;
                            var583 = parent5.get_bindings().third[10];
                            var var41: Bool;
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var583 >= 0) {
                                var41 = hxd.Key.isPressed(var583);
                            } else {
                                var41 = false;
                            }
                            var593 = var41;
                        } else {
                            var593 = true;
                        }
                    } else {
                        var593 = true;
                    }
                    var513 = var593 || parent5.padIsPressed(parent5.defaultInputsForDir(10)[0]) || parent5.padIsPressed(parent5.defaultInputsForDir(10)[1]);
                } else {
                    var513 = false;
                }
            }
            if (var513) {
                var var615: Bool;
                var615 = Math.isNaN(this.cpBaseX);
                if (!var615) {
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    for (var621 in cd5.cdList) {
                        if (var621.k == 75497472) {
                            var cdList3: Array<CdInst>;
                            cdList3 = cast cd5.cdList;
                            cd5.cdList.remove(var621);
                            var621.frames = 0.0;
                            var621.cb = null;
                            var k3: Int;
                            k3 = var621.k;
                            cd5.fastCheck.remove(var621.k);
                            break;
                        }
                    }
                    var f3: FlowBox;
                    f3 = this.choices[this.currentIdx].f;
                    f3.posChanged = true;
                    f3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.updateCursor(this.currentIdx - 1);
                var cd6: Cooldown;
                cd6 = this.cd;
                cd6._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * this.cd.baseFps, null);
                var cd7: Cooldown;
                cd7 = this.cd;
                cd7._setCd(218103808, 0.3 * this.cd.baseFps, null);
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var851: Bool;
            if (!controller9.manualLock && !controller9.parent.isLocked && (controller9.parent.exclusiveId == null || controller9.parent.exclusiveId == controller9.id) && !(Sys.time() < controller9.parent.suspendTimer)) {
                var parent6: tool.Controller;
                parent6 = controller9.parent;
                var var831: Bool;
                if (!parent6.padIsDown(parent6.get_bindings().padA[12]) && !parent6.padIsDown(parent6.get_bindings().padB[12]) && !parent6.padIsDown(parent6.get_bindings().padC[12])) {
                    var var792: Int;
                    var792 = parent6.get_bindings().primary[12];
                    var var802: Bool;
                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var792 >= 0) {
                        var802 = hxd.Key.isDown(var792);
                    } else {
                        var802 = false;
                    }
                    var var816: Bool;
                    if (!var802) {
                        var var806: Int;
                        var806 = parent6.get_bindings().secondary[12];
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var806 >= 0) {
                            var816 = hxd.Key.isDown(var806);
                        } else {
                            var816 = false;
                        }
                    } else {
                        var816 = true;
                    }
                    if (!var816) {
                        var var820: Int;
                        var820 = parent6.get_bindings().third[12];
                        var var830: Bool;
                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var820 >= 0) {
                            var830 = hxd.Key.isDown(var820);
                        } else {
                            var830 = false;
                        }
                        var831 = var830;
                    } else {
                        var831 = true;
                    }
                } else {
                    var831 = true;
                }
                var851 = var831 || parent6.padIsDown(parent6.defaultInputsForDir(12)[0]) || parent6.padIsDown(parent6.defaultInputsForDir(12)[1]);
            } else {
                var851 = false;
            }
            var var953: Bool;
            if (!var851) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var var950: Bool;
                if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                    var parent7: tool.Controller;
                    parent7 = controller2.parent;
                    var var930: Bool;
                    if (!parent7.padIsDown(parent7.get_bindings().padA[10]) && !parent7.padIsDown(parent7.get_bindings().padB[10]) && !parent7.padIsDown(parent7.get_bindings().padC[10])) {
                        var var893: Int;
                        var893 = parent7.get_bindings().primary[10];
                        var var903: Bool;
                        if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var893 >= 0) {
                            var903 = hxd.Key.isDown(var893);
                        } else {
                            var903 = false;
                        }
                        var var916: Bool;
                        if (!var903) {
                            var var907: Int;
                            var907 = parent7.get_bindings().secondary[10];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var907 >= 0) {
                                var916 = hxd.Key.isDown(var907);
                            } else {
                                var916 = false;
                            }
                        } else {
                            var916 = true;
                        }
                        if (!var916) {
                            var var920: Int;
                            var920 = parent7.get_bindings().third[10];
                            var var44: Bool;
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var920 >= 0) {
                                var44 = hxd.Key.isDown(var920);
                            } else {
                                var44 = false;
                            }
                            var930 = var44;
                        } else {
                            var930 = true;
                        }
                    } else {
                        var930 = true;
                    }
                    var950 = var930 || parent7.padIsDown(parent7.defaultInputsForDir(10)[0]) || parent7.padIsDown(parent7.defaultInputsForDir(10)[1]);
                } else {
                    var950 = false;
                }
                var953 = !var950;
            } else {
                var953 = false;
            }
            if (var953) {
                var cd8: Cooldown;
                cd8 = this.cd;
                for (var960 in cd8.cdList) {
                    if (var960.k == 218103808) {
                        var cdList4: Array<CdInst>;
                        cdList4 = cast cd8.cdList;
                        cd8.cdList.remove(var960);
                        var960.frames = 0.0;
                        var960.cb = null;
                        var k4: Int;
                        k4 = var960.k;
                        cd8.fastCheck.remove(var960.k);
                        break;
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var var1051: Bool;
            if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                var parent8: tool.Controller;
                parent8 = controller10.parent;
                if (!parent8.padIsDown(parent8.get_bindings().padA[14]) && !parent8.padIsDown(parent8.get_bindings().padB[14]) && !parent8.padIsDown(parent8.get_bindings().padC[14])) {
                    var var1013: Int;
                    var1013 = parent8.get_bindings().primary[14];
                    var var1023: Bool;
                    if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1013 >= 0) {
                        var1023 = hxd.Key.isDown(var1013);
                    } else {
                        var1023 = false;
                    }
                    var var1037: Bool;
                    if (!var1023) {
                        var var1027: Int;
                        var1027 = parent8.get_bindings().secondary[14];
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1027 >= 0) {
                            var1037 = hxd.Key.isDown(var1027);
                        } else {
                            var1037 = false;
                        }
                    } else {
                        var1037 = true;
                    }
                    if (!var1037) {
                        var var1041: Int;
                        var1041 = parent8.get_bindings().third[14];
                        var var45: Bool;
                        if (parent8.mode & tool.Controller.ENABLE_KEY != 0 && var1041 >= 0) {
                            var45 = hxd.Key.isDown(var1041);
                        } else {
                            var45 = false;
                        }
                        var1051 = var45;
                    } else {
                        var1051 = true;
                    }
                } else {
                    var1051 = true;
                }
            } else {
                var1051 = false;
            }
            if (var1051 || this.isPush) {
                this.onValidate();
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var var1133: Bool;
            if (!controller3.manualLock && !controller3.parent.isLocked && (controller3.parent.exclusiveId == null || controller3.parent.exclusiveId == controller3.id) && !(Sys.time() < controller3.parent.suspendTimer)) {
                var parent9: tool.Controller;
                parent9 = controller3.parent;
                if (!parent9.padIsDown(parent9.get_bindings().padA[14]) && !parent9.padIsDown(parent9.get_bindings().padB[14]) && !parent9.padIsDown(parent9.get_bindings().padC[14])) {
                    var var1096: Int;
                    var1096 = parent9.get_bindings().primary[14];
                    var var1106: Bool;
                    if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1096 >= 0) {
                        var1106 = hxd.Key.isDown(var1096);
                    } else {
                        var1106 = false;
                    }
                    var var1119: Bool;
                    if (!var1106) {
                        var var1110: Int;
                        var1110 = parent9.get_bindings().secondary[14];
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1110 >= 0) {
                            var1119 = hxd.Key.isDown(var1110);
                        } else {
                            var1119 = false;
                        }
                    } else {
                        var1119 = true;
                    }
                    if (!var1119) {
                        var var1123: Int;
                        var1123 = parent9.get_bindings().third[14];
                        var var48: Bool;
                        if (parent9.mode & tool.Controller.ENABLE_KEY != 0 && var1123 >= 0) {
                            var48 = hxd.Key.isDown(var1123);
                        } else {
                            var48 = false;
                        }
                        var1133 = var48;
                    } else {
                        var1133 = true;
                    }
                } else {
                    var1133 = true;
                }
            } else {
                var1133 = false;
            }
            if (!var1133 && !this.isPush) {
                var cd9: Cooldown;
                cd9 = this.cd;
                for (var1143 in cd9.cdList) {
                    if (var1143.k == 494927872) {
                        var cdList5: Array<CdInst>;
                        cdList5 = cast cd9.cdList;
                        cd9.cdList.remove(var1143);
                        var1143.frames = 0.0;
                        var1143.cb = null;
                        var k5: Int;
                        k5 = var1143.k;
                        cd9.fastCheck.remove(var1143.k);
                        break;
                    }
                }
                var cd10: Cooldown;
                cd10 = this.cd;
                for (var1160 in cd10.cdList) {
                    if (var1160.k == 499122176) {
                        var cdList6: Array<CdInst>;
                        cdList6 = cast cd10.cdList;
                        cd10.cdList.remove(var1160);
                        var1160.frames = 0.0;
                        var1160.cb = null;
                        var k6: Int;
                        k6 = var1160.k;
                        cd10.fastCheck.remove(var1160.k);
                        break;
                    }
                }
                this.invests = 0;
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var var1250: Bool;
            if (!controller4.manualLock && !controller4.parent.isLocked && (controller4.parent.exclusiveId == null || controller4.parent.exclusiveId == controller4.id) && !(Sys.time() < controller4.parent.suspendTimer)) {
                var parent10: tool.Controller;
                parent10 = controller4.parent;
                if (!parent10.padIsPressed(parent10.get_bindings().padA[16]) && !parent10.padIsPressed(parent10.get_bindings().padB[16]) && !parent10.padIsPressed(parent10.get_bindings().padC[16])) {
                    var var1213: Int;
                    var1213 = parent10.get_bindings().primary[16];
                    var var1223: Bool;
                    if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1213 >= 0) {
                        var1223 = hxd.Key.isPressed(var1213);
                    } else {
                        var1223 = false;
                    }
                    var var1236: Bool;
                    if (!var1223) {
                        var var1227: Int;
                        var1227 = parent10.get_bindings().secondary[16];
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1227 >= 0) {
                            var1236 = hxd.Key.isPressed(var1227);
                        } else {
                            var1236 = false;
                        }
                    } else {
                        var1236 = true;
                    }
                    if (!var1236) {
                        var var1240: Int;
                        var1240 = parent10.get_bindings().third[16];
                        var var51: Bool;
                        if (parent10.mode & tool.Controller.ENABLE_KEY != 0 && var1240 >= 0) {
                            var51 = hxd.Key.isPressed(var1240);
                        } else {
                            var51 = false;
                        }
                        var1250 = var51;
                    } else {
                        var1250 = true;
                    }
                } else {
                    var1250 = true;
                }
            } else {
                var1250 = false;
            }
            if (var1250) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), cast 1);
                var tw2: Tweenie;
                tw2 = this.tw;
                var var62: (Void -> Dynamic);
                var62 = () -> this.fCount.alpha;
                var var63: (Void -> Float);
                if (var62 == null) {
                    var63 = null;
                } else {
                    var63 = () -> cast(var62(), Float);
                }
                var var64: ((Dynamic) -> Void);
                var64 = (var1) -> this.fCount.alpha = cast(var1, Float);
                var var65: ((Float) -> Void);
                var65 = var64;
                tw2.create_(var63, var65, null, 0.0, null, 100.0);
                var tw3: Tweenie;
                tw3 = this.tw;
                var var1261: (Void -> Dynamic);
                var1261 = () -> this.fControlLabel.alpha;
                var var1262: (Void -> Float);
                if (var1261 == null) {
                    var1262 = null;
                } else {
                    var1262 = () -> cast(var1261(), Float);
                }
                var var1263: ((Dynamic) -> Void);
                var1263 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                var var1264: ((Float) -> Void);
                var1264 = var1263;
                tw3.create_(var1262, var1264, null, 0.0, null, 100.0);
                var tw4: Tweenie;
                tw4 = this.tw;
                var var1272: (Void -> Dynamic);
                var1272 = () -> this.fb.y;
                var var1273: (Void -> Float);
                if (var1272 == null) {
                    var1273 = null;
                } else {
                    var1273 = () -> cast(var1272(), Float);
                }
                var var1274: ((Dynamic) -> Void);
                var1274 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                var var1275: ((Float) -> Void);
                var1275 = var1274;
                var fbY: Float;
                fbY = this.fb.y;
                var var1282: Int;
                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                    var1282 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                } else {
                    var1282 = hxd.Window.getInstance().get_height();
                }
                tw4.create_(var1273, var1275, null, fbY - var1282, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
                if (pr.Game.ME != null) {
                    pr.Game.ME.resume();
                }
                if (this.controller != null) {
                    this.controller.dispose();
                }
                this.controller = null;
            }
        }
        var var1297: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var1306: Float = 0.2 * Math.cos(var1297 * cast(v02, Float));
        this.cursor.alpha = 0.8 + var1306;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(75497472)) {
            var f2: FlowBox = this.choices[this.currentIdx].f;
            var var25: Float = this.cpBaseX + Math.cos(this.ftime / 1.25) * Std.int(this.get_pixelScale() * 5.0);
            f2.posChanged = true;
            f2.x = var25;
        }
    }
}
