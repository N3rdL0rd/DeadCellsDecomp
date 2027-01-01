// This file has been completely decompiled.
package en.active;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;

class GroundSaw extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.GroundSaw {
        var e: en.active.GroundSaw = new en.active.GroundSaw(h, cx, cy, i);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public static var __eclids: Array<Int> = [44837, 30318, 38538];

    @:s public var saws: Array<{ var dr: Float; var s: Float; var x: Float; }> = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
    public var sawSprites: Array<HSprite> = ([] : Array<HSprite>);
    @:s public var hasSound: Bool;
    @:s public var left: Int;
    @:s public var right: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hasSound = false;
        this.powerDistMul = 1.5;
        super.setAffectS(26, 99999.0);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        super.initLife(cast(itemData.props.life, Int), null);
    }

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
            var n: Null<Int>;
            n = 0;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.5;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n == null) {
                n = 0;
            }
            var e: HSprite;
            e = new HSprite(Assets.gameElements, "saw", n);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(centerFactorX, Float);
            ePivot.centerFactorY = cast(centerFactorY, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this.sawSprites.push(e);
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
            var sS: Float;
            sS = s.s;
            e.scaleX = sS;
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
        var itemData: Rows.ItemRow2;
        var levelMap: LevelMap;
        var noColl: Bool;
        var levelMap2: LevelMap;
        var hasColl: Bool;
        var levelMap3: LevelMap;
        var noColl2: Bool;
        var levelMap4: LevelMap;
        var hasColl2: Bool;
        super.clearActiveCells();
        this.left = this.cx;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        var d: Int = Std.int(cast(itemData.props.distance, Float));
        while (true) {
            var diff: Float = this.left - this.cx;
            if ((diff < 0.0 ? -diff : diff) < (d : Float)) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var prevLeft: Int = this.left - 1;
                var cy2: Int = this.cy;
                noColl = !(levelMap.hasColl(prevLeft, cy2));
            } else {
                noColl = false;
            }
            if (noColl) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var prevLeft: Int = this.left - 1;
                var belowCy: Int = this.cy + 1;
                hasColl = levelMap2.hasColl(prevLeft, belowCy);
            } else {
                hasColl = false;
            }
            if (!hasColl) {
                break;
            }
            this.left--;
        }
        this.right = this.cx;
        while (true) {
            var diff: Float = this.right - this.cx;
            if ((diff < 0.0 ? -diff : diff) < (d : Float)) {
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                var nextRight: Int = this.right + 1;
                var cy3: Int = this.cy;
                noColl2 = !(levelMap3.hasColl(nextRight, cy3));
            } else {
                noColl2 = false;
            }
            if (noColl2) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                var nextRight: Int = this.right + 1;
                var belowCy: Int = this.cy + 1;
                hasColl2 = levelMap4.hasColl(nextRight, belowCy);
            } else {
                hasColl2 = false;
            }
            if (!hasColl2) {
                break;
            }
            this.right++;
        }
        var nextRight: Int = this.right + 1;
        for (x in this.left...nextRight) {
            super.addActiveCell(x - this.cx, -1);
        }
        var nextRight2: Int = this.right + 1;
        for (x in this.left...nextRight2) {
            super.addActiveCell(x - this.cx, 0);
        }
        var nextRight3: Int = this.right + 1;
        for (x in this.left...nextRight3) {
            super.addActiveCell(x - this.cx, 1);
        }
        this.saws = ([] : Array<{ var dr: Float; var s: Float; var x: Float; }>);
        var nextRight4: Int = this.right + 1;
        for (x in this.left...nextRight4) {
            this.saws.push({ x: (x + (0.1 + Math.random() * 0.15)) * 24.0, dr: 0.15 + Math.random() * 0.1, s: 0.7 + Math.random() * 0.30000000000000004 });
            this.saws.push({ x: (x + (0.75 + Math.random() * 0.15000000000000002)) * 24.0, dr: 0.12 + Math.random() * 0.06, s: 0.5 + Math.random() * 0.09999999999999998 });
        }
        super.init();
    }

    public override function postUpdate(): Void {
		super.postUpdate();
		var spr2: HSprite = this.spr;
		spr2.x = this.left * 24;
		var spr4: HSprite = this.spr;
		var nextDiffPx: Int = (this.right - this.left + 1) * 24;
		var spr3: HSprite = this.spr;
		var iPoint: h2d.col.IPoint;
		if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
			var frameData: FrameData = spr3.frameData;
			spr3.rawTile.setPosition(frameData.x, frameData.y);
			spr3.rawTile.setSize(frameData.wid, frameData.hei);
			var realX2: Float = frameData.realX;
			var realY2: Float = frameData.realY;
			var realWid: Float = frameData.realWid;
			var realHei: Float = frameData.realHei;
			iPoint = new h2d.col.IPoint();
			var pivot1: libs.heaps.slib.SpritePivot = spr3.pivot;
			if (!pivot1.isUndefined && !pivot1.usingFactor) {
				iPoint.x = -Std.int(spr3.pivot.coordX + realX2);
				iPoint.y = -Std.int(spr3.pivot.coordY + realY2);
			} else {
				var pivot2: libs.heaps.slib.SpritePivot = spr3.pivot;
				if (!pivot2.isUndefined && pivot2.usingFactor) {
					iPoint.x = -Std.int(realWid * spr3.pivot.centerFactorX + realX2);
					iPoint.y = -Std.int(realHei * spr3.pivot.centerFactorY + realY2);
				}
			}
		} else {
			var rawTileWidth: Float = spr3.rawTile.width;
			var rawTileHeight: Float = spr3.rawTile.height;
			iPoint = new h2d.col.IPoint();
			var pivot3: libs.heaps.slib.SpritePivot = spr3.pivot;
			if (!pivot3.isUndefined && !pivot3.usingFactor) {
				iPoint.x = -Std.int(spr3.pivot.coordX);
				iPoint.y = -Std.int(spr3.pivot.coordY);
			} else {
				var pivot4: libs.heaps.slib.SpritePivot = spr3.pivot;
				if (!pivot4.isUndefined && pivot4.usingFactor) {
					iPoint.x = -Std.int(rawTileWidth * spr3.pivot.centerFactorX);
					iPoint.y = -Std.int(rawTileHeight * spr3.pivot.centerFactorY);
				}
			}
		}
		spr3.rawTile.dx = iPoint.x;
		spr3.rawTile.dy = iPoint.y;
		spr4.scaleX = nextDiffPx / spr3.rawTile.width;
		var i: Int = 0;
		for (s in this.saws) {
			var sp: HSprite = this.sawSprites[i];
			if (this.affects[37].length > 0) {
				sp.x = s.x;
				sp.y = this.spr.y - 4.0;
			} else {
				var sX: Float = s.x;
				var y: Float = this.spr.y - 4.0 + 2.0 * Math.cos(i + pr.Game.ME.ftime * 0.2);
				sp.x = sX;
				sp.y = y;
				var rotation: Float = sp.rotation + s.dr * super.get_tmod();
				sp.rotation = rotation;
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
        var enumParam: String;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        super.fixedUpdate();
        if (!this.cd.has("tick")) {
            if (this.affects[37].length <= 0) {
                var cd3: tool.Cooldown = this.cd;
                var cd2: tool.Cooldown = this.cd;
                var itemData5: Rows.ItemRow2;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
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
                        item3._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData5 = (cast item3._itemData);
                }
                var propsDps2: Float = cast(itemData5.props.effectCD, Float) * cd2.baseFps;
                cd3.setF("tick", propsDps2, false);
                var tf: tool.TargetHelper = this._team.get_targetHelper().init(this);
                tf.filterByDeltaCells(this.activeCells);
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    if (item4._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (item4.kind) {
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
                        item4._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData = (cast item4._itemData);
                }
                var propsDps: Dynamic = itemData.props.dps;
                var rangeRng: libs.Rand = null;
                var rangeDeterministic: Bool = false;
                if (propsDps == null) {
                    propsDps2 = 0.0;
                } else {
                    switch (Type.typeof(propsDps)) {
                        case TInt, TFloat:
                        propsDps2 = cast(propsDps, Float);
                        case TBool:
                        propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                        var propsDps3: Array<Float> = propsDps;
                        if (propsDps3.length == 1) {
                            if (rangeDeterministic || Cdb.NO_RANDOM) {
                                propsDps2 = propsDps3[0];
                            } else {
                                var propsDp: Float = propsDps3[0];
                                var value: Float;
                                if (rangeRng == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value = 0.9 + rangeRng.rand() * 0.20000000000000007;
                                }
                                var value2: Float = propsDp * value;
                                propsDps2 = (Type.typeof(propsDps3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                            }
                        } else {
                            if (rangeDeterministic) {
                                propsDps2 = (propsDps3[0] + propsDps3[1]) * 0.5;
                            } else {
                                if (rangeRng == null) {
                                    var propsDp2: Float = propsDps3[0];
                                    var propsDp3: Float = propsDps3[1];
                                    propsDps2 = propsDp2 + Math.random() * (propsDp3 - propsDp2);
                                } else {
                                    var propsDp4: Float = propsDps3[0];
                                    propsDps2 = propsDp4 + rangeRng.rand() * (propsDps3[1] - propsDp4);
                                }
                            }
                        }
                        case TClass(String):
                        propsDps2 = cast(Std.parseInt("0x" + (enumParam = (propsDps == null ? null : Std.string(propsDps)).substr(1, 999))), Int);
                        default:
                        propsDps2 = 0.0;
                    }
                }
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem = this.item;
                    if (item5._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        switch (item5.kind) {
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
                        item5._itemData = dataItem3.byId.get(enumParam);
                    }
                    itemData2 = (cast item5._itemData);
                }
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, propsDps2 * cast(itemData2.props.effectCD, Float));
                atk.addTag(7);
                for (e in ({
                    var entitys: Array<Entity> = ([] : Array<Entity>);
                    for (current in tf.currents) {
                        if (!current.out) {
                            entitys.push(current.e);
                        }
                    }
                    entitys;
                } : Array<Entity>)) {
                    tool.atk.AttackUtils.hit(atk, e);
                    if (atk.isSuccess() && Std.is(e, en.Mob)) {
                        var parent: en.Hero = (cast this.parent : en.Hero);
                        var item6: tool.InventItem = this.item;
                        if (this.item == null) {
                            itemData3 = null;
                        } else {
                            var item7: tool.InventItem = this.item;
                            if (item7._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                switch (item7.kind) {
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
                                item7._itemData = dataItem4.byId.get(enumParam);
                            }
                            itemData3 = (cast item7._itemData);
                        }
                        var dotDmg: Float = parent.getDoTValue(item6, itemData3.props.dotDps, e, null);
                        if (this.item == null) {
                            itemData4 = null;
                        } else {
                            var item8: tool.InventItem = this.item;
                            if (item8._itemData == null) {
                                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                switch (item8.kind) {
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
                                item8._itemData = dataItem5.byId.get(enumParam);
                            }
                            itemData4 = (cast item8._itemData);
                        }
                        e.setAffectS(89, cast(itemData4.props.duration, Float), dotDmg, null);
                        (cast e : en.Mob).addThreat(this.parent, 100.0);
                    }
                    tool.atk.AttackUtils.createFromHeroAndHit(null, 1, 1, this);
                }
            }
        }
        if (!this.hasSound) {
            if (this.affects[37].length <= 0) {
                var audioRecv = this._level.lAudio;
                (audioRecv.playEventAt(hxd.Res.sfx.active.active_saw_loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.4, null, null)).holdWhile(function(): Bool {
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
}
