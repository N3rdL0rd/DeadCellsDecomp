// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
class Rod extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Rod);
    public static var __eclids: Array<Int> = [19023, 38538];

    public var power: pow.LightningRod;
    public var isLastRod: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, power: pow.LightningRod, isLastRod: Bool) {
        var var12: LevelMap;
        var var38: LevelMap;
        var cx2: Int;
        var var40: Int;
        var yr2: Float;
        var var15: LevelMap;
        var groundYr: Float;
        var var24: Bool;
        var var65: LevelMap;
        var var67: Int;
        var var68: Int;
        var cdInst: tool.Cooldown.CdInst;
        super(lvl, x, y);
        this.baseWeight = 0.0;
        this.hasGravity = true;
        this.power = power;
        this.isLastRod = isLastRod;
        if (this._level != null) {
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            if (var12 != null) {
                if (this._level == null) {
                    var38 = null;
                } else {
                    var38 = this._level.map;
                }
                cx2 = this.cx;
                var40 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var38.wid || var40 < 0 || var40 >= var38.hei || var38.collisions[cx2 + var40 * var38.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var15 = null;
                    } else {
                        var15 = this._level.map;
                    }
                    groundYr = var15.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var24 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var65 = null;
                            } else {
                                var65 = this._level.map;
                            }
                            var67 = this.cx;
                            var68 = this.cy;
                            var24 = var67 >= 0 && var67 < var65.wid && var68 >= 0 && var68 < var65.hei && var65.collisions[var67 + var68 * var65.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var65 = null;
                        } else {
                            var65 = this._level.map;
                        }
                        var67 = this.cx;
                        var68 = this.cy;
                        var24 = var67 >= 0 && var67 < var65.wid && var68 >= 0 && var68 < var65.hei && var65.collisions[var67 + var68 * var65.wid] & 512 != 0;
                    } else {
                        var24 = false;
                    }
                }
            } else {
                var24 = false;
            }
        } else {
            var24 = false;
        }
        if (var24 && isLastRod) {
            var cd2: tool.Cooldown = this.cd;
            var var89: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1965031424);
            if (get2 == null || !(var89 < get2.frames) || !false) {
                if (var89 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var89;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1965031424, var89);
                        cd2.fastCheck.set(-1965031424, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function onReload(): Void {
        super.onReload();
    }

    public override function initGfx(): Void {
        var var15: LevelMap;
        var var51: LevelMap;
        var cx2: Int;
        var var54: Int;
        var yr2: Float;
        var var19: LevelMap;
        var groundYr: Float;
        var var28: Bool;
        var var79: LevelMap;
        var var81: Int;
        var var82: Int;
        var var43: String = "";
        super.initGfx();
        super.initSprite(Assets.gameElements, "lightningRod", 0.5, cast 1, null, false, null, null);
        if (this._level != null) {
            if (this._level == null) {
                var15 = null;
            } else {
                var15 = this._level.map;
            }
            if (var15 != null) {
                if (this._level == null) {
                    var51 = null;
                } else {
                    var51 = this._level.map;
                }
                cx2 = this.cx;
                var54 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var51.wid || var54 < 0 || var54 >= var51.hei || var51.collisions[cx2 + var54 * var51.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var19 = null;
                    } else {
                        var19 = this._level.map;
                    }
                    groundYr = var19.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var28 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var79 = null;
                            } else {
                                var79 = this._level.map;
                            }
                            var81 = this.cx;
                            var82 = this.cy;
                            var28 = var81 >= 0 && var81 < var79.wid && var82 >= 0 && var82 < var79.hei && var79.collisions[var81 + var82 * var79.wid] & 512 != 0;
                        } else {
                            var28 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var79 = null;
                        } else {
                            var79 = this._level.map;
                        }
                        var81 = this.cx;
                        var82 = this.cy;
                        var28 = var81 >= 0 && var81 < var79.wid && var82 >= 0 && var82 < var79.hei && var79.collisions[var81 + var82 * var79.wid] & 512 != 0;
                    } else {
                        var28 = false;
                    }
                }
            } else {
                var28 = false;
            }
        } else {
            var28 = false;
        }
        if (var28) {
            var spr2: HSprite = this.spr;
            var var109: Float = spr2.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1));
            spr2.posChanged = true;
            spr2.rotation = var109;
            this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 72.0, 6507316, 6451334);
        }
        var powerItem: tool.InventItem = this.power.item;
        if (powerItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = powerItem.kind;
            switch (kind2) {
                case Weapon(enumParam150):
                    var43 = enumParam150;
                case Active(enumParam151):
                    var43 = enumParam151;
                case Talisman(enumParam152):
                    var43 = enumParam152;
                case BagItem(enumParam153):
                    var43 = enumParam153;
                case __D_Passive:
                    var43 = null;
                case Consumable(enumParam154):
                    var43 = enumParam154;
                case PreciousLoot(enumParam155):
                    var43 = enumParam155;
                case Meta(enumParam156):
                    var43 = enumParam156;
                case Perk(enumParam157):
                    var43 = enumParam157;
                case Skin(enumParam158):
                    var43 = enumParam158;
                case Head(enumParam159):
                    var43 = enumParam159;
                case Aspect(enumParam160):
                    var43 = enumParam160;
                case BossRushStatueUnlock(enumParam161):
                    var43 = enumParam161;
            }
            powerItem._itemData = dataItem.byId.get(var43);
        }
        var info: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = powerItem._itemData;
        super.setGlowColor(cast(info.props.color, Int), info.props.color2, null, null);
    }

    public override function onTouchGround(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onTouchGround();
        var spr2: HSprite = this.spr;
        var var29: Float = spr2.rotation + Math.PI * (Math.random() * 0.05 * (Std.random(2) * 2 - 1));
        spr2.posChanged = true;
        spr2.rotation = var29;
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 72.0, 6507316, 6451334);
        if (this.isLastRod) {
            var cd2: tool.Cooldown = this.cd;
            var var53: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1965031424);
            if (get2 == null || !(var53 < get2.frames) || !false) {
                if (var53 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var53;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1965031424, var53);
                        cd2.fastCheck.set(-1965031424, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "detonate") {
            this.power.prematureTrigger();
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function getCLID(): Int {
        return en.Rod.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Rod.__eclids;
    }
}
