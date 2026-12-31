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
        var play: AnimManager = this.owner.spr.get_anim().play(super.getAnimId(), null, null);
        var animSpeed: Float = cast(super.getAnimSpeed(), Float);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = animSpeed;
        }
        play.setPlayRatio(0.5).stopOnLastFrame();
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5 + (this.owner.affects[0].length > 0 ? -1 : -9);
    }

    public override function onBowChargeStart(): Void {
        super.onBowChargeStart();
        this.shootIdx = 0;
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.shoot(bulletsOut);
        var value: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var value2: Float = Math.random() * 0.01;
        value2 *= Std.random(2) * 2 - 1;
        var ang: Float = value + value2;
        var b: en.bu.SonicBolt = new en.bu.SonicBolt(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, 1.5, cast(super.get_curSkillInf().glowColor, Int), true);
        b.init();
        b.radius = 19.200000000000003;
        b.shootFromWeapon(this, 0, Math.random() * 2.0 * (Std.random(2) * 2 - 1));
        b.offsetOrigin(0.0, 3.0 * Math.sin(this.shootIdx * 2.1));
        b.maxDist = cast(super.get_curSkillInf().props.range, Float) * 24.0;
        var bSpr: HSprite = b.spr;
        var rtVisualLibrary:SpriteLib = null;
        var rtVisualFrame:Int = 0;
        if (rtVisualLibrary != null) {
            if (rtVisualLibrary.pages == null || rtVisualLibrary.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = rtVisualLibrary;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                var pivot: SpritePivot;
                pivot = bSpr.pivot;
                pivot.centerFactorX = bSpr.lib.defaultCenterX;
                pivot.centerFactorY = bSpr.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
            }
        }
        if ("smallBolt" != bSpr.groupName) {
            bSpr.groupName = "smallBolt";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            bSpr.group = currentGroup;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame]);
            bSpr.frameData = frame;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${rtVisualFrame})';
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
            bSpr.setFrame(rtVisualFrame);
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
