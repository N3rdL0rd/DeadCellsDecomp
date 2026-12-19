// This file has been completely decompiled.
package tool.weap;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class ThrowingKnife extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.3);
        var rcase: Float = (cast 11) * 0.5;
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.removeIf(function(e: Entity): Bool {
        var dir2: Int;
        var var7: Int;
        if (!Std.is(e, en.inter.Door) && !Std.is(e, en.inter.HiddenBlock)) {
            var arg0Owner: en.Hero = this.owner;
            dir2 = arg0Owner.dir;
            if (e == null) {
                var7 = arg0Owner.dir;
            } else {
                var7 = ((e.cx + e.xr) * 24.0 < (arg0Owner.cx + arg0Owner.xr) * 24.0 ? -1 : 1);
            }
        } else {
            return true;
        }
        return dir2 != var7;
    });
        th.filterByDistance(rcase * 2.0, null, null);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, false, null);
        var var72: Null<Float> = 1.6;
        if (var72 == null) {
            var72 = 1.0;
        }
        th.closestTo(th.owner, rcase * 2.0, var72);
        th.importantMob(2.0);
        th.is(en.Mob, cast 10);
        var t: Entity = th.getBest();
        var ang: Float;
        if (t == null) {
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
        } else {
            var owner3: en.Hero = this.owner;
            var var84: Float;
            if (t == null) {
                var84 = 0.0;
            } else {
                var84 = Math.atan2((t.cy + t.yr) * 24.0 - t.hei * 0.5 - owner3.get_shootY(), (t.cx + t.xr) * 24.0 - owner3.get_shootX());
            }
            ang = var84;
        }
        var owner4: en.Hero = this.owner;
        var createFromHeroWeapon2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var106: Null<Float> = 1.2;
        if (var106 == null) {
            var106 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner4, createFromHeroWeapon2, ang, var106, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = rcase * 24.0;
        b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                var pivot2: SpritePivot;
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "kunai") {
            bSpr.groupName = "kunai";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var40: LibGroup;
            if (groupName2 == null) {
                var40 = lib3.currentGroup;
            } else {
                var40 = lib3.groups.get(groupName2);
            }
            bSpr.group = var40;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var141: LibGroup;
            if (groupName3 == null) {
                var141 = lib2.currentGroup;
            } else {
                var141 = lib2.groups.get(groupName3);
            }
            var var45: FrameData;
            if (var141 == null) {
                var45 = null;
            } else {
                var45 = var141.frames[0];
            }
            bSpr.frameData = var45;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        var var180: Null<Float> = cast 2;
        if (var180 == null) {
            var180 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(cast(c, Int), 1.2 * cast(var180, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData) {
        if (a.isSuccess()) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
            e.setAffectS(89, cast(this.itemInf.props.duration, Float), dotDmg, null);
        }
    };
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}
