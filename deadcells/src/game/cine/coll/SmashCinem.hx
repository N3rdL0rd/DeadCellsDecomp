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
        var var97: hl.NativeArray<String> = new hl.NativeArray<String>(9);
        var97[0] = Lang.t.get("Incapable de régler un conflit pacifiquement...", null);
        var97[1] = Lang.t.get("J’espère que tout le monde est dans les crédits ici.", null);
        var97[2] = Lang.t.get("J’ai tellement crunché pour en arriver là !", null);
        var97[3] = Lang.t.get("Je n’avais jamais remarqué à quel point le carrelage était froid.", null);
        var97[4] = Lang.t.get("Oh mon dieu ! Ils ont tué le collecteur !", null);
        var97[5] = Lang.t.get("La princesse est dans un autre château.", null);
        var97[6] = Lang.t.get("Plus besoin de dentiste !", null);
        var97[7] = Lang.t.get("Git gu...", null);
        var97[8] = Lang.t.get("Si je n’étais pas là, vous seriez vous ?", null);
        this.funnyTexts = cast hl.types.ArrayObj.alloc(var97);
        var var152: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var152[0] = Lang.t.get("Vous ne pouvez me vaincre !", null);
        var152[1] = Lang.t.get("J’ai rien senti !", null);
        var152[2] = Lang.t.get("Sans la potion vous ne valez rien !", null);
        this.texts = cast hl.types.ArrayObj.alloc(var152);
        var var174: hl.NativeArray<String> = new hl.NativeArray<String>(3);
        var174[0] = Lang.t.get("Outch !", null);
        var174[1] = Lang.t.get("Aïe !", null);
        var174[2] = Lang.t.get("Urgh !", null);
        this.painTexts = cast hl.types.ArrayObj.alloc(var174);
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
        var var66: (Void -> Dynamic) = () -> this.startMask.alpha;
        var var67: (Void -> Float);
        if (var66 == null) {
            var67 = null;
        } else {
            var67 = () -> cast(var66(), Float);
        }
        var var68: ((Dynamic) -> Void) = (_setV) -> this.startMask.alpha = cast(_setV, Float);
        var var69: ((Float) -> Void);
        var69 = var68;
        var _tween: Tween = tw2.create_(var67, var69, cast 1, 0.0, null, 300.0);
        this.delayer.addS("newText", function() {
        var var1: String;
        if (this.texts.length > 0) {
            var1 = this.texts.shift();
        } else {
            var1 = GetText.inlineL113(Lang.t, "...", null);
        }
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
            var var24: Int;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var24 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var24 = hxd.Window.getInstance().get_width();
            }
            var var28: Int;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var28 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var28 = hxd.Window.getInstance().get_height();
            }
            var bounds: h2d.col.Bounds = this.cs.root.getBounds(null, null);
            csRoot.posChanged = true;
            csRoot.x = var24 * 0.2;
            csRoot.posChanged = true;
            csRoot.y = var28 * 0.3 - (bounds.yMax - bounds.yMin) * 0.5;
        }
    }

    public override function onResize(): Void {
        var var50: Int;
        var var57: Int;
        var var65: Int;
        var var70: Int;
        var var93: Int;
        var var111: Int;
        super.onResize();
        if (this.startMask != null) {
            this.startMask.clear();
            this.startMask.beginFill(16777215, 1.0);
            var startMask2: h2d.Graphics = this.startMask;
            var var9: Int = Process.CUSTOM_STAGE_WIDTH;
            if (var9 > 0) {
                var9 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var9 = hxd.Window.getInstance().get_width();
            }
            var var13: Float = var9;
            var9 = Process.CUSTOM_STAGE_HEIGHT;
            if (var9 > 0) {
                var9 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var9 = hxd.Window.getInstance().get_height();
            }
            startMask2.drawRect(0.0, 0.0, var13, var9);
            this.startMask.endFill();
        }
        if (this.endMask != null) {
            this.endMask.clear();
            this.endMask.beginFill(16777215, 1.0);
            var endMask2: h2d.Graphics = this.endMask;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var50 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var50 = hxd.Window.getInstance().get_width();
            }
            var var52: Float = var50;
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var57 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var57 = hxd.Window.getInstance().get_height();
            }
            endMask2.drawRect(0.0, 0.0, var52, var57);
            this.endMask.endFill();
        }
        if (this.cs != null) {
            var csRoot: h2d.Layers = this.cs.root;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var65 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var65 = hxd.Window.getInstance().get_width();
            }
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var70 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var70 = hxd.Window.getInstance().get_height();
            }
            var bounds: h2d.col.Bounds = this.cs.root.getBounds(null, null);
            csRoot.posChanged = true;
            csRoot.x = var65 * 0.2;
            csRoot.posChanged = true;
            csRoot.y = var70 * 0.3 - (bounds.yMax - bounds.yMin) * 0.5;
        }
        if (this.clb != null) {
            this.clb.reflow();
            var clb2: ControlLabel = this.clb;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var93 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var93 = hxd.Window.getInstance().get_width();
            }
            var var106: Float = Std.int(var93 * 0.95) - this.clb.get_outerWidth() - Std.int(this.get_pixelScale() * 5.0);
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var111 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var111 = hxd.Window.getInstance().get_height();
            }
            var var114: Float = var111 * 0.95;
            var var118: Int = Std.int(var114) - this.clb.get_outerHeight();
            var var28: Int = Std.int(this.get_pixelScale() * 5.0);
            clb2.posChanged = true;
            clb2.x = var106;
            clb2.posChanged = true;
            clb2.y = var118 - var28;
        }
    }

    public override function update(): Void {
        var var12: Bool;
        var var103: CdInst;
        var var125: Int;
        var var130: Int;
        var var132: Int;
        var var134: Int;
        var var143: Int;
        var var149: Int;
        var var151: Int;
        var var154: Int;
        var tw2: Tweenie;
        var var52: (Void -> Dynamic);
        var var53: (Void -> Float);
        var var54: ((Dynamic) -> Void);
        var var55: ((Float) -> Void);
        var _tween: Tween;
        var controller2: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var261: Int;
        var var270: Bool;
        var var274: Int;
        var var66: Bool;
        var var287: Int;
        var var67: Bool;
        var var297: Bool;
        var tw3: Tweenie;
        var var334: (Void -> Dynamic);
        var var335: (Void -> Float);
        var var336: ((Dynamic) -> Void);
        var var337: ((Float) -> Void);
        var controller3: tool.Controller.ControllerAccess;
        var nextText: String;
        var cd3: Cooldown;
        var var392: Float;
        var var395: CdInst;
        var var416: CdInst;
        var tw4: Tweenie;
        var var433: (Void -> Dynamic);
        var var434: (Void -> Float);
        var var435: ((Dynamic) -> Void);
        var var436: ((Float) -> Void);
        var clb2: ControlLabel;
        var alpha2: Float;
        var var465: Float;
        super.update();
        if (this.isEnding) {
            return;
        }
        var cd2: Cooldown = this.cd;
        var var83: Float = (2.0 + Math.random() * 2.0) * this.cd.baseFps;
        if (cd2.fastCheck.exists(855638016)) {
            var12 = true;
        } else {
            var var87: Float = Math.ffloor(var83 * 1000.0) / 1000.0;
            var var15: CdInst = cd2._getCdObject(855638016);
            if (var15 != null && var87 < var15.frames && false) {
            } else {
                if (var87 <= 0.0) {
                    if (var15 != null) {
                        cd2.cdList.remove(var15);
                        var15.frames = 0.0;
                        var15.cb = null;
                        cd2.fastCheck.remove(var15.k);
                    }
                } else {
                    cd2.fastCheck.set(855638016, true);
                    if (var15 != null) {
                        var15.frames = var87;
                    } else {
                        cd2.cdList.push(new CdInst(855638016, var87));
                    }
                }
                if (null != null) {
                    if (var87 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var103 = cd2._getCdObject(855638016);
                        if (var103 == null) {
                            throw 'cannot bind onComplete(${855638016}): cooldown ${855638016} isn\'t running';
                        }
                        var103.cb = null;
                    }
                }
            }
            var12 = false;
        }
        if (!var12 && !this.cd.fastCheck.exists(33554432)) {
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            var var27: tool.FxTileCache.FxTile = assetsFxTile2._fxLightningA[Std.random(assetsFxTile2._fxLightningA.length)];
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var125 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var125 = hxd.Window.getInstance().get_width();
            }
            var var128: Float = var125 / this.fxSbAdd.scaleX;
            if (var128 > 0.0) {
                var130 = Std.int(var128 + 0.5);
                var132 = (var130 < var128 ? var130 + 1 : var130);
            } else {
                if (var128 < 0.0) {
                    var134 = Std.int(var128 - 0.5);
                    var132 = (var134 < var128 ? var134 + 1 : var134);
                } else {
                    var132 = 0;
                }
            }
            if (Process.CUSTOM_STAGE_HEIGHT > 0) {
                var143 = Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var143 = hxd.Window.getInstance().get_height();
            }
            var var147: Float = var143 / this.fxSbAdd.scaleY;
            if (var147 > 0.0) {
                var149 = Std.int(var147 + 0.5);
                var151 = (var149 < var147 ? var149 + 1 : var149);
            } else {
                if (var147 < 0.0) {
                    var154 = Std.int(var147 - 0.5);
                    var151 = (var154 < var147 ? var154 + 1 : var154);
                } else {
                    var151 = 0;
                }
            }
            var p: HParticle = this.fxPool.alloc(this.fxSbNormal, var27, var132 * 0.55, var151 * 0.3, false, null, null);
            p.playAnimAndKill(Assets.fx, "fxLightningA", cast 1);
            p.scaleX = p.scaleY = 1.7;
            this.delayer.addS(null, function() {
        var var35: Int;
        var var40: Int;
        var var42: Int;
        var var51: Int;
        var var59: Int;
        var var62: Int;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var var8: tool.FxTileCache.FxTile = assetsFxTile._fxLightningB[Std.random(assetsFxTile._fxLightningB.length)];
        if (Process.CUSTOM_STAGE_WIDTH > 0) {
            var35 = Process.CUSTOM_STAGE_WIDTH;
        } else {
            var35 = hxd.Window.getInstance().get_width();
        }
        var var36: Float = var35 / this.fxSbAdd.scaleX;
        if (var36 > 0.0) {
            var var38: Int = Std.int(var36 + 0.5);
            var40 = (var38 < var36 ? var38 + 1 : var38);
        } else {
            if (var36 < 0.0) {
                var42 = Std.int(var36 - 0.5);
                var40 = (var42 < var36 ? var42 + 1 : var42);
            } else {
                var40 = 0;
            }
        }
        if (Process.CUSTOM_STAGE_HEIGHT > 0) {
            var51 = Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var51 = hxd.Window.getInstance().get_height();
        }
        var var55: Float = var51 / this.fxSbAdd.scaleY;
        if (var55 > 0.0) {
            var var57: Int = Std.int(var55 + 0.5);
            var59 = (var57 < var55 ? var57 + 1 : var57);
        } else {
            if (var55 < 0.0) {
                var62 = Std.int(var55 - 0.5);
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
                if (this.waitForActionFrame[0] < this.kfs[this.cur].curFrame) {
                    this.kfs[this.cur].pause = true;
                }
            }
            if (this.waitForActionFrame.length == 1) {
                this.isEnding = true;
                tw2 = Main.ME.tw;
                var52 = () -> this.endMask.alpha;
                if (var52 == null) {
                    var53 = null;
                } else {
                    var53 = () -> cast(var52(), Float);
                }
                var54 = (_setV) -> this.endMask.alpha = cast(_setV, Float);
                var55 = var54;
                _tween = Tweenie.inlineL357(tw2, var53, var55, cast 0, 1.0, 200.0);
                _tween.end(function() {
        this.destroyed = true;
        this.endCb();
    });
            } else {
                if (!this.cd.fastCheck.exists(33554432)) {
                    controller2 = pr.Game.ME.controller;
                    if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                        parent2 = controller2.parent;
                        if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                            var261 = parent2.get_bindings().primary[14];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var261 >= 0) {
                                var270 = hxd.Key.isPressed(var261);
                            } else {
                                var270 = false;
                            }
                            if (!var270) {
                                var274 = parent2.get_bindings().secondary[14];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var274 >= 0) {
                                    var66 = hxd.Key.isPressed(var274);
                                } else {
                                    var66 = false;
                                }
                            } else {
                                var66 = true;
                            }
                            if (!var66) {
                                var287 = parent2.get_bindings().third[14];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var287 >= 0) {
                                    var67 = hxd.Key.isPressed(var287);
                                } else {
                                    var67 = false;
                                }
                                var297 = var67;
                            } else {
                                var297 = true;
                            }
                        } else {
                            var297 = true;
                        }
                    } else {
                        var297 = false;
                    }
                } else {
                    var297 = false;
                }
                if (var297 && this.waitForActionFrame.length > 0) {
                    this.kfs[this.cur].pause = false;
                    this.kfs[this.cur].set_currentFrame(cast(this.waitForActionFrame.shift(), Int) + 1);
                    this.delayer.cancelById("newText");
                    pr.Game.ME.curLevel.lAudio.playEvent(this.kickSfxDeck.pop(), null, null, null);
                    this.setText(null);
                    tw3 = this.tw;
                    var334 = () -> this.startMask.alpha;
                    if (var334 == null) {
                        var335 = null;
                    } else {
                        var335 = () -> cast(var334(), Float);
                    }
                    var336 = (_setV) -> this.startMask.alpha = cast(_setV, Float);
                    var337 = var336;
                    _tween = Tweenie.inlineL357(tw3, var335, var337, 0.35, 0.0, 100.0);
                    controller3 = pr.Game.ME.controller;
                    if (controller3.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && controller3.parent.gc != null) {
                        controller3.parent.gc.rumble(1.0, 0.1);
                    }
                    if (this.texts.length > 0) {
                        nextText = this.texts.shift();
                        this.delayer.addS("newText", () -> this.setText(nextText), 0.5);
                    }
                    if (this.painTexts.length > 0) {
                        this.delayer.addS("newText", () -> this.setText(this.painTexts.splice(Std.random(this.painTexts.length), 1)[0]), 0.1);
                    }
                    cd3 = this.cd;
                    var392 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                    var395 = cd3._getCdObject(33554432);
                    if (var395 != null && var392 < var395.frames && false) {
                    } else {
                        if (var392 <= 0.0) {
                            if (var395 != null) {
                                cd3.cdList.remove(var395);
                                var395.frames = 0.0;
                                var395.cb = null;
                                cd3.fastCheck.remove(var395.k);
                            }
                        } else {
                            cd3.fastCheck.set(33554432, true);
                            if (var395 != null) {
                                var395.frames = var392;
                            } else {
                                cd3.cdList.push(new CdInst(33554432, var392));
                            }
                        }
                        if (null != null) {
                            if (var392 <= 0.0) {
                                (null : () -> Dynamic)();
                            } else {
                                var416 = cd3._getCdObject(33554432);
                                if (var416 == null) {
                                    throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                                }
                                var416.cb = null;
                            }
                        }
                    }
                    tw4 = this.tw;
                    var433 = () -> this.shake;
                    if (var433 == null) {
                        var434 = null;
                    } else {
                        var434 = () -> cast(var433(), Float);
                    }
                    var435 = (_setV) -> this.shake = cast(_setV, Float);
                    var436 = var435;
                    _tween = Tweenie.inlineL357(tw4, var434, var436, cast 1, 0.0, 500.0);
                }
            }
        }
        if (this.kfs[this.cur] != null) {
            if (this.kfs[this.cur].pause) {
                clb2 = this.clb;
                alpha2 = clb2.alpha;
                var465 = Math.abs(Math.cos(this.ftime / 5.0)) - this.clb.alpha;
                clb2.alpha = alpha2 + var465 * 0.1;
            } else {
                this.clb.alpha = 0.0;
            }
        } else {
            this.clb.alpha = 0.0;
        }
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var71: CdInst;
        var var93: Int;
        var var99: Int;
        var var101: Int;
        var var105: Int;
        super.postUpdate();
        var cd2: Cooldown = this.cd;
        var var49: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(209715200)) {
            var9 = true;
        } else {
            var var52: Float = Math.ffloor(var49 * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(209715200);
            if (var13 != null && var52 < var13.frames && false) {
            } else {
                if (var52 <= 0.0) {
                    if (var13 != null) {
                        cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    cd2.fastCheck.set(209715200, true);
                    if (var13 != null) {
                        var13.frames = var52;
                    } else {
                        cd2.cdList.push(new CdInst(209715200, var52));
                    }
                }
                if (null != null) {
                    if (var52 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var71 = cd2._getCdObject(209715200);
                        if (var71 == null) {
                            throw 'cannot bind onComplete(${209715200}): cooldown ${209715200} isn\'t running';
                        }
                        var71.cb = null;
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var var26: tool.FxTileCache.FxTile = assetsFxTile._fxWhiteRay[Std.random(assetsFxTile._fxWhiteRay.length)];
            var var89: Float = Math.random() * 17.0;
            if (Process.CUSTOM_STAGE_WIDTH > 0) {
                var93 = Process.CUSTOM_STAGE_WIDTH;
            } else {
                var93 = hxd.Window.getInstance().get_width();
            }
            var var96: Float = var93 / this.fxSbAdd.scaleX;
            if (var96 > 0.0) {
                var99 = Std.int(var96 + 0.5);
                var101 = (var99 < var96 ? var99 + 1 : var99);
            } else {
                if (var96 < 0.0) {
                    var105 = Std.int(var96 - 0.5);
                    var101 = (var105 < var96 ? var105 + 1 : var105);
                } else {
                    var101 = 0;
                }
            }
            var var113: Float = -67.0 + Math.random() * 234.0;
            var p: HParticle = this.fxPool.alloc(this.fxSbAdd, var26, var89 + var101, var113, false, null, null);
            p.setFadeS(0.2 + Math.random() * 0.04999999999999999, 0.6, 0.6);
            p.scaleX = (15.0 + Math.random() * 25.0) / 2.0;
            p.scaleY = (4.0 + Math.random() * 2.0) / 2.0;
            p.scaleMul = 0.97 + Math.random() * 0.040000000000000036;
            p.rotation = 3.14 - 0.35 * (0.8 + Math.random() * 0.3999999999999999);
            var var153: Float = 16777215 >>> 16;
            var var160: Float = var153 + ((4443621 >>> 16) - var153) * 1.0;
            p.r = Std.int((var160 > 0.0 ? var160 + 0.5 : (var160 < 0.0 ? var160 - 0.5 : 0.0))) / 255.0;
            var var175: Float = 16777215 >>> 8 & 255;
            var var183: Float = var175 + ((4443621 >>> 8 & 255) - var175) * 1.0;
            p.g = Std.int((var183 > 0.0 ? var183 + 0.5 : (var183 < 0.0 ? var183 - 0.5 : 0.0))) / 255.0;
            var var195: Float = 16777215 & 255;
            var var201: Float = var195 + ((4443621 & 255) - var195) * 1.0;
            p.b = Std.int((var201 > 0.0 ? var201 + 0.5 : (var201 < 0.0 ? var201 - 0.5 : 0.0))) / 255.0;
            p.set_lifeS(0.6 + Math.random() * 0.4);
        }
    }
}
