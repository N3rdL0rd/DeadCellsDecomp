// This file has been completely decompiled.
package en.dookuInteractions;

import level.LevelMap;
import level.Room;
import libs.Delayer;
import libs.data.GetText;

class DookuInteractionSpawnBats extends en.dookuInteractions.DookuInteraction {
    public function new(parent: en.dookuInteractions.DookuInteractionsManager) {
        super(parent);
        this.type = "SpawnBats";
        this.ID = 2;
    }

    public override function initTexts(): Void {
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "DLCP_DOOKU_INTERACTION_SPAWNBATS_01", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "DLCP_DOOKU_INTERACTION_SPAWNBATS_02", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "DLCP_DOOKU_INTERACTION_SPAWNBATS_03", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "DLCP_DOOKU_INTERACTION_SPAWNBATS_04", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "DLCP_DOOKU_INTERACTION_SPAWNBATS_05", null);
        this.textsToSay = cast hl.types.ArrayObj.alloc(nativeArray);
    }

    public override function canTrigger(): Bool {
        var flag: Bool;
        if (super.canTrigger() && this.parent.hero != null) {
            var parentHero: en.Hero = this.parent.hero;
            var roomAt: Room;
            if (parentHero._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (parentHero._level == null ? null : parentHero._level.map);
                roomAt = levelMap.getRoomAt(parentHero.cx, parentHero.cy);
            }
            flag = roomAt != null;
        } else {
            flag = false;
        }
        var roomAt2: Room;
        if (flag) {
            var parentHero2: en.Hero = this.parent.hero;
            if (parentHero2._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (parentHero2._level == null ? null : parentHero2._level.map);
                roomAt2 = levelMap2.getRoomAt(parentHero2.cx, parentHero2.cy);
            }
        } else {
            return false;
        }
        return roomAt2.rType == "Combat";
    }

    public override function dynOnExecute(): Void {
        var dmgTier: Int = this.parent._level.map.mobDmgTier;
        var lifeTier: Int = this.parent._level.map.mobLifeTier;
        var cx: Int = Std.int(this.parent.cx + cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.offsetCx, Float) * this.parent.dir);
        var cy: Int = Std.int(this.parent.cy + cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.offsetCy, Float));
        var propsCount: Null<Int> = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.count;
        for (i in 0...cast(propsCount, Int)) {
            var parentDelayer: Delayer;
            parentDelayer = this.parent.delayer;
            parentDelayer.addS(null, () -> {
        var bat: en.Mob = en.Mob.create("BatDasherPurple", this.parent._level, cx, cy, dmgTier, lifeTier);
        bat.setPosCase(cx, cy, null, null);
        var value: Float = cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.bumpX, Float) * this.parent.dir;
        var value2: Float = -cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.bumpY, Float);
        var propsBumpY: Float = cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.bumpY, Float);
        bat.bump(value, value2 + Math.random() * (propsBumpY - value2), null);
    }, cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.delay, Float) * i);
        }
    }
}
