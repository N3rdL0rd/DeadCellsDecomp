// This file has been completely decompiled.
package pr;

import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Process;
import libs.heaps.HParticle;
import libs.heaps.HParticle.HParticleList;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;

class TitleScreenBgBase extends Process {
    public var bg: HSprite;
    public var front: HSprite;
    public var fxSbAdd: HSpriteBatch;
    public var fxSbNormal: HSpriteBatch;
    public var pool: ParticlePool;
    public var wrapper: h2d.Object;
    public var titleLib: SpriteLib;

    public function new(wrapper: h2d.Object, titleLib: SpriteLib) {
        super(null);
        this.wrapper = wrapper;
        this.titleLib = titleLib;
    }

    public function initTitleScreen(): Void {
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSbAdd = new HSpriteBatch(assetsFx.pages[0], this.wrapper);
        this.fxSbAdd.hasRotationScale = true;
        this.fxSbAdd.blendMode = h2d.BlendMode.Add;
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSbNormal = new HSpriteBatch(assetsFx2.pages[0], this.wrapper);
        this.fxSbNormal.hasRotationScale = true;
        var assetsFx3: SpriteLib = Assets.fx;
        if (assetsFx3.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pool = new ParticlePool(assetsFx3.pages[0], 2048, 60);
    }

    public override function onResize(): Void {
        super.onResize();
        var pool: ParticlePool = this.pool;
        var busyList_DontKillEarly: HParticleList = pool.busyList_DontKillEarly;
        while (!busyList_DontKillEarly.isEmpty()) {
            var p2: HParticle = busyList_DontKillEarly.first().p;
            if (p2.onKill != null) {
                p2.onKill();
            }
            p2.reset(null, null);
            p2.visible = false;
            pool.free(p2);
        }
        var busyList_Killable: HParticleList = pool.busyList_Killable;
        while (!busyList_Killable.isEmpty()) {
            var p3: HParticle = busyList_Killable.first().p;
            if (p3.onKill != null) {
                p3.onKill();
            }
            p3.reset(null, null);
            p3.visible = false;
            pool.free(p3);
        }
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.addFx();
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
        this.pool.update(1.0, null);
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.reset();
    }

    public function reset(): Void {
        if (this.fxSbAdd != null) {
            var fxSbAdd: HSpriteBatch = this.fxSbAdd;
            if (fxSbAdd != null && fxSbAdd.parent != null) {
                fxSbAdd.parent.removeChild(fxSbAdd);
            }
            this.fxSbAdd = null;
        }
        if (this.fxSbNormal != null) {
            var fxSbNormal: HSpriteBatch = this.fxSbNormal;
            if (fxSbNormal != null && fxSbNormal.parent != null) {
                fxSbNormal.parent.removeChild(fxSbNormal);
            }
            this.fxSbNormal = null;
        }
        if (this.pool != null) {
            this.pool.dispose();
            this.pool = null;
        }
    }

    public function addFx(): Void {
    }

    public function updateTitleScreen(): Void {
    }

    public function blur(sigma: Float = 6.0, gain: Float = 1.0): Void {
    }

    public function unblur(): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.pool != null) {
            var cd2: Cooldown = this.cd;
            var value: Float = 0.06 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.fastCheck.exists(209715200)) {
                flag = true;
            } else {
                var value2: Float;
                cd2._setCd(209715200, value, false, null);
                flag = false;
            }
            if (!flag) {
                this.addFx();
            }
            this.pool.update(this.tmod * 0.5, null);
        }
    }
}
