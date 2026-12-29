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
        var owner2: en.Hero = this.owner;
        var var14: Float = (owner2.cx + owner2.xr) * 24.0;
        var ownerDir: Float = this.owner.dir;
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        var var18: Null<Float> = (props2.bump == null ? cast 0 : super.get_curSkillInf().props.bump);
        return var14 + ownerDir * (10.0 + 50.0 * cast(var18, Float));
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        if (super.get_curSkillInf().props.bump != null) {
            {
                var owner2: en.Hero = this.owner;
                var var98: Float = (this.owner.dir : Float) * (cast(super.get_curSkillInf().props.bump, Float));
                if (owner2.life > 0 && !owner2.destroyed) {
                    var bumpDir: Int = (var98 > 0.0 ? 1 : -1);
                    var var109: Float;
                    var109 = 0.5 + (owner2.dx + owner2.bdx + (var98 < 0.0 ? -var98 : var98)) * 5.0;
                    var var111: Float;
                    if (owner2.get_pf() == null) {
                        var111 = 0.0;
                    } else {
                        var ownerX: Float;
                        ownerX = owner2.cx + owner2.xr;
                        var var117: Int;
                        if (bumpDir == -1) {
                            var117 = owner2.get_pf().left;
                        } else {
                            var pf: Platform;
                            pf = owner2.get_pf();
                            var117 = pf.left + pf.wid - 1 + 1;
                        }
                        var var122: Float;
                        var122 = ownerX - var117;
                        var111 = (var122 < 0.0 ? -var122 : var122);
                    }
                    if (var109 < var111) {
                        (cast owner2 : Entity).bump(var98, 0.0, true);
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
            var var127: tool.Team = owner3._team;
            e = var127.opponentsIterator.reset(var127);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        var var38: String;
        var var173: Bool;
        if (this.castBullets) {
            var item2: tool.InventItem = this.item;
            var var40: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var40 = false;
            } else {
                switch (item2.kind) {
                    case Weapon(enumParam488):
                        var38 = enumParam488;
                    case Active(enumParam489):
                        var38 = enumParam489;
                    case Talisman(enumParam490):
                        var38 = enumParam490;
                    case BagItem(enumParam491):
                        var38 = enumParam491;
                    case __D_Passive:
                        var38 = null;
                    case Consumable(enumParam492):
                        var38 = enumParam492;
                    case PreciousLoot(enumParam493):
                        var38 = enumParam493;
                    case Meta(enumParam494):
                        var38 = enumParam494;
                    case Perk(enumParam495):
                        var38 = enumParam495;
                    case Skin(enumParam496):
                        var38 = enumParam496;
                    case Head(enumParam497):
                        var38 = enumParam497;
                    case Aspect(enumParam498):
                        var38 = enumParam498;
                    case BossRushStatueUnlock(enumParam499):
                        var38 = enumParam499;
                }
                var40 = var38 != null;
            }
            var var46: Bool;
            if (var40) {
                if (item2._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    switch (item2.kind) {
                        case Weapon(enumParam500):
                            var38 = enumParam500;
                        case Active(enumParam501):
                            var38 = enumParam501;
                        case Talisman(enumParam502):
                            var38 = enumParam502;
                        case BagItem(enumParam503):
                            var38 = enumParam503;
                        case __D_Passive:
                            var38 = null;
                        case Consumable(enumParam504):
                            var38 = enumParam504;
                        case PreciousLoot(enumParam505):
                            var38 = enumParam505;
                        case Meta(enumParam506):
                            var38 = enumParam506;
                        case Perk(enumParam507):
                            var38 = enumParam507;
                        case Skin(enumParam508):
                            var38 = enumParam508;
                        case Head(enumParam509):
                            var38 = enumParam509;
                        case Aspect(enumParam510):
                            var38 = enumParam510;
                        case BossRushStatueUnlock(enumParam511):
                            var38 = enumParam511;
                    }
                    item2._itemData = dataItem.byId.get(var38);
                }
                var46 = item2._itemData.commonProps.ammo != null;
            } else {
                var46 = false;
            }
            var173 = !var46 || this.item.ammo > 0;
        } else {
            var173 = false;
        }
        if (var173) {
            var n: Null<Int> = super.get_curSkillInf().props.count;
            var spd: Null<Float>;
            spd = (super.get_curSkillInf().props.speed == null ? 1.0 : super.get_curSkillInf().props.speed);
            for (i in 0...n) {
                if (!super.consumeAmmo()) {
                    break;
                }
                var atk: tool.atk.AttackData;
                atk = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                curSkillInf = super.get_curSkillInf();
                var dmgPower: Dynamic = curSkillInf.props.power2;
        var dmgRng: libs.Rand = null;
        var dmgDet: Bool = false;
        var var193: Float;
        if (dmgPower == null) {
            var193 = 0.0;
        } else {
            switch (Type.typeof(dmgPower)) {
                case TInt, TFloat:
                    var193 = cast(dmgPower, Float);
                case TBool:
                    var193 = (cast(dmgPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                        var dmgArr: Array<Float> = dmgPower;
                        if (dmgArr.length == 1) {
                            if (dmgDet || Cdb.NO_RANDOM) {
                                var193 = dmgArr[0];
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
                                var193 = ((Type.typeof(dmgArr[0]) == Type.ValueType.TInt ? Std.int((dmgVal > 0.0 ? dmgVal + 0.5 : (dmgVal < 0.0 ? dmgVal - 0.5 : 0.0))) : dmgVal));
                            }
                        } else {
                            if (dmgDet) {
                                var193 = (dmgArr[0] + dmgArr[1]) * 0.5;
                            } else {
                                if (dmgRng == null) {
                                    var dmgLo: Float;
                                    dmgLo = dmgArr[0];
                                    var dmgHi: Float = dmgArr[1];
                                    var193 = dmgLo + Math.random() * (dmgHi - dmgLo);
                                } else {
                                    var dmgLow: Float;
                                    dmgLow = dmgArr[0];
                                    var193 = dmgLow + dmgRng.rand() * (dmgArr[1] - dmgLow);
                                }
                            }
                        }
                    
                case TClass(String):
                            var38 = ((dmgPower == null ? null : Std.string(dmgPower))).substr(1, 999);
                            var193 = cast(Std.parseInt("0x" + var38), Int);
                        
                default:
                    var193 = 0.0;
            }
        }
        atk.overrideBaseDamage(var193 / cast(n, Int));
                atk.addTag(14);
                atk.breachBonus = (super.isLastCycle() ? 0.5 : -0.8);
                var ang: Float = (((this.owner.dir == 1 ? 0.0 : 3.14)) + ((n == 1 ? 0.0 : this.owner.dir * cast(super.get_curSkillInf().props.range, Float) * (-0.5 + i / (cast(n, Int) - 1)))));
                var shooter: en.Hero = this.owner;
                var var320: Null<Float>;
                var320 = (0.9 + Math.random() * 0.20000000000000007) * cast(spd, Float);
                if (var320 == null) {
                    var320 = 1.0;
                }
                var b: en.Bullet;
                b = new en.Bullet(shooter, atk, ang, var320, "smallArrow");
                b.init();
                b.shootFromWeapon(this);
                var item3: tool.InventItem;
                item3 = this.item;
                var var351: Bool;
                if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                    var351 = false;
                } else {
                    switch (item3.kind) {
                        case Weapon(enumParam512):
                            var38 = enumParam512;
                        case Active(enumParam513):
                            var38 = enumParam513;
                        case Talisman(enumParam514):
                            var38 = enumParam514;
                        case BagItem(enumParam515):
                            var38 = enumParam515;
                        case __D_Passive:
                            var38 = null;
                        case Consumable(enumParam516):
                            var38 = enumParam516;
                        case PreciousLoot(enumParam517):
                            var38 = enumParam517;
                        case Meta(enumParam518):
                            var38 = enumParam518;
                        case Perk(enumParam519):
                            var38 = enumParam519;
                        case Skin(enumParam520):
                            var38 = enumParam520;
                        case Head(enumParam521):
                            var38 = enumParam521;
                        case Aspect(enumParam522):
                            var38 = enumParam522;
                        case BossRushStatueUnlock(enumParam523):
                            var38 = enumParam523;
                    }
                    var351 = var38 != null;
                }
                var var71: Bool;
                if (var351) {
                    if (item3._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        switch (item3.kind) {
                            case Weapon(enumParam524):
                                var38 = enumParam524;
                            case Active(enumParam525):
                                var38 = enumParam525;
                            case Talisman(enumParam526):
                                var38 = enumParam526;
                            case BagItem(enumParam527):
                                var38 = enumParam527;
                            case __D_Passive:
                                var38 = null;
                            case Consumable(enumParam528):
                                var38 = enumParam528;
                            case PreciousLoot(enumParam529):
                                var38 = enumParam529;
                            case Meta(enumParam530):
                                var38 = enumParam530;
                            case Perk(enumParam531):
                                var38 = enumParam531;
                            case Skin(enumParam532):
                                var38 = enumParam532;
                            case Head(enumParam533):
                                var38 = enumParam533;
                            case Aspect(enumParam534):
                                var38 = enumParam534;
                            case BossRushStatueUnlock(enumParam535):
                                var38 = enumParam535;
                        }
                        item3._itemData = dataItem2.byId.get(var38);
                    }
                    var71 = item3._itemData.commonProps.ammo != null;
                } else {
                    var71 = false;
                }
                b.canStickInWall = !var71;
                var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                curSkillInf2 = super.get_curSkillInf();
                b.tail = en.BulletTail.Line(cast(curSkillInf2.glowColor, Int), 0.7, null);
                var bSpr: HSprite;
                bSpr = b.spr;
                var rtVisualLibrary306:SpriteLib = null;
                var rtVisualFrame306:Int = 0;
                if (rtVisualLibrary306 != null) {
                    if (rtVisualLibrary306.pages == null || rtVisualLibrary306.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (bSpr.allocated && bSpr.lib != null) {
                        bSpr.lib.removeChild(bSpr);
                    }
                    bSpr.lib = rtVisualLibrary306;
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
                var38 = bSpr.groupName;
                if ("auraShard" != var38) {
                    bSpr.groupName = "auraShard";
                }
                if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                    var lib3: SpriteLib;
                    lib3 = bSpr.lib;
                    var groupName2: String;
                    groupName2 = bSpr.groupName;
                    bSpr.group = ((groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2)));
                    var lib2: SpriteLib;
                    lib2 = bSpr.lib;
                    var38 = bSpr.groupName;
                    var var408: LibGroup;
                    var408 = (var38 == null ? lib2.currentGroup : lib2.groups.get(var38));
                    bSpr.frameData = ((var408 == null ? null : var408.frames[rtVisualFrame306]));
                    if (bSpr.frameData == null) {
                        throw 'Unknown frame: ${bSpr.groupName}(${rtVisualFrame306})';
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
                    bSpr.setFrame(rtVisualFrame306);
                } else {
                    bSpr.setEmptyTexture();
                }
                b.maxDist = (cast 11) * 1.5 * 24.0;
                if (cast(n, Int) > 1) {
                    b.offsetOrigin(0.0, 2 * cast(n, Int) * (-0.5 + i / (cast(n, Int) - 1)));
                    var var478: Float;
                    var478 = 0.15 * i / (cast(n, Int) - 1) + Math.random() * 0.06 * (Std.random(2) * 2 - 1);
                    b.bulletDelayF = (var478 <= 0.0 ? 0.0 : 60.0 * var478);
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
