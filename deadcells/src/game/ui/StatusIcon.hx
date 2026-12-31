// This file has been completely decompiled.
package ui;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.SpritePivot;

class StatusIcon {
    public var icon: HSpriteBE;
    public var blinkCpt: Float;
    public var alpha: Float;
    public var visible: Bool;

    public function new(i: HSpriteBE) {
        this.icon = i;
        this.blinkCpt = 0.0;
        this.alpha = 1.0;
        var icon2: HSpriteBE = this.icon;
        if (icon2._animManager == null) {
            icon2._animManager = new AnimManager(icon2);
            if (icon2.batch != null) {
                icon2.batch.hasUpdate = true;
            }
            if (icon2.onAnimManAlloc != null) {
                icon2.onAnimManAlloc(icon2._animManager);
            }
        }
        var animManager: AnimManager = icon2._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 0.2;
        }
        var icon3: HSpriteBE = this.icon;
        var pivot: SpritePivot = icon3.pivot;
        pivot.centerFactorX = 0.5;
        pivot.centerFactorY = 0.5;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        icon3.updateTile();
        this.set_visible(true);
    }

    public function get_game(): pr.Game {
        return pr.Game.ME;
    }

    public function dispose(): Void {
        this.icon.remove();
        this.icon = null;
    }

    public function set_x(v: Float): Float {
        this.icon.x = v;
        return v;
    }

    public function set_y(v: Float): Float {
        this.icon.y = v;
        return v;
    }

    public function set_visible(v: Bool): Bool {
        this.visible = v;
        this.icon.visible = v;
        return v;
    }

    public function update(dt: Float): Void {
        if (this.get_game().hasCinematic()) {
            this.icon.visible = false;
            return;
        }
        this.icon.visible = this.visible;
        this.icon.a = this.alpha;
        if (this.needToBlink()) {
            this.blinkCpt -= dt;
            if (this.blinkCpt <= 0.0) {
                var icon3: HSpriteBE;
                icon3 = this.icon;
                if (icon3.r == 1.0 && icon3.g == 1.0 && icon3.b == 1.0) {
                    this.blinkCpt = 3.5999999999999996;
                    this.icon.r = 1000.0;
                    this.icon.g = 0.0;
                    this.icon.b = 0.0;
                } else {
                    this.blinkCpt = 6.0;
                    var icon2: HSpriteBE;
                    icon2 = this.icon;
                    icon2.r = icon2.g = icon2.b = 1.0;
                }
            }
        }
    }

    public dynamic function needToBlink(): Bool {
        return false;
    }
}
