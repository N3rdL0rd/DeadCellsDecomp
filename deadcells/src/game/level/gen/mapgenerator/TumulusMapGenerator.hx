// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.RoomNode;
import level.RoomTemplate;
import level.gen.MapGenerator;
import libs.Rand;
import level.LevelGen.GenerationResult;

typedef TemplateFilter = {
    @:optional var flip: Null<Bool>;
}

class TumulusMapGenerator extends MapGenerator {
    public function new(ldat: Data.Level, root: RoomNode, rnd: Rand, res: GenerationResult, loadingTick: (Void -> Void)) {
        super(ldat, root, rnd, res, loadingTick);
    }

    public override function getTemplates(node: RoomNode, altKind: String): Array<RoomTemplate> {
        var validTemplates: Array<RoomTemplate> = super.getTemplates(node, altKind);
        if (node.group == 93 || node.group == 92 || node.group == 94 || node.group == 86 || node.group == 87) {
            var predicate: ((TemplateFilter) -> Bool) = (roomTemplate) -> roomTemplate.flip == node.genData.shouldBeFlipped;
            var roomTemplates: Array<RoomTemplate> = ([] : Array<RoomTemplate>);
            for (validTemplate in validTemplates) {
                if (predicate(validTemplate)) {
                    roomTemplates.push(validTemplate);
                }
            }
            validTemplates = roomTemplates;
        }
        return validTemplates;
    }
}
