// This file has been completely decompiled.
package en.active;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class CeilTurret extends en.active.Turret {
    @:generated public static var __eclids: Array<Int> = [56728, 41031, 30318, 38538];

    @:s public var rangeCase: Int;
    @:s public var snapTimer: Float;
    @:s public var snapped: Bool;
    @:s public var floating: Bool;
    @:s public var target: tool.CPoint;
    @:s public var launchCy: Int;
    public var links: Array<HSprite>;
    public var balloons: Array<HSprite>;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var self = this;
        super(h, cx, cy, i);
        this.hei = 14.399999999999999;
        this.radius = 12.0;
        this.hasGravity = false;
        @:bypassAccessor this.floating = false;
        this.frict = 0.9;
        this.snapTimer = 0.0;
        this.snapped = false;
        this.rangeCase = Std.int(Std.int(cast 11) * 1.5);
        this.powerDistMul = 1.5;
        super.set_targetable(false);
        this.launchCy = cy;
        var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(cx, cy, Std.int(Std.int(cast 11) * 0.7)) : Array<h2d.col.IPoint>));
        for (i2 in 0...dh.elementsCount) {
            var flag: Bool;
            if (!dh.all[i2].out) {
                var item2: h2d.col.IPoint;
                item2 = dh.all[i2].item;
                var levelMap: LevelMap = (self._level == null ? null : self._level.map);
                var x2: Int;
                x2 = item2.x;
                var n: Int;
                n = item2.y - 1;
                var flag2: Bool;
                if (levelMap.hasColl(x2, n)) {
                    var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                    var x3: Int;
                    x3 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    flag2 = !(levelMap2.hasColl(x3, y2));
                } else {
                    flag2 = false;
                }
                var flag3: Bool;
                if (flag2) {
                    var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
                    var x4: Int;
                    x4 = item2.x;
                    var n2: Int;
                    n2 = item2.y - 1;
                    flag3 = x4 >= 0 && x4 < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei;
                } else {
                    flag3 = false;
                }
                flag = !flag3;
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i2].out = true;
            }
        }
        for (i3 in 0...dh.elementsCount) {
            var flag4: Bool;
            if (!dh.all[i3].out) {
                var item3: h2d.col.IPoint;
                item3 = dh.all[i3].item;
                flag4 = !self.sightCheckCase(item3.x, item3.y, (null : Null<Int>)) || cy < item3.y;
            } else {
                flag4 = false;
            }
            if (flag4) {
                dh.all[i3].out = true;
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56728) : Array<en.active.CeilTurret>)) {
            if (e != this && e.target != null) {
                for (i4 in 0...dh.elementsCount) {
                    var flag5: Bool;
                    if (!dh.all[i4].out) {
                        var item4: h2d.col.IPoint;
                        item4 = dh.all[i4].item;
                        flag5 = item4.x == e.target.cx && item4.y == e.target.cy;
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        dh.all[i4].out = true;
                    }
                }
            }
        }
        for (i5 in 0...dh.elementsCount) {
            var flag6: Bool;
            if (!dh.all[i5].out) {
                var value: Float;
                value = cx - (dh.all[i5].item : h2d.col.IPoint).x;
                flag6 = (value < 0.0 ? -value : value) > 4.0;
            } else {
                flag6 = false;
            }
            if (flag6) {
                dh.all[i5].out = true;
            }
        }
        for (i6 in 0...dh.elementsCount) {
            if (!dh.all[i6].out) {
                var levelMap4: LevelMap = (self._level == null ? null : self._level.map);
                var hasColl: Bool;
                if (!(levelMap4.hasColl(cx - 1, cy))) {
                    var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                    hasColl = levelMap5.hasColl(cx + 1, cy);
                } else {
                    hasColl = true;
                }
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = dh.all[i6];
                all.score += (hasColl ? -4.0 : 0.0);
            }
        }
        for (i7 in 0...dh.elementsCount) {
            if (!dh.all[i7].out) {
                var item5: h2d.col.IPoint;
                item5 = dh.all[i7].item;
                var value2: Float;
                value2 = self.cx + self.xr;
                var value3: Float;
                value3 = self.cy + self.yr - 0.020833333333333332 * self.hei;
                var value4: Float;
                value4 = item5.x + 0.5;
                var value5: Float;
                value5 = item5.y + 0.5;
                var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                all2 = dh.all[i7];
                all2.score += -Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
            }
        }
        for (i8 in 0...dh.elementsCount) {
            if (!dh.all[i8].out) {
                var n3: Int;
                n3 = cx - (dh.all[i8].item : h2d.col.IPoint).x;
                var all3: tool.DecisionHelper.DecisionElement<Dynamic>;
                all3 = dh.all[i8];
                all3.score += -(n3 < 0 ? -n3 : n3) * 2.5;
            }
        }
        var pt: h2d.col.IPoint = dh.getBest();
        if (pt != null) {
            this.target = new tool.CPoint(pt.x, pt.y);
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt(loader.loadCache("sfx/active/active_ceillingturret_deploy.wav", hxd.res.Sound), cx * 24, cy * 24, 0.6, null, null);
    }

    @:generated public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.CeilTurret {
        var e: en.active.CeilTurret = new en.active.CeilTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "ceilTurretCore", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        this.links = ([] : Array<HSprite>);
        this.balloons = ([] : Array<HSprite>);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var rtChooser:Int->Int = null;
        var rtParent:Null<h2d.Object> = null;
        var rtFirst = 0;
        if (rtFirst < 0 || !assetsGameElements.groups.exists("ceilTurretBalloon") || (assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length <= rtFirst) {
            throw "Unknown group " + "ceilTurretBalloon";
        }
        var rtChooser2: ((Int) -> Int) = (rtChooser == null ? Std.random : rtChooser);
        var n: Null<Int> = rtChooser2((assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
        var rtSmooth:Null<Bool> = null;
        if (n == null) {
            n = 0;
        }
        var e: HSprite = new HSprite(assetsGameElements, "ceilTurretBalloon", n);
        if (rtParent != null) {
            rtParent.addChild(e);
        }
        var ePivot: SpritePivot = e.pivot;
        ePivot.centerFactorX = 0.0;
        ePivot.centerFactorY = 0.0;
        ePivot.usingFactor = true;
        ePivot.isUndefined = false;
        if (rtSmooth != null) {
            e.smooth = rtSmooth;
        }
        this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
        this.balloons.push(e);
        var ePivot2: SpritePivot = e.pivot;
        ePivot2.centerFactorX = 0.5;
        ePivot2.centerFactorY = 1.0;
        ePivot2.usingFactor = true;
        ePivot2.isUndefined = false;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (l in this.links) {
            l.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var e: HSprite = null;
        for (e_it in this.links) {
            e = e_it;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.links = null;
        for (e in this.balloons) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.balloons = null;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 10.0;
    }

    public override function initStats(): Void {
        var itemData: Rows.ItemRow2;
        var item: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.initStats();
        if (this.floating) {
            this.shootCdS *= cast(({
            if (this.item == null) {
                itemData = null;
            } else {
                item = this.item;
                if (item._itemData == null) {
                    dataItem = Data.item;
                    kind = item.kind;
                    switch (kind) {
                        case Weapon(enumParam38):
                            enumParam = enumParam38;
                        case Active(enumParam39):
                            enumParam = enumParam39;
                        case Talisman(enumParam40):
                            enumParam = enumParam40;
                        case BagItem(enumParam41):
                            enumParam = enumParam41;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam42):
                            enumParam = enumParam42;
                        case PreciousLoot(enumParam43):
                            enumParam = enumParam43;
                        case Meta(enumParam44):
                            enumParam = enumParam44;
                        case Perk(enumParam45):
                            enumParam = enumParam45;
                        case Skin(enumParam46):
                            enumParam = enumParam46;
                        case Head(enumParam47):
                            enumParam = enumParam47;
                        case Aspect(enumParam48):
                            enumParam = enumParam48;
                        case BossRushStatueUnlock(enumParam49):
                            enumParam = enumParam49;
                    }
                    item._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item._itemData);
            }
                itemData;
            }).props.debuff, Float);
        }
        super.clearActiveCells();
        Bresenham.iterateDisc(0, 0, this.rangeCase, function(x: Int, y: Int) {
        if (this.sightCheckCase(this.cx + x, this.cy + y, false, null)) {
            this.addActiveCell(x, y);
        }
    });
    }

    public override function canBeGrabbedByHomunculus(): Bool {
        return false;
    }

    public override function getAttackTarget(): Entity {
        if (!(this.snapped || this.floating) || this.affects[37].length > 0) {
            return null;
        }
        var t = this._team.get_targetHelper().init(this);
        t.filterByDeltaCells(this.activeCells);
        t.filterBySight(null, (null : Null<Int>));
        t.filterInCollisions();
        t.filterUntargetables();
        t.filterByClass(en.Mob);
        t.importantMob(3.0);
        t.weaks(2.5);
        t.wounded(0.5);
        return t.getBest();
    }

    public override function shoot(e: Entity): Void {
        var itemData: Rows.ItemRow2;
        var propsDps2: Float;
        var str: String;
        var value: Float;
        var value2: Float;
        var itemData2: Rows.ItemRow2;
        var value3: Float;
        var currentGroup: LibGroup;
        var currentGroup2: LibGroup;
        var frame: FrameData;
        var value4: Float;
        super.shoot(e);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.3 * this.cd.baseFps, false);
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam394):
                        enumParam = enumParam394;
                    case Active(enumParam395):
                        enumParam = enumParam395;
                    case Talisman(enumParam396):
                        enumParam = enumParam396;
                    case BagItem(enumParam397):
                        enumParam = enumParam397;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam398):
                        enumParam = enumParam398;
                    case PreciousLoot(enumParam399):
                        enumParam = enumParam399;
                    case Meta(enumParam400):
                        enumParam = enumParam400;
                    case Perk(enumParam401):
                        enumParam = enumParam401;
                    case Skin(enumParam402):
                        enumParam = enumParam402;
                    case Head(enumParam403):
                        enumParam = enumParam403;
                    case Aspect(enumParam404):
                        enumParam = enumParam404;
                    case BossRushStatueUnlock(enumParam405):
                        enumParam = enumParam405;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item3._itemData);
        }
        var propsDps: Dynamic = itemData.props.dps;
        var rand: libs.Rand = null;
        var flag: Bool = false;
        if (propsDps == null) {
            propsDps2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsDps);
            switch (typeof) {
                case TInt, TFloat:
                    propsDps2 = cast(propsDps, Float);
                case TBool:
                    propsDps2 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var propsDps3: Array<Float> = propsDps;
                        if (propsDps3.length == 1) {
                            if (flag || Cdb.NO_RANDOM) {
                                propsDps2 = propsDps3[0];
                            } else {
                                var propsDp: Float = propsDps3[0];
                                if (rand == null) {
                                    value = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    value = 0.9 + rand.rand() * 0.20000000000000007;
                                }
                                var value5: Float = propsDp * value;
                                value2 = (Type.typeof(propsDps3[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                propsDps2 = value2;
                            }
                        } else {
                            if (flag) {
                                propsDps2 = (propsDps3[0] + propsDps3[1]) * 0.5;
                            } else {
                                if (rand == null) {
                                    var propsDp2: Float = propsDps3[0];
                                    var propsDp3: Float = propsDps3[1];
                                    propsDps2 = propsDp2 + Math.random() * (propsDp3 - propsDp2);
                                } else {
                                    var propsDp4: Float = propsDps3[0];
                                    propsDps2 = propsDp4 + rand.rand() * (propsDps3[1] - propsDp4);
                                }
                            }
                        }
                case TClass(String):
                    propsDps2 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                default:
                    propsDps2 = 0.0;
            }
        }
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var enumParam: String;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam406):
                        enumParam = enumParam406;
                    case Active(enumParam407):
                        enumParam = enumParam407;
                    case Talisman(enumParam408):
                        enumParam = enumParam408;
                    case BagItem(enumParam409):
                        enumParam = enumParam409;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam410):
                        enumParam = enumParam410;
                    case PreciousLoot(enumParam411):
                        enumParam = enumParam411;
                    case Meta(enumParam412):
                        enumParam = enumParam412;
                    case Perk(enumParam413):
                        enumParam = enumParam413;
                    case Skin(enumParam414):
                        enumParam = enumParam414;
                    case Head(enumParam415):
                        enumParam = enumParam415;
                    case Aspect(enumParam416):
                        enumParam = enumParam416;
                    case BossRushStatueUnlock(enumParam417):
                        enumParam = enumParam417;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            itemData2 = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, propsDps2 * cast(itemData2.props.effectCD, Float));
        atk.breachBonus = -1.0;
        var b: en.Bullet = new en.Bullet(this, atk, (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX())), 1.0, "smallArrow");
        b.init();
        var bSpr: HSprite = b.spr;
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
                var pivot: SpritePivot = bSpr.pivot;
                pivot.centerFactorX = bSpr.lib.defaultCenterX;
                pivot.centerFactorY = bSpr.lib.defaultCenterY;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
            }
        }
        if ("organicArrow" != bSpr.groupName) {
            bSpr.groupName = "organicArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            currentGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            bSpr.group = currentGroup;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            currentGroup2 = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            frame = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame]);
            bSpr.frameData = frame;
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
        b.addAllAffixesFrom(this.item);
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(4370515, 0.5, null);
        b.beforeHit = (e, atk) -> atk.setTag(2, e.affects[90].length > 0);
        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX())), b.getTailColor());
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_ceillingturret_shot.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5, null, null);
    }

    public override function onTouchCeil(): Void {
        super.onTouchCeil();
        this.dy = 0.0;
        if (this.target == null && !this.snapped) {
            this.snap();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(413138944)) {
            var spr2: HSprite = this.spr;
            var inlineL243: Float = tool.Cooldown.inlineL243(spr2.x, Math.random() * 2.0 * (Std.random(2) * 2 - 1), this.cd, 413138944);
            spr2.x = inlineL243;
            var spr3: HSprite = this.spr;
            var inlineL243_2: Float = tool.Cooldown.inlineL243(spr3.y, Math.random() * (Std.random(2) * 2 - 1), this.cd, 413138944);
            spr3.y = inlineL243_2;
        }
        if (!this.snapped && !this.floating) {
            var spr4: HSprite = this.spr;
            var scaleX: Float = spr4.scaleX + 0.2 * Math.cos(pr.Game.ME.ftime * 0.6);
            spr4.scaleX = scaleX;
            var spr5: HSprite = this.spr;
            var scaleY: Float = spr5.scaleY + 0.3 * Math.sin(pr.Game.ME.ftime * 0.6);
            spr5.scaleY = scaleY;
        } else {
            if (this.floating) {
                var spr6: HSprite;
                spr6 = this.spr;
                var scaleX2: Float;
                scaleX2 = spr6.scaleX + 0.07 * Math.cos(pr.Game.ME.ftime * 0.1);
                spr6.scaleX = scaleX2;
                var spr7: HSprite;
                spr7 = this.spr;
                var scaleY2: Float;
                scaleY2 = spr7.scaleY + 0.05 * Math.sin(pr.Game.ME.ftime * 0.1);
                spr7.scaleY = scaleY2;
                var spr8: HSprite;
                spr8 = this.spr;
                var x: Float;
                x = spr8.x + 3.0 * Math.cos(pr.Game.ME.ftime * 0.028);
                spr8.x = x;
                var spr9: HSprite;
                spr9 = this.spr;
                var y: Float;
                y = spr9.y + 7.0 * Math.cos(pr.Game.ME.ftime * 0.017);
                spr9.y = y;
            }
        }
        var i: Int = 0;
        var e: HSprite = null;
        for (e_it in this.links) {
            e = e_it;
            var me: pr.Game;
            me = pr.Game.ME;
            var ftime: Float;
            ftime = me.ftime;
            var value: Float;
            value = Math.cos(me.ftime * 0.1 + i * 2);
            e.scaleY = 1.0 + 0.1 * value;
            i++;
        }
        i = 0;
        var w: Int = 15;
        for (e in this.balloons) {
            var r: Float = (this.balloons.length == 1 ? 0.5 : i / (this.balloons.length - 1));
            e.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) - w * 0.5 + w * r;
            var value2: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var value3: Float;
            value3 = Math.cos(i);
            e.y = value2 - 20.0 + value3 * 2.0;
            var value4: Float;
            value4 = Math.cos(i * 2 + pr.Game.ME.ftime * (0.04 + i * 0.02));
            e.rotation = -0.1 + 0.2 * r + value4 * 0.1;
            i++;
        }
    }

    public function startFloating(): Void {
        var itemData: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        super.cancelVelocities();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.7 * this.cd.baseFps, false);
        @:bypassAccessor this.floating = true;
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                dataItem = Data.item;
                kind = item.kind;
                switch (kind) {
                    case Weapon(enumParam305):
                        enumParam = enumParam305;
                    case Active(enumParam306):
                        enumParam = enumParam306;
                    case Talisman(enumParam307):
                        enumParam = enumParam307;
                    case BagItem(enumParam308):
                        enumParam = enumParam308;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam309):
                        enumParam = enumParam309;
                    case PreciousLoot(enumParam310):
                        enumParam = enumParam310;
                    case Meta(enumParam311):
                        enumParam = enumParam311;
                    case Perk(enumParam312):
                        enumParam = enumParam312;
                    case Skin(enumParam313):
                        enumParam = enumParam313;
                    case Head(enumParam314):
                        enumParam = enumParam314;
                    case Aspect(enumParam315):
                        enumParam = enumParam315;
                    case BossRushStatueUnlock(enumParam316):
                        enumParam = enumParam316;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        cd3._setF(-1881145344, cast(itemData.props.duration, Float) * cd4.baseFps, false);
        for (e in this.balloons) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.balloons = ([] : Array<HSprite>);
        {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var rtSpriteRandom61: ((Int) -> Int) = null;
            var rtSpriteParent71: h2d.Object = null;
            var rtSpriteZero61: Int = 0;
            if (rtSpriteZero61 < 0 || !assetsGameElements.groups.exists("ceilTurretBalloon") || rtSpriteZero61 >= (assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length) {
                throw "Unknown group " + "ceilTurretBalloon";
            }
            var rtSpriteRandom: ((Int) -> Int) = (rtSpriteRandom61 == null ? Std.random : rtSpriteRandom61);
            var n: Null<Int> = rtSpriteRandom((assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth71: Null<Bool> = null;
            if (n == null) {
                n = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements, "ceilTurretBalloon", n);
            if (rtSpriteParent71 != null) {
                rtSpriteParent71.addChild(e);
            }
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSpriteSmooth71 != null) {
                e.smooth = rtSpriteSmooth71;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
            this.balloons.push(e);
            var ePivot2: SpritePivot = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 1.0;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            var scaleX: Float = 0.6 + Math.random() * 0.20000000000000007;
            e.scaleX = scaleX;
            e.scaleY = scaleX;
        }
        {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var rtSpriteRandom96: ((Int) -> Int) = null;
            var rtSpriteParent106: h2d.Object = null;
            var rtSpriteZero96: Int = 0;
            if (rtSpriteZero96 < 0 || !assetsGameElements2.groups.exists("ceilTurretBalloon") || rtSpriteZero96 >= (assetsGameElements2.groups.get("ceilTurretBalloon") : LibGroup).frames.length) {
                throw "Unknown group " + "ceilTurretBalloon";
            }
            var rtSpriteRandom2: ((Int) -> Int) = (rtSpriteRandom96 == null ? Std.random : rtSpriteRandom96);
            var n2: Null<Int> = rtSpriteRandom2((assetsGameElements2.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth106: Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements2, "ceilTurretBalloon", n2);
            if (rtSpriteParent106 != null) {
                rtSpriteParent106.addChild(e);
            }
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSpriteSmooth106 != null) {
                e.smooth = rtSpriteSmooth106;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
            this.balloons.push(e);
            var ePivot2: SpritePivot = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 1.0;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            var scaleX2: Float = 0.9 + Math.random() * 0.09999999999999998;
            e.scaleX = scaleX2;
            e.scaleY = scaleX2;
        }
        {
            var assetsGameElements3: SpriteLib = Assets.gameElements;
            var rtSpriteRandom131: ((Int) -> Int) = null;
            var rtSpriteParent141: h2d.Object = null;
            var rtSpriteZero131: Int = 0;
            if (rtSpriteZero131 < 0 || !assetsGameElements3.groups.exists("ceilTurretBalloon") || rtSpriteZero131 >= (assetsGameElements3.groups.get("ceilTurretBalloon") : LibGroup).frames.length) {
                throw "Unknown group " + "ceilTurretBalloon";
            }
            var rtSpriteRandom3: ((Int) -> Int) = (rtSpriteRandom131 == null ? Std.random : rtSpriteRandom131);
            var n3: Null<Int> = rtSpriteRandom3((assetsGameElements3.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth141: Null<Bool> = null;
            if (n3 == null) {
                n3 = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements3, "ceilTurretBalloon", n3);
            if (rtSpriteParent141 != null) {
                rtSpriteParent141.addChild(e);
            }
            var ePivot: SpritePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSpriteSmooth141 != null) {
                e.smooth = rtSpriteSmooth141;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
            this.balloons.push(e);
            var ePivot2: SpritePivot = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 1.0;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            var scaleX3: Float = 0.9 + Math.random() * 0.09999999999999998;
            e.scaleX = scaleX3;
            e.scaleY = scaleX3;
        }
        {
            var assetsGameElements4: SpriteLib = Assets.gameElements;
            var rtSpriteRandom166: ((Int) -> Int) = null;
            var rtSpriteParent176: h2d.Object = null;
            var rtSpriteZero166: Int = 0;
            if (rtSpriteZero166 < 0 || !assetsGameElements4.groups.exists("ceilTurretBalloon") || rtSpriteZero166 >= (assetsGameElements4.groups.get("ceilTurretBalloon") : LibGroup).frames.length) {
                throw "Unknown group " + "ceilTurretBalloon";
            }
            var rtSpriteRandom4: ((Int) -> Int) = (rtSpriteRandom166 == null ? Std.random : rtSpriteRandom166);
            var n4: Null<Int> = rtSpriteRandom4((assetsGameElements4.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth176: Null<Bool> = null;
            if (n4 == null) {
                n4 = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements4, "ceilTurretBalloon", n4);
            if (rtSpriteParent176 != null) {
                rtSpriteParent176.addChild(e);
            }
            var ePivot3: SpritePivot = e.pivot;
            ePivot3.centerFactorX = 0.0;
            ePivot3.centerFactorY = 0.0;
            ePivot3.usingFactor = true;
            ePivot3.isUndefined = false;
            if (rtSpriteSmooth176 != null) {
                e.smooth = rtSpriteSmooth176;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_FRONT_HERO);
            this.balloons.push(e);
            var ePivot4: SpritePivot = e.pivot;
            ePivot4.centerFactorX = 0.5;
            ePivot4.centerFactorY = 1.0;
            ePivot4.usingFactor = true;
            ePivot4.isUndefined = false;
            var scaleX4: Float = 0.6 + Math.random() * 0.20000000000000007;
            e.scaleX = scaleX4;
            e.scaleY = scaleX4;
        }
        this.initStats();
    }

    public function snap(): Void {
        this._level.fx.ceilTurretSnap((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.cancelVelocities();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.7 * this.cd.baseFps, false);
        this.snapped = true;
        @:bypassAccessor this.floating = false;
        this.snapTimer = 0.0;
        this.initStats();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_ceillingturret_deploy.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), null, null, null);
        var e: HSprite;
        for (e_it in this.balloons) {
            e = e_it;
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.balloons = ([] : Array<HSprite>);
        var pts: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
        var marks: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        Bresenham.iterateDisc(this.cx, this.cy, 4, function(n: Int, __lam1: Int): Void {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var flag: Bool;
            if (levelMap.hasColl(n, __lam1)) {
                var map2: LevelMap = this._level == null ? null : this._level.map;
                var coordId2: Int = Const.coordId(n, __lam1);
                flag = !marks.exists(coordId2);
            } else {
                flag = false;
            }
            if (flag) {
                var map3: LevelMap = this._level == null ? null : this._level.map;
                var coordId3: Int = Const.coordId(n, __lam1);
                marks.set(coordId3, true);
                pts.push(new tool.CPoint(n, __lam1));
            }
        });
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
        dh.score(function(element1) {
            var value: Float;
            value = this.cx + this.xr;
            var value2: Float;
            value2 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value3: Float;
            value3 = element1.cx + 0.5;
            var value4: Float;
            value4 = element1.cy + 0.5;
            return Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4)) <= 2.0 ? -3.0 : 0.0;
        });
        dh.score(function(element2) {
            var value5: Float;
            value5 = this.cx + this.xr;
            var value6: Float;
            value6 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var value7: Float;
            value7 = element2.cx + 0.5;
            var value8: Float;
            value8 = element2.cy + 0.5;
            return -Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8));
        });
        dh.score(function(element3) return element3.cy < this.cy ? 0.5 : 0.0);
        for (i in 0...5) {
            var pt: tool.CPoint;
            pt = dh.getBest();
            if (pt != null) {
                var tx: Float = (pt.cx + 0.5) * 24.0 + Math.random() * 12.0 * (Std.random(2) * 2 - 1);
                var ty: Float = (pt.cy + 0.5) * 24.0 + Math.random() * 12.0 * (Std.random(2) * 2 - 1);
                for (i2 in 0...dh.elementsCount) {
                    if (!dh.all[i2].out) {
                        if (dh.all[i2].item == pt) {
                            dh.all[i2].out = true;
                        }
                    }
                }
                var assetsGameElements: SpriteLib = Assets.gameElements;
                var rpRandom: Int->Int = null;
                var rpParent: h2d.Object = null;
                var rpFrame = 0;
                if (rpFrame < 0 || !assetsGameElements.groups.exists("ceilTurretLink") || (assetsGameElements.groups.get("ceilTurretLink") : LibGroup).frames.length <= rpFrame) {
                    throw "Unknown group " + "ceilTurretLink";
                }
                var rpRandom2: ((Int) -> Int) = (rpRandom == null ? Std.random : rpRandom);
                var n2: Null<Int> = rpRandom2((assetsGameElements.groups.get("ceilTurretLink") : LibGroup).frames.length);
                var rpSmooth: Null<Bool> = null;
                if (n2 == null) {
                    n2 = 0;
                }
                e = new HSprite(assetsGameElements, "ceilTurretLink", n2);
                if (rpParent != null) {
                    rpParent.addChild(e);
                }
                var ePivot: SpritePivot = e.pivot;
                ePivot.centerFactorX = 0.0;
                ePivot.centerFactorY = 0.0;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                if (rpSmooth != null) {
                    e.smooth = rpSmooth;
                }
                this._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
                var ePivot2: SpritePivot = e.pivot;
                ePivot2.centerFactorX = 0.05;
                ePivot2.centerFactorY = 0.5;
                ePivot2.usingFactor = true;
                ePivot2.isUndefined = false;
                var x: Float = (this.cx + this.xr) * 24.0 + Math.random() * 6.0 * (Std.random(2) * 2 - 1);
                var y: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                e.x = x;
                e.y = y;
                var rotation: Float = Math.atan2(ty - e.y, tx - e.x);
                e.rotation = rotation;
                var eX: Float = e.x;
                var eY: Float = e.y;
                var value9: Float = Math.sqrt((eX - tx) * (eX - tx) + (eY - ty) * (eY - ty));
                var iPoint: h2d.col.IPoint;
                if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                    var eFrameData: FrameData;
                    eFrameData = e.frameData;
                    e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                    e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                    var realX2: Float;
                    realX2 = eFrameData.realX;
                    var realY2: Float;
                    realY2 = eFrameData.realY;
                    var realWid: Float;
                    realWid = eFrameData.realWid;
                    var realHei: Float;
                    realHei = eFrameData.realHei;
                    iPoint = new h2d.col.IPoint();
                    var rpPivot = e.pivot;
                    if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                        iPoint.x = -Std.int(e.pivot.coordX + realX2);
                        iPoint.y = -Std.int(e.pivot.coordY + realY2);
                    } else {
                        var rpPivot2 = e.pivot;
                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                            iPoint.x = -Std.int(realWid * e.pivot.centerFactorX + realX2);
                            iPoint.y = -Std.int(realHei * e.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = e.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = e.rawTile.height;
                    iPoint = new h2d.col.IPoint();
                    var rpPivot3 = e.pivot;
                    if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                        iPoint.x = -Std.int(e.pivot.coordX);
                        iPoint.y = -Std.int(e.pivot.coordY);
                    } else {
                        var rpPivot4 = e.pivot;
                        if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                            iPoint.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                            iPoint.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                        }
                    }
                }
                e.rawTile.dx = iPoint.x;
                e.rawTile.dy = iPoint.y;
                e.scaleX = value9 / e.rawTile.width;
                this.links.push(e);
            }
        }
        this._level.scroller.over(this.spr);
    }

    public function explode(): Void {
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7121686, 9506575, 0.5);
        this._level.fx.gibExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.snapped && !this.floating) {
            var flag: Bool;
            if (this.target == null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy - 1;
                flag = !(levelMap.hasColl(cx2, n)) || this.yr > 0.0;
            } else {
                flag = false;
            }
            if (flag) {
                this.snapTimer += 1.0;
                this.dy -= this.gravity;
            }
            if (this.target == null && (this.launchCy - this.cy >= 5 || super.distToGroundCase() >= 8.0)) {
                this.startFloating();
            }
            var hasColl: Bool;
            if (!this.snapped && this.target == null && this.dy < 0.0) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var n2: Int;
                n2 = this.cy - 1;
                hasColl = levelMap2.hasColl(cx3, n2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                this.snap();
            }
            if (this.target != null) {
                if (!this.cd._hasSetF(914358272, 99999.0 * this.cd.baseFps, false)) {
                    this._level.fx.trapShine((this.target.cx + 0.5) * 24.0, (this.target.cy + 0.5) * 24.0, 8635452);
                }
                var a: Float;
                a = Math.atan2((this.target.cy + 0.5) * 24.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (this.target.cx + 0.5) * 24.0 - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * this.gravity;
                this.dy += Math.sin(a) * this.gravity;
                if (this.cx == this.target.cx && this.cy == this.target.cy) {
                    this.snap();
                    super.setPosCase(this.target.cx, this.target.cy, 0.5, cast 1);
                }
            }
        }
        if (this.floating && !this.cd.fastCheck.exists(-1881145344)) {
            this.explode();
        }
        var flag2: Bool;
        if (this.snapped && this.target != null) {
            var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
            var targetCx: Int = this.target.cx;
            var n3: Int = this.target.cy - 1;
            flag2 = !(levelMap3.hasColl(targetCx, n3));
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.explode();
        }
        if (this.snapTimer >= 75.0) {
            this.explode();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.CeilTurret.__eclids;
    }
}
