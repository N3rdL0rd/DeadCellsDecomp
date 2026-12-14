// This file has been completely decompiled.
package ui.debug;

class DebugThresholdValueText {
    public static var UINT_MAX_VALUE: Int = 999999999;
    public static var DEFAULT_COLOR: Int = 8453888;

    public var root: h2d.Flow;
    public var prefixText: h2d.Text;
    public var suffixText: h2d.Text;
    public var text: h2d.Text;
    public var colorByThreshold: haxe.ds.IntMap<Int>;
    public var value: Int;
    public var color: Int;

    public function new(font: h2d.Font, colorByThreshold: haxe.ds.IntMap<Int>, prefix: String, suffix: String, parent: h2d.Object<Dynamic>) {
        this.root = new h2d.Flow(parent);
        this.root.set_verticalAlign(h2d.FlowAlign.Top);
        this.root.set_verticalSpacing(6);
        this.root.set_paddingTop(2);
        this.root.set_paddingRight(2);
        if (prefix != null) {
            this.prefixText = new h2d.Text(font, this.root);
            this.prefixText.set_text(prefix);
            this.prefixText.set_textColor(ui.debug.DebugThresholdValue.DebugThresholdValueText.DEFAULT_COLOR);
        }
        this.text = new h2d.Text(font, this.root);
        if (suffix != null) {
            this.suffixText = new h2d.Text(font, this.root);
            this.suffixText.set_text(suffix);
            this.suffixText.set_textColor(ui.debug.DebugThresholdValue.DebugThresholdValueText.DEFAULT_COLOR);
        }
        this.colorByThreshold = colorByThreshold;
        this.value = -1;
        this.color = 0;
        this.addUpperBoundValue();
    }

    public function updateValue(newValue: Int): Void {
        if (newValue == this.value) {
            return;
        }
        this.value = newValue;
        this.updateColor();
        this.updateText();
    }

    public function updateColor(): Void {
        var thresholdValue: Int;
        var minValue: Int = ui.debug.DebugThresholdValue.DebugThresholdValueText.UINT_MAX_VALUE;
        var mapKeyValueIterator: { function hasNext(): Bool; function next(): { var key: Int; var value: Int; }; } = new haxe.iterators.MapKeyValueIterator<Dynamic, Dynamic>(this.colorByThreshold);
        while (mapKeyValueIterator.hasNext()) {
            var next2: { var key: Int; var value: Int; } = mapKeyValueIterator.next();
            thresholdValue = next2.key;
            var colorKey: Int = next2.value;
            if (this.value < thresholdValue && (minValue : UInt) >= (thresholdValue : UInt)) {
                this.color = colorKey;
                minValue = thresholdValue;
            }
        }
    }

    public function addUpperBoundValue(): Void {
        var thresholdValue: Int;
        var maxValue: Int = 0;
        var maxColor: Int = 0;
        var mapKeyValueIterator: { function hasNext(): Bool; function next(): { var key: Int; var value: Int; }; } = new haxe.iterators.MapKeyValueIterator<Dynamic, Dynamic>(this.colorByThreshold);
        while (mapKeyValueIterator.hasNext()) {
            var next2: { var key: Int; var value: Int; } = mapKeyValueIterator.next();
            thresholdValue = next2.key;
            var colorKey: Int = next2.value;
            if ((maxValue : UInt) < (thresholdValue : UInt)) {
                maxValue = thresholdValue;
                maxColor = colorKey;
            }
        }
        this.colorByThreshold.set(ui.debug.DebugThresholdValue.DebugThresholdValueText.UINT_MAX_VALUE, maxColor);
    }

    public function updateText(): Void {
        var var3: String;
        this.text.set_textColor(this.color);
        var text2: h2d.Text = this.text;
        if (this.value > 1000) {
            var3 = tool.utils.StringUtils.toHumanReadableSize(this.value);
        } else {
            var3 = Std.string(this.value);
        }
        text2.set_text(var3);
    }
}
