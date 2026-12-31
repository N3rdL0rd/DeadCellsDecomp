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
    public var sfxDeck: RandDeck<hxd.res.Sound>;
    public var onSfxPlay: (Void -> Void);
    public var speechVolume: Float;
    public var forceSfxPlay: Bool;

    public function new(e: Entity, str: String, bgCol: Null<Int>, sfxDeck: RandDeck<hxd.res.Sound>, onSfxPlay: (Void -> Void), offsetX: Null<Int>, offsetY: Null<Int>) {
        if (bgCol == null) {
            bgCol = 2237002;
        }
        this.forceSfxPlay = false;
        this.speechVolume = 1.0;
        this.uMaxWid = 150;
        this.padding = 8;
        super(e._level);
        this.level = e._level;
        this.level.uiProcesses.push(this);
        this.sfxDeck = sfxDeck;
        this.onSfxPlay = onSfxPlay;
        Saying.ALL.push(this);
        this.bgColor = Color.capInt(cast(bgCol, Int), 1.0, 0.32);
        this.e = e;
        this.shake = 0.0;
        super.createRootInLayers(e._level.root, Const.ROOT_DP_CTX_UI);
        this.tf = new Text(null, null, null);
        this.uMaxWid = 150;
        this.tf.customScale = Main.ME.options.dialogueTextScale;
        this.root.addChildAt(this.tf, 1);
        this.box = ((Std.is(e, en.Hero) ? UIBox.drawBoxThink : (Std.is(e, en.inter.npc.CollectorPanelNpc) ? UIBox.drawBoxCollector : UIBox.drawBoxDialog)))(0.0, 0.0, this.padding, this.padding, this.bgColor);
        this.root.addChildAt(this.box, 0);
        if (Std.is(e, en.Hero)) {
            var input1566 = (cast(Text.COLORS.get("HT"), Int));
            this.tf.set_textColor(input1566);
        } else {
            if (Std.is(e, en.inter.npc.Collector)) {
                var input1746 = (cast(Text.COLORS.get("CO"), Int));
                this.tf.set_textColor(input1746);
            }
        }
        this.text = str;
        var tf4: Text = this.tf;
        tf4.maxWidthWanted = Std.int(this.uMaxWid * this.get_pixelScale());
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
        var text: String = this.text;
        while (text.length > 0) {
            if (!Text.REG_TAG.match(text)) {
                break;
            }
            var isImg: Bool = Text.REG_TAG.matched(2) == "img";
            stringBuf.add(Text.REG_TAG.matchedLeft());
            stringBuf2.add(Text.REG_TAG.matchedLeft());
            if (!isImg) {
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
        this.ox = ((offsetX == null ? (2 + Std.random(7)) * (Std.random(2) * 2 - 1) : cast(offsetX, Int)));
        this.oy = ((offsetY == null ? -Std.random(9) : cast(offsetY, Int)));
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
        var s: Float = this.e._level.scroller.scaleX;
        var root2: h2d.Layers = this.root;
        var value: Float = this.e.get_globalUiX() - this.tWid * 0.5;
        var value2: Float;
        if (this.box.visible) {
            var box2: UIBox = this.box;
            value2 = (box2.wid + Std.int(box2.padH * box2.get_pixelScale()) * 2) * 0.3 * -this.e.dir;
        } else {
            value2 = 0.0;
        }
        var ox2: Float = this.ox;
        var x: Int = Std.int(value + value2 + Std.int(this.get_pixelScale() * ox2));
        root2.x = x;
        var root3: h2d.Layers = this.root;
        var value3: Float = this.e.get_globalUiY() - this.e.hei * s;
        var box3: UIBox = this.box;
        var value4: Float = value3 - (box3.hei + Std.int(box3.padV * box3.get_pixelScale()) * 2) - Std.int(this.get_pixelScale() * 20.0);
        var oy2: Float = this.oy;
        var y: Int = Std.int(value4 - Std.int(this.get_pixelScale() * oy2));
        root3.y = y;
        while (true) {
            var rootY: Float = this.root.y;
            var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
            if (!(rootY < customStageHeight * 0.11) || !(this.root.y < this.e.get_globalUiY())) {
                break;
            }
            var root4: h2d.Layers = this.root;
            root4.y += 5.0;
        }
        if (this.shake > 0.0) {
            this.shake -= this.tmod * 0.05;
            var root5: h2d.Layers = this.root;
            var x2: Float = root5.x;
            var n: Int = ((Std.int(this.ftime) : Int) % 2 == 0 ? -1 : 1);
            root5.x = x2 + n * this.shake * 3.0;
            var root6: h2d.Layers = this.root;
            var y2: Float = root6.y;
            var n2: Int = ((Std.int(this.ftime) : Int) % 3 == 0 ? -1 : 1);
            root6.y = y2 + n2 * this.shake * 5.0;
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
        var flag: Bool;
        if (pr.Game.ME != null && !pr.Game.ME.destroyed) {
            var e2: Entity = this.e;
            flag = !(e2.life > 0 && !e2.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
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
                switch (this.chars[i]) {
                    case 33, 65281:
                        speed = 3.0;
                        break;
                    case 46:
                        if (this.chars[i + 1] == 46) {
                            speed = 0.6;
                            break;
                        }
                    case 63, 65311:
                        speed = 1.2;
                        break;
                    default:
                }
                len++;
                i++;
            }
            if (len >= 20) {
                speed += 1.0;
            }
            var accu: Float = this.tmod * speed;
            while (accu > 0.0) {
                var last: Int;
                last = Std.int(this.charId);
                this.charId += (accu > 1.0 ? 1.0 : accu);
                if (Std.int(this.charId) != last) {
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
                                substring3 = t.substring(tag.from);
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
                        cd2._setF(859832320, 0.5 * this.cd.baseFps, true, null);
                    }
                    if (c == 46 || c == 65294) {
                        var cd3: Cooldown;
                        cd3 = this.cd;
                        var cdFps: Cooldown = this.cd;
                        cd3._setF(859832320, ((this.chars[Std.int(this.charId) + 1] : Null<Int>) == 46 || (this.chars[Std.int(this.charId) + 1] : Null<Int>) == 65294 ? 0.2 : 0.3) * cdFps.baseFps, true, null);
                    }
                    if (c == 8230) {
                        var cd4: Cooldown;
                        cd4 = this.cd;
                        cd4._setF(859832320, 0.4 * this.cd.baseFps, true, null);
                    }
                    if (c == 44 || c == 65292) {
                        var cd5: Cooldown;
                        cd5 = this.cd;
                        cd5._setF(859832320, 0.2 * this.cd.baseFps, true, null);
                    }
                    if ((this.chars[Std.int(this.charId)] : Null<Int>) != null && (this.chars[Std.int(this.charId) + 1] : Null<Int>) != null && cast((this.chars[Std.int(this.charId)] : Null<Int>), Int) >= 65 && cast((this.chars[Std.int(this.charId)] : Null<Int>), Int) <= 90 && cast((this.chars[Std.int(this.charId) + 1] : Null<Int>), Int) >= 65 && cast((this.chars[Std.int(this.charId) + 1] : Null<Int>), Int) <= 90) {
                        this.shake = (punct == 63 || punct == 33 ? 1.0 : 0.4);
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
        var flag: Bool;
        if (this.sfxDeck != null) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.075 * this.cd.baseFps;
            if (cd2.fastCheck.exists(817889280)) {
                flag = true;
            } else {
                cd2._setF(817889280, value, true, null);
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        if (this.onSfxPlay != null) {
            this.onSfxPlay();
        }
        Audio.ME.playSpeechEvent(this.sfxDeck.pop(), this.speechVolume, null);
    }
}
