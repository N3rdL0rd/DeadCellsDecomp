// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.RandDeck;
import libs.misc.Color;
import ui.Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import libs.Cooldown.CdInst;
class Saying extends Process {
    public static var ALL: Array<Saying> = [];

    public var e: Entity;
    public var text: String;
    public var charId: Float;
    public var chars: Array<Int>;
    public var box: UIBox;
    public var bgColor: Int;
    public var tf: Text;
    public var level: pr.Level;
    public var cleanedText: String;
    public var tags: Array<{ var from: Int; @:optional var id: String; @:optional var to: Null<Int>; }>;
    public var padding: Int;
    public var uMaxWid: Int;
    public var tHei: Float;
    public var tWid: Float;
    public var ox: Int;
    public var oy: Int;
    public var shake: Float;
    public var sfxDeck: RandDeck;
    public var onSfxPlay: (Void -> Void);
    public var speechVolume: Float;
    public var forceSfxPlay: Bool;

    public function new(e: Entity, str: String, bgCol: Null<Int>, sfxDeck: RandDeck, onSfxPlay: (Void -> Void), offsetX: Null<Int>, offsetY: Null<Int>) {
        var var8: Int;
        var get3: Int;
        var var124: Bool;
        var var204: Int;
        var var207: Int;
        if (bgCol == null) {
            var8 = 2237002;
            var var3: Null<Int> = var8;
            bgCol = var3;
        }
        this.forceSfxPlay = false;
        this.speechVolume = 1.0;
        var8 = 150;
        this.uMaxWid = var8;
        var8 = 8;
        this.padding = var8;
        super(e._level);
        this.level = e._level;
        var8 = this.level.uiProcesses.push(this);
        this.sfxDeck = sfxDeck;
        this.onSfxPlay = onSfxPlay;
        var8 = Saying.ALL.push(this);
        var8 = cast(bgCol, Int);
        var8 = Color.capInt(var8, 1.0, 0.32);
        this.bgColor = var8;
        this.e = e;
        this.shake = 0.0;
        var root2: h2d.Layers = e._level.root;
        var8 = Const.ROOT_DP_CTX_UI;
        super.createRootInLayers(root2, var8);
        this.tf = new Text(null, null, null);
        var8 = 150;
        this.uMaxWid = var8;
        this.tf.customScale = Main.ME.options.dialogueTextScale;
        var root3: h2d.Layers = this.root;
        var tf3: Text = this.tf;
        var8 = 1;
        root3.addChildAt(tf3, var8);
        var var30: ((Float, Float, ?Null<Int>, ?Null<Int>, Int) -> UIBox) = (Std.is(e, en.Hero) ? UIBox.drawBoxThink : (Std.is(e, en.inter.npc.CollectorPanelNpc) ? UIBox.drawBoxCollector : UIBox.drawBoxDialog));
        var8 = this.padding;
        var var33: hl.Ref<Int> = new hl.Ref(var8);
        var padding2: Int = this.padding;
        var var35: hl.Ref<Int> = new hl.Ref(padding2);
        this.box = var30(0.0, 0.0, var8, padding2, this.bgColor);
        this.root.addChildAt(this.box, 0);
        if (Std.is(e, en.Hero)) {
            var get2: Int = cast(Text.COLORS.get("HT"), Int);
            this.tf.set_textColor(get2);
        } else {
            if (Std.is(e, en.inter.npc.Collector)) {
                get3 = cast(Text.COLORS.get("CO"), Int);
                this.tf.set_textColor(get3);
            }
        }
        this.text = str;
        var tf4: Text = this.tf;
        var uMaxWid2: Float = this.uMaxWid;
        tf4.maxWidthWanted = Std.int(this.get_pixelScale() * uMaxWid2);
        tf4.onResize();
        this.tf.set_text(this.text);
        var tf5: Text = this.tf;
        this.tWid = Std.int(tf5.get_textWidth() * tf5.scaleX);
        var tf2: Text = this.tf;
        this.tHei = Std.int(tf2.get_textHeight() * tf2.scaleY);
        this.tf.set_text("");
        this.tags = ([] : Array<{ var from: Int; @:optional var id: String; @:optional var to: Null<Int>; }>);
        var stringBuf: StringBuf = new StringBuf();
        var stringBuf2: StringBuf = new StringBuf();
        var var116: String = this.text;
        while (var116.length > 0) {
            var match2: Bool = Text.REG_TAG.match(var116);
            if (!match2) {
                break;
            }
            var124 = Text.REG_TAG.matched(2) == "img";
            stringBuf.add(Text.REG_TAG.matchedLeft());
            stringBuf2.add(Text.REG_TAG.matchedLeft());
            if (!var124) {
                this.tags.push(cast { from: (@:privateAccess stringBuf.pos) >> 1, to: ((@:privateAccess stringBuf.pos) >> 1) + Text.REG_TAG.matched(1).length, id: Text.REG_TAG.matched(2) });
                stringBuf.add(Text.REG_TAG.matched(1));
                stringBuf2.add(Text.REG_TAG.matched(1));
            } else {
                this.tags.push(cast { from: (@:privateAccess stringBuf.pos) >> 1, to: null, id: Text.REG_TAG.matched(0) });
                stringBuf2.add(Text.REG_TAG.matched(0));
            }
            var116 = Text.REG_TAG.matchedRight();
        }
        if (var116.length > 0) {
            stringBuf.add(var116);
        }
        this.tags.reverse();
        this.cleanedText = this.tf.splitText(stringBuf.toString());
        this.charId = 0.0;
        var var55: Array<Int> = ([] : Array<Int>);
        var cleanedTextLength: Int = this.cleanedText.length;
        for (var57 in 0...cleanedTextLength) {
            var55.push(cast(this.cleanedText.charCodeAt(var57), Int));
        }
        this.chars = var55;
        this.onResize();
        if (offsetX == null) {
            var204 = (2 + Std.random(7)) * (Std.random(2) * 2 - 1);
        } else {
            var204 = cast(offsetX, Int);
        }
        this.ox = var204;
        if (offsetY == null) {
            var207 = -Std.random(9);
        } else {
            var207 = cast(offsetY, Int);
        }
        this.oy = var207;
        this.onResize();
        this.tf.set_text("");
        if (e._level.isBlur) {
            super.blur();
        }
    }

