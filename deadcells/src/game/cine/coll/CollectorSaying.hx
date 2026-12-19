// This file has been completely decompiled.
package cine.coll;

import libs.Process;
import libs.RandDeck;
import libs.misc.Color;
import ui.Process as Pkg_ui_Process;
import ui.Text;
import ui.UIBox;
import libs.Cooldown;
import libs.Cooldown.CdInst;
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
    public var sfxDeck: RandDeck;
    public var onSfxPlay: (Void -> Void);

    public function new(p: Process, str: String, sfxDeck: RandDeck, onSfxPlay: (Void -> Void)) {
        this.uMaxWid = 150;
        this.padding = 8;
        super(p);
        this.sfxDeck = sfxDeck;
        this.onSfxPlay = onSfxPlay;
        this.bgColor = Color.capInt(2237002, 1.0, 0.32);
        this.shake = 0.0;
        super.createRootInLayers(p.root, Const.ROOT_DP_CTX_UI);
        this.tf = new Text(null, null, null, 1.0, null, null);
        this.uMaxWid = 150;
        this.root.addChildAt(this.tf, 1);
        this.box = UIBox.drawBoxCollector(0.0, 0.0, this.padding, this.padding, this.bgColor);
        this.root.addChildAt(this.box, 0);
        var get2: Int = cast(Text.COLORS.get("CO"), Int);
        this.tf.set_textColor(get2);
        this.text = str;
        var tf3: Text = this.tf;
        var uMaxWid2: Float = this.uMaxWid;
        tf3.maxWidthWanted = Std.int(this.get_pixelScale() * uMaxWid2);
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
        var var82: String = this.text;
        while (var82.length > 0) {
            var match2: Bool = Text.REG_TAG.match(var82);
            if (!match2) {
                break;
            }
            var var89: Bool;
            var89 = Text.REG_TAG.matched(2) == "img";
            stringBuf.add(Text.REG_TAG.matchedLeft());
            stringBuf2.add(Text.REG_TAG.matchedLeft());
            if (!var89) {
                this.tags.push(cast { from: (@:privateAccess stringBuf.pos) >> 1, to: ((@:privateAccess stringBuf.pos) >> 1) + Text.REG_TAG.matched(1).length, id: Text.REG_TAG.matched(2) });
                stringBuf.add(Text.REG_TAG.matched(1));
                stringBuf2.add(Text.REG_TAG.matched(1));
            } else {
                this.tags.push(cast { from: (@:privateAccess stringBuf.pos) >> 1, to: null, id: Text.REG_TAG.matched(0) });
                stringBuf2.add(Text.REG_TAG.matched(0));
            }
            var82 = Text.REG_TAG.matchedRight();
        }
        if (var82.length > 0) {
            stringBuf.add(var82);
        }
        this.tags.reverse();
        this.cleanedText = this.tf.splitText(stringBuf.toString());
        this.charId = 0.0;
        var var43: Array<Int> = ([] : Array<Int>);
        var cleanedTextLength: Int = this.cleanedText.length;
        for (var45 in 0...cleanedTextLength) {
            var43.push(cast(this.cleanedText.charCodeAt(var45), Int));
        }
        this.chars = var43;
        this.onResize();
        this.ox = (2 + Std.random(7)) * (Std.random(2) * 2 - 1);
        this.oy = -Std.random(9);
        this.onResize();
        this.tf.set_text("");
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
        if (this.shake > 0.0) {
            this.shake -= this.tmod * 0.05;
            var root2: h2d.Layers = this.root;
            var x2: Float = root2.x;
            var var19: Int = ((Std.int(this.ftime) : Int) % 2 == 0 ? -1 : 1);
            root2.posChanged = true;
            root2.x = x2 + var19 * this.shake * 3.0;
            var root3: h2d.Layers = this.root;
            var y2: Float = root3.y;
            var var31: Int = ((Std.int(this.ftime) : Int) % 3 == 0 ? -1 : 1);
            root3.posChanged = true;
            root3.y = y2 + var31 * this.shake * 5.0;
        }
    }

    public override function update(): Void {
        super.update();
        if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
            if (!this.cd.fastCheck.exists(859832320) && !this.destroyed && !(this.charId >= this.chars.length - 1)) {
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
                    var var66: Int;
                    var66 = this.chars[i];
                    if (var66 != 33 && var66 != 65281) {
                        if (var66 != 46) {
                            if (var66 == 63 || var66 == 65311) {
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
                var accu: Float;
                accu = this.tmod * speed;
                while (accu > 0.0) {
                    var last: Int;
                    last = Std.int(this.charId);
                    var var91: Float;
                    var91 = this.charId + (accu > 1.0 ? 1.0 : accu);
                    this.charId = var91;
                    if (Std.int(var91) != last) {
                        var t: String;
                        t = this.cleanedText.substr(0, Std.int(this.charId) + 1);
                        for (tag in this.tags) {
                            if (this.charId >= tag.from) {
                                if (tag.to == null) {
                                    var substring2: String;
                                    substring2 = t.substring(0, tag.from);
                                    var var105: String;
                                    var105 = substring2 + tag.id;
                                    var substring3: String;
                                    substring3 = t.substring(tag.from, null);
                                    t = var105 + substring3;
                                } else {
                                    var substring4: String;
                                    substring4 = t.substring(0, tag.from);
                                    var var115: String;
                                    var115 = substring4 + "{";
                                    var substring5: String;
                                    substring5 = t.substring(tag.from, tag.to);
                                    var var119: String;
                                    var119 = var115 + substring5;
                                    var var121: String;
                                    var121 = var119 + "@";
                                    var var123: String;
                                    var123 = var121 + tag.id;
                                    var var125: String;
                                    var125 = var123 + "}";
                                    var substring6: String;
                                    substring6 = t.substring(cast(tag.to, Int), null);
                                    t = var125 + substring6;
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
                            var var150: Float;
                            cd2._setCd(859832320, 0.5 * this.cd.baseFps, false, null);
                        }
                        if (c == 46 || c == 65294) {
                            var cd3: Cooldown;
                            cd3 = this.cd;
                            var var224: Float;
                            cd3._setCd(859832320, (this.chars[Std.int(this.charId) + 1] == 46 || this.chars[Std.int(this.charId) + 1] == 65294 ? 0.2 : 0.3) * this.cd.baseFps, false, null);
                        }
                        if (c == 8230) {
                            var cd4: Cooldown;
                            cd4 = this.cd;
                            var var276: Float;
                            cd4._setCd(859832320, 0.4 * this.cd.baseFps, false, null);
                        }
                        if (c == 44 || c == 65292) {
                            var cd5: Cooldown;
                            cd5 = this.cd;
                            var var330: Float;
                            cd5._setCd(859832320, 0.2 * this.cd.baseFps, false, null);
                        }
                        if ((this.chars[Std.int(this.charId)] : Null<Int>) != null && (this.chars[Std.int(this.charId) + 1] : Null<Int>) != null && cast(this.chars[Std.int(this.charId)], Int) >= 65 && cast(this.chars[Std.int(this.charId)], Int) <= 90 && cast(this.chars[Std.int(this.charId) + 1], Int) >= 65 && cast(this.chars[Std.int(this.charId) + 1], Int) <= 90) {
                            this.shake = (punct != 63 && punct != 33 ? 0.4 : 1.0);
                        }
                        if (this.cd.fastCheck.exists(859832320)) {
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
        } else {
            this.destroyed = true;
            return;
        }
    }

    public function playSpeechSfx(): Void {
        var cd2: Cooldown = this.cd;
        var var28: Float = 0.075 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(817889280)) {
            var9 = true;
        } else {
            cd2._setCd(817889280, var28, false, null);
            var9 = false;
        }
        if (var9) {
            return;
        }
        if (this.onSfxPlay != null) {
            this.onSfxPlay();
        }
        Audio.ME.playSpeechEvent(this.sfxDeck.pop(), null, null);
    }
}
