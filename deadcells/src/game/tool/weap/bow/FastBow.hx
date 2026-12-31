// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class FastBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.startAnimRatio = 0.5;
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

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.playReleaseSfx(null, null);
        super.consumeAmmo();
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast(this.itemInf.props.range, Float), null, null) + Math.random() * 0.08 * (Std.random(2) * 2 - 1);
        var speed: Null<Float> = this.itemInf.props.speed;
        if (speed == null) {
            speed = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, speed, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = cast(this.itemInf.props.range, Float) * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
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
        if ("tinyArrow" != bSpr.groupName) {
            bSpr.groupName = "tinyArrow";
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
        var bSpr2: HSprite = b.spr;
        bSpr2.scaleX *= 0.5;
        bSpr2.scaleY *= 0.5;
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        b.beforeHit = (e2, a) -> {
        var countOnEntity: Int = en.loot.Ammo.countOnEntity(e2);
        var item: tool.InventItem = this.item;
        atk.setTag(2, countOnEntity >= cast(item.getItemData().props.count, Int));
        return;
    };
        b.onBulletHit = (e2, a) -> {
        var item: tool.InventItem;
        var nextAmmo: Int;
        var flag: Bool;
        var bSpr: Bool;
        var maxAmmo: Int;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        atk.removeTag(2);
        if (this.item.hasAffix("SharpShooter") && atk.isSuccess()) {
            var hitResult: HitResult = atk.hitResult;
            if (hitResult == HitResult.Critical) {
                item = this.item;
                nextAmmo = item.ammo + 1;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    flag = false;
                } else {
                    flag = item.getKindId() != null;
                }
                if (flag) {
                    bSpr = item.getItemData().commonProps.ammo != null;
                } else {
                    bSpr = false;
                }
                if (bSpr) {
                    maxAmmo = item.getMaxAmmo();
                    if (nextAmmo < 0) {
                        maxAmmo2 = 0;
                    } else {
                        if (maxAmmo < nextAmmo) {
                            maxAmmo2 = maxAmmo;
                        } else {
                            maxAmmo2 = nextAmmo;
                        }
                    }
                    maxAmmo3 = maxAmmo2;
                } else {
                    maxAmmo3 = nextAmmo;
                }
                @:bypassAccessor item.ammo = maxAmmo3;
                this.updateAmmoHud();
            }
        }
        return;
    };
        if (bulletsOut != null) {
            bulletsOut.push(b);
        }
        this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), b.getTailColor(), 48.0, 0.8, null, null);
    }
}
