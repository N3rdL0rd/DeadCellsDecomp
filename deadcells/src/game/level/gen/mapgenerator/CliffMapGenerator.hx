// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.LinkConstraint;
import level.RoomNode;
import level.RoomTemplate.RoomTemplateLink;
import level.gen.MapGenerator;
import libs.Rand;
import libs.misc.Lib;

class CliffMapGenerator extends MapGenerator {
    public function new(ldat: Rows.LevelRow2, root: RoomNode, rnd: Rand, res: { var maps: Array<{ var lastError: RoomNode; var placed: Array<DynElem>; var rects: haxe.ds.List<Dynamic>; var root: RoomNode; var score: Int; var tplRepeat: Int; var valid: Bool; }>; var score: Int; var stack: Array<RoomNode>; var tplRepeat: Int; var valid: Bool; }, loadingTick: (Void -> Void)) {
        super(ldat, root, rnd, res, loadingTick);
    }

    public override function setTemplatesScore(validTemplates: Array<{ var cx: Int; var cy: Int; var lnk: RoomTemplateLink; var score: Int; var tpl: RoomTemplate; var useCount: Int; }>, context: { var childRoom: RoomNode; var indexChild: Int; var parentLink: RoomTemplateLink; var parentRoom: RoomNode; }): Void {
        if (!cast(context.childRoom.genData.isCliffPath, Bool)) {
            super.setTemplatesScore(validTemplates, context);
        } else {
            Lib.shuffleArray((cast validTemplates : Array<Dynamic>), this.rnd.random);
            for (vtpl in validTemplates) {
                var xMin2: Int;
                xMin2 = this.xMin;
                var vtplCx: Int;
                vtplCx = vtpl.cx;
                var vxMin: Int = (xMin2 < vtplCx ? xMin2 : vtplCx);
                var xMax2: Int;
                xMax2 = this.xMax;
                var var31: Int;
                var31 = vtpl.cx + vtpl.tpl.wid;
                var vxMax: Int = (var31 < xMax2 ? xMax2 : var31);
                var width: Int;
                width = (vxMax - vxMin > 90 ? vxMax - vxMin : 90);
                if (context.childRoom.parentLinkConstraint == LinkConstraint.LeftOnly) {
                    vtpl.score += width * 10;
                } else {
                    if (context.childRoom.parentLinkConstraint == LinkConstraint.RightOnly) {
                        vtpl.score -= width * 10;
                    }
                }
                vtpl.score -= (vtpl.useCount : Int) * 200;
            }
        }
    }
}
