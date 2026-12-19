// This file has been completely decompiled.
package en.dookuInteractions;

import libs.data.GetText;
class DookuInteractionCurseFood extends en.dookuInteractions.DookuInteraction {
    public var possibleFoods: Array<en.inter.ItemDrop>;
    public var food: en.inter.ItemDrop;

    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "CurseFood";
        this.ID = 3;
    }

    public override function initTexts(): Void {
        var var2: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        var2[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_CURSEFOOD_01", null);
        var langT2: GetText = Lang.t;
        var2[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_CURSEFOOD_02", null);
        var langT3: GetText = Lang.t;
        var2[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_CURSEFOOD_03", null);
        var langT4: GetText = Lang.t;
        var2[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_CURSEFOOD_04", null);
        var langT5: GetText = Lang.t;
        var2[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_CURSEFOOD_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(var2);
    }

    public override function canTrigger(): Bool {
        var var1: Array<en.inter.ItemDrop> = ([] : Array<en.inter.ItemDrop>);
        for (var12 in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            if (var12.item.isHealing() && var12.isOnScreen && !var12.item.hasAffix("InfectedFood")) {
                var1.push(var12);
            }
        }
        this.possibleFoods = var1;
        return super.canTrigger() && this.possibleFoods.length > 0;
    }

    public override function onStartup(): Void {
        this.food = this.getRandomFood();
        if (this.food == null) {
            super.disable();
            return;
        }
        this.food.pickLocked = true;
    }

    public override function dynOnExecute(): Void {
        if (this.food == null) {
            super.disable();
            return;
        }
        this.food.pickLocked = false;
        this.food.item.addAffix("CursedFood", true);
        this.food.updateAffixIcon();
        var food3: en.inter.ItemDrop = this.food;
        var food2: en.inter.ItemDrop = this.food;
        this.parent._level.fx.shockwave((food3.cx + food3.xr) * 24.0, (food2.cy + food2.yr) * 24.0 - food2.hei * 0.5, cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.radius, Float));
    }

    public function getRandomFood(): en.inter.ItemDrop {
        var dh: tool.DecisionHelper = new tool.DecisionHelper((cast this.possibleFoods : Array<Dynamic>));
        var dhElementsCount: Int = dh.elementsCount;
        for (var8 in 0...dhElementsCount) {
            if (!dh.all[var8].out) {
                var var31: tool.DecisionHelper.DecisionElement;
                var31 = dh.all[var8];
                var score2: Float;
                score2 = var31.score;
                var item2: en.inter.ItemDrop;
                item2 = dh.all[var8].item;
                var parentHero: en.Hero;
                parentHero = this.parent.hero;
                var var20: Float;
                if (parentHero == null) {
                    var20 = 99999.0;
                } else {
                    var var42: Float;
                    var42 = (item2.cx + item2.xr) * 24.0;
                    var var50: Float;
                    var50 = (item2.cy + item2.yr) * 24.0 - item2.hei * 0.5;
                    var var56: Float;
                    var56 = (parentHero.cx + parentHero.xr) * 24.0;
                    var var64: Float;
                    var64 = (parentHero.cy + parentHero.yr) * 24.0 - parentHero.hei * 0.5;
                    var20 = Math.sqrt((var42 - var56) * (var42 - var56) + (var50 - var64) * (var50 - var64));
                }
                var31.score = score2 + -var20;
            }
        }
        return dh.getBest();
    }

    public override function getDookuPos(): h2d.col.IPoint {
        if (this.food == null) {
            return super.getDookuPos();
        }
        return super.getPlatformPointNextToTarget(this.food);
    }

    public override function getDookuDir(): Int {
        if (this.food == null) {
            return super.getDookuDir();
        }
        var parent2: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var food2: en.inter.ItemDrop = this.food;
        if (food2 == null) {
            return parent2.dir;
        }
        var dookuX = (parent2.cx + parent2.xr) * 24.0;
        return (food2.cx + food2.xr) * 24.0 < dookuX ? -1 : 1;
    }
}
