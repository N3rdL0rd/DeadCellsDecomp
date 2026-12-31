// This file has been completely decompiled.
package en.mob.boss.giant;

import cine.GiantDeath;
import cine.GiantDeath4;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import ui.LifeBar;

class Eye extends en.Mob {
    public static function create(giant: en.mob.boss.Giant, damageTier: Int, lifeTier: Int): en.mob.boss.giant.Eye {
        var e: en.mob.boss.giant.Eye = new en.mob.boss.giant.Eye(giant, damageTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [35089, 32068, 38538];

    @:s public var giant: en.mob.boss.Giant;
    @:s public var poppedOut: Bool;
    @:s public var stableTime: Float;
    @:s public var poppingIn: Bool;
    @:s public var right: Bool;
    public var levelUpSteps: Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>;
    public var nerve: HSprite;
    public var dropAmmoOnNextUpdate: Bool;
    public var vx: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);
    public var vy: tool.SmoothDamp.Ref = new tool.SmoothDamp.Ref(0.0);

    public function new(giant: en.mob.boss.Giant, damageTier: Int, lifeTier: Int) {
        super(giant._level, giant.cx, giant.cy, "GiantEye", damageTier, lifeTier);
        this.giant = giant;
        this.radius = 24.0;
        super.disableAllPhysics(true);
        super.setAffectS(5, 99999.0);
        this.hasGravity = true;
        this.gravity = 0.065 * 2.0;
        this.frict = 0.85;
        this.stableTime = 99999.0;
        this.poppedOut = false;
        super.set_targetable(false);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(15, 1.0);
        super.setAffectResist(24, 1.0);
        if (pr.Game.ME.user.br_numActivated() >= 1) {
            giant.bossLevel = 2;
            super.initLife(this.maxLife * 0.75, null);
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        super.tryToPreventDeath(a, prevLife);
        this.giant.leftHand.lockAiS(99999.0);
        this.giant.rightHand.lockAiS(99999.0);
        this.giant.leftHand.resetAction();
        this.giant.rightHand.resetAction();
        this.giant.leftHand.setAffectS(5, 99999.0);
        this.giant.rightHand.setAffectS(5, 99999.0);
        var user: User = (this._level == null ? null : this._level.game.user);
        var br_numActivated: Int = user.br_numActivated();
        if (br_numActivated == 4) {
            var user2: User = (this._level == null ? null : this._level.game.user);
            if (!user2.itemMeta.hasPermanentItem("BossRune5") && !this._level.game.hero.inventory.hasAspect() && !this._level.game.get_isInSubMode()) {
                new GiantDeath4(this._level.game.hero);
            } else {
                new GiantDeath(this._level.game.hero);
            }
        } else {
            new GiantDeath(this._level.game.hero);
        }
        this.life = 1;
        super.notifyHeroOfDeath();
        return false;
    }

    public function updateScale(): Void {
        if (this.poppedOut) {
            var t: Float = 1.0;
            var q: Float = this.stableTime;
            if (q > 1.0) {
                q = 1.0;
            }
            var r: Float = 1.0 - q;
            var r1: Float = 1.0 - r * r;
            var spr2: HSprite = this.spr;
            spr2.scaleX = q;
            spr2.scaleY = q;
        } else {
            var value: Float = this.stableTime / 0.5;
            if (value > 1.0) { value = 1.0; }
            var scaleX: Float = 1.0 - value * value;
            var spr3: HSprite = this.spr;
            spr3.scaleX = scaleX;
            spr3.scaleY = scaleX;
        }
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/giant.atlas"), "eye", 0.5, 0.5, null, null, null, null);
        this.spr.get_anim().play("eyePulse", 99999, null);
        var get2: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.0;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "eyeNerve", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.nerve = hSprite;
        this.updateScale();
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        return super.getMobSprites().concat([this.nerve]);
    }

    public override function init(): Void {
        super.init();
        this.levelUpSteps = ([] : Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>);
        this.levelUpSteps.push({ curLB: 1, lifeStep: 0.75, cond: null });
        this.levelUpSteps.push({ curLB: 2, lifeStep: 0.5, cond: null });
        this.disableDeathSplatter = true;
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        if (this.giant.isReady() && !this._level.game.hasCinematic()) {
            return this.poppedOut;
        }
        return false;
    }

    public override function canBeHitBy(a: Entity): Bool {
        if (super.canBeHitBy(a) && this.giant.isReady() && !this._level.game.hasCinematic()) {
            return this.poppedOut;
        }
        return false;
    }

    public override function onLeaveMap(): Void {
    }

    public function popOut(right: Bool): Void {
        this.right = right;
        this.poppedOut = true;
        super.set_targetable(true);
        var orig: h2d.col.Point = (right ? this.giant.rightEyePoint : this.giant.leftEyePoint);
        super.setPosPixel(orig.x, orig.y + this.hei * 0.5);
        super.removeAllAffects(5);
        this.stableTime = 0.0;
    }

    public function popIn(): Void {
        this.dropAmmoOnNextUpdate = true;
        this.poppedOut = false;
        this.poppingIn = true;
        super.set_targetable(false);
        super.setAffectS(5, 99999.0);
        super.cleanDOT();
        this.stableTime = 0.0;
    }

    public override function canBeGrabbedByHomunculus(): Bool {
        if (super.canBeGrabbedByHomunculus()) {
            return this.poppedOut;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        var orig: h2d.col.Point = (this.right ? this.giant.rightEyePoint : this.giant.leftEyePoint);
        if (!this.poppedOut && this.poppingIn) {
            if (this.smoothMove(orig.x, orig.y, 0.15)) {
                this.poppingIn = false;
            }
            this.hasGravity = false;
        } else {
            if (!this.poppedOut) {
                super.setPosPixel(orig.x, orig.y + this.hei * 0.5);
                this.hasGravity = false;
            } else {
                this.hasGravity = true;
                var a: Float;
                a = Math.atan2(orig.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), orig.x - (this.cx + this.xr) * 24.0);
                var origX: Float;
                origX = orig.x;
                var origY: Float;
                origY = orig.y;
                var value: Float;
                value = (this.cx + this.xr) * 24.0;
                var value2: Float;
                value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var d: Float;
                d = Math.sqrt((value - origX) * (value - origX) + (value2 - origY) * (value2 - origY));
                var maxLength: Float;
                maxLength = 48.0;
                var q: Float;
                q = d / maxLength;
                var value3: Float;
                if (q < 0.0) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = (q > 1.0 ? 1.0 : q);
                    value3 = value4;
                }
                value3 *= 0.2;
                q = value3;
                this.dx += Math.cos(a) * q;
                this.dy += Math.sin(a) * q;
                this.dx += Math.cos(this.stableTime * 2.0) * 0.02;
            }
        }
        super.fixedUpdate();
        for (slu in this.levelUpSteps) {
            if (slu.curLB == this.giant.bossLevel && super.getLifeRatio() < slu.lifeStep && (slu.cond == null || slu.cond())) {
                this.giant.prepareLevelUp();
                break;
            }
        }
        if (this.dropAmmoOnNextUpdate) {
            en.loot.Ammo.dropFromEntity(this, null, null);
            this.dropAmmoOnNextUpdate = false;
        }
    }

    public function smoothMove(px: Float, py: Float, time: Float): Bool {
        var value: Float = px - (this.cx + this.xr) * 24.0;
        var value2: Float = py - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var dist: Float = Math.sqrt(value * value + value2 * value2) / 24.0;
        if (dist < 0.1) {
            return true;
        }
        var dt: Float = 0.03333333333333333;
        tool.SmoothDamp.update((this.cx + this.xr) * 24.0 / 24.0, px / 24.0, this.vx, time, Math.POSITIVE_INFINITY, dt);
        tool.SmoothDamp.update(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0, py / 24.0, this.vy, time, Math.POSITIVE_INFINITY, dt);
        this.dx = this.vx.value / 30.0;
        this.dy = this.vy.value / 30.0;
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.lifeBar != null) {
            var lifeBar: LifeBar = this.lifeBar;
            lifeBar.visible = false;
            lifeBar.outline.visible = lifeBar.lastMax.visible = lifeBar.bar.visible = lifeBar.bg.visible = lifeBar.visible;
            for (line in lifeBar.lines) {
                line.visible = lifeBar.visible;
            }
        }
        this.stableTime += super.get_tmod() / 30.0;
        var spr: HSprite = this.spr;
        spr.y -= this.hei * 0.5;
        this.updateScale();
        var orig: h2d.col.Point;
        if (this.right) {
            orig = this.giant.rightEyePoint;
        } else {
            orig = this.giant.leftEyePoint;
        }
        var nerve: HSprite = this.nerve;
        nerve.x = orig.x;
        nerve.y = orig.y;
        var a: Float = Math.atan2(this.spr.y - orig.y, this.spr.x - orig.x);
        nerve = this.nerve;
        nerve.rotation = a - Math.PI * 0.5;
        var orig2: h2d.col.Point;
        if (this.right) {
            orig2 = this.giant.rightEyePoint;
        } else {
            orig2 = this.giant.leftEyePoint;
        }
        var origX: Float = orig2.x;
        var origY: Float = orig2.y;
        var value: Float = (this.cx + this.xr) * 24.0;
        var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var d: Float = Math.sqrt((value - origX) * (value - origX) + (value2 - origY) * (value2 - origY));
        nerve = this.nerve;
        var nerve2: HSprite = this.nerve;
        var iPoint: h2d.col.IPoint;
        if (!nerve2.destroyed && nerve2.lib != null && nerve2.groupName != null && nerve2.frameData != null) {
            var frameData: FrameData = nerve2.frameData;
            nerve2.rawTile.setPosition(frameData.x, frameData.y);
            nerve2.rawTile.setSize(frameData.wid, frameData.hei);
            var realX2: Float = frameData.realX;
            var realY2: Float = frameData.realY;
            var realWid: Float = frameData.realWid;
            var realHei: Float = frameData.realHei;
            iPoint = new h2d.col.IPoint();
            var piv: libs.heaps.slib.SpritePivot = nerve2.pivot;
            if (!piv.isUndefined && !piv.usingFactor) {
                iPoint.x = -Std.int(nerve2.pivot.coordX + realX2);
                iPoint.y = -Std.int(nerve2.pivot.coordY + realY2);
            } else {
                var piv2: libs.heaps.slib.SpritePivot = nerve2.pivot;
                if (!piv2.isUndefined && piv2.usingFactor) {
                    iPoint.x = -Std.int(realWid * nerve2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei * nerve2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = nerve2.rawTile.width;
            var rawTileHeight: Float = nerve2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var piv3: libs.heaps.slib.SpritePivot = nerve2.pivot;
            if (!piv3.isUndefined && !piv3.usingFactor) {
                iPoint.x = -Std.int(nerve2.pivot.coordX);
                iPoint.y = -Std.int(nerve2.pivot.coordY);
            } else {
                var piv4: libs.heaps.slib.SpritePivot = nerve2.pivot;
                if (!piv4.isUndefined && piv4.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * nerve2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * nerve2.pivot.centerFactorY);
                }
            }
        }
        nerve2.rawTile.dx = iPoint.x;
        nerve2.rawTile.dy = iPoint.y;
        nerve.scaleY = d / nerve2.rawTile.height;
        nerve = this.nerve;
        nerve.scaleX = this.spr.scaleX;
        if (this.poppedOut && !this.poppingIn && !this.cd._hasSetF(-1629487104, 0.03 * this.cd.baseFps, false)) {
            this.giant.fxEyeSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 12847369);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.giant.Eye.__eclids;
    }
}
