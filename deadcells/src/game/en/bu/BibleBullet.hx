// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;

class BibleBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [14259, 1428, 38538];

    public var itemInf: Data.Item;
    public var rotSpeed: Float;
    public var distance: Float;
    @:s public var hitCount: Int;
    public var curAng: Float;
    public var pageSb: HSpriteBatch;
    public var baseAtk: tool.atk.AttackData;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, dir: Int) {
        super(from, atk, ang, cast 0, null);
        var baseAtk: tool.atk.AttackData = tool.atk.AttackData._create(atk.source, atk.baseDmg, atk.sourceTier);
        baseAtk.carrier = atk.carrier;
        baseAtk.lastHitTarget = atk.lastHitTarget;
        baseAtk.rawFinalDmg = atk.rawFinalDmg;
        baseAtk.dmgBonusMul = atk.dmgBonusMul;
        baseAtk.dmgScaledAdd = atk.dmgScaledAdd;
        baseAtk.breachBonus = atk.breachBonus;
        baseAtk.targetFreezeCast = atk.targetFreezeCast;
        baseAtk.dmgMultiplier = atk.dmgMultiplier;
        baseAtk.useHeroScaling = atk.useHeroScaling;
        baseAtk.critMul = atk.critMul;
        baseAtk.hitResult = atk.hitResult;
        baseAtk.dmgType = atk.dmgType;
        baseAtk.affixes = atk.affixes;
        baseAtk.sourceTier = atk.sourceTier;
        baseAtk.onHit = atk.onHit;
        baseAtk.volleyDmg = atk.volleyDmg;
        baseAtk.inflictedDmg = atk.inflictedDmg;
        baseAtk.tags = atk.tags.copy();
        baseAtk.sourceItem = atk.sourceItem;
        baseAtk.sourceWeapon = atk.sourceWeapon;
        this.baseAtk = baseAtk;
        this.radius = 28.799999999999997;
        this.dir = dir;
        this.switchToMagicOnPierce = false;
        this.hitCount = 0;
        this.destroyOnCinematic = false;
    }

    public override function init(): Void {
        super.init();
        this.itemInf = Data.item.byId.get("Bible");
        this.rotSpeed = cast(this.itemInf.props.speed, Float);
        this.frict = cast(this.itemInf.props.frict, Float);
        this.hitFrequency = cast(this.itemInf.props.tick, Float);
        this.distance = cast(this.itemInf.props.distance, Float) * 24.0;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("destroy", cast(this.itemInf.props.duration, Float) * this.cd.baseFps, false);
        var parent: Entity = this.parent;
        this.curAng = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((parent.cy + parent.yr) * 24.0 - parent.hei * 0.5), (this.cx + this.xr) * 24.0 - (parent.cx + parent.xr) * 24.0);
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.pageSb = this._level.fx.createExternalBatch();
        this._level.scroller.addChildAt(this.pageSb, Const.DP_FOREGROUND);
        var lib: SpriteLib = Assets.lib.get("atlas/bibleRigged.atlas");
        var dpForeground: Int = Const.DP_FOREGROUND;
        super.initSprite(lib, null, 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.bibleRigged0_n));
        this.spr.get_anim().play("idle", null, null).loop(null);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function block(byEntity: Bool): Void {
    }

    public override function onTouchValidTarget(e: Entity): Void {
        super.onTouchValidTarget(e);
        e.setAffectS(131, 0.35, cast 0, null);
        this.addHitCount();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "destroy") {
            super.destroy();
        }
    }

    public function addHitCount(): Void {
        this.hitCount++;
        var baseAtk: tool.atk.AttackData = this.baseAtk;
        var atk3: tool.atk.AttackData = tool.atk.AttackData._create(baseAtk.source, baseAtk.baseDmg, baseAtk.sourceTier);
        atk3.carrier = baseAtk.carrier;
        atk3.lastHitTarget = baseAtk.lastHitTarget;
        atk3.rawFinalDmg = baseAtk.rawFinalDmg;
        atk3.dmgBonusMul = baseAtk.dmgBonusMul;
        atk3.dmgScaledAdd = baseAtk.dmgScaledAdd;
        atk3.breachBonus = baseAtk.breachBonus;
        atk3.targetFreezeCast = baseAtk.targetFreezeCast;
        atk3.dmgMultiplier = baseAtk.dmgMultiplier;
        atk3.useHeroScaling = baseAtk.useHeroScaling;
        atk3.critMul = baseAtk.critMul;
        atk3.hitResult = baseAtk.hitResult;
        atk3.dmgType = baseAtk.dmgType;
        atk3.affixes = baseAtk.affixes;
        atk3.sourceTier = baseAtk.sourceTier;
        atk3.onHit = baseAtk.onHit;
        atk3.volleyDmg = baseAtk.volleyDmg;
        atk3.inflictedDmg = baseAtk.inflictedDmg;
        atk3.tags = baseAtk.tags.copy();
        atk3.sourceItem = baseAtk.sourceItem;
        atk3.sourceWeapon = baseAtk.sourceWeapon;
        this.atk = atk3;
        var hitCount: Int = this.hitCount;
        var propsCount: Int = cast(this.itemInf.props.count, Int);
        var atk: tool.atk.AttackData = this.atk;
        var dmgMultiplier: Float = atk.dmgMultiplier;
        var hitCount3: Int = (hitCount < propsCount ? hitCount : propsCount);
        atk.dmgMultiplier = dmgMultiplier + hitCount3 * cast(this.itemInf.props.buff, Float);
        if (cast(this.itemInf.props.count, Int) >= this.hitCount) {
            this.rotSpeed *= cast(this.itemInf.props.prct, Float);
            var cd2: tool.Cooldown = this.cd;
            var cd3: tool.Cooldown = this.cd;
            var frames: Float = this.cd.getF("destroy");
            cd2.setF("destroy", (frames / this.cd.baseFps + cast(this.itemInf.props.duration2, Float)) * cd3.baseFps, false);
        }
    }

    public override function updateDir(): Void {
    }

    public override function setSpriteTransform(): Void {
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.parent != null && this.parent.life > 0) {
            this.updateMovement();
            return;
        }
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.hasSetF("flyingPageFx", cast(this.itemInf.props.duration3, Float) * this.cd.baseFps, false)) {
            this._level.fx.bibleFlyingPage(this.pageSb, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx, this.dy);
        }
    }

    public function updateMovement(): Void {
        this.dx = this.dy = 0.0;
        var targetDist: Float = this.distance;
        this.curAng += this.dir * this.rotSpeed;
        var parent2: Entity = this.parent;
        var newPosX: Float = (parent2.cx + parent2.xr) * 24.0 + targetDist * Math.cos(this.curAng);
        var parent3: Entity = this.parent;
        var newPosY: Float = (parent3.cy + parent3.yr) * 24.0 - parent3.hei * 0.5 + targetDist * Math.sin(this.curAng);
        this.setPosPixel(newPosX, newPosY);
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        if (this.spr != null) {
            var spr: HSprite = this.spr;
            var targetSprPosX: Float = super.get_targetSprPosX();
            var targetSprPosY: Float = super.get_targetSprPosY();
            spr.x = targetSprPosX;
            spr.y = targetSprPosY;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BibleBullet.__eclids;
    }

    public override dynamic function canHit(e: Entity): Bool {
        var flag: Bool;
        if (!this.destroyed && e.canBeHitBy(this)) {
            if (this.parent != null && Std.is(this.parent, en.Hero)) {
                var parent2: Entity = this.parent;
                flag = parent2.life > 0 && !parent2.destroyed;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        var parent: Entity;
        if (!flag) {
            return false;
        }
        return this.parent.sightCheck(e);
    }
}
