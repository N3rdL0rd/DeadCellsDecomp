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
    public var cursor: h2d.ScaleGrid;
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
        var flag: Bool;
        if (pr.Game.ME.hero != null) {
            var hero: en.Hero = pr.Game.ME.hero;
            flag = !(hero.life > 0 && !hero.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            throw "A hero is needed for this UI!";
        }
        Main.ME.user.story.counters.set("sawForge", 1);
        pr.Game.ME.modalPause(false);
        pr.Game.ME.hud.hide(null);
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("forge", true);
        this.choices = ([] : Array<{ var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; }>);
        this.currentIdx = 0;
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.15 * this.cd.baseFps, false, null);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 10, cast 10);
        this.root.addChildAt(this.fb, 1);
        this.fb.set_isVertical(true);
        this.fb.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.fb.padBot = cast 10;
        this.title = Assets.makeMedievalText(GetText.inlineL113(Lang.t, "FORGE LÉGENDAIRE", null), null, this.fb, null);
        this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
        var zzSmooth: Null<Bool> = null;
        var fb2: h2d.Object = this.fb;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (fb2 != null) {
            fb2.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = 0.0;
        pivot.centerFactorY = 0.0;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (zzSmooth != null) {
            hSprite.smooth = zzSmooth;
        }
        this.line = hSprite;
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.line.alpha = cast(v02, Float);
        this.subText = Assets.makeText(null, null, true, this.fb);
        this.cursor = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        super.createControlLabel(cast ([{ acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) }, { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
        this.fCount = new h2d.Flow(null);
        this.fCount.set_horizontalAlign(h2d.Flow.FlowAlign.Right);
        this.root.addChildAt(this.fCount, 1);
        this.count = new Count(Assets.ui.getTile("iconCell"), this.fCount);
        this.choices = ([] : Array<{ var bar: Bar; var cb: (Void -> Bool); var f: FlowBox; var previousPrct: Int; var upLevel: Int; }>);
        this.fBars = new h2d.Flow(this.fb);
        this.fBars.set_isVertical(true);
        this.fBars.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
        this.fBars.onBeforeReflow = function(): Void { this.fBars.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0)); };
        this.count.setValue(pr.Game.ME.hero.cells, false);
        this.title.set_text(GetText.inlineL113(Lang.t, "FORGE LÉGENDAIRE", null));
        this.subText.set_text(GetText.inlineL113(Lang.t, "Investir des cellules augmente de façon {permanente@PE} la fréquence des objets de qualité.", null));
        var countW: Count = this.count;
        var cellColor: Int = cast(Text.COLORS.get("CE"), Int);
        countW.text.set_textColor(cellColor);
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
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.currentIdx = 0;
        this.onResize();
        var fb3: FlowBox = this.fb;
        var screenHei: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        fb3.y -= screenHei;
        this.fCount.alpha = this.fControlLabel.alpha = 0.0;

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fCount.alpha; }, function(_setV: Dynamic): Void { this.fCount.alpha = cast(_setV, Float); }, null, 1.0, 100.0);

        _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function initLegendaryForge(): Void {
        for(upLevel in 1...Main.ME.user.itemMeta.f_getMaxUpgradeLevel()+1) {
            var f: FlowBox = FlowBox.createBoxMain(this.fBars, 10, 10, 0);
            var fBox: UIBox = f.box;
            fBox.alpha = 0.2;
            f.set_horizontalAlign(h2d.Flow.FlowAlign.Left);
            f.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            var lFlow: h2d.Flow = new h2d.Flow(f);
            lFlow.set_isVertical(true);
            var tf: Text = Assets.makeText(null, null, true, lFlow);
            var subTf: Text = Assets.makeText(null, null, false, lFlow);
            var bar: Bar = new Bar((Main.ME.user.itemMeta.f_isBarComplete(upLevel) ? "life" : "cell"), f);
            var ch = this.registerChoice(f, bar, this.onTryToInvest.bind(upLevel), upLevel);
            f.set_enableInteractive(true);
            var fInteractive: h2d.Interactive = f.interactive;
            fInteractive.set_cursor(hxd.Cursor.Button);
            f.interactive.onPush = (this_) -> {
                var indexOf: Int = this.choices.indexOf(ch, null);
                this.updateCursor(indexOf);
                this.isPush = true;
                return;
            };
            var fInteractive3: h2d.Interactive = f.interactive;
            var fInteractive2: h2d.Interactive = fInteractive3;
            fInteractive3.onRelease = f.interactive.onOut = function(e) { this.isPush = false; };
            f.interactive.onMove = (this_) -> {
                var indexOf: Int = this.choices.indexOf(ch, null);
                this.updateCursor(indexOf);
                return;
            };
            var quantityText: Text = Assets.makeText(null, null, true, f);
            f.getProperties(quantityText).set_isAbsolute(true);
            var steps: Array<h2d.Graphics> = ([] : Array<h2d.Graphics>);
            var segment = 0.05; if(segment>0.0) {
                var f_getIngameLootRatio5: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
                var f_getIngameLootRatio: Float = (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) < f_getIngameLootRatio5 ? Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel) : Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel));
                var value: Float = f_getIngameLootRatio / 0.05;
                var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                var value2: Float = bar.innerWid / n;
                for (i2 in 1...n) {
                    var step: h2d.Graphics = (steps[i2 - 1] != null ? steps[i2 - 1] : new h2d.Graphics(bar));
                    step.clear();
                    step.lineStyle(Std.int((this:ForgeLegendary).get_pixelScale()), 16777215, 0.4);
                    {                 var value3: Float = bar.padX + value2 * i2 - (Std.int((this:ForgeLegendary).get_pixelScale()) >> 1);
                        var value4: Float = bar.padY + Std.int((this:ForgeLegendary).get_pixelScale() * 2.0);
                        step.flush();
                        step.addVertex(value3, value4, step.curR, step.curG, step.curB, step.curA, value3 * step.ma + value4 * step.mc + step.mx, value3 * step.mb + value4 * step.md + step.my); }
                    {                 var value5: Float = bar.padX + value2 * i2 - (Std.int((this:ForgeLegendary).get_pixelScale()) >> 1);
                        var value6: Float = bar.padY + bar.innerHei - Std.int((this:ForgeLegendary).get_pixelScale() * 2.0);
                        step.addVertex(value5, value6, step.curR, step.curG, step.curB, step.curA, value5 * step.ma + value6 * step.mc + step.mx, value5 * step.mb + value6 * step.md + step.my); }
                    if (steps[i2 - 1] == null) {
                        steps.push(step);
                    }
                }
            }
            f.onBeforeReflow = () -> {
                var r: Float = Main.ME.user.itemMeta.f_getRawInvestedRatio(upLevel);
                var f_getIngameLootRatio2: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
                var maxRatio: Float = (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) < f_getIngameLootRatio2 ? Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel) : Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel));
                var maxWidth: Null<Int> = f.set_maxWidth(this.fb.minWidth);
                f.set_minWidth(maxWidth);
                var pct: Int = Std.int(Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel) * 100.0);
                var cellInvested: Float = Main.ME.user.itemMeta.f_getInvestedCells(upLevel);
                var maxCellsOnCurrentBC:Float = (cellInvested < Main.ME.user.itemMeta.f_getMaxCellsOnCurrentBC(upLevel) ? Main.ME.user.itemMeta.f_getMaxCellsOnCurrentBC(upLevel) : cellInvested);
                tf.set_text("");
                subTf.set_text("");
                if (pct > 0 || Main.ME.user.itemMeta.f_canInvestOn(upLevel)) {
                    var inlineL113 = GetText.inlineL113(Lang.t, "::pct::% des objets trouvés seront de qualité \"::q::\".", { _pct: pct, _q: Lang.getRawItemUpgradeSuffix(upLevel, false) });
                    tf.set_text(inlineL113);
                    tf.set_textColor(16777215);
                    var maxWidthWanted:Float = Std.int(this.get_pixelScale() * 280.0);
                    tf.maxWidthWanted = maxWidthWanted;
                    tf.onResize();
                    if (ch.previousPrct != -1 && ch.previousPrct < pct) {
                        var t = this.root.globalToLocal(tf.localToGlobal(null));
                        var i = 0;
                        while (i < 200) {
                            i++;
                            var cache = Assets.fxTile;
                            var tile = cache._fxDotWhite[Std.random(cache._fxDotWhite.length)];
                            var px = t.x;
                            var width:Float = Std.int(tf.get_textWidth() * tf.scaleX);
                            var randX = Math.random() * width;
                            var py = t.y;
                            var height:Float = Std.int(tf.get_textHeight() * tf.scaleY);
                            var randY = Math.random() * height;
                            var p = this.fxPool.alloc(this.fxSb, tile, px + randX, py + randY, (null : { var __alloc: Int; }), null);
                            var col = cast(Text.COLORS.get("CE"),Int);
                            var ratio=1.0;
                            {
                                var ar:Float = ((16777215:UInt) >>> 16:UInt);
                                var cr = ar + (((col >>> 16:UInt):Float)-ar)*ratio;
                                p.r = Std.int(cr > 0.0 ? cr+0.5 : (cr<0.0 ? cr-0.5 : 0.0)) / 255.0;
                                var ag:Float = (((16777215:UInt) >>> 8) & 255:UInt);
                                var cg = ag + ((((col >>> 8) & 255:UInt):Float)-ag)*ratio;
                                p.g = Std.int(cg > 0.0 ? cg+0.5 : (cg<0.0 ? cg-0.5 : 0.0)) / 255.0;
                                var ab:Float = ((16777215:UInt) & 255:UInt);
                                var cb = ab + (((col & 255:UInt):Float)-ab)*ratio;
                                p.b = Std.int(cb > 0.0 ? cb+0.5 : (cb<0.0 ? cb-0.5 : 0.0)) / 255.0; }
                            p.dx=(0.1+Math.random()*2.9)*(Std.random(2)*2-1);
                            p.dy=(0.1+Math.random()*2.9)*(Std.random(2)*2-1);
                            p.setScale((1.0+Math.random())*this.get_pixelScale());
                            p.set_lifeS(0.1+Math.random()*0.4);
                        }
                    }
                    ch.previousPrct = pct;
                }
                if (Main.ME.user.itemMeta.f_isBarComplete(upLevel)) {
                    {         var primaryLeft: HSprite = bar.primaryLeft;
                        primaryLeft.set(null, "life" + "StartEnd"); }
                    {         var primaryRight: HSprite = bar.primaryRight;
                        primaryRight.set(null, "life" + "StartEnd"); }
                    {         var primary: HSprite = bar.primary;
                        primary.set(null, "life" + "Full"); }
                    tf.set_textColor(2415488);
                } else {
                    var text: Text;
                    var textLength: Int = tf.text.length;
                    if (textLength == 0) {
                        text = tf;
                    } else {
                        text = subTf;
                    }
                    var userItemMeta: tool.ItemMetaManager = Main.ME.user.itemMeta;
                    var f_getIngameLootRatio3: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
                    var nReq: Int = userItemMeta.f_getMinBCRequiredCurrent(upLevel, f_getIngameLootRatio3);
                    if (upLevel>1 && !Main.ME.user.itemMeta.f_isBarComplete(upLevel-1)) {
                        text.set_textColor(16711680);
                        text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( Jauge précédente incomplète )", null));
                    } else if (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel)==0.0 || (pct>0 && !Main.ME.user.itemMeta.f_canInvestOn(upLevel))) {
                        text.set_textColor(16711680);
                        if (nReq == 1) {
                            text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellule de boss requise )", { _num: nReq }));
                        } else {
                            text.set_text(GetText.inlineL113(Lang.t, "VERROUILLÉ ( ::num:: Cellules de boss requises )", { _num: nReq }));
                        }
                    }
                }
                tf.onResize();
                subTf.onResize();
                var minWidth: Int = Std.int(cast(f.maxWidth, Int) * 0.6);
                lFlow.getProperties(tf).minWidth = minWidth;
                var minWidth2: Int = Std.int(cast(f.maxWidth, Int) * 0.6);
                lFlow.getProperties(subTf).minWidth = minWidth2;
                var n2: Int = Std.int(this.get_pixelScale() * 7.0);
                lFlow.set_verticalSpacing(n2);
                lFlow.reflow();
                quantityText.set_text(Lang.t.untranslated(cellInvested + "/" + maxCellsOnCurrentBC));
                quantityText.onResize();
                var wid = Std.int(cast(f.minWidth,Int)*0.35*maxRatio);
                var hei = Std.int(this.get_pixelScale()*12.0);
                bar.setInnerSize(wid,hei);
                bar.updatePrimary(0.0, cellInvested / maxCellsOnCurrentBC);
                var visible: Bool = bar.set_visible(maxRatio != 0.0);
                quantityText.set_visible(visible);
                var segment = 0.05; if(segment>0.0) {
                    var f_getIngameLootRatio5: Float = Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel);
                    var f_getIngameLootRatio: Float = (Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel) < f_getIngameLootRatio5 ? Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel) : Main.ME.user.itemMeta.f_getMaxLootRatio(upLevel));
                    var value: Float = f_getIngameLootRatio / 0.05;
                    var n: Int = Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)));
                    var value2: Float = bar.innerWid / n;
                    for (i2 in 1...n) {
                        var step: h2d.Graphics = (steps[i2 - 1] != null ? steps[i2 - 1] : new h2d.Graphics(bar));
                        step.clear();
                        step.lineStyle(Std.int((this:ForgeLegendary).get_pixelScale()), 16777215, 0.4);
                        {                 var value3: Float = bar.padX + value2 * i2 - (Std.int((this:ForgeLegendary).get_pixelScale()) >> 1);
                            var value4: Float = bar.padY + Std.int((this:ForgeLegendary).get_pixelScale() * 2.0);
                            step.flush();
                            step.addVertex(value3, value4, step.curR, step.curG, step.curB, step.curA, value3 * step.ma + value4 * step.mc + step.mx, value3 * step.mb + value4 * step.md + step.my); }
                        {                 var value5: Float = bar.padX + value2 * i2 - (Std.int((this:ForgeLegendary).get_pixelScale()) >> 1);
                            var value6: Float = bar.padY + bar.innerHei - Std.int((this:ForgeLegendary).get_pixelScale() * 2.0);
                            step.addVertex(value5, value6, step.curR, step.curG, step.curB, step.curA, value5 * step.ma + value6 * step.mc + step.mx, value5 * step.mb + value6 * step.md + step.my); }
                        if (steps[i2 - 1] == null) {
                            steps.push(step);
                        }
                    }
                }
                return;
            };
            f.onAfterReflow = () -> {
                var x: Float = bar.x - Std.int(quantityText.get_textWidth() * quantityText.scaleX) - Std.int(this.get_pixelScale() * 3.0);
                var y2: Float = bar.y;
                var outerHei: Int = bar.outerHei;
                var textHeight: Int = quantityText.get_textHeight();
                var y: Float = y2 + (outerHei - Std.int(textHeight * quantityText.scaleY) >> 1);
                quantityText.x = x;
                quantityText.y = y;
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
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.currentIdx = id;
        this.tw.completeAll();
        if (this.choices[this.currentIdx] != null) {
            var pt: h2d.col.Point = this.cursor.parent.globalToLocal(this.choices[this.currentIdx].f.localToGlobal(null));
            var tile: h2d.Tile = (Main.ME.user.itemMeta.f_canInvestOn(this.choices[this.currentIdx].upLevel) ? Assets.ui.getTile("boxSelect") : Assets.ui.getTile("boxSelectRed"));
            this.cursor.tile = tile;
            var cursor3: h2d.ScaleGrid = this.cursor;
            var x: Float = pt.x - Std.int(this.get_pixelScale() * 3.0);
            var y: Float = pt.y - Std.int(this.get_pixelScale() * 3.0);
            cursor3.x = x;
            cursor3.y = y;
            var cursor4: h2d.ScaleGrid = this.cursor;
            var fBox: UIBox = this.choices[this.currentIdx].f.box;
            var n: Int = fBox.wid + Std.int(fBox.padH * fBox.get_pixelScale()) * 2;
            var n2: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale: Float = this.get_pixelScale();
            cursor4.set_width(Std.int((n + n2) / pixelScale));
            var cursor2: h2d.ScaleGrid = this.cursor;
            var fBox2: UIBox = this.choices[this.currentIdx].f.box;
            var n3: Int = fBox2.hei + Std.int(fBox2.padV * fBox2.get_pixelScale()) * 2;
            var n4: Int = Std.int(this.get_pixelScale() * 6.0);
            var pixelScale2: Float = this.get_pixelScale();
            cursor2.set_height(Std.int((n3 + n4) / pixelScale2));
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
        var value: Float = 0.05 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(50331648)) {
            flag = true;
        } else {
            cd2._setCd(50331648, value, false, null);
            flag = false;
        }
        if (!flag) {
            var bar: Bar = this.choices[this.currentIdx].bar;
            var from: h2d.col.Point = this.root.globalToLocal(this.count.icon.localToGlobal(null));
            var to: h2d.col.Point = this.root.globalToLocal(bar.localToGlobal(null));
            var tx: Float = to.x + bar.padX + bar.innerWid * bar.primaryPos.to;
            var icon: h2d.Bitmap = new h2d.Bitmap(Assets.ui.getTile("iconCell", 0, 0.0, 0.0, null), null);
            var pixelScale2: Float = this.get_pixelScale();
            icon.scaleX = pixelScale2;
            icon.scaleY = pixelScale2;
            icon.blendMode = h2d.BlendMode.Add;
            this.root.addChildAt(icon, 10);
            icon.x = from.x;
            icon.y = from.y;
            var tw2: Tweenie = this.tw;
            var _tween: Tween = tw2.create_(function(): Dynamic { return icon.scaleX; }, function(_setV: Dynamic) {
        icon.scaleX = cast(_setV, Float);
    }, null, icon.scaleX * 0.75, null, 100.0);
            var tw3: Tweenie = this.tw;
            _tween = tw3.create_(function(): Dynamic { return icon.scaleY; }, function(_setV: Dynamic) {
        icon.scaleY = cast(_setV, Float);
    }, null, icon.scaleY * 0.75, null, 100.0);
            var tw4: Tweenie = this.tw;
            _tween = tw4.create_(function(): Dynamic { return icon.x; }, function(_setV: Dynamic) {
        icon.x = cast(_setV, Float);
    }, null, tx, null, 100.0);
            var tw5: Tweenie = this.tw;
            _tween = tw5.create_(function(): Dynamic { return icon.y; }, function(_setV: Dynamic) {
        icon.y = cast(_setV, Float);
    }, null, to.y, null, 100.0);
            var tween: Tween = _tween;
            _tween.onEnd = () -> {
        var this2: ForgeLegendary;
        var pixelScale: (Void -> Float);
        var t = this.root.globalToLocal(bar.localToGlobal(new h2d.col.Point(bar.padX + bar.innerWid * bar.primaryPos.to, bar.padY)));
                for (i in 0...20) {
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var fxDotWhite: tool.FxTileCache.FxTile = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
            var tX: Float = t.x;
            var tY: Float = t.y;
            var bar2: Bar = bar;
            var innerHei: Int = bar2.innerHei;
            var value2: Float = tY + innerHei / 20.0 * i;
            var value3: Float = Math.random() * 3.0;
            var p: HParticle = this.fxPool.alloc(this.fxSb, fxDotWhite, tX, value2 + value3, (null : { var __alloc: Int; }), null);
            var get2: Int = cast(Text.COLORS.get("CE"), Int);
            var rpBlend = 1.0;
                    var value4: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value5: Float = ((get2 >>> 16) : UInt);
            var value6: Float = value4 + (value5 - value4) * rpBlend;
            p.r = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
            var value7: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value8: Float = ((get2 >>> 8 & 255) : UInt);
            var value9: Float = value7 + (value8 - value7) * rpBlend;
            p.g = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
            var value10: Float = (((16777215 : UInt) & 255) : UInt);
            var value11: Float = (get2 & 255 : UInt);
            var value12: Float = value10 + (value11 - value10) * rpBlend;
            p.b = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
            p.dx = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            p.dy = (0.1 + Math.random() * 0.9) * (Std.random(2) * 2 - 1);
            this2 = this;

            p.scaleX = p.scaleY = this2.get_pixelScale();
            p.set_lifeS(0.1 + Math.random() * 0.19999999999999998);
        }
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
        }
        return;
    };
        }
        var rpMin = 0.0;
        if (rpMin < 0.05 && Main.ME.user.itemMeta.f_getIngameLootRatio(upLevel) != old) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/upgrade_new_item.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        } else {
            var cd3: Cooldown = this.cd;
            var value13: Float = 0.09 * this.cd.baseFps;
            var flag2: Bool;
            if (cd3.fastCheck.exists(71303168)) {
                flag2 = true;
            } else {
                cd3._setCd(71303168, value13, false, null);
                flag2 = false;
            }
            if (!flag2) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/upgrade_invest.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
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
        var value: Float;
        if (this.cd.fastCheck.exists(499122176)) {
            var value2: Float = this.invests / 30.0;
            value = 0.06 * (1.0 - 0.95 * (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2)));
        } else {
            value = 0.2;
        }
        cd3._setCd(494927872, value * cd2.baseFps, false, null);
        var cd4: Cooldown = this.cd;
        cd4._setCd(499122176, 0.3 * this.cd.baseFps, false, null);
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
                        this.cd._setCd(75497472, 0.4 * this.cd.baseFps, false, function(): Float {
                            var f2: FlowBox = this.choices[this.currentIdx].f;
                            var x: Float = this.cpBaseX;
                            f2.x = x;
                            return x;
                        });
                    }
                    var cd3: Cooldown;
                    cd3 = this.cd;
                    var value: Float;
                    value = 0.1 * this.cd.baseFps;
                    var flag: Bool;
                    if (cd3.fastCheck.exists(79691776)) {
                        flag = true;
                    } else {
                        cd3._setCd(79691776, value, false, null);
                        flag = false;
                    }
                    if (!flag) {
                        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1);
                    }
                    break;
                }
            }
            this.updateChoice();
            pr.Game.ME.hud.cellsCount.setValue(pr.Game.ME.hero.cells, true);
        }
    }

    public override function onResize(): Void {
        inline function setPos(o: h2d.Object, x: Float, y: Float): Void {
            o.x = x;
            o.y = y;
        }
        super.onResize();
        this.count.onResize();
        this.fCount.reflow();
        var fCount: h2d.Flow = this.fCount;
        var x2: Float = this.fControlLabel.x + this.fControlLabel.get_outerWidth() - this.fCount.get_outerWidth();
        var y2: Float = this.fControlLabel.y - this.fCount.get_outerHeight() - Std.int(this.get_pixelScale() * 10.0);
        fCount.x = x2;
        fCount.y = y2;
        var fb2: FlowBox = this.fb;
        var fb3: FlowBox = this.fb;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var layoutKey: String = "co_windowWid";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        fb2.set_minWidth(fb3.set_maxWidth(Std.int(customStageWidth * (cast(v02, Float) * 0.01))));
        this.updateChoice();
        this.title.onResize();
        var paddingBottom: Int = Std.int(this.get_pixelScale() * 5.0);
        this.fb.getProperties(this.title).paddingBottom = paddingBottom;
        this.subText.onResize();
        var paddingBottom2: Int = Std.int(this.get_pixelScale() * 10.0);
        this.fb.getProperties(this.subText).paddingTop = this.fb.getProperties(this.subText).paddingBottom = paddingBottom2;
        var line2: HSprite = this.line;
        var fbMinWidth: Null<Int> = this.fb.minWidth;
        var value: Float = this.get_pixelScale() * 12.0;
        var n: Int = cast(fbMinWidth, Int) - Std.int(value);
        var line3: HSprite = this.line;
        var iPoint: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData.x, frameData.y);
            line3.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(line3.pivot.coordX + realX2);
                iPoint.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(realWid * line3.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            iPoint = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                iPoint.x = -Std.int(line3.pivot.coordX);
                iPoint.y = -Std.int(line3.pivot.coordY);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    iPoint.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = iPoint.x;
        line3.rawTile.dy = iPoint.y;
        line2.scaleX = n / line3.rawTile.width;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.scaleY = pixelScale;
        this.fb.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        this.fb.reflow();
        var fb4: FlowBox = this.fb;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        setPos(fb4, customStageWidth2 - this.fb.get_outerWidth() >> 1, Std.int(this.fCount.y - this.fb.get_outerHeight()) >> 1);
        var cursor: h2d.ScaleGrid = this.cursor;
        var pixelScale2: Float = this.get_pixelScale();
        cursor.scaleX = pixelScale2;
        cursor.scaleY = pixelScale2;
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
            var isPressedDir: Bool;
            if (this.currentIdx < this.choices.length - 1) {
                var controller5: tool.Controller.ControllerAccess;
                controller5 = this.controller;
                var isDownDir: Bool = controller5.isDownDir(12);
                isPressedDir = isDownDir && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller6: tool.Controller.ControllerAccess;
                controller6 = this.controller;
                isPressedDir = controller6.isPressedDir(12);
            }
            if (isPressedDir) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var cd2: Cooldown;
                    cd2 = this.cd;
                    for (item in cd2.cdList) {
                        if (item.k == 75497472) {
                            cd2.cdList.remove(item);
                            item.frames = 0.0;
                            item.cb = null;
                            cd2.fastCheck.remove(item.k);
                            break;
                        }
                    }
                    var f2: FlowBox;
                    f2 = this.choices[this.currentIdx].f;
                    f2.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.updateCursor(this.currentIdx + 1);
                var cdRecv1 = this.cd;
                var cdFps1 = this.cd;
                cdRecv1._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps1.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var isPressedDir2: Bool;
            if (this.currentIdx > 0) {
                var controller7: tool.Controller.ControllerAccess;
                controller7 = this.controller;
                var isDownDir2: Bool = controller7.isDownDir(10);
                isPressedDir2 = isDownDir2 && !this.cd.fastCheck.exists(54525952);
            } else {
                var controller8: tool.Controller.ControllerAccess;
                controller8 = this.controller;
                isPressedDir2 = controller8.isPressedDir(10);
            }
            if (isPressedDir2) {
                if (!Math.isNaN(this.cpBaseX)) {
                    var cd5: Cooldown;
                    cd5 = this.cd;
                    for (item2 in cd5.cdList) {
                        if (item2.k == 75497472) {
                            cd5.cdList.remove(item2);
                            item2.frames = 0.0;
                            item2.cb = null;
                            cd5.fastCheck.remove(item2.k);
                            break;
                        }
                    }
                    var f3: FlowBox;
                    f3 = this.choices[this.currentIdx].f;
                    f3.x = this.cpBaseX;
                    this.cpBaseX = Math.NaN;
                }
                this.updateCursor(this.currentIdx - 1);
                var cdRecv2 = this.cd;
                var cdFps2 = this.cd;
                cdRecv2._setCd(54525952, (this.cd.fastCheck.exists(218103808) ? 0.06 : 0.2) * cdFps2.baseFps, false, null);
                this.cd._setCd(218103808, 0.3 * this.cd.baseFps, false, null);
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var isDownDir3: Bool = controller9.isDownDir(12);
            var flag: Bool;
            if (!isDownDir3) {
                var controller2: tool.Controller.ControllerAccess;
                controller2 = this.controller;
                var isDownDir4: Bool = controller2.isDownDir(10);
                flag = !isDownDir4;
            } else {
                flag = false;
            }
            if (flag) {
                var cd8: Cooldown;
                cd8 = this.cd;
                for (item3 in cd8.cdList) {
                    if (item3.k == 218103808) {
                        cd8.cdList.remove(item3);
                        item3.frames = 0.0;
                        item3.cb = null;
                        cd8.fastCheck.remove(item3.k);
                        break;
                    }
                }
            }
            var controller10: tool.Controller.ControllerAccess = this.controller;
            var isDown: Bool = controller10.isDown(14);
            if (isDown || this.isPush) {
                this.onValidate();
            }
            var controller3: tool.Controller.ControllerAccess = this.controller;
            var isDown2: Bool = controller3.isDown(14);
            if (!isDown2 && !this.isPush) {
                var cd9: Cooldown;
                cd9 = this.cd;
                for (item4 in cd9.cdList) {
                    if (item4.k == 494927872) {
                        cd9.cdList.remove(item4);
                        item4.frames = 0.0;
                        item4.cb = null;
                        cd9.fastCheck.remove(item4.k);
                        break;
                    }
                }
                var cd10: Cooldown;
                cd10 = this.cd;
                for (item5 in cd10.cdList) {
                    if (item5.k == 499122176) {
                        cd10.cdList.remove(item5);
                        item5.frames = 0.0;
                        item5.cb = null;
                        cd10.fastCheck.remove(item5.k);
                        break;
                    }
                }
                this.invests = 0;
            }
            var controller4: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller4.isPressed(16);
            if (isPressed) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1);

                this.tw.create_(function(): Dynamic { return this.fCount.alpha; }, function(alpha: Dynamic): Void { this.fCount.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);

                this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(alpha: Dynamic): Void { this.fControlLabel.alpha = cast(alpha, Float); }, null, 0.0, null, 100.0);

                this.tw.create_(function(): Dynamic { return this.fb.y; }, function(alpha: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.y = cast(alpha, Float);
    }, null, this.fb.y - ((Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height())), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
                if (pr.Game.ME != null) {
                    pr.Game.ME.resume();
                }
                if (this.controller != null) {
                    this.controller.dispose();
                }
                this.controller = null;
            }
        }
        var blink: Float = this.ftime * 0.1;
        var layoutKey: String = "co_blinkCursorSpeed";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.cursor.alpha = 0.8 + (0.2 * Math.cos(blink * cast(v02, Float)));
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(75497472)) {
            var f2: FlowBox = this.choices[this.currentIdx].f;
            var x: Float = this.cpBaseX + Math.cos(this.ftime / 1.25) * Std.int(this.get_pixelScale() * 5.0);
            f2.x = x;
        }
    }
}
