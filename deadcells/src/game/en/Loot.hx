// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import steam.Api;
import en.loot.HealDrop;
import en.loot.Ammo;
class Loot extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Loot);
    public static var __eclids: Array<Int> = [35645, 38538];

    public var floating: Bool;
    public var lifeTimer: Float;
    public var magnetDist: Float;
    public var pickDist: Float;
    public var magneting: Bool;
    public var magnetedTo: Entity;
    public var magnetFrames: Float;
    public var tailColor: Null<Int>;
    public var destroyOnEnd: Bool;
    public var needSightToMagnet: Bool;
    public var magnetMaxDurationS: Float;
    public var canBePickedByEntity: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this.canBePickedByEntity = false;
        this.magnetMaxDurationS = 2.7;
        this.needSightToMagnet = true;
        this.destroyOnEnd = false;
        this.magnetFrames = 0.0;
        this.magneting = false;
        super(lvl, x, y);
        this.tailColor = 33023;
        this.magnetDist = 1.5;
        this.pickDist = cast 1;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = true;
        this.baseWeight = 0.0;
        if ((cast -1) <= 0.0) {
            this.lifeTimer = -1.0;
        } else {
            this.lifeTimer = 60.0 * (cast -1);
        }
        this.magnetedTo = null;
        super.set_easeSpritePos(true);
        var cd2: tool.Cooldown = this.cd;
        var var54: Float = Math.ffloor((0.4 + Math.random() * 0.19999999999999996) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(371195904);
        if (get2 == null || var54 >= get2.frames || !false) {
            if (var54 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var54;
                } else {
                    cdInst = new tool.Cooldown.CdInst(371195904, var54);
                    cd2.fastCheck.set(371195904, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.dy = -(0.3 + Math.random() * 0.5);
        this.frict = 0.92;
        var cd3: tool.Cooldown = this.cd;
        var var85: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(377487360);
        if (get3 == null || var85 >= get3.frames || !false) {
            if (var85 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var85;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(377487360, var85);
                    cd3.fastCheck.set(377487360, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.lockFor(0.4 + Math.random() * 0.19999999999999996);
        this.colLayer = 0;
    }

    public static function create(lk: LootType, lvl: pr.Level, cx: Int, cy: Int): en.Loot {
        var v: Int;
        var dlc2: String;
        var enumFromCdbId: tool.DLCId;
        var var63: Int;
        var var64: Int;
        var var65: Int;
        var allEnums2: Array<tool.DLCId>;
        var var40: tool.DLCId;
        var var42: Bool;
        switch (lk) {
            case MoneyGold(enumParam124):
                v = enumParam124;
                var var7: Null<Int> = enumParam124;
                if (var7 == null) {
                    var7 = 1;
                }
                var goldOre: en.loot.GoldOre = new en.loot.GoldOre(lvl, cx, cy, var7, false);
                goldOre.init();
                return goldOre;
            case MoneyGem(enumParam125):
                v = enumParam125;
                var gem: en.loot.Gem = new en.loot.Gem(lvl, cx, cy, enumParam125, false);
                gem.init();
                return gem;
            case GenericCell:
                var genericCell: en.loot.GenericCell = new en.loot.GenericCell(lvl, cx, cy, true, 1.0, null);
                genericCell.init();
                return genericCell;
            case GenericCellBonus:
                var genericCell2: en.loot.GenericCell = new en.loot.GenericCell(lvl, cx, cy, true, 1.0, 16630329);
                genericCell2.init();
                return genericCell2;
            case Blueprint(ik):
                var var24: Bool = lvl.game.user.itemMeta.hasRevealedItem(ik);
                if (!var24 && !lvl.game.hero.hasBlueprint(ik)) {
                    dlc2 = (cast Data.item.byId.get(ik) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).dlc;
                    if (dlc2 != null) {
                        enumFromCdbId = tool.DLC.getEnumFromCdbId(dlc2);
                        var24 = tool.DLC.installMaskCacheDirty;
                        if (var24) {
                            var63 = 0;
                            var64 = 1;
                            var65 = 0;
                            allEnums2 = Type.allEnums(tool.DLCId);
                            while (true) {
                                if (var65 >= allEnums2.length) {
                                    break;
                                }
                                var40 = allEnums2[var65];
                                var65++;
                                if (Api.isDlcInstalled(tool.DLC.getSteamId(var40))) {
                                    var63 = var63 | var64;
                                }
                                var64 = var64 << 1;
                            }
                            tool.DLC.installMask = var63;
                            var24 = false;
                            tool.DLC.installMaskCacheDirty = false;
                        }
                        switch (enumFromCdbId) {
                            case RiseOfTheGiant:
                                var24 = tool.DLC.installMask & 1 != 0;
                            case BadSeed:
                                var24 = tool.DLC.installMask & 2 != 0;
                            case FatalFalls:
                                var24 = tool.DLC.installMask & 4 != 0;
                            case TheQueenAndTheSea:
                                var24 = tool.DLC.installMask & 8 != 0;
                            case Purple:
                                var24 = tool.DLC.installMask & 16 != 0;
                        }
                    } else {
                        var24 = true;
                    }
                    var42 = !var24;
                } else {
                    var42 = true;
                }
                if (var42) {
                    return null;
                }
                var blueprint: en.loot.Blueprint = new en.loot.Blueprint(lvl, cx, cy, ik);
                blueprint.init();
                return blueprint;
            case InvItem(_):
                throw "Called Loot.create on " + Std.string(lk);
            case Ammo(i, spr):
                var e: en.loot.Ammo = new en.loot.Ammo(lvl, cx, cy, i, null);
                e.init();
                e.droppedByMob(spr);
                return e;
            case LeechDrop:
                var healDrop: en.loot.HealDrop = new en.loot.HealDrop(lvl, cx, cy, cast((cast Data.item.byId.get("LeechBuff") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct, Float));
                healDrop.init();
                return healDrop;
            case HealDrop(pct):
                var healDrop2: en.loot.HealDrop = new en.loot.HealDrop(lvl, cx, cy, pct);
                healDrop2.init();
                return healDrop2;
            case MoneyGoldCombo(enumParam126):
                v = enumParam126;
                var var108: Null<Int> = enumParam126;
                if (var108 == null) {
                    var108 = 1;
                }
                var goldOre2: en.loot.GoldOre = new en.loot.GoldOre(lvl, cx, cy, var108, true);
                goldOre2.init();
                return goldOre2;
            case MoneyGemCombo(enumParam127):
                v = enumParam127;
                var gem2: en.loot.Gem = new en.loot.Gem(lvl, cx, cy, enumParam127, true);
                gem2.init();
                return gem2;
            case Heart(big):
                var heart: en.loot.Heart = new en.loot.Heart(lvl, cx, cy, big);
                heart.init();
                return heart;
            default:
                return null;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.initSprite(Assets.gameElements, "todoRed", null, null, null, null, null, null);
        super.set_easeSpritePos(true);
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function unlock(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(371195904);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
    }

    public function lockFor(sec: Float): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(371195904);
        if (get2 == null || var18 >= get2.frames || !false) {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    cdInst = new tool.Cooldown.CdInst(371195904, var18);
                    cd2.fastCheck.set(371195904, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        var dx2: Float = this.dx;
        this.dx = -dx2;
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        if (this.floating) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
    }

    public function pickUp(h: en.Hero): Void {
    }

    public function pickUpByEntity(e: Entity): Void {
    }

    public function pickUpFeedBack(isHero: Bool = true): Void {
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function postUpdate(): Void {
        var cd2: tool.Cooldown;
        var var65: Float;
        var var18: Bool;
        var var72: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var88: Bool;
        var cd3: tool.Cooldown;
        var var100: Float;
        var var104: Bool;
        var var109: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var129: Bool;
        super.postUpdate();
        if (this.floating) {
            var spr2: HSprite = this.spr;
            var var39: Float = spr2.x + 8.0 * Math.cos((pr.Game.ME.ftime + this.__uid * 50) * 0.03);
            spr2.posChanged = true;
            spr2.x = var39;
            var spr3: HSprite = this.spr;
            var var57: Float = spr3.y + (-15.0 + 6.0 * Math.cos((pr.Game.ME.ftime + this.__uid * 50) * 0.1));
            spr3.posChanged = true;
            spr3.y = var57;
        }
        if (this.magnetedTo == null && this.lifeTimer >= 0.0) {
            if (this.lifeTimer <= 180.0) {
                cd2 = this.cd;
                var65 = 0.1 * this.cd.baseFps;
                if (cd2.fastCheck.exists(463470592)) {
                    var18 = true;
                } else {
                    var72 = Math.ffloor(var65 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(463470592);
                    if (get2 == null || var72 >= get2.frames || !false) {
                        if (var72 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var72;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(463470592, var72);
                                cd2.fastCheck.set(463470592, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var18 = false;
                }
                var88 = !var18;
            } else {
                var88 = false;
            }
            if (var88) {
                this.spr.alpha = (this.spr.alpha == 1.0 ? 0.35 : 1.0);
            } else {
                if (this.lifeTimer <= 360.0) {
                    cd3 = this.cd;
                    var100 = 0.2 * this.cd.baseFps;
                    if (cd3.fastCheck.exists(463470592)) {
                        var104 = true;
                    } else {
                        var109 = Math.ffloor(var100 * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(463470592);
                        if (get3 == null || var109 >= get3.frames || !false) {
                            if (var109 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var109;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(463470592, var109);
                                    cd3.fastCheck.set(463470592, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        var104 = false;
                    }
                    var129 = !var104;
                } else {
                    var129 = false;
                }
                if (var129) {
                    this.spr.alpha = (this.spr.alpha == 1.0 ? 0.35 : 1.0);
                }
            }
        }
        if (this.magneting && this.tailColor != null && !this.cd.fastCheck.exists(377487360)) {
            if (this.magnetedTo != null && Std.is(this.magnetedTo, en.mob.U28_VacuumCleaner)) {
                this._level.fx.tailLine(this, 16711735, 0.35, 1.5, null);
            } else {
                this._level.fx.tailLine(this, cast(this.tailColor, Int), 0.1, 1.0, null);
            }
        }
    }

    public function vanish(): Void {
        var var23: Int;
        var fx2: Fx = this._level.fx;
        var var12: Float = this.cx + this.xr;
        var var22: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this.tailColor == null) {
            var23 = 16711680;
        } else {
            var23 = cast(this.tailColor, Int);
        }
        fx2.itemTimeOut(var12 * 24.0, var22, var23);
        super.destroy();
    }

    public function canBePickedUpBy(e: Entity): Bool {
        if (e.life > 0) {
            return !e.destroyed;
        }
        return false;
    }

    public function loseMagnet(): Void {
        var cd2: tool.Cooldown = this.cd;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(457179136);
        if (get2 != null) {
            cd2.cdList.remove(get2);
            get2.frames = 0.0;
            cd2.fastCheck.remove(get2.k);
        }
        this.magnetedTo = null;
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.frict = 0.92;
        this.magneting = false;
        this.magnetFrames = 0.0;
    }

    public function startMagnet(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var34: Int;
        var cd2: tool.Cooldown = this.cd;
        var var21: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(457179136);
        if (get2 == null || var21 >= get2.frames || !false) {
            if (var21 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var21;
                } else {
                    cdInst = new tool.Cooldown.CdInst(457179136, var21);
                    cd2.fastCheck.set(457179136, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (e == null) {
            var34 = this.dir;
        } else {
            var34 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var51: Float = Math.random() * 0.15000000000000002;
        this.dx = -var34 * (0.25 + var51);
        this.dy = -0.25 + Math.random() * 0.35;
        this.magnetedTo = e;
        this.collisionMode = CollisionMode.None;
        this.hasGravity = false;
        this.magneting = true;
        super.hideUI();
    }

    public function allocateTo(e: Entity): Void {
        this.magnetedTo = e;
    }

    public function updateMagnet(pow_: Float): Void {
        var a: Float;
        this.frict = 0.92 - 0.3 * pow_;
        var magnetedTo2: Entity = this.magnetedTo;
        if (magnetedTo2 == null) {
            a = 0.0;
        } else {
            a = Math.atan2((magnetedTo2.cy + magnetedTo2.yr) * 24.0 - magnetedTo2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (magnetedTo2.cx + magnetedTo2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        var s: Float = 0.06 + 0.25 * pow_;
        this.dx += Math.cos(a) * s;
        this.dy += Math.sin(a) * s;
    }

    public override function fixedUpdate(): Void {
        var var4: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var35: Bool;
        super.fixedUpdate();
        if (this.magnetedTo != null) {
            if (!this.magnetedTo.destroyed) {
                if (this._level == null) {
                    var4 = null;
                } else {
                    var4 = this._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var35 = !(cx2 < 0 || cx2 >= var4.wid || cy2 < 0 || cy2 >= var4.hei || var4.collisions[cx2 + cy2 * var4.wid] & 1 != 0) && !this.canBePickedUpBy(this.magnetedTo);
            } else {
                var35 = true;
            }
        } else {
            var35 = false;
        }
        if (var35) {
            this.loseMagnet();
        }
        if (this.magnetedTo == null) {
            this.pickMagnetTarget();
        }
        if (this.magnetedTo != null && !this.magneting && !this.cd.fastCheck.exists(371195904)) {
            this.startMagnet(this.magnetedTo);
        }
        if (this.magneting) {
            var var44: Float = this.magnetFrames / (this.magnetMaxDurationS * 30.0);
            this.updateMagnet((var44 < 0.0 ? 0.0 : (var44 > 1.0 ? 1.0 : var44)));
            this.magnetFrames += 1.0;
        }
        if (!this.cd.fastCheck.exists(371195904)) {
            this.pickUpdate();
        }
        if (this.magnetedTo == null && this.lifeTimer > 0.0) {
            this.lifeTimer -= 1.0;
            if (this.lifeTimer <= 0.0) {
                this.vanish();
            }
        }
    }

    public function pickUpdate(): Void {
        var var12: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var72: Float;
        var hCx: Int;
        var hCx2: Float;
        var hXr: Float;
        var var76: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var80: Float;
        var hei2: Float;
        var var82: Float;
        var hCy: Int;
        var hCy2: Float;
        var hYr: Float;
        var var86: Float;
        var hHei: Float;
        var var88: Float;
        var is2: Bool;
        var var26: Bool;
        var var25: LevelMap;
        var hCx3: Int;
        var hCy3: Int;
        var wid2: Int;
        var hCx4: Int;
        var var114: Int;
        var hCy4: Int;
        var var124: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var133: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var139: Float;
        var hei3: Float;
        var var146: Int;
        var hCx5: Int;
        var hCx6: Float;
        var hXr2: Float;
        var var155: Int;
        var hCy5: Int;
        var hCy6: Float;
        var hYr2: Float;
        var var161: Float;
        var hHei2: Float;
        var var168: Int;
        var var169: Int;
        var var36: Int;
        var var37: Int;
        var var38: Int;
        var var171: LevelMap;
        var wid3: Int;
        var var190: Bool;
        var wid5: Int;
        var var29: LevelMap;
        var var209: Array<Int>;
        var var210: Int;
        var var212: Int;
        var var214: Int;
        var var44: Bool;
        var var257: LevelMap;
        var var259: Int;
        var wid6: Int;
        var var262: Int;
        var var46: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var47: SpotFlags;
        var var269: Int;
        var var275: LevelMap;
        var wid7: Int;
        var var297: Bool;
        var wid8: Int;
        var var42: LevelMap;
        var var316: Array<Int>;
        var var317: Int;
        var var319: Int;
        var var321: Int;
        var var48: Bool;
        var var366: LevelMap;
        var var368: Int;
        var wid9: Int;
        var var371: Int;
        var var49: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var376: SpotFlags;
        var var380: Int;
        var var385: Bool;
        var var388: Int;
        var var389: Int;
        var var391: Int;
        var var393: Int;
        var var394: Bool;
        var var395: Int;
        var var396: Int;
        var var397: Int;
        var var398: Int;
        var var400: Int;
        var var404: Int;
        var var53: Int;
        var var54: Int;
        var var405: Bool;
        var var56: Int;
        var var408: LevelMap;
        var wid4: Int;
        var var427: Bool;
        var wid10: Int;
        var var441: LevelMap;
        var var447: Array<Int>;
        var var448: Int;
        var var450: Int;
        var var452: Int;
        var var62: Bool;
        var var495: LevelMap;
        var var497: Int;
        var wid11: Int;
        var var500: Int;
        var var64: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var505: SpotFlags;
        var var509: Int;
        var var515: Int;
        var var521: Int;
        var var524: LevelMap;
        var wid12: Int;
        var var546: Bool;
        var wid13: Int;
        var var560: LevelMap;
        var var566: Array<Int>;
        var var567: Int;
        var var569: Int;
        var var571: Int;
        var var615: Bool;
        var var617: LevelMap;
        var var619: Int;
        var wid14: Int;
        var var622: Int;
        var var625: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var628: SpotFlags;
        var var632: Int;
        var var638: Int;
        var var642: Int;
        var var643: Int;
        var var644: Int;
        var var645: Int;
        var var65: ((Int, Int) -> Bool);
        var var649: Int;
        var var650: Int;
        var var652: Int;
        var var654: Int;
        var var655: Bool;
        var var656: Int;
        var var657: Int;
        var var658: Int;
        var var659: Int;
        var var663: Int;
        var var667: Int;
        var var668: Int;
        var var669: Int;
        var var670: Bool;
        var var673: Int;
        var var675: Bool;
        var var677: Int;
        var var683: Int;
        var var685: Bool;
        var var687: Int;
        var var707: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var712: Float;
        var mCx: Int;
        var mCx2: Float;
        var mXr: Float;
        var var717: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var721: Float;
        var hei4: Float;
        var var724: Float;
        var mCy: Int;
        var mCy2: Float;
        var mYr: Float;
        var var728: Float;
        var mHei: Float;
        var var731: Float;
        var is3: Bool;
        var var767: Bool;
        var var747: LevelMap;
        var mCx3: Int;
        var mCy3: Int;
        var wid15: Int;
        var mCx4: Int;
        var var770: Int;
        var mCy4: Int;
        var var783: Bool;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var792: Int;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var798: Float;
        var hei5: Float;
        var var805: Int;
        var mCx5: Int;
        var mCx6: Float;
        var mXr2: Float;
        var var814: Int;
        var mCy5: Int;
        var mCy6: Float;
        var mYr2: Float;
        var var820: Float;
        var mHei2: Float;
        var var827: Int;
        var var828: Int;
        var var829: Int;
        var var830: Int;
        var var831: Int;
        var var833: LevelMap;
        var wid16: Int;
        var var855: Bool;
        var wid17: Int;
        var var869: LevelMap;
        var var875: Array<Int>;
        var var876: Int;
        var var878: Int;
        var var880: Int;
        var var924: Bool;
        var var926: LevelMap;
        var var928: Int;
        var wid18: Int;
        var var931: Int;
        var var934: Bool;
        var fastSpots6: Array<SpotFlags>;
        var var937: SpotFlags;
        var var941: Int;
        var var947: LevelMap;
        var wid19: Int;
        var var969: Bool;
        var wid20: Int;
        var var983: LevelMap;
        var var989: Array<Int>;
        var var990: Int;
        var var992: Int;
        var var994: Int;
        var var1038: Bool;
        var var1040: LevelMap;
        var var1042: Int;
        var wid21: Int;
        var var1045: Int;
        var var1048: Bool;
        var fastSpots7: Array<SpotFlags>;
        var var1051: SpotFlags;
        var var1055: Int;
        var var1061: Bool;
        var var1064: Int;
        var var1065: Int;
        var var1067: Int;
        var var1069: Int;
        var var1070: Bool;
        var var1071: Int;
        var var1072: Int;
        var var1073: Int;
        var var1074: Int;
        var var1078: Int;
        var var1082: Int;
        var var1083: Int;
        var var1084: Int;
        var var1085: Bool;
        var var1088: Int;
        var var1091: LevelMap;
        var wid22: Int;
        var var1113: Bool;
        var wid23: Int;
        var var1127: LevelMap;
        var var1133: Array<Int>;
        var var1134: Int;
        var var1136: Int;
        var var1138: Int;
        var var1182: Bool;
        var var1184: LevelMap;
        var var1186: Int;
        var wid24: Int;
        var var1189: Int;
        var var1192: Bool;
        var fastSpots8: Array<SpotFlags>;
        var var1195: SpotFlags;
        var var1199: Int;
        var var1205: Int;
        var var1211: Int;
        var var1214: LevelMap;
        var wid25: Int;
        var var1236: Bool;
        var wid26: Int;
        var var1250: LevelMap;
        var var1256: Array<Int>;
        var var1257: Int;
        var var1259: Int;
        var var1261: Int;
        var var1305: Bool;
        var var1307: LevelMap;
        var var1309: Int;
        var wid27: Int;
        var var1312: Int;
        var var1315: Bool;
        var fastSpots9: Array<SpotFlags>;
        var var1318: SpotFlags;
        var var1322: Int;
        var var1328: Int;
        var var1332: Int;
        var var1333: Int;
        var var1334: Int;
        var var1335: Int;
        var var1336: ((Int, Int) -> Bool);
        var var1340: Int;
        var var1341: Int;
        var var1343: Int;
        var var1345: Int;
        var var1346: Bool;
        var var1347: Int;
        var var1348: Int;
        var var1349: Int;
        var var1350: Int;
        var var1354: Int;
        var var1358: Int;
        var var1359: Int;
        var var1360: Int;
        var var1361: Bool;
        var var1364: Int;
        var var1366: Bool;
        var var1368: Int;
        var var1374: Int;
        var var1376: Bool;
        var var1378: Int;
        for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            if (h == null) {
                var12 = 99999.0;
            } else {
                cx3 = this.cx;
                cx2 = this.cx;
                xr2 = this.xr;
                var72 = cx2 + this.xr;
                hCx = h.cx;
                hCx2 = h.cx;
                hXr = h.xr;
                var76 = var72 - (hCx2 + h.xr);
                cy2 = this.cy;
                cy3 = this.cy;
                yr2 = this.yr;
                var80 = cy3 + this.yr;
                hei2 = this.hei;
                var82 = var80 - 0.020833333333333332 * this.hei;
                hCy = h.cy;
                hCy2 = h.cy;
                hYr = h.yr;
                var86 = hCy2 + h.yr;
                hHei = h.hei;
                var88 = var86 - 0.020833333333333332 * h.hei;
                var12 = var76 * var76 + (var82 - var88) * (var82 - var88);
            }
            if (this.pickDist * this.pickDist >= var12) {
                is2 = Std.is(h, en.inter.Door);
                if (!is2 && !Std.is(h, en.active.EtheralDoorSocle)) {
                    var26 = false;
                } else {
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    hCx3 = h.cx;
                    hCy3 = h.cy;
                    if (hCx3 >= 0 && hCx3 < var25.wid && hCy3 >= 0 && hCy3 < var25.hei) {
                        wid2 = var25.wid;
                        var26 = var25.collisions[hCx3 + hCy3 * var25.wid] & 1 != 0;
                    } else {
                        var26 = true;
                    }
                }
                if (var26) {
                    hCx4 = h.cx;
                    var114 = h.cx - 1;
                    hCy4 = h.cy;
                    var124 = super.sightCheckCase(var114, h.cy, false, null) || super.sightCheckCase(h.cx + 1, h.cy, false, null);
                } else {
                    cx4 = this.cx;
                    cx5 = this.cx;
                    xr3 = this.xr;
                    var133 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                    cy4 = this.cy;
                    cy5 = this.cy;
                    yr3 = this.yr;
                    var139 = (cy5 + this.yr) * 24.0;
                    hei3 = this.hei;
                    var146 = Std.int((var139 - this.hei * 0.5) / 24.0);
                    hCx5 = h.cx;
                    hCx6 = h.cx;
                    hXr2 = h.xr;
                    var155 = Std.int((hCx6 + h.xr) * 24.0 / 24.0);
                    hCy5 = h.cy;
                    hCy6 = h.cy;
                    hYr2 = h.yr;
                    var161 = (hCy6 + h.yr) * 24.0;
                    hHei2 = h.hei;
                    var168 = Std.int((var161 - h.hei * 0.5) / 24.0);
                    if (null != null) {
                        var169 = var133;
                        var36 = var146;
                        var37 = var155;
                        var38 = var168;
                        if (this._level == null) {
                            var171 = null;
                        } else {
                            var171 = this._level.map;
                        }
                        if (var133 >= 0 && var133 < var171.wid && var146 >= 0 && var146 < var171.hei) {
                            if (var133 >= 0 && var133 < var171.wid && var146 >= 0 && var146 < var171.hei) {
                                wid3 = var171.wid;
                                var190 = var171.collisions[var133 + var146 * var171.wid] & 1 != 0;
                            } else {
                                var190 = true;
                            }
                            if (var190) {
                                wid5 = var171.wid;
                                if (var171.collisions[var133 + var146 * var171.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var29 = null;
                                        } else {
                                            var29 = this._level.map;
                                        }
                                        if (var133 >= 0 && var133 < var29.wid && var146 >= 0 && var146 < var29.hei) {
                                            var209 = var29.collisions;
                                            var210 = var29.wid;
                                            var212 = var133 + var146 * var210;
                                            var214 = var209[var212];
                                            if (var214 & 8 != 0) {
                                                if (var133 < 0 || var133 >= var29.wid || var146 + 1 < 0 || var146 + 1 >= var29.hei || var29.collisions[var133 + (var146 + 1) * var29.wid] & 1 != 0) {
                                                    var44 = var133 >= 0 && var133 < var29.wid && var146 - 1 >= 0 && var146 - 1 < var29.hei && var29.collisions[var133 + (var146 - 1) * var29.wid] & 512 != 0;
                                                } else {
                                                    var44 = true;
                                                }
                                            } else {
                                                var44 = false;
                                            }
                                        } else {
                                            var44 = false;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var29 = null;
                                } else {
                                    var29 = this._level.map;
                                }
                                if (var133 >= 0 && var133 < var29.wid && var146 >= 0 && var146 < var29.hei) {
                                    var209 = var29.collisions;
                                    var210 = var29.wid;
                                    var212 = var133 + var146 * var210;
                                    var214 = var209[var212];
                                    if (var214 & 8 != 0) {
                                        if (var133 < 0 || var133 >= var29.wid || var146 + 1 < 0 || var146 + 1 >= var29.hei || var29.collisions[var133 + (var146 + 1) * var29.wid] & 1 != 0) {
                                            var44 = var133 >= 0 && var133 < var29.wid && var146 - 1 >= 0 && var146 - 1 < var29.hei && var29.collisions[var133 + (var146 - 1) * var29.wid] & 512 != 0;
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        }
                        if (!var44) {
                            if (this._level == null) {
                                var257 = null;
                            } else {
                                var257 = this._level.map;
                            }
                            var259 = cast(null, Int);
                            wid6 = var257.wid;
                            var262 = var133 + var146 * var257.wid;
                            if (var262 >= var257.fastSpots.length) {
                                var46 = false;
                            } else {
                                fastSpots2 = cast var257.fastSpots;
                                var47 = var257.fastSpots[var262];
                                if (var47 != null) {
                                    if (var259 > 31) {
                                        var269 = var47.high;
                                    } else {
                                        var269 = var47.low;
                                    }
                                    var46 = var269 & 1 << var259 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        if (var46) {
                            if (this._level == null) {
                                var275 = null;
                            } else {
                                var275 = this._level.map;
                            }
                            if (var155 >= 0 && var155 < var275.wid && var168 >= 0 && var168 < var275.hei) {
                                if (var155 >= 0 && var155 < var275.wid && var168 >= 0 && var168 < var275.hei) {
                                    wid7 = var275.wid;
                                    var297 = var275.collisions[var155 + var168 * var275.wid] & 1 != 0;
                                } else {
                                    var297 = true;
                                }
                                if (var297) {
                                    wid8 = var275.wid;
                                    if (var275.collisions[var155 + var168 * var275.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var42 = null;
                                            } else {
                                                var42 = this._level.map;
                                            }
                                            if (var155 >= 0 && var155 < var42.wid && var168 >= 0 && var168 < var42.hei) {
                                                var316 = var42.collisions;
                                                var317 = var42.wid;
                                                var319 = var155 + var168 * var317;
                                                var321 = var316[var319];
                                                if (var321 & 8 != 0) {
                                                    if (var155 < 0 || var155 >= var42.wid || var168 + 1 < 0 || var168 + 1 >= var42.hei || var42.collisions[var155 + (var168 + 1) * var42.wid] & 1 != 0) {
                                                        var48 = var155 >= 0 && var155 < var42.wid && var168 - 1 >= 0 && var168 - 1 < var42.hei && var42.collisions[var155 + (var168 - 1) * var42.wid] & 512 != 0;
                                                    } else {
                                                        var48 = true;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    var48 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var42 = null;
                                    } else {
                                        var42 = this._level.map;
                                    }
                                    if (var155 >= 0 && var155 < var42.wid && var168 >= 0 && var168 < var42.hei) {
                                        var316 = var42.collisions;
                                        var317 = var42.wid;
                                        var319 = var155 + var168 * var317;
                                        var321 = var316[var319];
                                        if (var321 & 8 != 0) {
                                            if (var155 < 0 || var155 >= var42.wid || var168 + 1 < 0 || var168 + 1 >= var42.hei || var42.collisions[var155 + (var168 + 1) * var42.wid] & 1 != 0) {
                                                var48 = var155 >= 0 && var155 < var42.wid && var168 - 1 >= 0 && var168 - 1 < var42.hei && var42.collisions[var155 + (var168 - 1) * var42.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            }
                            if (!var48) {
                                if (this._level == null) {
                                    var366 = null;
                                } else {
                                    var366 = this._level.map;
                                }
                                var368 = cast(null, Int);
                                wid9 = var366.wid;
                                var371 = var155 + var168 * var366.wid;
                                if (var371 >= var366.fastSpots.length) {
                                    var49 = false;
                                } else {
                                    fastSpots3 = cast var366.fastSpots;
                                    var376 = var366.fastSpots[var371];
                                    if (var376 != null) {
                                        if (var368 > 31) {
                                            var380 = var376.high;
                                        } else {
                                            var380 = var376.low;
                                        }
                                        var49 = var380 & 1 << var368 != 0;
                                    } else {
                                        var49 = false;
                                    }
                                }
                            } else {
                                var49 = true;
                            }
                            var385 = !var49;
                        } else {
                            var385 = true;
                        }
                        if (var385) {
                            var124 = false;
                        } else {
                            var388 = var168 - var146;
                            var389 = var155 - var133;
                            var391 = (var388 < 0 ? -var388 : var388);
                            var393 = (var389 < 0 ? -var389 : var389);
                            var394 = var391 > var393;
                            if (var391 > var393) {
                                var169 = var146;
                                var36 = var133;
                                var37 = var168;
                                var38 = var155;
                            }
                            if (var37 < var169) {
                                var395 = var169;
                                var169 = var37;
                                var37 = var395;
                                var396 = var36;
                                var36 = var38;
                                var38 = var396;
                            }
                            var397 = var37 - var169;
                            var398 = var38 - var36;
                            var400 = Math.floor((var38 - var36 < 0 ? -var398 : var398));
                            var404 = Math.floor(var397 / 2.0);
                            var53 = var36;
                            var54 = (var36 < var38 ? 1 : -1);
                            var405 = true;
                            if (var394) {
                                var56 = var37 + 1;
                                for (var406 in var169...var56) {
                                    if (this._level == null) {
                                        var408 = null;
                                    } else {
                                        var408 = this._level.map;
                                    }
                                    if (var53 >= 0 && var53 < var408.wid && var406 >= 0 && var406 < var408.hei) {
                                        if (var53 >= 0 && var53 < var408.wid && var406 >= 0 && var406 < var408.hei) {
                                            wid4 = var408.wid;
                                            var427 = var408.collisions[var53 + var406 * var408.wid] & 1 != 0;
                                        } else {
                                            var427 = true;
                                        }
                                        if (var427) {
                                            wid10 = var408.wid;
                                            if (var408.collisions[var53 + var406 * var408.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var441 = null;
                                                    } else {
                                                        var441 = this._level.map;
                                                    }
                                                    if (var53 >= 0 && var53 < var441.wid && var406 >= 0 && var406 < var441.hei) {
                                                        var447 = var441.collisions;
                                                        var448 = var441.wid;
                                                        var450 = var53 + var406 * var448;
                                                        var452 = var447[var450];
                                                        if (var452 & 8 != 0) {
                                                            if (var53 < 0 || var53 >= var441.wid || var406 + 1 < 0 || var406 + 1 >= var441.hei || var441.collisions[var53 + (var406 + 1) * var441.wid] & 1 != 0) {
                                                                var62 = var53 >= 0 && var53 < var441.wid && var406 - 1 >= 0 && var406 - 1 < var441.hei && var441.collisions[var53 + (var406 - 1) * var441.wid] & 512 != 0;
                                                            } else {
                                                                var62 = true;
                                                            }
                                                        } else {
                                                            var62 = false;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = true;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var441 = null;
                                            } else {
                                                var441 = this._level.map;
                                            }
                                            if (var53 >= 0 && var53 < var441.wid && var406 >= 0 && var406 < var441.hei) {
                                                var447 = var441.collisions;
                                                var448 = var441.wid;
                                                var450 = var53 + var406 * var448;
                                                var452 = var447[var450];
                                                if (var452 & 8 != 0) {
                                                    if (var53 < 0 || var53 >= var441.wid || var406 + 1 < 0 || var406 + 1 >= var441.hei || var441.collisions[var53 + (var406 + 1) * var441.wid] & 1 != 0) {
                                                        var62 = var53 >= 0 && var53 < var441.wid && var406 - 1 >= 0 && var406 - 1 < var441.hei && var441.collisions[var53 + (var406 - 1) * var441.wid] & 512 != 0;
                                                    } else {
                                                        var62 = true;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    }
                                    if (!var62) {
                                        if (this._level == null) {
                                            var495 = null;
                                        } else {
                                            var495 = this._level.map;
                                        }
                                        var497 = cast(null, Int);
                                        wid11 = var495.wid;
                                        var500 = var53 + var406 * var495.wid;
                                        if (var500 >= var495.fastSpots.length) {
                                            var64 = false;
                                        } else {
                                            fastSpots4 = cast var495.fastSpots;
                                            var505 = var495.fastSpots[var500];
                                            if (var505 != null) {
                                                if (var497 > 31) {
                                                    var509 = var505.high;
                                                } else {
                                                    var509 = var505.low;
                                                }
                                                var64 = var509 & 1 << var497 != 0;
                                            } else {
                                                var64 = false;
                                            }
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                    if (!var64) {
                                        var405 = false;
                                        break;
                                    }
                                    var515 = var404 - var400;
                                    var404 = var515;
                                    if (var515 < 0) {
                                        var53 += var54;
                                        var404 += var397;
                                    }
                                }
                            } else {
                                var521 = var37 + 1;
                                for (var522 in var169...var521) {
                                    if (this._level == null) {
                                        var524 = null;
                                    } else {
                                        var524 = this._level.map;
                                    }
                                    if (var522 >= 0 && var522 < var524.wid && var53 >= 0 && var53 < var524.hei) {
                                        if (var522 >= 0 && var522 < var524.wid && var53 >= 0 && var53 < var524.hei) {
                                            wid12 = var524.wid;
                                            var546 = var524.collisions[var522 + var53 * var524.wid] & 1 != 0;
                                        } else {
                                            var546 = true;
                                        }
                                        if (var546) {
                                            wid13 = var524.wid;
                                            if (var524.collisions[var522 + var53 * var524.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var560 = null;
                                                    } else {
                                                        var560 = this._level.map;
                                                    }
                                                    if (var522 >= 0 && var522 < var560.wid && var53 >= 0 && var53 < var560.hei) {
                                                        var566 = var560.collisions;
                                                        var567 = var560.wid;
                                                        var569 = var522 + var53 * var567;
                                                        var571 = var566[var569];
                                                        if (var571 & 8 != 0) {
                                                            if (var522 < 0 || var522 >= var560.wid || var53 + 1 < 0 || var53 + 1 >= var560.hei || var560.collisions[var522 + (var53 + 1) * var560.wid] & 1 != 0) {
                                                                var615 = var522 >= 0 && var522 < var560.wid && var53 - 1 >= 0 && var53 - 1 < var560.hei && var560.collisions[var522 + (var53 - 1) * var560.wid] & 512 != 0;
                                                            } else {
                                                                var615 = true;
                                                            }
                                                        } else {
                                                            var615 = false;
                                                        }
                                                    } else {
                                                        var615 = false;
                                                    }
                                                } else {
                                                    var615 = false;
                                                }
                                            } else {
                                                var615 = true;
                                            }
                                        } else {
                                            var615 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var560 = null;
                                            } else {
                                                var560 = this._level.map;
                                            }
                                            if (var522 >= 0 && var522 < var560.wid && var53 >= 0 && var53 < var560.hei) {
                                                var566 = var560.collisions;
                                                var567 = var560.wid;
                                                var569 = var522 + var53 * var567;
                                                var571 = var566[var569];
                                                if (var571 & 8 != 0) {
                                                    if (var522 < 0 || var522 >= var560.wid || var53 + 1 < 0 || var53 + 1 >= var560.hei || var560.collisions[var522 + (var53 + 1) * var560.wid] & 1 != 0) {
                                                        var615 = var522 >= 0 && var522 < var560.wid && var53 - 1 >= 0 && var53 - 1 < var560.hei && var560.collisions[var522 + (var53 - 1) * var560.wid] & 512 != 0;
                                                    } else {
                                                        var615 = true;
                                                    }
                                                } else {
                                                    var615 = false;
                                                }
                                            } else {
                                                var615 = false;
                                            }
                                        } else {
                                            var615 = false;
                                        }
                                    }
                                    if (!var615) {
                                        if (this._level == null) {
                                            var617 = null;
                                        } else {
                                            var617 = this._level.map;
                                        }
                                        var619 = cast(null, Int);
                                        wid14 = var617.wid;
                                        var622 = var522 + var53 * var617.wid;
                                        if (var622 >= var617.fastSpots.length) {
                                            var625 = false;
                                        } else {
                                            fastSpots5 = cast var617.fastSpots;
                                            var628 = var617.fastSpots[var622];
                                            if (var628 != null) {
                                                if (var619 > 31) {
                                                    var632 = var628.high;
                                                } else {
                                                    var632 = var628.low;
                                                }
                                                var625 = var632 & 1 << var619 != 0;
                                            } else {
                                                var625 = false;
                                            }
                                        }
                                    } else {
                                        var625 = true;
                                    }
                                    if (!var625) {
                                        var405 = false;
                                        break;
                                    }
                                    var638 = var404 - var400;
                                    var404 = var638;
                                    if (var638 < 0) {
                                        var53 += var54;
                                        var404 += var397;
                                    }
                                }
                            }
                            var124 = var405;
                        }
                    } else {
                        var642 = var133;
                        var643 = var146;
                        var644 = var155;
                        var645 = var168;
                        if (false) {
                            var65 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var65 = this.isPositionEmpty;
                        }
                        if (var65(var133, var146) && var65(var155, var168)) {
                            var649 = var168 - var146;
                            var650 = var155 - var133;
                            var652 = (var649 < 0 ? -var649 : var649);
                            var654 = (var650 < 0 ? -var650 : var650);
                            var655 = var652 > var654;
                            if (var652 > var654) {
                                var642 = var146;
                                var643 = var133;
                                var644 = var168;
                                var645 = var155;
                            }
                            if (var644 < var642) {
                                var656 = var642;
                                var642 = var644;
                                var644 = var656;
                                var657 = var643;
                                var643 = var645;
                                var645 = var657;
                            }
                            var658 = var644 - var642;
                            var659 = var645 - var643;
                            var663 = Math.floor((var645 - var643 < 0 ? -var659 : var659));
                            var667 = Math.floor(var658 / 2.0);
                            var668 = var643;
                            var669 = (var643 < var645 ? 1 : -1);
                            var670 = true;
                            if (var655) {
                                var673 = var644 + 1;
                                for (var674 in var642...var673) {
                                    var675 = var65(var668, var674);
                                    if (!var675) {
                                        var670 = false;
                                        break;
                                    }
                                    var677 = var667 - var663;
                                    var667 = var677;
                                    if (var677 < 0) {
                                        var668 += var669;
                                        var667 += var658;
                                    }
                                }
                            } else {
                                var683 = var644 + 1;
                                for (var684 in var642...var683) {
                                    var685 = var65(var684, var668);
                                    if (!var685) {
                                        var670 = false;
                                        break;
                                    }
                                    var687 = var667 - var663;
                                    var667 = var687;
                                    if (var687 < 0) {
                                        var668 += var669;
                                        var667 += var658;
                                    }
                                }
                            }
                            var124 = var670;
                        } else {
                            var124 = false;
                        }
                    }
                }
            } else {
                var124 = false;
            }
            if (var124 && this.canBePickedUpBy(h) && (this.magnetedTo == null || !Std.is(this.magnetedTo, en.mob.U28_VacuumCleaner))) {
                this.pickUp(h);
                super.destroy();
                break;
            }
        }
        for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40139) : Array<en.mob.U28_VacuumCleaner>)) {
            if (m == null) {
                var707 = 99999.0;
            } else {
                cx6 = this.cx;
                cx7 = this.cx;
                xr4 = this.xr;
                var712 = cx7 + this.xr;
                mCx = m.cx;
                mCx2 = m.cx;
                mXr = m.xr;
                var717 = var712 - (mCx2 + m.xr);
                cy6 = this.cy;
                cy7 = this.cy;
                yr4 = this.yr;
                var721 = cy7 + this.yr;
                hei4 = this.hei;
                var724 = var721 - 0.020833333333333332 * this.hei;
                mCy = m.cy;
                mCy2 = m.cy;
                mYr = m.yr;
                var728 = mCy2 + m.yr;
                mHei = m.hei;
                var731 = var728 - 0.020833333333333332 * m.hei;
                var707 = var717 * var717 + (var724 - var731) * (var724 - var731);
            }
            if (this.pickDist * this.pickDist >= var707) {
                is3 = Std.is(m, en.inter.Door);
                if (!is3 && !Std.is(m, en.active.EtheralDoorSocle)) {
                    var767 = false;
                } else {
                    if (this._level == null) {
                        var747 = null;
                    } else {
                        var747 = this._level.map;
                    }
                    mCx3 = m.cx;
                    mCy3 = m.cy;
                    if (mCx3 >= 0 && mCx3 < var747.wid && mCy3 >= 0 && mCy3 < var747.hei) {
                        wid15 = var747.wid;
                        var767 = var747.collisions[mCx3 + mCy3 * var747.wid] & 1 != 0;
                    } else {
                        var767 = true;
                    }
                }
                if (var767) {
                    mCx4 = m.cx;
                    var770 = m.cx - 1;
                    mCy4 = m.cy;
                    var783 = super.sightCheckCase(var770, m.cy, false, null) || super.sightCheckCase(m.cx + 1, m.cy, false, null);
                } else {
                    cx8 = this.cx;
                    cx9 = this.cx;
                    xr5 = this.xr;
                    var792 = Std.int((cx9 + this.xr) * 24.0 / 24.0);
                    cy8 = this.cy;
                    cy9 = this.cy;
                    yr5 = this.yr;
                    var798 = (cy9 + this.yr) * 24.0;
                    hei5 = this.hei;
                    var805 = Std.int((var798 - this.hei * 0.5) / 24.0);
                    mCx5 = m.cx;
                    mCx6 = m.cx;
                    mXr2 = m.xr;
                    var814 = Std.int((mCx6 + m.xr) * 24.0 / 24.0);
                    mCy5 = m.cy;
                    mCy6 = m.cy;
                    mYr2 = m.yr;
                    var820 = (mCy6 + m.yr) * 24.0;
                    mHei2 = m.hei;
                    var827 = Std.int((var820 - m.hei * 0.5) / 24.0);
                    if (null != null) {
                        var828 = var792;
                        var829 = var805;
                        var830 = var814;
                        var831 = var827;
                        if (this._level == null) {
                            var833 = null;
                        } else {
                            var833 = this._level.map;
                        }
                        if (var792 >= 0 && var792 < var833.wid && var805 >= 0 && var805 < var833.hei) {
                            if (var792 >= 0 && var792 < var833.wid && var805 >= 0 && var805 < var833.hei) {
                                wid16 = var833.wid;
                                var855 = var833.collisions[var792 + var805 * var833.wid] & 1 != 0;
                            } else {
                                var855 = true;
                            }
                            if (var855) {
                                wid17 = var833.wid;
                                if (var833.collisions[var792 + var805 * var833.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var869 = null;
                                        } else {
                                            var869 = this._level.map;
                                        }
                                        if (var792 >= 0 && var792 < var869.wid && var805 >= 0 && var805 < var869.hei) {
                                            var875 = var869.collisions;
                                            var876 = var869.wid;
                                            var878 = var792 + var805 * var876;
                                            var880 = var875[var878];
                                            if (var880 & 8 != 0) {
                                                if (var792 < 0 || var792 >= var869.wid || var805 + 1 < 0 || var805 + 1 >= var869.hei || var869.collisions[var792 + (var805 + 1) * var869.wid] & 1 != 0) {
                                                    var924 = var792 >= 0 && var792 < var869.wid && var805 - 1 >= 0 && var805 - 1 < var869.hei && var869.collisions[var792 + (var805 - 1) * var869.wid] & 512 != 0;
                                                } else {
                                                    var924 = true;
                                                }
                                            } else {
                                                var924 = false;
                                            }
                                        } else {
                                            var924 = false;
                                        }
                                    } else {
                                        var924 = false;
                                    }
                                } else {
                                    var924 = true;
                                }
                            } else {
                                var924 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var869 = null;
                                } else {
                                    var869 = this._level.map;
                                }
                                if (var792 >= 0 && var792 < var869.wid && var805 >= 0 && var805 < var869.hei) {
                                    var875 = var869.collisions;
                                    var876 = var869.wid;
                                    var878 = var792 + var805 * var876;
                                    var880 = var875[var878];
                                    if (var880 & 8 != 0) {
                                        if (var792 < 0 || var792 >= var869.wid || var805 + 1 < 0 || var805 + 1 >= var869.hei || var869.collisions[var792 + (var805 + 1) * var869.wid] & 1 != 0) {
                                            var924 = var792 >= 0 && var792 < var869.wid && var805 - 1 >= 0 && var805 - 1 < var869.hei && var869.collisions[var792 + (var805 - 1) * var869.wid] & 512 != 0;
                                        } else {
                                            var924 = true;
                                        }
                                    } else {
                                        var924 = false;
                                    }
                                } else {
                                    var924 = false;
                                }
                            } else {
                                var924 = false;
                            }
                        }
                        if (!var924) {
                            if (this._level == null) {
                                var926 = null;
                            } else {
                                var926 = this._level.map;
                            }
                            var928 = cast(null, Int);
                            wid18 = var926.wid;
                            var931 = var792 + var805 * var926.wid;
                            if (var931 >= var926.fastSpots.length) {
                                var934 = false;
                            } else {
                                fastSpots6 = cast var926.fastSpots;
                                var937 = var926.fastSpots[var931];
                                if (var937 != null) {
                                    if (var928 > 31) {
                                        var941 = var937.high;
                                    } else {
                                        var941 = var937.low;
                                    }
                                    var934 = var941 & 1 << var928 != 0;
                                } else {
                                    var934 = false;
                                }
                            }
                        } else {
                            var934 = true;
                        }
                        if (var934) {
                            if (this._level == null) {
                                var947 = null;
                            } else {
                                var947 = this._level.map;
                            }
                            if (var814 >= 0 && var814 < var947.wid && var827 >= 0 && var827 < var947.hei) {
                                if (var814 >= 0 && var814 < var947.wid && var827 >= 0 && var827 < var947.hei) {
                                    wid19 = var947.wid;
                                    var969 = var947.collisions[var814 + var827 * var947.wid] & 1 != 0;
                                } else {
                                    var969 = true;
                                }
                                if (var969) {
                                    wid20 = var947.wid;
                                    if (var947.collisions[var814 + var827 * var947.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var983 = null;
                                            } else {
                                                var983 = this._level.map;
                                            }
                                            if (var814 >= 0 && var814 < var983.wid && var827 >= 0 && var827 < var983.hei) {
                                                var989 = var983.collisions;
                                                var990 = var983.wid;
                                                var992 = var814 + var827 * var990;
                                                var994 = var989[var992];
                                                if (var994 & 8 != 0) {
                                                    if (var814 < 0 || var814 >= var983.wid || var827 + 1 < 0 || var827 + 1 >= var983.hei || var983.collisions[var814 + (var827 + 1) * var983.wid] & 1 != 0) {
                                                        var1038 = var814 >= 0 && var814 < var983.wid && var827 - 1 >= 0 && var827 - 1 < var983.hei && var983.collisions[var814 + (var827 - 1) * var983.wid] & 512 != 0;
                                                    } else {
                                                        var1038 = true;
                                                    }
                                                } else {
                                                    var1038 = false;
                                                }
                                            } else {
                                                var1038 = false;
                                            }
                                        } else {
                                            var1038 = false;
                                        }
                                    } else {
                                        var1038 = true;
                                    }
                                } else {
                                    var1038 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var983 = null;
                                    } else {
                                        var983 = this._level.map;
                                    }
                                    if (var814 >= 0 && var814 < var983.wid && var827 >= 0 && var827 < var983.hei) {
                                        var989 = var983.collisions;
                                        var990 = var983.wid;
                                        var992 = var814 + var827 * var990;
                                        var994 = var989[var992];
                                        if (var994 & 8 != 0) {
                                            if (var814 < 0 || var814 >= var983.wid || var827 + 1 < 0 || var827 + 1 >= var983.hei || var983.collisions[var814 + (var827 + 1) * var983.wid] & 1 != 0) {
                                                var1038 = var814 >= 0 && var814 < var983.wid && var827 - 1 >= 0 && var827 - 1 < var983.hei && var983.collisions[var814 + (var827 - 1) * var983.wid] & 512 != 0;
                                            } else {
                                                var1038 = true;
                                            }
                                        } else {
                                            var1038 = false;
                                        }
                                    } else {
                                        var1038 = false;
                                    }
                                } else {
                                    var1038 = false;
                                }
                            }
                            if (!var1038) {
                                if (this._level == null) {
                                    var1040 = null;
                                } else {
                                    var1040 = this._level.map;
                                }
                                var1042 = cast(null, Int);
                                wid21 = var1040.wid;
                                var1045 = var814 + var827 * var1040.wid;
                                if (var1045 >= var1040.fastSpots.length) {
                                    var1048 = false;
                                } else {
                                    fastSpots7 = cast var1040.fastSpots;
                                    var1051 = var1040.fastSpots[var1045];
                                    if (var1051 != null) {
                                        if (var1042 > 31) {
                                            var1055 = var1051.high;
                                        } else {
                                            var1055 = var1051.low;
                                        }
                                        var1048 = var1055 & 1 << var1042 != 0;
                                    } else {
                                        var1048 = false;
                                    }
                                }
                            } else {
                                var1048 = true;
                            }
                            var1061 = !var1048;
                        } else {
                            var1061 = true;
                        }
                        if (var1061) {
                            var783 = false;
                        } else {
                            var1064 = var827 - var805;
                            var1065 = var814 - var792;
                            var1067 = (var1064 < 0 ? -var1064 : var1064);
                            var1069 = (var1065 < 0 ? -var1065 : var1065);
                            var1070 = var1067 > var1069;
                            if (var1067 > var1069) {
                                var828 = var805;
                                var829 = var792;
                                var830 = var827;
                                var831 = var814;
                            }
                            if (var830 < var828) {
                                var1071 = var828;
                                var828 = var830;
                                var830 = var1071;
                                var1072 = var829;
                                var829 = var831;
                                var831 = var1072;
                            }
                            var1073 = var830 - var828;
                            var1074 = var831 - var829;
                            var1078 = Math.floor((var831 - var829 < 0 ? -var1074 : var1074));
                            var1082 = Math.floor(var1073 / 2.0);
                            var1083 = var829;
                            var1084 = (var829 < var831 ? 1 : -1);
                            var1085 = true;
                            if (var1070) {
                                var1088 = var830 + 1;
                                for (var1089 in var828...var1088) {
                                    if (this._level == null) {
                                        var1091 = null;
                                    } else {
                                        var1091 = this._level.map;
                                    }
                                    if (var1083 >= 0 && var1083 < var1091.wid && var1089 >= 0 && var1089 < var1091.hei) {
                                        if (var1083 >= 0 && var1083 < var1091.wid && var1089 >= 0 && var1089 < var1091.hei) {
                                            wid22 = var1091.wid;
                                            var1113 = var1091.collisions[var1083 + var1089 * var1091.wid] & 1 != 0;
                                        } else {
                                            var1113 = true;
                                        }
                                        if (var1113) {
                                            wid23 = var1091.wid;
                                            if (var1091.collisions[var1083 + var1089 * var1091.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1127 = null;
                                                    } else {
                                                        var1127 = this._level.map;
                                                    }
                                                    if (var1083 >= 0 && var1083 < var1127.wid && var1089 >= 0 && var1089 < var1127.hei) {
                                                        var1133 = var1127.collisions;
                                                        var1134 = var1127.wid;
                                                        var1136 = var1083 + var1089 * var1134;
                                                        var1138 = var1133[var1136];
                                                        if (var1138 & 8 != 0) {
                                                            if (var1083 < 0 || var1083 >= var1127.wid || var1089 + 1 < 0 || var1089 + 1 >= var1127.hei || var1127.collisions[var1083 + (var1089 + 1) * var1127.wid] & 1 != 0) {
                                                                var1182 = var1083 >= 0 && var1083 < var1127.wid && var1089 - 1 >= 0 && var1089 - 1 < var1127.hei && var1127.collisions[var1083 + (var1089 - 1) * var1127.wid] & 512 != 0;
                                                            } else {
                                                                var1182 = true;
                                                            }
                                                        } else {
                                                            var1182 = false;
                                                        }
                                                    } else {
                                                        var1182 = false;
                                                    }
                                                } else {
                                                    var1182 = false;
                                                }
                                            } else {
                                                var1182 = true;
                                            }
                                        } else {
                                            var1182 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1127 = null;
                                            } else {
                                                var1127 = this._level.map;
                                            }
                                            if (var1083 >= 0 && var1083 < var1127.wid && var1089 >= 0 && var1089 < var1127.hei) {
                                                var1133 = var1127.collisions;
                                                var1134 = var1127.wid;
                                                var1136 = var1083 + var1089 * var1134;
                                                var1138 = var1133[var1136];
                                                if (var1138 & 8 != 0) {
                                                    if (var1083 < 0 || var1083 >= var1127.wid || var1089 + 1 < 0 || var1089 + 1 >= var1127.hei || var1127.collisions[var1083 + (var1089 + 1) * var1127.wid] & 1 != 0) {
                                                        var1182 = var1083 >= 0 && var1083 < var1127.wid && var1089 - 1 >= 0 && var1089 - 1 < var1127.hei && var1127.collisions[var1083 + (var1089 - 1) * var1127.wid] & 512 != 0;
                                                    } else {
                                                        var1182 = true;
                                                    }
                                                } else {
                                                    var1182 = false;
                                                }
                                            } else {
                                                var1182 = false;
                                            }
                                        } else {
                                            var1182 = false;
                                        }
                                    }
                                    if (!var1182) {
                                        if (this._level == null) {
                                            var1184 = null;
                                        } else {
                                            var1184 = this._level.map;
                                        }
                                        var1186 = cast(null, Int);
                                        wid24 = var1184.wid;
                                        var1189 = var1083 + var1089 * var1184.wid;
                                        if (var1189 >= var1184.fastSpots.length) {
                                            var1192 = false;
                                        } else {
                                            fastSpots8 = cast var1184.fastSpots;
                                            var1195 = var1184.fastSpots[var1189];
                                            if (var1195 != null) {
                                                if (var1186 > 31) {
                                                    var1199 = var1195.high;
                                                } else {
                                                    var1199 = var1195.low;
                                                }
                                                var1192 = var1199 & 1 << var1186 != 0;
                                            } else {
                                                var1192 = false;
                                            }
                                        }
                                    } else {
                                        var1192 = true;
                                    }
                                    if (!var1192) {
                                        var1085 = false;
                                        break;
                                    }
                                    var1205 = var1082 - var1078;
                                    var1082 = var1205;
                                    if (var1205 < 0) {
                                        var1083 += var1084;
                                        var1082 += var1073;
                                    }
                                }
                            } else {
                                var1211 = var830 + 1;
                                for (var1212 in var828...var1211) {
                                    if (this._level == null) {
                                        var1214 = null;
                                    } else {
                                        var1214 = this._level.map;
                                    }
                                    if (var1212 >= 0 && var1212 < var1214.wid && var1083 >= 0 && var1083 < var1214.hei) {
                                        if (var1212 >= 0 && var1212 < var1214.wid && var1083 >= 0 && var1083 < var1214.hei) {
                                            wid25 = var1214.wid;
                                            var1236 = var1214.collisions[var1212 + var1083 * var1214.wid] & 1 != 0;
                                        } else {
                                            var1236 = true;
                                        }
                                        if (var1236) {
                                            wid26 = var1214.wid;
                                            if (var1214.collisions[var1212 + var1083 * var1214.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var1250 = null;
                                                    } else {
                                                        var1250 = this._level.map;
                                                    }
                                                    if (var1212 >= 0 && var1212 < var1250.wid && var1083 >= 0 && var1083 < var1250.hei) {
                                                        var1256 = var1250.collisions;
                                                        var1257 = var1250.wid;
                                                        var1259 = var1212 + var1083 * var1257;
                                                        var1261 = var1256[var1259];
                                                        if (var1261 & 8 != 0) {
                                                            if (var1212 < 0 || var1212 >= var1250.wid || var1083 + 1 < 0 || var1083 + 1 >= var1250.hei || var1250.collisions[var1212 + (var1083 + 1) * var1250.wid] & 1 != 0) {
                                                                var1305 = var1212 >= 0 && var1212 < var1250.wid && var1083 - 1 >= 0 && var1083 - 1 < var1250.hei && var1250.collisions[var1212 + (var1083 - 1) * var1250.wid] & 512 != 0;
                                                            } else {
                                                                var1305 = true;
                                                            }
                                                        } else {
                                                            var1305 = false;
                                                        }
                                                    } else {
                                                        var1305 = false;
                                                    }
                                                } else {
                                                    var1305 = false;
                                                }
                                            } else {
                                                var1305 = true;
                                            }
                                        } else {
                                            var1305 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var1250 = null;
                                            } else {
                                                var1250 = this._level.map;
                                            }
                                            if (var1212 >= 0 && var1212 < var1250.wid && var1083 >= 0 && var1083 < var1250.hei) {
                                                var1256 = var1250.collisions;
                                                var1257 = var1250.wid;
                                                var1259 = var1212 + var1083 * var1257;
                                                var1261 = var1256[var1259];
                                                if (var1261 & 8 != 0) {
                                                    if (var1212 < 0 || var1212 >= var1250.wid || var1083 + 1 < 0 || var1083 + 1 >= var1250.hei || var1250.collisions[var1212 + (var1083 + 1) * var1250.wid] & 1 != 0) {
                                                        var1305 = var1212 >= 0 && var1212 < var1250.wid && var1083 - 1 >= 0 && var1083 - 1 < var1250.hei && var1250.collisions[var1212 + (var1083 - 1) * var1250.wid] & 512 != 0;
                                                    } else {
                                                        var1305 = true;
                                                    }
                                                } else {
                                                    var1305 = false;
                                                }
                                            } else {
                                                var1305 = false;
                                            }
                                        } else {
                                            var1305 = false;
                                        }
                                    }
                                    if (!var1305) {
                                        if (this._level == null) {
                                            var1307 = null;
                                        } else {
                                            var1307 = this._level.map;
                                        }
                                        var1309 = cast(null, Int);
                                        wid27 = var1307.wid;
                                        var1312 = var1212 + var1083 * var1307.wid;
                                        if (var1312 >= var1307.fastSpots.length) {
                                            var1315 = false;
                                        } else {
                                            fastSpots9 = cast var1307.fastSpots;
                                            var1318 = var1307.fastSpots[var1312];
                                            if (var1318 != null) {
                                                if (var1309 > 31) {
                                                    var1322 = var1318.high;
                                                } else {
                                                    var1322 = var1318.low;
                                                }
                                                var1315 = var1322 & 1 << var1309 != 0;
                                            } else {
                                                var1315 = false;
                                            }
                                        }
                                    } else {
                                        var1315 = true;
                                    }
                                    if (!var1315) {
                                        var1085 = false;
                                        break;
                                    }
                                    var1328 = var1082 - var1078;
                                    var1082 = var1328;
                                    if (var1328 < 0) {
                                        var1083 += var1084;
                                        var1082 += var1073;
                                    }
                                }
                            }
                            var783 = var1085;
                        }
                    } else {
                        var1332 = var792;
                        var1333 = var805;
                        var1334 = var814;
                        var1335 = var827;
                        if (false) {
                            var1336 = this.isPositionEmptyWithoutOneWay;
                        } else {
                            var1336 = this.isPositionEmpty;
                        }
                        if (var1336(var792, var805) && var1336(var814, var827)) {
                            var1340 = var827 - var805;
                            var1341 = var814 - var792;
                            var1343 = (var1340 < 0 ? -var1340 : var1340);
                            var1345 = (var1341 < 0 ? -var1341 : var1341);
                            var1346 = var1343 > var1345;
                            if (var1343 > var1345) {
                                var1332 = var805;
                                var1333 = var792;
                                var1334 = var827;
                                var1335 = var814;
                            }
                            if (var1334 < var1332) {
                                var1347 = var1332;
                                var1332 = var1334;
                                var1334 = var1347;
                                var1348 = var1333;
                                var1333 = var1335;
                                var1335 = var1348;
                            }
                            var1349 = var1334 - var1332;
                            var1350 = var1335 - var1333;
                            var1354 = Math.floor((var1335 - var1333 < 0 ? -var1350 : var1350));
                            var1358 = Math.floor(var1349 / 2.0);
                            var1359 = var1333;
                            var1360 = (var1333 < var1335 ? 1 : -1);
                            var1361 = true;
                            if (var1346) {
                                var1364 = var1334 + 1;
                                for (var1365 in var1332...var1364) {
                                    var1366 = var1336(var1359, var1365);
                                    if (!var1366) {
                                        var1361 = false;
                                        break;
                                    }
                                    var1368 = var1358 - var1354;
                                    var1358 = var1368;
                                    if (var1368 < 0) {
                                        var1359 += var1360;
                                        var1358 += var1349;
                                    }
                                }
                            } else {
                                var1374 = var1334 + 1;
                                for (var1375 in var1332...var1374) {
                                    var1376 = var1336(var1375, var1359);
                                    if (!var1376) {
                                        var1361 = false;
                                        break;
                                    }
                                    var1378 = var1358 - var1354;
                                    var1358 = var1378;
                                    if (var1378 < 0) {
                                        var1359 += var1360;
                                        var1358 += var1349;
                                    }
                                }
                            }
                            var783 = var1361;
                        } else {
                            var783 = false;
                        }
                    }
                }
            } else {
                var783 = false;
            }
            if (var783) {
                this.pickUpByEntity(m);
                super.destroy();
                break;
            }
        }
    }

    public function pickMagnetTarget(): Void {
        var dist: Float;
        var var34: Float;
        var var41: Float;
        var var54: Float;
        if (this.canBePickedByEntity) {
            var mobStealing: en.Mob = null;
            var mobDistance: Float = -1.0;
            var maxVacuumDist: Float = cast((cast Data.mob.byId.get("U28_VacuumCleaner") : { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }).props.range, Float);
            for (m in (cast pr.Level.inlineL41(this._level.entitiesByClass, 40139) : Array<en.mob.U28_VacuumCleaner>)) {
                if (m == null) {
                    dist = 99999.0;
                } else {
                    if (m == null) {
                        var34 = 99999.0;
                    } else {
                        var41 = this.cx + this.xr - (m.cx + m.xr);
                        var54 = this.cy + this.yr - 0.020833333333333332 * this.hei - (m.cy + m.yr - 0.020833333333333332 * m.hei);
                        var34 = var41 * var41 + var54 * var54;
                    }
                    dist = Math.sqrt(var34);
                }
                if (dist < maxVacuumDist && (mobDistance == -1.0 || mobDistance >= dist)) {
                    mobStealing = m;
                    mobDistance = dist;
                }
            }
            if (mobStealing != null) {
                this.allocateTo(mobStealing);
                return;
            }
        }
        for (h in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            if (this.canBePickedUpBy(h)) {
                this.allocateTo(h);
                return;
            }
        }
    }

    public override function getCLID(): Int {
        return en.Loot.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out10: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out11: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out12: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.floating ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var lifeTimer2: Float = this.lifeTimer;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), lifeTimer2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, lifeTimer2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var magnetDist2: Float = this.magnetDist;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), magnetDist2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, magnetDist2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var pickDist2: Float = this.pickDist;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), pickDist2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, pickDist2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var var100: Int = (this.magneting ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out6.b);
        var pos3: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos3 + 1;
        b3[pos3] = var100;
        __ctx.addKnownRef(this.magnetedTo);
        var magnetFrames2: Float = this.magnetFrames;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), magnetFrames2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, magnetFrames2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
        if (this.tailColor == null) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out8.b);
            var pos4: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out9.b);
            var pos5: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos5 + 1;
            b5[pos5] = 1;
            var tailColor2: Int = cast(this.tailColor, Int);
            if (tailColor2 >= 0 && tailColor2 < 128) {
                out10 = __ctx.out;
                if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                    (@:privateAccess out10.__expand(0));
                }
                b6 = (@:privateAccess out10.b);
                pos6 = (@:privateAccess out10.pos);
                @:privateAccess out10.pos = pos6 + 1;
                b6[pos6] = tailColor2;
            } else {
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                b7 = (@:privateAccess out11.b);
                pos7 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos7 + 1;
                b7[pos7] = 128;
                out12 = __ctx.out;
                if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                    (@:privateAccess out12.__expand(0));
                }
                (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), tailColor2);
                @:privateAccess out12.pos += 4;
            }
        }
        var var187: Int = (this.destroyOnEnd ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out13.b);
        var pos8: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos8 + 1;
        b8[pos8] = var187;
        var var197: Int = (this.needSightToMagnet ? 1 : 0);
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
            (@:privateAccess out14.__expand(0));
        }
        var b9: hl.Bytes = (@:privateAccess out14.b);
        var pos9: Int = (@:privateAccess out14.pos);
        @:privateAccess out14.pos = pos9 + 1;
        b9[pos9] = var197;
        var magnetMaxDurationS2: Float = this.magnetMaxDurationS;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), magnetMaxDurationS2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, magnetMaxDurationS2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        var var234: Int = (this.canBePickedByEntity ? 1 : 0);
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
            (@:privateAccess out16.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out16.b);
        var pos10: Int = (@:privateAccess out16.pos);
        @:privateAccess out16.pos = pos10 + 1;
        b10[pos10] = var234;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("floating");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lifeTimer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("magnetDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("pickDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("magneting");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("magnetedTo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("magnetFrames");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tailColor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("destroyOnEnd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("needSightToMagnet");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("magnetMaxDurationS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("canBePickedByEntity");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.Loot.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.magneting = false;
        this.magnetFrames = 0.0;
        this.destroyOnEnd = false;
        this.needSightToMagnet = true;
        this.magnetMaxDurationS = 2.7;
        this.canBePickedByEntity = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        var var3: Bool = input2.get(inPos2) != 0;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = (var3 ? 0.5 : 1.0);
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        this.floating = var3;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lifeTimer = float5;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.magnetDist = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.pickDist = float2;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.magneting = input3.get(inPos3) != 0;
        this.magnetedTo = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.magnetFrames = float3;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var58: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var get2: Int = input4.get(inPos4);
        if (get2 == 0) {
            this.tailColor = null;
        } else {
            var input5: haxe.io.Bytes = __ctx.input;
            var inPos5: Int = __ctx.inPos;
            var var64: Int = inPos5;
            __ctx.inPos = inPos5 + 1;
            var var66: Int = input5.get(inPos5);
            if (var66 == 128) {
                var66 = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.tailColor = var66;
        }
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        __ctx.inPos = inPos6 + 1;
        this.destroyOnEnd = input6.get(inPos6) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        __ctx.inPos = inPos7 + 1;
        this.needSightToMagnet = input7.get(inPos7) != 0;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.magnetMaxDurationS = float4;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.canBePickedByEntity = input8.get(inPos8) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Loot.__eclids;
    }
}
