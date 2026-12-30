// This file has been completely decompiled.
package en;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;

class DookuBatManager extends Entity {
    @:generated public static var __eclids: Array<Int> = [10412, 38538];

    @:s public var hero: en.Hero;
    public var batBatch: HSpriteBatch;
    public var POOL: Array<en.bu.DookuBatBullet>;
    public var CURIDX: Int = 0;
    public var SIZE: Int = 400;

    public function new(lvl: pr.Level) {
        super(lvl, 1, 1);
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        super.cancelVelocities();
        super.disableAllPhysics();
        this.visible = false;
        this.colLayer = 0;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function init(): Void {
        if (this.batBatch != null) {
            var batBatch2: HSpriteBatch = this.batBatch;
            if (batBatch2 != null && batBatch2.parent != null) {
                batBatch2.parent.removeChild(batBatch2);
            }
        }
        super.init();
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.batBatch = new HSpriteBatch(assetsFx.pages[0], null);
        this.batBatch.hasRotationScale = true;
        this._level.scroller.addChildAt(this.batBatch, Const.DP_FOREGROUND);
        this.initBatPool();
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function initBatPool(): Void {
        var var1: Int = this.SIZE;
        var var3: Array<en.bu.DookuBatBullet> = ([] : Array<en.bu.DookuBatBullet>);
        if (var1 > 0) {
            var3[var1 - 1] = cast null;
        }
        this.POOL = var3;
        var var19: Int = this.SIZE;
        for (i in 0...var19) {
            var var8: Array<en.bu.DookuBatBullet>;
            var8 = cast this.POOL;
            var dookuBatBullet: en.bu.DookuBatBullet;
            dookuBatBullet = new en.bu.DookuBatBullet(this.batBatch, this);
            dookuBatBullet.init();
            var8[i] = dookuBatBullet;
        }
    }

    public function createBat(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int, amp: Float = 0.15, frequency: Float = 0.09, splatters: Bool = true): en.bu.DookuBatBullet {
        var bat: en.bu.DookuBatBullet = this.POOL[this.CURIDX];
        this.CURIDX++;
        var var24: Int = this.CURIDX;
        if (var24 >= this.POOL.length) {
            this.CURIDX = 0;
        }
        bat.initOnPool(from, atk, ang, spd, dir, amp, frequency, splatters);
        return bat;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function onLeaveMap(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
    }

    public override function onDie(): Void {
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.batBatch != null) {
            var batBatch2: HSpriteBatch = this.batBatch;
            if (batBatch2 != null && batBatch2.parent != null) {
                batBatch2.parent.removeChild(batBatch2);
            }
        }
        if (this.POOL != null) {
            var var6: Int = this.SIZE;
            for (i in 0...var6) {
                if (this.POOL[i] != null) {
                    this.POOL[i].destroy();
                }
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.DookuBatManager.__eclids;
    }
}
