// This file has been completely decompiled.
package en;

import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib.LibGroup;

class CollectorCorpse extends Entity {
    @:generated public static var __eclids: Array<Int> = [36999, 38538];

    public function new(lvl: pr.Level, cx: Int, cy: Int, dir: Int) {
        super(lvl, cx, cy);
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var infos: Rows.MobRow = Data.mob.byId.get("Collector");
        super.initSprite(Assets.lib.get("atlas/observatoryBoss.atlas"), "lethalHit", 0.5, 0.5, null, null, null, null);
        var spr: libs.heaps.slib.HSprite = this.spr;
        var atlas = Assets.lib.get("atlas/observatoryBoss.atlas");
        spr.setFrame((atlas.groups.get("lethalHit") : LibGroup).anim.length - 1);
        super.setNormal(this.spr, ImageExtender.toNormalMap((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/observatoryBoss0_n.png", hxd.res.Image); }) : hxd.res.Image)), null, null);
        super.setGlowColor(cast(infos.glowInnerColor, Int), infos.glowOuterColor, null, this.spr);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CollectorCorpse.__eclids;
    }
}
