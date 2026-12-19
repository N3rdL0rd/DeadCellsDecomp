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
                            var150 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                            var var39: CdInst;
                            var39 = cd2._getCdObject(859832320);
                            if (var39 != null && var150 < var39.frames && false) {
                            } else {
                                if (var150 <= 0.0) {
                                    if (var39 != null) {
                                        cd2.cdList.remove(var39);
                                        var39.frames = 0.0;
                                        var39.cb = null;
                                        cd2.fastCheck.remove(var39.k);
                                    }
                                } else {
                                    cd2.fastCheck.set(859832320, true);
                                    if (var39 != null) {
                                        var39.frames = var150;
                                    } else {
                                        cd2.cdList.push(new CdInst(859832320, var150));
                                    }
                                }
                                if (null != null) {
                                    if (var150 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var171: CdInst;
                                        var171 = cd2._getCdObject(859832320);
                                        if (var171 == null) {
                                            throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                        }
                                        var171.cb = null;
                                    }
                                }
                            }
                        }
                        if (c == 46 || c == 65294) {
                            var cd3: Cooldown;
                            cd3 = this.cd;
                            var var224: Float;
                            var224 = Math.ffloor((this.chars[Std.int(this.charId) + 1] == 46 || this.chars[Std.int(this.charId) + 1] == 65294 ? 0.2 : 0.3) * this.cd.baseFps * 1000.0) / 1000.0;
                            var var227: CdInst;
                            var227 = cd3._getCdObject(859832320);
                            if (var227 != null && var224 < var227.frames && false) {
                            } else {
                                if (var224 <= 0.0) {
                                    if (var227 != null) {
                                        cd3.cdList.remove(var227);
                                        var227.frames = 0.0;
                                        var227.cb = null;
                                        cd3.fastCheck.remove(var227.k);
                                    }
                                } else {
                                    cd3.fastCheck.set(859832320, true);
                                    if (var227 != null) {
                                        var227.frames = var224;
                                    } else {
                                        cd3.cdList.push(new CdInst(859832320, var224));
                                    }
                                }
                                if (null != null) {
                                    if (var224 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var248: CdInst;
                                        var248 = cd3._getCdObject(859832320);
                                        if (var248 == null) {
                                            throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                        }
                                        var248.cb = null;
                                    }
                                }
                            }
                        }
                        if (c == 8230) {
                            var cd4: Cooldown;
                            cd4 = this.cd;
                            var var276: Float;
                            var276 = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
                            var var279: CdInst;
                            var279 = cd4._getCdObject(859832320);
                            if (var279 != null && var276 < var279.frames && false) {
                            } else {
                                if (var276 <= 0.0) {
                                    if (var279 != null) {
                                        cd4.cdList.remove(var279);
                                        var279.frames = 0.0;
                                        var279.cb = null;
                                        cd4.fastCheck.remove(var279.k);
                                    }
                                } else {
                                    cd4.fastCheck.set(859832320, true);
                                    if (var279 != null) {
                                        var279.frames = var276;
                                    } else {
                                        cd4.cdList.push(new CdInst(859832320, var276));
                                    }
                                }
                                if (null != null) {
                                    if (var276 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var300: CdInst;
                                        var300 = cd4._getCdObject(859832320);
                                        if (var300 == null) {
                                            throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                        }
                                        var300.cb = null;
                                    }
                                }
                            }
                        }
                        if (c == 44 || c == 65292) {
                            var cd5: Cooldown;
                            cd5 = this.cd;
                            var var330: Float;
                            var330 = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
                            var var333: CdInst;
                            var333 = cd5._getCdObject(859832320);
                            if (var333 != null && var330 < var333.frames && false) {
                            } else {
                                if (var330 <= 0.0) {
                                    if (var333 != null) {
                                        cd5.cdList.remove(var333);
                                        var333.frames = 0.0;
                                        var333.cb = null;
                                        cd5.fastCheck.remove(var333.k);
                                    }
                                } else {
                                    cd5.fastCheck.set(859832320, true);
                                    if (var333 != null) {
                                        var333.frames = var330;
                                    } else {
                                        cd5.cdList.push(new CdInst(859832320, var330));
                                    }
                                }
                                if (null != null) {
                                    if (var330 <= 0.0) {
                                        (null : () -> Dynamic)();
                                    } else {
                                        var var354: CdInst;
                                        var354 = cd5._getCdObject(859832320);
                                        if (var354 == null) {
                                            throw 'cannot bind onComplete(${859832320}): cooldown ${859832320} isn\'t running';
                                        }
                                        var354.cb = null;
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
            var var31: Float = Math.ffloor(var28 * 1000.0) / 1000.0;
            var var13: CdInst = cd2._getCdObject(817889280);
            if (var13 != null && var31 < var13.frames && false) {
            } else {
                if (var31 <= 0.0) {
                    if (var13 != null) {
                        cd2.cdList.remove(var13);
                        var13.frames = 0.0;
                        var13.cb = null;
                        cd2.fastCheck.remove(var13.k);
                    }
                } else {
                    cd2.fastCheck.set(817889280, true);
                    if (var13 != null) {
                        var13.frames = var31;
                    } else {
                        cd2.cdList.push(new CdInst(817889280, var31));
                    }
                }
                if (null != null) {
                    if (var31 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var var50: CdInst;
                        var50 = cd2._getCdObject(817889280);
                        if (var50 == null) {
                            throw 'cannot bind onComplete(${817889280}): cooldown ${817889280} isn\'t running';
                        }
                        var50.cb = null;
                    }
                }
            }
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
