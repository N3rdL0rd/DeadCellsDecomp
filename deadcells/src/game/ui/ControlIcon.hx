// This file has been completely decompiled.
package ui;
import Options;

import libs.heaps.slib.SpriteLib;
import libs.misc.Color;
import ui.Text;

class ControlIcon extends h2d.Object {
    public static var ALL: Array<ControlIcon> = cast ([] : Array<{ var act: Null<Int>; var onSync: () -> Void; var setAction: Null<Int> -> Void; }>);

    public var id: tool.MainKey;
    public var act: Null<Int>;
    public var xr: Float;
    public var yr: Float;
    public var width: Float;
    public var height: Float;

    public function new(xr: Float = 0.0, yr: Float = 0.0, p: h2d.Object) {
        super(p);
        this.xr = xr;
        this.yr = yr;
        this.id = null;
    }

    public static function action(act: Int, xr: Null<Float> = 0.0, yr: Null<Float> = 0.0, p: h2d.Object): ControlIcon {
        var i: ControlIcon = new ControlIcon(xr, yr, p);
        i.setAction(act);
        return i;
    }

    public static function syncAll(): Void {
        for (i in (cast ControlIcon.ALL : Array<{ var act: Null<Int>; var onSync: () -> Void; var setAction: Null<Int> -> Void; }>)) {
            if (i.act != null) {
                i.setAction(i.act);
                i.onSync();
            }
        }
    }

    public override function onAdd(): Void {
        super.onAdd();
        ControlIcon.ALL.push(this);
    }

    public override function onRemove(): Void {
        super.onRemove();
        ControlIcon.ALL.remove(this);
    }

    public function setAction(act: Int): Void {
        var padA2: Null<Int> = null;
        var mK_Gamepad: tool.MainKey;
        this.act = act;
        var controller: tool.Controller = Boot.ME.controller;
        if (controller.mainMode == tool.MainMode.MM_Gamepad) {
            var bindings: tool.Controller.BindingProfiles = (null == null ? controller.get_bindings() : (cast(null, Bool) ? controller.normalBindings : controller.customBindings));
            var padA: Int = bindings.padA[act];
            var padA3: Null<Int>;
            if (padA < 0) {
                padA3 = null;
            } else {
                padA2 = padA;
                padA3 = padA2;
            }
            var padA4: Int = cast(padA2, Int);
            if (padA4 >= 0 && padA4 < 28) {
                mK_Gamepad = tool.MainKey.MK_Gamepad(padA2);
            } else {
                var bindings2: tool.Controller.BindingProfiles = (null == null ? controller.get_bindings() : (cast(null, Bool) ? controller.normalBindings : controller.customBindings));
                var padB: Int = bindings2.padB[act];
                var padB2: Null<Int> = (padB < 0 ? null : padB);
                var padB3: Int = cast(padB2, Int);
                if (padB3 >= 0 && padB3 < 28) {
                    mK_Gamepad = tool.MainKey.MK_Gamepad(padB2);
                } else {
                    var bindings3: tool.Controller.BindingProfiles = (null == null ? controller.get_bindings() : (cast(null, Bool) ? controller.normalBindings : controller.customBindings));
                    var padC: Int = bindings3.padC[act];
                    var padC2: Null<Int> = (padC < 0 ? null : padC);
                    var padC3: Int = cast(padC2, Int);
                    mK_Gamepad = (padC3 >= 0 && padC3 < 28 ? tool.MainKey.MK_Gamepad(padC2) : tool.MainKey.MK_Gamepad(padA3));
                }
            }
        } else {
            var bindings4: tool.Controller.BindingProfiles = (null == null ? controller.get_bindings() : (cast(null, Bool) ? controller.normalBindings : controller.customBindings));
            var primary: Int = bindings4.primary[act];
            var primary2: Null<Int> = (primary < 0 ? null : primary);
            if (cast(primary2, Int) >= 0) {
                mK_Gamepad = tool.MainKey.MK_Keyboard(primary2);
            } else {
                var bindings5: tool.Controller.BindingProfiles = (null == null ? controller.get_bindings() : (cast(null, Bool) ? controller.normalBindings : controller.customBindings));
                var secondary: Int = bindings5.secondary[act];
                var secondary2: Null<Int> = (secondary < 0 ? null : secondary);
                if (cast(secondary2, Int) >= 0) {
                    mK_Gamepad = tool.MainKey.MK_Keyboard(secondary2);
                } else {
                    var bindings6: tool.Controller.BindingProfiles = (null == null ? controller.get_bindings() : (cast(null, Bool) ? controller.normalBindings : controller.customBindings));
                    var third: Int = bindings6.third[act];
                    var third2: Null<Int> = (third < 0 ? null : third);
                    mK_Gamepad = (cast(third2, Int) >= 0 ? tool.MainKey.MK_Keyboard(third2) : tool.MainKey.MK_Keyboard(primary2));
                }
            }
        }
        this.setKey(mK_Gamepad);
        if (this.parentContainer != null) {
            this.parentContainer.contentChanged(this);
        }
    }

    public function onResize(): Void {
        this.setKey(this.id);
    }

