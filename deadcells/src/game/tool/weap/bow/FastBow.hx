// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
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
        var play2: AnimManager = this.owner.spr.get_anim().play(super.getAnimId(), null, null);
        var animSpeed: Float = cast(super.getAnimSpeed(), Float);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = animSpeed;
        }
        play2.setPlayRatio(0.5).stopOnLastFrame();
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        super.playReleaseSfx(null, null, false, null, null);
        super.consumeAmmo();
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var ang: Float = super.getBowTargetAng(cast(this.itemInf.props.range, Float), null, null) + Math.random() * 0.08 * (Std.random(2) * 2 - 1);
        var var70: Null<Float> = this.itemInf.props.speed;
        if (var70 == null) {
            var70 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var70, "smallArrow");
        b.init();
        b.enableHeroFalling(null);
        b.shootFromWeapon(this);
        b.maxDist = cast(this.itemInf.props.range, Float) * 24.0;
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
        if (bSpr.groupName != "tinyArrow") {
            bSpr.groupName = "tinyArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var var35: LibGroup;
            if (groupName2 == null) {
                var35 = lib3.currentGroup;
            } else {
                var35 = lib3.groups.get(groupName2);
            }
            bSpr.group = var35;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var var110: LibGroup;
            if (groupName3 == null) {
                var110 = lib2.currentGroup;
            } else {
                var110 = lib2.groups.get(groupName3);
            }
            var var40: FrameData;
            if (var110 == null) {
                var40 = null;
            } else {
                var40 = var110.frames[0];
            }
            bSpr.frameData = var40;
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
        b.beforeHit = (this_, e) -> {
        var var13: String;
        var countOnEntity2: Int = en.loot.Ammo.countOnEntity(this_);
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam37):
                    var13 = enumParam37;
                case Active(enumParam38):
                    var13 = enumParam38;
                case Talisman(enumParam39):
                    var13 = enumParam39;
                case BagItem(enumParam40):
                    var13 = enumParam40;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam41):
                    var13 = enumParam41;
                case PreciousLoot(enumParam42):
                    var13 = enumParam42;
                case Meta(enumParam43):
                    var13 = enumParam43;
                case Perk(enumParam44):
                    var13 = enumParam44;
                case Skin(enumParam45):
                    var13 = enumParam45;
                case Head(enumParam46):
                    var13 = enumParam46;
                case Aspect(enumParam47):
                    var13 = enumParam47;
                case BossRushStatueUnlock(enumParam48):
                    var13 = enumParam48;
            }
            item2._itemData = dataItem.byId.get(var13);
        }
        atk.setTag(2, countOnEntity2 >= cast(item2._itemData.props.count, Int));
        return;
    };
        b.onBulletHit = (this_, e) -> {
        var item2: tool.InventItem;
        var var39: Int;
        var var20: Bool;
        var kind2: tool.InventItemKind;
        var var18: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var bSpr: Bool;
        var maxAmmo: Int;
        var var31: Int;
        var var30: Int;
        atk.removeTag(2);
        if (this.item.hasAffix("SharpShooter") && atk.isSuccess()) {
            var hitResult2: HitResult = atk.hitResult;
            if (hitResult2 == HitResult.Critical) {
                item2 = this.item;
                var39 = item2.ammo + 1;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    var20 = false;
                } else {
                    kind2 = item2.kind;
                    switch (kind2) {
                        case Weapon(enumParam81):
                            var18 = enumParam81;
                        case Active(enumParam82):
                            var18 = enumParam82;
                        case Talisman(enumParam83):
                            var18 = enumParam83;
                        case BagItem(enumParam84):
                            var18 = enumParam84;
                        case __D_Passive:
                            var18 = null;
                        case Consumable(enumParam85):
                            var18 = enumParam85;
                        case PreciousLoot(enumParam86):
                            var18 = enumParam86;
                        case Meta(enumParam87):
                            var18 = enumParam87;
                        case Perk(enumParam88):
                            var18 = enumParam88;
                        case Skin(enumParam89):
                            var18 = enumParam89;
                        case Head(enumParam90):
                            var18 = enumParam90;
                        case Aspect(enumParam91):
                            var18 = enumParam91;
                        case BossRushStatueUnlock(enumParam92):
                            var18 = enumParam92;
                    }
                    var20 = var18 != null;
                }
                if (var20) {
                    if (item2._itemData == null) {
                        dataItem = Data.item;
                        kind3 = item2.kind;
                        switch (kind3) {
                            case Weapon(enumParam93):
                                var18 = enumParam93;
                            case Active(enumParam94):
                                var18 = enumParam94;
                            case Talisman(enumParam95):
                                var18 = enumParam95;
                            case BagItem(enumParam96):
                                var18 = enumParam96;
                            case __D_Passive:
                                var18 = null;
                            case Consumable(enumParam97):
                                var18 = enumParam97;
                            case PreciousLoot(enumParam98):
                                var18 = enumParam98;
                            case Meta(enumParam99):
                                var18 = enumParam99;
                            case Perk(enumParam100):
                                var18 = enumParam100;
                            case Skin(enumParam101):
                                var18 = enumParam101;
                            case Head(enumParam102):
                                var18 = enumParam102;
                            case Aspect(enumParam103):
                                var18 = enumParam103;
                            case BossRushStatueUnlock(enumParam104):
                                var18 = enumParam104;
                        }
                        item2._itemData = dataItem.byId.get(var18);
                    }
                    bSpr = item2._itemData.commonProps.ammo != null;
                } else {
                    bSpr = false;
                }
                if (bSpr) {
                    maxAmmo = item2.getMaxAmmo();
                    if (var39 < 0) {
                        var31 = 0;
                    } else {
                        if (maxAmmo < var39) {
                            var31 = maxAmmo;
                        } else {
                            var31 = var39;
                        }
                    }
                    var30 = var31;
                } else {
                    var30 = var39;
                }
                item2.ammo = var30;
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
