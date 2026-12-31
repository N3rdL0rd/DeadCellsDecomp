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
    public var speechSfxDeck: RandDeck<hxd.res.Sound>;
    public var kickSfxDeck: RandDeck<hxd.res.Sound>;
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
        var text: String = (this.texts.length > 0 ? this.texts.shift() : GetText.inlineL113(Lang.t, "...", null));
        this.setText(text);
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
            var customStageWidth: Int = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var customStageHeight: Int = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bounds: h2d.col.Bounds = this.cs.root.getBounds(null, null);
            csRoot.x = customStageWidth * 0.2;
            csRoot.y = customStageHeight * 0.3 - (bounds.yMax - bounds.yMin) * 0.5;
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
            var customStageWidth = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
            var customStageHeight = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            var bounds: h2d.col.Bounds = this.cs.root.getBounds(null, null);
            csRoot.x = customStageWidth * 0.2;
            csRoot.y = customStageHeight * 0.3 - (bounds.yMax - bounds.yMin) * 0.5;
        }
        if (this.clb != null) {
            this.clb.reflow();
            var clb: ControlLabel = this.clb;
            var x: Float = Std.int(cast(Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width(), Int) * 0.95) - this.clb.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0);
            var y: Float = Std.int(cast(Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height(), Int) * 0.95) - this.clb.get_outerHeight() - Std.int(this.get_pixelScale() * 5.0);
            clb.x = x;
            clb.y = y;
        }
    }

    public override function update(): Void {
                var flag: Bool;
        var cdInst: CdInst;
        var n: Int;
        var n2: Int;
        var value: ((Float) -> Void);
        var _tween: Tween;
        var flag2: Bool;
        var value2: Float;
        var cdInst2: CdInst;
        var cdInst3: CdInst;
        super.update();
        if (this.isEnding) {
            return;
        }
        var cd2: Cooldown = this.cd;
        var topFps = this.cd;
        var topFrames: Float = (2.0 + Math.random() * 2.0) * topFps.baseFps;
        if (cd2.fastCheck.exists(855638016)) {
            flag = true;
        } else {
            cd2._setF(855638016, topFrames, true, null);
            flag = false;
        }
        if (!flag && !this.cd.fastCheck.exists(33554432)) {
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var fxLightningA: tool.FxTileCache.FxTile = assetsFxTile2._fxLightningA[Std.random(assetsFxTile2._fxLightningA.length)];
            var value3: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
            if (value3 > 0.0) {
                var n3: Int = Std.int(value3 + 0.5);
                n = (n3 < value3 ? n3 + 1 : n3);
            } else {
                if (value3 < 0.0) {
                    var n4: Int = Std.int(value3 - 0.5);
                    n = (n4 < value3 ? n4 + 1 : n4);
                } else {
                    n = 0;
                }
            }
            var value4: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
            if (value4 > 0.0) {
                var n5: Int = Std.int(value4 + 0.5);
                n2 = (n5 < value4 ? n5 + 1 : n5);
            } else {
                if (value4 < 0.0) {
                    var n6: Int = Std.int(value4 - 0.5);
                    n2 = (n6 < value4 ? n6 + 1 : n6);
                } else {
                    n2 = 0;
                }
            }
            var p: HParticle = this.fxPool.alloc(this.fxSbNormal, fxLightningA, n * 0.55, n2 * 0.3, (null : { var __alloc: Int; }), null);
            p.playAnimAndKill(Assets.fx, "fxLightningA", cast 1);
            p.scaleX = p.scaleY = 1.7;
            this.delayer.addS(null, function() {
        var n7: Int;
        var n8: Int;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var fxLightningB: tool.FxTileCache.FxTile = assetsFxTile._fxLightningB[Std.random(assetsFxTile._fxLightningB.length)];
        var value5: Float = ((Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) / this.fxSbAdd.scaleX;
        if (value5 > 0.0) {
            var n9: Int = Std.int(value5 + 0.5);
            n7 = (n9 < value5 ? n9 + 1 : n9);
        } else {
            if (value5 < 0.0) {
                var n10: Int = Std.int(value5 - 0.5);
                n7 = (n10 < value5 ? n10 + 1 : n10);
            } else {
                n7 = 0;
            }
        }
        var value: Float = (Process.CUSTOM_STAGE_HEIGHT > 0 ? Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()) / this.fxSbAdd.scaleY;
        if (value > 0.0) {
            var n11: Int = Std.int(value + 0.5);
            n8 = (n11 < value ? n11 + 1 : n11);
        } else {
            if (value < 0.0) {
                var n12: Int = Std.int(value - 0.5);
                n8 = (n12 < value ? n12 + 1 : n12);
            } else {
                n8 = 0;
            }
        }
        var p: HParticle = this.fxPool.alloc(this.fxSbNormal, fxLightningB, n7 * 0.65, n8 * 0.15, false, null, null);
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
                    var controller: tool.Controller.ControllerAccess = pr.Game.ME.controller;
                    if (controller.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && controller.parent.gc != null) {
                        controller.parent.gc.rumble(1.0, 0.1);
                    }
                    if (this.texts.length > 0) {
                        var nextText: String = this.texts.shift();
                        this.delayer.addS("newText", () -> this.setText(nextText), 0.5);
                    }
                    if (this.painTexts.length > 0) {
                        this.delayer.addS("newText", () -> this.setText(this.painTexts.splice(Std.random(this.painTexts.length), 1)[0]), 0.1);
                    }
                    var kickCd = this.cd;
                    kickCd._setF(33554432, 0.2 * this.cd.baseFps, true, null);
                    _tween = this.tw.create_(function(): Dynamic { return this.shake; }, function(_setV: Dynamic): Void { this.shake = cast(_setV, Float); }, cast 1, 0.0, null, 500.0);
                }
            }
        }
        if (this.kfs[this.cur] != null && this.kfs[this.cur].pause) {
                var clb: ControlLabel = this.clb;
                clb.alpha = clb.alpha + (Math.abs(Math.cos(this.ftime / 5.0)) - this.clb.alpha) * 0.1;
        } else {
            this.clb.alpha = 0.0;
        }
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        var cdInst: CdInst;
        var n: Int;
        super.postUpdate();
        var cd2: Cooldown = this.cd;
        var value: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(209715200)) {
            flag = true;
        } else {
            cd2._setF(209715200, value, true, null);
            flag = false;
        }
        if (!flag) {
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var fxWhiteRay: tool.FxTileCache.FxTile = assetsFxTile._fxWhiteRay[Std.random(assetsFxTile._fxWhiteRay.length)];
            var value2: Float = Math.random() * 17.0;
            var value3: Float = (Process.CUSTOM_STAGE_WIDTH > 0 ? Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width()) / this.fxSbAdd.scaleX;
            if (value3 > 0.0) {
                var n2: Int = Std.int(value3 + 0.5);
                n = (n2 < value3 ? n2 + 1 : n2);
            } else {
                if (value3 < 0.0) {
                    var n3: Int = Std.int(value3 - 0.5);
                    n = (n3 < value3 ? n3 + 1 : n3);
                } else {
                    n = 0;
                }
            }
            var value4: Float = -67.0 + Math.random() * 234.0;
            var p: HParticle = this.fxPool.alloc(this.fxSbAdd, fxWhiteRay, value2 + n, value4, (null : { var __alloc: Int; }), null);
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
