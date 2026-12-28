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
            var var87: Float = 0.2 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var var91: Int = (var87 > 0.0 ? 1 : -1);
                var var99: Float = 0.5 + (owner2.dx + owner2.bdx + (var87 < 0.0 ? -var87 : var87)) * 5.0;
                var var101: Float;
                if (owner2.get_pf() == null) {
                    var101 = 0.0;
                } else {
                    var var104: Float;
                    var104 = owner2.cx + owner2.xr;
                    var var106: Int;
                    if (var91 == -1) {
                        var106 = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        var106 = pf.left + pf.wid - 1 + 1;
                    }
                    var var113: Float;
                    var113 = var104 - var106;
                    var101 = (var113 < 0.0 ? -var113 : var113);
                }
                if (var99 < var101) {
                    (cast owner2 : Entity).bump(var87, 0.0, true);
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
                var var199: Int;
                var199 = (Std.int(cast(this.itemInf.props.range, Float)) : Int) * this.owner.dir;
                var assetsFxTile: tool.FxTileCache;
                assetsFxTile = Assets.fxTile;
                new pow.SeismicStomp(owner5, item3, false, true, var199, 16777215, null, assetsFxTile._fxBigGoldenRock[Std.random(assetsFxTile._fxBigGoldenRock.length)], null);
            }
            var owner6: en.Hero = this.owner;
            var owner7: en.Hero = this.owner;
            this.owner._level.fx.groundStones((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 24 * 3, (owner7.cy + owner7.yr) * 24.0, null, null);
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item4.kind;
            var var55: String;
            switch (kind2) {
                case Weapon(enumParam261):
                    var55 = enumParam261;
                case Active(enumParam262):
                    var55 = enumParam262;
                case Talisman(enumParam263):
                    var55 = enumParam263;
                case BagItem(enumParam264):
                    var55 = enumParam264;
                case __D_Passive:
                    var55 = null;
                case Consumable(enumParam265):
                    var55 = enumParam265;
                case PreciousLoot(enumParam266):
                    var55 = enumParam266;
                case Meta(enumParam267):
                    var55 = enumParam267;
                case Perk(enumParam268):
                    var55 = enumParam268;
                case Skin(enumParam269):
                    var55 = enumParam269;
                case Head(enumParam270):
                    var55 = enumParam270;
                case Aspect(enumParam271):
                    var55 = enumParam271;
                case BossRushStatueUnlock(enumParam272):
                    var55 = enumParam272;
            }
            item4._itemData = dataItem.byId.get(var55);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item4._itemData;
        var anyHit: Bool = false;
        var owner8: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner8._team == null) {
            e = null;
        } else {
            var var252: tool.Team = owner8._team;
            e = var252.opponentsIterator.reset(var252);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var moneyRef: Float;
        var typeof2: Type.ValueType;
        var var45: String;
        var var34: Array<Float>;
        var var72: Float;
        var var39: Float;
        var var82: Float;
        var var94: Float;
        var var107: Float;
        var var125: Float;
        var var141: Float;
        var var149: Float;
        var var185: Float;
        var typeof3: Type.ValueType;
        var var311: String;
        var var196: Array<Float>;
        var var209: Float;
        var var218: Float;
        var var223: Float;
        var var235: Float;
        var var250: Float;
        var var268: Float;
        var var284: Float;
        var var292: Float;
        var var327: Null<Float>;
        super.hitFromWeapon(e, _cycle);
        var critMul: Float = 1.0;
        if (this.item.hasAffix("FilthyRich")) {
            var money: Int = this.owner._level.game.data.money;
            var propsCount: Null<Int> = (cast Data.affix.byId.get("FilthyRich") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.count;
            if (propsCount == null) {
                moneyRef = 0.0;
            } else {
                typeof2 = Type.typeof(propsCount);
                switch (typeof2) {
                    case TInt, TFloat:
                        moneyRef = cast(propsCount, Float);
                    case TBool:
                        moneyRef = (cast(propsCount, Bool) == true ? 1.0 : 0.0);
                    case TClass(var31):
                        if (var31 != hl.types.ArrayBase) {
                            if (var31 != String) {
                                moneyRef = 0.0;
                            } else {
                                if (propsCount == null) {
                                    var45 = null;
                                } else {
                                    var45 = Std.string(propsCount);
                                }
                                moneyRef = cast(Std.parseInt("0x" + var45.substr(1, 999)), Int);
                            }
                        } else {
                            var34 = cast cast propsCount;
                            if (var34.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var72 = var34[0];
                                    if (null == null) {
                                        var39 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var82 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var82;
                                        var39 = 0.9 + ((Std.int(var82) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var94 = var72 * var39;
                                    if (Type.typeof(var34[0]) == Type.ValueType.TInt) {
                                        var107 = Std.int((var94 > 0.0 ? var94 + 0.5 : (var94 < 0.0 ? var94 - 0.5 : 0.0)));
                                    } else {
                                        var107 = var94;
                                    }
                                    moneyRef = var107;
                                } else {
                                    moneyRef = var34[0];
                                }
                            } else {
                                if (false) {
                                    moneyRef = (var34[0] + var34[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var125 = var34[0];
                                        moneyRef = var125 + Math.random() * (var34[1] - var125);
                                    } else {
                                        var141 = var34[0];
                                        var149 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var149;
                                        moneyRef = var141 + ((Std.int(var149) & 1073741823) : Int) % 10007 / 10007.0 * (var34[1] - var141);
                                    }
                                }
                            }
                        }
                    default:
                        moneyRef = 0.0;
                }
            }
            var propsPrct: Null<Float> = (cast Data.affix.byId.get("FilthyRich") : { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; }).props.prct;
            if (propsPrct == null) {
                var185 = 0.0;
            } else {
                typeof3 = Type.typeof(propsPrct);
                switch (typeof3) {
                    case TInt, TFloat:
                        var185 = cast(propsPrct, Float);
                    case TBool:
                        var185 = (cast(propsPrct, Bool) == true ? 1.0 : 0.0);
                    case TClass(var192):
                        if (var192 != hl.types.ArrayBase) {
                            if (var192 != String) {
                                var185 = 0.0;
                            } else {
                                if (propsPrct == null) {
                                    var311 = null;
                                } else {
                                    var311 = Std.string(propsPrct);
                                }
                                var185 = cast(Std.parseInt("0x" + var311.substr(1, 999)), Int);
                            }
                        } else {
                            var196 = cast cast propsPrct;
                            if (var196.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var209 = var196[0];
                                    if (null == null) {
                                        var218 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var223 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var223;
                                        var218 = 0.9 + ((Std.int(var223) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var235 = var209 * var218;
                                    if (Type.typeof(var196[0]) == Type.ValueType.TInt) {
                                        var250 = Std.int((var235 > 0.0 ? var235 + 0.5 : (var235 < 0.0 ? var235 - 0.5 : 0.0)));
                                    } else {
                                        var250 = var235;
                                    }
                                    var185 = var250;
                                } else {
                                    var185 = var196[0];
                                }
                            } else {
                                if (false) {
                                    var185 = (var196[0] + var196[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var268 = var196[0];
                                        var185 = var268 + Math.random() * (var196[1] - var268);
                                    } else {
                                        var284 = var196[0];
                                        var292 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var292;
                                        var185 = var284 + ((Std.int(var292) & 1073741823) : Int) % 10007 / 10007.0 * (var196[1] - var284);
                                    }
                                }
                            }
                        }
                    default:
                        var185 = 0.0;
                }
            }
            var prctRef: Float = var185 - 1.0;
            var bonusCritMul: Float = money / moneyRef * prctRef;
            critMul += bonusCritMul;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.evolved);
        atk.critMul *= critMul;
        tool.atk.AttackUtils.hit(atk, e);
        if (super.isLastCycle()) {
            var327 = this.itemInf.props.bump;
        } else {
            var327 = 0.2;
        }
        var var339: Float = cast(var327, Float) * this.owner.dir * e.getDiminishingFactor(52, 2, 10, null);
        e.bump(var339, 0.0, null);
        if (atk.inflictedDmg > 0 && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob()) {
            var var352: Float = 1.0 + Math.random() * cast(this.itemInf.props.prct, Float);
            this.dropGold(Std.int(cast(this.itemInf.props.count, Int) * var352), Std.int(cast(this.itemInf.props.size, Float) * var352), e);
        }
    }

    public function drop(amount: Int, from: Entity): Void {
        var var23: Float = ((from.cy + from.yr) * 24.0 - from.hei * 0.5) / 24.0;
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this.owner._level, from.cx, Std.int(var23));
        droppedGold.dy = -(0.3 + Math.random() * 0.2);
        var var34: Float = -0.15 + Math.random() * 0.55;
        var owner2: en.Hero = this.owner;
        droppedGold.dx = var34 * (from == null ? owner2.dir : {
            var ownerX = (owner2.cx + owner2.xr) * 24.0;
            (from.cx + from.xr) * 24.0 < ownerX ? -1 : 1;
        });
    }

    public function dropGold(goldAmount: Int, dropNumber: Int, from: Entity): Void {
        var totalDropped: Int = 0;
        var i: Int = 0;
        var var7: Int = dropNumber - 1;
        while (i < var7) {
            i++;
            var droppedAmount: Int = Math.floor(goldAmount / dropNumber);
            totalDropped += droppedAmount;
            this.drop(droppedAmount, from);
        }
        if (goldAmount - totalDropped > 0) {
            this.drop(goldAmount - totalDropped, from);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (this.evolved) {
            var evolvedAnim: String = cinf.props.altAnim;
            if (evolvedAnim != null) {
                var a: AnimManager;
                a = this.owner.spr.get_anim().play(evolvedAnim, null, null).stopOnLastFrame();
                var var15: Float;
                if (cinf.animSpd != null) {
                    var cinfAnimSpd: Float;
                    cinfAnimSpd = cast(cinf.animSpd, Float);
                    var15 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
                } else {
                    var15 = 1.0;
                }
                var var31: Float;
                var31 = var15 * super.get_curSkill().getCastSpeed();
                if (!a.destroyed && a.stack.length > 0) {
                    a.stack[a.stack.length - 1].speed = var31;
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
        var item2: tool.InventItem = this.item;
        var var15: String;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam55):
                    var15 = enumParam55;
                case Active(enumParam56):
                    var15 = enumParam56;
                case Talisman(enumParam57):
                    var15 = enumParam57;
                case BagItem(enumParam58):
                    var15 = enumParam58;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam59):
                    var15 = enumParam59;
                case PreciousLoot(enumParam60):
                    var15 = enumParam60;
                case Meta(enumParam61):
                    var15 = enumParam61;
                case Perk(enumParam62):
                    var15 = enumParam62;
                case Skin(enumParam63):
                    var15 = enumParam63;
                case Head(enumParam64):
                    var15 = enumParam64;
                case Aspect(enumParam65):
                    var15 = enumParam65;
                case BossRushStatueUnlock(enumParam66):
                    var15 = enumParam66;
            }
            item2._itemData = dataItem.byId.get(var15);
        }
        this.itemInf = item2._itemData;
        if (super.get_hudSkill() != null) {
            var hudSkill: Skill = super.get_hudSkill();
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam67):
                    var15 = enumParam67;
                case Active(enumParam68):
                    var15 = enumParam68;
                case Talisman(enumParam69):
                    var15 = enumParam69;
                case BagItem(enumParam70):
                    var15 = enumParam70;
                case __D_Passive:
                    var15 = null;
                case Consumable(enumParam71):
                    var15 = enumParam71;
                case PreciousLoot(enumParam72):
                    var15 = enumParam72;
                case Meta(enumParam73):
                    var15 = enumParam73;
                case Perk(enumParam74):
                    var15 = enumParam74;
                case Skin(enumParam75):
                    var15 = enumParam75;
                case Head(enumParam76):
                    var15 = enumParam76;
                case Aspect(enumParam77):
                    var15 = enumParam77;
                case BossRushStatueUnlock(enumParam78):
                    var15 = enumParam78;
            }
            hudSkill.setIcon(Assets.getItem(var15));
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
