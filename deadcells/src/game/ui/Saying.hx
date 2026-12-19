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
                var get3: Int;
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
            var var124: Bool;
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
        var var204: Int;
        if (offsetX == null) {
            var204 = (2 + Std.random(7)) * (Std.random(2) * 2 - 1);
        } else {
            var204 = cast(offsetX, Int);
        }
        this.ox = var204;
        var var207: Int;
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
        super.postUpdate();
        var s: Float = this.e._level.scroller.scaleX;
        var root2: h2d.Layers = this.root;
        var var27: Float = this.e.get_globalUiX() - this.tWid * 0.5;
        var var40: Float;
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
            var var93: Int;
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
        super.update();
        var var56: Bool;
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
                var var72: Int;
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
                var last: Int;
                last = Std.int(this.charId);
                var var97: Float;
                var97 = this.charId + (accu > 1.0 ? 1.0 : accu);
                this.charId = var97;
                if (Std.int(var97) != last) {
                    var t: String;
                    t = this.cleanedText.substr(0, Std.int(this.charId) + 1);
                    for (tag in this.tags) {
                        if (this.charId >= tag.from) {
                            if (tag.to == null) {
                                var substring2: String;
                                substring2 = t.substring(0, tag.from);
                                var var111: String;
                                var111 = substring2 + tag.id;
                                var substring3: String;
                                substring3 = t.substring(tag.from, null);
                                t = var111 + substring3;
                            } else {
                                var substring4: String;
                                substring4 = t.substring(0, tag.from);
                                var var121: String;
                                var121 = substring4 + "{";
                                var substring5: String;
                                substring5 = t.substring(tag.from, tag.to);
                                var var125: String;
                                var125 = var121 + substring5;
                                var var127: String;
                                var127 = var125 + "@";
                                var var129: String;
                                var129 = var127 + tag.id;
                                var var131: String;
                                var131 = var129 + "}";
                                var substring6: String;
                                substring6 = t.substring(cast(tag.to, Int), null);
                                t = var131 + substring6;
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
                        cd2._setCd(859832320, 0.5 * this.cd.baseFps, null);
                    }
                    if (c == 46 || c == 65294) {
                        var cd3: Cooldown;
                        cd3 = this.cd;
                        cd3._setCd(859832320, (this.chars[Std.int(this.charId) + 1] == 46 || this.chars[Std.int(this.charId) + 1] == 65294 ? 0.2 : 0.3) * this.cd.baseFps, null);
                    }
                    if (c == 8230) {
                        var cd4: Cooldown;
                        cd4 = this.cd;
                        cd4._setCd(859832320, 0.4 * this.cd.baseFps, null);
                    }
                    if (c == 44 || c == 65292) {
                        var cd5: Cooldown;
                        cd5 = this.cd;
                        cd5._setCd(859832320, 0.2 * this.cd.baseFps, null);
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
        if (this.sfxDeck != null) {
            var cd2: Cooldown = this.cd;
            var var28: Float = 0.075 * this.cd.baseFps;
            if (cd2.fastCheck.exists(817889280)) {
                var10 = true;
            } else {
                cd2._setCd(817889280, var28, null);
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
