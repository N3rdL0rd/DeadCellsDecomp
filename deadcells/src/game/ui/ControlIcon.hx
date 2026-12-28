// This file has been completely decompiled.
package ui;
import Options;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.Color;
import ui.Text;

class ControlIcon extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public static var ALL: Array<ControlIcon> = [];

    public var id: tool.MainKey;
    public var act: Null<Int>;
    public var xr: Float;
    public var yr: Float;
    public var width: Float;
    public var height: Float;

    public function new(xr: Float = 0.0, yr: Float = 0.0, p: h2d.Object<Dynamic>) {
        super(p);
        this.xr = xr;
        this.yr = yr;
        this.id = null;
    }

    public static function action(act: Int, xr: Null<Float> = 0.0, yr: Null<Float> = 0.0, p: h2d.Object<Dynamic>): ControlIcon {
        var controlIcon: ControlIcon = new ControlIcon(xr, yr, p);
        controlIcon.setAction(act);
        return controlIcon;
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
        var var19: Null<Int> = null;
        var var21: tool.MainKey;
        this.act = act;
        var controller2: tool.Controller = Boot.ME.controller;
        if (controller2.mainMode == tool.MainMode.MM_Gamepad) {
            var var11: tool.Controller.BindingProfiles = (null == null ? controller2.get_bindings() : (cast(null, Bool) ? controller2.normalBindings : controller2.customBindings));
            var var2: Int = var11.padA[act];
            var var33: Null<Int>;
            if (var2 < 0) {
                var33 = null;
            } else {
                var19 = var2;
                var33 = var19;
            }
            var var34: Int = cast(var19, Int);
            if (var34 >= 0 && var34 < 28) {
                var21 = tool.MainKey.MK_Gamepad(var19);
            } else {
                var var15: tool.Controller.BindingProfiles = (null == null ? controller2.get_bindings() : (cast(null, Bool) ? controller2.normalBindings : controller2.customBindings));
                var var39: Int = var15.padB[act];
                var var25: Null<Int> = (var39 < 0 ? null : var39);
                var var43: Int = cast(var25, Int);
                if (var43 >= 0 && var43 < 28) {
                    var21 = tool.MainKey.MK_Gamepad(var25);
                } else {
                    var var23: tool.Controller.BindingProfiles = (null == null ? controller2.get_bindings() : (cast(null, Bool) ? controller2.normalBindings : controller2.customBindings));
                    var var48: Int = var23.padC[act];
                    var var28: Null<Int> = (var48 < 0 ? null : var48);
                    var var52: Int = cast(var28, Int);
                    var21 = (var52 >= 0 && var52 < 28 ? tool.MainKey.MK_Gamepad(var28) : tool.MainKey.MK_Gamepad(var33));
                }
            }
        } else {
            var var55: tool.Controller.BindingProfiles = (null == null ? controller2.get_bindings() : (cast(null, Bool) ? controller2.normalBindings : controller2.customBindings));
            var var59: Int = var55.primary[act];
            var var64: Null<Int> = (var59 < 0 ? null : var59);
            if (cast(var64, Int) >= 0) {
                var21 = tool.MainKey.MK_Keyboard(var64);
            } else {
                var var68: tool.Controller.BindingProfiles = (null == null ? controller2.get_bindings() : (cast(null, Bool) ? controller2.normalBindings : controller2.customBindings));
                var var72: Int = var68.secondary[act];
                var var77: Null<Int> = (var72 < 0 ? null : var72);
                if (cast(var77, Int) >= 0) {
                    var21 = tool.MainKey.MK_Keyboard(var77);
                } else {
                    var var81: tool.Controller.BindingProfiles = (null == null ? controller2.get_bindings() : (cast(null, Bool) ? controller2.normalBindings : controller2.customBindings));
                    var var85: Int = var81.third[act];
                    var var90: Null<Int> = (var85 < 0 ? null : var85);
                    var21 = (cast(var90, Int) >= 0 ? tool.MainKey.MK_Keyboard(var90) : tool.MainKey.MK_Keyboard(var64));
                }
            }
        }
        this.setKey(var21);
        if (this.parentContainer != null) {
            this.parentContainer.contentChanged(this);
        }
    }

    public function onResize(): Void {
        this.setKey(this.id);
    }

    public function setKey(id: tool.MainKey): Void {
        inline function setY(o: h2d.Object<Dynamic>, v: Float): Void {
            o.posChanged = true;
            o.y = v;
        }
        inline function fmax(a: Float, b: Float): Float {
            return a < b ? b : a;
        }
        inline function setX(o: h2d.Object<Dynamic>, v: Float): Void {
            o.posChanged = true;
            o.x = v;
        }
        var var34: String;
        super.removeChildren();
        this.id = id;
        this.width = this.height = 0.0;
        this.posChanged = true;
        this.scaleX = 1.0;
        this.posChanged = true;
        this.scaleY = 1.0;
        if (id == null) {
            return;
        }
        var k: String = Assets.getControlId(id);
        if (k != null) {
            var t: h2d.Tile = Assets.ui.getTile(k);
            var var3: Float = this.yr;
            t.dx = -Std.int(this.xr * t.width);
            t.dy = -Std.int(var3 * t.height);
            var bmp: h2d.Bitmap = new h2d.Bitmap(t, this);
            var3 = this.get_pixelScale();
            bmp.posChanged = true;
            bmp.scaleX = var3;
            bmp.posChanged = true;
            bmp.scaleY = var3;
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
                        var34 = "?";
                    } else {
                        var var27: Int = cast(padKeyA, Int);
                        var34 = switch (var27) {
                            case 12: "UP";
                            case 13: "DOWN";
                            case 14: "LEFT";
                            case 15: "RIGHT";
                            default: "?";
                        }
                    }
                    tf.set_text(var34);
                    setX(tf, w * 0.5 - tf.get_textWidth() * tf.scaleX * 0.5);
                    setY(tf, this.y + w * 0.5 - tf.get_textHeight() * tf.scaleY * 0.5);
                    this.width = fmax(w, tf.get_textWidth() * tf.scaleX);
                    this.height = w;
                    icon.posChanged = true;
                    icon.x = this.width * -this.xr;
                    icon.posChanged = true;
                    icon.y = this.height * -this.yr;
                    tf.posChanged = true;
                    tf.x += icon.x;
                    tf.posChanged = true;
                    tf.y += icon.y;
                case MK_Keyboard(code):
                    if (code == null) {
                        return;
                    }
                    var tf1: h2d.Text = new h2d.Text(Assets.buttonFont, null);
                    tf1.set_textColor(0);
                    var keyName2: String = Options.keyName(cast(code, Int));
                    tf1.set_text(keyName2);
                    tf1.posChanged = true;
                    tf1.scaleX = 1.0;
                    tf1.posChanged = true;
                    tf1.scaleY = 1.0;
                    var var112: Int = Math.ceil(tf1.get_textWidth() * tf1.scaleX) + 4;
                    this.width = ((var112 > 16 ? var112 : 16) : Int);
                    this.height = 16.0;
                    setX(tf1, Std.int((this.width - tf1.get_textWidth() * tf1.scaleX) * 0.5));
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
                    var tileGroup: h2d.TileGroup = new h2d.TileGroup(assetsUi.pages[0], this);
                    var tile2: h2d.Tile = Assets.ui.getTile(leftName, 0, 0, 0);
                    tileGroup.content.addTransform(0, 0, 1.0, 1.0, 0.0, tileGroup.curColor, tile2);
                    var width2: Int = Std.int(this.width);
                    var tile3: h2d.Tile = Assets.ui.getTile(rightName, 0, 1, 0);
                    tileGroup.content.addTransform(width2, 0, 1.0, 1.0, 0.0, tileGroup.curColor, tile3);
                    if (this.width > 16.0) {
                        var var163: Float = this.width - 16.0;
                        var tile4: h2d.Tile = Assets.ui.getTile(middleName);
                        tileGroup.content.addTransform(8, 0, var163, 1.0, 0.0, tileGroup.curColor, tile4);
                    }
                    super.addChild(tf1);
                    tileGroup.posChanged = true;
                    tileGroup.x -= this.width * this.xr;
                    tileGroup.posChanged = true;
                    tileGroup.y -= this.height * this.yr;
                    tf1.posChanged = true;
                    tf1.x -= this.width * this.xr;
                    tf1.posChanged = true;
                    tf1.y -= this.height * this.yr;
                    this.width *= this.get_pixelScale();
                    this.height *= this.get_pixelScale();
                    var pixelScale: Float = this.get_pixelScale();
                    this.posChanged = true;
                    this.scaleX = pixelScale;
                    this.posChanged = true;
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
