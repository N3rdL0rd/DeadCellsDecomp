// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import ui.Process;
import ui.Text;
import ui.UIBox;

class NewsPanel extends Process {
    public static var data: { var image: String; var text: String; var title: String; var url: String; };

    public var hidden: Bool;
    public var inter: h2d.Interactive;
    public var flow: h2d.Flow;
    public var bmp: h2d.Bitmap;
    public var title: Text;
    public var text: Text;
    public var bg: h2d.Object;
    public var controller: tool.Controller.ControllerAccess;
    public var focused: Bool;

    public function new(p: Pkg_libs_Process) {
        this.timeFocused = 0.0;
        super(p);
        if (NewsPanel.data == null) {
            this.load();
        } else {
            this.updateVisible();
        }
    }

    public function load(): Void {
        tool.ServerApi.getNews(this.onData);
    }

    public function onData(r: tool.Result): Void {
        switch (r) {
            case Error(_):
                NewsPanel.data = null;
            case Data(enumParam12):
                var d: { var image: String; var text: String; var title: String; var url: String; } = enumParam12;
                NewsPanel.data = d;
        }
        if (!this.destroyed) {
            this.updateVisible();
        }
    }

    public function clean(): Void {
        if (this.root != null) {
            var root: h2d.Layers = this.root;
            if (root != null && root.parent != null) {
                root.parent.removeChild(root);
            }
        }
        this.root = null;
        this.flow = null;
        this.bmp = null;
        this.title = null;
        this.text = null;
        this.bg = null;
        this.focusOut();
    }

    public function updateVisible(): Void {
        if (NewsPanel.data != null && !this.hidden) {
            if (this.root != null) {
                return;
            }
            super.createRoot(null);
            this.flow = new h2d.Flow(this.root);
            this.flow.set_isVertical(true);
            this.flow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
            this.root.addChildAt(this.flow, 1);
            var string2: String = Std.string(NewsPanel.data.title);
            this.title = Assets.makeText(string2, 16777215, true, this.flow);
            this.title.set_textAlign(h2d.Text.Align.MultilineCenter);
            if (NewsPanel.data.image != null) {
                var tile: h2d.Tile;
                tile = (new hxd.res.Image(new hxd.fs.BytesFileSystem.BytesFileEntry("", haxe.crypto.Base64.decode(NewsPanel.data.image)))).toTile();
                this.bmp = new h2d.Bitmap(tile, this.flow);
            }
            if (NewsPanel.data.text != null) {
                var string3: String;
                string3 = Std.string(NewsPanel.data.text);
                this.text = Assets.makeText(string3, 13421772, false, this.flow);
            }
            this.onResize();
            return;
        }
        this.clean();
    }

    public function focusIn(): Void {
        if (NewsPanel.data == null || this.hidden || this.focused || NewsPanel.data == null || NewsPanel.data.url == null) {
            return;
        }
        this.controller = Boot.ME.controller.createAccess("newsPanel", false);
        this.focused = true;
        this.timeFocused = 0.0;
        this.title.set_textColor(16777215);
        if (this.text != null) {
            this.text.set_textColor(14540253);
        }
        if (this.bmp != null) {
            var bmp: h2d.Bitmap = this.bmp;
            bmp.adjustColor({ gain: { color: 16755054, alpha: 0.1 }, saturation: -0.1 });
        }
        this.onResize();
    }

    public function focusOut(): Void {
        if (!this.focused) {
            return;
        }
        this.focused = false;
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (this.title != null) {
            this.title.set_textColor(14540253);
        }
        if (this.text != null) {
            this.text.set_textColor(13421772);
        }
        if (this.bmp != null) {
            this.bmp.adjustColor(null);
        }
        this.onResize();
    }

    public function openNews(): Void {
        if (NewsPanel.data.url != null) {
            Main.openURL(NewsPanel.data.url);
        }
    }

    public override function onResize(): Void {
        if (this.root == null || this.flow == null) {
            return;
        }
        this.flow.set_minWidth(Std.int(this.get_pixelScale() * 160.0));
        this.flow.set_borderWidth(Std.int(this.get_pixelScale() * 4.0));
        this.flow.set_borderHeight(Std.int(this.get_pixelScale() * 4.0));
        this.flow.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        if (this.bmp != null) {
            var s: Float = Math.min(160.0 / this.bmp.tile.width, 90.0 / this.bmp.tile.height);
            var bmp: h2d.Bitmap = this.bmp;
            var scaleX: Float = s * this.get_pixelScale();
            bmp.scaleX = scaleX;
            bmp.scaleY = scaleX;
        }
        if (this.title != null) {
            this.title.onResize();
            this.title.set_maxWidth((Std.int(160.0 * this.get_pixelScale() / this.title.scaleX) : Float));
        }
        if (this.text != null) {
            this.text.onResize();
            this.text.set_maxWidth((Std.int(160.0 * this.get_pixelScale() / this.text.scaleX) : Float));
        }
        this.flow.reflow();
        if (this.bg != null) {
            var bg2: h2d.Object = this.bg;
            if (bg2 != null && bg2.parent != null) {
                bg2.parent.removeChild(bg2);
            }
        }
        this.bg = UIBox.drawBoxMain(this.flow.get_outerWidth(), this.flow.get_outerHeight(), null, null, null, true);
        this.root.addChildAt(this.bg, 0);
        var outerWidth: Int = this.flow.get_outerWidth();
        var n: Int = Std.int(this.get_pixelScale() * 35.0);
        this.inter = new h2d.Interactive(outerWidth, n, this.bg, null);
        this.inter.onMove = (_arg) -> this.onMove();
        this.inter.onClick = function(e: hxd.Event) {
        var flag: Bool;
        if (this.controller != null) {
            var arg0Controller: tool.Controller.ControllerAccess = this.controller;
            flag = !(arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer);
        } else {
            flag = false;
        }
        if (flag) {
            this.openNews();
        }
    };
        var root2: h2d.Layers = this.root;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var outerWidth2: Int = this.flow.get_outerWidth();
        var value: Float = this.get_pixelScale() * 6.0;
        var x: Float = customStageWidth - outerWidth2 - value;
        root2.x = x;
        var root3: h2d.Layers = this.root;
        var y: Float = this.get_pixelScale() * 10.0;
        root3.y = y;
    }