    public function setKey(id: tool.MainKey): Void {
        inline function setY(o: h2d.Object, v: Float): Void {
            o.y = v;
        }
        inline function fmax(a: Float, b: Float): Float {
            return a < b ? b : a;
        }
        inline function setX(o: h2d.Object, v: Float): Void {
            o.x = v;
        }
        var str: String;
        super.removeChildren();
        this.id = id;
        this.width = this.height = 0.0;
        this.scaleX = 1.0;
        this.scaleY = 1.0;
        if (id == null) {
            return;
        }
        var k: String = Assets.getControlId(id);
        if (k != null) {
            var t: h2d.Tile = Assets.ui.getTile(k);
            var yr: Float = this.yr;
            t.dx = -Std.int(this.xr * t.width);
            t.dy = -Std.int(yr * t.height);
            var bmp: h2d.Bitmap = new h2d.Bitmap(t, this);
            yr = this.get_pixelScale();
            bmp.scaleX = yr;
            bmp.scaleY = yr;
            this.width = t.width * bmp.scaleX;
            this.height = t.height * bmp.scaleY;
        } else {
            switch (id) {
                case MK_Gamepad(padKeyA):
                    if (padKeyA == null) {
                        return;
                    }
                    var w: Int = 12;
                    var col: Int = 6582165;
                    var icon: h2d.Graphics = new h2d.Graphics(this);
                    icon.beginFill(Color.brightnessInt(col, -0.4));
                    icon.drawCircle(w * 0.5, w * 0.5 + 2.0, w * 0.5);
                    icon.beginFill(col);
                    icon.drawCircle(w * 0.5, w * 0.5, w * 0.5);
                    icon.beginFill(16777215, 0.1);
                    icon.drawCircle(w * 0.3, w * 0.3, w * 0.25);
                    var tf: Text = new Text(this, null, null);
                    if (padKeyA == null) {
                        str = "?";
                    } else {
                        var padKeyA2: Int = cast(padKeyA, Int);
                        str = switch (padKeyA2) {
                            case 12: "UP";
                            case 13: "DOWN";
                            case 14: "LEFT";
                            case 15: "RIGHT";
                            default: "?";
                        }
                    }
                    tf.set_text(str);
                    setX(tf, w * 0.5 - tf.get_textWidth() * tf.scaleX * 0.5);
                    setY(tf, this.y + w * 0.5 - tf.get_textHeight() * tf.scaleY * 0.5);
                    this.width = fmax(w, tf.get_textWidth() * tf.scaleX);
                    this.height = w;
                    icon.x = this.width * -this.xr;
                    icon.y = this.height * -this.yr;
                    tf.x += icon.x;
                    tf.y += icon.y;
                case MK_Keyboard(code):
                    if (code == null) {
                        return;
                    }
                    var tf2: h2d.Text = new h2d.Text(Assets.buttonFont, null);
                    tf2.set_textColor(0);
                    var keyName: String = Options.keyName(cast(code, Int));
                    tf2.set_text(keyName);
                    tf2.scaleX = 1.0;
                    tf2.scaleY = 1.0;
                    var n: Int = Math.ceil(tf2.get_textWidth() * tf2.scaleX) + 4;
                    this.width = ((n > 16 ? n : 16) : Int);
                    this.height = 16.0;
                    setX(tf2, Std.int((this.width - tf2.get_textWidth() * tf2.scaleX) * 0.5));
                    var leftName: String = "keyboardLeft";
                    var rightName: String = "keyboardRight";
                    var middleName: String = "keyboardTile";
                    if (Main.ME.options.controlIconsType == 1) {
                        leftName = "new_" + leftName;
                        rightName = "new_" + rightName;
                        middleName = "new_" + middleName;
                    } else {
                        if (Main.ME.options.controlIconsType == 2) {
                            leftName = "big_" + leftName;
                            rightName = "big_" + rightName;
                            middleName = "big_" + middleName;
                        }
                    }
                    var assetsUi: SpriteLib = Assets.ui;
                    if (assetsUi.pages.length > 1) {
                        throw "Cannot access tile when there is multiple pages";
                    }
                    var icon2: h2d.TileGroup = new h2d.TileGroup(assetsUi.pages[0], this);
                    var tile2: h2d.Tile = Assets.ui.getTile(leftName, 0, 0, 0);
                    icon2.content.addTransform(0, 0, 1.0, 1.0, 0.0, icon2.curColor, tile2);
                    var width: Int = Std.int(this.width);
                    var tile3: h2d.Tile = Assets.ui.getTile(rightName, 0, 1, 0);
                    icon2.content.addTransform(width, 0, 1.0, 1.0, 0.0, icon2.curColor, tile3);
                    if (this.width > 16.0) {
                        var value: Float = this.width - 16.0;
                        var tile4: h2d.Tile = Assets.ui.getTile(middleName);
                        icon2.content.addTransform(8, 0, value, 1.0, 0.0, icon2.curColor, tile4);
                    }
                    super.addChild(tf2);
                    icon2.x -= this.width * this.xr;
                    icon2.y -= this.height * this.yr;
                    tf2.x -= this.width * this.xr;
                    tf2.y -= this.height * this.yr;
                    this.width *= this.get_pixelScale();
                    this.height *= this.get_pixelScale();
                    var pixelScale: Float = this.get_pixelScale();
                    this.scaleX = pixelScale;
                    this.scaleY = pixelScale;
            }
        }
    }

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public dynamic function onSync(): Void {
    }
}
