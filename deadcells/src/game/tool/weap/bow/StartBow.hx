// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class StartBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast 11, null, null);
        var var54: Null<Float> = 1.2;
        if (var54 == null) {
            var54 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var54, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var bSpr: HSprite = b.spr;
        var var64: String = (super.isLastCycle() ? "markArrow" : "smallBolt");
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (var64 == null) {
                bSpr.groupName = null;
                bSpr.group = null;
                bSpr.frameData = null;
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
        if (var64 != null && var64 != bSpr.groupName) {
            bSpr.groupName = var64;
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var86: LibGroup;
            if (groupName2 == null) {
                var86 = lib3.currentGroup;
            } else {
                var86 = lib3.groups.get(groupName2);
            }
            bSpr.group = var86;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var88: LibGroup;
            if (groupName3 == null) {
                var88 = lib2.currentGroup;
            } else {
                var88 = lib2.groups.get(groupName3);
            }
            var var91: FrameData;
            if (var88 == null) {
                var91 = null;
            } else {
                var91 = var88.frames[0];
            }
            bSpr.frameData = var91;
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
        var bSpr2: HSprite = b.spr;
        bSpr2.posChanged = true;
        bSpr2.scaleX *= 0.5;
        bSpr2.posChanged = true;
        bSpr2.scaleY *= 0.5;
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        b.createLight(glowColor2, 1.2, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }
}
