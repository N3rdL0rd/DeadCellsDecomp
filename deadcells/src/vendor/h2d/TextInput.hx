package h2d;

private enum __ClosureCtx_15836 {
    Ctx(arg0: h2d.TextInput, arg1: Int, arg2: h2d.col.Point, arg3: h2d.Scene);
}

class TextInput extends h2d.Text {
    public var cursorIndex: Int;
    public var cursorTile: h2d.Tile;
    public var selectionTile: h2d.Tile;
    public var cursorBlinkTime: Float;
    public var inputWidth: Null<Int>;
    public var selectionRange: { var length: Int; var start: Int; };
    public var canEdit: Bool;
    public var interactive: h2d.Interactive;
    public var cursorText: String;
    public var cursorX: Int;
    public var cursorXIndex: Int;
    public var cursorBlink: Float;
    public var scrollX: Int;
    public var selectionPos: Int;
    public var selectionSize: Int;
    public var undo: Array<{ var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; }>;
    public var redo: Array<{ var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; }>;
    public var lastChange: Float;
    public var lastClick: Float;
    public var maxHistorySize: Int;

    public function new(font: h2d.Font, parent: h2d.Object<Dynamic>) {
        this.maxHistorySize = 100;
        this.lastClick = 0.0;
        this.lastChange = 0.0;
        this.redo = ([] : Array<{ var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; }>);
        this.undo = ([] : Array<{ var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; }>);
        this.scrollX = 0;
        this.cursorBlink = 0.0;
        this.canEdit = true;
        this.cursorBlinkTime = 0.5;
        this.cursorIndex = -1;
        super(font, parent);
        this.interactive = new h2d.Interactive(0.0, 0.0, null, null);
        this.interactive.set_cursor(hxd.Cursor.TextInput);
        this.interactive.onPush = function(e: hxd.Event) {
        this.onPush(e);
        if (!e.cancel && e.button == 0) {
            if (!this.interactive.hasFocus()) {
                e.kind = hxd.EventKind.EFocus;
                this.onFocus(e);
                e.kind = hxd.EventKind.EPush;
                if (e.cancel) {
                    return;
                }
                this.interactive.focus();
            }
            this.cursorBlink = 0.0;
            var startIndex: Int = this.textPos(e.relX, e.relY);
            this.cursorIndex = startIndex;
            this.selectionRange = null;
            var pt: h2d.col.Point = new h2d.col.Point();
            var scene: h2d.Scene = this.getScene();
            scene.startDrag((__anon_30523).bind(__ClosureCtx_15836.Ctx(this, startIndex, pt, scene), _), null, null);
        }
    };
        this.interactive.onKeyDown = function(e: hxd.Event) {
        this.onKeyDown(e);
        this.handleKey(e);
    };
        this.interactive.onTextInput = function(e: hxd.Event) {
        this.onTextInput(e);
        this.handleKey(e);
    };
        this.interactive.onFocusLost = function(e: hxd.Event) {
        this.cursorIndex = -1;
        this.selectionRange = null;
        this.onFocusLost(e);
    };
        this.interactive.onClick = function(e: hxd.Event) {
        this.onClick(e);
        if (e.cancel) {
            return;
        }
        var t: Float = Sys.time();
        if (t - this.lastClick < 0.3 && this.text.length != 0) {
            this.selectionRange = { start: 0, length: this.text.length };
            this.selectionSize = 0;
            this.cursorIndex = this.text.length;
        }
        this.lastClick = t;
    };
        this.interactive.onKeyUp = (e) -> this.onKeyUp(e);
        this.interactive.onRelease = (e) -> this.onRelease(e);
        this.interactive.onFocus = (e) -> this.onFocus(e);
        this.interactive.onKeyUp = (e) -> this.onKeyUp(e);
        this.interactive.onMove = (e) -> this.onMove(e);
        this.interactive.onOver = (e) -> this.onOver(e);
        this.interactive.onOut = (e) -> this.onOut(e);
        this.interactive.set_cursor(hxd.Cursor.TextInput);
        super.addChildAt(this.interactive, 0);
    }

