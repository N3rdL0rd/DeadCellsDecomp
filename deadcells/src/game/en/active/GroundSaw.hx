// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class GroundSaw extends en.Active {
    public static var __eclids: Array<Int> = [44837, 30318, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.GroundSaw);

    public var saws: Array<{ var dr: Float; var s: Float; var x: Float; }>;
    public var sawSprites: Array<HSprite>;
    public var hasSound: Bool;
    public var left: Int;
    public var right: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var20: String = "";
        this.sawSprites = ([] : Array<HSprite>);
        this.saws = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
        super(h, cx, cy, i);
        this.hasSound = false;
        this.powerDistMul = 1.5;
        super.setAffectS(26, 99999.0, 0.0, null);
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam51):
                        var20 = enumParam51;
                    case Active(enumParam52):
                        var20 = enumParam52;
                    case Talisman(enumParam53):
                        var20 = enumParam53;
                    case BagItem(enumParam54):
                        var20 = enumParam54;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam55):
                        var20 = enumParam55;
                    case PreciousLoot(enumParam56):
                        var20 = enumParam56;
                    case Meta(enumParam57):
                        var20 = enumParam57;
                    case Perk(enumParam58):
                        var20 = enumParam58;
                    case Skin(enumParam59):
                        var20 = enumParam59;
                    case Head(enumParam60):
                        var20 = enumParam60;
                    case Aspect(enumParam61):
                        var20 = enumParam61;
                    case BossRushStatueUnlock(enumParam62):
                        var20 = enumParam62;
                }
                item3._itemData = dataItem.byId.get(var20);
            }
            var15 = item3._itemData;
        }
        super.initLife(cast(var15.props.life, Int), null);
    }

    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.GroundSaw {
        var e: en.active.GroundSaw = new en.active.GroundSaw(h, cx, cy, i);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        var var39: Null<Int>;
        var var41: Null<Float>;
        var var43: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var sS: Float;
        super.initGfx();
        super.initSprite(Assets.gameElements, "sawBase", cast 0, null, null, null, null, null);
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.0;
        sprPivot.centerFactorY = 0.1;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.sawSprites = ([] : Array<HSprite>);
        for (s in this.saws) {
            var39 = 0;
            var41 = 0.5;
            var43 = 0.5;
            if (var43 == null) {
                var43 = 0.0;
            }
            if (var41 == null) {
                var41 = 0.0;
            }
            if (var39 == null) {
                var39 = 0;
            }
            e = new HSprite(Assets.gameElements, "saw", var39, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var41, Float);
            ePivot.centerFactorY = cast(var43, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this.sawSprites.push(e);
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            sS = s.s;
            e.posChanged = true;
            e.scaleX = sS;
            e.posChanged = true;
            e.scaleY = sS;
        }
        super.enableBar(8959169, false);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.sawSprites) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (s in this.sawSprites) {
            if (s != null && s.parent != null) {
                s.parent.removeChild(s);
            }
        }
        this.sawSprites = null;
        this.saws = null;
    }

    public override function init(): Void {
        var var4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String = "";
        var var21: LevelMap;
        var var69: Bool;
        var var71: LevelMap;
        var var29: Bool;
        var var107: LevelMap;
        var var130: Bool;
        var var132: LevelMap;
        var var156: Bool;
        super.clearActiveCells();
        this.left = this.cx;
        if (this.item == null) {
            var4 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam230):
                        var9 = enumParam230;
                    case Active(enumParam231):
                        var9 = enumParam231;
                    case Talisman(enumParam232):
                        var9 = enumParam232;
                    case BagItem(enumParam233):
                        var9 = enumParam233;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam234):
                        var9 = enumParam234;
                    case PreciousLoot(enumParam235):
                        var9 = enumParam235;
                    case Meta(enumParam236):
                        var9 = enumParam236;
                    case Perk(enumParam237):
                        var9 = enumParam237;
                    case Skin(enumParam238):
                        var9 = enumParam238;
                    case Head(enumParam239):
                        var9 = enumParam239;
                    case Aspect(enumParam240):
                        var9 = enumParam240;
                    case BossRushStatueUnlock(enumParam241):
                        var9 = enumParam241;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var4 = item3._itemData;
        }
        var d: Int = Std.int(cast(var4.props.distance, Float));
        while (true) {
            var var15: Float = this.left - this.cx;
            if ((var15 < 0.0 ? -var15 : var15) < (d : Float)) {
                if (this._level == null) {
                    var21 = null;
                } else {
                    var21 = this._level.map;
                }
                var var56: Int = this.left - 1;
                var cy2: Int = this.cy;
                var69 = !(var56 < 0 || var56 >= var21.wid || cy2 < 0 || cy2 >= var21.hei || var21.collisions[var56 + cy2 * var21.wid] & 1 != 0);
            } else {
                var69 = false;
            }
            if (var69) {
                if (this._level == null) {
                    var71 = null;
                } else {
                    var71 = this._level.map;
                }
                var var75: Int = this.left - 1;
                var var78: Int = this.cy + 1;
                var29 = var75 < 0 || var75 >= var71.wid || var78 < 0 || var78 >= var71.hei || var71.collisions[var75 + var78 * var71.wid] & 1 != 0;
            } else {
                var29 = false;
            }
            if (!var29) {
                break;
            }
            this.left--;
        }
        this.right = this.cx;
        while (true) {
            var var102: Float = this.right - this.cx;
            if ((var102 < 0.0 ? -var102 : var102) < (d : Float)) {
                if (this._level == null) {
                    var107 = null;
                } else {
                    var107 = this._level.map;
                }
                var var111: Int = this.right + 1;
                var cy3: Int = this.cy;
                var130 = !(var111 < 0 || var111 >= var107.wid || cy3 < 0 || cy3 >= var107.hei || var107.collisions[var111 + cy3 * var107.wid] & 1 != 0);
            } else {
                var130 = false;
            }
            if (var130) {
                if (this._level == null) {
                    var132 = null;
                } else {
                    var132 = this._level.map;
                }
                var var136: Int = this.right + 1;
                var var139: Int = this.cy + 1;
                var156 = var136 < 0 || var136 >= var132.wid || var139 < 0 || var139 >= var132.hei || var132.collisions[var136 + var139 * var132.wid] & 1 != 0;
            } else {
                var156 = false;
            }
            if (!var156) {
                break;
            }
            this.right++;
        }
        var var162: Int = this.right + 1;
        for (x in this.left...var162) {
            super.addActiveCell(x - this.cx, -1);
        }
        var var169: Int = this.right + 1;
        for (x in this.left...var169) {
            super.addActiveCell(x - this.cx, 0);
        }
        var var176: Int = this.right + 1;
        for (x in this.left...var176) {
            super.addActiveCell(x - this.cx, 1);
        }
        this.saws = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
        var var184: Int = this.right + 1;
        for (x in this.left...var184) {
            this.saws.push(cast { x: (x + (0.1 + Math.random() * 0.15)) * 24.0, dr: 0.15 + Math.random() * 0.1, s: 0.7 + Math.random() * 0.30000000000000004 });
            this.saws.push(cast { x: (x + (0.75 + Math.random() * 0.15000000000000002)) * 24.0, dr: 0.12 + Math.random() * 0.06, s: 0.5 + Math.random() * 0.09999999999999998 });
        }
        super.init();
    }

    public override function postUpdate(): Void {
        var var17: h2d.col.IPoint;
        var sp: HSprite;
        var sX: Float;
        var var150: Float;
        var var157: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = this.left * 24;
        var spr4: HSprite = this.spr;
        var var42: Int = (this.right - this.left + 1) * 24;
        var spr3: HSprite = this.spr;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData2: FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData2.x, frameData2.y);
            spr3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var17 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var17.x = -Std.int(spr3.pivot.coordX + realX2);
                var17.y = -Std.int(spr3.pivot.coordY + realY2);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var17.x = -Std.int(realWid2 * spr3.pivot.centerFactorX + realX2);
                    var17.y = -Std.int(realHei2 * spr3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr3.rawTile.width;
            var rawTileHeight: Float = spr3.rawTile.height;
            var17 = new h2d.col.IPoint();
            if (!spr3.pivot.isUndefined && !spr3.pivot.usingFactor) {
                var17.x = -Std.int(spr3.pivot.coordX);
                var17.y = -Std.int(spr3.pivot.coordY);
            } else {
                if (!spr3.pivot.isUndefined && spr3.pivot.usingFactor) {
                    var17.x = -Std.int(rawTileWidth * spr3.pivot.centerFactorX);
                    var17.y = -Std.int(rawTileHeight * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = var17.x;
        spr3.rawTile.dy = var17.y;
        spr4.posChanged = true;
        spr4.scaleX = var42 / spr3.rawTile.width;
        var i: Int = 0;
        for (s in this.saws) {
            sp = this.sawSprites[i];
            if (this.affects[37].length > 0) {
                sp.posChanged = true;
                sp.x = s.x;
                sp.posChanged = true;
                sp.y = this.spr.y - 4.0;
            } else {
                sX = s.x;
                var150 = this.spr.y - 4.0 + 2.0 * Math.cos(i + pr.Game.ME.ftime * 0.2);
                sp.posChanged = true;
                sp.x = sX;
                sp.posChanged = true;
                sp.y = var150;
                var157 = sp.rotation + s.dr * super.get_tmod();
                sp.posChanged = true;
                sp.rotation = var157;
            }
            sp.set_visible(this.spr.visible);
            sp.alpha = this.spr.alpha;
            i++;
        }
    }

    public function checkFallHit(e: en.Mob, floors: Float): Bool {
        if (!this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy))) {
            return false;
        }
        if (floors <= 0.0) {
            return false;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, 20 + Std.random(11), null);
        atk.addTag(7);
        tool.atk.AttackUtils.hit(atk, e);
        return true;
    }

    public override function fixedUpdate(): Void {
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var19: String = "";
        var var21: Float;
        var var102: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var tf: tool.TargetHelper;
        var var119: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var propsDps: Dynamic;
        var typeof2: Type.ValueType;
        var var248: String;
        var var39: Array<Float>;
        var var160: Float;
        var var165: Float;
        var var42: Float;
        var var191: Float;
        var var209: Float;
        var var224: Float;
        var var230: Float;
        var var48: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var atk: tool.atk.AttackData;
        var var287: Array<Entity>;
        var parent2: en.Hero;
        var item6: tool.InventItem;
        var var60: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var dotDmg: Float;
        var var62: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var e: Event;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1463812096)) {
            if (this.affects[37].length <= 0) {
                cd3 = this.cd;
                cd2 = this.cd;
                if (this.item == null) {
                    var13 = null;
                } else {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam397):
                                var19 = enumParam397;
                            case Active(enumParam398):
                                var19 = enumParam398;
                            case Talisman(enumParam399):
                                var19 = enumParam399;
                            case BagItem(enumParam400):
                                var19 = enumParam400;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam401):
                                var19 = enumParam401;
                            case PreciousLoot(enumParam402):
                                var19 = enumParam402;
                            case Meta(enumParam403):
                                var19 = enumParam403;
                            case Perk(enumParam404):
                                var19 = enumParam404;
                            case Skin(enumParam405):
                                var19 = enumParam405;
                            case Head(enumParam406):
                                var19 = enumParam406;
                            case Aspect(enumParam407):
                                var19 = enumParam407;
                            case BossRushStatueUnlock(enumParam408):
                                var19 = enumParam408;
                        }
                        item3._itemData = dataItem.byId.get(var19);
                    }
                    var13 = item3._itemData;
                }
                var21 = cast(var13.props.effectCD, Float) * cd2.baseFps;
                var102 = Math.ffloor(var21 * 1000.0) / 1000.0;
                get2 = cd3.fastCheck.get(1463812096);
                if (get2 == null || var102 >= get2.frames || !false) {
                    if (var102 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd3.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd3.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var102;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1463812096, var102);
                            cd3.fastCheck.set(1463812096, cdInst);
                            cd3.cdList.push(cdInst);
                        }
                    }
                }
                tf = this._team.get_targetHelper().init(this);
                tf.filterByDeltaCells(this.activeCells);
                if (this.item == null) {
                    var119 = null;
                } else {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam409):
                                var19 = enumParam409;
                            case Active(enumParam410):
                                var19 = enumParam410;
                            case Talisman(enumParam411):
                                var19 = enumParam411;
                            case BagItem(enumParam412):
                                var19 = enumParam412;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam413):
                                var19 = enumParam413;
                            case PreciousLoot(enumParam414):
                                var19 = enumParam414;
                            case Meta(enumParam415):
                                var19 = enumParam415;
                            case Perk(enumParam416):
                                var19 = enumParam416;
                            case Skin(enumParam417):
                                var19 = enumParam417;
                            case Head(enumParam418):
                                var19 = enumParam418;
                            case Aspect(enumParam419):
                                var19 = enumParam419;
                            case BossRushStatueUnlock(enumParam420):
                                var19 = enumParam420;
                        }
                        item4._itemData = dataItem2.byId.get(var19);
                    }
                    var119 = item4._itemData;
                }
                propsDps = var119.props.dps;
                if (propsDps == null) {
                    var21 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsDps);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var21 = cast(propsDps, Float);
                        case TBool:
                            var21 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(var36):
                            if (var36 != hl.types.ArrayBase) {
                                if (var36 != String) {
                                    var21 = 0.0;
                                } else {
                                    if (propsDps == null) {
                                        var248 = null;
                                    } else {
                                        var248 = Std.string(propsDps);
                                    }
                                    var19 = var248.substr(1, 999);
                                    var21 = cast(Std.parseInt("0x" + var19), Int);
                                }
                            } else {
                                var39 = propsDps;
                                if (var39.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var160 = var39[0];
                                        if (null == null) {
                                            var165 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var42 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var42;
                                            var165 = 0.9 + ((Std.int(var42) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var42 = var160 * var165;
                                        if (Type.typeof(var39[0]) == Type.ValueType.TInt) {
                                            var191 = Std.int((var42 > 0.0 ? var42 + 0.5 : (var42 < 0.0 ? var42 - 0.5 : 0.0)));
                                        } else {
                                            var191 = var42;
                                        }
                                        var21 = var191;
                                    } else {
                                        var21 = var39[0];
                                    }
                                } else {
                                    if (false) {
                                        var21 = (var39[0] + var39[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var209 = var39[0];
                                            var21 = var209 + Math.random() * (var39[1] - var209);
                                        } else {
                                            var224 = var39[0];
                                            var230 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var230;
                                            var21 = var224 + ((Std.int(var230) & 1073741823) : Int) % 10007 / 10007.0 * (var39[1] - var224);
                                        }
                                    }
                                }
                            }
                        default:
                            var21 = 0.0;
                    }
                }
                if (this.item == null) {
                    var48 = null;
                } else {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam421):
                                var19 = enumParam421;
                            case Active(enumParam422):
                                var19 = enumParam422;
                            case Talisman(enumParam423):
                                var19 = enumParam423;
                            case BagItem(enumParam424):
                                var19 = enumParam424;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam425):
                                var19 = enumParam425;
                            case PreciousLoot(enumParam426):
                                var19 = enumParam426;
                            case Meta(enumParam427):
                                var19 = enumParam427;
                            case Perk(enumParam428):
                                var19 = enumParam428;
                            case Skin(enumParam429):
                                var19 = enumParam429;
                            case Head(enumParam430):
                                var19 = enumParam430;
                            case Aspect(enumParam431):
                                var19 = enumParam431;
                            case BossRushStatueUnlock(enumParam432):
                                var19 = enumParam432;
                        }
                        item5._itemData = dataItem3.byId.get(var19);
                    }
                    var48 = item5._itemData;
                }
                atk = tool.atk.AttackUtils.createFromHeroActive(this, var21 * cast(var48.props.effectCD, Float));
                atk.addTag(7);
                var287 = ([] : Array<Entity>);
                for (var55 in tf.currents) {
                    if (!var55.out) {
                        var287.push(var55.e);
                    }
                }
                for (e1 in var287) {
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.isSuccess() && Std.is(e1, en.Mob)) {
                        parent2 = (cast this.parent : en.Hero);
                        item6 = this.item;
                        if (this.item == null) {
                            var60 = null;
                        } else {
                            item7 = this.item;
                            if (item7._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = item7.kind;
                                switch (kind5) {
                                    case Weapon(enumParam433):
                                        var19 = enumParam433;
                                    case Active(enumParam434):
                                        var19 = enumParam434;
                                    case Talisman(enumParam435):
                                        var19 = enumParam435;
                                    case BagItem(enumParam436):
                                        var19 = enumParam436;
                                    case __D_Passive:
                                        var19 = null;
                                    case Consumable(enumParam437):
                                        var19 = enumParam437;
                                    case PreciousLoot(enumParam438):
                                        var19 = enumParam438;
                                    case Meta(enumParam439):
                                        var19 = enumParam439;
                                    case Perk(enumParam440):
                                        var19 = enumParam440;
                                    case Skin(enumParam441):
                                        var19 = enumParam441;
                                    case Head(enumParam442):
                                        var19 = enumParam442;
                                    case Aspect(enumParam443):
                                        var19 = enumParam443;
                                    case BossRushStatueUnlock(enumParam444):
                                        var19 = enumParam444;
                                }
                                item7._itemData = dataItem4.byId.get(var19);
                            }
                            var60 = item7._itemData;
                        }
                        dotDmg = parent2.getDoTValue(item6, var60.props.dotDps, e1, null);
                        if (this.item == null) {
                            var62 = null;
                        } else {
                            item8 = this.item;
                            if (item8._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item8.kind;
                                switch (kind6) {
                                    case Weapon(enumParam445):
                                        var19 = enumParam445;
                                    case Active(enumParam446):
                                        var19 = enumParam446;
                                    case Talisman(enumParam447):
                                        var19 = enumParam447;
                                    case BagItem(enumParam448):
                                        var19 = enumParam448;
                                    case __D_Passive:
                                        var19 = null;
                                    case Consumable(enumParam449):
                                        var19 = enumParam449;
                                    case PreciousLoot(enumParam450):
                                        var19 = enumParam450;
                                    case Meta(enumParam451):
                                        var19 = enumParam451;
                                    case Perk(enumParam452):
                                        var19 = enumParam452;
                                    case Skin(enumParam453):
                                        var19 = enumParam453;
                                    case Head(enumParam454):
                                        var19 = enumParam454;
                                    case Aspect(enumParam455):
                                        var19 = enumParam455;
                                    case BossRushStatueUnlock(enumParam456):
                                        var19 = enumParam456;
                                }
                                item8._itemData = dataItem5.byId.get(var19);
                            }
                            var62 = item8._itemData;
                        }
                        e1.setAffectS(89, cast(var62.props.duration, Float), dotDmg, null);
                        (cast e1 : en.Mob).addThreat(this.parent, 100.0);
                    }
                    tool.atk.AttackUtils.createFromHeroAndHit(null, 1, 1, this);
                }
            }
        }
        if (!this.hasSound) {
            if (this.affects[37].length <= 0) {
                e = this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/active/active_saw_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.4, null, null);
                e.holdWhile(function(): Bool {
        var var9: Array<Dynamic>;
        if (this.life > 0 && !this.destroyed) {
            var9 = this.affects[37];
        } else {
            return false;
        }
        return var9.length <= 0;
    }, true, 0.2, null);
                this.hasSound = true;
            }
        }
        if (this.hasSound) {
            if (this.affects[37].length > 0) {
                this.hasSound = false;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.GroundSaw.__eclids;
    }

    public override function getCLID(): Int {
        return en.active.GroundSaw.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        var out6: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var var70: Int;
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var dr2: Float;
        var out10: haxe.io.BytesBuffer;
        var bytesAlignBuffer: hl.Bytes;
        var s2: Float;
        var out11: haxe.io.BytesBuffer;
        var bytesAlignBuffer2: hl.Bytes;
        var x2: Float;
        var out12: haxe.io.BytesBuffer;
        var bytesAlignBuffer3: hl.Bytes;
        super.serialize(__ctx);
        var saws2: Array<{ var dr: Float; var s: Float; var x: Float; }> = cast this.saws;
        if (saws2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var var26: Int = saws2.length + 1;
            if (var26 >= 0 && var26 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var26;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var26);
                @:privateAccess out5.pos += 4;
            }
            for (var11 in saws2) {
                if (var11 == null) {
                    out6 = __ctx.out;
                    if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                        (@:privateAccess out6.__expand(0));
                    }
                    b5 = (@:privateAccess out6.b);
                    pos5 = (@:privateAccess out6.pos);
                    @:privateAccess out6.pos = pos5 + 1;
                    b5[pos5] = 0;
                } else {
                    var70 = 0 + 1;
                    if (0 + 1 >= 0 && 0 + 1 < 128) {
                        out7 = __ctx.out;
                        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                            (@:privateAccess out7.__expand(0));
                        }
                        b6 = (@:privateAccess out7.b);
                        pos6 = (@:privateAccess out7.pos);
                        @:privateAccess out7.pos = pos6 + 1;
                        b6[pos6] = var70;
                    } else {
                        out8 = __ctx.out;
                        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                            (@:privateAccess out8.__expand(0));
                        }
                        b7 = (@:privateAccess out8.b);
                        pos7 = (@:privateAccess out8.pos);
                        @:privateAccess out8.pos = pos7 + 1;
                        b7[pos7] = 128;
                        out9 = __ctx.out;
                        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                            (@:privateAccess out9.__expand(0));
                        }
                        (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var70);
                        @:privateAccess out9.pos += 4;
                    }
                    dr2 = var11.dr;
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                        (@:privateAccess out10.__expand(0));
                    }
                    if ((@:privateAccess out10.pos) & 3 == 0) {
                        (@:privateAccess out10.b).setF32((@:privateAccess out10.pos), dr2);
                    } else {
                        bytesAlignBuffer = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer.setF32(0, dr2);
                        ((@:privateAccess out10.b)).blit((@:privateAccess out10.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out10.pos += 4;
                    s2 = var11.s;
                    out11 = __ctx.out;
                    if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
                        (@:privateAccess out11.__expand(0));
                    }
                    if ((@:privateAccess out11.pos) & 3 == 0) {
                        (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), s2);
                    } else {
                        bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer2.setF32(0, s2);
                        ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out11.pos += 4;
                    x2 = var11.x;
                    out12 = __ctx.out;
                    if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                        (@:privateAccess out12.__expand(0));
                    }
                    if ((@:privateAccess out12.pos) & 3 == 0) {
                        (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), x2);
                    } else {
                        bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer3.setF32(0, x2);
                        ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out12.pos += 4;
                }
            }
        }
        var var176: Int = (this.hasSound ? 1 : 0);
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.pos) == (@:privateAccess out13.size)) {
            (@:privateAccess out13.__expand(0));
        }
        var b8: hl.Bytes = (@:privateAccess out13.b);
        var pos8: Int = (@:privateAccess out13.pos);
        @:privateAccess out13.pos = pos8 + 1;
        b8[pos8] = var176;
        var left2: Int = this.left;
        if (left2 >= 0 && left2 < 128) {
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                (@:privateAccess out14.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out14.b);
            var pos9: Int = (@:privateAccess out14.pos);
            @:privateAccess out14.pos = pos9 + 1;
            b9[pos9] = left2;
        } else {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b10: hl.Bytes = (@:privateAccess out15.b);
            var pos10: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos10 + 1;
            b10[pos10] = 128;
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
                (@:privateAccess out16.__expand(0));
            }
            (@:privateAccess out16.b).setI32((@:privateAccess out16.pos), left2);
            @:privateAccess out16.pos += 4;
        }
        var right2: Int = this.right;
        if (right2 >= 0 && right2 < 128) {
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                (@:privateAccess out17.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out17.b);
            var pos11: Int = (@:privateAccess out17.pos);
            @:privateAccess out17.pos = pos11 + 1;
            b11[pos11] = right2;
        } else {
            var out18: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out18.pos) == (@:privateAccess out18.size)) {
                (@:privateAccess out18.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out18.b);
            var pos12: Int = (@:privateAccess out18.pos);
            @:privateAccess out18.pos = pos12 + 1;
            b12[pos12] = 128;
            var out19: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
                (@:privateAccess out19.__expand(0));
            }
            (@:privateAccess out19.b).setI32((@:privateAccess out19.pos), right2);
            @:privateAccess out19.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("saws");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(3);
        var7[0] = cast { name: "dr", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[1] = cast { name: "s", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[2] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)) : Dynamic)));
        schema.fieldsNames.push("hasSound");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("left");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("right");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.GroundSaw.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.saws = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
        this.sawSprites = ([] : Array<HSprite>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: Array<{ var dr: Float; var s: Float; var x: Float; }>;
        var input3: haxe.io.Bytes;
        var inPos3: Int;
        var var13: Int;
        var var36: Int;
        var e0: { var dr: Float; var s: Float; var x: Float; };
        var float: Float;
        var float2: Float;
        var float3: Float;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var22: Int = input2.get(inPos2);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var22 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
            var var33: Int = var22 - 1;
            for (var11 in 0...var33) {
                input3 = __ctx.input;
                inPos3 = __ctx.inPos;
                var13 = inPos3;
                __ctx.inPos = inPos3 + 1;
                var36 = input3.get(inPos3);
                if (var36 == 128) {
                    var36 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var36 == 0) {
                    e0 = null;
                } else {
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    float3 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e0 = { dr: float, s: float2, x: float3 };
                }
                var8[var11] = e0;
            }
        }
        this.saws = var8;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.hasSound = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var70: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var72: Int = input5.get(inPos5);
        if (var72 == 128) {
            var72 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.left = var72;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var82: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var84: Int = input6.get(inPos6);
        if (var84 == 128) {
            var84 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.right = var84;
    }
}
