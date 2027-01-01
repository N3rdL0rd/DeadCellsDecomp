// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class TeslaCoil extends en.active.Turret {
    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.TeslaCoil {
        var e: en.active.TeslaCoil = new en.active.TeslaCoil(h, cx, cy, i);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public var rangeCase: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        super(h, cx, cy, i);
        this.hei = 33.599999999999994;
        this.radius = 28.799999999999997;
    }

    @:generated public static var __eclids: Array<Int> = [58319, 41031, 30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "turretCoil", 0.5, 0.5, Const.DP_ROOM_BACK, null, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var e: Event = la.playEventAt(hxd.Res.sfx.active.active_teslaCoil_loop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
        super.setGlowColor(47871, null, null, null);
    }

    public override function initStats(): Void {
        var itemData: Data.Item;
        super.initStats();
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (item.getItemData());
        }
        this.rangeCase = Std.int(cast(itemData.props.range, Float));
        super.clearActiveCells();
        for (tile in Bresenham.getDisc(this.cx, this.cy, this.rangeCase)) {
            super.addActiveCell(tile.x - this.cx, tile.y - this.cy);
        }
    }

    public override function getAttackTarget(): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var reset: tool.Team.TeamMobIterator;
        if (this._team == null) {
            reset = null;
        } else {
            var team: tool.Team = this._team;
            reset = team.opponentMobsIterator.reset(team);
        }
        while (reset.team.opposingTeams != null && reset.teamIdx < reset.team.opposingTeams.length && reset.team.opposingTeams[reset.teamIdx] != null && reset.memberIdx < reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
            var e: en.Mob = reset.next();
            var exists: Bool;
            exists = this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy));
            var flag: Bool;
            if (exists && e.life > 0 && !e.destroyed && e.canBeHitBy(this)) {
                flag = this.sightCheck(e);
            } else {
                flag = false;
            }
            if (flag) {
                return e;
            }
        }
        return null;
    }

    public function getVictims(): Array<Entity> {
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterUntargetables();
        t.filterByDeltaCells(this.activeCells);
        var src: Entity = null;
        var spot: Null<Int> = null;
        t.filterBySight(src, spot);
        t.filterByClass(en.Mob);
        var result: Array<Entity> = ([] : Array<Entity>);
        for (current in t.currents) {
            if (!current.out) {
                result.push(current.e);
            }
        }
        return result;
    }

    public override function shoot(e: Entity): Void {
        super.shoot(e);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("firing", 0.6 * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        var enumParam: String;
        var aoeDurationS: Float;
        var itemData: Data.Item;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var propsDuration: Null<Float>;
        var itemData2: Data.Item;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var eCd: tool.Cooldown;
        var frames: Float;
        var fastCheck: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
        var fx2: Fx;
        var headX: Float;
        var headY: Float;
        var eCellX: Float;
        var eCenterY: Float;
        var itemData3: Data.Item;
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var propsColor: Null<Int>;
        var itemData4: Data.Item;
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var itemData5: Data.Item;
        var item8: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var propsDps: Dynamic;
        var rand: libs.Rand = null;
        var flag2: Bool = false;
        var propsDps2: Float;
        var typeof: Type.ValueType;
        var propsDps3: String;
        var propsDps4: Array<Float>;
        var propsDp: Float;
        var value5: Float;
        var seed: Float;
        var value6: Float;
        var value7: Float;
        var propsDp2: Float;
        var propsDp3: Float;
        var seed2: Float;
        var itemData6: Data.Item;
        var item9: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var atk: tool.atk.AttackData;
        var itemData7: Data.Item;
        var item10: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        super.fixedUpdate();
        if (this.cd.has("firing")) {
            if (this.affects[37].length <= 0) {
                var nextRangeCase: Int = Std.int(this.rangeCase + 1);
                for (d in 2...nextRangeCase) {
                    var level2: pr.Level = this._level;
                    var diff: Int = this.cx - d;
                    var cy2: Int = this.cy;
                    var rand: Float = 0.8 + Math.random() * 0.30000000000000004;
                    var itemData8: Data.Item;
                    if (this.item == null) {
                        itemData8 = null;
                    } else {
                        var item3: tool.InventItem = this.item;
                        itemData8 = (item3.getItemData());
                    }
                    aoeDurationS = rand * cast(itemData8.props.aoeDuration, Float);
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item4.kind;
                            switch (kind3) {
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
                        itemData = (item4._itemData);
                    }
                    propsDuration = itemData.props.duration;
                    if (this.item == null) {
                        itemData2 = null;
                    } else {
                        item5 = this.item;
                        if (item5._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = item5.kind;
                            switch (kind4) {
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
                        itemData2 = (item5._itemData);
                    }
                    level2.addAreaAffectS(diff, cy2, aoeDurationS, 93, cast(propsDuration, Float), Const.scaleHeroValueToTier(itemData2.props.dps, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
                for (e in this.getVictims()) {
                    eCd = e.cd;
                    frames = 0.2 * e.cd.baseFps;
                    fastCheck = eCd.fastCheck;
                    var flag: Bool;
                    if (eCd.has("teslaCoilHit")) {
                        flag = true;
                    } else {
                        eCd.setF("teslaCoilHit", frames, false);
                        flag = false;
                    }
                    if (!flag) {
                        fx2 = this._level.fx;
                        headX = super.get_headX();
                        headY = super.get_headY();
                        eCellX = e.cx + e.xr;
                        eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        if (this.item == null) {
                            itemData3 = null;
                        } else {
                            item6 = this.item;
                            if (item6._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = item6.kind;
                                switch (kind5) {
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
                                item6._itemData = dataItem4.byId.get(enumParam);
                            }
                            itemData3 = (item6._itemData);
                        }
                        propsColor = itemData3.props.color2;
                        if (this.item == null) {
                            itemData4 = null;
                        } else {
                            item7 = this.item;
                            if (item7._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item7.kind;
                                switch (kind6) {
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
                                item7._itemData = dataItem5.byId.get(enumParam);
                            }
                            itemData4 = (item7._itemData);
                        }
                        fx2.lightningBolt(headX, headY, eCellX * 24.0, eCenterY, 0.2, cast(propsColor, Int), cast(itemData4.props.color, Int), null, null, null);
                        this._level.lAudio.playEventAt(hxd.Res.sfx.active.active_teslaCoil_release, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                        if (this.item == null) {
                            itemData5 = null;
                        } else {
                            item8 = this.item;
                            if (item8._itemData == null) {
                                dataItem6 = Data.item;
                                kind7 = item8.kind;
                                switch (kind7) {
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
                                item8._itemData = dataItem6.byId.get(enumParam);
                            }
                            itemData5 = (item8._itemData);
                        }
                        propsDps = itemData5.props.dps;
                        if (propsDps == null) {
                            propsDps2 = 0.0;
                        } else {
                            typeof = Type.typeof(propsDps);
                            switch (typeof) {
                                case TInt, TFloat:
                                    propsDps2 = cast(propsDps, Float);
                                case TBool:
                                    propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                                case TClass(var64):
                                    if (var64 != hl.types.ArrayBase) {
                                        if (var64 != String) {
                                            propsDps2 = 0.0;
                                        } else {
                                            if (propsDps == null) {
                                                propsDps3 = null;
                                            } else {
                                                propsDps3 = Std.string(propsDps);
                                            }
                                            enumParam = propsDps3.substr(1, 999);
                                            propsDps2 = cast(Std.parseInt("0x" + enumParam), Int);
                                        }
                                    } else {
                                        propsDps4 = propsDps;
                                        if (propsDps4.length == 1) {
                                            if (flag2 || Cdb.NO_RANDOM) {
                                                propsDps2 = propsDps4[0];
                                            } else {
                                                propsDp = propsDps4[0];
                                                if (rand == null) {
                                                    value5 = 0.9 + Math.random() * 0.20000000000000007;
                                                } else {
                                                    seed = (rand.seed * 16807.0) % 2147483647.0;
                                                    rand.seed = seed;
                                                    value5 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                                }
                                                value6 = propsDp * value5;
                                                if (Type.typeof(propsDps4[0]) == Type.ValueType.TInt) {
                                                    value7 = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0)));
                                                } else {
                                                    value7 = value6;
                                                }
                                                propsDps2 = value7;
                                            }
                                        } else {
                                            if (flag2) {
                                                propsDps2 = (propsDps4[0] + propsDps4[1]) * 0.5;
                                            } else {
                                                if (rand == null) {
                                                    propsDp2 = propsDps4[0];
                                                    var propsDp4: Float = propsDps4[1];
                                                    propsDps2 = propsDp2 + Math.random() * (propsDp4 - propsDp2);
                                                } else {
                                                    propsDp3 = propsDps4[0];
                                                    seed2 = (rand.seed * 16807.0) % 2147483647.0;
                                                    rand.seed = seed2;
                                                    propsDps2 = propsDp3 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsDps4[1] - propsDp3);
                                                }
                                            }
                                        }
                                    }
                                default:
                                    propsDps2 = 0.0;
                            }
                        }
                        if (this.item == null) {
                            itemData6 = null;
                        } else {
                            item9 = this.item;
                            if (item9._itemData == null) {
                                dataItem7 = Data.item;
                                kind8 = item9.kind;
                                switch (kind8) {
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
                                item9._itemData = dataItem7.byId.get(enumParam);
                            }
                            itemData6 = (item9._itemData);
                        }
                        atk = tool.atk.AttackUtils.createFromHeroActive(this, propsDps2 * cast(itemData6.props.effectCD, Float));
                        atk.dmgType = DamageType.Electricity;
                        tool.atk.AttackUtils.hit(atk, e);
                        if (atk.isSuccess()) {
                            if (this.item == null) {
                                itemData7 = null;
                            } else {
                                item10 = this.item;
                                if (item10._itemData == null) {
                                    dataItem8 = Data.item;
                                    kind9 = item10.kind;
                                    switch (kind9) {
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
                                    item10._itemData = dataItem8.byId.get(enumParam);
                                }
                                itemData7 = (item10._itemData);
                            }
                            e.setAffectS(91, cast Const.value0("ShockAffectDuration"), itemData7.props.dps2, null);
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var currentGroup: LibGroup;
        var currentGroup2: LibGroup;
        var frame: FrameData;
        var itemData: Data.Item;
        var itemData2: Data.Item;
        var itemData3: Data.Item;
        var itemData4: Data.Item;
        var itemData5: Data.Item;
        var currentGroup3: LibGroup;
        var lib5: SpriteLib;
        var groupName4: String;
        var currentGroup4: LibGroup;
        var frame2: FrameData;
        super.postUpdate();
        if (this.cd.has("firing")) {
            if (this.spr.groupName == "turretCoil") {
                var spr2: HSprite = this.spr;
                var rtVisualLibrary60:SpriteLib = null;
                var rtVisualFrame60:Int = 0;
                if (rtVisualLibrary60 != null) {
                    if (rtVisualLibrary60.pages == null || rtVisualLibrary60.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr2.allocated && spr2.lib != null) {
                        spr2.lib.removeChild(spr2);
                    }
                    spr2.lib = rtVisualLibrary60;
                    if (spr2.allocated) {
                        spr2.lib.addChild(spr2);
                    }
                    if (spr2.pivot.isUndefined) {
                        var pivot2: SpritePivot = spr2.pivot;
                        pivot2.centerFactorX = spr2.lib.defaultCenterX;
                        pivot2.centerFactorY = spr2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if ("turretCoilOn" != spr2.groupName) {
                    spr2.groupName = "turretCoilOn";
                }
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                    var lib3: SpriteLib = spr2.lib;
                    var groupName2: String = spr2.groupName;
                    if (groupName2 == null) {
                        currentGroup = lib3.currentGroup;
                    } else {
                        currentGroup = lib3.groups.get(groupName2);
                    }
                    spr2.group = currentGroup;
                    var lib2: SpriteLib = spr2.lib;
                    var groupName5: String = spr2.groupName;
                    if (groupName5 == null) {
                        currentGroup2 = lib2.currentGroup;
                    } else {
                        currentGroup2 = lib2.groups.get(groupName5);
                    }
                    if (currentGroup2 == null) {
                        frame = null;
                    } else {
                        frame = currentGroup2.frames[rtVisualFrame60];
                    }
                    spr2.frameData = frame;
                    if (spr2.frameData == null) {
                        throw 'Unknown frame: ${spr2.groupName}(${rtVisualFrame60})';
                    }
                    if (spr2.rawTile == null) {
                        spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                    } else {
                        spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                    }
                    if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                        spr2.onPageChange();
                    }
                    spr2.lastPage = spr2.frameData.page;
                    spr2.setFrame(rtVisualFrame60);
                } else {
                    spr2.setEmptyTexture();
                }
                var level2: pr.Level = this._level;
                var xPx: Float = (this.cx + this.xr) * 24.0;
                var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item3: tool.InventItem = this.item;
                    itemData = (item3.getItemData());
                }
                var propsColor: Null<Int> = itemData.props.color;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item4: tool.InventItem = this.item;
                    itemData2 = (item4.getItemData());
                }
                FlashLight.create(level2, xPx, centerY, cast(propsColor, Int), 120.0, cast 2, itemData2.props.effectCD, null);
            }
            var spr3: HSprite = this.spr;
            var x: Float = spr3.x + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.x = x;
            if (!this.cd.hasSetF("teslaCoilRandomBoltFX", ({ var rate: tool.Cooldown = this.cd; Math.random() * 0.2 * rate.baseFps; }), false)) {
                var rangeCasePx: Int = this.rangeCase * 24;
                var randomX: Float = (24.0 + Math.random() * (rangeCasePx - 24.0)) * (Std.random(2) * 2 - 1);
                var rangeCasePx2: Int = this.rangeCase * 24;
                var randomY: Float = 24.0 + Math.random() * (rangeCasePx2 - 24.0);
                if (super.sightCheckCase(Std.int(((this.cx + this.xr) * 24.0 + randomX) / 24.0), Std.int(((this.cy + this.yr) * 24.0 - randomY) / 24.0), false, null)) {
                    var fx2: Fx = this._level.fx;
                    var headX: Float = super.get_headX();
                    var headY: Float = super.get_headY();
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var yPx: Float = (this.cy + this.yr) * 24.0;
                    if (this.item == null) {
                        itemData3 = null;
                    } else {
                        var item5: tool.InventItem = this.item;
                        itemData3 = (item5.getItemData());
                    }
                    var propsColor2: Null<Int> = itemData3.props.color2;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item6: tool.InventItem = this.item;
                        itemData4 = (item6.getItemData());
                    }
                    fx2.lightningBolt(headX, headY, xPx + randomX, yPx - randomY, 0.2, cast(propsColor2, Int), cast(itemData4.props.color, Int), null, false, false);
                }
            }
            if (!this.cd.hasSetS("teslaCoilCircleBoltFX", 0.4, false)) {
                var fx3: Fx = this._level.fx;
                var rangeCasePx: Int = this.rangeCase * 24;
                if (this.item == null) {
                    itemData5 = null;
                } else {
                    var item7: tool.InventItem = this.item;
                    itemData5 = (item7.getItemData());
                }
                fx3.teslaCoilElectricArea(this, rangeCasePx, cast(itemData5.props.color, Int));
            }
        } else {
            if (this.spr.groupName == "turretCoilOn") {
                var spr4: HSprite = this.spr;
                var rtVisualLibrary349:SpriteLib = null;
                var rtVisualFrame349:Int = 0;
                if (rtVisualLibrary349 != null) {
                    if (rtVisualLibrary349.pages == null || rtVisualLibrary349.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (spr4.allocated && spr4.lib != null) {
                        spr4.lib.removeChild(spr4);
                    }
                    spr4.lib = rtVisualLibrary349;
                    if (spr4.allocated) {
                        spr4.lib.addChild(spr4);
                    }
                    if (spr4.pivot.isUndefined) {
                        var pivot3: SpritePivot = spr4.pivot;
                        pivot3.centerFactorX = spr4.lib.defaultCenterX;
                        pivot3.centerFactorY = spr4.lib.defaultCenterY;
                        pivot3.usingFactor = true;
                        pivot3.isUndefined = false;
                    }
                }
                if ("turretCoil" != spr4.groupName) {
                    spr4.groupName = "turretCoil";
                }
                if (!spr4.destroyed && spr4.lib != null && spr4.groupName != null) {
                    var lib4: SpriteLib = spr4.lib;
                    var groupName3: String = spr4.groupName;
                    if (groupName3 == null) {
                        currentGroup3 = lib4.currentGroup;
                    } else {
                        currentGroup3 = lib4.groups.get(groupName3);
                    }
                    spr4.group = currentGroup3;
                    lib5 = spr4.lib;
                    groupName4 = spr4.groupName;
                    if (groupName4 == null) {
                        currentGroup4 = lib5.currentGroup;
                    } else {
                        currentGroup4 = lib5.groups.get(groupName4);
                    }
                    if (currentGroup4 == null) {
                        frame2 = null;
                    } else {
                        frame2 = currentGroup4.frames[rtVisualFrame349];
                    }
                    spr4.frameData = frame2;
                    if (spr4.frameData == null) {
                        throw 'Unknown frame: ${spr4.groupName}(${rtVisualFrame349})';
                    }
                    if (spr4.rawTile == null) {
                        spr4.rawTile = spr4.lib.pages[spr4.frameData.page].clone();
                    } else {
                        spr4.rawTile.setTexture(spr4.lib.pages[spr4.frameData.page].innerTex);
                    }
                    if (spr4.lastPage != spr4.frameData.page && spr4.onPageChange != null) {
                        spr4.onPageChange();
                    }
                    spr4.lastPage = spr4.frameData.page;
                    spr4.setFrame(rtVisualFrame349);
                } else {
                    spr4.setEmptyTexture();
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.TeslaCoil.__eclids;
    }
}
