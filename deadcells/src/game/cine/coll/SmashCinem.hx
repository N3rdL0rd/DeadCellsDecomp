// This file has been completely decompiled.
package cine.coll;

import cine.KeyframesCinematic;
import libs.Process;
import libs.RandDeck;
import libs.heaps.HParticle;
import ui.ControlLabel;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.misc.Color;
import ui.Process as Pkg_ui_Process;
import ui.Text;
import ui.UIBox;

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
        this.clb = new ControlLabel([14], Lang.t.get("Frapper",null), null, null, null, null);
        this.root.addChildAt(this.clb, 10);
        this.waitForActionFrame = [33, 76, 119, 162, 171];
        this.texts.push(this.funnyTexts[Std.random(this.funnyTexts.length)]);
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_collector8);
        this.speechSfxDeck.shuffle();
        this.kickSfxDeck = new RandDeck(null);
        this.kickSfxDeck.push(hxd.Res.sfx.cine.rtc_collector_kick1);
        this.kickSfxDeck.push(hxd.Res.sfx.cine.rtc_collector_kick2);
        this.kickSfxDeck.push(hxd.Res.sfx.cine.rtc_collector_kick3);
        this.kickSfxDeck.push(hxd.Res.sfx.cine.rtc_collector_kick8);
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem("KingDefault") && Std.random(100) < 10) {
            this.kickSfxDeck.push(this.funnySfx[Std.random(this.funnySfx.length)]);
        }
        this.kickSfxDeck.shuffle();
        this.onResize();
        super.next();
        this.tw.createMs(this.startMask.alpha, 1>0.0, 300.0);
        this.delayer.addS("newText", function() {
        var nt: String = (this.texts.length > 0 ? this.texts.shift() : Lang.t.get("...",null));
        this.setText(nt);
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
        if (cd2.has("fxLightning")) {
            flag = true;
        } else {
            cd2.setF("fxLightning", topFrames, true, null);
            flag = false;
        }
        if (!flag && !this.cd.has("lock")) {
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
                Main.ME.tw.createMs(this.endMask.alpha, 0>1.0, 200.0).end(function() {
        this.destroyed = true;
        this.endCb();
    });
            } else {
                if ((!this.cd.has("lock") ? pr.Game.ME.controller.isPressed(14) : false) && this.waitForActionFrame.length > 0) {
                    this.kfs[this.cur].pause = false;
                    this.kfs[this.cur].set_currentFrame(cast(this.waitForActionFrame.shift(), Int) + 1);
                    this.delayer.cancelById("newText");
                    pr.Game.ME.curLevel.lAudio.playEvent(this.kickSfxDeck.pop(), null, null, null);
                    this.setText(null);
                    this.tw.createMs(this.startMask.alpha, 0.35>0.0, 100.0);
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
                    kickCd.setF("lock", 0.2 * this.cd.baseFps, true, null);
                    this.tw.createMs(this.shake, 1>0.0, 500.0);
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
        if (cd2.has("fx")) {
            flag = true;
        } else {
            cd2.setF("fx", value, true, null);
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
            var y: Float = -67.0 + Math.random() * 234.0;
            var p: HParticle = this.fxPool.alloc(this.fxSbAdd, fxWhiteRay, value2 + n, y, (null : { var __alloc: Int; }), null);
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

class CollectorSaying extends Pkg_ui_Process {
    public var text: String;
    public var charId: Float;
    public var chars: Array<Int>;
    public var box: UIBox;
    public var bgColor: Int;
    public var tf: Text;
    public var cleanedText: String;
    public var tags: Array<{ var from: Int; @:optional var id: String; @:optional var to: Null<Int>; }>;
    public var padding: Int;
    public var uMaxWid: Int;
    public var tHei: Float;
    public var tWid: Float;
    public var ox: Int;
    public var oy: Int;
    public var shake: Float;
    public var sfxDeck: RandDeck<hxd.res.Sound>;
    public var onSfxPlay: (Void -> Void);

    public function new(p: Process, str: String, sfxDeck: RandDeck<hxd.res.Sound>, onSfxPlay: (Void -> Void)) {
        this.uMaxWid = 150;
        this.padding = 8;
        super(p);
        this.sfxDeck = sfxDeck;
        this.onSfxPlay = onSfxPlay;
        this.bgColor = Color.capInt(2237002, 1.0, 0.32);
        this.shake = 0.0;
        super.createRootInLayers(p.root, Const.ROOT_DP_CTX_UI);
        this.tf = new Text(null, null, null, (null : Null<Float>), null, null);
        this.uMaxWid = 150;
        this.root.addChildAt(this.tf, 1);
        this.box = UIBox.drawBoxCollector(0.0, 0.0, this.padding, this.padding, this.bgColor);
        this.root.addChildAt(this.box, 0);
        var color: Int = cast(Text.COLORS.get("CO"), Int);
        this.tf.set_textColor(color);
        this.text = str;
        var tf3: Text = this.tf;
        var uMaxWid: Float = this.uMaxWid;
        tf3.maxWidthWanted = Std.int(this.get_pixelScale() * uMaxWid);
        tf3.onResize();
        this.tf.set_text(this.text);
        var tf4: Text = this.tf;
        this.tWid = Std.int(tf4.get_textWidth() * tf4.scaleX);
        var tf2: Text = this.tf;
        this.tHei = Std.int(tf2.get_textHeight() * tf2.scaleY);
        this.tf.set_text("");
        this.tags = ([] : Array<{ var from: Int; @:optional var id: String; @:optional var to: Null<Int>; }>);
        var stringBuf: StringBuf = new StringBuf();
        var stringBuf2: StringBuf = new StringBuf();
        var text: String = this.text;
        while (text.length > 0 && Text.REG_TAG.match(text)) {
            var flag: Bool = Text.REG_TAG.matched(2) == "img";
            stringBuf.add(Text.REG_TAG.matchedLeft());
            stringBuf2.add(Text.REG_TAG.matchedLeft());
            if (!flag) {
                this.tags.push({ from: (@:privateAccess stringBuf.pos) >> 1, to: ((@:privateAccess stringBuf.pos) >> 1) + Text.REG_TAG.matched(1).length, id: Text.REG_TAG.matched(2) });
                stringBuf.add(Text.REG_TAG.matched(1));
                stringBuf2.add(Text.REG_TAG.matched(1));
            } else {
                this.tags.push({ from: (@:privateAccess stringBuf.pos) >> 1, to: null, id: Text.REG_TAG.matched(0) });
                stringBuf2.add(Text.REG_TAG.matched(0));
            }
            text = Text.REG_TAG.matchedRight();
        }
        if (text.length > 0) {
            stringBuf.add(text);
        }
        this.tags.reverse();
        this.cleanedText = this.tf.splitText(stringBuf.toString());
        this.charId = 0.0;
        var chars: Array<Int> = ([] : Array<Int>);
        for (i in 0...this.cleanedText.length) {
            chars.push(cast(this.cleanedText.charCodeAt(i), Int));
        }
        this.chars = chars;
        this.onResize();
        this.ox = (2 + Std.random(7)) * (Std.random(2) * 2 - 1);
        this.oy = -Std.random(9);
        this.onResize();
        this.tf.set_text("");
    }

    public override function onResize(): Void {
        super.onResize();
        var tf2: Text = this.tf;
        var uMaxWid: Float = this.uMaxWid;
        tf2.maxWidthWanted = Std.int(this.get_pixelScale() * uMaxWid);
        tf2.onResize();
        this.tf.onResize();
        this.tf.set_text(this.text);
        var tf5: Text = this.tf;
        this.tWid = Std.int(tf5.get_textWidth() * tf5.scaleX);
        var tf3: Text = this.tf;
        this.tHei = Std.int(tf3.get_textHeight() * tf3.scaleY);
        this.box.onResize(this.tWid, this.tHei);
        var tf4: Text = this.tf;
        var box3: UIBox = this.box;
        var x: Float = Std.int(box3.wid + Std.int(box3.padH * box3.get_pixelScale()) * 2 - this.tWid) * 0.5;
        var box2: UIBox = this.box;
        var y: Float = Std.int(box2.hei + Std.int(box2.padV * box2.get_pixelScale()) * 2 - this.tHei) * 0.5;
        tf4.x = x;
        tf4.y = y;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.shake > 0.0) {
            this.shake -= this.tmod * 0.05;
            var root2: h2d.Layers = this.root;
            var x2: Float = root2.x;
            var n: Int = ((Std.int(this.ftime) : Int) % 2 == 0 ? -1 : 1);
            root2.x = x2 + n * this.shake * 3.0;
            var root3: h2d.Layers = this.root;
            var y2: Float = root3.y;
            var n2: Int = ((Std.int(this.ftime) : Int) % 3 == 0 ? -1 : 1);
            root3.y = y2 + n2 * this.shake * 5.0;
        }
    }

    public override function update(): Void {
        super.update();
        if (!(pr.Game.ME != null && !pr.Game.ME.destroyed)) {
            this.destroyed = true;
            return;
        } else {
            if (!this.cd.has("pause") && !this.destroyed && !(this.charId >= this.chars.length - 1)) {
                var speed: Float;
                speed = 1.0;
                var i: Int;
                i = Std.int(this.charId);
                var len: Int;
                len = 0;
                var punct: Null<Int>;
                punct = null;
                while (i < this.chars.length) {
                    punct = this.chars[i];
                    var char: Int;
                    char = this.chars[i];
                    if (char != 33 && char != 65281) {
                        var shared: Int = 46;
                        if (char != shared) {
                            if (char == 63 || char == 65311) {
                                speed = 1.2;
                                break;
                            }
                        } else {
                            if (this.chars[i + 1] == shared) {
                                speed = 0.6;
                                break;
                            }
                        }
                        len++;
                        i++;
                    } else {
                        speed = 3.0;
                        break;
                    }
                }
                if (len >= 20) {
                    speed += 1.0;
                }
                var accu: Float;
                accu = this.tmod * speed;
                while (accu > 0.0) {
                    var last: Int;
                    last = Std.int(this.charId);
                    if (Std.int(this.charId += (accu > 1.0 ? 1.0 : accu)) != last) {
                        var t: String;
                        t = this.cleanedText.substr(0, Std.int(this.charId) + 1);
                        for (tag in this.tags) {
                            if (this.charId >= tag.from) {
                                if (tag.to == null) {
                                    var substring2: String;
                                    substring2 = t.substring(0, tag.from);
                                    var str: String;
                                    str = substring2 + tag.id;
                                    var substring3: String;
                                    substring3 = t.substring(tag.from, null);
                                    t = str + substring3;
                                } else {
                                    var substring4: String;
                                    substring4 = t.substring(0, tag.from);
                                    var str2: String;
                                    str2 = substring4 + "{";
                                    var substring5: String;
                                    substring5 = t.substring(tag.from, tag.to);
                                    var str3: String;
                                    str3 = str2 + substring5;
                                    var str4: String;
                                    str4 = str3 + "@";
                                    var str5: String;
                                    str5 = str4 + tag.id;
                                    var str6: String;
                                    str6 = str5 + "}";
                                    var substring6: String;
                                    substring6 = t.substring(cast(tag.to, Int), null);
                                    t = str6 + substring6;
                                }
                            }
                        }
                        this.tf.set_text(t);
                        var c: Null<Int>;
                        c = this.chars[Std.int(this.charId)];
                        if (c == 33 || c == 65281) {
                            this.shake = 0.5;
                            var cd2: Cooldown;
                            cd2 = this.cd;
                            var value: Float;
                            cd2.setF("pause", 0.5 * this.cd.baseFps, true, null);
                        }
                        if (c == 46 || c == 65294) {
                            var cd3: Cooldown;
                            cd3 = this.cd;
                            var value2: Float;
                            var cdFps: Cooldown = this.cd;
                            cd3.setF("pause", ((this.chars[Std.int(this.charId) + 1] : Null<Int>) == 46 || (this.chars[Std.int(this.charId) + 1] : Null<Int>) == 65294 ? 0.2 : 0.3) * cdFps.baseFps, true, null);
                        }
                        if (c == 8230) {
                            var cd4: Cooldown;
                            cd4 = this.cd;
                            var value3: Float;
                            cd4.setF("pause", 0.4 * this.cd.baseFps, true, null);
                        }
                        if (c == 44 || c == 65292) {
                            var cd5: Cooldown;
                            cd5 = this.cd;
                            var value4: Float;
                            cd5.setF("pause", 0.2 * this.cd.baseFps, true, null);
                        }
                        if ((this.chars[Std.int(this.charId)] : Null<Int>) != null && (this.chars[Std.int(this.charId) + 1] : Null<Int>) != null && cast((this.chars[Std.int(this.charId)] : Null<Int>), Int) >= 65 && cast((this.chars[Std.int(this.charId)] : Null<Int>), Int) <= 90 && cast((this.chars[Std.int(this.charId) + 1] : Null<Int>), Int) >= 65 && cast((this.chars[Std.int(this.charId) + 1] : Null<Int>), Int) <= 90) {
                            this.shake = (punct == 63 || punct == 33 ? 1.0 : 0.4);
                        }
                        if (this.cd.has("pause")) {
                            accu = 0.0;
                        } else {
                            if (this.box.visible && this.sfxDeck != null) {
                                this.playSpeechSfx();
                            }
                        }
                    }
                    accu -= 1.0;
                }
            }
        }
    }

    public function playSpeechSfx(): Void {
        var cd2: Cooldown = this.cd;
        var value: Float = 0.075 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.has("speech")) {
            flag = true;
        } else {
            cd2.setF("speech", value, true, null);
            flag = false;
        }
        if (flag) {
            return;
        }
        if (this.onSfxPlay != null) {
            this.onSfxPlay();
        }
        Audio.ME.playSpeechEvent(this.sfxDeck.pop(), null, null);
    }
}
