// This file has been completely decompiled.
package en;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
class CultistStatue extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(CultistStatue);
    public static var __eclids: Array<Int> = [19478, 38538];

    public var lock: Bool;

    public function new(level_: pr.Level, x: Int, y: Int) {
        super(level_, x, y);
        super.disableAllPhysics();
        this.lock = true;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/CultistStatue.atlas");
        var var6: Int = Const.DP_ROOM_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "Lock", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/CultistStatue0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        var loop2: AnimManager = this.spr.get_anim().play("Lock", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 1.0;
        }
    }

    public function open(speed: Null<Int> = 1): Void {
        this.lock = false;
        var play2: AnimManager = this.spr.get_anim().play("Unlock", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = cast(speed, Int);
        }
        play2.stopOnLastFrame();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.lock) {
            var var8: AnimInstance = this.spr.get_anim().stack[0];
            if (var8 != null) {
                var group2: String;
                group2 = this.spr.get_anim().stack[0].group;
                if (group2 == "Lock") {
                    this.open(30);
                }
            }
        }
    }

    public override function getCLID(): Int {
        return CultistStatue.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return CultistStatue.__eclids;
    }
}