    public override function constraintSize(width: Float, height: Float): Void {
    }

    public function handleKey(e: hxd.Event): Void {
        var var181: { var length: Int; var start: Int; };
        var var189: { var length: Int; var start: Int; };
        var var195: { var length: Int; var start: Int; };
        var var207: { var length: Int; var start: Int; };
        var var211: { var length: Int; var start: Int; };
        var var213: Int;
        if (e.cancel || this.cursorIndex < 0) {
            return;
        }
        var oldIndex: Int = this.cursorIndex;
        var oldText: String = this.text;
        var eKeyCode: Int = e.keyCode;
        switch (eKeyCode) {
            case 8:
                if (this.selectionRange != null) {
                    if (!this.canEdit) {
                        return;
                    }
                    this.beforeChange();
                    this.cutSelection();
                    this.onChange();
                } else {
                    if (this.cursorIndex > 0 && this.canEdit) {
                        this.beforeChange();
                        this.cursorIndex--;
                        this.set_text(this.text.substr(0, this.cursorIndex) + this.text.substr(this.cursorIndex + 1, null));
                        this.onChange();
                    }
                }
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            case 13, 108:
                this.cursorIndex = -1;
                this.interactive.blur();
                return;
            case 35:
                this.cursorIndex = this.text.length;
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            case 36:
                this.cursorIndex = 0;
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            case 37:
                if (this.cursorIndex > 0) {
                    this.cursorIndex--;
                }
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            case 39:
                var cursorIndex2: Int = this.cursorIndex;
                if (cursorIndex2 < this.text.length) {
                    this.cursorIndex++;
                }
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            case 46:
                if (this.selectionRange != null) {
                    if (!this.canEdit) {
                        return;
                    }
                    this.beforeChange();
                    this.cutSelection();
                    this.onChange();
                } else {
                    if (this.cursorIndex < this.text.length && this.canEdit) {
                        this.beforeChange();
                        this.set_text(this.text.substr(0, this.cursorIndex) + this.text.substr(this.cursorIndex + 1, null));
                        this.onChange();
                    }
                }
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            case 89:
                if (hxd.Key.isDown(17)) {
                    if (this.redo.length > 0 && this.canEdit) {
                        this.undo.push(this.curHistoryState());
                        this.setState(this.redo.pop());
                    }
                    return;
                }
                if (e.kind == hxd.EventKind.EKeyDown) {
                    return;
                }
                if (e.charCode != 0 && this.canEdit) {
                    if (!this.font.hasChar(e.charCode)) {
                        return;
                    }
                    this.beforeChange();
                    if (this.selectionRange != null) {
                        this.cutSelection();
                    }
                    this.set_text(this.text.substr(0, this.cursorIndex) + String.fromCharCode(e.charCode) + this.text.substr(this.cursorIndex, null));
                    this.cursorIndex++;
                    this.onChange();
                }
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            case 90:
                if (hxd.Key.isDown(17)) {
                    if (this.undo.length > 0 && this.canEdit) {
                        this.redo.push(this.curHistoryState());
                        this.setState(this.undo.pop());
                    }
                    return;
                }
                if (e.kind == hxd.EventKind.EKeyDown) {
                    return;
                }
                if (e.charCode != 0 && this.canEdit) {
                    if (!this.font.hasChar(e.charCode)) {
                        return;
                    }
                    this.beforeChange();
                    if (this.selectionRange != null) {
                        this.cutSelection();
                    }
                    this.set_text(this.text.substr(0, this.cursorIndex) + String.fromCharCode(e.charCode) + this.text.substr(this.cursorIndex, null));
                    this.cursorIndex++;
                    this.onChange();
                }
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
            default:
                if (e.kind == hxd.EventKind.EKeyDown) {
                    return;
                }
                if (e.charCode != 0 && this.canEdit) {
                    if (!this.font.hasChar(e.charCode)) {
                        return;
                    }
                    this.beforeChange();
                    if (this.selectionRange != null) {
                        this.cutSelection();
                    }
                    this.set_text(this.text.substr(0, this.cursorIndex) + String.fromCharCode(e.charCode) + this.text.substr(this.cursorIndex, null));
                    this.cursorIndex++;
                    this.onChange();
                }
                this.cursorBlink = 0.0;
                if (hxd.Key.isDown(16) && this.text == oldText) {
                    if (this.cursorIndex == oldIndex) {
                        return;
                    }
                    if (this.selectionRange == null) {
                        if (oldIndex < this.cursorIndex) {
                            var181 = { start: oldIndex, length: this.cursorIndex - oldIndex };
                        } else {
                            var181 = { start: this.cursorIndex, length: oldIndex - this.cursorIndex };
                        }
                        this.selectionRange = var181;
                    } else {
                        if (oldIndex == this.selectionRange.start) {
                            var189 = this.selectionRange;
                            var189.length += oldIndex - this.cursorIndex;
                            this.selectionRange.start = this.cursorIndex;
                        } else {
                            var195 = this.selectionRange;
                            var195.length += this.cursorIndex - oldIndex;
                        }
                    }
                    if (this.selectionRange.length == 0) {
                        this.selectionRange = null;
                    } else {
                        if (this.selectionRange.length < 0) {
                            var207 = this.selectionRange;
                            var207.start += this.selectionRange.length;
                            var211 = this.selectionRange;
                            var213 = this.selectionRange.length;
                            var211.length = -var213;
                        }
                    }
                    this.selectionSize = 0;
                } else {
                    this.selectionRange = null;
                }
                return;
        }
    }

