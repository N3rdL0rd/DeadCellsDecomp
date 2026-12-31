// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.RoomNode;
import level.RoomTemplate;
import level.gen.MapGenerator;
import libs.Rand;

class TumulusMapGenerator extends MapGenerator {
    public function new(ldat: Rows.LevelRow2, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, loadingTick: (Void -> Void)) {
        super(ldat, root, rnd, res, loadingTick);
    }

    public override function getTemplates(node: RoomNode, altKind: String): Array<RoomTemplate> {
        var validTemplates: Array<RoomTemplate> = super.getTemplates(node, altKind);
        if (node.group == 93 || node.group == 92 || node.group == 94 || node.group == 86 || node.group == 87) {
            var predicate: (({ @:optional var flip: Null<Bool>; }) -> Bool) = (roomTemplate) -> roomTemplate.flip == node.genData.shouldBeFlipped;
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