    public override function update(): Void {
        var parent: tool.Controller;
        var flag: Bool;
        super.update();
        if (!this.focused) {
            return;
        }
        if (this.controller != null) {
            var controller: tool.Controller.ControllerAccess = this.controller;
            var rtAction:Int = 14;
            if (!controller.manualLock && !controller.parent.isLocked && (controller.parent.exclusiveId == null || controller.parent.exclusiveId == controller.id) && !(Sys.time() < controller.parent.suspendTimer)) {
                parent = controller.parent;
                if (!parent.padIsPressed(parent.get_bindings().padA[rtAction]) && !parent.padIsPressed(parent.get_bindings().padB[rtAction]) && !parent.padIsPressed(parent.get_bindings().padC[rtAction])) {
                    var primary: Int = parent.get_bindings().primary[rtAction];
                    var isPressed: Bool;
                    if (parent.mode & tool.Controller.ENABLE_KEY == 0 || primary < 0) {
                        isPressed = false;
                    } else {
                        isPressed = hxd.Key.isPressed(primary);
                    }
                    var isPressed2: Bool;
                    if (!isPressed) {
                        var secondary: Int = parent.get_bindings().secondary[rtAction];
                        if (parent.mode & tool.Controller.ENABLE_KEY == 0 || secondary < 0) {
                            isPressed2 = false;
                        } else {
                            isPressed2 = hxd.Key.isPressed(secondary);
                        }
                    } else {
                        isPressed2 = true;
                    }
                    if (!isPressed2) {
                        var third: Int = parent.get_bindings().third[rtAction];
                        var isPressed3: Bool = parent.mode & tool.Controller.ENABLE_KEY == 0 || third < 0 ? false : hxd.Key.isPressed(third);
                        flag = isPressed3;
                    } else {
                        flag = true;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.openNews();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.focused) {
            return;
        }
        this.timeFocused += 1000.0 * this.tmod / super.getDefaultFrameRate();
        var ratio:Float = Math.cos(this.timeFocused / 500.0);
        ratio = 0.5 + ratio * 0.5;
        var title:Text = this.title;
        var value:Float = (16777215 >>> 16 & 255) / 255;
        var value2:Float = (16777215 >>> 8 & 255) / 255;
        var value3:Float = (16777215 & 255) / 255;
        var value4:Float = (16776960 >>> 16 & 255) / 255;
        var value5:Float = (16776960 >>> 8 & 255) / 255;
        var value6:Float = (16776960 & 255) / 255;
        var min2:Float = Math.min(1.0, Math.max(0.0, ratio));
        title.set_textColor(Std.int((value + (value4 - value) * min2) * 255.0) << 16 | Std.int((value2 + (value5 - value2) * min2) * 255.0) << 8 | Std.int((value3 + (value6 - value3) * min2) * 255.0));
        if (this.text != null) {
            var text:Text = this.text;
            var value7:Float = (15658734 >>> 16 & 255) / 255;
            var value8:Float = (15658734 >>> 8 & 255) / 255;
            var value9:Float = (15658734 & 255) / 255;
            var value10:Float = (14540253 >>> 16 & 255) / 255;
            var value11:Float = (14540253 >>> 8 & 255) / 255;
            var value12:Float = (14540253 & 255) / 255;
            var min3:Float = Math.min(1.0, Math.max(0.0, ratio));
            text.set_textColor(Std.int((value7 + (value10 - value7) * min3) * 255.0) << 16 | Std.int((value8 + (value11 - value8) * min3) * 255.0) << 8 | Std.int((value9 + (value12 - value9) * min3) * 255.0));
        }
        if (this.bmp != null) {
            var value13:Float = (16755054 >>> 16 & 255) / 255;
            var value14:Float = (16755054 >>> 8 & 255) / 255;
            var value15:Float = (16755054 & 255) / 255;
            var value16:Float = (16777215 >>> 16 & 255) / 255;
            var value17:Float = (16777215 >>> 8 & 255) / 255;
            var value18:Float = (16777215 & 255) / 255;
            var min4:Float = Math.min(1.0, Math.max(0.0, ratio));
            var col:Int = Std.int((value13 + (value16 - value13) * min4) * 255.0) << 16 | Std.int((value14 + (value17 - value14) * min4) * 255.0) << 8 | Std.int((value15 + (value18 - value15) * min4) * 255.0);
            var bmp:h2d.Bitmap = this.bmp;
            bmp.adjustColor({ gain: { color: col, alpha: 0.1 + 0.1 * ratio }, saturation: -0.1 - 0.1 * ratio });
        }
    }

    public dynamic function onMove(): Void {
    }

    public var timeFocused: Float;
}