    public function cutSelection(): Bool {
        if (this.selectionRange == null) {
            return false;
        }
        this.cursorIndex = this.selectionRange.start;
        var end: Int = this.cursorIndex + this.selectionRange.length;
        this.set_text(this.text.substr(0, this.cursorIndex) + this.text.substr(end, null));
        this.selectionRange = null;
        return true;
    }

    public function setState(h: { var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; }): Void {
        this.set_text(h.t);
        this.cursorIndex = h.c;
        this.selectionRange = h.sel;
        if (this.selectionRange != null) {
            this.cursorIndex = this.selectionRange.start + this.selectionRange.length;
        }
    }

    public function curHistoryState(): { var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; } {
        var var6: { var length: Int; var start: Int; };
        var var1: { var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; } = cast {};
        var1.t = this.text;
        var1.c = this.cursorIndex;
        if (this.selectionRange == null) {
            var6 = null;
        } else {
            var6 = { start: this.selectionRange.start, length: this.selectionRange.length };
        }
        var1.sel = var6;
        return var1;
    }

    public function beforeChange(): Void {
        var t: Float = Sys.time();
        var var3: Float = t - this.lastChange;
        if (var3 < 1.0) {
            this.lastChange = t;
            return;
        }
        this.lastChange = t;
        this.undo.push(this.curHistoryState());
        this.redo = ([] : Array<{ var c: Int; var sel: { var length: Int; var start: Int; }; var t: String; }>);
        while (true) {
            if (this.maxHistorySize >= this.undo.length) {
                break;
            }
            this.undo.shift();
        }
    }

    public override function set_text(t: String): String {
        super.set_text(t);
        var cursorIndex2: Int = this.cursorIndex;
        if (this.text.length < cursorIndex2) {
            this.cursorIndex = this.text.length;
        }
        return t;
    }

    public override function set_font(f: h2d.Font): h2d.Font {
        super.set_font(f);
        this.cursorTile = h2d.Tile.fromColor(16777215, 1, this.font.size, null, null);
        this.cursorTile.dy = 2;
        this.selectionTile = h2d.Tile.fromColor(3381759, 0, this.font.lineHeight, null, null);
        return f;
    }

