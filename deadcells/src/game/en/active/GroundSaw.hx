// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class GroundSaw extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.GroundSaw {
        var e: en.active.GroundSaw = new en.active.GroundSaw(h, cx, cy, i);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [44837, 30318, 38538];

    public var saws: Array<{ var dr: Float; var s: Float; var x: Float; }>;
    public var sawSprites: Array<HSprite>;
    public var hasSound: Bool;
    public var left: Int;
    public var right: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var var20: String;
        this.sawSprites = ([] : Array<HSprite>);
        this.saws = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
        super(h, cx, cy, i);
        this.hasSound = false;
        this.powerDistMul = 1.5;
        super.setAffectS(26, 99999.0);
        var var15: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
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
            var15 = (cast item3._itemData);
        }
        super.initLife(cast(var15.props.life, Int), null);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.GroundSaw);

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "sawBase", cast 0, null, null, null, null, null);
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.0;
        sprPivot.centerFactorY = 0.1;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.sawSprites = ([] : Array<HSprite>);
        for (s in this.saws) {
            var var39: Null<Int>;
            var39 = 0;
            var var41: Null<Float>;
            var41 = 0.5;
            var var43: Null<Float>;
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
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "saw", var39);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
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
            var sS: Float;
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
        var var4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String;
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
            var4 = (cast item3._itemData);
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
                var69 = !(var21.hasColl(var56, cy2));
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
                var29 = var71.hasColl(var75, var78);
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
                var130 = !(var107.hasColl(var111, cy3));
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
                var156 = var132.hasColl(var136, var139);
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
            this.saws.push({ x: (x + (0.1 + Math.random() * 0.15)) * 24.0, dr: 0.15 + Math.random() * 0.1, s: 0.7 + Math.random() * 0.30000000000000004 });
            this.saws.push({ x: (x + (0.75 + Math.random() * 0.15000000000000002)) * 24.0, dr: 0.12 + Math.random() * 0.06, s: 0.5 + Math.random() * 0.09999999999999998 });
        }
        super.init();
    }

    public override function postUpdate(): Void {
		super.postUpdate();
		var spr2: HSprite = this.spr;
		spr2.posChanged = true;
		spr2.x = this.left * 24;
		var spr4: HSprite = this.spr;
		var var42: Int = (this.right - this.left + 1) * 24;
		var spr3: HSprite = this.spr;
		var var17: h2d.col.IPoint;
		if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
			var frameData2: FrameData = spr3.frameData;
			spr3.rawTile.setPosition(frameData2.x, frameData2.y);
			spr3.rawTile.setSize(frameData2.wid, frameData2.hei);
			var realX2: Float = frameData2.realX;
			var realY2: Float = frameData2.realY;
			var realWid2: Float = frameData2.realWid;
			var realHei2: Float = frameData2.realHei;
			var17 = new h2d.col.IPoint();
			var pivot1: libs.heaps.slib.SpritePivot = spr3.pivot;
			if (!pivot1.isUndefined && !pivot1.usingFactor) {
				var17.x = -Std.int(spr3.pivot.coordX + realX2);
				var17.y = -Std.int(spr3.pivot.coordY + realY2);
			} else {
				var pivot2: libs.heaps.slib.SpritePivot = spr3.pivot;
				if (!pivot2.isUndefined && pivot2.usingFactor) {
					var17.x = -Std.int(realWid2 * spr3.pivot.centerFactorX + realX2);
					var17.y = -Std.int(realHei2 * spr3.pivot.centerFactorY + realY2);
				}
			}
		} else {
			var rawTileWidth: Float = spr3.rawTile.width;
			var rawTileHeight: Float = spr3.rawTile.height;
			var17 = new h2d.col.IPoint();
			var pivot3: libs.heaps.slib.SpritePivot = spr3.pivot;
			if (!pivot3.isUndefined && !pivot3.usingFactor) {
				var17.x = -Std.int(spr3.pivot.coordX);
				var17.y = -Std.int(spr3.pivot.coordY);
			} else {
				var pivot4: libs.heaps.slib.SpritePivot = spr3.pivot;
				if (!pivot4.isUndefined && pivot4.usingFactor) {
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
			var sp: HSprite = this.sawSprites[i];
			if (this.affects[37].length > 0) {
				sp.posChanged = true;
				sp.x = s.x;
				sp.posChanged = true;
				sp.y = this.spr.y - 4.0;
			} else {
				var sX: Float = s.x;
				var var150: Float = this.spr.y - 4.0 + 2.0 * Math.cos(i + pr.Game.ME.ftime * 0.2);
				sp.posChanged = true;
				sp.x = sX;
				sp.posChanged = true;
				sp.y = var150;
				var var157: Float = sp.rotation + s.dr * super.get_tmod();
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
        var var19: String;
        var var119: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var48: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var60: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var62: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(1463812096)) {
            if (this.affects[37].length <= 0) {
                var cd3: tool.Cooldown = this.cd;
                var cd2: tool.Cooldown = this.cd;
                var var13: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                if (this.item == null) {
                    var13 = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (item3.kind) {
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
                    var13 = (cast item3._itemData);
                }
                var var21: Float = cast(var13.props.effectCD, Float) * cd2.baseFps;
                cd3._setF(1463812096, var21, false);
                var tf: tool.TargetHelper = this._team.get_targetHelper().init(this);
                tf.filterByDeltaCells(this.activeCells);
                if (this.item == null) {
                    var119 = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (item4.kind) {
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
                    var119 = (cast item4._itemData);
                }
                var propsDps: Dynamic = var119.props.dps;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (propsDps == null) {
                    var21 = 0.0;
                } else {
                    switch (Type.typeof(propsDps)) {
                        case TInt, TFloat:
                        var21 = cast(propsDps, Float);
                        case TBool:
                        var21 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                        var var39: Array<Float> = propsDps;
                        if (var39.length == 1) {
                            if (rangeDeterministic || Cdb.NO_RANDOM) {
                                var21 = var39[0];
                            } else {
                                var var93: Float = var39[0];
                                var var165: Float;
                                if (rangeRng == null) {
                                    var165 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var165 = 0.9 + rangeRng.rand() * 0.20000000000000007;
                                }
                                var var42: Float = var93 * var165;
                                var21 = (Type.typeof(var39[0]) == Type.ValueType.TInt ? Std.int((var42 > 0.0 ? var42 + 0.5 : (var42 < 0.0 ? var42 - 0.5 : 0.0))) : var42);
                            }
                        } else {
                            if (rangeDeterministic) {
                                var21 = (var39[0] + var39[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var var209: Float = var39[0];
                                    var var210: Float = var39[1];
                                    var21 = var209 + Math.random() * (var210 - var209);
                                } else {
                                    var var224: Float = var39[0];
                                    var21 = var224 + rangeRng.rand() * (var39[1] - var224);
                                }
                            }
                        }
                        case TClass(String):
                        var21 = cast(Std.parseInt("0x" + (var19 = (propsDps == null ? null : Std.string(propsDps)).substr(1, 999))), Int);
                        default:
                        var21 = 0.0;
                    }
                }
                if (this.item == null) {
                    var48 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (item5.kind) {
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
                    var48 = (cast item5._itemData);
                }
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var21 * cast(var48.props.effectCD, Float));
                atk.addTag(7);
                for (e1 in ({
                    var var287: Array<Entity> = ([] : Array<Entity>);
                    for (var55 in tf.currents) {
                        if (!var55.out) {
                            var287.push(var55.e);
                        }
                    }
                    var287;
                } : Array<Entity>)) {
                    tool.atk.AttackUtils.hit(atk, e1);
                    if (atk.isSuccess() && Std.is(e1, en.Mob)) {
                        var parent2: en.Hero = (cast this.parent : en.Hero);
                        var item6: tool.InventItem = this.item;
                        if (this.item == null) {
                            var60 = null;
                        } else {
                            var item7: tool.InventItem = this.item;
                            if (item7._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                switch (item7.kind) {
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
                            var60 = (cast item7._itemData);
                        }
                        var dotDmg: Float = parent2.getDoTValue(item6, var60.props.dotDps, e1, null);
                        if (this.item == null) {
                            var62 = null;
                        } else {
                            var item8: tool.InventItem = this.item;
                            if (item8._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                switch (item8.kind) {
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
                            var62 = (cast item8._itemData);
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
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                (audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_saw_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.4, null, null)).holdWhile(function(): Bool {
                    if (this.life > 0 && !this.destroyed) {
                        return this.affects[37].length <= 0;
                    }
                    return false;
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
        super.serialize(__ctx);
        var saws2: Array<{ var dr: Float; var s: Float; var x: Float; }> = cast this.saws;
        if (saws2 == null) {
            __ctx.out.addByte(0);
        } else {
            var count: Int = saws2.length + 1;
            if (count >= 0 && count < 128) {
                __ctx.out.addByte(count);
            } else {
                __ctx.out.addByte(128);
                __ctx.out.addInt32(count);
            }
            for (saw in saws2) {
                if (saw == null) {
                    __ctx.out.addByte(0);
                } else {
                    var fbits: Int = 0;
                    var marker: Int = fbits + 1;
                    if (marker >= 0 && marker < 128) {
                        __ctx.out.addByte(marker);
                    } else {
                        __ctx.out.addByte(128);
                        __ctx.out.addInt32(marker);
                    }
                    __ctx.out.addFloat(saw.dr);
                    __ctx.out.addFloat(saw.s);
                    __ctx.out.addFloat(saw.x);
                }
            }
        }
        var sound: Int = (this.hasSound ? 1 : 0);
        __ctx.out.addByte(sound);
        var left2: Int = this.left;
        if (left2 >= 0 && left2 < 128) {
            __ctx.out.addByte(left2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(left2);
        }
        var right2: Int = this.right;
        if (right2 >= 0 && right2 < 128) {
            __ctx.out.addByte(right2);
        } else {
            __ctx.out.addByte(128);
            __ctx.out.addInt32(right2);
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("saws");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj([{ name: "dr", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "s", opt: false, type: hxbit.PropTypeDesc.PFloat }, { name: "x", opt: false, type: hxbit.PropTypeDesc.PFloat }]) : Dynamic)));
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
        super.unserialize(__ctx);
        var var22: Int = __ctx.input.get(__ctx.inPos++);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var8: Array<{ var dr: Float; var s: Float; var x: Float; }>;
        if (var22 == 0) {
            var8 = null;
        } else {
            var8 = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
            var var33: Int = var22 - 1;
            for (var11 in 0...var33) {
                var var36: Int;
                var36 = __ctx.input.get(__ctx.inPos++);
                if (var36 == 128) {
                    var36 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e0: { var dr: Float; var s: Float; var x: Float; };
                if (var36 == 0) {
                    e0 = null;
                } else {
                    var float: Float;
                    float = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    var float2: Float;
                    float2 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    var float3: Float;
                    float3 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e0 = { dr: float, s: float2, x: float3 };
                }
                var8[var11] = e0;
            }
        }
        this.saws = var8;
        this.hasSound = __ctx.input.get(__ctx.inPos++) != 0;
        var var72: Int = __ctx.input.get(__ctx.inPos++);
        if (var72 == 128) {
            var72 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.left = var72;
        var var84: Int = __ctx.input.get(__ctx.inPos++);
        if (var84 == 128) {
            var84 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.right = var84;
    }
}
