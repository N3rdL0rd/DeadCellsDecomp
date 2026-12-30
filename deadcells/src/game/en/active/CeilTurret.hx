// This file has been completely decompiled.
package en.active;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

enum __ClosureCtx_8264 {
    Ctx(arg0: Array<Dynamic>, arg1: haxe.ds.IntMap<Dynamic>, arg2: en.active.CeilTurret);
}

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
        for (var77 in 0...dh.elementsCount) {
            var var132: Bool;
            if (!dh.all[var77].out) {
                var item2: h2d.col.IPoint;
                item2 = dh.all[var77].item;
                var var23: LevelMap = (self._level == null ? null : self._level.map);
                var x2: Int;
                x2 = item2.x;
                var var88: Int;
                var88 = item2.y - 1;
                var var120: Bool;
                if (var23.hasColl(x2, var88)) {
                    var var28: LevelMap = (self._level == null ? null : self._level.map);
                    var x3: Int;
                    x3 = item2.x;
                    var y2: Int;
                    y2 = item2.y;
                    var120 = !(var28.hasColl(x3, y2));
                } else {
                    var120 = false;
                }
                var var35: Bool;
                if (var120) {
                    var var122: LevelMap = (self._level == null ? null : self._level.map);
                    var x4: Int;
                    x4 = item2.x;
                    var var127: Int;
                    var127 = item2.y - 1;
                    var35 = x4 >= 0 && x4 < var122.wid && var127 >= 0 && var127 < var122.hei;
                } else {
                    var35 = false;
                }
                var132 = !var35;
            } else {
                var132 = false;
            }
            if (var132) {
                dh.all[var77].out = true;
            }
        }
        for (var142 in 0...dh.elementsCount) {
            var var160: Bool;
            if (!dh.all[var142].out) {
                var item3: h2d.col.IPoint;
                item3 = dh.all[var142].item;
                var160 = !self.sightCheckCase(item3.x, item3.y, (null : Null<Int>)) || cy < item3.y;
            } else {
                var160 = false;
            }
            if (var160) {
                dh.all[var142].out = true;
            }
        }
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56728) : Array<en.active.CeilTurret>)) {
            if (e != this && e.target != null) {
                for (var178 in 0...dh.elementsCount) {
                    var var197: Bool;
                    if (!dh.all[var178].out) {
                        var item4: h2d.col.IPoint;
                        item4 = dh.all[var178].item;
                        var197 = item4.x == e.target.cx && item4.y == e.target.cy;
                    } else {
                        var197 = false;
                    }
                    if (var197) {
                        dh.all[var178].out = true;
                    }
                }
            }
        }
        for (var206 in 0...dh.elementsCount) {
            var var224: Bool;
            if (!dh.all[var206].out) {
                var var222: Float;
                var222 = cx - (dh.all[var206].item : h2d.col.IPoint).x;
                var224 = (var222 < 0.0 ? -var222 : var222) > 4.0;
            } else {
                var224 = false;
            }
            if (var224) {
                dh.all[var206].out = true;
            }
        }
        for (var233 in 0...dh.elementsCount) {
            if (!dh.all[var233].out) {
                var var241: LevelMap = (self._level == null ? null : self._level.map);
                var var283: Bool;
                if (!(var241.hasColl(cx - 1, cy))) {
                    var var263: LevelMap = (self._level == null ? null : self._level.map);
                    var283 = var263.hasColl(cx + 1, cy);
                } else {
                    var283 = true;
                }
                var var286: tool.DecisionHelper.DecisionElement<Dynamic>;
                var286 = dh.all[var233];
                var286.score += (var283 ? -4.0 : 0.0);
            }
        }
        for (var294 in 0...dh.elementsCount) {
            if (!dh.all[var294].out) {
                var item5: h2d.col.IPoint;
                item5 = dh.all[var294].item;
                var var311: Float;
                var311 = self.cx + self.xr;
                var var318: Float;
                var318 = self.cy + self.yr - 0.020833333333333332 * self.hei;
                var var322: Float;
                var322 = item5.x + 0.5;
                var var325: Float;
                var325 = item5.y + 0.5;
                var var328: tool.DecisionHelper.DecisionElement<Dynamic>;
                var328 = dh.all[var294];
                var328.score += -Math.sqrt((var311 - var322) * (var311 - var322) + (var318 - var325) * (var318 - var325));
            }
        }
        for (var341 in 0...dh.elementsCount) {
            if (!dh.all[var341].out) {
                var var356: Int;
                var356 = cx - (dh.all[var341].item : h2d.col.IPoint).x;
                var var359: tool.DecisionHelper.DecisionElement<Dynamic>;
                var359 = dh.all[var341];
                var359.score += -(var356 < 0 ? -var356 : var356) * 2.5;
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
        var var26: ((Int) -> Int) = (rtChooser == null ? Std.random : rtChooser);
        var var55: Null<Int> = var26((assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
        var rtSmooth:Null<Bool> = null;
        if (var55 == null) {
            var55 = 0;
        }
        var e: HSprite = new HSprite(assetsGameElements, "ceilTurretBalloon", var55);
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
        var var5: Rows.ItemRow2;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var11: String;
        super.initStats();
        if (this.floating) {
            this.shootCdS *= cast(({
            if (this.item == null) {
                var5 = null;
            } else {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam38):
                            var11 = enumParam38;
                        case Active(enumParam39):
                            var11 = enumParam39;
                        case Talisman(enumParam40):
                            var11 = enumParam40;
                        case BagItem(enumParam41):
                            var11 = enumParam41;
                        case __D_Passive:
                            var11 = null;
                        case Consumable(enumParam42):
                            var11 = enumParam42;
                        case PreciousLoot(enumParam43):
                            var11 = enumParam43;
                        case Meta(enumParam44):
                            var11 = enumParam44;
                        case Perk(enumParam45):
                            var11 = enumParam45;
                        case Skin(enumParam46):
                            var11 = enumParam46;
                        case Head(enumParam47):
                            var11 = enumParam47;
                        case Aspect(enumParam48):
                            var11 = enumParam48;
                        case BossRushStatueUnlock(enumParam49):
                            var11 = enumParam49;
                    }
                    item3._itemData = dataItem.byId.get(var11);
                }
                var5 = (cast item3._itemData);
            }
                var5;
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
        var var16: Rows.ItemRow2;
        var var114: Float;
        var var226: String;
        var var135: Float;
        var var165: Float;
        var var44: Rows.ItemRow2;
        var var261: Float;
        var var54: LibGroup;
        var var314: LibGroup;
        var var57: FrameData;
        var var364: Float;
        super.shoot(e);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.3 * this.cd.baseFps, false);
        if (this.item == null) {
            var16 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var21: String;
                var kind2: tool.InventItemKind = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam394):
                        var21 = enumParam394;
                    case Active(enumParam395):
                        var21 = enumParam395;
                    case Talisman(enumParam396):
                        var21 = enumParam396;
                    case BagItem(enumParam397):
                        var21 = enumParam397;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam398):
                        var21 = enumParam398;
                    case PreciousLoot(enumParam399):
                        var21 = enumParam399;
                    case Meta(enumParam400):
                        var21 = enumParam400;
                    case Perk(enumParam401):
                        var21 = enumParam401;
                    case Skin(enumParam402):
                        var21 = enumParam402;
                    case Head(enumParam403):
                        var21 = enumParam403;
                    case Aspect(enumParam404):
                        var21 = enumParam404;
                    case BossRushStatueUnlock(enumParam405):
                        var21 = enumParam405;
                }
                item3._itemData = dataItem.byId.get(var21);
            }
            var16 = (cast item3._itemData);
        }
        var propsDps: Dynamic = var16.props.dps;
        var var25: libs.Rand = null;
        var var112: Bool = false;
        if (propsDps == null) {
            var114 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var114 = cast(propsDps, Float);
                case TBool:
                    var114 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var var34: Array<Float> = propsDps;
                        if (var34.length == 1) {
                            if (var112 || Cdb.NO_RANDOM) {
                                var114 = var34[0];
                            } else {
                                var var129: Float = var34[0];
                                if (var25 == null) {
                                    var135 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var135 = 0.9 + var25.rand() * 0.20000000000000007;
                                }
                                var var152: Float = var129 * var135;
                                var165 = (Type.typeof(var34[0]) == Type.ValueType.TInt ? Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0))) : var152);
                                var114 = var165;
                            }
                        } else {
                            if (var112) {
                                var114 = (var34[0] + var34[1]) * 0.5;
                            } else {
                                if (var25 == null) {
                                    var var183: Float = var34[0];
                                    var var189: Float = var34[1];
                                    var114 = var183 + Math.random() * (var189 - var183);
                                } else {
                                    var var199: Float = var34[0];
                                    var114 = var199 + var25.rand() * (var34[1] - var199);
                                }
                            }
                        }
                case TClass(String):
                    var114 = cast(Std.parseInt("0x" + (propsDps == null ? null : Std.string(propsDps)).substr(1, 999)), Int);
                default:
                    var114 = 0.0;
            }
        }
        if (this.item == null) {
            var44 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var var21: String;
                var kind3: tool.InventItemKind = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam406):
                        var21 = enumParam406;
                    case Active(enumParam407):
                        var21 = enumParam407;
                    case Talisman(enumParam408):
                        var21 = enumParam408;
                    case BagItem(enumParam409):
                        var21 = enumParam409;
                    case __D_Passive:
                        var21 = null;
                    case Consumable(enumParam410):
                        var21 = enumParam410;
                    case PreciousLoot(enumParam411):
                        var21 = enumParam411;
                    case Meta(enumParam412):
                        var21 = enumParam412;
                    case Perk(enumParam413):
                        var21 = enumParam413;
                    case Skin(enumParam414):
                        var21 = enumParam414;
                    case Head(enumParam415):
                        var21 = enumParam415;
                    case Aspect(enumParam416):
                        var21 = enumParam416;
                    case BossRushStatueUnlock(enumParam417):
                        var21 = enumParam417;
                }
                item4._itemData = dataItem2.byId.get(var21);
            }
            var44 = (cast item4._itemData);
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var114 * cast(var44.props.effectCD, Float));
        atk.breachBonus = -1.0;
        var b: en.Bullet = new en.Bullet(this, atk, (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX())), 1.0, "smallArrow");
        b.init();
        var bSpr: HSprite = b.spr;
        var rtVisualLibrary160:SpriteLib = null;
        var rtVisualFrame160:Int = 0;
        if (rtVisualLibrary160 != null) {
            if (rtVisualLibrary160.pages == null || rtVisualLibrary160.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = rtVisualLibrary160;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                var pivot2: SpritePivot = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if ("organicArrow" != bSpr.groupName) {
            bSpr.groupName = "organicArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            var54 = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
            bSpr.group = var54;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            var314 = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
            var57 = (var314 == null ? null : var314.frames[rtVisualFrame160]);
            bSpr.frameData = var57;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${rtVisualFrame160})';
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
            bSpr.setFrame(rtVisualFrame160);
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
            var var38: Float = tool.Cooldown.inlineL243(spr2.x, Math.random() * 2.0 * (Std.random(2) * 2 - 1), this.cd, 413138944);
            spr2.x = var38;
            var spr3: HSprite = this.spr;
            var var55: Float = tool.Cooldown.inlineL243(spr3.y, Math.random() * (Std.random(2) * 2 - 1), this.cd, 413138944);
            spr3.y = var55;
        }
        if (!this.snapped && !this.floating) {
            var spr4: HSprite = this.spr;
            var var66: Float = spr4.scaleX + 0.2 * Math.cos(pr.Game.ME.ftime * 0.6);
            spr4.scaleX = var66;
            var spr5: HSprite = this.spr;
            var var78: Float = spr5.scaleY + 0.3 * Math.sin(pr.Game.ME.ftime * 0.6);
            spr5.scaleY = var78;
        } else {
            if (this.floating) {
                var spr6: HSprite;
                spr6 = this.spr;
                var var91: Float;
                var91 = spr6.scaleX + 0.07 * Math.cos(pr.Game.ME.ftime * 0.1);
                spr6.scaleX = var91;
                var spr7: HSprite;
                spr7 = this.spr;
                var var103: Float;
                var103 = spr7.scaleY + 0.05 * Math.sin(pr.Game.ME.ftime * 0.1);
                spr7.scaleY = var103;
                var spr8: HSprite;
                spr8 = this.spr;
                var var115: Float;
                var115 = spr8.x + 3.0 * Math.cos(pr.Game.ME.ftime * 0.028);
                spr8.x = var115;
                var spr9: HSprite;
                spr9 = this.spr;
                var var127: Float;
                var127 = spr9.y + 7.0 * Math.cos(pr.Game.ME.ftime * 0.017);
                spr9.y = var127;
            }
        }
        var i: Int = 0;
        var e: HSprite = null;
        for (e_it in this.links) {
            e = e_it;
            var var134: pr.Game;
            var134 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var134.ftime;
            var var141: Float;
            var141 = Math.cos(var134.ftime * 0.1 + i * 2);
            e.scaleY = 1.0 + 0.1 * var141;
            i++;
        }
        i = 0;
        var w: Int = 15;
        for (e in this.balloons) {
            var r: Float = (this.balloons.length == 1 ? 0.5 : i / (this.balloons.length - 1));
            e.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) - w * 0.5 + w * r;
            var var175: Float = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
            var var184: Float;
            var184 = Math.cos(i);
            e.y = var175 - 20.0 + var184 * 2.0;
            var var203: Float;
            var203 = Math.cos(i * 2 + pr.Game.ME.ftime * (0.04 + i * 0.02));
            e.rotation = -0.1 + 0.2 * r + var203 * 0.1;
            i++;
        }
    }

    public function startFloating(): Void {
        var var15: Rows.ItemRow2;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var20: String;
        super.cancelVelocities();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(413138944, 0.7 * this.cd.baseFps, false);
        @:bypassAccessor this.floating = true;
        var cd3: tool.Cooldown = this.cd;
        var cd4: tool.Cooldown = this.cd;
        if (this.item == null) {
            var15 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam305):
                        var20 = enumParam305;
                    case Active(enumParam306):
                        var20 = enumParam306;
                    case Talisman(enumParam307):
                        var20 = enumParam307;
                    case BagItem(enumParam308):
                        var20 = enumParam308;
                    case __D_Passive:
                        var20 = null;
                    case Consumable(enumParam309):
                        var20 = enumParam309;
                    case PreciousLoot(enumParam310):
                        var20 = enumParam310;
                    case Meta(enumParam311):
                        var20 = enumParam311;
                    case Perk(enumParam312):
                        var20 = enumParam312;
                    case Skin(enumParam313):
                        var20 = enumParam313;
                    case Head(enumParam314):
                        var20 = enumParam314;
                    case Aspect(enumParam315):
                        var20 = enumParam315;
                    case BossRushStatueUnlock(enumParam316):
                        var20 = enumParam316;
                }
                item3._itemData = dataItem.byId.get(var20);
            }
            var15 = (cast item3._itemData);
        }
        cd3._setF(-1881145344, cast(var15.props.duration, Float) * cd4.baseFps, false);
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
            var var34: ((Int) -> Int) = (rtSpriteRandom61 == null ? Std.random : rtSpriteRandom61);
            var var35: Null<Int> = var34((assetsGameElements.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth71: Null<Bool> = null;
            if (var35 == null) {
                var35 = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements, "ceilTurretBalloon", var35);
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
            var var150: Float = 0.6 + Math.random() * 0.20000000000000007;
            e.scaleX = var150;
            e.scaleY = var150;
        }
        {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var rtSpriteRandom96: ((Int) -> Int) = null;
            var rtSpriteParent106: h2d.Object = null;
            var rtSpriteZero96: Int = 0;
            if (rtSpriteZero96 < 0 || !assetsGameElements2.groups.exists("ceilTurretBalloon") || rtSpriteZero96 >= (assetsGameElements2.groups.get("ceilTurretBalloon") : LibGroup).frames.length) {
                throw "Unknown group " + "ceilTurretBalloon";
            }
            var var169: ((Int) -> Int) = (rtSpriteRandom96 == null ? Std.random : rtSpriteRandom96);
            var var175: Null<Int> = var169((assetsGameElements2.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth106: Null<Bool> = null;
            if (var175 == null) {
                var175 = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements2, "ceilTurretBalloon", var175);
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
            var var199: Float = 0.9 + Math.random() * 0.09999999999999998;
            e.scaleX = var199;
            e.scaleY = var199;
        }
        {
            var assetsGameElements3: SpriteLib = Assets.gameElements;
            var rtSpriteRandom131: ((Int) -> Int) = null;
            var rtSpriteParent141: h2d.Object = null;
            var rtSpriteZero131: Int = 0;
            if (rtSpriteZero131 < 0 || !assetsGameElements3.groups.exists("ceilTurretBalloon") || rtSpriteZero131 >= (assetsGameElements3.groups.get("ceilTurretBalloon") : LibGroup).frames.length) {
                throw "Unknown group " + "ceilTurretBalloon";
            }
            var var218: ((Int) -> Int) = (rtSpriteRandom131 == null ? Std.random : rtSpriteRandom131);
            var var224: Null<Int> = var218((assetsGameElements3.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth141: Null<Bool> = null;
            if (var224 == null) {
                var224 = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements3, "ceilTurretBalloon", var224);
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
            var var248: Float = 0.9 + Math.random() * 0.09999999999999998;
            e.scaleX = var248;
            e.scaleY = var248;
        }
        {
            var assetsGameElements4: SpriteLib = Assets.gameElements;
            var rtSpriteRandom166: ((Int) -> Int) = null;
            var rtSpriteParent176: h2d.Object = null;
            var rtSpriteZero166: Int = 0;
            if (rtSpriteZero166 < 0 || !assetsGameElements4.groups.exists("ceilTurretBalloon") || rtSpriteZero166 >= (assetsGameElements4.groups.get("ceilTurretBalloon") : LibGroup).frames.length) {
                throw "Unknown group " + "ceilTurretBalloon";
            }
            var var267: ((Int) -> Int) = (rtSpriteRandom166 == null ? Std.random : rtSpriteRandom166);
            var var273: Null<Int> = var267((assetsGameElements4.groups.get("ceilTurretBalloon") : LibGroup).frames.length);
            var rtSpriteSmooth176: Null<Bool> = null;
            if (var273 == null) {
                var273 = 0;
            }
            var e: HSprite = new HSprite(assetsGameElements4, "ceilTurretBalloon", var273);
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
            var var299: Float = 0.6 + Math.random() * 0.20000000000000007;
            e.scaleX = var299;
            e.scaleY = var299;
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
        Bresenham.iterateDisc(this.cx, this.cy, 4, function(__lam0: Int, __lam1: Int): Void {
            var var4: LevelMap = (this._level == null ? null : this._level.map);
            var var38: Bool;
            if (var4.hasColl(__lam0, __lam1)) {
                var map2: LevelMap = this._level == null ? null : this._level.map;
                var coordId2: Int = Const.coordId(__lam0, __lam1);
                var38 = !marks.exists(coordId2);
            } else {
                var38 = false;
            }
            if (var38) {
                var map3: LevelMap = this._level == null ? null : this._level.map;
                var coordId3: Int = Const.coordId(__lam0, __lam1);
                marks.set(coordId3, true);
                pts.push(new tool.CPoint(__lam0, __lam1));
            }
        });
        var dh: tool.DecisionHelper<tool.CPoint> = new tool.DecisionHelper<tool.CPoint>((cast pts : Array<tool.CPoint>));
        dh.score(function(element1) {
            var var142: Float;
            var142 = this.cx + this.xr;
            var var149: Float;
            var149 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var152: Float;
            var152 = element1.cx + 0.5;
            var var154: Float;
            var154 = element1.cy + 0.5;
            return Math.sqrt((var142 - var152) * (var142 - var152) + (var149 - var154) * (var149 - var154)) <= 2.0 ? -3.0 : 0.0;
        });
        dh.score(function(element2) {
            var var187: Float;
            var187 = this.cx + this.xr;
            var var194: Float;
            var194 = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var197: Float;
            var197 = element2.cx + 0.5;
            var var200: Float;
            var200 = element2.cy + 0.5;
            return -Math.sqrt((var187 - var197) * (var187 - var197) + (var194 - var200) * (var194 - var200));
        });
        dh.score(function(element3) return element3.cy < this.cy ? 0.5 : 0.0);
        for (i in 0...5) {
            var pt: tool.CPoint;
            pt = dh.getBest();
            if (pt != null) {
                var tx: Float = (pt.cx + 0.5) * 24.0 + Math.random() * 12.0 * (Std.random(2) * 2 - 1);
                var ty: Float = (pt.cy + 0.5) * 24.0 + Math.random() * 12.0 * (Std.random(2) * 2 - 1);
                for (var274 in 0...dh.elementsCount) {
                    if (!dh.all[var274].out) {
                        if (dh.all[var274].item == pt) {
                            dh.all[var274].out = true;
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
                var var58: ((Int) -> Int) = (rpRandom == null ? Std.random : rpRandom);
                var var59: Null<Int> = var58((assetsGameElements.groups.get("ceilTurretLink") : LibGroup).frames.length);
                var rpSmooth: Null<Bool> = null;
                if (var59 == null) {
                    var59 = 0;
                }
                e = new HSprite(assetsGameElements, "ceilTurretLink", var59);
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
                var var336: Float = (this.cx + this.xr) * 24.0 + Math.random() * 6.0 * (Std.random(2) * 2 - 1);
                var var358: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                e.x = var336;
                e.y = var358;
                var var365: Float = Math.atan2(ty - e.y, tx - e.x);
                e.rotation = var365;
                var eX: Float = e.x;
                var eY: Float = e.y;
                var var376: Float = Math.sqrt((eX - tx) * (eX - tx) + (eY - ty) * (eY - ty));
                var var70: h2d.col.IPoint;
                if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                    var eFrameData: FrameData;
                    eFrameData = e.frameData;
                    e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                    e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                    var realX2: Float;
                    realX2 = eFrameData.realX;
                    var realY2: Float;
                    realY2 = eFrameData.realY;
                    var realWid2: Float;
                    realWid2 = eFrameData.realWid;
                    var realHei2: Float;
                    realHei2 = eFrameData.realHei;
                    var70 = new h2d.col.IPoint();
                    var rpPivot = e.pivot;
                    if (!rpPivot.isUndefined && !rpPivot.usingFactor) {
                        var70.x = -Std.int(e.pivot.coordX + realX2);
                        var70.y = -Std.int(e.pivot.coordY + realY2);
                    } else {
                        var rpPivot2 = e.pivot;
                        if (!rpPivot2.isUndefined && rpPivot2.usingFactor) {
                            var70.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                            var70.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = e.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = e.rawTile.height;
                    var70 = new h2d.col.IPoint();
                    var rpPivot3 = e.pivot;
                    if (!rpPivot3.isUndefined && !rpPivot3.usingFactor) {
                        var70.x = -Std.int(e.pivot.coordX);
                        var70.y = -Std.int(e.pivot.coordY);
                    } else {
                        var rpPivot4 = e.pivot;
                        if (!rpPivot4.isUndefined && rpPivot4.usingFactor) {
                            var70.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                            var70.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                        }
                    }
                }
                e.rawTile.dx = var70.x;
                e.rawTile.dy = var70.y;
                e.scaleX = var376 / e.rawTile.width;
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
            var var46: Bool;
            if (this.target == null) {
                var var4: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var33: Int;
                var33 = this.cy - 1;
                var46 = !(var4.hasColl(cx2, var33)) || this.yr > 0.0;
            } else {
                var46 = false;
            }
            if (var46) {
                this.snapTimer += 1.0;
                this.dy -= this.gravity;
            }
            if (this.target == null && (this.launchCy - this.cy >= 5 || super.distToGroundCase() >= 8.0)) {
                this.startFloating();
            }
            var var17: Bool;
            if (!this.snapped && this.target == null && this.dy < 0.0) {
                var var64: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var var69: Int;
                var69 = this.cy - 1;
                var17 = var64.hasColl(cx3, var69);
            } else {
                var17 = false;
            }
            if (var17) {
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
        var var214: Bool;
        if (this.snapped && this.target != null) {
            var var189: LevelMap = (this._level == null ? null : this._level.map);
            var targetCx: Int = this.target.cx;
            var var196: Int = this.target.cy - 1;
            var214 = !(var189.hasColl(targetCx, var196));
        } else {
            var214 = false;
        }
        if (var214) {
            this.explode();
        }
        if (this.snapTimer >= 75.0) {
            this.explode();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.CeilTurret.__eclids;
    }

    @:generated public static function __anon_21598(pts: __ClosureCtx_8264, marks: Int, this_: Int): Void {
        var var4: LevelMap = ((switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level == null ? null : (switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level.map);
        var var38: Bool;
        if (var4.hasColl(marks, this_)) {
            if ((switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level != null) {
                var map2: LevelMap;
                map2 = (switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level.map;
            }
            var coordId2: Int = Const.coordId(marks, this_);
            var38 = !(switch (pts) { case __ClosureCtx_8264.Ctx(_, __param, _): __param; }).exists(coordId2);
        } else {
            var38 = false;
        }
        if (var38) {
            if ((switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level != null) {
                var map3: LevelMap;
                map3 = (switch (pts) { case __ClosureCtx_8264.Ctx(_, _, __param): __param; })._level.map;
            }
            var coordId3: Int = Const.coordId(marks, this_);
            (switch (pts) { case __ClosureCtx_8264.Ctx(_, __param, _): __param; }).set(coordId3, true);
            (switch (pts) { case __ClosureCtx_8264.Ctx(__param, _, _): __param; }).push(new tool.CPoint(marks, this_));
        }
    }
}
