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
    public var wrapper: h2d.Object<Dynamic>;
    public var titleLib: SpriteLib;

    public function new(wrapper: h2d.Object<Dynamic>, titleLib: SpriteLib) {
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
        var pool2: ParticlePool = this.pool;
        var busyList_DontKillEarly2: HParticleList = pool2.busyList_DontKillEarly;
        while (!busyList_DontKillEarly2.isEmpty()) {
            var p2: HParticle = busyList_DontKillEarly2.first().p;
            if (p2.onKill != null) {
                p2.onKill();
            }
            p2.reset(null, null);
            p2.visible = false;
            pool2.free(p2);
        }
        var busyList_Killable2: HParticleList = pool2.busyList_Killable;
        while (!busyList_Killable2.isEmpty()) {
            var p3: HParticle = busyList_Killable2.first().p;
            if (p3.onKill != null) {
                p3.onKill();
            }
            p3.reset(null, null);
            p3.visible = false;
            pool2.free(p3);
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
            var fxSbAdd2: HSpriteBatch = this.fxSbAdd;
            if (fxSbAdd2 != null && fxSbAdd2.parent != null) {
                fxSbAdd2.parent.removeChild(fxSbAdd2);
            }
            this.fxSbAdd = null;
        }
        if (this.fxSbNormal != null) {
            var fxSbNormal2: HSpriteBatch = this.fxSbNormal;
            if (fxSbNormal2 != null && fxSbNormal2.parent != null) {
                fxSbNormal2.parent.removeChild(fxSbNormal2);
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
            var var24: Float = 0.06 * this.cd.baseFps;
            var var10: Bool;
            if (cd2.fastCheck.exists(209715200)) {
                var10 = true;
            } else {
                var var27: Float;
                var27 = Math.ffloor(var24 * 1000.0) / 1000.0;
                var var14: CdInst;
                var14 = cd2._getCdObject(209715200);
                if (var14 != null && var27 < var14.frames && false) {
                } else {
                    if (var27 <= 0.0) {
                        if (var14 != null) {
                            cd2.cdList.remove(var14);
                            var14.frames = 0.0;
                            var14.cb = null;
                            cd2.fastCheck.remove(var14.k);
                        }
                    } else {
                        cd2.fastCheck.set(209715200, true);
                        if (var14 != null) {
                            var14.frames = var27;
                        } else {
                            cd2.cdList.push(new CdInst(209715200, var27));
                        }
                    }
                    if (null != null) {
                        if (var27 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var46: CdInst;
                            var46 = cd2._getCdObject(209715200);
                            if (var46 == null) {
                                throw 'cannot bind onComplete(${209715200}): cooldown ${209715200} isn\'t running';
                            }
                            var46.cb = null;
                        }
                    }
                }
                var10 = false;
            }
            if (!var10) {
                this.addFx();
            }
            this.pool.update(this.tmod * 0.5, null);
        }
    }
}
