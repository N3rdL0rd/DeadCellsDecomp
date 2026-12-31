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
        b.beforeHit = (this_, e) -> {
        var enumParam: String;
        var countOnEntity: Int = en.loot.Ammo.countOnEntity(this_);
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item.kind;
            switch (kind2) {
                case Weapon(enumParam37):
                    enumParam = enumParam37;
                case Active(enumParam38):
                    enumParam = enumParam38;
                case Talisman(enumParam39):
                    enumParam = enumParam39;
                case BagItem(enumParam40):
                    enumParam = enumParam40;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam41):
                    enumParam = enumParam41;
                case PreciousLoot(enumParam42):
                    enumParam = enumParam42;
                case Meta(enumParam43):
                    enumParam = enumParam43;
                case Perk(enumParam44):
                    enumParam = enumParam44;
                case Skin(enumParam45):
                    enumParam = enumParam45;
                case Head(enumParam46):
                    enumParam = enumParam46;
                case Aspect(enumParam47):
                    enumParam = enumParam47;
                case BossRushStatueUnlock(enumParam48):
                    enumParam = enumParam48;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        atk.setTag(2, countOnEntity >= cast(item._itemData.props.count, Int));
        return;
    };
        b.onBulletHit = (this_, e) -> {
        var item: tool.InventItem;
        var n: Int;
        var flag: Bool;
        var kind2: tool.InventItemKind;
        var enumParam2: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var bSpr: Bool;
        var maxAmmo: Int;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        atk.removeTag(2);
        if (this.item.hasAffix("SharpShooter") && atk.isSuccess()) {
            var hitResult: HitResult = atk.hitResult;
            if (hitResult == HitResult.Critical) {
                item = this.item;
                n = item.ammo + 1;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    flag = false;
                } else {
                    kind2 = item.kind;
                    switch (kind2) {
                        case Weapon(enumParam81):
                            enumParam2 = enumParam81;
                        case Active(enumParam82):
                            enumParam2 = enumParam82;
                        case Talisman(enumParam83):
                            enumParam2 = enumParam83;
                        case BagItem(enumParam84):
                            enumParam2 = enumParam84;
                        case __D_Passive:
                            enumParam2 = null;
                        case Consumable(enumParam85):
                            enumParam2 = enumParam85;
                        case PreciousLoot(enumParam86):
                            enumParam2 = enumParam86;
                        case Meta(enumParam87):
                            enumParam2 = enumParam87;
                        case Perk(enumParam88):
                            enumParam2 = enumParam88;
                        case Skin(enumParam89):
                            enumParam2 = enumParam89;
                        case Head(enumParam90):
                            enumParam2 = enumParam90;
                        case Aspect(enumParam91):
                            enumParam2 = enumParam91;
                        case BossRushStatueUnlock(enumParam92):
                            enumParam2 = enumParam92;
                    }
                    flag = enumParam2 != null;
                }
                if (flag) {
                    if (item._itemData == null) {
                        dataItem = Data.item;
                        kind3 = item.kind;
                        switch (kind3) {
                            case Weapon(enumParam93):
                                enumParam2 = enumParam93;
                            case Active(enumParam94):
                                enumParam2 = enumParam94;
                            case Talisman(enumParam95):
                                enumParam2 = enumParam95;
                            case BagItem(enumParam96):
                                enumParam2 = enumParam96;
                            case __D_Passive:
                                enumParam2 = null;
                            case Consumable(enumParam97):
                                enumParam2 = enumParam97;
                            case PreciousLoot(enumParam98):
                                enumParam2 = enumParam98;
                            case Meta(enumParam99):
                                enumParam2 = enumParam99;
                            case Perk(enumParam100):
                                enumParam2 = enumParam100;
                            case Skin(enumParam101):
                                enumParam2 = enumParam101;
                            case Head(enumParam102):
                                enumParam2 = enumParam102;
                            case Aspect(enumParam103):
                                enumParam2 = enumParam103;
                            case BossRushStatueUnlock(enumParam104):
                                enumParam2 = enumParam104;
                        }
                        item._itemData = dataItem.byId.get(enumParam2);
                    }
                    bSpr = item._itemData.commonProps.ammo != null;
                } else {
                    bSpr = false;
                }
                if (bSpr) {
                    maxAmmo = item.getMaxAmmo();
                    if (n < 0) {
                        maxAmmo2 = 0;
                    } else {
                        if (maxAmmo < n) {
                            maxAmmo2 = maxAmmo;
                        } else {
                            maxAmmo2 = n;
                        }
                    }
                    maxAmmo3 = maxAmmo2;
                } else {
                    maxAmmo3 = n;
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
