// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class BulletBlade extends tool.Weapon {
    public var castBullets: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.castBullets = true;
        super(o, i);
    }

    public override function get_shootX(): Float {
        var owner: en.Hero = this.owner;
        var ownerX: Float = (owner.cx + owner.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var props: Data.Weapon_strikeChain_props = super.get_curSkillInf().props;
        var bump: Null<Float> = (props.bump == null ? cast 0 : super.get_curSkillInf().props.bump);
        return ownerX + ownerDir * (10.0 + 50.0 * cast(bump, Float));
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
                    var absDiff: Float;
                    if (owner2.get_pf() == null) {
                        absDiff = 0.0;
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
                        var diff: Float;
                        diff = ownerX - left;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value2 < absDiff) {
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
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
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
                    case Weapon(id):
                        enumParam = id;
                    case Active(id):
                        enumParam = id;
                    case Talisman(id):
                        enumParam = id;
                    case BagItem(id):
                        enumParam = id;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(id):
                        enumParam = id;
                    case PreciousLoot(id):
                        enumParam = id;
                    case Meta(id):
                        enumParam = id;
                    case Perk(id):
                        enumParam = id;
                    case Skin(id):
                        enumParam = id;
                    case Head(id):
                        enumParam = id;
                    case Aspect(id):
                        enumParam = id;
                    case BossRushStatueUnlock(id):
                        enumParam = id;
                }
                flag2 = enumParam != null;
            }
            var hasAmmo: Bool;
            if (flag2) {
                if (item2._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    switch (item2.kind) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    item2._itemData = dataItem.byId.get(enumParam);
                }
                hasAmmo = item2._itemData.commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            flag = !hasAmmo || this.item.ammo > 0;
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
                var curSkillInf: Data.Weapon_strikeChain;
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
                var rand: Null<Float>;
                rand = (0.9 + Math.random() * 0.20000000000000007) * cast(spd, Float);
                if (rand == null) {
                    rand = 1.0;
                }
                var b: en.Bullet;
                b = new en.Bullet(shooter, atk, ang, rand, "smallArrow");
                b.init();
                b.shootFromWeapon(this);
                var item3: tool.InventItem;
                item3 = this.item;
                var flag4: Bool;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    flag4 = false;
                } else {
                    switch (item3.kind) {
                        case Weapon(id):
                            enumParam = id;
                        case Active(id):
                            enumParam = id;
                        case Talisman(id):
                            enumParam = id;
                        case BagItem(id):
                            enumParam = id;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(id):
                            enumParam = id;
                        case PreciousLoot(id):
                            enumParam = id;
                        case Meta(id):
                            enumParam = id;
                        case Perk(id):
                            enumParam = id;
                        case Skin(id):
                            enumParam = id;
                        case Head(id):
                            enumParam = id;
                        case Aspect(id):
                            enumParam = id;
                        case BossRushStatueUnlock(id):
                            enumParam = id;
                    }
                    flag4 = enumParam != null;
                }
                var hasAmmo: Bool;
                if (flag4) {
                    if (item3._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        switch (item3.kind) {
                            case Weapon(id):
                                enumParam = id;
                            case Active(id):
                                enumParam = id;
                            case Talisman(id):
                                enumParam = id;
                            case BagItem(id):
                                enumParam = id;
                            case __D_Passive:
                                enumParam = null;
                            case Consumable(id):
                                enumParam = id;
                            case PreciousLoot(id):
                                enumParam = id;
                            case Meta(id):
                                enumParam = id;
                            case Perk(id):
                                enumParam = id;
                            case Skin(id):
                                enumParam = id;
                            case Head(id):
                                enumParam = id;
                            case Aspect(id):
                                enumParam = id;
                            case BossRushStatueUnlock(id):
                                enumParam = id;
                        }
                        item3._itemData = dataItem2.byId.get(enumParam);
                    }
                    hasAmmo = item3._itemData.commonProps.ammo != null;
                } else {
                    hasAmmo = false;
                }
                b.canStickInWall = !hasAmmo;
                var curSkillInf2: Data.Weapon_strikeChain;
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
                b.maxDist = (cast Const.value0("ShootRange")) * 1.5 * 24.0;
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
