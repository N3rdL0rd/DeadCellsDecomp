// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class BulletBlade extends tool.Cooldown.Weapon {
    public var castBullets: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.castBullets = true;
        super(o, i);
    }

    public override function get_shootX(): Float {
        var owner: en.Hero = this.owner;
        var value: Float = (owner.cx + owner.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
        var bump: Null<Float> = (props.bump == null ? cast 0 : super.get_curSkillInf().props.bump);
        return value + ownerDir * (10.0 + 50.0 * cast(bump, Float));
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        if (super.get_curSkillInf().props.bump != null) {
            {
                var owner2: en.Hero = this.owner;
                var value: Float = (this.owner.dir : Float) * (cast(super.get_curSkillInf().props.bump, Float));
                if (owner2.life > 0 && !owner2.destroyed) {
                    var bumpDir: Int = (value > 0.0 ? 1 : -1);
                    var value2: Float;
                    value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                    var value3: Float;
                    if (owner2.get_pf() == null) {
                        value3 = 0.0;
                    } else {
                        var ownerX: Float;
                        ownerX = owner2.cx + owner2.xr;
                        var left: Int;
                        if (bumpDir == -1) {
                            left = owner2.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = owner2.get_pf();
                            left = pf.left + pf.wid - 1 + 1;
                        }
                        var value4: Float;
                        value4 = ownerX - left;
                        value3 = (value4 < 0.0 ? -value4 : value4);
                    }
                    if (value2 < value3) {
                        (cast owner2 : Entity).bump(value, 0.0, true);
                    }
                }
            }
        }
        var anyHit: Bool = false;
        this.castBullets = true;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        var enumParam: String;
        var flag: Bool;
        if (this.castBullets) {
            var item2: tool.InventItem = this.item;
            var flag2: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag2 = false;
            } else {
                switch (item2.kind) {
                    case Weapon(enumParam488):
                        enumParam = enumParam488;
                    case Active(enumParam489):
                        enumParam = enumParam489;
                    case Talisman(enumParam490):
                        enumParam = enumParam490;
                    case BagItem(enumParam491):
                        enumParam = enumParam491;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam492):
                        enumParam = enumParam492;
                    case PreciousLoot(enumParam493):
                        enumParam = enumParam493;
                    case Meta(enumParam494):
                        enumParam = enumParam494;
                    case Perk(enumParam495):
                        enumParam = enumParam495;
                    case Skin(enumParam496):
                        enumParam = enumParam496;
                    case Head(enumParam497):
                        enumParam = enumParam497;
                    case Aspect(enumParam498):
                        enumParam = enumParam498;
                    case BossRushStatueUnlock(enumParam499):
                        enumParam = enumParam499;
                }
                flag2 = enumParam != null;
            }
            var flag3: Bool;
            if (flag2) {
                if (item2._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    switch (item2.kind) {
                        case Weapon(enumParam500):
                            enumParam = enumParam500;
                        case Active(enumParam501):
                            enumParam = enumParam501;
                        case Talisman(enumParam502):
                            enumParam = enumParam502;
                        case BagItem(enumParam503):
                            enumParam = enumParam503;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam504):
                            enumParam = enumParam504;
                        case PreciousLoot(enumParam505):
                            enumParam = enumParam505;
                        case Meta(enumParam506):
                            enumParam = enumParam506;
                        case Perk(enumParam507):
                            enumParam = enumParam507;
                        case Skin(enumParam508):
                            enumParam = enumParam508;
                        case Head(enumParam509):
                            enumParam = enumParam509;
                        case Aspect(enumParam510):
                            enumParam = enumParam510;
                        case BossRushStatueUnlock(enumParam511):
                            enumParam = enumParam511;
                    }
                    item2._itemData = dataItem.byId.get(enumParam);
                }
                flag3 = item2._itemData.commonProps.ammo != null;
            } else {
                flag3 = false;
            }
            flag = !flag3 || this.item.ammo > 0;
        } else {
            flag = false;
        }
        if (flag) {
            var n: Null<Int> = super.get_curSkillInf().props.count;
            var spd: Null<Float>;
            spd = (super.get_curSkillInf().props.speed == null ? 1.0 : super.get_curSkillInf().props.speed);
            for (i in 0...n) {
                if (!super.consumeAmmo()) {
                    break;
                }
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var curSkillInf: Rows.StrikeRow;
                curSkillInf = super.get_curSkillInf();
                var dmgPower: Dynamic = curSkillInf.props.power2;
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
                case TClass(Array):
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

                case TClass(String):
                            enumParam = ((dmgPower == null ? null : Std.string(dmgPower))).substr(1, 999);
                            dmgPower2 = cast(Std.parseInt("0x" + enumParam), Int);

                default:
                    dmgPower2 = 0.0;
            }
        }
        atk.overrideBaseDamage(dmgPower2 / cast(n, Int));
                atk.addTag(14);
                atk.breachBonus = (super.isLastCycle() ? 0.5 : -0.8);
                var ang: Float = (((this.owner.dir == 1 ? 0.0 : 3.14)) + ((n == 1 ? 0.0 : this.owner.dir * cast(super.get_curSkillInf().props.range, Float) * (-0.5 + i / (cast(n, Int) - 1)))));
                var shooter: en.Hero = this.owner;
                var value5: Null<Float>;
                value5 = (0.9 + Math.random() * 0.20000000000000007) * cast(spd, Float);
                if (value5 == null) {
                    value5 = 1.0;
                }
                var b: en.Bullet;
                b = new en.Bullet(shooter, atk, ang, value5, "smallArrow");
                b.init();
                b.shootFromWeapon(this);
                var item3: tool.InventItem;
                item3 = this.item;
                var flag4: Bool;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    flag4 = false;
                } else {
                    switch (item3.kind) {
                        case Weapon(enumParam512):
                            enumParam = enumParam512;
                        case Active(enumParam513):
                            enumParam = enumParam513;
                        case Talisman(enumParam514):
                            enumParam = enumParam514;
                        case BagItem(enumParam515):
                            enumParam = enumParam515;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam516):
                            enumParam = enumParam516;
                        case PreciousLoot(enumParam517):
                            enumParam = enumParam517;
                        case Meta(enumParam518):
                            enumParam = enumParam518;
                        case Perk(enumParam519):
                            enumParam = enumParam519;
                        case Skin(enumParam520):
                            enumParam = enumParam520;
                        case Head(enumParam521):
                            enumParam = enumParam521;
                        case Aspect(enumParam522):
                            enumParam = enumParam522;
                        case BossRushStatueUnlock(enumParam523):
                            enumParam = enumParam523;
                    }
                    flag4 = enumParam != null;
                }
                var flag5: Bool;
                if (flag4) {
                    if (item3._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        switch (item3.kind) {
                            case Weapon(enumParam524):
                                enumParam = enumParam524;
                            case Active(enumParam525):
                                enumParam = enumParam525;
                            case Talisman(enumParam526):
                                enumParam = enumParam526;
                            case BagItem(enumParam527):
                                enumParam = enumParam527;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(enumParam528):
                                enumParam = enumParam528;
                            case PreciousLoot(enumParam529):
                                enumParam = enumParam529;
                            case Meta(enumParam530):
                                enumParam = enumParam530;
                            case Perk(enumParam531):
                                enumParam = enumParam531;
                            case Skin(enumParam532):
                                enumParam = enumParam532;
                            case Head(enumParam533):
                                enumParam = enumParam533;
                            case Aspect(enumParam534):
                                enumParam = enumParam534;
                            case BossRushStatueUnlock(enumParam535):
                                enumParam = enumParam535;
                        }
                        item3._itemData = dataItem2.byId.get(enumParam);
                    }
                    flag5 = item3._itemData.commonProps.ammo != null;
                } else {
                    flag5 = false;
                }
                b.canStickInWall = !flag5;
                var curSkillInf2: Rows.StrikeRow;
                curSkillInf2 = super.get_curSkillInf();
                b.tail = en.BulletTail.Line(cast(curSkillInf2.glowColor, Int), 0.7, null);
                var bSpr: HSprite;
                bSpr = b.spr;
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
                enumParam = bSpr.groupName;
                if ("auraShard" != enumParam) {
                    bSpr.groupName = "auraShard";
                }
                if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                    var lib3: SpriteLib;
                    lib3 = bSpr.lib;
                    var groupName: String;
                    groupName = bSpr.groupName;
                    bSpr.group = ((groupName == null ? lib3.currentGroup : lib3.groups.get(groupName)));
                    var lib2: SpriteLib;
                    lib2 = bSpr.lib;
                    enumParam = bSpr.groupName;
                    var currentGroup: LibGroup;
                    currentGroup = (enumParam == null ? lib2.currentGroup : lib2.groups.get(enumParam));
                    bSpr.frameData = ((currentGroup == null ? null : currentGroup.frames[rtVisualFrame]));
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
                b.maxDist = (cast 11) * 1.5 * 24.0;
                if (cast(n, Int) > 1) {
                    b.offsetOrigin(0.0, 2 * cast(n, Int) * (-0.5 + i / (cast(n, Int) - 1)));
                    var value6: Float;
                    value6 = 0.15 * i / (cast(n, Int) - 1) + Math.random() * 0.06 * (Std.random(2) * 2 - 1);
                    b.bulletDelayF = (value6 <= 0.0 ? 0.0 : 60.0 * value6);
                }
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (Std.is(e, en.Mob) && e.life > 0 && !e.destroyed) {
            this.castBullets = false;
        }
    }
}
