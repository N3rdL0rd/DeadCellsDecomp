// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class LongBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var ang: Float = super.getBowTargetAng(cast 11, null, false);
        var owner2: en.Hero = this.owner;
        var createFromHeroWeapon2: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var var58: Null<Float> = cast 1;
        if (var58 == null) {
            var58 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(owner2, createFromHeroWeapon2, ang, var58, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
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
        if (bSpr.groupName != "bumperArrow") {
            bSpr.groupName = "bumperArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var32: LibGroup;
            if (groupName2 == null) {
                var32 = lib3.currentGroup;
            } else {
                var32 = lib3.groups.get(groupName2);
            }
            bSpr.group = var32;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var92: LibGroup;
            if (groupName3 == null) {
                var92 = lib2.currentGroup;
            } else {
                var92 = lib2.groups.get(groupName3);
            }
            var var37: FrameData;
            if (var92 == null) {
                var37 = null;
            } else {
                var37 = var92.frames[0];
            }
            bSpr.frameData = var37;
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
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var133: Null<Float> = cast 2;
        if (var133 == null) {
            var133 = 1.0;
        }
        b.removeAllLights(true);
        var var139: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2 * cast(var133, Float), 5.0 * var139, 0.35);
        b.beforeHit = (this_, e) -> e.setTag(2, b.getElapsedDistCase() >= cast(this.get_curSkillInf().props.range, Float));
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), 33023, 48.0, 0.8, null, null);
    }
}
