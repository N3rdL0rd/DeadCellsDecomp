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
        var var15: tool.Controller.BindingProfiles;
        var var39: Int;
        var var25: Null<Int>;
        var var43: Int;
        var var23: tool.Controller.BindingProfiles;
        var var48: Int;
        var var28: Null<Int>;
        var var52: Int;
        var var55: tool.Controller.BindingProfiles;
        var var64: Null<Int>;
        var var68: tool.Controller.BindingProfiles;
        var var72: Int;
        var var77: Null<Int>;
        var var81: tool.Controller.BindingProfiles;
        var var85: Int;
        var var90: Null<Int>;
        this.act = act;
        var controller2: tool.Controller = Boot.ME.controller;
        if (controller2.mainMode == tool.MainMode.MM_Gamepad) {
            var var11: tool.Controller.BindingProfiles;
            if (null == null) {
                var11 = controller2.get_bindings();
            } else {
                if (cast(null, Bool)) {
                    var11 = controller2.normalBindings;
                } else {
                    var11 = controller2.customBindings;
                }
            }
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
                if (null == null) {
                    var15 = controller2.get_bindings();
                } else {
                    if (cast(null, Bool)) {
                        var15 = controller2.normalBindings;
                    } else {
                        var15 = controller2.customBindings;
                    }
                }
                var39 = var15.padB[act];
                if (var39 < 0) {
                    var25 = null;
                } else {
                    var25 = var39;
                }
                var43 = cast(var25, Int);
                if (var43 >= 0 && var43 < 28) {
                    var21 = tool.MainKey.MK_Gamepad(var25);
                } else {
                    if (null == null) {
                        var23 = controller2.get_bindings();
                    } else {
                        if (cast(null, Bool)) {
                            var23 = controller2.normalBindings;
                        } else {
                            var23 = controller2.customBindings;
                        }
                    }
                    var48 = var23.padC[act];
                    if (var48 < 0) {
                        var28 = null;
                    } else {
                        var28 = var48;
                    }
                    var52 = cast(var28, Int);
                    if (var52 >= 0 && var52 < 28) {
                        var21 = tool.MainKey.MK_Gamepad(var28);
                    } else {
                        var21 = tool.MainKey.MK_Gamepad(var33);
                    }
                }
            }
        } else {
            if (null == null) {
                var55 = controller2.get_bindings();
            } else {
                if (cast(null, Bool)) {
                    var55 = controller2.normalBindings;
                } else {
                    var55 = controller2.customBindings;
                }
            }
            var var59: Int = var55.primary[act];
            if (var59 < 0) {
                var64 = null;
            } else {
                var64 = var59;
            }
            if (cast(var64, Int) >= 0) {
                var21 = tool.MainKey.MK_Keyboard(var64);
            } else {
                if (null == null) {
                    var68 = controller2.get_bindings();
                } else {
                    if (cast(null, Bool)) {
                        var68 = controller2.normalBindings;
                    } else {
                        var68 = controller2.customBindings;
                    }
                }
                var72 = var68.secondary[act];
                if (var72 < 0) {
                    var77 = null;
                } else {
                    var77 = var72;
                }
                if (cast(var77, Int) >= 0) {
                    var21 = tool.MainKey.MK_Keyboard(var77);
                } else {
                    if (null == null) {
                        var81 = controller2.get_bindings();
                    } else {
                        if (cast(null, Bool)) {
                            var81 = controller2.normalBindings;
                        } else {
                            var81 = controller2.customBindings;
                        }
                    }
                    var85 = var81.third[act];
                    if (var85 < 0) {
                        var90 = null;
                    } else {
                        var90 = var85;
                    }
                    if (cast(var90, Int) >= 0) {
                        var21 = tool.MainKey.MK_Keyboard(var90);
                    } else {
                        var21 = tool.MainKey.MK_Keyboard(var64);
                    }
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
        var w: Int;
        var col: Int;
        var icon: h2d.Graphics;
        var tf: Text;
        var var34: String;
        var var27: Int;
        var var15: Float;
        var var17: Float;
        var tf1: h2d.Text;
        var keyName2: String;
        var var112: Int;
        var var22: Int;
        var leftName: String;
        var rightName: String;
        var middleName: String;
        var assetsUi: SpriteLib;
        var tileGroup: h2d.TileGroup;
        var tile2: h2d.Tile;
        var width2: Int;
        var tile3: h2d.Tile;
        var var163: Float;
        var tile4: h2d.Tile;
        var pixelScale: Float;
        super.removeChildren();
        this.id = id;
        this.height = 0.0;
        this.width = 0.0;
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
                    w = 12;
                    col = 6582165;
                    icon = new h2d.Graphics(this);
                    icon.beginFill(Color.brightnessInt(col, -0.4));
                    icon.drawCircle(w * 0.5, w * 0.5 + 2.0, w * 0.5);
                    icon.beginFill(col);
                    icon.drawCircle(w * 0.5, w * 0.5, w * 0.5);
                    icon.beginFill(16777215, 0.1);
                    icon.drawCircle(w * 0.3, w * 0.3, w * 0.25);
                    tf = new Text(this, null, null);
                    if (padKeyA == null) {
                        var34 = "?";
                    } else {
                        var27 = cast(padKeyA, Int);
                        var34 = switch (var27) {
                            case 12: "UP";
                            case 13: "DOWN";
                            case 14: "LEFT";
                            case 15: "RIGHT";
                            default: "?";
                        }
                    }
                    tf.set_text(var34);
                    var15 = w * 0.5 - tf.get_textWidth() * tf.scaleX * 0.5;
                    tf.posChanged = true;
                    tf.x = var15;
                    var15 = this.y + w * 0.5 - tf.get_textHeight() * tf.scaleY * 0.5;
                    tf.posChanged = true;
                    tf.y = var15;
                    var15 = tf.get_textWidth() * tf.scaleX;
                    var17 = w;
                    if (var17 < var15) {
                        var17 = var15;
                    } else {
                        var17 = w;
                    }
                    this.width = var17;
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
                    tf1 = new h2d.Text(Assets.buttonFont, null);
                    tf1.set_textColor(0);
                    keyName2 = Options.keyName(cast(code, Int));
                    tf1.set_text(keyName2);
                    tf1.posChanged = true;
                    tf1.scaleX = 1.0;
                    tf1.posChanged = true;
                    tf1.scaleY = 1.0;
                    var112 = Math.ceil(tf1.get_textWidth() * tf1.scaleX) + 4;
                    var22 = 16;
                    this.width = (var112 > 16 ? var112 : 16);
                    this.height = 16.0;
                    var22 = Std.int((this.width - tf1.get_textWidth() * tf1.scaleX) * 0.5);
                    tf1.posChanged = true;
                    tf1.x = var22;
                    leftName = "keyboardLeft";
                    rightName = "keyboardRight";
                    middleName = "keyboardTile";
                    var22 = Main.ME.options.controlIconsType;
                    if (var22 == 1) {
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
                    assetsUi = Assets.ui;
                    if (assetsUi.pages.length > 1) {
                        throw "Cannot access tile when there is multiple pages";
                    }
                    tileGroup = new h2d.TileGroup(assetsUi.pages[0], this);
                    tile2 = Assets.ui.getTile(leftName, 0, cast 0, cast 0, null);
                    tileGroup.content.addTransform(0, 0, 1.0, 1.0, 0.0, tileGroup.curColor, tile2);
                    width2 = Std.int(this.width);
                    tile3 = Assets.ui.getTile(rightName, 0, cast 1, cast 0, null);
                    tileGroup.content.addTransform(width2, 0, 1.0, 1.0, 0.0, tileGroup.curColor, tile3);
                    if (this.width > 16.0) {
                        var163 = this.width - 16.0;
                        tile4 = Assets.ui.getTile(middleName);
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
                    pixelScale = this.get_pixelScale();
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
