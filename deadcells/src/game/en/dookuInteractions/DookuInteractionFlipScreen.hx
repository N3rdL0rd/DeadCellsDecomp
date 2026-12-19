// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.data.GetText;

class DookuInteractionFlipScreen extends en.dookuInteractions.DookuInteraction {
    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "FlipScreen";
        this.ID = 8;
    }

    public override function initTexts(): Void {
        var var2: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        var2[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_FLIPSCREEN_01", null);
        var langT2: GetText = Lang.t;
        var2[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_FLIPSCREEN_02", null);
        var langT3: GetText = Lang.t;
        var2[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_FLIPSCREEN_03", null);
        var langT4: GetText = Lang.t;
        var2[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_FLIPSCREEN_04", null);
        var langT5: GetText = Lang.t;
        var2[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_FLIPSCREEN_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(var2);
    }

    public override function canTrigger(): Bool {
        var var4: Bool;
        if (super.canTrigger() && this.parent.hero != null) {
            var parentHero: en.Hero = this.parent.hero;
            var var5: Room;
            if (parentHero._level == null) {
                var5 = null;
            } else {
                var var7: LevelMap;
                if (parentHero._level == null) {
                    var7 = null;
                } else {
                    var7 = parentHero._level.map;
                }
                var5 = var7.getRoomAt(parentHero.cx, parentHero.cy);
            }
            var4 = var5 != null;
        } else {
            var4 = false;
        }
        var var20: Room;
        if (var4) {
            var parentHero2: en.Hero = this.parent.hero;
            if (parentHero2._level == null) {
                var20 = null;
            } else {
                var var22: LevelMap;
                if (parentHero2._level == null) {
                    var22 = null;
                } else {
                    var22 = parentHero2._level.map;
                }
                var20 = var22.getRoomAt(parentHero2.cx, parentHero2.cy);
            }
        } else {
            return false;
        }
        return var20.rType == "Combat";
    }

    public override function dynOnExecute(): Void {
        this.parent._level.scroller.flipY = true;
        this.parent.delayer.addS(null, () -> this.parent._level.scroller.flipY = false, cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.duration, Float));
    }
}
