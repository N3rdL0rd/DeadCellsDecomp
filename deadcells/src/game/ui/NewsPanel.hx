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
    public var bg: h2d.Object<Dynamic>;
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
            var root2: h2d.Layers = this.root;
            if (root2 != null && root2.parent != null) {
                root2.parent.removeChild(root2);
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
        var tile: h2d.Tile;
        var string3: String;
        if (NewsPanel.data != null && !this.hidden) {
            if (this.root != null) {
                return;
            }
            super.createRoot(null);
            this.flow = new h2d.Flow(this.root);
            this.flow.set_isVertical(true);
            this.flow.set_horizontalAlign(h2d.FlowAlign.Middle);
            this.root.addChildAt(this.flow, 1);
            var string2: String = Std.string(NewsPanel.data.title);
            this.title = Assets.makeText(string2, 16777215, true, this.flow);
            this.title.set_textAlign(h2d.Align.MultilineCenter);
            if (NewsPanel.data.image != null) {
                tile = (new hxd.res.Image(new hxd.fs.BytesFileSystem.BytesFileEntry("", haxe.crypto.Base64.decode(NewsPanel.data.image)))).toTile();
                this.bmp = new h2d.Bitmap(tile, this.flow);
            }
            if (NewsPanel.data.text != null) {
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
            var bmp2: h2d.Bitmap = this.bmp;
            var var16: { var alpha: Float; var color: Int; } = { color: 16755054, alpha: 0.1 };
            bmp2.adjustColor(cast { gain: var16, saturation: -0.1 });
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
        var var123: Int;
        if (this.root == null || this.flow == null) {
            return;
        }
        this.flow.set_minWidth(Std.int(this.get_pixelScale() * 160.0));
        this.flow.set_borderWidth(Std.int(this.get_pixelScale() * 4.0));
        this.flow.set_borderHeight(Std.int(this.get_pixelScale() * 4.0));
        this.flow.set_verticalSpacing(Std.int(this.get_pixelScale() * 2.0));
        if (this.bmp != null) {
            var s: Float = Math.min(160.0 / this.bmp.tile.width, 90.0 / this.bmp.tile.height);
            var bmp2: h2d.Bitmap = this.bmp;
            var var68: Float = s * this.get_pixelScale();
            bmp2.posChanged = true;
            bmp2.scaleX = var68;
            bmp2.posChanged = true;
            bmp2.scaleY = var68;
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
            var bg2: h2d.Object<Dynamic> = this.bg;
            if (bg2 != null && bg2.parent != null) {
                bg2.parent.removeChild(bg2);
            }
        }
        this.bg = UIBox.drawBoxMain(this.flow.get_outerWidth(), this.flow.get_outerHeight(), null, null, null, true);
        this.root.addChildAt(this.bg, 0);
        var outerWidth: Int = this.flow.get_outerWidth();
        var var31: Int = Std.int(this.get_pixelScale() * 35.0);
        this.inter = new h2d.Interactive(outerWidth, var31, this.bg, null);
        this.inter.onMove = (_arg) -> this.onMove();
        this.inter.onClick = function(e: hxd.Event) {
        var var17: Bool;
        if (this.controller != null) {
            var arg0Controller: tool.Controller.ControllerAccess = this.controller;
            var17 = !(arg0Controller.manualLock || arg0Controller.parent.isLocked || arg0Controller.parent.exclusiveId != null && arg0Controller.parent.exclusiveId != arg0Controller.id || Sys.time() < arg0Controller.parent.suspendTimer);
        } else {
            var17 = false;
        }
        if (var17) {
            this.openNews();
        }
    };
        var root2: h2d.Layers = this.root;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var123 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var123 = hxd.Window.getInstance().get_width();
        }
        var outerWidth2: Int = this.flow.get_outerWidth();
        var var130: Float = this.get_pixelScale() * 6.0;
        var var131: Float = var123 - outerWidth2 - var130;
        root2.posChanged = true;
        root2.x = var131;
        var root3: h2d.Layers = this.root;
        var var137: Float = this.get_pixelScale() * 10.0;
        root3.posChanged = true;
        root3.y = var137;
    }

    public override function update(): Void {
        var parent2: tool.Controller;
        var var50: Int;
        var var58: Bool;
        var var62: Int;
        var var17: Bool;
        var var74: Int;
        var var19: Bool;
        var var84: Bool;
        super.update();
        if (!this.focused) {
            return;
        }
        if (this.controller != null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked && (controller2.parent.exclusiveId == null || controller2.parent.exclusiveId == controller2.id) && !(Sys.time() < controller2.parent.suspendTimer)) {
                parent2 = controller2.parent;
                if (!parent2.padIsPressed(parent2.get_bindings().padA[14]) && !parent2.padIsPressed(parent2.get_bindings().padB[14]) && !parent2.padIsPressed(parent2.get_bindings().padC[14])) {
                    var50 = parent2.get_bindings().primary[14];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var50 >= 0) {
                        var58 = hxd.Key.isPressed(var50);
                    } else {
                        var58 = false;
                    }
                    if (!var58) {
                        var62 = parent2.get_bindings().secondary[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var62 >= 0) {
                            var17 = hxd.Key.isPressed(var62);
                        } else {
                            var17 = false;
                        }
                    } else {
                        var17 = true;
                    }
                    if (!var17) {
                        var74 = parent2.get_bindings().third[14];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var74 >= 0) {
                            var19 = hxd.Key.isPressed(var74);
                        } else {
                            var19 = false;
                        }
                        var84 = var19;
                    } else {
                        var84 = true;
                    }
                } else {
                    var84 = true;
                }
            } else {
                var84 = false;
            }
        } else {
            var84 = false;
        }
        if (var84) {
            this.openNews();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.focused) {
            return;
        }
        this.timeFocused += 1000.0 * this.tmod / super.getDefaultFrameRate();
        var ratio: Float = Math.cos(this.timeFocused / 500.0);
        ratio = 0.5 + ratio * 0.5;
        var title2: Text = this.title;
        var var59: Float = (16777215 >>> 16 & 255) / (cast 255);
        var var67: Float = (16777215 >>> 8 & 255) / (cast 255);
        var var73: Float = (16777215 & 255) / (cast 255);
        var var81: Float = (16776960 >>> 16 & 255) / (cast 255);
        var var89: Float = (16776960 >>> 8 & 255) / (cast 255);
        var var95: Float = (16776960 & 255) / (cast 255);
        var min2: Float = Math.min(1.0, Math.max(0.0, ratio));
        title2.set_textColor(Std.int((var59 + (var81 - var59) * min2) * 255.0) << 16 | Std.int((var67 + (var89 - var67) * min2) * 255.0) << 8 | Std.int((var73 + (var95 - var73) * min2) * 255.0));
        if (this.text != null) {
            var text2: Text = this.text;
            var var126: Float = (15658734 >>> 16 & 255) / (cast 255);
            var var134: Float = (15658734 >>> 8 & 255) / (cast 255);
            var var140: Float = (15658734 & 255) / (cast 255);
            var var148: Float = (14540253 >>> 16 & 255) / (cast 255);
            var var156: Float = (14540253 >>> 8 & 255) / (cast 255);
            var var162: Float = (14540253 & 255) / (cast 255);
            var min3: Float = Math.min(1.0, Math.max(0.0, ratio));
            text2.set_textColor(Std.int((var126 + (var148 - var126) * min3) * 255.0) << 16 | Std.int((var134 + (var156 - var134) * min3) * 255.0) << 8 | Std.int((var140 + (var162 - var140) * min3) * 255.0));
        }
        if (this.bmp != null) {
            var var194: Float = (16755054 >>> 16 & 255) / (cast 255);
            var var203: Float = (16755054 >>> 8 & 255) / (cast 255);
            var var210: Float = (16755054 & 255) / (cast 255);
            var var219: Float = (16777215 >>> 16 & 255) / (cast 255);
            var var228: Float = (16777215 >>> 8 & 255) / (cast 255);
            var var235: Float = (16777215 & 255) / (cast 255);
            var min4: Float = Math.min(1.0, Math.max(0.0, ratio));
            var col: Int = Std.int((var194 + (var219 - var194) * min4) * 255.0) << 16 | Std.int((var203 + (var228 - var203) * min4) * 255.0) << 8 | Std.int((var210 + (var235 - var210) * min4) * 255.0);
            var bmp2: h2d.Bitmap = this.bmp;
            var var39: { var alpha: Float; var color: Int; } = { color: col, alpha: 0.1 + 0.1 * ratio };
            bmp2.adjustColor(cast { gain: var39, saturation: -0.1 - 0.1 * ratio });
        }
    }

    public dynamic function onMove(): Void {
    }

    public var timeFocused: Float;
}
