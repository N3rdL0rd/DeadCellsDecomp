// This file has been completely decompiled.
package cine.coll;

import cine.KeyframesCinematic;
import libs.Process;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.HParticle;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class SmashCinem extends KeyframesCinematic {
    public var startMask: h2d.Graphics;
    public var endMask: h2d.Graphics;
    public var endCb: (Void -> Void);
    public var clb: ControlLabel;
    public var waitForActionFrame: Array<Int>;
    public var speechSfxDeck: RandDeck;
    public var kickSfxDeck: RandDeck;
    public var cs: CollectorSaying;
    public var isEnding: Bool;
    public var painTexts: Array<String>;
    public var texts: Array<String>;
    public var funnyTexts: Array<String>;
    public var funnySfx: Array<hxd.res.Sound>;

    public function new(hasKingSkin: Bool, endCb: (Void -> Void)) {
        this.funnySfx = [(cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_kick4.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_kick5.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_kick6.wav", hxd.res.Sound) : hxd.res.Sound), (cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_collector_kick7.wav", hxd.res.Sound) : hxd.res.Sound)];
        this.funnyTexts = [Lang.t.get("Incapable de régler un conflit pacifiquement...", null), Lang.t.get("J’espère que tout le monde est dans les crédits ici.", null), Lang.t.get("J’ai tellement crunché pour en arriver là !", null), Lang.t.get("Je n’avais jamais remarqué à quel point le carrelage était froid.", null), Lang.t.get("Oh mon dieu ! Ils ont tué le collecteur !", null), Lang.t.get("La princesse est dans un autre château.", null), Lang.t.get("Plus besoin de dentiste !", null), Lang.t.get("Git gu...", null), Lang.t.get("Si je n’étais pas là, vous seriez vous ?", null)];
        this.texts = [Lang.t.get("Vous ne pouvez me vaincre !", null), Lang.t.get("J’ai rien senti !", null), Lang.t.get("Sans la potion vous ne valez rien !", null)];
        this.painTexts = [Lang.t.get("Outch !", null), Lang.t.get("Aïe !", null), Lang.t.get("Urgh !", null)];
        if (hasKingSkin) {
            super("cinematics/collecteur_end_king/", ["collectorEndKing"]);
        } else {
            super("cinematics/collecteur_end_beheaded/", ["collectorEndBeheaded"]);
        }
        this.endCb = endCb;
        this.startMask = new h2d.Graphics(null);
        this.root.addChildAt(this.startMask, 999);
        this.endMask = new h2d.Graphics(null);
        this.endMask.alpha = 0.0;
        this.root.addChildAt(this.endMask, 999);
        this.isEnding = false;
        this.clb = new ControlLabel([14], GetText.inlineL113(Lang.t, "Frapper", null), null, null, null, null);
        this.root.addChildAt(this.clb, 10);
        this.waitForActionFrame = [33, 76, 119, 162, 171];
        this.texts.push(this.funnyTexts[Std.random(this.funnyTexts.length)]);
        this.speechSfxDeck = new RandDeck(null);
        var audioTmp1 = this.speechSfxDeck;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.push((cast loaderTmp1.loadCache("sfx/npc/npc_speech_collector1.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp2 = this.speechSfxDeck;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.push((cast loaderTmp2.loadCache("sfx/npc/npc_speech_collector2.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp3 = this.speechSfxDeck;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.push((cast loaderTmp3.loadCache("sfx/npc/npc_speech_collector3.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp4 = this.speechSfxDeck;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.push((cast loaderTmp4.loadCache("sfx/npc/npc_speech_collector4.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp5 = this.speechSfxDeck;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.push((cast loaderTmp5.loadCache("sfx/npc/npc_speech_collector5.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp6 = this.speechSfxDeck;
        var loaderTmp6 = hxd.Res.get_loader();
        audioTmp6.push((cast loaderTmp6.loadCache("sfx/npc/npc_speech_collector6.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp7 = this.speechSfxDeck;
        var loaderTmp7 = hxd.Res.get_loader();
        audioTmp7.push((cast loaderTmp7.loadCache("sfx/npc/npc_speech_collector7.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp8 = this.speechSfxDeck;
        var loaderTmp8 = hxd.Res.get_loader();
        audioTmp8.push((cast loaderTmp8.loadCache("sfx/npc/npc_speech_collector8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
        this.kickSfxDeck = new RandDeck(null);
        var audioTmp9 = this.kickSfxDeck;
        var loaderTmp9 = hxd.Res.get_loader();
        audioTmp9.push((cast loaderTmp9.loadCache("sfx/cine/rtc_collector_kick1.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp10 = this.kickSfxDeck;
        var loaderTmp10 = hxd.Res.get_loader();
        audioTmp10.push((cast loaderTmp10.loadCache("sfx/cine/rtc_collector_kick2.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp11 = this.kickSfxDeck;
        var loaderTmp11 = hxd.Res.get_loader();
        audioTmp11.push((cast loaderTmp11.loadCache("sfx/cine/rtc_collector_kick3.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp12 = this.kickSfxDeck;
        var loaderTmp12 = hxd.Res.get_loader();
        audioTmp12.push((cast loaderTmp12.loadCache("sfx/cine/rtc_collector_kick8.wav", hxd.res.Sound) : hxd.res.Sound));
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("KingDefault") && Std.random(100) < 10) {
            this.kickSfxDeck.push(this.funnySfx[Std.random(this.funnySfx.length)]);
        }
        this.kickSfxDeck.shuffle();
        this.onResize();
        super.next();
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.startMask.alpha; }, function(_setV: Dynamic): Void { this.startMask.alpha = cast(_setV, Float); }, cast 1, 0.0, null, 300.0);
        this.delayer.addS("newText", function() {
        var var1: String = (this.texts.length > 0 ? this.texts.shift() : GetText.inlineL113(Lang.t, "...", null));
        this.setText(var1);
    }, 0.5);
    }

    public function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public function setText(nt: String): Void {
        if (this.cs != null) {
            this.cs.destroyed = true;
            this.cs = null;
        }
        if (nt != null) {
            this.cs = new CollectorSaying(this, nt, this.speechSfxDeck, null);
            var csRoot: h2d.Layers = this.cs.root;
            var var24: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var28: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bounds: h2d.col.Bounds = this.cs.root.getBounds(null, null);
            csRoot.posChanged = true;
            csRoot.x = var24 * 0.2;
            csRoot.posChanged = true;
            csRoot.y = var28 * 0.3 - (bounds.yMax - bounds.yMin) * 0.5;
        }
    }

    public override function onResize(): Void {
        super.onResize();
        if (this.startMask != null) {
            this.startMask.clear();
            this.startMask.beginFill(16777215, 1.0);
            this.startMask.drawRect(0.0, 0.0, cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width(), Int), cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height(), Int));
            this.startMask.endFill();
        }
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(16777215, 1.0);
            this.endMask.drawRect(0.0, 0.0, cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width(), Int), cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height(), Int));
            this.endMask.endFill();
        }
        if (this.cs != null) {
            var csRoot: h2d.Layers = this.cs.root;
            var var65 = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var var70 = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bounds: h2d.col.Bounds = this.cs.root.getBounds(null, null);
            csRoot.posChanged = true;
            csRoot.x = var65 * 0.2;
            csRoot.posChanged = true;
            csRoot.y = var70 * 0.3 - (bounds.yMax - bounds.yMin) * 0.5;
        }
        if (this.clb != null) {
            this.clb.reflow();
            var clb2: ControlLabel = this.clb;
            var var106: Float = Std.int(cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width(), Int) * 0.95) - this.clb.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0);
            var var118: Float = Std.int(cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height(), Int) * 0.95) - this.clb.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0);
            clb2.posChanged = true;
            clb2.x = var106;
            clb2.posChanged = true;
            clb2.y = var118;
        }
    }

    public override function update(): Void {
                var var12: Bool;
        var var103: CdInst;
        var var132: Int;
        var var151: Int;
        var var55: ((Float) -> Void);
        var _tween: Tween;
        var var66: Bool;
        var var392: Float;
        var var395: CdInst;
        var var416: CdInst;
        super.update();
        if (this.isEnding) {
            return;
        }
        var cd2: Cooldown = this.cd;
        var topFps = this.cd;
        var topFrames: Float = (2.0 + Math.random() * 2.0) * topFps.baseFps;
        if (cd2.fastCheck.exists(855638016)) {
            var12 = true;
        } else {
            cd2._setCd(855638016, topFrames, false, null);
            var12 = false;
        }
        if (!var12 && !this.cd.fastCheck.exists(33554432)) {
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var var27: tool.FxTileCache.FxTile = assetsFxTile2._fxLightningA[Std.random(assetsFxTile2._fxLightningA.length)];
            var var128: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
            if (var128 > 0.0) {
                var var130: Int = Std.int(var128 + 0.5);
                var132 = (var130 < var128 ? var130 + 1 : var130);
            } else {
                if (var128 < 0.0) {
                    var var134: Int = Std.int(var128 - 0.5);
                    var132 = (var134 < var128 ? var134 + 1 : var134);
                } else {
                    var132 = 0;
                }
            }
            var var147: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
            if (var147 > 0.0) {
                var var149: Int = Std.int(var147 + 0.5);
                var151 = (var149 < var147 ? var149 + 1 : var149);
            } else {
                if (var147 < 0.0) {
                    var var154: Int = Std.int(var147 - 0.5);
                    var151 = (var154 < var147 ? var154 + 1 : var154);
                } else {
                    var151 = 0;
                }
            }
            var p: HParticle = this.fxPool.alloc(this.fxSbNormal, var27, var132 * 0.55, var151 * 0.3, (null : { var __alloc: Int; }), null);
            p.playAnimAndKill(Assets.fx, "fxLightningA", cast 1);
            p.scaleX = p.scaleY = 1.7;
            this.delayer.addS(null, function() {
        var var40: Int;
        var var59: Int;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var var8: tool.FxTileCache.FxTile = assetsFxTile._fxLightningB[Std.random(assetsFxTile._fxLightningB.length)];
        var var36: Float = ((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) / this.fxSbAdd.scaleX;
        if (var36 > 0.0) {
            var var38: Int = Std.int(var36 + 0.5);
            var40 = (var38 < var36 ? var38 + 1 : var38);
        } else {
            if (var36 < 0.0) {
                var var42: Int = Std.int(var36 - 0.5);
                var40 = (var42 < var36 ? var42 + 1 : var42);
            } else {
                var40 = 0;
            }
        }
        var var55: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
        if (var55 > 0.0) {
            var var57: Int = Std.int(var55 + 0.5);
            var59 = (var57 < var55 ? var57 + 1 : var57);
        } else {
            if (var55 < 0.0) {
                var var62: Int = Std.int(var55 - 0.5);
                var59 = (var62 < var55 ? var62 + 1 : var62);
            } else {
                var59 = 0;
            }
        }
        var p: HParticle = this.fxPool.alloc(this.fxSbNormal, var8, var40 * 0.65, var59 * 0.15, false, null, null);
        p.playAnimAndKill(Assets.fx, "fxLightningB", cast 1);
        p.scaleX = p.scaleY = 1.7;
    }, 0.07);
        }
        if (this.kfs[this.cur] != null && this.waitForActionFrame.length > 0) {
            if (!this.kfs[this.cur].pause && this.waitForActionFrame.length > 0) {
                if (this.kfs[this.cur].curFrame > this.waitForActionFrame[0]) {
                    this.kfs[this.cur].pause = true;
                }
            }
            if (this.waitForActionFrame.length == 1) {
                this.isEnding = true;
                _tween = Main.ME.tw.create_(function(): Dynamic { return this.endMask.alpha; }, function(_setV: Dynamic): Void { this.endMask.alpha = cast(_setV, Float); }, cast 0, 1.0, null, 200.0);
                _tween.end(function() {
        this.destroyed = true;
        this.endCb();
    });
            } else {
                if ((!this.cd.fastCheck.exists(33554432) ? pr.Game.ME.controller.isPressed(14) : false) && this.waitForActionFrame.length > 0) {
                    this.kfs[this.cur].pause = false;
                    this.kfs[this.cur].set_currentFrame(cast(this.waitForActionFrame.shift(), Int) + 1);
                    this.delayer.cancelById("newText");
                    pr.Game.ME.curLevel.lAudio.playEvent(this.kickSfxDeck.pop(), null, null, null);
                    this.setText(null);
                    _tween = this.tw.create_(function(): Dynamic { return this.startMask.alpha; }, function(_setV: Dynamic): Void { this.startMask.alpha = cast(_setV, Float); }, 0.35, 0.0, null, 100.0);
                    var controller3: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                    if (controller3.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && controller3.parent.gc != null) {
                        controller3.parent.gc.rumble(1.0, 0.1);
                    }
                    if (this.texts.length > 0) {
                        var nextText: String = this.texts.shift();
                        this.delayer.addS("newText", () -> this.setText(nextText), 0.5);
                    }
                    if (this.painTexts.length > 0) {
                        this.delayer.addS("newText", () -> this.setText(this.painTexts.splice(Std.random(this.painTexts.length), 1)[0]), 0.1);
                    }
                    var kickCd = this.cd;
                    kickCd._setCd(33554432, 0.2 * this.cd.baseFps, false, null);
                    _tween = this.tw.create_(function(): Dynamic { return this.shake; }, function(_setV: Dynamic): Void { this.shake = cast(_setV, Float); }, cast 1, 0.0, null, 500.0);
                }
            }
        }
        if (this.kfs[this.cur] != null && this.kfs[this.cur].pause) {
                var clb2: ControlLabel = this.clb;
                clb2.alpha = clb2.alpha + (Math.abs(Math.cos(this.ftime / 5.0)) - this.clb.alpha) * 0.1;
        } else {
            this.clb.alpha = 0.0;
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var71: CdInst;
        var var101: Int;
        super.postUpdate();
        var cd2: Cooldown = this.cd;
        var var49: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(209715200)) {
            var9 = true;
        } else {
            cd2._setCd(209715200, var49, false, null);
            var9 = false;
        }
        if (!var9) {
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var var26: tool.FxTileCache.FxTile = assetsFxTile._fxWhiteRay[Std.random(assetsFxTile._fxWhiteRay.length)];
            var var89: Float = Math.random() * 17.0;
            var var96: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
            if (var96 > 0.0) {
                var var99: Int = Std.int(var96 + 0.5);
                var101 = (var99 < var96 ? var99 + 1 : var99);
            } else {
                if (var96 < 0.0) {
                    var var105: Int = Std.int(var96 - 0.5);
                    var101 = (var105 < var96 ? var105 + 1 : var105);
                } else {
                    var101 = 0;
                }
            }
            var var113: Float = -67.0 + Math.random() * 234.0;
            var p: HParticle = this.fxPool.alloc(this.fxSbAdd, var26, var89 + var101, var113, (null : { var __alloc: Int; }), null);
            p.setFadeS(0.2 + Math.random() * 0.04999999999999999, 0.6, 0.6);
            p.scaleX = (15.0 + Math.random() * 25.0) / 2.0;
            p.scaleY = (4.0 + Math.random() * 2.0) / 2.0;
            p.scaleMul = 0.97 + Math.random() * 0.040000000000000036;
            p.rotation = 3.14 - 0.35 * (0.8 + Math.random() * 0.3999999999999999);
            p.colorize(4443621);
            p.set_lifeS(0.6 + Math.random() * 0.4);
        }
    }
}
