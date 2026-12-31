// This file has been completely decompiled.
package ui;

import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Process;
import ui.Text;

class PopText extends Process {
    public var text: Text;
    public var level: pr.Level;
    public var tracked: Entity;
    public var isTracked: Bool;
    public var startIGX: Float;
    public var startIGY: Float;

    public function new(e: Entity, str: String, col: Int, textIdx: Int, isTracked: Bool) {
        super(e._level);
        this.level = e._level;
        this.level.uiProcesses.push(this);
        this.tracked = e;
        this.isTracked = isTracked;
        super.createRootInLayers(this.level.root, Const.ROOT_DP_CTX_UI);
        this.startIGX = this.tracked.get_headX();
        this.startIGY = this.tracked.get_headY();
        this.text = new Text(this.root, true, null);
        this.text.set_textAlign(h2d.Text.Align.Center);
        this.text.set_text(str);
        this.text.set_textColor(col);
        var tw2: Tweenie = this.tw;
        var textX: Float = this.text.x;
        var pixelScale: Float = this.get_pixelScale();
        var value: Float = if (textIdx == 0) 0.0 else if (textIdx == 1) -15.0 else 15.0;
        var toX: Float = textX + Std.int(pixelScale * value);
        tw2.createMs(this.text.x, toX, 200.0);
        var tw3: Tweenie = this.tw;
        var textY: Float = this.text.y;
        var value2: Float = (25 + Std.random(11)) * this.get_pixelScale();
        var toY: Float = textY - Std.int(value2);

        tw3.createMs(this.text.y, toY, 200.0);

        this.tw.createMs(this.text.alpha, 1200 + str.length * 50|1>0.0, 500).end(this.destroy);
        if (this.level.isBlur) {
            super.blur();
        }
    }

    public override function onResize(): Void {
        super.onResize();
        this.text.onResize();
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.level.uiProcesses.remove(this);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var root: h2d.Layers = this.root;
        var toGlobalX2: Float = this.tracked._level.toGlobalX(this.isTracked ? this.tracked.get_headX() : this.startIGX);
        var toGlobalY2: Float = this.tracked._level.toGlobalY(this.isTracked ? this.tracked.get_headY() : this.startIGY);
        root.x = toGlobalX2;
        root.y = toGlobalY2;
    }
}
