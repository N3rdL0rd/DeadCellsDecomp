// This file has been completely decompiled.
package tool.weap.bow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class DualBow extends tool.weap.BaseBow {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        this.owner._level.viewport.bumpDir(-this.owner.dir, cast 1);
        var item2: tool.InventItem = this.item;
        var enumParam: String;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam401):
                    enumParam = enumParam401;
                case Active(enumParam402):
                    enumParam = enumParam402;
                case Talisman(enumParam403):
                    enumParam = enumParam403;
                case BagItem(enumParam404):
                    enumParam = enumParam404;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam405):
                    enumParam = enumParam405;
                case PreciousLoot(enumParam406):
                    enumParam = enumParam406;
                case Meta(enumParam407):
                    enumParam = enumParam407;
                case Perk(enumParam408):
                    enumParam = enumParam408;
                case Skin(enumParam409):
                    enumParam = enumParam409;
                case Head(enumParam410):
                    enumParam = enumParam410;
                case Aspect(enumParam411):
                    enumParam = enumParam411;
                case BossRushStatueUnlock(enumParam412):
                    enumParam = enumParam412;
            }
            item2._itemData = dataItem.byId.get(enumParam);
        }
        var n: Int = (cast(item2._itemData.props.count, Int) : Int) * (this.item.hasAffix("DoubleBullets") ? 2 : 1);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var dmgPower: Dynamic = super.get_curSkillInf().power;
        var dmgRng: libs.Rand = null;
        var dmgDet: Bool = false;
        var dmgPower2: Float;
        if (dmgPower == null) {
            dmgPower2 = 0.0;
        } else {
            switch (Type.typeof(dmgPower)) {
                case TInt, TFloat:
                    dmgPower2 = cast(dmgPower, Float);
                case TBool:
                    dmgPower2 = (cast(dmgPower, Bool) == true ? 1.0 : 0.0);
                case TClass(dmgCls):
                    if (dmgCls != hl.types.ArrayBase) {
                        if (dmgCls != String) {
                            dmgPower2 = 0.0;
                        } else {
                            enumParam = ((dmgPower == null ? null : Std.string(dmgPower))).substr(1, 999);
                            dmgPower2 = cast(Std.parseInt("0x" + enumParam), Int);
                        }
                    } else {
                        var dmgArr: Array<Float> = dmgPower;
                        if (dmgArr.length == 1) {
                            if (dmgDet || Cdb.NO_RANDOM) {
                                dmgPower2 = dmgArr[0];
                            } else {
                                var dmgBase: Float = dmgArr[0];
                                var dmgFactor: Float;
                                if (dmgRng == null) {
                                    dmgFactor = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    dmgFactor = 0.9 + dmgRng.rand() * 0.20000000000000007;
                                }
                                var dmgVal: Float;
                                dmgVal = dmgBase * dmgFactor;
                                dmgPower2 = ((Type.typeof(dmgArr[0]) == Type.ValueType.TInt ? Std.int((dmgVal > 0.0 ? dmgVal + 0.5 : (dmgVal < 0.0 ? dmgVal - 0.5 : 0.0))) : dmgVal));
                            }
                        } else {
                            if (dmgDet) {
                                dmgPower2 = (dmgArr[0] + dmgArr[1]) * 0.5;
                            } else {
                                if (dmgRng == null) {
                                    var dmgLo: Float;
                                    dmgLo = dmgArr[0];
                                    var dmgHi: Float = dmgArr[1];
                                    dmgPower2 = dmgLo + Math.random() * (dmgHi - dmgLo);
                                } else {
                                    var dmgLow: Float;
                                    dmgLow = dmgArr[0];
                                    dmgPower2 = dmgLow + dmgRng.rand() * (dmgArr[1] - dmgLow);
                                }
                            }
                        }
                    }
                default:
                    dmgPower2 = 0.0;
            }
        }
        atk.overrideBaseDamage(dmgPower2 / n);
        var i: Int = 0;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam413):
                    enumParam = enumParam413;
                case Active(enumParam414):
                    enumParam = enumParam414;
                case Talisman(enumParam415):
                    enumParam = enumParam415;
                case BagItem(enumParam416):
                    enumParam = enumParam416;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam417):
                    enumParam = enumParam417;
                case PreciousLoot(enumParam418):
                    enumParam = enumParam418;
                case Meta(enumParam419):
                    enumParam = enumParam419;
                case Perk(enumParam420):
                    enumParam = enumParam420;
                case Skin(enumParam421):
                    enumParam = enumParam421;
                case Head(enumParam422):
                    enumParam = enumParam422;
                case Aspect(enumParam423):
                    enumParam = enumParam423;
                case BossRushStatueUnlock(enumParam424):
                    enumParam = enumParam424;
            }
            item3._itemData = dataItem2.byId.get(enumParam);
        }
        var dist: Null<Float> = item3._itemData.props.range;
        while (i < n) {
            if (!super.consumeAmmo()) {
                break;
            }
            var owner: Entity = this.owner;
            var value: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
            var speed: Null<Float> = 1.0 + 0.1 * i / (n - 1) + Math.random() * 0.06;
            if (speed == null) {
                speed = 1.0;
            }
            var b: en.Bullet = new en.Bullet(owner, atk, value, speed, "smallArrow");
            b.init();
            b.enableHeroFalling(null);
            b.shootFromWeapon(this, 0, 5.0 - cast(dist, Float) * 0.5 + cast(dist, Float) * i / (n - 1));
            b.maxDist = (cast 11) * 24.0;
            var curSkillInf: Rows.StrikeRow = super.get_curSkillInf();
            var glowColor3: Int = cast(curSkillInf.glowColor, Int);
            var line: en.BulletTail = en.BulletTail.Line(glowColor3, 0.3, null);
            b.tail = line;
            var bSpr: HSprite = b.spr;
            var rtLib: SpriteLib = null;
            var groupName: String = (super.isLastCycle() ? "markArrow" : "smallBolt");
            var chooser: ((Int) -> Int) = Std.random;
            var lib2: SpriteLib = bSpr.lib;
            var first: Int = 0;
            if (groupName == null || first < 0 || !lib2.groups.exists(groupName) || (lib2.groups.get(groupName) : LibGroup).frames.length <= first) {
                throw "Unknown group " + groupName;
            }
            var currentGroup: LibGroup;
            currentGroup = (groupName == null ? lib2.currentGroup : lib2.groups.get(groupName));
            var n2: Int = (chooser == null ? Std.random : chooser)(currentGroup.frames.length);
                        if (rtLib != null) {
                if (rtLib.pages == null || rtLib.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName == null) {
                    bSpr.groupName = null;
                    bSpr.group = null;
                    bSpr.frameData = null;
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = rtLib;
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
            if (groupName != null && groupName != bSpr.groupName) {
                bSpr.groupName = groupName;
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                var lib4: SpriteLib = bSpr.lib;
                var groupName2: String = bSpr.groupName;
                var currentGroup2: LibGroup;
                currentGroup2 = (groupName2 == null ? lib4.currentGroup : lib4.groups.get(groupName2));
                bSpr.group = currentGroup2;
                var lib3: SpriteLib = bSpr.lib;
                var groupName3: String = bSpr.groupName;
                var currentGroup3: LibGroup;
                currentGroup3 = (groupName3 == null ? lib3.currentGroup : lib3.groups.get(groupName3));
                var frame: FrameData;
                frame = (currentGroup3 == null ? null : currentGroup3.frames[n2]);
                bSpr.frameData = frame;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}($n2)';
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
                bSpr.setFrame(n2);
            } else {
                bSpr.setEmptyTexture();
            }
            var curSkillInf2: Rows.StrikeRow = super.get_curSkillInf();
            var glowColor5: Int = cast(curSkillInf2.glowColor, Int);
            var value2: Null<Float> = cast 2;
            if (value2 == null) {
                value2 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(glowColor5, 1.2 * cast(value2, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.hitLightIntensity = 1.0 / n;
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
            this.owner._level.fx.shoot(super.get_shootX(), super.get_shootY(), (this.owner.dir == 1 ? 0.0 : 3.14), b.getTailColor());
            i++;
        }
        FlashLight.create(this.owner._level, super.get_shootX(), super.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
    }
}