    public override function initGlyphs(text: String, rebuild: Bool = true, handleAlign: Bool = true, lines: Array<Int>): Void {
        super.initGlyphs(text, rebuild, handleAlign, lines);
        if (rebuild) {
            this.calcWidth += this.cursorTile.width;
            if (this.inputWidth != null && cast(this.inputWidth, Int) < this.calcWidth) {
                this.calcWidth = cast(this.inputWidth, Int);
            }
        }
    }

    public function textPos(x: Float, y: Float): Int {
        var var15: Float;
        x += this.scrollX;
        var pos: Int = 0;
        while (pos < this.text.length) {
            var substr2: String = this.text.substr(0, pos + 1);
            var calcTextWidth2: Int = super.calcTextWidth(substr2);
            var15 = calcTextWidth2;
            if (x < var15) {
                break;
            }
            pos++;
        }
        return pos;
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        var var2: Float;
        if (this.inputWidth != null) {
            var2 = cast(this.inputWidth, Int);
        } else {
            if (this.maxWidth != null) {
                var2 = Math.ceil(cast(this.maxWidth, Float));
            } else {
                var2 = super.get_textWidth();
            }
        }
        this.interactive.width = var2;
        this.interactive.height = this.font.lineHeight;
        super.sync(ctx);
    }

    public override function draw(ctx: h2d.RenderContext): Void {
        var var5: hl.Ref<Float>;
        var var7: Float;
        var cursorTile2: h2d.Tile;
        var cursorTile3: h2d.Tile;
        if (this.inputWidth != null) {
            var inputWidth2: Null<Int> = this.inputWidth;
            if (inputWidth2 == null) {
                var5 = null;
            } else {
                var7 = cast(inputWidth2, Int);
                var5 = new hl.Ref(var7);
            }
            var h: h2d.col.Point = super.localToGlobal(new h2d.col.Point(inputWidth2, this.font.lineHeight));
            ctx.setRenderZone(this.absX, this.absY, h.x - this.absX, h.y - this.absY);
        }
        if (this.cursorIndex >= 0 && (this.text != this.cursorText || this.cursorIndex != this.cursorXIndex)) {
            var cursorIndex2: Int = this.cursorIndex;
            if (this.text.length < cursorIndex2) {
                this.cursorIndex = this.text.length;
            }
            this.cursorText = this.text;
            this.cursorXIndex = this.cursorIndex;
            this.cursorX = super.calcTextWidth(this.text.substr(0, this.cursorIndex));
            if (this.inputWidth != null && this.cursorX - this.scrollX >= cast(this.inputWidth, Int)) {
                this.scrollX = this.cursorX - (cast(this.inputWidth, Int) : Int) + 1;
            } else {
                if (this.cursorX < this.scrollX) {
                    this.scrollX = this.cursorX;
                }
            }
        }
        this.absX -= this.scrollX * this.matA;
        this.absY -= this.scrollX * this.matC;
        if (this.selectionRange != null) {
            if (this.selectionSize == 0) {
                this.selectionPos = super.calcTextWidth(this.text.substr(0, this.selectionRange.start));
                this.selectionSize = super.calcTextWidth(this.text.substr(this.selectionRange.start, this.selectionRange.length));
                if (this.selectionRange.start + this.selectionRange.length == this.text.length) {
                    this.selectionSize += this.cursorTile.width;
                }
            }
            var selectionTile2: h2d.Tile = this.selectionTile;
            selectionTile2.dx += this.selectionPos;
            var selectionTile3: h2d.Tile = this.selectionTile;
            selectionTile3.width += this.selectionSize;
            super.emitTile(ctx, this.selectionTile);
            var selectionTile4: h2d.Tile = this.selectionTile;
            selectionTile4.dx -= this.selectionPos;
            var selectionTile5: h2d.Tile = this.selectionTile;
            selectionTile5.width -= this.selectionSize;
        }
        super.draw(ctx);
        this.absX += this.scrollX * this.matA;
        this.absY += this.scrollX * this.matC;
        if (this.cursorIndex >= 0) {
            this.cursorBlink += ctx.elapsedTime;
            if (this.cursorBlink % (this.cursorBlinkTime * 2.0) < this.cursorBlinkTime) {
                cursorTile2 = this.cursorTile;
                cursorTile2.dx += this.cursorX - this.scrollX;
                super.emitTile(ctx, this.cursorTile);
                cursorTile3 = this.cursorTile;
                cursorTile3.dx -= this.cursorX - this.scrollX;
            }
        }
        if (this.inputWidth != null) {
            ctx.hasRenderZone = false;
            ctx.engine.setRenderZone();
        }
    }