    public function hideBg(): Void {
        this.box.set_visible(false);
    }

    public override function onDispose(): Void {
        super.onDispose();
        Saying.ALL.remove(this);
        this.e = null;
        this.level.uiProcesses.remove(this);
    }

    public override function onResize(): Void {
        super.onResize();
        var tf2: Text = this.tf;
        var uMaxWid2: Float = this.uMaxWid;
        tf2.maxWidthWanted = Std.int(this.get_pixelScale() * uMaxWid2);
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
        var var55: Float = Std.int(box3.wid + Std.int(box3.padH * box3.get_pixelScale()) * 2 - this.tWid) * 0.5;
        var box2: UIBox = this.box;
        var var68: Float = Std.int(box2.hei + Std.int(box2.padV * box2.get_pixelScale()) * 2 - this.tHei) * 0.5;
        tf4.posChanged = true;
        tf4.x = var55;
        tf4.posChanged = true;
        tf4.y = var68;
    }

    public override function postUpdate(): Void {
        var var40: Float;
        var var93: Int;
        super.postUpdate();
        var s: Float = this.e._level.scroller.scaleX;
        var root2: h2d.Layers = this.root;
        var var27: Float = this.e.get_globalUiX() - this.tWid * 0.5;
        if (this.box.visible) {
            var box2: UIBox = this.box;
            var40 = (box2.wid + Std.int(box2.padH * box2.get_pixelScale()) * 2) * 0.3 * -this.e.dir;
        } else {
            var40 = 0.0;
        }
        var ox2: Float = this.ox;
        var var50: Int = Std.int(var27 + var40 + Std.int(this.get_pixelScale() * ox2));
        root2.posChanged = true;
        root2.x = var50;
        var root3: h2d.Layers = this.root;
        var var59: Float = this.e.get_globalUiY() - this.e.hei * s;
        var box3: UIBox = this.box;
        var var79: Float = var59 - (box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2) - Std.int(this.get_pixelScale() * 20.0);
        var oy2: Float = this.oy;
        var var85: Int = Std.int(var79 - Std.int(this.get_pixelScale() * oy2));
        root3.posChanged = true;
        root3.y = var85;
        while (true) {
            var rootY: Float = this.root.y;
            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                var93 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
            } else {
                var93 = hxd.Window.getInstance().get_height();
            }
            if (!(rootY < var93 * 0.11) || !(this.root.y < this.e.get_globalUiY())) {
                break;
            }
            var root4: h2d.Layers = this.root;
            root4.posChanged = true;
            root4.y += 5.0;
        }
        if (this.shake > 0.0) {
            this.shake -= this.tmod * 0.05;
            var root5: h2d.Layers = this.root;
            var x2: Float = root5.x;
            var var120: Int = ((Std.int(this.ftime) : Int) % 2 == 0 ? -1 : 1);
            root5.posChanged = true;
            root5.x = x2 + var120 * this.shake * 3.0;
            var root6: h2d.Layers = this.root;
            var y2: Float = root6.y;
            var var135: Int = ((Std.int(this.ftime) : Int) % 3 == 0 ? -1 : 1);
            root6.posChanged = true;
            root6.y = y2 + var135 * this.shake * 5.0;
        }
    }

    public function skip(): Float {
        var old: Float = this.charId;
        this.charId = this.chars.length;
        this.tf.set_text(this.text);
        return this.chars.length - old;
    }

    public function offset(x: Float, y: Float): Void {
        this.ox += Std.int(x);
        this.oy += Std.int(y);
    }

    public override function update(): Void {
        var var56: Bool;
        var var72: Int;
        var last: Int;
        var var97: Float;
        var t: String;
        var substring2: String;
        var var111: String;
        var substring3: String;
        var substring4: String;
        var var121: String;
        var substring5: String;
        var var125: String;
        var var127: String;
        var var129: String;
        var var131: String;
        var substring6: String;
        var c: Null<Int>;
        var cd2: Cooldown;
        var var156: Float;
        var var41: CdInst;
        var var177: CdInst;
        var cd3: Cooldown;
        var var230: Float;
        var var233: CdInst;
        var var254: CdInst;
        var cd4: Cooldown;
        var var282: Float;
        var var285: CdInst;
        var var306: CdInst;
        var cd5: Cooldown;
        var var336: Float;
        var var339: CdInst;
        var var360: CdInst;
        super.update();
        if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
            var e2: Entity = this.e;
            var56 = !(e2.life > 0 && !e2.destroyed);
        } else {
            var56 = true;
        }
        if (var56) {
            this.destroyed = true;
            return;
        }
        if (!this.cd.fastCheck.exists(859832320) && !this.destroyed && !(this.charId >= this.chars.length - 1)) {
            var speed: Float = 1.0;
            var i: Int = Std.int(this.charId);
            var len: Int = 0;
            var punct: Null<Int> = null;
            while (i < this.chars.length) {
                punct = this.chars[i];
                var72 = this.chars[i];
                if (var72 != 33 && var72 != 65281) {
                    if (var72 != 46) {
                        if (var72 == 63 || var72 == 65311) {
                            speed = 1.2;
                            break;
                        }
                    } else {
                        if (this.chars[i + 1] == 46) {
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
            var accu: Float = this.tmod * speed;
            while (accu > 0.0) {
                last = Std.int(this.charId);
                var97 = this.charId + (accu > 1.0 ? 1.0 : accu);
                this.charId = var97;
                if (Std.int(var97) != last) {
                    t = this.cleanedText.substr(0, Std.int(this.charId) + 1);
                    for (tag in this.tags) {
                        if (this.charId >= tag.from) {
                            if (tag.to == null) {
                                substring2 = t.substring(0, tag.from);
                                var111 = substring2 + tag.id;
                                substring3 = t.substring(tag.from, null);
                                t = var111 + substring3;
                            } else {
                                substring4 = t.substring(0, tag.from);
                                var121 = substring4 + "{";
                                substring5 = t.substring(tag.from, tag.to);
                                var125 = var121 + substring5;
                                var127 = var125 + "@";
                                var129 = var127 + tag.id;
                                var131 = var129 + "}";
                                substring6 = t.substring(cast(tag.to, Int), null);
                                t = var131 + substring6;
                            }
                        }
                    }
                    this.tf.set_text(t);
                    c = this.chars[Std.int(this.charId)];
                    if (c == 33 || c == 65281) {
                        this.shake = 0.5;
                        cd2 = this.cd;
                        var156 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                        var41 = cd2._getCdObject(859832320);
                        if (var41 == null || !(var156 < var41.frames) || !false) {
                            if (var156 <= 0.0) {
                                if (var41 != null) {
                                    cd2.cdList.remove(var41);
                                    var41.frames = 0.0;
                                    var41.cb = null;
                                    cd2.fastCheck.remove(var41.k);
                                }
                            } else {
                                cd2.fastCheck.set(859832320, true);
                                if (var41 != null) {
                                    var41.frames = var156;
                                } else {
                                    cd2.cdList.push(new CdInst(859832320, var156));
                                }
                            }
                            var zzCb0: (Void -> Dynamic) = null;
                            if (zzCb0 != null) {
                                if (var156 <= 0.0) {
                                    (zzCb0 : () -> Dynamic)();
                                } else {
                                    var177 = cd2._getCdObject(859832320);
                                    if (var177 == null) {
                                        throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                    }
                                    var177.cb = null;
                                }
                            }
                        }
                    }
                    if (c == 46 || c == 65294) {
                        cd3 = this.cd;
                        var230 = Math.ffloor((this.chars[Std.int(this.charId) + 1] == 46 || this.chars[Std.int(this.charId) + 1] == 65294 ? 0.2 : 0.3) * this.cd.baseFps * 1000.0) / 1000.0;
                        var233 = cd3._getCdObject(859832320);
                        if (var233 == null || !(var230 < var233.frames) || !false) {
                            if (var230 <= 0.0) {
                                if (var233 != null) {
                                    cd3.cdList.remove(var233);
                                    var233.frames = 0.0;
                                    var233.cb = null;
                                    cd3.fastCheck.remove(var233.k);
                                }
                            } else {
                                cd3.fastCheck.set(859832320, true);
                                if (var233 != null) {
                                    var233.frames = var230;
                                } else {
                                    cd3.cdList.push(new CdInst(859832320, var230));
                                }
                            }
                            var zzCb1: (Void -> Dynamic) = null;
                            if (zzCb1 != null) {
                                if (var230 <= 0.0) {
                                    (zzCb1 : () -> Dynamic)();
                                } else {
                                    var254 = cd3._getCdObject(859832320);
                                    if (var254 == null) {
                                        throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                    }
                                    var254.cb = null;
                                }
                            }
                        }
                    }
                    if (c == 8230) {
                        cd4 = this.cd;
                        var282 = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
                        var285 = cd4._getCdObject(859832320);
                        if (var285 == null || !(var282 < var285.frames) || !false) {
                            if (var282 <= 0.0) {
                                if (var285 != null) {
                                    cd4.cdList.remove(var285);
                                    var285.frames = 0.0;
                                    var285.cb = null;
                                    cd4.fastCheck.remove(var285.k);
                                }
                            } else {
                                cd4.fastCheck.set(859832320, true);
                                if (var285 != null) {
                                    var285.frames = var282;
                                } else {
                                    cd4.cdList.push(new CdInst(859832320, var282));
                                }
                            }
                            var zzCb2: (Void -> Dynamic) = null;
                            if (zzCb2 != null) {
                                if (var282 <= 0.0) {
                                    (zzCb2 : () -> Dynamic)();
                                } else {
                                    var306 = cd4._getCdObject(859832320);
                                    if (var306 == null) {
                                        throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                    }
                                    var306.cb = null;
                                }
                            }
                        }
                    }
                    if (c == 44 || c == 65292) {
                        cd5 = this.cd;
                        var336 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                        var339 = cd5._getCdObject(859832320);
                        if (var339 == null || !(var336 < var339.frames) || !false) {
                            if (var336 <= 0.0) {
                                if (var339 != null) {
                                    cd5.cdList.remove(var339);
                                    var339.frames = 0.0;
                                    var339.cb = null;
                                    cd5.fastCheck.remove(var339.k);
                                }
                            } else {
                                cd5.fastCheck.set(859832320, true);
                                if (var339 != null) {
                                    var339.frames = var336;
                                } else {
                                    cd5.cdList.push(new CdInst(859832320, var336));
                                }
                            }
                            var zzCb3: (Void -> Dynamic) = null;
                            if (zzCb3 != null) {
                                if (var336 <= 0.0) {
                                    (zzCb3 : () -> Dynamic)();
                                } else {
                                    var360 = cd5._getCdObject(859832320);
                                    if (var360 == null) {
                                        throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                    }
                                    var360.cb = null;
                                }
                            }
                        }
                    }
                    if ((this.chars[Std.int(this.charId)] : Null<Int>) != null && (this.chars[Std.int(this.charId) + 1] : Null<Int>) != null && cast(this.chars[Std.int(this.charId)], Int) >= 65 && cast(this.chars[Std.int(this.charId)], Int) <= 90 && cast(this.chars[Std.int(this.charId) + 1], Int) >= 65 && cast(this.chars[Std.int(this.charId) + 1], Int) <= 90) {
                        this.shake = (punct != 63 && punct != 33 ? 0.4 : 1.0);
                    }
                    if (this.cd.fastCheck.exists(859832320)) {
                        accu = 0.0;
                    } else {
                        if (this.sfxDeck != null && (this.box.visible || this.forceSfxPlay)) {
                            this.playSpeechSfx();
                        }
                    }
                }
                accu -= 1.0;
            }
        }
    }

    public function playSpeechSfx(): Void {
        var var10: Bool;
        var var31: Float;
        var var14: CdInst;
        var var50: CdInst;
        if (this.sfxDeck != null) {
            var cd2: Cooldown = this.cd;
            var var28: Float = 0.075 * this.cd.baseFps;
            if (cd2.fastCheck.exists(817889280)) {
                var10 = true;
            } else {
                var31 = Math.ffloor(var28 * 1000.0) / 1000.0;
                var14 = cd2._getCdObject(817889280);
                if (var14 == null || !(var31 < var14.frames) || !false) {
                    if (var31 <= 0.0) {
                        if (var14 != null) {
                            cd2.cdList.remove(var14);
                            var14.frames = 0.0;
                            var14.cb = null;
                            cd2.fastCheck.remove(var14.k);
                        }
                    } else {
                        cd2.fastCheck.set(817889280, true);
                        if (var14 != null) {
                            var14.frames = var31;
                        } else {
                            cd2.cdList.push(new CdInst(817889280, var31));
                        }
                    }
                    var zzCb4: (Void -> Dynamic) = null;
                    if (zzCb4 != null) {
                        if (var31 <= 0.0) {
                            (zzCb4 : () -> Dynamic)();
                        } else {
                            var50 = cd2._getCdObject(817889280);
                            if (var50 == null) {
                                throw 'cannot bind onComplete(${817889280}): cooldown ${817889280} isn\'t running';
                            }
                            var50.cb = null;
                        }
                    }
                }
                var10 = false;
            }
        } else {
            var10 = true;
        }
        if (var10) {
            return;
        }
        if (this.onSfxPlay != null) {
            this.onSfxPlay();
        }
        Audio.ME.playSpeechEvent(this.sfxDeck.pop(), this.speechVolume, null);
    }
}
