// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;
import ui.hud.Skill;

class GoldDigger extends tool.Cooldown.Weapon {
    public var evolved: Bool;

    public function new(o: en.Hero, i: tool.InventItem, _evolved: Bool) {
        this.evolved = false;
        super(o, i);
        this.evolved = _evolved;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.evolved && cast(this.itemInf.props.bonus, Float) < this.owner._level.game.data.money) {
            this.evolved = true;
            this.replaceItem();
            super.setCritFeedback(cast 99999);
        } else {
            if (this.evolved && this.owner._level.game.data.money < cast(this.itemInf.props.bonus, Float)) {
                this.evolved = false;
                this.replaceItem();
                super.stopCritFeedback();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null, (null : Null<Float>), null);
        if (super.isLastCycle()) {
            this.owner._level.viewport.shakeS(1.5, 2.0, 0.4);
            this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
        } else {
            this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
            this.owner._level.viewport.shakeS(0.45, 0.7, 0.3);
        }
        {
            var owner2: en.Hero = this.owner;
            var value: Float = 0.2 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int = (value > 0.0 ? 1 : -1);
                var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner2.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        this.owner.breakBreakableGround(this.owner.cx + this.owner.dir * 3, this.owner.cy);
        if (super.checkGroundHit(3)) {
            switch (super.get_cycle()) {
                case 0:
                    this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_golddigger_hit1.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                case 1:
                    this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_golddigger_hit2.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                case 2:
                    if (this.evolved) {
                        this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_golddigger_hit3_full.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                    } else {
                        this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_golddigger_hit3.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
                    }
                default:
                    throw "cycle exceed";
            }
            if (super.isLastCycle()) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var owner4: en.Hero;
                owner4 = this.owner;
                this.owner._level.fx.radiusExplosion((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24 * 3, (owner4.cy + owner4.yr) * 24.0, 3.5, 12292352, 0.25);
                var owner5: en.Hero;
                owner5 = this.owner;
                var item3: tool.InventItem;
                item3 = this.item;
                var n2: Int;
                n2 = (Std.int(cast(this.itemInf.props.range, Float)) : Int) * this.owner.dir;
                var assetsFxTile: tool.FxTileCache;
                assetsFxTile = Assets.fxTile;
                new pow.SeismicStomp(owner5, item3, false, true, n2, 16777215, null, assetsFxTile._fxBigGoldenRock[Std.random(assetsFxTile._fxBigGoldenRock.length)], null);
            }
            var owner6: en.Hero = this.owner;
            var owner7: en.Hero = this.owner;
            this.owner._level.fx.groundStones((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 24 * 3, (owner7.cy + owner7.yr) * 24.0, null, null);
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item4.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam261):
                    enumParam = enumParam261;
                case Active(enumParam262):
                    enumParam = enumParam262;
                case Talisman(enumParam263):
                    enumParam = enumParam263;
                case BagItem(enumParam264):
                    enumParam = enumParam264;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam265):
                    enumParam = enumParam265;
                case PreciousLoot(enumParam266):
                    enumParam = enumParam266;
                case Meta(enumParam267):
                    enumParam = enumParam267;
                case Perk(enumParam268):
                    enumParam = enumParam268;
                case Skin(enumParam269):
                    enumParam = enumParam269;
                case Head(enumParam270):
                    enumParam = enumParam270;
                case Aspect(enumParam271):
                    enumParam = enumParam271;
                case BossRushStatueUnlock(enumParam272):
                    enumParam = enumParam272;
            }
            item4._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item4._itemData;
        var anyHit: Bool = false;
        var owner8: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner8._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner8._team;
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
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var moneyRef: Float;
        var value: Float;
        var propsPrct2: Float;
        var value2: Float;
        super.hitFromWeapon(e, _cycle);
        var critMul: Float = 1.0;
        if (this.item.hasAffix("FilthyRich")) {
            var money: Int = this.owner._level.game.data.money;
            var propsCount: Null<Int> = (cast Data.affix.byId.get("FilthyRich") : Rows.AffixRow).props.count;
            var rand: libs.Rand = null;
            var flag: Bool = false;
            if (propsCount == null) {
                moneyRef = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(propsCount);
                switch (typeof2) {
                    case TInt, TFloat:
                        moneyRef = cast(propsCount, Float);
                    case TBool:
                        moneyRef = (cast(propsCount, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                            var propsCount2: Array<Float> = cast cast propsCount;
                            if (propsCount2.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    moneyRef = propsCount2[0];
                                } else {
                                    var propsCount3: Float = propsCount2[0];
                                    if (rand == null) {
                                        value = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value = 0.9 + rand.rand() * 0.20000000000000007;
                                    }
                                    var value3: Float = propsCount3 * value;
                                    var value4: Float = (Type.typeof(propsCount2[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3);
                                    moneyRef = value4;
                                }
                            } else {
                                if (flag) {
                                    moneyRef = (propsCount2[0] + propsCount2[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsCount4: Float = propsCount2[0];
                                        var propsCount5: Float = propsCount2[1];
                                        moneyRef = propsCount4 + Math.random() * (propsCount5 - propsCount4);
                                    } else {
                                        var propsCount6: Float = propsCount2[0];
                                        moneyRef = propsCount6 + rand.rand() * (propsCount2[1] - propsCount6);
                                    }
                                }
                            }
                    case TClass(String):
                                moneyRef = cast(Std.parseInt("0x" + (propsCount == null ? null : Std.string(propsCount)).substr(1, 999)), Int);
                    case TClass(_):
                                moneyRef = 0.0;
                    default:
                        moneyRef = 0.0;
                }
            }
            var propsPrct: Null<Float> = (cast Data.affix.byId.get("FilthyRich") : Rows.AffixRow).props.prct;
            var rand2: libs.Rand = null;
            var flag2: Bool = false;
            if (propsPrct == null) {
                propsPrct2 = 0.0;
            } else {
                var typeof3: Type.ValueType = Type.typeof(propsPrct);
                switch (typeof3) {
                    case TInt, TFloat:
                        propsPrct2 = cast(propsPrct, Float);
                    case TBool:
                        propsPrct2 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                            var propsPrct3: Array<Float> = cast cast propsPrct;
                            if (propsPrct3.length == 1) {
                                if (flag2 || Cdb.NO_RANDOM) {
                                    propsPrct2 = propsPrct3[0];
                                } else {
                                    var propsPrct4: Float = propsPrct3[0];
                                    if (rand2 == null) {
                                        value2 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        value2 = 0.9 + rand2.rand() * 0.20000000000000007;
                                    }
                                    var value5: Float = propsPrct4 * value2;
                                    var value6: Float = (Type.typeof(propsPrct3[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    propsPrct2 = value6;
                                }
                            } else {
                                if (flag2) {
                                    propsPrct2 = (propsPrct3[0] + propsPrct3[1]) * 0.5;
                                } else {
                                    if (rand2 == null) {
                                        var propsPrct5: Float = propsPrct3[0];
                                        var propsPrct6: Float = propsPrct3[1];
                                        propsPrct2 = propsPrct5 + Math.random() * (propsPrct6 - propsPrct5);
                                    } else {
                                        var propsPrct7: Float = propsPrct3[0];
                                        propsPrct2 = propsPrct7 + rand2.rand() * (propsPrct3[1] - propsPrct7);
                                    }
                                }
                            }
                    case TClass(String):
                                propsPrct2 = cast(Std.parseInt("0x" + (propsPrct == null ? null : Std.string(propsPrct)).substr(1, 999)), Int);
                    case TClass(_):
                                propsPrct2 = 0.0;
                    default:
                        propsPrct2 = 0.0;
                }
            }
            var prctRef: Float = propsPrct2 - 1.0;
            var bonusCritMul: Float = money / moneyRef * prctRef;
            critMul += bonusCritMul;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.evolved);
        atk.critMul *= critMul;
        tool.atk.AttackUtils.hit(atk, e);
        e.bump(cast(((super.isLastCycle() ? this.itemInf.props.bump : 0.2) : Null<Float>), Float) * this.owner.dir * e.getDiminishingFactor(52, 2, 10, null), 0.0, null);
        if (atk.inflictedDmg > 0 && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob()) {
            var variance: Float = 1.0 + Math.random() * cast(this.itemInf.props.prct, Float);
            this.dropGold(Std.int(cast(this.itemInf.props.count, Int) * variance), Std.int(cast(this.itemInf.props.size, Float) * variance), e);
        }
    }

    public function drop(amount: Int, from: Entity): Void {
        var value: Float = ((from.cy + from.yr) * 24.0 - from.hei * 0.5) / 24.0;
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this.owner._level, from.cx, Std.int(value));
        droppedGold.dy = -(0.3 + Math.random() * 0.2);
        var value2: Float = -0.15 + Math.random() * 0.55;
        var owner: en.Hero = this.owner;
        droppedGold.dx = value2 * (from == null ? owner.dir : {
            var ownerX = (owner.cx + owner.xr) * 24.0;
            (from.cx + from.xr) * 24.0 < ownerX ? -1 : 1;
        });
    }

    public function dropGold(goldAmount: Int, dropNumber: Int, from: Entity): Void {
        var totalDropped: Int = 0;
        var i: Int = 0;
        var n: Int = dropNumber - 1;
        while (i < n) {
            i++;
            var droppedAmount: Int = Math.floor(goldAmount / dropNumber);
            totalDropped += droppedAmount;
            this.drop(droppedAmount, from);
        }
        if (goldAmount - totalDropped > 0) {
            this.drop(goldAmount - totalDropped, from);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (this.evolved) {
            var evolvedAnim: String = cinf.props.altAnim;
            if (evolvedAnim != null) {
                var a: AnimManager;
                a = this.owner.spr.get_anim().play(evolvedAnim, null, null).stopOnLastFrame();
                var cinfAnimSpd2: Float;
                if (cinf.animSpd != null) {
                    var cinfAnimSpd: Float;
                    cinfAnimSpd = cast(cinf.animSpd, Float);
                    cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
                } else {
                    cinfAnimSpd2 = 1.0;
                }
                var speed: Float;
                speed = cinfAnimSpd2 * super.get_curSkill().getCastSpeed();
                if (!a.destroyed && a.stack.length > 0) {
                    a.stack[a.stack.length - 1].speed = speed;
                }
                if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                    a.reverse();
                }
            }
        } else {
            super.dynOnAttackAnim(s, cinf);
        }
    }

    public function replaceItem(): Void {
        var newItem: tool.InventItem = this.item.clone(true, this.itemInf.commonProps.item);
        this.owner.inventory.replace(this.item, newItem);
        this.item = newItem;
        var item: tool.InventItem = this.item;
        var enumParam: String;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(enumParam55):
                    enumParam = enumParam55;
                case Active(enumParam56):
                    enumParam = enumParam56;
                case Talisman(enumParam57):
                    enumParam = enumParam57;
                case BagItem(enumParam58):
                    enumParam = enumParam58;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam59):
                    enumParam = enumParam59;
                case PreciousLoot(enumParam60):
                    enumParam = enumParam60;
                case Meta(enumParam61):
                    enumParam = enumParam61;
                case Perk(enumParam62):
                    enumParam = enumParam62;
                case Skin(enumParam63):
                    enumParam = enumParam63;
                case Head(enumParam64):
                    enumParam = enumParam64;
                case Aspect(enumParam65):
                    enumParam = enumParam65;
                case BossRushStatueUnlock(enumParam66):
                    enumParam = enumParam66;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        this.itemInf = item._itemData;
        if (super.get_hudSkill() != null) {
            var hudSkill: Skill = super.get_hudSkill();
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam67):
                    enumParam = enumParam67;
                case Active(enumParam68):
                    enumParam = enumParam68;
                case Talisman(enumParam69):
                    enumParam = enumParam69;
                case BagItem(enumParam70):
                    enumParam = enumParam70;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam71):
                    enumParam = enumParam71;
                case PreciousLoot(enumParam72):
                    enumParam = enumParam72;
                case Meta(enumParam73):
                    enumParam = enumParam73;
                case Perk(enumParam74):
                    enumParam = enumParam74;
                case Skin(enumParam75):
                    enumParam = enumParam75;
                case Head(enumParam76):
                    enumParam = enumParam76;
                case Aspect(enumParam77):
                    enumParam = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    enumParam = enumParam78;
            }
            hudSkill.setIcon(Assets.getItem(enumParam));
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
