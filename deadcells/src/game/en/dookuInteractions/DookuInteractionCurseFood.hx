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
        nativeArray[0] = langT._("DLCP_DOOKU_INTERACTION_CURSEFOOD_01");
        var langT2: GetText = Lang.t;
        nativeArray[1] = langT2._("DLCP_DOOKU_INTERACTION_CURSEFOOD_02");
        var langT3: GetText = Lang.t;
        nativeArray[2] = langT3._("DLCP_DOOKU_INTERACTION_CURSEFOOD_03");
        var langT4: GetText = Lang.t;
        nativeArray[3] = langT4._("DLCP_DOOKU_INTERACTION_CURSEFOOD_04");
        var langT5: GetText = Lang.t;
        nativeArray[4] = langT5._("DLCP_DOOKU_INTERACTION_CURSEFOOD_05");
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var possibleFoods: Array<en.inter.ItemDrop> = ([] : Array<en.inter.ItemDrop>);
        for (item in this.parent._level.getEntities(en.inter.ItemDrop)) {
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
        this.parent._level.fx.shockwave(this.food.getFootX(), this.food.getCenterY(), cast(Data.dookuInteraction.byId.get(this.type).props.radius, Float));
    }

    public function getRandomFood(): en.inter.ItemDrop {
        var dh: tool.DecisionHelper<en.inter.ItemDrop> = new tool.DecisionHelper<en.inter.ItemDrop>((cast this.possibleFoods : Array<en.inter.ItemDrop>));
        dh.score(function(element) {
            var parentHero: en.Hero = this.parent.hero;
            var dist: Float;
            if (parentHero == null) {
                dist = 99999.0;
            } else {
                var elementX: Float = element.getFootX();
                var elementCenterY: Float = element.getCenterY();
                var parentHeroX: Float = parentHero.getFootX();
                var parentHeroCenterY: Float = parentHero.getCenterY();
                dist = Math.sqrt((elementX - parentHeroX) * (elementX - parentHeroX) + (elementCenterY - parentHeroCenterY) * (elementCenterY - parentHeroCenterY));
            }
            return -dist;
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
        var dookuX = parent.getFootX();
        return food.getFootX() < dookuX ? -1 : 1;
    }
}