    public function focus(): Void {
        this.interactive.focus();
        this.cursorBlink = 0.0;
        this.selectionRange = null;
        this.cursorIndex = this.text.length;
        this.onFocus(null);
    }

    public function hasFocus(): Bool {
        return this.interactive.hasFocus();
    }

    public override function drawRec(ctx: h2d.RenderContext): Void {
        var old: Bool = this.interactive.visible;
        this.interactive.set_visible(false);
        this.interactive.draw(ctx);
        super.drawRec(ctx);
        this.interactive.set_visible(true);
    }

    public dynamic function onChange(): Void {
    }

    public dynamic function onFocusLost(e: hxd.Event): Void {
    }

    public dynamic function onFocus(e: hxd.Event): Void {
    }

    public dynamic function onTextInput(e: hxd.Event): Void {
    }

    public dynamic function onKeyUp(e: hxd.Event): Void {
    }

    public dynamic function onKeyDown(e: hxd.Event): Void {
    }

    public dynamic function onRelease(e: hxd.Event): Void {
    }

    public dynamic function onPush(e: hxd.Event): Void {
    }

    public dynamic function onClick(e: hxd.Event): Void {
    }

    public dynamic function onMove(e: hxd.Event): Void {
    }

    public dynamic function onOver(e: hxd.Event): Void {
    }

    public dynamic function onOut(e: hxd.Event): Void {
    }

    public static function __anon_30523(arg0: __ClosureCtx_15836, startIndex: hxd.Event): Void {
        (switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, __param, _): __param; }).x = startIndex.relX;
        (switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, __param, _): __param; }).y = startIndex.relY;
        (switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).globalToLocal((switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, __param, _): __param; }));
        var index: Int = (switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).textPos((switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, __param, _): __param; }).x, (switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, __param, _): __param; }).y);
        if (index == (switch (arg0) { case __ClosureCtx_15836.Ctx(_, __param, _, _): __param; })) {
            (switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).selectionRange = null;
        } else {
            if (index < (switch (arg0) { case __ClosureCtx_15836.Ctx(_, __param, _, _): __param; })) {
                (switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).selectionRange = { start: index, length: (switch (arg0) { case __ClosureCtx_15836.Ctx(_, __param, _, _): __param; }) - index };
            } else {
                (switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).selectionRange = { start: (switch (arg0) { case __ClosureCtx_15836.Ctx(_, __param, _, _): __param; }), length: index - (switch (arg0) { case __ClosureCtx_15836.Ctx(_, __param, _, _): __param; }) };
            }
        }
        (switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).selectionSize = 0;
        (switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).cursorIndex = index;
        if (startIndex.kind != hxd.EventKind.ERelease) {
            if ((switch (arg0) { case __ClosureCtx_15836.Ctx(__param, _, _, _): __param; }).getScene() != (switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, _, __param): __param; })) {
                (switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, _, __param): __param; }).stopDrag();
            }
        } else {
            (switch (arg0) { case __ClosureCtx_15836.Ctx(_, _, _, __param): __param; }).stopDrag();
        }
    }
}
