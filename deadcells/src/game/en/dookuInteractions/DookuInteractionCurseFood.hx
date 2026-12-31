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
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_CURSEFOOD_01", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_CURSEFOOD_02", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_CURSEFOOD_03", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_CURSEFOOD_04", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_CURSEFOOD_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var possibleFoods: Array<en.inter.ItemDrop> = ([] : Array<en.inter.ItemDrop>);
        for (item in (cast pr.Level.inlineL41(this.parent._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            if (item.item.isHealing() && item.isOnScreen && !item.item.hasAffix("InfectedFood")) {
                possibleFoods.push(item);
            }
        }
        this.possibleFoods = possibleFoods;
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
        this.parent._level.fx.shockwave((food3.cx + food3.xr) * 24.0, (food2.cy + food2.yr) * 24.0 - food2.hei * 0.5, cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.radius, Float));
    }

    public function getRandomFood(): en.inter.ItemDrop {
        var dh: tool.DecisionHelper<en.inter.ItemDrop> = new tool.DecisionHelper<en.inter.ItemDrop>((cast this.possibleFoods : Array<en.inter.ItemDrop>));
        dh.score(function(element) {
            var parentHero: en.Hero = this.parent.hero;
            var value: Float;
            if (parentHero == null) {
                value = 99999.0;
            } else {
                var value2: Float = (element.cx + element.xr) * 24.0;
                var value3: Float = (element.cy + element.yr) * 24.0 - element.hei * 0.5;
                var value4: Float = (parentHero.cx + parentHero.xr) * 24.0;
                var value5: Float = (parentHero.cy + parentHero.yr) * 24.0 - parentHero.hei * 0.5;
                value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
            }
            return -value;
        });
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
        var parent: en.dookuInteractions.DookuInteractionsManager = this.parent;
        var food: en.inter.ItemDrop = this.food;
        if (food == null) {
            return parent.dir;
        }
        var dookuX = (parent.cx + parent.xr) * 24.0;
        return (food.cx + food.xr) * 24.0 < dookuX ? -1 : 1;
    }
}
