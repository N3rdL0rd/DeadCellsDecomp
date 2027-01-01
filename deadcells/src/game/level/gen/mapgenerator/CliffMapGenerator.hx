// This file has been completely decompiled.
package level.gen.mapgenerator;

import level.LinkConstraint;
import level.RoomNode;
import level.RoomTemplate.RoomTemplateLink;
import level.gen.MapGenerator;
import libs.Rand;
import libs.misc.Lib;
import level.LevelGen.GenerationResult;

class CliffMapGenerator extends MapGenerator {
    public function new(ldat: Data.Level, root: RoomNode, rnd: Rand, res: GenerationResult, loadingTick: (Void -> Void)) {
        super(ldat, root, rnd, res, loadingTick);
    }

    public override function setTemplatesScore(validTemplates: Array<TemplateCandidate>, context: TemplateContext): Void {
        if (!cast(context.childRoom.genData.isCliffPath, Bool)) {
            super.setTemplatesScore(validTemplates, context);
        } else {
            Lib.shuffleArray((cast validTemplates : Array<Dynamic>), this.rnd.random);
            for (vtpl in validTemplates) {
                var xMin: Int;
                xMin = this.xMin;
                var vxMin: Int = (xMin < vtpl.cx ? xMin : vtpl.cx);
                var xMax: Int;
                xMax = this.xMax;
                var n: Int = vtpl.cx + vtpl.tpl.wid;
                var vxMax: Int = (n < xMax ? xMax : n);
                var width: Int = (vxMax - vxMin > 90 ? vxMax - vxMin : 90);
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
