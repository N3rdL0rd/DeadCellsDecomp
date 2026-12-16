// This file has been completely decompiled.
package en;

import level.LevelAudio.Event;
import level.LevelMap;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Boomerang extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.Boomerang);
    public static var __eclids: Array<Int> = [48102, 38538];

    public var ang: Float;
    public var comingBack: Bool;
    public var isPowerful: Bool;
    public var item: tool.InventItem;
    public var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var origin: tool.FPoint;
    public var maxDistCase: Float;
    public var backHits: Int;

    public function new(from: Entity, i: tool.InventItem, ang: Float) {
        var var16: String = "";
        var cdInst: tool.Cooldown.CdInst;
        this.backHits = 0;
        super(from._level, 0, 0);
        this.item = i;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam162):
                    var16 = enumParam162;
                case Active(enumParam163):
                    var16 = enumParam163;
                case Talisman(enumParam164):
                    var16 = enumParam164;
                case BagItem(enumParam165):
                    var16 = enumParam165;
                case __D_Passive:
                    var16 = null;
                case Consumable(enumParam166):
                    var16 = enumParam166;
                case PreciousLoot(enumParam167):
                    var16 = enumParam167;
                case Meta(enumParam168):
                    var16 = enumParam168;
                case Perk(enumParam169):
                    var16 = enumParam169;
                case Skin(enumParam170):
                    var16 = enumParam170;
                case Head(enumParam171):
                    var16 = enumParam171;
                case Aspect(enumParam172):
                    var16 = enumParam172;
                case BossRushStatueUnlock(enumParam173):
                    var16 = enumParam173;
            }
            i._itemData = dataItem.byId.get(var16);
        }
        this.inf = i._itemData;
        this.parent = from;
        var var78: Int = Std.int((from.brutalityTier + from.survivalTier + from.tacticTier) / 3.0);
        super.setBrutalityTier(var78);
        super.setSurvivalTier(var78);
        super.setTacticTier(var78);
        super.set_team(this.parent._team);
        this.ang = ang;
        this.comingBack = false;
        this.maxDistCase = cast(this.inf.props.range, Float);
        this.isPowerful = false;
        super.disableAllPhysics(true);
        this.frict = cast(this.inf.props.frict, Float);
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        var var88: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var88) {
            this.onDirChange(var88);
        }
        this.dir = var88;
        this.isAlwaysUpdated = true;
        super.setPosPixel(from.get_shootX(), from.get_shootY());
        this.origin = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var var19: Float = Math.cos(ang);
        var19 *= cast(this.inf.props.speed, Float);
        var19 *= 3.0;
        this.dx = var19;
        var19 = Math.sin(ang);
        var19 *= cast(this.inf.props.speed, Float);
        var19 *= 3.0;
        this.dy = var19;
        var cd2: tool.Cooldown = this.cd;
        var var116: Float = Math.ffloor(cast(this.inf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1400897536);
        if (get2 == null || !(var116 < get2.frames) || !false) {
            if (var116 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var116;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1400897536, var116);
                    cd2.fastCheck.set(1400897536, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_boomerang_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.4, null, null);
        e.holdWhile(function(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }, true, 0.2, null);
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                super.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "boomerang", 0.35, 0.65, Const.DP_FOREGROUND, null, null, null);
        super.set_easeSpritePos(true);
        this.updateSkin();
    }

    public function updateSkin(): Void {
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var61: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var63: LibGroup;
        var var66: FrameData;
        var pivot3: SpritePivot;
        var lib4: SpriteLib;
        var groupName4: String;
        var var146: LibGroup;
        var lib5: SpriteLib;
        var groupName5: String;
        var var151: LibGroup;
        var var154: FrameData;
        if (this.isPowerful) {
            var spr2: HSprite = this.spr;
            var var5: String = (Main.ME != null && Main.ME.options.noBlood == false && this.cd.fastCheck.exists(1000341504) ? "boomerangBloodPower" : "boomerangPower");
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var5 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
                }
                if (spr2.allocated && spr2.lib != null) {
                    spr2.lib.removeChild(spr2);
                }
                spr2.lib = null;
                if (spr2.allocated) {
                    spr2.lib.addChild(spr2);
                }
                if (spr2.pivot.isUndefined) {
                    pivot2 = spr2.pivot;
                    pivot2.centerFactorX = spr2.lib.defaultCenterX;
                    pivot2.centerFactorY = spr2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (var5 != null && var5 != spr2.groupName) {
                spr2.groupName = var5;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib3 = spr2.lib;
                groupName2 = spr2.groupName;
                if (groupName2 == null) {
                    var61 = lib3.currentGroup;
                } else {
                    var61 = lib3.groups.get(groupName2);
                }
                spr2.group = var61;
                lib2 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var63 = lib2.currentGroup;
                } else {
                    var63 = lib2.groups.get(groupName3);
                }
                if (var63 == null) {
                    var66 = null;
                } else {
                    var66 = var63.frames[0];
                }
                spr2.frameData = var66;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}(${0})';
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
                spr2.setFrame(0);
            } else {
                spr2.setEmptyTexture();
            }
        } else {
            var spr3: HSprite = this.spr;
            var var114: String = (Main.ME != null && Main.ME.options.noBlood == false && this.cd.fastCheck.exists(1000341504) ? "boomerangBlood" : "boomerang");
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (var114 == null) {
                    spr3.groupName = null;
                    spr3.group = null;
                    spr3.frameData = null;
                }
                if (spr3.allocated && spr3.lib != null) {
                    spr3.lib.removeChild(spr3);
                }
                spr3.lib = null;
                if (spr3.allocated) {
                    spr3.lib.addChild(spr3);
                }
                if (spr3.pivot.isUndefined) {
                    pivot3 = spr3.pivot;
                    pivot3.centerFactorX = spr3.lib.defaultCenterX;
                    pivot3.centerFactorY = spr3.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if (var114 != null && var114 != spr3.groupName) {
                spr3.groupName = var114;
            }
            if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null) {
                lib4 = spr3.lib;
                groupName4 = spr3.groupName;
                if (groupName4 == null) {
                    var146 = lib4.currentGroup;
                } else {
                    var146 = lib4.groups.get(groupName4);
                }
                spr3.group = var146;
                lib5 = spr3.lib;
                groupName5 = spr3.groupName;
                if (groupName5 == null) {
                    var151 = lib5.currentGroup;
                } else {
                    var151 = lib5.groups.get(groupName5);
                }
                if (var151 == null) {
                    var154 = null;
                } else {
                    var154 = var151.frames[0];
                }
                spr3.frameData = var154;
                if (spr3.frameData == null) {
                    throw 'Unknown frame: ${spr3.groupName}(${0})';
                }
                if (spr3.rawTile == null) {
                    spr3.rawTile = spr3.lib.pages[spr3.frameData.page].clone();
                } else {
                    spr3.rawTile.setTexture(spr3.lib.pages[spr3.frameData.page].innerTex);
                }
                if (spr3.lastPage != spr3.frameData.page && spr3.onPageChange != null) {
                    spr3.onPageChange();
                }
                spr3.lastPage = spr3.frameData.page;
                spr3.setFrame(0);
            } else {
                spr3.setEmptyTexture();
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        this.onDispose();
    }

    public override function onStep(): Void {
        super.onStep();
        var var2: LevelMap = this._level == null ? null : this._level.map;
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        var b: Bool = !(cx2 < 0 || cx2 >= var2.wid || cy2 < 0 || cy2 >= var2.hei || (var2.collisions[cx2 + cy2 * var2.wid] & 1) != 0);
        if (b) {
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            lastStablePt2.cx = this.cx;
            lastStablePt2.cy = this.cy;
        }
    }

    public override function onTouch(e: Entity): Void {
        var var17: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var92: Int;
        super.onTouch(e);
        if (this.cd.fastCheck.exists(956301312 | (e.__uid & 2097151)) || !e._targetable || !super.isOpponent(e)) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var37: Int = -1681915904 | (e.__uid & 2097151);
        var var38: Float = cast(this.inf.props.tick, Float) * this.cd.baseFps;
        if (cd2.fastCheck.exists(var37)) {
            var17 = true;
        } else {
            var var43: Float = Math.ffloor(var38 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(var37);
            if (get2 == null || !(var43 < get2.frames) || !false) {
                if (var43 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var43;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var37, var43);
                        cd2.fastCheck.set(var37, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var17 = false;
        }
        if (!var17 && this.onTouchTarget(e)) {
            var cd3: tool.Cooldown = this.cd;
            var var65: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1000341504);
            if (get3 == null || !(var65 < get3.frames) || !false) {
                if (var65 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var65;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1000341504, var65);
                        cd3.fastCheck.set(1000341504, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this.updateSkin();
            var parent2: Entity = this.parent;
            var var91: Float = this.backHits / cast(this.inf.props.count, Int);
            if (parent2 == null) {
                var92 = this.dir;
            } else {
                var92 = ((parent2.cx + parent2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.dx = -var92 * cast(this.inf.props.bump, Float) * (1.0 - (var91 < 0.0 ? 0.0 : (var91 > 1.0 ? 1.0 : var91))) * (0.8 + Math.random() * 0.19999999999999996);
            this.dy = Math.random() * 0.03 * (Std.random(2) * 2 - 1);
            if (this.comingBack) {
                this.backHits++;
            }
        }
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        this.retrieve();
    }

    public function retrieve(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var66: Bool;
        var var28: Bool;
        var kind2: tool.InventItemKind;
        var var26: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var33: Bool;
        var maxAmmo: Int;
        var var38: Int;
        var var37: Int;
        var cd2: tool.Cooldown = this.cd;
        var var45: Float = 99999.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1358954496)) {
            var9 = true;
        } else {
            var var48: Float = Math.ffloor(var45 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1358954496);
            if (get2 == null || !(var48 < get2.frames) || !false) {
                if (var48 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var48;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1358954496, var48);
                        cd2.fastCheck.set(1358954496, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9 && this.parent != null) {
            var parent2: Entity = this.parent;
            var66 = parent2.life > 0 && !parent2.destroyed;
        } else {
            var66 = false;
        }
        if (var66) {
            var item2: tool.InventItem = this.item;
            var var69: Int = item2.ammo + 1;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                var28 = false;
            } else {
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam129):
                        var26 = enumParam129;
                    case Active(enumParam130):
                        var26 = enumParam130;
                    case Talisman(enumParam131):
                        var26 = enumParam131;
                    case BagItem(enumParam132):
                        var26 = enumParam132;
                    case __D_Passive:
                        var26 = null;
                    case Consumable(enumParam133):
                        var26 = enumParam133;
                    case PreciousLoot(enumParam134):
                        var26 = enumParam134;
                    case Meta(enumParam135):
                        var26 = enumParam135;
                    case Perk(enumParam136):
                        var26 = enumParam136;
                    case Skin(enumParam137):
                        var26 = enumParam137;
                    case Head(enumParam138):
                        var26 = enumParam138;
                    case Aspect(enumParam139):
                        var26 = enumParam139;
                    case BossRushStatueUnlock(enumParam140):
                        var26 = enumParam140;
                }
                var28 = var26 != null;
            }
            if (var28) {
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind3 = item2.kind;
                    switch (kind3) {
                        case Weapon(enumParam141):
                            var26 = enumParam141;
                        case Active(enumParam142):
                            var26 = enumParam142;
                        case Talisman(enumParam143):
                            var26 = enumParam143;
                        case BagItem(enumParam144):
                            var26 = enumParam144;
                        case __D_Passive:
                            var26 = null;
                        case Consumable(enumParam145):
                            var26 = enumParam145;
                        case PreciousLoot(enumParam146):
                            var26 = enumParam146;
                        case Meta(enumParam147):
                            var26 = enumParam147;
                        case Perk(enumParam148):
                            var26 = enumParam148;
                        case Skin(enumParam149):
                            var26 = enumParam149;
                        case Head(enumParam150):
                            var26 = enumParam150;
                        case Aspect(enumParam151):
                            var26 = enumParam151;
                        case BossRushStatueUnlock(enumParam152):
                            var26 = enumParam152;
                    }
                    item2._itemData = dataItem.byId.get(var26);
                }
                var33 = item2._itemData.commonProps.ammo != null;
            } else {
                var33 = false;
            }
            if (var33) {
                maxAmmo = item2.getMaxAmmo();
                if (var69 < 0) {
                    var38 = 0;
                } else {
                    if (maxAmmo < var69) {
                        var38 = maxAmmo;
                    } else {
                        var38 = var69;
                    }
                }
                var37 = var38;
            } else {
                var37 = var69;
            }
            item2.ammo = var37;
            HUD.ME.updateAmmo(this.item);
        }
        this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.3, 9742526);
        super.destroy();
    }

    public function comeBack(causedByObstacle: Bool): Void {
        var var10: Bool;
        var var26: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var42: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        if (causedByObstacle) {
            var cd2: tool.Cooldown = this.cd;
            var var23: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1518338048)) {
                var10 = true;
            } else {
                var26 = Math.ffloor(var23 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1518338048);
                if (get2 == null || !(var26 < get2.frames) || !false) {
                    if (var26 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var26;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1518338048, var26);
                            cd2.fastCheck.set(1518338048, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var42 = !var10;
        } else {
            var42 = false;
        }
        if (var42) {
            this._level.fx.boomerangSparks(this, 16762368);
            this.onObstacle();
            this.dx = 0.0;
            this._level.fx.sparkBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 8106444);
            this.ang += 3.14 + (0.05 + Math.random() * 0.05) * (Std.random(2) * 2 - 1);
        }
        if (!this.comingBack) {
            this.comingBack = true;
            var cd3: tool.Cooldown = this.cd;
            var var91: Float = Math.ffloor(0.23 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1520435200);
            if (get3 == null || !(var91 < get3.frames) || !false) {
                if (var91 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var91;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1520435200, var91);
                        cd3.fastCheck.set(1520435200, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            this.ang += 3.14 + (0.2 + Math.random() * 0.09999999999999998) * (Std.random(2) * 2 - 1);
        }
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function postUpdate(): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        this.onPostUpdate();
        var spr2: HSprite = this.spr;
        var var24: Float = spr2.rotation + 0.25 * this.dir * super.get_tmod();
        spr2.posChanged = true;
        spr2.rotation = var24;
        var cd2: tool.Cooldown = this.cd;
        var var27: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1679818752)) {
            var12 = true;
        } else {
            var var33: Float = Math.ffloor(var27 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1679818752);
            if (get2 == null || !(var33 < get2.frames) || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1679818752, var33);
                        cd2.fastCheck.set(-1679818752, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            this._level.fx.tailBoomerang(this, this.isPowerful, (this.isPowerful ? 16755712 : 8166321));
        }
    }

    public override function fixedUpdate(): Void {
        var var53: Bool;
        var var8: Float;
        var var116: Float;
        var var29: LevelMap;
        var var37: Bool;
        var var41: Bool;
        var var240: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var256: Bool;
        var var33: LevelMap;
        var var283: Bool;
        var var48: Bool;
        var var296: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var316: Bool;
        var var353: Float;
        var var355: Float;
        var var365: Float;
        var var380: Float;
        var var386: Bool;
        if (this.parent != null) {
            var parent3: Entity = this.parent;
            var53 = !(parent3.life > 0 && !parent3.destroyed);
        } else {
            var53 = true;
        }
        if (var53) {
            super.destroy();
            return;
        }
        if (this.comingBack) {
            var parent4: Entity = this.parent;
            if (parent4 == null) {
                var8 = 0.0;
            } else {
                var8 = Math.atan2((parent4.cy + parent4.yr) * 24.0 - parent4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parent4.cx + parent4.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            var ang2: Float = this.ang;
            var var88: Float = var8;
            while (var88 < -3.141592653589793) {
                var88 += 6.283185307179586;
            }
            while (var88 > 3.141592653589793) {
                var88 -= 6.283185307179586;
            }
            var var95: Float = ang2;
            while (var95 < -3.141592653589793) {
                var95 += 6.283185307179586;
            }
            while (var95 > 3.141592653589793) {
                var95 -= 6.283185307179586;
            }
            var var101: Float = var88 - var95;
            while (var101 < -3.141592653589793) {
                var101 += 6.283185307179586;
            }
            while (var101 > 3.141592653589793) {
                var101 -= 6.283185307179586;
            }
            if ((var101 < 0.0 ? -var101 : var101) >= 1.57) {
                this.dx *= 0.85;
                this.dy *= 0.85;
            }
            var ang3: Float = this.ang;
            var parent2: Entity = this.parent;
            if (parent2 == null) {
                var116 = 0.0;
            } else {
                var116 = Math.atan2((parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parent2.cx + parent2.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            var ang4: Float = this.ang;
            var var149: Float = var116;
            while (var149 < -3.141592653589793) {
                var149 += 6.283185307179586;
            }
            while (var149 > 3.141592653589793) {
                var149 -= 6.283185307179586;
            }
            var var156: Float = ang4;
            while (var156 < -3.141592653589793) {
                var156 += 6.283185307179586;
            }
            while (var156 > 3.141592653589793) {
                var156 -= 6.283185307179586;
            }
            var var162: Float = var149 - var156;
            while (var162 < -3.141592653589793) {
                var162 += 6.283185307179586;
            }
            while (var162 > 3.141592653589793) {
                var162 -= 6.283185307179586;
            }
            this.ang = ang3 + var162 * cast(this.inf.props.ang, Float);
        } else {
            var origin2: tool.FPoint = this.origin;
            var x2: Float = origin2.x;
            var y2: Float = origin2.y;
            var var178: Float = (this.cx + this.xr) * 24.0;
            var var188: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var178 - x2) * (var178 - x2) + (var188 - y2) * (var188 - y2)) / 24.0 >= this.maxDistCase) {
                this.comeBack(false);
            }
        }
        if (this._level == null) {
            var29 = null;
        } else {
            var29 = this._level.map;
        }
        var var204: Int = this.cx + this.dir;
        var cy2: Int = this.cy;
        if (var204 < 0 || var204 >= var29.wid || cy2 < 0 || cy2 >= var29.hei || var29.collisions[var204 + cy2 * var29.wid] & 1 != 0) {
            var dx2: Float = this.dx;
            var37 = (dx2 > 0.0 ? 1 : (dx2 < 0.0 ? -1 : 0)) == this.dir;
        } else {
            var37 = false;
        }
        if (var37 && (this.dir == -1 && this.xr <= 0.6 || this.dir == 1 && this.xr >= 0.4)) {
            var cd2: tool.Cooldown = this.cd;
            var var233: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1677721600)) {
                var41 = true;
            } else {
                var240 = Math.ffloor(var233 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1677721600);
                if (get2 == null || !(var240 < get2.frames) || !false) {
                    if (var240 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var240;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1677721600, var240);
                            cd2.fastCheck.set(-1677721600, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var41 = false;
            }
            var256 = !var41;
        } else {
            var256 = false;
        }
        if (var256) {
            this.comeBack(true);
        }
        if (this._level == null) {
            var33 = null;
        } else {
            var33 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy3: Int = this.cy;
        if (cx2 < 0 || cx2 >= var33.wid || cy3 < 0 || cy3 >= var33.hei || var33.collisions[cx2 + cy3 * var33.wid] & 1 != 0) {
            var dx3: Float = this.dx;
            var283 = (dx3 > 0.0 ? 1 : (dx3 < 0.0 ? -1 : 0)) == this.dir;
        } else {
            var283 = false;
        }
        if (var283) {
            var cd3: tool.Cooldown = this.cd;
            var var288: Float = 99999.0 * this.cd.baseFps;
            if (cd3.fastCheck.exists(-1677721600)) {
                var48 = true;
            } else {
                var296 = Math.ffloor(var288 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(-1677721600);
                if (get3 == null || !(var296 < get3.frames) || !false) {
                    if (var296 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var296;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(-1677721600, var296);
                            cd3.fastCheck.set(-1677721600, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var48 = false;
            }
            var316 = !var48;
        } else {
            var316 = false;
        }
        if (var316) {
            this.comeBack(true);
        }
        this.dx += Math.cos(this.ang) * cast(this.inf.props.speed, Float) * (this.cd.fastCheck.exists(127926272) ? 0.5 : 1.0);
        this.dy += Math.sin(this.ang) * cast(this.inf.props.speed, Float) * (this.cd.fastCheck.exists(127926272) ? 0.5 : 1.0);
        super.fixedUpdate();
        if (!this.destroyed) {
            this.onFixedUpdate();
        }
        if (this.comingBack) {
            var parent5: Entity = this.parent;
            if (parent5 == null) {
                var353 = 99999.0;
            } else {
                if (parent5 == null) {
                    var355 = 99999.0;
                } else {
                    var365 = this.cx + this.xr - (parent5.cx + parent5.xr);
                    var380 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei);
                    var355 = var365 * var365 + var380 * var380;
                }
                var353 = Math.sqrt(var355);
            }
            var386 = var353 <= 0.6;
        } else {
            var386 = false;
        }
        if (var386) {
            this.retrieve();
        } else {
            if (!this.cd.fastCheck.exists(1400897536)) {
                this.retrieve();
            }
        }
    }

    public override function onDie(): Void {
        super.onDie();
        this.retrieve();
    }

    public override function getCLID(): Int {
        return en.Boomerang.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.backHits = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.Boomerang.__eclids;
    }

    public dynamic function onDispose(): Void {
    }

    public dynamic function onTouchTarget(e: Entity): Bool {
        return false;
    }

    public dynamic function onObstacle(): Void {
    }

    public dynamic function onPostUpdate(): Void {
    }

    public dynamic function onFixedUpdate(): Void {
    }
}
