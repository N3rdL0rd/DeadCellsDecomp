// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class SonicCrossbow extends tool.weap.BaseBow {
    public var shootIdx: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.shootIdx = 0;
        super(o, i);
        this.autoFireTickS = cast(this.wInfos.strikeChain[0].props.tick, Float);
    }

    public override function playShootAnim(): Void {
        var play2: AnimManager = this.owner.spr.get_anim().play(super.getAnimId(), null, null);
        var animSpeed: Float = cast(super.getAnimSpeed(), Float);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = animSpeed;
        }
        play2.setPlayRatio(0.5).stopOnLastFrame();
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + (this.owner.affects[0].length > 0 ? -1 : -9);
    }

    public override function onBowChargeStart(): Void {
        super.onBowChargeStart();
        this.shootIdx = 0;
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var var4: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var var8: Float = Math.random() * 0.01;
        var8 *= Std.random(2) * 2 - 1;
        var ang: Float = var4 + var8;
        var b: en.bu.SonicBolt = new en.bu.SonicBolt(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, 1.5, cast(super.get_curSkillInf().glowColor, Int), true);
        b.init();
        b.radius = 19.200000000000003;
        b.shootFromWeapon(this, cast 0, Math.random() * 2.0 * (Std.random(2) * 2 - 1));
        b.offsetOrigin(0.0, 3.0 * Math.sin(this.shootIdx * 2.1));
        b.maxDist = cast(super.get_curSkillInf().props.range, Float) * 24.0;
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
        if (bSpr.groupName != "smallBolt") {
            bSpr.groupName = "smallBolt";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var33: LibGroup;
            if (groupName2 == null) {
                var33 = lib3.currentGroup;
            } else {
                var33 = lib3.groups.get(groupName2);
            }
            bSpr.group = var33;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var107: LibGroup;
            if (groupName3 == null) {
                var107 = lib2.currentGroup;
            } else {
                var107 = lib2.groups.get(groupName3);
            }
            var var38: FrameData;
            if (var107 == null) {
                var38 = null;
            } else {
                var38 = var107.frames[0];
            }
            bSpr.frameData = var38;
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
        b.sprScaleX = b.sprScaleY = 1.0;
        b.pierceCount += 999;
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        if (this.shootIdx == 0) {
            this.owner._level.fx.sonicShoot((b.cx + b.xr) * 24.0 + Math.cos(ang) * 15.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + Math.sin(ang) * 15.0, ang, cast(super.get_curSkillInf().glowColor, Int));
        } else {
            this.owner._level.fx.shoot((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, ang, cast(super.get_curSkillInf().glowColor, Int));
        }
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
        this.shootIdx++;
    }
}
