// This file has been completely decompiled.
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.LightTip;
import ui.Pointer;
import ui.Saying;
import libs.Delayer;
import libs.RandDeck;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import shader.ColorMap;
import shader.DefLighted;
import shader.DirLighted;
import shader.Glitch;
import shader.GlowKey;
import shader.GradientHiLo;
import shader.Intengible;
import shader.NormalMap;
import shader.Outline;
import ui.Answering;
import ui.LifeBar;
import ui.PopDamage;
import ui.PopText;
import ui.Position;
import ui.StatusIcon;
import ui.Text;
import ui.Tooltip;
import ui.popd.PopDamageHotline;
import ui.popd.PopDamageSts;

enum __ClosureCtx_5117 {
    Ctx(arg0: Int, arg1: HSprite, arg2: Array<Dynamic>, arg3: Tween, arg4: Entity);
}

enum __ClosureCtx_5119 {
    Ctx(arg0: HSprite, arg1: Entity);
}

typedef Affect = { var a: Int; var t: Float; var uniqId: Int; var val: Float; };

class Entity implements hxbit.Serializable implements tool.EntityHelper {
    public static var maxAffects: Int = (__anon_37941)();
    public static var str_fatalFallDmg: String = "fatalFallDmg";
    public static var __eclids: Array<Int> = [38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(Entity);

    public var spr: HSprite;
    public var gameplayLabel: Text;
    public var lastSay: Saying;
    public var lastAnswer: Answering;
    public var cachedLights: Array<tool.EntityLight>;
    public var colorMatrix: h3d.Matrix;
    public var spriteClones: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
    public var iceClones: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
    public var necromancyClones: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
    public var rockClones: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
    public var curLayer: Int;
    public var lifeBar: LifeBar;
    public var lifeBarAbove: Bool;
    public var nrmShader: NormalMap;
    public var glitchShader: Glitch;
    public var intengibleShader: Intengible;
    public var outlineShader: Outline;
    public var outlineColor: Int;
    public var outlineDummy: HSprite;
    public var speechSfxDeck: RandDeck;
    public var cd: tool.Cooldown;
    public var delayer: Delayer;
    public var tw: Tweenie;
    public var initDone: Bool;
    public var lastUniqId: Int;
    public var _level: pr.Level;
    public var cx: Int;
    public var cy: Int;
    public var xr: Float;
    public var yr: Float;
    public var dx: Float;
    public var dy: Float;
    public var bdx: Float;
    public var bdy: Float;
    public var maxStep: Float;
    public var recoilX: Float;
    public var hitDistort: Float;
    public var sprScaleX: Float;
    public var sprScaleY: Float;
    public var sprAlpha: Float;
    public var invisibilityAlpha: Float;
    public var frict: Float;
    public var tempFrict: Float;
    public var bumpFrict: Float;
    public var tempBumpFrict: Float;
    public var gravityFrict: Float;
    public var circularRepel: Float;
    public var dir: Int;
    public var hei: Float;
    public var radius: Float;
    public var useRectHitbox: Bool;
    public var life: Int;
    public var oldLife: Int;
    public var maxLife: Int;
    public var bonusLife: Int;
    public var dmgSoftCapMin: Float;
    public var dmgSoftCapMax: Float;
    public var visible: Bool;
    public var detectsWater: Bool;
    public var dontStopBullets: Bool;
    public var powerDistMul: Float;
    public var tacticTier: Int;
    public var brutalityTier: Int;
    public var survivalTier: Int;
    public var diffLayer: Int;
    public var isAlwaysUpdated: Bool;
    public var onScreenPadding: Int;
    public var bumpResistance: Float;
    public var baseWeight: Float;
    public var collisionMode: CollisionMode;
    public var hasEntityTouchChecks: Bool;
    public var affects: Array<Array<Affect>>;
    public var customStatuses: Array<String>;
    public var affectResists: Array<Float>;
    public var icons: Array<StatusIcon>;
    public var attackSource: tool.atk.AttackSource;
    public var attackTarget: tool.atk.AttackTarget;
    public var ignoreCeilingUntil: Int;
    public var ignoreOnTouchCeilYr: Bool;
    public var ignoreGround: { var cx: Int; var untilY: Int; };
    public var fallStartY: Float;
    public var activationPriority: Float;
    public var needsLongPress: Bool;
    public var frameCountThresholdForOutOfGame: Int;
    public var isOnScreen: Bool;
    public var isOutOfGame: Bool;
    public var onScreenRecent: Float;
    public var damageSprOverride: HSprite;
    public var easeSpritePos: Bool;
    public var gravity: Float;
    public var hasGravity: Bool;
    public var destroyed: Bool;
    public var lastRoomId: Int;
    public var _pfCache: Platform;
    public var lastPf: Platform;
    public var diminishingReturns: Array<Int>;
    public var diminishingReturnsTimers: Array<Float>;
    public var largeTip: Tooltip;
    public var lightTip: LightTip;
    public var isObstructingTrap: Bool;
    public var lastAtkData: tool.atk.AttackData;
    public var receivedAffixes: Array<{ var k: String; var t: Float; }>;
    public var lastHitHero: en.Hero;
    public var lastStablePt: tool.CPoint;
    public var permanentLT: LightTip;
    public var pText: Text;
    public var lastTail: { var tailTime: Float; var tailX: Float; var tailY: Float; };
    public var lastWaterY: Float;
    public var _team: tool.Team;
    public var _targetable: Bool;
    public var ignoreDetection: Bool;
    public var lastOutOfGame: Bool;
    public var permanentAffects: Bool;
    public var ignoreSlopes: Bool;
    public var colLayer: Int;
    public var isFreeze: Bool;
    public var onSprAlphaChanged: ((Float, Float) -> Void);
    public var hasRepelling: Bool;
    public var parent: Entity;
    public var onDirChange: ((Int) -> Void);
    public var dmgIdx: Int;
    public var textIdx: Int;
    public var onDieDone: Bool;
    public var lastSprX: Float;
    public var lastSprY: Float;
    public var __uid: Int;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        var var115: Int = hxbit.Serializer.SEQ << 24;
        var var118: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var118;
        this.__uid = var115 | var118;
        this.lastSprY = 0.0;
        this.lastSprX = 0.0;
        this.onDieDone = false;
        this.textIdx = 0;
        this.dmgIdx = 0;
        this.onDirChange = null;
        this.hasRepelling = true;
        this.isFreeze = false;
        this.ignoreSlopes = false;
        this.permanentAffects = false;
        this.lastOutOfGame = false;
        this.ignoreDetection = false;
        this.isObstructingTrap = false;
        this.onScreenRecent = 0.0;
        this.frameCountThresholdForOutOfGame = 120;
        this.ignoreOnTouchCeilYr = false;
        this.ignoreCeilingUntil = 99999;
        this.maxStep = 0.5;
        this.initDone = false;
        this.outlineColor = -16777216;
        this.setPosCase(x, y, null, null);
        this.set_level(lvl);
        var diminishingFactorsCount: Int = 77;
        var var90: Array<Int> = ([] : Array<Int>);
        if (diminishingFactorsCount > 0) {
            var90[diminishingFactorsCount - 1] = cast(null, Int);
        }
        this.diminishingReturns = var90;
        var var96: Array<Float> = ([] : Array<Float>);
        if (diminishingFactorsCount > 0) {
            var96[diminishingFactorsCount - 1] = cast(null, Float);
        }
        this.diminishingReturnsTimers = var96;
        var entityMaxAffects: Int = Entity.maxAffects;
        var var99: Array<Array<Affect>> = [];
        if (entityMaxAffects > 0) {
            var99[entityMaxAffects - 1] = cast null;
        }
        this.affects = var99;
        var var168: Int = 0;
        var i: Int;
        while (var168 < Entity.maxAffects) {
            i = var168;
            var168++;
            var affects2: Array<Array<Affect>> = this.affects;
            var var173: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }> = ([] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>);
            affects2[i] = var173;
        }
        var entityMaxAffects2: Int = Entity.maxAffects;
        var var97: Array<Float> = ([] : Array<Float>);
        if (entityMaxAffects2 > 0) {
            var97[entityMaxAffects2 - 1] = cast(null, Float);
        }
        this.affectResists = var97;
        var var190: Int = 0;
        while (var190 < Entity.maxAffects) {
            i = var190;
            var190++;
            this.affectResists[i] = 0.0;
        }
        this.customStatuses = ([] : Array<String>);
        this.receivedAffixes = ([] : Array<{ var k: String; var t: Float; }>);
        this.isAlwaysUpdated = false;
        this.lastUniqId = 0;
        this.onScreenPadding = 100;
        this.setBrutalityTier(1);
        this.setSurvivalTier(1);
        this.setTacticTier(1);
        this.hasEntityTouchChecks = true;
        this.lastWaterY = 0.0;
        this.recoilX = 0.0;
        this.sprScaleX = this.sprScaleY = 1.0;
        this.set_sprAlpha(1.0);
        this.invisibilityAlpha = 1.0;
        this.hitDistort = 0.0;
        this.detectsWater = true;
        this.dontStopBullets = false;
        this.bumpResistance = 0.0;
        this.collisionMode = CollisionMode.Normal;
        this.fallStartY = 99999.0;
        this.dx = this.dy = this.bdx = this.bdy = 0.0;
        this.hasGravity = true;
        this.gravity = 0.065;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
        this.hei = 24.0;
        this.radius = 9.600000000000001;
        this.useRectHitbox = false;
        this.baseWeight = 1.0;
        this.visible = true;
        this.initLife(1.0, null);
        this.bonusLife = 0;
        this.frict = 0.3;
        this.tempFrict = -1.0;
        this.bumpFrict = 0.82;
        this.tempBumpFrict = -1.0;
        this.gravityFrict = 0.9;
        this.circularRepel = 0.4;
        this.lastStablePt = new tool.CPoint(this.cx, this.cy);
        this.activationPriority = 0.0;
        this.needsLongPress = false;
        this.powerDistMul = 1.0;
        this.diffLayer = 0;
        this.dmgSoftCapMin = this.dmgSoftCapMax = -1.0;
        this.lastTail = { tailX: 0.0, tailY: 0.0, tailTime: 0.0 };
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        this.colLayer = 1073741824;
    }

    public static function isObstructed(level_: pr.Level, cx: Int, cy: Int, except: Entity): Bool {
        for (e in level_.entities) {
            if (e.isObstructingTrap && e.cx == cx && e.cy == cy && (except == null || except != e)) {
                return true;
            }
        }
        return false;
    }

    public function get_tmod(): Float {
        return pr.Game.ME.tmod;
    }

    public function get_headX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public function get_headY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei;
    }

    public function get_targetSprPosX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0;
    }

    public function get_globalSprX(): Float {
        var var1: Float;
        if (this.spr != null) {
            var1 = this.spr.x;
        } else {
            var1 = (this.cx + this.xr) * 24.0;
        }
        return var1 * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public function get_globalSprY(): Float {
        var var1: Float;
        if (this.spr != null) {
            var1 = this.spr.y;
        } else {
            var1 = (this.cy + this.yr) * 24.0;
        }
        return var1 * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0 + this.dir * 10;
    }

    public function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - (this.affects[0].length > 0 ? 23 : 30);
    }

    public function get_interactX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public function get_interactY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public function get_globalUiX(): Float {
        var var1: Float;
        if (this.spr != null) {
            var1 = this.spr.x;
        } else {
            var1 = (this.cx + this.xr) * 24.0;
        }
        return var1 * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public function get_globalUiY(): Float {
        var var1: Float;
        if (this.spr != null) {
            var1 = this.spr.y;
        } else {
            var1 = (this.cy + this.yr) * 24.0;
        }
        return var1 * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public function set_team(t: tool.Team): tool.Team {
        if (t != this._team && this._targetable && !this.isInQuadTree()) {
            if (this._team != null) {
                this._team.removeMember(this);
            }
            if (t != null) {
                t.addMember(this);
            }
        }
        this._team = t;
        return t;
    }

    public function set_targetable(b: Bool): Bool {
        if (b != this._targetable && this._team != null && !this.isInQuadTree()) {
            if (b) {
                this._team.addMember(this);
            } else {
                this._team.removeMember(this);
            }
        }
        this._targetable = b;
        return b;
    }

    public function isOpponent(e: Entity): Bool {
        return this._team != null && this._team.opposingTeams.indexOf(e._team, null) >= 0;
    }

    public function setBrutalityTier(v: Int): Void {
        this.brutalityTier = v;
    }

    public function setSurvivalTier(v: Int): Void {
        this.survivalTier = v;
    }

    public function setTacticTier(v: Int): Void {
        this.tacticTier = v;
    }

    public function getRelevantTierFor(i: tool.InventItem): Int {
        var var8: String = "";
        var brutalityTier2: Int;
        var tacticTier2: Int;
        var var15: Int;
        var survivalTier2: Int;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var iKind4: tool.InventItemKind;
        var tierValueFromTierId: Int;
        var tierValueFromTierId2: Int;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam124):
                    var8 = enumParam124;
                case Active(enumParam125):
                    var8 = enumParam125;
                case Talisman(enumParam126):
                    var8 = enumParam126;
                case BagItem(enumParam127):
                    var8 = enumParam127;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam128):
                    var8 = enumParam128;
                case PreciousLoot(enumParam129):
                    var8 = enumParam129;
                case Meta(enumParam130):
                    var8 = enumParam130;
                case Perk(enumParam131):
                    var8 = enumParam131;
                case Skin(enumParam132):
                    var8 = enumParam132;
                case Head(enumParam133):
                    var8 = enumParam133;
                case Aspect(enumParam134):
                    var8 = enumParam134;
                case BossRushStatueUnlock(enumParam135):
                    var8 = enumParam135;
            }
            i._itemData = dataItem.byId.get(var8);
        }
        if (i._itemData.group == 12) {
            var iKind2: tool.InventItemKind = i.kind;
            switch (iKind2) {
                case Weapon(enumParam136):
                    var8 = enumParam136;
                case Active(enumParam137):
                    var8 = enumParam137;
                case Talisman(enumParam138):
                    var8 = enumParam138;
                case BagItem(enumParam139):
                    var8 = enumParam139;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam140):
                    var8 = enumParam140;
                case PreciousLoot(enumParam141):
                    var8 = enumParam141;
                case Meta(enumParam142):
                    var8 = enumParam142;
                case Perk(enumParam143):
                    var8 = enumParam143;
                case Skin(enumParam144):
                    var8 = enumParam144;
                case Head(enumParam145):
                    var8 = enumParam145;
                case Aspect(enumParam146):
                    var8 = enumParam146;
                case BossRushStatueUnlock(enumParam147):
                    var8 = enumParam147;
            }
            return this.getRelevantPerkTier(var8);
        }
        if (i._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind3: tool.InventItemKind = i.kind;
            switch (iKind3) {
                case Weapon(enumParam148):
                    var8 = enumParam148;
                case Active(enumParam149):
                    var8 = enumParam149;
                case Talisman(enumParam150):
                    var8 = enumParam150;
                case BagItem(enumParam151):
                    var8 = enumParam151;
                case __D_Passive:
                    var8 = null;
                case Consumable(enumParam152):
                    var8 = enumParam152;
                case PreciousLoot(enumParam153):
                    var8 = enumParam153;
                case Meta(enumParam154):
                    var8 = enumParam154;
                case Perk(enumParam155):
                    var8 = enumParam155;
                case Skin(enumParam156):
                    var8 = enumParam156;
                case Head(enumParam157):
                    var8 = enumParam157;
                case Aspect(enumParam158):
                    var8 = enumParam158;
                case BossRushStatueUnlock(enumParam159):
                    var8 = enumParam159;
            }
            i._itemData = dataItem2.byId.get(var8);
        }
        if (i._itemData.group == 7) {
            return Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        }
        if (!i.isSmallHealing() && !i.isLargeHealing()) {
            if (i.hasAffix("Colorless")) {
                brutalityTier2 = this.brutalityTier;
                tacticTier2 = this.tacticTier;
                if (tacticTier2 < brutalityTier2) {
                    var15 = brutalityTier2;
                } else {
                    var15 = tacticTier2;
                }
                survivalTier2 = this.survivalTier;
                return (survivalTier2 < var15 ? var15 : survivalTier2);
            }
            if (i._itemData == null) {
                dataItem3 = Data.item;
                iKind4 = i.kind;
                switch (iKind4) {
                    case Weapon(enumParam160):
                        var8 = enumParam160;
                    case Active(enumParam161):
                        var8 = enumParam161;
                    case Talisman(enumParam162):
                        var8 = enumParam162;
                    case BagItem(enumParam163):
                        var8 = enumParam163;
                    case __D_Passive:
                        var8 = null;
                    case Consumable(enumParam164):
                        var8 = enumParam164;
                    case PreciousLoot(enumParam165):
                        var8 = enumParam165;
                    case Meta(enumParam166):
                        var8 = enumParam166;
                    case Perk(enumParam167):
                        var8 = enumParam167;
                    case Skin(enumParam168):
                        var8 = enumParam168;
                    case Head(enumParam169):
                        var8 = enumParam169;
                    case Aspect(enumParam170):
                        var8 = enumParam170;
                    case BossRushStatueUnlock(enumParam171):
                        var8 = enumParam171;
                }
                i._itemData = dataItem3.byId.get(var8);
            }
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = i._itemData;
            if (inf.tier1 == null) {
                return 1;
            }
            if (inf.tier2 == null) {
                return this.getTierValueFromTierId(inf.tier1);
            }
            tierValueFromTierId = this.getTierValueFromTierId(inf.tier1);
            tierValueFromTierId2 = this.getTierValueFromTierId(inf.tier2);
            return (tierValueFromTierId2 < tierValueFromTierId ? tierValueFromTierId : tierValueFromTierId2);
        } else {
            return Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
        }
    }

    public function getRelevantPerkTier(k: String): Int {
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(k);
        if (inf.tier1 == null && inf.tier2 == null) {
            var brutalityTier2: Int = this.brutalityTier;
            var survivalTier2: Int = this.survivalTier;
            var tacticTier2: Int = this.tacticTier;
            var var11: Int;
            if (tacticTier2 < survivalTier2) {
                var11 = survivalTier2;
            } else {
                var11 = tacticTier2;
            }
            return (var11 < brutalityTier2 ? brutalityTier2 : var11);
        }
        if (inf.tier1 != null && inf.tier2 == null) {
            return this.getTierValueFromTierId(inf.tier1);
        }
        if (inf.tier1 == null && inf.tier2 != null) {
            return this.getTierValueFromTierId(inf.tier2);
        }
        var tierValueFromTierId: Int = this.getTierValueFromTierId(inf.tier1);
        var tierValueFromTierId2: Int = this.getTierValueFromTierId(inf.tier2);
        return (tierValueFromTierId2 < tierValueFromTierId ? tierValueFromTierId : tierValueFromTierId2);
    }

    public function getTierValueFromTierId(tierId: String): Int {
        if (tierId == null) {
            return 1;
        }
        switch (tierId) {
            case "Brutality":
                return this.brutalityTier;
            case "Survival":
                return this.survivalTier;
            case "Tactic":
                return this.tacticTier;
            default:
                return 0;
        }
    }

    public function set_sprAlpha(v: Float): Float {
        var newVal: Float = (v < 0.0 ? 0.0 : (v > 1.0 ? 1.0 : v));
        if (this.onSprAlphaChanged != null) {
            this.onSprAlphaChanged(this.sprAlpha, newVal);
        }
        this.sprAlpha = newVal;
        return newVal;
    }

    public function createAttackSource(): Void {
        this.attackSource = new tool.atk.AttackSource.AttackSourceImpl(this);
    }

    public function createAttackTarget(): Void {
        this.attackTarget = new tool.atk.AttackTargetImpl(this);
    }

    public function canUpdate(): Bool {
        if (!this.isAlwaysUpdated) {
            if (!this.isOutOfGame) {
                return !this.isFreeze;
            }
            return false;
        }
        return true;
    }

    public function removeAllLights(immediatly: Bool): Void {
        if (this.cachedLights == null) {
            return;
        }
        if (immediatly) {
            while (this.cachedLights.length > 0) {
                this.cachedLights[0].dispose();
            }
        } else {
            for (l in this.cachedLights) {
                l.killed = true;
            }
        }
        this.cachedLights = null;
    }

    public function createLight(c: Int, intensity: Null<Float> = 1.0, radiusCase: Null<Float> = 5.0, decayStart: Null<Float> = 0.6): tool.EntityLight {
        var l: tool.EntityLight = new tool.EntityLight(this._level, this, null, c);
        l.invalidateDebug = true;
        l.l.set_range(cast(radiusCase, Float) * 24.0);
        var var21: Float = cast(intensity, Float);
        l.invalidateDebug = true;
        l.l.shader.intensity__ = var21 * l.globalAlpha;
        l.intensity = var21;
        l.invalidateDebug = true;
        l.l.shader.decayStart__ = cast(decayStart, Float);
        return l;
    }

    public function createConfLight(conf: String): tool.EntityLight {
        return new tool.EntityLight(this._level, this, conf, null);
    }

    public function registerLight(l: tool.EntityLight): Void {
        if (this.cachedLights == null) {
            this.cachedLights = [l];
        } else {
            this.cachedLights.push(l);
        }
    }

    public function unregisterLight(l: tool.EntityLight): Void {
        if (this.cachedLights != null) {
            this.cachedLights.remove(l);
        }
    }

    public function setSpriteParent(parent: h2d.Object<Dynamic>): Void {
        if (this.spr != null) {
            parent.addChild(this.spr);
        }
    }

    public function shouldSave(): Bool {
        return true;
    }

    public function isInQuadTree(): Bool {
        return false;
    }

    public function isBreakableByHero(): Bool {
        return false;
    }

    public function preDeserialize(): Void {
    }

    public function onReload(): Void {
        if (this.cd != null) {
            this.cd.init(this.onCooldownEnd);
        }
        this.init();
    }

    public function postDeserialize(): Void {
    }

    public function prepareSave(): Bool {
        return true;
    }

    public function init(): Void {
        this.delayer = new Delayer(60.0);
        this.tw = new Tweenie(60.0);
        this.createAttackSource();
        this.createAttackTarget();
        this.initGfx();
        this.initClonesGfx();
        if (this._level != null && this._level.minimap != null && !this._level.minimap.destroyed) {
            this.minimapTracking();
        }
        this.initDone = true;
        this.isOnScreen = false;
        this.isOutOfGame = true;
        if (this.isInQuadTree()) {
            this._level.qTree.tryInsert(this.cx, this.cy, this);
        }
    }

    public function postCreate(): Void {
    }

    public function initGfx(): Void {
        this.icons = ([] : Array<StatusIcon>);
        this.set_easeSpritePos(false);
        this.lastTail = { tailX: 0.0, tailY: 0.0, tailTime: Sys.time() - 99.0 };
        this.curLayer = Const.DP_ROOM_MAIN;
        this.updateLastSprPos();
        if (this.easeSpritePos && this.spr != null) {
            var spr2: HSprite = this.spr;
            var targetSprPosX: Float = this.get_targetSprPosX();
            var targetSprPosY: Float = this.get_targetSprPosY();
            spr2.posChanged = true;
            spr2.x = targetSprPosX;
            spr2.posChanged = true;
            spr2.y = targetSprPosY;
        }
        this.refreshIcons();
    }

    public function initClonesGfx(): Void {
        if (this.spr == null) {
            return;
        }
        if (this.affects[124].length > 0) {
            this.initIceClones();
            for (c in this.iceClones) {
                c.e.set_visible(true);
            }
        }
        if (this.affects[79].length > 0) {
            this.initNecromancyClones();
            for (c in this.necromancyClones) {
                c.e.set_visible(true);
            }
        }
        if (this.affects[46].length > 0) {
            this.initRockClones();
            for (c in this.rockClones) {
                c.e.set_visible(true);
            }
        }
    }

    public function setColorMap(model: String, skin: String, sspr: HSprite): Void {
        if (sspr == null) {
            sspr = this.spr;
        }
        var map: h3d.mat.Texture = Assets.getColorMap(model, skin);
        if (map != null) {
            var colorMapShader: ColorMap = (cast sspr.getShader(ColorMap) : ColorMap);
            if (colorMapShader == null) {
                colorMapShader = new ColorMap(null);
                (cast sspr.addShader(colorMapShader) : ColorMap);
            }
            colorMapShader.map__ = map;
        }
    }

    public function minimapTracking(): Void {
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == Entity.str_fatalFallDmg) {
            this.onFatalFallDamage();
        } else {
            if (k == "stopIntengible") {
                this.setIntengible(false, null);
            } else {
                if (k == "circCollIgnore") {
                    this.hasRepelling = true;
                }
            }
        }
    }

    public function set_level(lvl: pr.Level): pr.Level {
        if (lvl == this._level) {
            return this._level;
        }
        if (this._level != null) {
            this._level.unregisterEntity(this);
            this._level = null;
        }
        if (lvl != null) {
            lvl.registerEntity(this);
        }
        this._level = lvl;
        return lvl;
    }

    public function inSanctuaryRoom(observer: en.Mob): Bool {
        if (observer != null && (observer.elite || Std.is(observer, en.mob.EliteSideKick))) {
            return false;
        }
        var var4: Room;
        if (this._level == null) {
            var4 = null;
        } else {
            var var6: LevelMap;
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var4 = var6.getRoomAt(this.cx, this.cy);
        }
        if (var4 != null) {
            var var15: Room;
            if (this._level == null) {
                var15 = null;
            } else {
                var var17: LevelMap;
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var15 = var17.getRoomAt(this.cx, this.cy);
            }
            if (var15.rType != null) {
                var var22: Room;
                if (this._level == null) {
                    var22 = null;
                } else {
                    var var24: LevelMap;
                    if (this._level == null) {
                        var24 = null;
                    } else {
                        var24 = this._level.map;
                    }
                    var22 = var24.getRoomAt(this.cx, this.cy);
                }
                return var22.isSanctuary();
            }
        }
        return false;
    }

    public function onPlatformParse(): Void {
    }

    public function colorize(c: Int, ratio: Null<Float> = 1.0): Void {
        var var4: Null<Float> = ratio;
        var var6: Null<Float> = null;
        if (ratio == null) {
            var4 = 1.0;
        }
        if (null == null) {
            var6 = 1.0 - cast(var4, Float);
        }
        var var34: Float = cast(var4, Float) * (c >>> 16 & 255) / 255.0;
        var var38: Float = cast(var4, Float) * (c >>> 8 & 255) / 255.0;
        var var42: Float = cast(var4, Float) * (c & 255) / 255.0;
        var var15: Array<Float> = [cast(var6, Float) + var34, var38, var42, 0.0, var34, cast(var6, Float) + var38, var42, 0.0, var34, var38, cast(var6, Float) + var42, 0.0, 0.0, 0.0, 0.0, 1.0];
        this.spr.set_colorMatrix((this.colorMatrix = h3d.Matrix.L(var15)));
    }

    public function uncolorize(): Void {
        this.spr.set_colorMatrix(null);
        this.colorMatrix = null;
    }

    public function setGlowColor(inner: Int, outer: Null<Int>, power: Null<Float>, sprite: HSprite): Void {
        if (sprite == null) {
            sprite = this.spr;
        }
        var var8: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var8[0] = cast { inner: inner, outer: outer, power: power };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var8);
        var glowShader: GlowKey = tool.DrawableExtender.getOrCreateShader_shader_GlowKey(sprite, GlowKey);
        glowShader.setGlowDatas(colorsData);
    }

    public function setGlowData(index: Int, glowData: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }, sprite: HSprite): Void {
        if (sprite == null) {
            sprite = this.spr;
        }
        var glowShader: GlowKey = tool.DrawableExtender.getOrCreateShader_shader_GlowKey(sprite, GlowKey);
        glowShader.setGlowData(index, glowData);
    }

    public function setGlowDatas(colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>, sprite: HSprite): Void {
        if (sprite == null) {
            sprite = this.spr;
        }
        var glowShader: GlowKey = tool.DrawableExtender.getOrCreateShader_shader_GlowKey(sprite, GlowKey);
        glowShader.setGlowDatas(colorsData);
    }

    public function setNormal(sspr: HSprite, nrmTex: h3d.mat.Texture, depth: Null<Float>, layerConf: String): Void {
        if (depth == null) {
            (cast sspr.addShader(new DirLighted()) : DirLighted);
        } else {
            (cast sspr.addShader(new DefLighted(depth)) : DefLighted);
        }
        if (nrmTex != null) {
            (cast sspr.addShader(new NormalMap(nrmTex)) : NormalMap);
        }
        if (layerConf != null) {
            this._level.lDisp.applyLayerConf(sspr, layerConf);
        }
        sspr.blendMode = h2d.BlendMode.None;
    }

    public function setGlitch(enable: Bool): Void {
        if (this.spr == null) {
            return;
        }
        if (!enable) {
            var s: Glitch = (cast this.spr.getShader(Glitch) : Glitch);
            if (s != null) {
                this.spr.removeShader(s);
            }
        } else {
            if (this.glitchShader == null) {
                var noiseTex: h3d.mat.Texture;
                noiseTex = (cast hxd.Res.get_loader().loadCache("rgbNoise.png", hxd.res.Image) : hxd.res.Image).toTexture();
                noiseTex.set_wrap(h3d.mat.Wrap.Repeat);
                noiseTex.set_filter(h3d.mat.Filter.Nearest);
                var spr2: HSprite;
                spr2 = this.spr;
                var var27: h2d.col.IPoint;
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
                    var frameData2: FrameData;
                    frameData2 = spr2.frameData;
                    spr2.rawTile.setPosition(frameData2.x, frameData2.y);
                    spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
                    var realX2: Float;
                    realX2 = frameData2.realX;
                    var realY2: Float;
                    realY2 = frameData2.realY;
                    var realWid2: Float;
                    realWid2 = frameData2.realWid;
                    var realHei2: Float;
                    realHei2 = frameData2.realHei;
                    var27 = new h2d.col.IPoint();
                    if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                        var27.x = -Std.int(spr2.pivot.coordX + realX2);
                        var27.y = -Std.int(spr2.pivot.coordY + realY2);
                    } else {
                        if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                            var27.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                            var27.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                        }
                    }
                } else {
                    var rawTileWidth: Float;
                    rawTileWidth = spr2.rawTile.width;
                    var rawTileHeight: Float;
                    rawTileHeight = spr2.rawTile.height;
                    var27 = new h2d.col.IPoint();
                    if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                        var27.x = -Std.int(spr2.pivot.coordX);
                        var27.y = -Std.int(spr2.pivot.coordY);
                    } else {
                        if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                            var27.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                            var27.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                        }
                    }
                }
                spr2.rawTile.dx = var27.x;
                spr2.rawTile.dy = var27.y;
                this.glitchShader = new Glitch(spr2.rawTile.innerTex, noiseTex);
                (cast this.spr.addShader(this.glitchShader) : Glitch);
            }
        }
    }

    public function setIntengible(enable: Bool, forS: Null<Float>): Void {
        if (this.spr == null) {
            return;
        }
        if (!enable) {
            var s: Intengible = (cast this.spr.getShader(Intengible) : Intengible);
            if (s != null) {
                this.spr.removeShader(s);
            }
            this.intengibleShader = null;
        } else {
            if (this.intengibleShader == null) {
                var noiseTex: h3d.mat.Texture;
                noiseTex = (cast hxd.Res.get_loader().loadCache("shaderBlackWhitex1000.png", hxd.res.Image) : hxd.res.Image).toTexture();
                noiseTex.set_wrap(h3d.mat.Wrap.Repeat);
                noiseTex.set_filter(h3d.mat.Filter.Nearest);
                if (forS != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var var37: Float;
                    var37 = Math.ffloor(cast(forS, Float) * this.cd.baseFps * 1000.0) / 1000.0;
                    var get2: tool.Cooldown.CdInst;
                    get2 = cd2.fastCheck.get(41943040);
                    if (get2 != null && var37 < get2.frames && false) {
                    } else {
                        if (var37 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var37;
                            } else {
                                var cdInst: tool.Cooldown.CdInst;
                                cdInst = new tool.Cooldown.CdInst(41943040, var37);
                                cd2.fastCheck.set(41943040, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                }
                this.intengibleShader = new Intengible(noiseTex);
                (cast this.spr.addShader(this.intengibleShader) : Intengible);
            }
        }
    }

    public function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        var var11: Int;
        if (layer == null) {
            var11 = Const.DP_ROOM_MAIN;
        } else {
            var11 = cast(layer, Int);
        }
        this.curLayer = var11;
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            if (spr2 != null && spr2.parent != null) {
                spr2.parent.removeChild(spr2);
            }
        }
        this.spr = new HSprite(lib, group, 0, null);
        this.nrmShader = null;
        if (cast(lighted, Bool)) {
            if (depth == null) {
                (cast this.spr.addShader(new DirLighted()) : DirLighted);
            } else {
                (cast this.spr.addShader(new DefLighted(depth)) : DefLighted);
                this.spr.blendMode = h2d.BlendMode.None;
            }
            if (nrmTex != null) {
                this.nrmShader = new NormalMap(nrmTex);
                (cast this.spr.addShader(this.nrmShader) : NormalMap);
            }
        }
        this._level.scroller.addChildAt(this.spr, this.curLayer);
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = cast(xr, Float);
        sprPivot.centerFactorY = cast(yr, Float);
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.spr.onAnimManAlloc = (a) -> a.genSpeed = 0.5;
        var spr3: HSprite = this.spr;
        var targetSprPosX: Float = this.get_targetSprPosX();
        var targetSprPosY: Float = this.get_targetSprPosY();
        spr3.posChanged = true;
        spr3.x = targetSprPosX;
        spr3.posChanged = true;
        spr3.y = targetSprPosY;
        if (this.spr.lib.pages.length > 1) {
            this.spr.onPageChange = this.onSprPageChange;
        }
        this.spr.onFrameChange = this.onSprFrameChange;
        this.spr.onFrameChange();
    }

    public function enableOutline(): Void {
        this.disableOutline();
        var curPage: Int;
        if (this.spr.frameData != null) {
            curPage = this.spr.frameData.page;
        } else {
            curPage = 0;
        }
        var curTex: h3d.mat.Texture = this.spr.lib.pages[curPage].innerTex;
        this.outlineShader = new Outline(curTex, this.outlineColor);
        (cast this.spr.addShader(this.outlineShader) : Outline);
    }

    public function disableOutline(): Void {
        if (this.outlineShader != null) {
            if (this.outlineDummy != null) {
                var outlineDummy2: HSprite;
                outlineDummy2 = this.outlineDummy;
                if (outlineDummy2 != null && outlineDummy2.parent != null) {
                    outlineDummy2.parent.removeChild(outlineDummy2);
                }
                this.outlineDummy = null;
            } else {
                this.spr.removeShader(this.outlineShader);
            }
            this.outlineShader = null;
        }
    }

    public function setOutlineColor(color: Int): Void {
        this.outlineColor = color;
        if (this.outlineShader != null) {
            this.outlineShader.color__ = new h3d.Vector((color >>> 16 & 255) * 0.00392156862745098, (color >>> 8 & 255) * 0.00392156862745098, (color & 255) * 0.00392156862745098, (color >>> 24) * 0.00392156862745098);
        }
    }

    public function onSprPageChange(): Void {
        if (this.spr != null && this.spr.frameData != null && this.spr.lib != null) {
            var curPage: Int = this.spr.frameData.page;
            if (this.nrmShader != null) {
                this.nrmShader.texture__ = this.spr.lib.getNormalMapFromSprite(this.spr);
            }
            if (this.outlineShader != null) {
                this.outlineShader.texture__ = this.spr.lib.pages[curPage].innerTex;
            }
        }
    }

    public function onSprFrameChange(): Void {
        if (this.spr != null && this.outlineDummy != null) {
            var outlineDummy2: HSprite = this.outlineDummy;
            var sprGroupName: String = this.spr.groupName;
            var sprFrame: Int = this.spr.frame;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (sprGroupName == null) {
                    outlineDummy2.groupName = null;
                    outlineDummy2.group = null;
                    outlineDummy2.frameData = null;
                }
                if (outlineDummy2.allocated && outlineDummy2.lib != null) {
                    outlineDummy2.lib.removeChild(outlineDummy2);
                }
                outlineDummy2.lib = null;
                if (outlineDummy2.allocated) {
                    outlineDummy2.lib.addChild(outlineDummy2);
                }
                if (outlineDummy2.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = outlineDummy2.pivot;
                    pivot2.centerFactorX = outlineDummy2.lib.defaultCenterX;
                    pivot2.centerFactorY = outlineDummy2.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if (sprGroupName != null && sprGroupName != outlineDummy2.groupName) {
                outlineDummy2.groupName = sprGroupName;
            }
            if (!outlineDummy2.destroyed && outlineDummy2.lib != null && outlineDummy2.groupName != null) {
                var lib3: SpriteLib;
                lib3 = outlineDummy2.lib;
                var groupName2: String;
                groupName2 = outlineDummy2.groupName;
                var var53: LibGroup;
                if (groupName2 == null) {
                    var53 = lib3.currentGroup;
                } else {
                    var53 = lib3.groups.get(groupName2);
                }
                outlineDummy2.group = var53;
                var lib2: SpriteLib;
                lib2 = outlineDummy2.lib;
                var groupName3: String;
                groupName3 = outlineDummy2.groupName;
                var var55: LibGroup;
                if (groupName3 == null) {
                    var55 = lib2.currentGroup;
                } else {
                    var55 = lib2.groups.get(groupName3);
                }
                var var58: FrameData;
                if (var55 == null) {
                    var58 = null;
                } else {
                    var58 = var55.frames[sprFrame];
                }
                outlineDummy2.frameData = var58;
                if (outlineDummy2.frameData == null) {
                    throw 'Unknown frame: ${outlineDummy2.groupName}($sprFrame)';
                }
                if (outlineDummy2.rawTile == null) {
                    outlineDummy2.rawTile = outlineDummy2.lib.pages[outlineDummy2.frameData.page].clone();
                } else {
                    outlineDummy2.rawTile.setTexture(outlineDummy2.lib.pages[outlineDummy2.frameData.page].innerTex);
                }
                if (outlineDummy2.lastPage != outlineDummy2.frameData.page && outlineDummy2.onPageChange != null) {
                    outlineDummy2.onPageChange();
                }
                outlineDummy2.lastPage = outlineDummy2.frameData.page;
                outlineDummy2.setFrame(sprFrame);
            } else {
                outlineDummy2.setEmptyTexture();
            }
        }
    }

    public function setDepth(layer: Int): Void {
        if (this.spr == null || this.destroyed) {
            return;
        }
        this.curLayer = layer;
        this._level.scroller.addChildAt(this.spr, this.curLayer);
        if (this.spriteClones != null) {
            for (c in this.spriteClones) {
                this._level.scroller.addChildAt(c.e, this.curLayer);
            }
        }
        if (this.necromancyClones != null) {
            for (c in this.necromancyClones) {
                this._level.scroller.under(c.e);
            }
        }
        if (this.rockClones != null) {
            this._level.scroller.over(this.rockClones[0].e);
            var rockClonesLength: Int = this.rockClones.length;
            for (i in 1...rockClonesLength) {
                this._level.scroller.under(this.rockClones[i].e);
            }
        }
    }

    public function onApplyOptions(): Void {
    }

    public function get_pf(): Platform {
        if (this.initDone && !this.destroyed && this.cd != null && this._level != null) {
            var var5: LevelMap;
            if (this._level == null) {
                var5 = null;
            } else {
                var5 = this._level.map;
            }
            if (var5 != null) {
                var var90: Bool;
                if (this.cd.fastCheck.exists(37748736)) {
                    var var23: Bool;
                    if (this._level != null) {
                        var var42: LevelMap;
                        if (this._level == null) {
                            var42 = null;
                        } else {
                            var42 = this._level.map;
                        }
                        if (var42 != null) {
                            var var45: LevelMap;
                            if (this._level == null) {
                                var45 = null;
                            } else {
                                var45 = this._level.map;
                            }
                            var cx2: Int;
                            cx2 = this.cx;
                            var var48: Int;
                            var48 = this.cy + 1;
                            var var71: LevelMap;
                            var var73: Int;
                            var var74: Int;
                            if (cx2 < 0 || cx2 >= var45.wid || var48 < 0 || var48 >= var45.hei || var45.collisions[cx2 + var48 * var45.wid] & 1 != 0) {
                                var yr2: Float;
                                yr2 = this.yr;
                                var var13: LevelMap;
                                if (this._level == null) {
                                    var13 = null;
                                } else {
                                    var13 = this._level.map;
                                }
                                var groundYr: Float;
                                groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                                if (yr2 >= groundYr && this.dy == 0.0) {
                                    var23 = true;
                                } else {
                                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                        if (this._level == null) {
                                            var71 = null;
                                        } else {
                                            var71 = this._level.map;
                                        }
                                        var73 = this.cx;
                                        var74 = this.cy;
                                        var23 = var73 >= 0 && var73 < var71.wid && var74 >= 0 && var74 < var71.hei && var71.collisions[var73 + var74 * var71.wid] & 512 != 0;
                                    } else {
                                        var23 = false;
                                    }
                                }
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var71 = null;
                                    } else {
                                        var71 = this._level.map;
                                    }
                                    var73 = this.cx;
                                    var74 = this.cy;
                                    var23 = var73 >= 0 && var73 < var71.wid && var74 >= 0 && var74 < var71.hei && var71.collisions[var73 + var74 * var71.wid] & 512 != 0;
                                } else {
                                    var23 = false;
                                }
                            }
                        } else {
                            var23 = false;
                        }
                    } else {
                        var23 = false;
                    }
                    var90 = var23 || this.distToGroundCase() <= 2.0;
                } else {
                    var90 = false;
                }
                if (var90) {
                    return this._pfCache;
                }
                var var155: Bool;
                if (this._level != null) {
                    var var95: LevelMap;
                    if (this._level == null) {
                        var95 = null;
                    } else {
                        var95 = this._level.map;
                    }
                    if (var95 != null) {
                        var var98: LevelMap;
                        if (this._level == null) {
                            var98 = null;
                        } else {
                            var98 = this._level.map;
                        }
                        var cx3: Int;
                        cx3 = this.cx;
                        var var103: Int;
                        var103 = this.cy + 1;
                        var var135: LevelMap;
                        var var137: Int;
                        var var138: Int;
                        if (cx3 < 0 || cx3 >= var98.wid || var103 < 0 || var103 >= var98.hei || var98.collisions[cx3 + var103 * var98.wid] & 1 != 0) {
                            var yr3: Float;
                            yr3 = this.yr;
                            var var123: LevelMap;
                            if (this._level == null) {
                                var123 = null;
                            } else {
                                var123 = this._level.map;
                            }
                            var groundYr2: Float;
                            groundYr2 = var123.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                            if (yr3 >= groundYr2 && this.dy == 0.0) {
                                var155 = true;
                            } else {
                                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                    if (this._level == null) {
                                        var135 = null;
                                    } else {
                                        var135 = this._level.map;
                                    }
                                    var137 = this.cx;
                                    var138 = this.cy;
                                    var155 = var137 >= 0 && var137 < var135.wid && var138 >= 0 && var138 < var135.hei && var135.collisions[var137 + var138 * var135.wid] & 512 != 0;
                                } else {
                                    var155 = false;
                                }
                            }
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var135 = null;
                                } else {
                                    var135 = this._level.map;
                                }
                                var137 = this.cx;
                                var138 = this.cy;
                                var155 = var137 >= 0 && var137 < var135.wid && var138 >= 0 && var138 < var135.hei && var135.collisions[var137 + var138 * var135.wid] & 512 != 0;
                            } else {
                                var155 = false;
                            }
                        }
                    } else {
                        var155 = false;
                    }
                } else {
                    var155 = false;
                }
                if (!var155 && !(2.0 >= this.distToGroundCase())) {
                    return null;
                }
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var165: Float;
                var165 = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(37748736);
                if (get2 != null && var165 < get2.frames && false) {
                } else {
                    if (var165 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var165;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(37748736, var165);
                            cd2.fastCheck.set(37748736, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var var182: LevelMap;
                if (this._level == null) {
                    var182 = null;
                } else {
                    var182 = this._level.map;
                }
                var cx4: Int;
                cx4 = this.cx;
                var groundY: Int;
                groundY = var182.getGroundY(cx4, this.cy);
                this._pfCache = var182.platformGrid[cx4 + groundY * var182.wid];
                return this._pfCache;
            }
        }
        return null;
    }

    public function updateDiminishingReturns(tmod: Float): Void {
        var var2: Int = 0;
        var diminishingReturnsTimersLength: Int = this.diminishingReturnsTimers.length;
        while (var2 < diminishingReturnsTimersLength) {
            var ikey: Int = var2;
            var key: Int = ikey;
            var2++;
            var val: Float;
            val = this.diminishingReturnsTimers[ikey];
            if (val > 0.0) {
                var newVal: Float = val - tmod;
                this.diminishingReturnsTimers[ikey] = newVal;
                if (newVal <= 0.0) {
                    this.diminishingReturns[ikey] = 0;
                    this.diminishingReturnsTimers[ikey] = 0.0;
                }
            }
        }
    }

    public function getDiminishingFactor(key: Int, fullPowerUses: Int, absoluteMaxUses: Int, overrideResetTime: Null<Float>): Float {
        if (this.life <= 0 || this.destroyed) {
            return 0.0;
        }
        var v: Int = 1 + this.diminishingReturns[key];
        if (v >= absoluteMaxUses) {
            return 0.0;
        }
        this.diminishingReturns[key] = v;
        if (overrideResetTime == null || 0.0 < cast(overrideResetTime, Float)) {
            var resetTime: Null<Float>;
            if (overrideResetTime != null && cast(overrideResetTime, Float) > 0.0) {
                resetTime = overrideResetTime;
            } else {
                resetTime = cast 5;
            }
            this.diminishingReturnsTimers[key] = 60.0 * cast(resetTime, Float);
        }
        if (fullPowerUses >= v) {
            return 1.0;
        }
        var var45: Float = 1.0 - (v - fullPowerUses) / (absoluteMaxUses - fullPowerUses);
        return (var45 < 0.0 ? 0.0 : var45);
    }

    public function disableAllPhysics(hasEntityTouchChecks: Bool = false): Void {
        this.collisionMode = CollisionMode.None;
        this.hasGravity = false;
        this.baseWeight = 0.0;
        this.hasEntityTouchChecks = hasEntityTouchChecks;
    }

    public function enableAllPhysics(hasEntityTouchChecks: Bool = true): Void {
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.baseWeight = 1.0;
        this.hasEntityTouchChecks = hasEntityTouchChecks;
    }

    public function sightCheckCase(tx: Int, ty: Int, ignoreOneWay: Bool = false, ignoreSpotType: Null<Int>): Bool {
        var var7: Int = this.cx;
        var var8: Int = this.cy;
        var var9: Int = tx;
        var var10: Int = ty;
        var var11: LevelMap;
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.map;
        }
        var var13: Bool;
        if (var11 == null) {
            var13 = true;
        } else {
            var var48: LevelMap;
            if (this._level == null) {
                var48 = null;
            } else {
                var48 = this._level.map;
            }
            var var17: LevelMap;
            var var22: Bool;
            if (var7 >= 0 && var7 < var48.wid && var8 >= 0 && var8 < var48.hei) {
                if (var7 < 0 || var7 >= var48.wid || var8 < 0 || var8 >= var48.hei || var48.collisions[var7 + var8 * var48.wid] & 1 != 0 && var48.collisions[var7 + var8 * var48.wid] & 4 == 0) {
                    if (ignoreOneWay) {
                        if (this._level == null) {
                            var17 = null;
                        } else {
                            var17 = this._level.map;
                        }
                        if (var7 >= 0 && var7 < var17.wid && var8 >= 0 && var8 < var17.hei) {
                            if (var17.collisions[var7 + var8 * var17.wid] & 8 != 0) {
                                if (var7 < 0 || var7 >= var17.wid || var8 + 1 < 0 || var8 + 1 >= var17.hei || var17.collisions[var7 + (var8 + 1) * var17.wid] & 1 != 0) {
                                    var22 = var7 >= 0 && var7 < var17.wid && var8 - 1 >= 0 && var8 - 1 < var17.hei && var17.collisions[var7 + (var8 - 1) * var17.wid] & 512 != 0;
                                } else {
                                    var22 = true;
                                }
                            } else {
                                var22 = false;
                            }
                        } else {
                            var22 = false;
                        }
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = true;
                }
            } else {
                if (ignoreOneWay) {
                    if (this._level == null) {
                        var17 = null;
                    } else {
                        var17 = this._level.map;
                    }
                    if (var7 >= 0 && var7 < var17.wid && var8 >= 0 && var8 < var17.hei) {
                        if (var17.collisions[var7 + var8 * var17.wid] & 8 != 0) {
                            if (var7 < 0 || var7 >= var17.wid || var8 + 1 < 0 || var8 + 1 >= var17.hei || var17.collisions[var7 + (var8 + 1) * var17.wid] & 1 != 0) {
                                var22 = var7 >= 0 && var7 < var17.wid && var8 - 1 >= 0 && var8 - 1 < var17.hei && var17.collisions[var7 + (var8 - 1) * var17.wid] & 512 != 0;
                            } else {
                                var22 = true;
                            }
                        } else {
                            var22 = false;
                        }
                    } else {
                        var22 = false;
                    }
                } else {
                    var22 = false;
                }
            }
            if (!var22) {
                if (ignoreSpotType != null) {
                    var var132: LevelMap;
                    if (this._level == null) {
                        var132 = null;
                    } else {
                        var132 = this._level.map;
                    }
                    var var134: Int;
                    var134 = cast(ignoreSpotType, Int);
                    var var137: Int;
                    var137 = var7 + var8 * var132.wid;
                    if (var137 >= var132.fastSpots.length) {
                        var13 = false;
                    } else {
                        var var25: SpotFlags;
                        var25 = var132.fastSpots[var137];
                        var var148: Bool;
                        if (var25 != null) {
                            var var143: Int;
                            if (var134 > 31) {
                                var143 = var25.high;
                            } else {
                                var143 = var25.low;
                            }
                            var148 = var143 & 1 << var134 != 0;
                        } else {
                            var148 = false;
                        }
                        var13 = var148;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
        }
        var var273: Bool;
        if (var13) {
            var var152: LevelMap;
            if (this._level == null) {
                var152 = null;
            } else {
                var152 = this._level.map;
            }
            var var155: Bool;
            if (var152 == null) {
                var155 = true;
            } else {
                var var157: LevelMap;
                if (this._level == null) {
                    var157 = null;
                } else {
                    var157 = this._level.map;
                }
                var var193: LevelMap;
                var var28: Bool;
                if (tx >= 0 && tx < var157.wid && ty >= 0 && ty < var157.hei) {
                    if (tx < 0 || tx >= var157.wid || ty < 0 || ty >= var157.hei || var157.collisions[tx + ty * var157.wid] & 1 != 0 && var157.collisions[tx + ty * var157.wid] & 4 == 0) {
                        if (ignoreOneWay) {
                            if (this._level == null) {
                                var193 = null;
                            } else {
                                var193 = this._level.map;
                            }
                            if (tx >= 0 && tx < var193.wid && ty >= 0 && ty < var193.hei) {
                                if (var193.collisions[tx + ty * var193.wid] & 8 != 0) {
                                    if (tx < 0 || tx >= var193.wid || ty + 1 < 0 || ty + 1 >= var193.hei || var193.collisions[tx + (ty + 1) * var193.wid] & 1 != 0) {
                                        var28 = tx >= 0 && tx < var193.wid && ty - 1 >= 0 && ty - 1 < var193.hei && var193.collisions[tx + (ty - 1) * var193.wid] & 512 != 0;
                                    } else {
                                        var28 = true;
                                    }
                                } else {
                                    var28 = false;
                                }
                            } else {
                                var28 = false;
                            }
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = true;
                    }
                } else {
                    if (ignoreOneWay) {
                        if (this._level == null) {
                            var193 = null;
                        } else {
                            var193 = this._level.map;
                        }
                        if (tx >= 0 && tx < var193.wid && ty >= 0 && ty < var193.hei) {
                            if (var193.collisions[tx + ty * var193.wid] & 8 != 0) {
                                if (tx < 0 || tx >= var193.wid || ty + 1 < 0 || ty + 1 >= var193.hei || var193.collisions[tx + (ty + 1) * var193.wid] & 1 != 0) {
                                    var28 = tx >= 0 && tx < var193.wid && ty - 1 >= 0 && ty - 1 < var193.hei && var193.collisions[tx + (ty - 1) * var193.wid] & 512 != 0;
                                } else {
                                    var28 = true;
                                }
                            } else {
                                var28 = false;
                            }
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = false;
                    }
                }
                if (!var28) {
                    if (ignoreSpotType != null) {
                        var var249: LevelMap;
                        if (this._level == null) {
                            var249 = null;
                        } else {
                            var249 = this._level.map;
                        }
                        var var251: Int;
                        var251 = cast(ignoreSpotType, Int);
                        var var254: Int;
                        var254 = tx + ty * var249.wid;
                        if (var254 >= var249.fastSpots.length) {
                            var155 = false;
                        } else {
                            var var260: SpotFlags;
                            var260 = var249.fastSpots[var254];
                            var var269: Bool;
                            if (var260 != null) {
                                var var264: Int;
                                if (var251 > 31) {
                                    var264 = var260.high;
                                } else {
                                    var264 = var260.low;
                                }
                                var269 = var264 & 1 << var251 != 0;
                            } else {
                                var269 = false;
                            }
                            var155 = var269;
                        }
                    } else {
                        var155 = false;
                    }
                } else {
                    var155 = true;
                }
            }
            var273 = !var155;
        } else {
            var273 = true;
        }
        if (var273) {
            return false;
        }
        var var276: Int = ty - var8;
        var var277: Int = tx - var7;
        var var279: Int = (var276 < 0 ? -var276 : var276);
        var var281: Int = (var277 < 0 ? -var277 : var277);
        var var282: Bool = var279 > var281;
        if (var279 > var281) {
            var var283: Int = var7;
            var7 = var8;
            var8 = var283;
            var9 = ty;
            var10 = tx;
        }
        if (var9 < var7) {
            var var284: Int = var7;
            var7 = var9;
            var9 = var284;
            var var285: Int = var8;
            var8 = var10;
            var10 = var285;
        }
        var var286: Int = var9 - var7;
        var var287: Int = var10 - var8;
        var var288: Int = Math.floor((var10 - var8 < 0 ? -var287 : var287));
        var var291: Int = Math.floor(var286 / 2.0);
        var var33: Int = var8;
        var var34: Int = (var8 < var10 ? 1 : -1);
        var var292: Bool = true;
        if (var282) {
            var var37: Int = var9 + 1;
            for (var293 in var7...var37) {
                var var295: LevelMap;
                if (this._level == null) {
                    var295 = null;
                } else {
                    var295 = this._level.map;
                }
                var var36: Bool;
                if (var295 == null) {
                    var36 = true;
                } else {
                    var var298: LevelMap;
                    if (this._level == null) {
                        var298 = null;
                    } else {
                        var298 = this._level.map;
                    }
                    var var331: LevelMap;
                    var var44: Bool;
                    if (var33 >= 0 && var33 < var298.wid && var293 >= 0 && var293 < var298.hei) {
                        if (var33 < 0 || var33 >= var298.wid || var293 < 0 || var293 >= var298.hei || var298.collisions[var33 + var293 * var298.wid] & 1 != 0 && var298.collisions[var33 + var293 * var298.wid] & 4 == 0) {
                            if (ignoreOneWay) {
                                if (this._level == null) {
                                    var331 = null;
                                } else {
                                    var331 = this._level.map;
                                }
                                if (var33 >= 0 && var33 < var331.wid && var293 >= 0 && var293 < var331.hei) {
                                    if (var331.collisions[var33 + var293 * var331.wid] & 8 != 0) {
                                        if (var33 < 0 || var33 >= var331.wid || var293 + 1 < 0 || var293 + 1 >= var331.hei || var331.collisions[var33 + (var293 + 1) * var331.wid] & 1 != 0) {
                                            var44 = var33 >= 0 && var33 < var331.wid && var293 - 1 >= 0 && var293 - 1 < var331.hei && var331.collisions[var33 + (var293 - 1) * var331.wid] & 512 != 0;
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
                        if (ignoreOneWay) {
                            if (this._level == null) {
                                var331 = null;
                            } else {
                                var331 = this._level.map;
                            }
                            if (var33 >= 0 && var33 < var331.wid && var293 >= 0 && var293 < var331.hei) {
                                if (var331.collisions[var33 + var293 * var331.wid] & 8 != 0) {
                                    if (var33 < 0 || var33 >= var331.wid || var293 + 1 < 0 || var293 + 1 >= var331.hei || var331.collisions[var33 + (var293 + 1) * var331.wid] & 1 != 0) {
                                        var44 = var33 >= 0 && var33 < var331.wid && var293 - 1 >= 0 && var293 - 1 < var331.hei && var331.collisions[var33 + (var293 - 1) * var331.wid] & 512 != 0;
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
                        if (ignoreSpotType != null) {
                            var var385: LevelMap;
                            if (this._level == null) {
                                var385 = null;
                            } else {
                                var385 = this._level.map;
                            }
                            var var387: Int;
                            var387 = cast(ignoreSpotType, Int);
                            var var390: Int;
                            var390 = var33 + var293 * var385.wid;
                            if (var390 >= var385.fastSpots.length) {
                                var36 = false;
                            } else {
                                var var396: SpotFlags;
                                var396 = var385.fastSpots[var390];
                                var var405: Bool;
                                if (var396 != null) {
                                    var var400: Int;
                                    if (var387 > 31) {
                                        var400 = var396.high;
                                    } else {
                                        var400 = var396.low;
                                    }
                                    var405 = var400 & 1 << var387 != 0;
                                } else {
                                    var405 = false;
                                }
                                var36 = var405;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                }
                if (!var36) {
                    var292 = false;
                    break;
                }
                var var409: Int;
                var409 = var291 - var288;
                var291 = var409;
                if (var409 < 0) {
                    var33 += var34;
                    var291 += var286;
                }
            }
        } else {
            var var415: Int = var9 + 1;
            for (var416 in var7...var415) {
                var var418: LevelMap;
                if (this._level == null) {
                    var418 = null;
                } else {
                    var418 = this._level.map;
                }
                var var421: Bool;
                if (var418 == null) {
                    var421 = true;
                } else {
                    var var423: LevelMap;
                    if (this._level == null) {
                        var423 = null;
                    } else {
                        var423 = this._level.map;
                    }
                    var var459: LevelMap;
                    var var514: Bool;
                    if (var416 >= 0 && var416 < var423.wid && var33 >= 0 && var33 < var423.hei) {
                        if (var416 < 0 || var416 >= var423.wid || var33 < 0 || var33 >= var423.hei || var423.collisions[var416 + var33 * var423.wid] & 1 != 0 && var423.collisions[var416 + var33 * var423.wid] & 4 == 0) {
                            if (ignoreOneWay) {
                                if (this._level == null) {
                                    var459 = null;
                                } else {
                                    var459 = this._level.map;
                                }
                                if (var416 >= 0 && var416 < var459.wid && var33 >= 0 && var33 < var459.hei) {
                                    if (var459.collisions[var416 + var33 * var459.wid] & 8 != 0) {
                                        if (var416 < 0 || var416 >= var459.wid || var33 + 1 < 0 || var33 + 1 >= var459.hei || var459.collisions[var416 + (var33 + 1) * var459.wid] & 1 != 0) {
                                            var514 = var416 >= 0 && var416 < var459.wid && var33 - 1 >= 0 && var33 - 1 < var459.hei && var459.collisions[var416 + (var33 - 1) * var459.wid] & 512 != 0;
                                        } else {
                                            var514 = true;
                                        }
                                    } else {
                                        var514 = false;
                                    }
                                } else {
                                    var514 = false;
                                }
                            } else {
                                var514 = false;
                            }
                        } else {
                            var514 = true;
                        }
                    } else {
                        if (ignoreOneWay) {
                            if (this._level == null) {
                                var459 = null;
                            } else {
                                var459 = this._level.map;
                            }
                            if (var416 >= 0 && var416 < var459.wid && var33 >= 0 && var33 < var459.hei) {
                                if (var459.collisions[var416 + var33 * var459.wid] & 8 != 0) {
                                    if (var416 < 0 || var416 >= var459.wid || var33 + 1 < 0 || var33 + 1 >= var459.hei || var459.collisions[var416 + (var33 + 1) * var459.wid] & 1 != 0) {
                                        var514 = var416 >= 0 && var416 < var459.wid && var33 - 1 >= 0 && var33 - 1 < var459.hei && var459.collisions[var416 + (var33 - 1) * var459.wid] & 512 != 0;
                                    } else {
                                        var514 = true;
                                    }
                                } else {
                                    var514 = false;
                                }
                            } else {
                                var514 = false;
                            }
                        } else {
                            var514 = false;
                        }
                    }
                    if (!var514) {
                        if (ignoreSpotType != null) {
                            var var516: LevelMap;
                            if (this._level == null) {
                                var516 = null;
                            } else {
                                var516 = this._level.map;
                            }
                            var var518: Int;
                            var518 = cast(ignoreSpotType, Int);
                            var var521: Int;
                            var521 = var416 + var33 * var516.wid;
                            if (var521 >= var516.fastSpots.length) {
                                var421 = false;
                            } else {
                                var var527: SpotFlags;
                                var527 = var516.fastSpots[var521];
                                var var536: Bool;
                                if (var527 != null) {
                                    var var531: Int;
                                    if (var518 > 31) {
                                        var531 = var527.high;
                                    } else {
                                        var531 = var527.low;
                                    }
                                    var536 = var531 & 1 << var518 != 0;
                                } else {
                                    var536 = false;
                                }
                                var421 = var536;
                            }
                        } else {
                            var421 = false;
                        }
                    } else {
                        var421 = true;
                    }
                }
                if (!var421) {
                    var292 = false;
                    break;
                }
                var var540: Int;
                var540 = var291 - var288;
                var291 = var540;
                if (var540 < 0) {
                    var33 += var34;
                    var291 += var286;
                }
            }
        }
        return var292;
    }

    public function isPositionEmpty(x: Int, y: Int): Bool {
        var var3: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var var7: Bool;
        if (x >= 0 && x < var3.wid && y >= 0 && y < var3.hei) {
            var7 = x < 0 || x >= var3.wid || y < 0 || y >= var3.hei || var3.collisions[x + y * var3.wid] & 1 != 0;
        } else {
            return false;
        }
        var var32: Int;
        if (var7) {
            var32 = var3.collisions[x + y * var3.wid];
        } else {
            return true;
        }
        return var32 & 4 != 0;
    }

    public function isPositionEmptyWithoutOneWay(x: Int, y: Int): Bool {
        var var6: LevelMap;
        if (!this.isPositionEmpty(x, y)) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
        } else {
            return true;
        }
        var var19: Int;
        if (x >= 0 && x < var6.wid && y >= 0 && y < var6.hei) {
            var19 = var6.collisions[x + y * var6.wid];
        } else {
            return false;
        }
        var var42: Bool;
        if (var19 & 8 != 0) {
            var42 = x < 0 || x >= var6.wid || y + 1 < 0 || y + 1 >= var6.hei || var6.collisions[x + (y + 1) * var6.wid] & 1 != 0;
        } else {
            return false;
        }
        if (var42) {
            var var53: Int;
            if (x >= 0 && x < var6.wid && y - 1 >= 0 && y - 1 < var6.hei) {
                var53 = var6.collisions[x + (y - 1) * var6.wid];
            } else {
                return false;
            }
            return var53 & 512 != 0;
        }
        return true;
    }

    public function lookAt(e: Entity): Void {
        var var2: Int;
        if (e == null) {
            var2 = this.dir;
        } else {
            var2 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var18: Int = (var2 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var18) {
            this.onDirChange(var18);
        }
        this.dir = var18;
    }

    public function popDamage(a: tool.atk.AttackData): Void {
        var var14: String = "";
        var var22: String;
        var var21: tool.InventItemKind;
        var var24: Bool;
        var var88: tool.InventItemKind;
        var var25: Bool;
        var var105: tool.InventItemKind;
        var var121: Bool;
        var gameHero2: en.Hero;
        var gameHero3: en.Hero;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (ui.Console.ME.flags.exists(ui.Console.HIDE_UI) && !ui.Console.ME.flags.exists("forcePopDmg")) {
            return;
        }
        var var20: tool.InventItemKind;
        if (a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.BaseballBat)) {
            if (a.hasTag(2)) {
                PopDamageHotline.create(this, a, this.dmgIdx, { chars: "numbers", font: "hotline" });
            } else {
                if (a.sourceItem != null) {
                    var20 = a.sourceItem.kind;
                    switch (var20) {
                        case Weapon(enumParam190):
                            var14 = enumParam190;
                        case Active(enumParam191):
                            var14 = enumParam191;
                        case Talisman(enumParam192):
                            var14 = enumParam192;
                        case BagItem(enumParam193):
                            var14 = enumParam193;
                        case __D_Passive:
                            var14 = null;
                        case Consumable(enumParam194):
                            var14 = enumParam194;
                        case PreciousLoot(enumParam195):
                            var14 = enumParam195;
                        case Meta(enumParam196):
                            var14 = enumParam196;
                        case Perk(enumParam197):
                            var14 = enumParam197;
                        case Skin(enumParam198):
                            var14 = enumParam198;
                        case Head(enumParam199):
                            var14 = enumParam199;
                        case Aspect(enumParam200):
                            var14 = enumParam200;
                        case BossRushStatueUnlock(enumParam201):
                            var14 = enumParam201;
                    }
                    var22 = "DiverseDeckJuggernaut";
                    if (var14 != "DiverseDeckJuggernaut") {
                        var21 = a.sourceItem.kind;
                        switch (var21) {
                            case Weapon(enumParam202):
                                var22 = enumParam202;
                            case Active(enumParam203):
                                var22 = enumParam203;
                            case Talisman(enumParam204):
                                var22 = enumParam204;
                            case BagItem(enumParam205):
                                var22 = enumParam205;
                            case __D_Passive:
                                var22 = null;
                            case Consumable(enumParam206):
                                var22 = enumParam206;
                            case PreciousLoot(enumParam207):
                                var22 = enumParam207;
                            case Meta(enumParam208):
                                var22 = enumParam208;
                            case Perk(enumParam209):
                                var22 = enumParam209;
                            case Skin(enumParam210):
                                var22 = enumParam210;
                            case Head(enumParam211):
                                var22 = enumParam211;
                            case Aspect(enumParam212):
                                var22 = enumParam212;
                            case BossRushStatueUnlock(enumParam213):
                                var22 = enumParam213;
                        }
                        var24 = var22 == "DiverseDeckCatalyst";
                    } else {
                        var24 = true;
                    }
                    if (!var24) {
                        var88 = a.sourceItem.kind;
                        switch (var88) {
                            case Weapon(enumParam214):
                                var22 = enumParam214;
                            case Active(enumParam215):
                                var22 = enumParam215;
                            case Talisman(enumParam216):
                                var22 = enumParam216;
                            case BagItem(enumParam217):
                                var22 = enumParam217;
                            case __D_Passive:
                                var22 = null;
                            case Consumable(enumParam218):
                                var22 = enumParam218;
                            case PreciousLoot(enumParam219):
                                var22 = enumParam219;
                            case Meta(enumParam220):
                                var22 = enumParam220;
                            case Perk(enumParam221):
                                var22 = enumParam221;
                            case Skin(enumParam222):
                                var22 = enumParam222;
                            case Head(enumParam223):
                                var22 = enumParam223;
                            case Aspect(enumParam224):
                                var22 = enumParam224;
                            case BossRushStatueUnlock(enumParam225):
                                var22 = enumParam225;
                        }
                        var25 = var22 == "DiverseDeckElectro";
                    } else {
                        var25 = true;
                    }
                    if (!var25) {
                        var105 = a.sourceItem.kind;
                        switch (var105) {
                            case Weapon(enumParam226):
                                var22 = enumParam226;
                            case Active(enumParam227):
                                var22 = enumParam227;
                            case Talisman(enumParam228):
                                var22 = enumParam228;
                            case BagItem(enumParam229):
                                var22 = enumParam229;
                            case __D_Passive:
                                var22 = null;
                            case Consumable(enumParam230):
                                var22 = enumParam230;
                            case PreciousLoot(enumParam231):
                                var22 = enumParam231;
                            case Meta(enumParam232):
                                var22 = enumParam232;
                            case Perk(enumParam233):
                                var22 = enumParam233;
                            case Skin(enumParam234):
                                var22 = enumParam234;
                            case Head(enumParam235):
                                var22 = enumParam235;
                            case Aspect(enumParam236):
                                var22 = enumParam236;
                            case BossRushStatueUnlock(enumParam237):
                                var22 = enumParam237;
                        }
                        var121 = var22 == "DiverseDeckWatcher";
                    } else {
                        var121 = true;
                    }
                } else {
                    var121 = false;
                }
                if (!var121 && !this._level.game.hero.hasSkin(null, "SlayTheSpire")) {
                    PopDamage.create(this, a, this.dmgIdx, false, null);
                } else {
                    PopDamageSts.create(this, a, this.dmgIdx, a.hasTag(2), { chars: "numbers", font: "sts" });
                }
            }
        } else {
            var gameHero: en.Hero = this._level.game.hero;
            var14 = "HotlineMiamiChicken";
            var var3: Bool = gameHero.hasSkin(null, "HotlineMiamiChicken");
            if (!var3) {
                gameHero2 = this._level.game.hero;
                var14 = "HotlineMiamiHorse";
                var3 = gameHero2.hasSkin(null, "HotlineMiamiHorse");
                if (!var3) {
                    gameHero3 = this._level.game.hero;
                    var14 = "HotlineMiamiOwl";
                    var3 = gameHero3.hasSkin(null, "HotlineMiamiOwl");
                    if (var3) {
                        if (a.hasTag(2)) {
                            PopDamageHotline.create(this, a, this.dmgIdx, { chars: "numbers", font: "hotline" });
                        } else {
                            if (a.sourceItem != null) {
                                var20 = a.sourceItem.kind;
                                switch (var20) {
                                    case Weapon(enumParam238):
                                        var14 = enumParam238;
                                    case Active(enumParam239):
                                        var14 = enumParam239;
                                    case Talisman(enumParam240):
                                        var14 = enumParam240;
                                    case BagItem(enumParam241):
                                        var14 = enumParam241;
                                    case __D_Passive:
                                        var14 = null;
                                    case Consumable(enumParam242):
                                        var14 = enumParam242;
                                    case PreciousLoot(enumParam243):
                                        var14 = enumParam243;
                                    case Meta(enumParam244):
                                        var14 = enumParam244;
                                    case Perk(enumParam245):
                                        var14 = enumParam245;
                                    case Skin(enumParam246):
                                        var14 = enumParam246;
                                    case Head(enumParam247):
                                        var14 = enumParam247;
                                    case Aspect(enumParam248):
                                        var14 = enumParam248;
                                    case BossRushStatueUnlock(enumParam249):
                                        var14 = enumParam249;
                                }
                                var22 = "DiverseDeckJuggernaut";
                                if (var14 != "DiverseDeckJuggernaut") {
                                    var21 = a.sourceItem.kind;
                                    switch (var21) {
                                        case Weapon(enumParam250):
                                            var22 = enumParam250;
                                        case Active(enumParam251):
                                            var22 = enumParam251;
                                        case Talisman(enumParam252):
                                            var22 = enumParam252;
                                        case BagItem(enumParam253):
                                            var22 = enumParam253;
                                        case __D_Passive:
                                            var22 = null;
                                        case Consumable(enumParam254):
                                            var22 = enumParam254;
                                        case PreciousLoot(enumParam255):
                                            var22 = enumParam255;
                                        case Meta(enumParam256):
                                            var22 = enumParam256;
                                        case Perk(enumParam257):
                                            var22 = enumParam257;
                                        case Skin(enumParam258):
                                            var22 = enumParam258;
                                        case Head(enumParam259):
                                            var22 = enumParam259;
                                        case Aspect(enumParam260):
                                            var22 = enumParam260;
                                        case BossRushStatueUnlock(enumParam261):
                                            var22 = enumParam261;
                                    }
                                    var24 = var22 == "DiverseDeckCatalyst";
                                } else {
                                    var24 = true;
                                }
                                if (!var24) {
                                    var88 = a.sourceItem.kind;
                                    switch (var88) {
                                        case Weapon(enumParam262):
                                            var22 = enumParam262;
                                        case Active(enumParam263):
                                            var22 = enumParam263;
                                        case Talisman(enumParam264):
                                            var22 = enumParam264;
                                        case BagItem(enumParam265):
                                            var22 = enumParam265;
                                        case __D_Passive:
                                            var22 = null;
                                        case Consumable(enumParam266):
                                            var22 = enumParam266;
                                        case PreciousLoot(enumParam267):
                                            var22 = enumParam267;
                                        case Meta(enumParam268):
                                            var22 = enumParam268;
                                        case Perk(enumParam269):
                                            var22 = enumParam269;
                                        case Skin(enumParam270):
                                            var22 = enumParam270;
                                        case Head(enumParam271):
                                            var22 = enumParam271;
                                        case Aspect(enumParam272):
                                            var22 = enumParam272;
                                        case BossRushStatueUnlock(enumParam273):
                                            var22 = enumParam273;
                                    }
                                    var25 = var22 == "DiverseDeckElectro";
                                } else {
                                    var25 = true;
                                }
                                if (!var25) {
                                    var105 = a.sourceItem.kind;
                                    switch (var105) {
                                        case Weapon(enumParam274):
                                            var22 = enumParam274;
                                        case Active(enumParam275):
                                            var22 = enumParam275;
                                        case Talisman(enumParam276):
                                            var22 = enumParam276;
                                        case BagItem(enumParam277):
                                            var22 = enumParam277;
                                        case __D_Passive:
                                            var22 = null;
                                        case Consumable(enumParam278):
                                            var22 = enumParam278;
                                        case PreciousLoot(enumParam279):
                                            var22 = enumParam279;
                                        case Meta(enumParam280):
                                            var22 = enumParam280;
                                        case Perk(enumParam281):
                                            var22 = enumParam281;
                                        case Skin(enumParam282):
                                            var22 = enumParam282;
                                        case Head(enumParam283):
                                            var22 = enumParam283;
                                        case Aspect(enumParam284):
                                            var22 = enumParam284;
                                        case BossRushStatueUnlock(enumParam285):
                                            var22 = enumParam285;
                                    }
                                    var121 = var22 == "DiverseDeckWatcher";
                                } else {
                                    var121 = true;
                                }
                            } else {
                                var121 = false;
                            }
                            if (!var121 && !this._level.game.hero.hasSkin(null, "SlayTheSpire")) {
                                PopDamage.create(this, a, this.dmgIdx, false, null);
                            } else {
                                PopDamageSts.create(this, a, this.dmgIdx, a.hasTag(2), { chars: "numbers", font: "sts" });
                            }
                        }
                    } else {
                        if (a.sourceItem != null) {
                            var20 = a.sourceItem.kind;
                            switch (var20) {
                                case Weapon(enumParam286):
                                    var14 = enumParam286;
                                case Active(enumParam287):
                                    var14 = enumParam287;
                                case Talisman(enumParam288):
                                    var14 = enumParam288;
                                case BagItem(enumParam289):
                                    var14 = enumParam289;
                                case __D_Passive:
                                    var14 = null;
                                case Consumable(enumParam290):
                                    var14 = enumParam290;
                                case PreciousLoot(enumParam291):
                                    var14 = enumParam291;
                                case Meta(enumParam292):
                                    var14 = enumParam292;
                                case Perk(enumParam293):
                                    var14 = enumParam293;
                                case Skin(enumParam294):
                                    var14 = enumParam294;
                                case Head(enumParam295):
                                    var14 = enumParam295;
                                case Aspect(enumParam296):
                                    var14 = enumParam296;
                                case BossRushStatueUnlock(enumParam297):
                                    var14 = enumParam297;
                            }
                            var22 = "DiverseDeckJuggernaut";
                            if (var14 != "DiverseDeckJuggernaut") {
                                var21 = a.sourceItem.kind;
                                switch (var21) {
                                    case Weapon(enumParam298):
                                        var22 = enumParam298;
                                    case Active(enumParam299):
                                        var22 = enumParam299;
                                    case Talisman(enumParam300):
                                        var22 = enumParam300;
                                    case BagItem(enumParam301):
                                        var22 = enumParam301;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam302):
                                        var22 = enumParam302;
                                    case PreciousLoot(enumParam303):
                                        var22 = enumParam303;
                                    case Meta(enumParam304):
                                        var22 = enumParam304;
                                    case Perk(enumParam305):
                                        var22 = enumParam305;
                                    case Skin(enumParam306):
                                        var22 = enumParam306;
                                    case Head(enumParam307):
                                        var22 = enumParam307;
                                    case Aspect(enumParam308):
                                        var22 = enumParam308;
                                    case BossRushStatueUnlock(enumParam309):
                                        var22 = enumParam309;
                                }
                                var24 = var22 == "DiverseDeckCatalyst";
                            } else {
                                var24 = true;
                            }
                            if (!var24) {
                                var88 = a.sourceItem.kind;
                                switch (var88) {
                                    case Weapon(enumParam310):
                                        var22 = enumParam310;
                                    case Active(enumParam311):
                                        var22 = enumParam311;
                                    case Talisman(enumParam312):
                                        var22 = enumParam312;
                                    case BagItem(enumParam313):
                                        var22 = enumParam313;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam314):
                                        var22 = enumParam314;
                                    case PreciousLoot(enumParam315):
                                        var22 = enumParam315;
                                    case Meta(enumParam316):
                                        var22 = enumParam316;
                                    case Perk(enumParam317):
                                        var22 = enumParam317;
                                    case Skin(enumParam318):
                                        var22 = enumParam318;
                                    case Head(enumParam319):
                                        var22 = enumParam319;
                                    case Aspect(enumParam320):
                                        var22 = enumParam320;
                                    case BossRushStatueUnlock(enumParam321):
                                        var22 = enumParam321;
                                }
                                var25 = var22 == "DiverseDeckElectro";
                            } else {
                                var25 = true;
                            }
                            if (!var25) {
                                var105 = a.sourceItem.kind;
                                switch (var105) {
                                    case Weapon(enumParam322):
                                        var22 = enumParam322;
                                    case Active(enumParam323):
                                        var22 = enumParam323;
                                    case Talisman(enumParam324):
                                        var22 = enumParam324;
                                    case BagItem(enumParam325):
                                        var22 = enumParam325;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam326):
                                        var22 = enumParam326;
                                    case PreciousLoot(enumParam327):
                                        var22 = enumParam327;
                                    case Meta(enumParam328):
                                        var22 = enumParam328;
                                    case Perk(enumParam329):
                                        var22 = enumParam329;
                                    case Skin(enumParam330):
                                        var22 = enumParam330;
                                    case Head(enumParam331):
                                        var22 = enumParam331;
                                    case Aspect(enumParam332):
                                        var22 = enumParam332;
                                    case BossRushStatueUnlock(enumParam333):
                                        var22 = enumParam333;
                                }
                                var121 = var22 == "DiverseDeckWatcher";
                            } else {
                                var121 = true;
                            }
                        } else {
                            var121 = false;
                        }
                        if (!var121 && !this._level.game.hero.hasSkin(null, "SlayTheSpire")) {
                            PopDamage.create(this, a, this.dmgIdx, false, null);
                        } else {
                            PopDamageSts.create(this, a, this.dmgIdx, a.hasTag(2), { chars: "numbers", font: "sts" });
                        }
                    }
                } else {
                    if (a.hasTag(2)) {
                        PopDamageHotline.create(this, a, this.dmgIdx, { chars: "numbers", font: "hotline" });
                    } else {
                        if (a.sourceItem != null) {
                            var20 = a.sourceItem.kind;
                            switch (var20) {
                                case Weapon(enumParam334):
                                    var14 = enumParam334;
                                case Active(enumParam335):
                                    var14 = enumParam335;
                                case Talisman(enumParam336):
                                    var14 = enumParam336;
                                case BagItem(enumParam337):
                                    var14 = enumParam337;
                                case __D_Passive:
                                    var14 = null;
                                case Consumable(enumParam338):
                                    var14 = enumParam338;
                                case PreciousLoot(enumParam339):
                                    var14 = enumParam339;
                                case Meta(enumParam340):
                                    var14 = enumParam340;
                                case Perk(enumParam341):
                                    var14 = enumParam341;
                                case Skin(enumParam342):
                                    var14 = enumParam342;
                                case Head(enumParam343):
                                    var14 = enumParam343;
                                case Aspect(enumParam344):
                                    var14 = enumParam344;
                                case BossRushStatueUnlock(enumParam345):
                                    var14 = enumParam345;
                            }
                            var22 = "DiverseDeckJuggernaut";
                            if (var14 != "DiverseDeckJuggernaut") {
                                var21 = a.sourceItem.kind;
                                switch (var21) {
                                    case Weapon(enumParam346):
                                        var22 = enumParam346;
                                    case Active(enumParam347):
                                        var22 = enumParam347;
                                    case Talisman(enumParam348):
                                        var22 = enumParam348;
                                    case BagItem(enumParam349):
                                        var22 = enumParam349;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam350):
                                        var22 = enumParam350;
                                    case PreciousLoot(enumParam351):
                                        var22 = enumParam351;
                                    case Meta(enumParam352):
                                        var22 = enumParam352;
                                    case Perk(enumParam353):
                                        var22 = enumParam353;
                                    case Skin(enumParam354):
                                        var22 = enumParam354;
                                    case Head(enumParam355):
                                        var22 = enumParam355;
                                    case Aspect(enumParam356):
                                        var22 = enumParam356;
                                    case BossRushStatueUnlock(enumParam357):
                                        var22 = enumParam357;
                                }
                                var24 = var22 == "DiverseDeckCatalyst";
                            } else {
                                var24 = true;
                            }
                            if (!var24) {
                                var88 = a.sourceItem.kind;
                                switch (var88) {
                                    case Weapon(enumParam358):
                                        var22 = enumParam358;
                                    case Active(enumParam359):
                                        var22 = enumParam359;
                                    case Talisman(enumParam360):
                                        var22 = enumParam360;
                                    case BagItem(enumParam361):
                                        var22 = enumParam361;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam362):
                                        var22 = enumParam362;
                                    case PreciousLoot(enumParam363):
                                        var22 = enumParam363;
                                    case Meta(enumParam364):
                                        var22 = enumParam364;
                                    case Perk(enumParam365):
                                        var22 = enumParam365;
                                    case Skin(enumParam366):
                                        var22 = enumParam366;
                                    case Head(enumParam367):
                                        var22 = enumParam367;
                                    case Aspect(enumParam368):
                                        var22 = enumParam368;
                                    case BossRushStatueUnlock(enumParam369):
                                        var22 = enumParam369;
                                }
                                var25 = var22 == "DiverseDeckElectro";
                            } else {
                                var25 = true;
                            }
                            if (!var25) {
                                var105 = a.sourceItem.kind;
                                switch (var105) {
                                    case Weapon(enumParam370):
                                        var22 = enumParam370;
                                    case Active(enumParam371):
                                        var22 = enumParam371;
                                    case Talisman(enumParam372):
                                        var22 = enumParam372;
                                    case BagItem(enumParam373):
                                        var22 = enumParam373;
                                    case __D_Passive:
                                        var22 = null;
                                    case Consumable(enumParam374):
                                        var22 = enumParam374;
                                    case PreciousLoot(enumParam375):
                                        var22 = enumParam375;
                                    case Meta(enumParam376):
                                        var22 = enumParam376;
                                    case Perk(enumParam377):
                                        var22 = enumParam377;
                                    case Skin(enumParam378):
                                        var22 = enumParam378;
                                    case Head(enumParam379):
                                        var22 = enumParam379;
                                    case Aspect(enumParam380):
                                        var22 = enumParam380;
                                    case BossRushStatueUnlock(enumParam381):
                                        var22 = enumParam381;
                                }
                                var121 = var22 == "DiverseDeckWatcher";
                            } else {
                                var121 = true;
                            }
                        } else {
                            var121 = false;
                        }
                        if (!var121 && !this._level.game.hero.hasSkin(null, "SlayTheSpire")) {
                            PopDamage.create(this, a, this.dmgIdx, false, null);
                        } else {
                            PopDamageSts.create(this, a, this.dmgIdx, a.hasTag(2), { chars: "numbers", font: "sts" });
                        }
                    }
                }
            } else {
                if (a.hasTag(2)) {
                    PopDamageHotline.create(this, a, this.dmgIdx, { chars: "numbers", font: "hotline" });
                } else {
                    if (a.sourceItem != null) {
                        var20 = a.sourceItem.kind;
                        switch (var20) {
                            case Weapon(enumParam382):
                                var14 = enumParam382;
                            case Active(enumParam383):
                                var14 = enumParam383;
                            case Talisman(enumParam384):
                                var14 = enumParam384;
                            case BagItem(enumParam385):
                                var14 = enumParam385;
                            case __D_Passive:
                                var14 = null;
                            case Consumable(enumParam386):
                                var14 = enumParam386;
                            case PreciousLoot(enumParam387):
                                var14 = enumParam387;
                            case Meta(enumParam388):
                                var14 = enumParam388;
                            case Perk(enumParam389):
                                var14 = enumParam389;
                            case Skin(enumParam390):
                                var14 = enumParam390;
                            case Head(enumParam391):
                                var14 = enumParam391;
                            case Aspect(enumParam392):
                                var14 = enumParam392;
                            case BossRushStatueUnlock(enumParam393):
                                var14 = enumParam393;
                        }
                        var22 = "DiverseDeckJuggernaut";
                        if (var14 != "DiverseDeckJuggernaut") {
                            var21 = a.sourceItem.kind;
                            switch (var21) {
                                case Weapon(enumParam394):
                                    var22 = enumParam394;
                                case Active(enumParam395):
                                    var22 = enumParam395;
                                case Talisman(enumParam396):
                                    var22 = enumParam396;
                                case BagItem(enumParam397):
                                    var22 = enumParam397;
                                case __D_Passive:
                                    var22 = null;
                                case Consumable(enumParam398):
                                    var22 = enumParam398;
                                case PreciousLoot(enumParam399):
                                    var22 = enumParam399;
                                case Meta(enumParam400):
                                    var22 = enumParam400;
                                case Perk(enumParam401):
                                    var22 = enumParam401;
                                case Skin(enumParam402):
                                    var22 = enumParam402;
                                case Head(enumParam403):
                                    var22 = enumParam403;
                                case Aspect(enumParam404):
                                    var22 = enumParam404;
                                case BossRushStatueUnlock(enumParam405):
                                    var22 = enumParam405;
                            }
                            var24 = var22 == "DiverseDeckCatalyst";
                        } else {
                            var24 = true;
                        }
                        if (!var24) {
                            var88 = a.sourceItem.kind;
                            switch (var88) {
                                case Weapon(enumParam406):
                                    var22 = enumParam406;
                                case Active(enumParam407):
                                    var22 = enumParam407;
                                case Talisman(enumParam408):
                                    var22 = enumParam408;
                                case BagItem(enumParam409):
                                    var22 = enumParam409;
                                case __D_Passive:
                                    var22 = null;
                                case Consumable(enumParam410):
                                    var22 = enumParam410;
                                case PreciousLoot(enumParam411):
                                    var22 = enumParam411;
                                case Meta(enumParam412):
                                    var22 = enumParam412;
                                case Perk(enumParam413):
                                    var22 = enumParam413;
                                case Skin(enumParam414):
                                    var22 = enumParam414;
                                case Head(enumParam415):
                                    var22 = enumParam415;
                                case Aspect(enumParam416):
                                    var22 = enumParam416;
                                case BossRushStatueUnlock(enumParam417):
                                    var22 = enumParam417;
                            }
                            var25 = var22 == "DiverseDeckElectro";
                        } else {
                            var25 = true;
                        }
                        if (!var25) {
                            var105 = a.sourceItem.kind;
                            switch (var105) {
                                case Weapon(enumParam418):
                                    var22 = enumParam418;
                                case Active(enumParam419):
                                    var22 = enumParam419;
                                case Talisman(enumParam420):
                                    var22 = enumParam420;
                                case BagItem(enumParam421):
                                    var22 = enumParam421;
                                case __D_Passive:
                                    var22 = null;
                                case Consumable(enumParam422):
                                    var22 = enumParam422;
                                case PreciousLoot(enumParam423):
                                    var22 = enumParam423;
                                case Meta(enumParam424):
                                    var22 = enumParam424;
                                case Perk(enumParam425):
                                    var22 = enumParam425;
                                case Skin(enumParam426):
                                    var22 = enumParam426;
                                case Head(enumParam427):
                                    var22 = enumParam427;
                                case Aspect(enumParam428):
                                    var22 = enumParam428;
                                case BossRushStatueUnlock(enumParam429):
                                    var22 = enumParam429;
                            }
                            var121 = var22 == "DiverseDeckWatcher";
                        } else {
                            var121 = true;
                        }
                    } else {
                        var121 = false;
                    }
                    if (!var121 && !this._level.game.hero.hasSkin(null, "SlayTheSpire")) {
                        PopDamage.create(this, a, this.dmgIdx, false, null);
                    } else {
                        PopDamageSts.create(this, a, this.dmgIdx, a.hasTag(2), { chars: "numbers", font: "sts" });
                    }
                }
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var140: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(356515840);
        if (get2 != null && var140 < get2.frames && false) {
        } else {
            if (var140 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var140;
                } else {
                    cdInst = new tool.Cooldown.CdInst(356515840, var140);
                    cd2.fastCheck.set(356515840, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var164: Float = Math.ffloor(0.4 * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(272629760);
        if (get3 != null && var164 < get3.frames && false) {
        } else {
            if (var164 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var164;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(272629760, var164);
                    cd3.fastCheck.set(272629760, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.dmgIdx++;
        if (this.dmgIdx > 4) {
            this.dmgIdx = 0;
        }
    }

    public function popText(str: String, col: Int): PopText {
        var pop: PopText = new PopText(this, str, col, this.textIdx, false);
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(8388608);
        if (get2 != null && var22 < get2.frames && false) {
        } else {
            if (var22 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var22;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(8388608, var22);
                    cd2.fastCheck.set(8388608, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var var37: Int = this.textIdx + 1;
        this.textIdx = var37;
        if (var37 > 2) {
            this.textIdx = 0;
        }
        return pop;
    }

    public function closeSay(): Void {
        if (this.lastSay != null) {
            this.lastSay.destroyed = true;
            this.lastSay = null;
        }
    }

    public function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        var audioTmp1 = this.speechSfxDeck;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.push((cast loaderTmp1.loadCache("sfx/npc/npc_speech_knight1.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp2 = this.speechSfxDeck;
        var loaderTmp2 = hxd.Res.get_loader();
        audioTmp2.push((cast loaderTmp2.loadCache("sfx/npc/npc_speech_knight2.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp3 = this.speechSfxDeck;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.push((cast loaderTmp3.loadCache("sfx/npc/npc_speech_knight3.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp4 = this.speechSfxDeck;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.push((cast loaderTmp4.loadCache("sfx/npc/npc_speech_knight4.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp5 = this.speechSfxDeck;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.push((cast loaderTmp5.loadCache("sfx/npc/npc_speech_knight5.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp6 = this.speechSfxDeck;
        var loaderTmp6 = hxd.Res.get_loader();
        audioTmp6.push((cast loaderTmp6.loadCache("sfx/npc/npc_speech_knight6.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp7 = this.speechSfxDeck;
        var loaderTmp7 = hxd.Res.get_loader();
        audioTmp7.push((cast loaderTmp7.loadCache("sfx/npc/npc_speech_knight7.wav", hxd.res.Sound) : hxd.res.Sound));
        var audioTmp8 = this.speechSfxDeck;
        var loaderTmp8 = hxd.Res.get_loader();
        audioTmp8.push((cast loaderTmp8.loadCache("sfx/npc/npc_speech_knight8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function say(str: String, bgCol: Null<Int>, offsetX: Null<Int>, offsetY: Null<Int>): Void {
        if (this.lastSay != null && this.lastSay.text == str && this.cd.fastCheck.exists(224395264)) {
            return;
        }
        if (this.lastSay != null) {
            this.closeSay();
        }
        this._level.fx.speech(this);
        if (this.speechSfxDeck == null) {
            this.initSpeechDeck();
        }
        this.lastSay = new Saying(this, str, bgCol, this.speechSfxDeck, null, offsetX, offsetY);
        var cd2: tool.Cooldown = this.cd;
        var var38: Float = Math.ffloor((1.4 + str.length * 0.07) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(226492416);
        if (get2 != null && var38 < get2.frames && false) {
        } else {
            if (var38 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var38;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(226492416, var38);
                    cd2.fastCheck.set(226492416, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var61: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(224395264);
        if (get3 != null && var61 < get3.frames && false) {
        } else {
            if (var61 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var61;
                } else {
                    var cdInst2: tool.Cooldown.CdInst;
                    cdInst2 = new tool.Cooldown.CdInst(224395264, var61);
                    cd3.fastCheck.set(224395264, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
    }

    public function popError(str: String, col: Null<Int> = 16711680): Bool {
        if (this.life <= 0 || this.destroyed) {
            return false;
        }
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = 3.0 * this.cd.baseFps;
        var var13: Bool;
        if (cd2.fastCheck.exists(48234496)) {
            var13 = true;
        } else {
            var var27: Float = Math.ffloor(var22 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(48234496);
            if (get2 != null && var27 < get2.frames && false) {
            } else {
                if (var27 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var27;
                    } else {
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(48234496, var27);
                        cd2.fastCheck.set(48234496, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var13 = false;
        }
        if (!var13) {
            this.popText(str, cast(col, Int));
            return true;
        }
        return false;
    }

    public function toString(): String {
        var className: String = Type.getClassName(Type.getClass(this));
        var var63: String = '#${this.__uid} (B:${this.brutalityTier},F:${this.tacticTier},S:${this.survivalTier},Life=${this.life}/${this.maxLife})@${this.cx},${this.cy}, r=';
        var var8: Room;
        if (this._level == null) {
            var8 = null;
        } else {
            var var10: LevelMap;
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.map;
            }
            var8 = var10.getRoomAt(this.cx, this.cy);
        }
        return className + var63 + Std.string(var8) + ", colLayer=" + this.colLayer;
    }

    public function moveBlocked(): Bool {
        if (this.affects[15].length <= 0) {
            if (this.affects[16].length <= 0) {
                if (this.affects[23].length <= 0) {
                    return this.affects[46].length > 0;
                }
            }
        }
        return true;
    }

    public function isUnconscious(): Bool {
        if (this.affects[8].length > 0) {
            return true;
        }
        return this.affects[46].length > 0;
    }

    public function canBeDetected(): Bool {
        if (!this.destroyed) {
            if (this.affects[48].length <= 0 || this.invisibilitySuspended()) {
                return !this.ignoreDetection;
            }
        }
        return false;
    }

    public function initLife(v: Float, max: Null<Int>): Void {
        var v1: Int = Std.int((v > 0.0 ? v + 0.5 : (v < 0.0 ? v - 0.5 : 0.0)));
        this.life = Const.getIdealMobTier(v1);
        this.oldLife = this.life;
        var var16: Int;
        if (max == null) {
            var16 = v1;
        } else {
            var16 = cast(max, Int);
        }
        this.maxLife = Const.getIdealMobTier(var16);
        this.bonusLife = 0;
        if (this.lifeBar != null) {
            this.lifeBar.init(this.maxLife, null);
        }
    }

    public function getLifeRatio(): Float {
        return this.life / this.maxLife;
    }

    public function heal(v: Int): Void {
        this.life += v;
        if (this.maxLife < this.life) {
            this.life = this.maxLife;
        }
    }

    public function cancelVelocities(): Void {
        this.dx = this.dy = 0.0;
        this.bdx = this.bdy = 0.0;
    }

    public function recoil(dx: Float): Void {
        this.recoilX = dx;
    }

    public function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        var var33: Float;
        var rf: Float;
        if (this.life > 0 && !this.destroyed) {
            if (this.affects[80].length <= 0) {
                if (this.affects[15].length > 0) {
                    dx *= 0.1;
                    dy *= 0.1;
                }
                if (cast(ignoreResist, Bool)) {
                    var33 = 0.0;
                } else {
                    var33 = this.getBumpResistanceFactor();
                }
                rf = (var33 < 0.0 ? 0.0 : (var33 > 1.0 ? 1.0 : var33));
                this.removeAllAffects(74);
                this.bdx += dx * (1.0 - rf);
                this.bdy += dy * (1.0 - rf);
                return;
            }
        }
    }

    public function getBumpResistanceFactor(): Float {
        if (this.affects[74].length > 0) {
            return 0.25 * this.bumpResistance;
        }
        return this.bumpResistance;
    }

    public function bumpAwayFrom(e: Entity, pow_: Null<Float> = 1.0, ignoreResist: Null<Bool> = false): Void {
        var sourceX = (e.cx + e.xr) * 24.0;
        var direction = (this.cx + this.xr) * 24.0 < sourceX ? -1 : 1;
        this.bump(direction * (0.3 + Math.random() * 0.10000000000000003) * cast(pow_, Float),
            -(0.2 + Math.random() * 0.09999999999999998) * cast(pow_, Float), ignoreResist);
    }

    public function set_easeSpritePos(v: Bool): Bool {
        this.easeSpritePos = v;
        if (this.easeSpritePos && this.spr != null) {
            var spr2: HSprite = this.spr;
            var targetSprPosX: Float = this.get_targetSprPosX();
            var targetSprPosY: Float = this.get_targetSprPosY();
            spr2.posChanged = true;
            spr2.x = targetSprPosX;
            spr2.posChanged = true;
            spr2.y = targetSprPosY;
        }
        return v;
    }

    public function onAggro(e: en.Mob): Void {
    }

    public function onLoseAggro(e: en.Mob): Void {
    }

    public function hideUI(): Void {
        this.setGameplayLabel(null);
        this.disableBar();
        this.removeLightTip();
        this.removeLargeTip();
        if (this.permanentLT != null) {
            this.permanentLT.hide();
        }
    }

    public function setGameplayLabel(value: Dynamic, color: Int = 16777215): Void {
        if (this.gameplayLabel == null) {
            this.gameplayLabel = new Text(null, true, null, null, null, null);
            this.gameplayLabel.set_textAlign(h2d.Align.Center);
            this._level.root.addChildAt(this.gameplayLabel, Const.ROOT_DP_CTX_UI);
        }
        this.setLabel(this.gameplayLabel, value, color);
    }

    public function setLabel(targetLabel: Text, value: Dynamic, color: Int = 16777215): Void {
        if (value == null) {
            if (targetLabel != null) {
                targetLabel.set_text("");
            }
        } else {
            targetLabel.set_text(Std.string(value));
            targetLabel.set_textColor(color);
            return;
        }
    }

    public function disableBar(): Void {
        if (this.lifeBar == null) {
            return;
        }
        this.lifeBar.destroy();
        this.lifeBar = null;
    }

    public function enableBar(c: Int, above: Bool): Void {
        this.lifeBarAbove = above;
        if (this.lifeBar != null) {
            return;
        }
        this.lifeBar = new LifeBar(c, Std.int(cast 15), Std.int(cast 5), this._level.sbUi);
        this.lifeBar.init(this.maxLife, null);
    }

    public function get_weight(): Float {
        return this.baseWeight;
    }

    public function isAlive(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }

    public function kill(): Void {
        if (this.life > 0) {
            this.onDie();
            this.lastAtkData = null;
            this.life = 0;
        }
    }

    public function onDropAsLoot(): Void {
    }

    public function beforeTryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Void {
    }

    public function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        return false;
    }

    public function onAttackMissed(atk: tool.atk.AttackData): Void {
    }

    public function onAttackMissedEarly(atk: tool.atk.AttackData): Void {
    }

    public function applyAttackResult(a: tool.atk.AttackData): Void {
        if (this.life <= 0) {
            return;
        }
        this.lastAtkData = a;
        if (a.source != null && Std.is(a.source, en.Hero)) {
            this.lastHitHero = (cast a.source : en.Hero);
        }
        if (a.finalDmg <= 0) {
            return;
        }
        var prevLife: Int = this.life;
        if (this.affects[27].length <= 0) {
            var inflictedDmg: Int;
            if (this.affects[26].length > 0) {
                this.life--;
                a.inflictedDmg = 1;
            } else {
                inflictedDmg = 0;
                var dmgToInflict: Int;
                dmgToInflict = a.finalDmg;
                while (true) {
                    if (this.affects[125].length > 0 || dmgToInflict > 0) {
                        break;
                    }
                    var shortestAffect: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                    shortestAffect = this.getShortestAffect(125, null);
                    var shortestAffectVal: Float;
                    shortestAffectVal = shortestAffect.val;
                    var var56: Float;
                    var56 = (shortestAffectVal < 0.0 ? 0.0 : shortestAffectVal);
                    var var20: Float;
                    var20 = dmgToInflict;
                    var var19: Float;
                    if (var56 < var20) {
                        var19 = var56;
                    } else {
                        var19 = dmgToInflict;
                    }
                    var tankedDmg: Int;
                    if (var19 > 0.0) {
                        var var59: Int;
                        var59 = Std.int(var19 + 0.5);
                        tankedDmg = (var59 < var19 ? var59 + 1 : var59);
                    } else {
                        if (var19 < 0.0) {
                            var var64: Int;
                            var64 = Std.int(var19 - 0.5);
                            tankedDmg = (var64 < var19 ? var64 + 1 : var64);
                        } else {
                            tankedDmg = 0;
                        }
                    }
                    dmgToInflict -= tankedDmg;
                    shortestAffect.val -= tankedDmg;
                    inflictedDmg += tankedDmg;
                    if (shortestAffect.val <= 0.0) {
                        this.removeAffects(shortestAffect);
                    }
                }
                this.updateBonusLife();
                if (dmgToInflict > 0) {
                    var dmgToCap: Int;
                    dmgToCap = dmgToInflict;
                    var addedVolley: Bool;
                    addedVolley = false;
                    if (!Math.isNaN(this.dmgSoftCapMax) && this.dmgSoftCapMax >= 0.0 && this.dmgSoftCapMax * this.maxLife < dmgToInflict + a.volleyDmg) {
                        dmgToCap = dmgToInflict + a.volleyDmg;
                        addedVolley = true;
                    }
                    if (!this.cd.fastCheck.exists(419430400) && this.dmgSoftCapMin >= 0.0 && this.dmgSoftCapMax >= 0.0 && !Math.isNaN(this.dmgSoftCapMin) && !Math.isNaN(this.dmgSoftCapMax) && this.dmgSoftCapMin * this.maxLife < dmgToCap) {
                        var cappedFinalDamage: Int;
                        cappedFinalDamage = this.getCappedFinalDamage(dmgToCap);
                        var var106: Int;
                        if (addedVolley) {
                            var106 = a.volleyDmg;
                        } else {
                            var106 = 0;
                        }
                        dmgToInflict = cappedFinalDamage - var106;
                        var life2: Int;
                        life2 = this.life;
                        var var109: Int;
                        if (dmgToInflict < 0) {
                            var109 = 0;
                        } else {
                            if (life2 < dmgToInflict) {
                                var109 = life2;
                            } else {
                                var109 = dmgToInflict;
                            }
                        }
                        inflictedDmg += var109;
                    } else {
                        var life3: Int;
                        life3 = this.life;
                        var var112: Int;
                        if (life3 < dmgToInflict) {
                            var112 = life3;
                        } else {
                            var112 = dmgToInflict;
                        }
                        inflictedDmg += var112;
                    }
                    this.life -= dmgToInflict;
                }
                a.inflictedDmg = inflictedDmg;
            }
            this.beforeTryToPreventDeath(a, prevLife);
            if (this.life <= 0) {
                this.tryToPreventDeath(a, prevLife);
            }
            this.onDamage(a);
        }
        if (this.life <= 0 && !this.onDieDone) {
            this.onDie();
        }
    }

    public function updateBonusLife(): Void {
        var sum: Float = 0.0;
        for (e in (cast this.affects[125] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
            sum += e.val;
        }
        var var20: Int;
        if (sum >= 0.0) {
            var20 = Std.int(sum);
        } else {
            var var21: Int = Std.int(sum);
            var20 = (sum == var21 ? var21 : var21 - 1);
        }
        this.bonusLife = var20;
    }

    public function getCappedFinalDamage(damage: Int): Int {
        var aboveMinCap: Float = damage - this.dmgSoftCapMin * this.maxLife;
        var minCap: Float = this.dmgSoftCapMin * this.maxLife;
        var maxCap: Float = this.dmgSoftCapMax * this.maxLife;
        var capRange: Float = maxCap - minCap;
        var ratioReduction: Float = aboveMinCap / (aboveMinCap + capRange);
        var aboveCapped: Float = aboveMinCap * (1.0 - ratioReduction);
        var var22: Float = this.dmgSoftCapMin * this.maxLife + aboveCapped;
        return Std.int((var22 > 0.0 ? var22 + 0.5 : (var22 < 0.0 ? var22 - 0.5 : 0.0)));
    }

    public function getDamageReduction(a: tool.atk.AttackData): Float {
        return 1.0;
    }

    public function onDamage(a: tool.atk.AttackData): Void {
        var var54: Bool;
        if (this.lifeBar == null && !Std.is(this, en.Hero)) {
            if (Std.is(this, en.Mob)) {
                var var7: en.Mob;
                var7 = (cast this : en.Mob);
                if (var7._infos == null) {
                    var7._infos = Data.mob.byId.get(var7.type);
                }
                var54 = var7._infos.genTags & 1 << 2 != 0 || Std.is(this, en.mob.Boss);
            } else {
                var54 = false;
            }
        } else {
            var54 = true;
        }
        if (var54) {
            this.popDamage(a);
        }
        if (a.hitResult == HitResult.Critical && !Std.is(this, en.inter.BreakableProp)) {
            this._level.game.decreasingSlowMo((a.hasTag(15) ? 0.03 : (a.carrier == null && !a.hasTag(14) ? 0.12 : 0.06)), 0.2);
            var gameCd: Cooldown = this._level.game.cd;
            var var66: Float = 0.2 * this._level.game.cd.baseFps;
            var var30: Bool;
            if (gameCd.fastCheck.exists(92274688)) {
                var30 = true;
            } else {
                var var71: Float;
                var71 = Math.ffloor(var66 * 1000.0) / 1000.0;
                var var34: CdInst;
                var34 = gameCd._getCdObject(92274688);
                if (var34 != null && var71 < var34.frames && false) {
                } else {
                    if (var71 <= 0.0) {
                        if (var34 != null) {
                            gameCd.cdList.remove(var34);
                            var34.frames = 0.0;
                            var34.cb = null;
                            gameCd.fastCheck.remove(var34.k);
                        }
                    } else {
                        gameCd.fastCheck.set(92274688, true);
                        if (var34 != null) {
                            var34.frames = var71;
                        } else {
                            gameCd.cdList.push(new CdInst(92274688, var71));
                        }
                    }
                    if (null != null) {
                        if (var71 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var var91: CdInst;
                            var91 = gameCd._getCdObject(92274688);
                            if (var91 == null) {
                                throw 'cannot bind onComplete(${92274688}): cooldown ${92274688} isn\'t running';
                            }
                            var91.cb = null;
                        }
                    }
                }
                var30 = false;
            }
            if (!var30 && !a.hasTag(28)) {
                var var41: Null<Float>;
                var41 = 0.08;
                var var42: Null<Float>;
                var42 = 0.12;
                if (var42 == null) {
                    var42 = 0.1;
                }
                if (var41 == null) {
                    var41 = 0.35;
                }
                this._level.fx.customMask(16768768, cast(var41, Float), 0.04, cast(var42, Float), cast(var42, Float) * 1.5, null);
            }
            this._level.fx.critical(a, this);
        }
        this.pickColorBlink(a);
        if (a.isSuccess() && a.source != null && !a.hasTag(29)) {
            this.recoil(a.dirSourceToTarget() * 7);
        }
    }

    public function pickColorBlink(a: tool.atk.AttackData): Void {
        if (a.isSuccess()) {
            if (a.dmgType == DamageType.Physical) {
                this.colorBlink((Main.ME != null && Main.ME.options.noBlood == false ? 16711680 : 16221445), 0.9, 0.15);
            } else {
                if (a.dmgType == DamageType.BleedExplosion) {
                    this.colorBlink(11813835, 0.9, 0.15);
                } else {
                    var var27: Int;
                    var27 = Type.enumIndex(a.dmgType);
                    var var14: Int;
                    var14 = switch (var27) {
                        case 2: 11813835;
                        case 3: 4116585;
                        case 5: 15687199;
                        case 6: 3646423;
                        default: (Main.ME != null && Main.ME.options.noBlood == false ? 16711680 : 16221445);
                    }
                    this.colorBlink(var14, 0.5, 0.15);
                }
            }
        }
    }

    public function onDie(): Void {
        this.onDieDone = true;
        this.baseWeight = 0.0;
        this.destroy();
    }

    public function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        this.cx = x;
        this.cy = y;
        var var12: Float;
        if (xr == null) {
            var12 = 0.3 + Math.random() * 0.39999999999999997;
        } else {
            var12 = cast(xr, Float);
        }
        this.xr = var12;
        var var13: Float;
        if (yr == null) {
            var13 = 1.0;
        } else {
            var13 = cast(yr, Float);
        }
        this.yr = var13;
        this.updateLastSprPos();
        if (this.easeSpritePos && this.spr != null) {
            var spr2: HSprite = this.spr;
            var targetSprPosX: Float = this.get_targetSprPosX();
            var targetSprPosY: Float = this.get_targetSprPosY();
            spr2.posChanged = true;
            spr2.x = targetSprPosX;
            spr2.posChanged = true;
            spr2.y = targetSprPosY;
        }
    }

    public function setPosPixel(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
        this.updateLastSprPos();
        if (this.easeSpritePos && this.spr != null) {
            var spr2: HSprite = this.spr;
            var targetSprPosX: Float = this.get_targetSprPosX();
            var targetSprPosY: Float = this.get_targetSprPosY();
            spr2.posChanged = true;
            spr2.x = targetSprPosX;
            spr2.posChanged = true;
            spr2.y = targetSprPosY;
        }
    }

    public function destroy(): Void {
        if (!this.destroyed) {
            this._level.entitiesGC.push(this);
            if (this.delayer != null) {
                this.delayer.cancelEverything();
            }
            this.destroyed = true;
        }
    }

    public function isFacing(e: Entity): Bool {
        var var3: Int;
        if (e == null) {
            var3 = this.dir;
        } else {
            var3 = ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
        }
        return var3 == this.dir;
    }

    public function isBehind(e: Entity): Bool {
        var var3: Int;
        if (e == null) {
            var3 = this.dir;
        } else {
            var3 = ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1);
        }
        return var3 == e.dir;
    }

    public function distToGroundCase(): Float {
        var var2: LevelMap;
        if (this._level == null) {
            var2 = null;
        } else {
            var2 = this._level.map;
        }
        var gy: Int = var2.getGroundY(this.cx, this.cy);
        var var5: Float = gy;
        var var14: LevelMap;
        if (this._level == null) {
            var14 = null;
        } else {
            var14 = this._level.map;
        }
        return var5 + var14.getGroundYr(this.cx, gy, this.xr, this.yr) - (this.cy + this.yr);
    }

    public function distToCeilCase(ignoreOneWay: Null<Bool> = false): Float {
        var var4: LevelMap;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.map;
        }
        var y: Int = var4.getCeilY(this.cx, this.cy, ignoreOneWay, null);
        return this.cy - y + this.yr;
    }

    public function dispose(): Void {
        if (!this.destroyed) {
            throw "Can't dispose not destroyed Entity";
        }
        this.disposeGfx();
        if (this.tw != null) {
            this.tw.destroy();
        }
        this.cd = null;
        this.set_targetable(false);
        this._level.entitiesGC.remove(this);
    }

    public function disposeGfx(): Void {
        if (this.largeTip != null) {
            this.largeTip.destroyed = true;
            this.largeTip = null;
        }
        if (this.lightTip != null) {
            this.lightTip.destroyed = true;
            this.lightTip = null;
        }
        if (this.permanentLT != null) {
            this.permanentLT.destroyed = true;
            this.permanentLT = null;
            this.pText = null;
        }
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            if (spr2 != null && spr2.parent != null) {
                spr2.parent.removeChild(spr2);
            }
            this.spr = null;
        }
        if (this.outlineDummy != null) {
            var outlineDummy2: HSprite = this.outlineDummy;
            if (outlineDummy2 != null && outlineDummy2.parent != null) {
                outlineDummy2.parent.removeChild(outlineDummy2);
            }
            this.outlineDummy = null;
        }
        Pointer.kill(this);
        this.closeSay();
        this.removeAllLights(true);
        if (this.spriteClones != null) {
            for (e in this.spriteClones) {
                var eE: HSprite;
                eE = e.e;
                if (eE != null && eE.parent != null) {
                    eE.parent.removeChild(eE);
                }
            }
        }
        this.spriteClones = null;
        this.iceClones = null;
        this.necromancyClones = null;
        this.rockClones = null;
        if (this.icons != null) {
            for (e1 in this.icons) {
                e1.dispose();
            }
            this.icons = null;
        }
        if (this.gameplayLabel != null) {
            var gameplayLabel2: Text = this.gameplayLabel;
            if (gameplayLabel2 != null && gameplayLabel2.parent != null) {
                gameplayLabel2.parent.removeChild(gameplayLabel2);
            }
            this.gameplayLabel = null;
        }
        if (this.lifeBar != null) {
            this.lifeBar.destroy();
            this.lifeBar = null;
        }
    }

    public function hasReceivedAffix(k: String): Bool {
        for (a in this.receivedAffixes) {
            if (a.k == k && a.t > 0.0) {
                return true;
            }
        }
        return false;
    }

    public function addAllAffixesFrom(item: tool.InventItem, durationS: Float = 5.0): Void {
        for (a in item.affixes) {
            this.addReceivedAffix(a, durationS);
        }
    }

    public function removeAllReceivedAffix(k: String): Void {
        var var4: Array<{ var k: String; var t: Float; }> = ([] : Array<{ var k: String; var t: Float; }>);
        for (var12 in this.receivedAffixes) {
            if (var12.k == k) {
                var4.push(var12);
            }
        }
        for (a in var4) {
            this.receivedAffixes.remove(a);
        }
    }

    public function addReceivedAffix(k: String, durationS: Float = 5.0): Void {
        for (a in this.receivedAffixes) {
            if (a.k == k) {
                a.t = 60.0 * durationS;
                return;
            }
        }
        this.receivedAffixes.push(cast { k: k, t: 60.0 * durationS });
    }

    public function invisibilitySuspended(): Bool {
        return this.affects[49].length > 0;
    }

    public function hasAffect(x: Int): Bool {
        return this.affects[x].length > 0;
    }

    public function countAffect(x: Int): Int {
        return this.affects[x].length;
    }

    public function getHighestAffectValue(x: Int): Float {
        var v: Float = 0.0;
        for (e in (cast this.affects[x] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
            v = e.val < v ? v : e.val;
        }
        return v;
    }

    public function getHighestAffectDurationF(x: Int): Float {
        var v: Float = 0.0;
        for (e in (cast this.affects[x] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
            v = e.t < v ? v : e.t;
        }
        return v;
    }

    public function getShortestAffect(x: Null<Int>, xArray: Array<Affect>): Affect {
        var ret: Affect = null;
        var list = xArray != null ? xArray : this.affects[cast(x, Int)];
        for (e in list) {
            if (ret == null || e.t < ret.t) {
                ret = e;
            }
        }
        return ret;
    }

    public function getHighestAffectDurationS(x: Int): Float {
        return this.getHighestAffectDurationF(x) / 60.0;
    }

    public function addTimeToAffect(info: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }, time: Float): Void {
        if (info == null) {
            return;
        }
        var frames: Float = (60.0 * time < 0.0 ? 0.0 : 60.0 * time) * (1.0 - this.getAffectResist(info.a));
        info.t += frames;
    }

    public function getAffect(x: Int, val: Null<Float>): { var a: Int; var t: Float; var uniqId: Int; var val: Float; } {
        var list: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }> = cast this.affects[x];
        for (e in list) {
            if (val != null && e.val != val) {
                continue;
            }
            return e;
        }
        return null;
    }

    public function getAllAffects(): Array<Array<Affect>> {
        return this.affects;
    }

    public function removeAffects(x: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }): Void {
        var list: Array<Affect> = this.affects[x.a];
        if (list.remove(x)) {
            this.onAffectChange(x.a, false);
        }
    }

    public function removeAllAffects(x: Int): Void {
        var list: Array<Affect> = this.affects[x];
        var changed: Bool = list.length > 0;
        list.splice(0, list.length);
        if (changed) {
            this.onAffectChange(x, false);
            switch (x) {
                case 111, 113:
                    this._level.fx.singleUseBuffApplied((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir);
                    var lAudio = this._level.lAudio;
                    var loader = hxd.Res.get_loader();
                    lAudio.playEventAt((cast loader.loadCache("sfx/env/hit_singleBuff.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
        }
    }

    public function resetAllAffectToTime(x: Int, sec: Float): Void {
        var frames = 60.0 * sec;
        var t = (frames < 0.0 ? 0.0 : frames) * (1.0 - this.getAffectResist(x));
        if (Math.isNaN(t) || sec <= 0.0) {
            return;
        }
        for (a in this.affects[x]) {
            a.t = t;
        }
    }

    public function multiplyAffect(x: Int, v: Float): Void {
        for (a in (cast this.affects[x] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
            a.t *= v;
        }
    }

    public function minTimeAffect(x: Int, sec: Float): Void {
        for (a in (cast this.affects[x] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
            var aT: Float = a.t;
            var var22: Float = 60.0 * sec * (1.0 - this.getAffectResist(x));
            var var23: Float;
            if (var22 < aT) {
                var23 = aT;
            } else {
                var23 = var22;
            }
            a.t = var23;
        }
    }

    public function onAffectChange(x: Int, isActive: Bool): Void {
        if (this.destroyed || this.icons == null) {
            return;
        }
        if (isActive) {
            if (x == 88) {
                    if (this.affects[94].length <= 0) {
                        if (x == 94) {
                            if (this.affects[88].length > 0) {
                                this.oilExplosion();
                            }
                        }
                    } else {
                        this.oilExplosion();
                    }
            } else if (x == 94) {
                    if (this.affects[88].length > 0) {
                        this.oilExplosion();
                    }
            }
        }
        if (x == 103 && !isActive) {
            var audioTmp9 = Audio.ME;
            var loaderTmp9 = hxd.Res.get_loader();
            audioTmp9.playJingle((cast loaderTmp9.loadCache("sfx/gpfeedback/daily_endbonus.wav", hxd.res.Sound) : hxd.res.Sound));
        }
        if (x == 125) {
            this.updateBonusLife();
        }
        if (this.attackTarget != null) {
            this.attackTarget.onAffectChange(x, isActive);
        }
        if (this.spr != null && x == 23) {
            this.initIceClones();
            if (this.affects[23].length > 0) {
                for (c in this.iceClones) {
                    c.e.set_visible(true);
                }
                this._level.fx.freeze(this, 8747717);
            } else {
                for (c in this.iceClones) {
                    c.e.set_visible(false);
                }
                this._level.fx.unfreeze(this, 8747717);
            }
            if (this.spr._animManager != null) {
                if (this.affects[23].length > 0) {
                    this.spr.get_anim().suspend();
                } else {
                    this.spr.get_anim().unsuspend();
                }
            }
        }
        if (this.spr != null && x == 79) {
            this.initNecromancyClones();
            if (this.affects[79].length > 0) {
                for (c in this.necromancyClones) {
                    c.e.set_visible(true);
                }
            } else {
                for (c in this.necromancyClones) {
                    c.e.set_visible(false);
                }
            }
        }
        if (this.spr != null && x == 46) {
            if (this.affects[46].length > 0) {
                this.initRockClones();
                for (c in this.rockClones) {
                    c.e.set_visible(true);
                }
                if (this.spr._animManager != null) {
                    this.spr.get_anim().suspend();
                }
                this.tempFrict = 0.3;
                this.tempBumpFrict = 0.82;
            } else {
                for (c in this.rockClones) {
                    c.e.set_visible(false);
                }
                this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, null);
                if (this.spr._animManager != null) {
                    this.spr.get_anim().unsuspend();
                }
                this.tempFrict = this.tempBumpFrict = -1.0;
            }
        }
        this.refreshIcons();
    }

    public function setAffectS(x: Int, sec: Float, val: Float = 0.0, ignoreResist: Null<Bool> = false): Void {
        if (this.life > 0 && !this.destroyed) {
            if (x == 137) {
                return;
            }
            if (x == 133) {
                if (this.affects[23].length > 0) {
                    return;
                }
            }
            var var56: Float = 60.0 * sec;
            var var14: Float;
            if (cast(ignoreResist, Bool)) {
                var14 = 1.0;
            } else {
                var14 = 1.0 - this.getAffectResist(x);
            }
            var t: Float = (var56 < 0.0 ? 0.0 : var56) * var14;
            if (this.life > 0 && !this.destroyed && !Math.isNaN(t) && !(0.0 >= t)) {
                if (x == 88 && this.cd.fastCheck.exists(10485760)) {
                    this._level.fx.fireWatered(this);
                    return;
                }
                var var97: Bool;
                var cd2: tool.Cooldown;
                var var73: Float;
                var var27: Bool;
                switch (x) {
                    case 119:
                        this.setAffectS(89, sec, val, ignoreResist);
                        this.setAffectS(90, sec, val, ignoreResist);
                        return;
                    case 93:
                        cd2 = this.cd;
                        var73 = 7.0 * this.cd.baseFps;
                        if (cd2.fastCheck.exists(12582912)) {
                            var27 = true;
                        } else {
                            var var79: Float;
                            var79 = Math.ffloor(var73 * 1000.0) / 1000.0;
                            var get2: tool.Cooldown.CdInst;
                            get2 = cd2.fastCheck.get(12582912);
                            if (get2 != null && var79 < get2.frames && false) {
                            } else {
                                if (var79 <= 0.0 && get2 != null) {
                                    if (get2 != null) {
                                        cd2.cdList.remove(get2);
                                        get2.frames = 0.0;
                                        cd2.fastCheck.remove(get2.k);
                                    }
                                } else {
                                    if (get2 != null) {
                                        get2.frames = var79;
                                    } else {
                                        var cdInst: tool.Cooldown.CdInst;
                                        cdInst = new tool.Cooldown.CdInst(12582912, var79);
                                        cd2.fastCheck.set(12582912, cdInst);
                                        cd2.cdList.push(cdInst);
                                    }
                                }
                            }
                            var27 = false;
                        }
                        var97 = !var27;
                    default:
                        var97 = false;
                }
                if (var97) {
                    var var102: Float;
                    var102 = 2.0 + Math.random() * 2.0;
                    this.setAffectS(8, var102);
                }
                if (x == 89 && this.hasReceivedAffix("BleedPoison")) {
                    var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
                    inf = Data.affix.byId.get("BleedPoison");
                    this.setAffectS(90, sec, cast(inf.props.prct, Float) * val, ignoreResist);
                }
                if (x == 28) {
                    if (sec > 1.5) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var var118: Float;
                        var118 = Math.ffloor(sec * this.cd.baseFps * 1000.0) / 1000.0;
                        var get3: tool.Cooldown.CdInst;
                        get3 = cd3.fastCheck.get(14680064);
                        if (get3 != null && var118 < get3.frames && false) {
                        } else {
                            if (var118 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var118;
                                } else {
                                    var cdInst2: tool.Cooldown.CdInst;
                                    cdInst2 = new tool.Cooldown.CdInst(14680064, var118);
                                    cd3.fastCheck.set(14680064, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                    } else {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        cd4._unsetK(14680064);
                    }
                }
                var stackingType: AffectStacking;
                stackingType = switch (x) {
                    case 88, 89, 90, 93, 103, 115, 118, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135: AffectStacking.Always;
                    case 91: AffectStacking.None(AffectKeepChoice.KeepHighestProduct);
                    default: AffectStacking.DifferentValue;
                }
                var var149: Null<Float>;
                if (stackingType == AffectStacking.DifferentValue) {
                    var149 = val;
                } else {
                    var149 = null;
                }
                var old: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                old = this.getAffect(x, var149);
                if (stackingType != AffectStacking.Always && old != null) {
                    var var174: Int;
                    var oldT: Float;
                    switch (stackingType) {
                        case None(enumParam186):
                            var174 = Type.enumIndex(enumParam186);
                            switch (var174) {
                                case 0:
                                    if (old.val < val) {
                                        old.val = val;
                                    }
                                case 1:
                                    if (t >= old.t) {
                                        old.t = t;
                                    }
                                case 2:
                                    oldT = old.t;
                                    if (oldT * old.val < t * val) {
                                        old.t = t;
                                        old.val = val;
                                    }
                            }
                        case DifferentValue:
                            if (t >= old.t) {
                                old.t = t;
                            }
                        default:
                    }
                } else {
                    var var153: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>;
                    var153 = cast this.affects[x];
                    var var44: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                    var44 = cast {};
                    var44.a = x;
                    var44.t = t;
                    var44.val = val;
                    var44.uniqId = this.lastUniqId++;
                    var153.push(var44);
                    if (x == 133) {
                        var count: Int;
                        count = 0;
                        var var162: Int;
                        var162 = Std.int(val) - 1;
                        while (count < var162) {
                            count++;
                            var var164: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>;
                            var164 = cast this.affects[x];
                            var var167: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                            var167 = cast {};
                            var167.a = x;
                            var167.t = t;
                            var167.val = val;
                            var167.uniqId = this.lastUniqId++;
                            var164.push(var167);
                        }
                    }
                    this.onAffectChange(x, true);
                }
                return;
            }
            return;
        }
    }

    public function cleanDOT(): Void {
        this.removeAllAffects(88);
        this.removeAllAffects(89);
        this.removeAllAffects(130);
        this.removeAllAffects(90);
        this.removeAllAffects(91);
    }

    public function getAffectResist(a: Null<Int>): Float {
        return this.affectResists[cast(a, Int)];
    }

    public function setAffectResist(a: Int, v: Float): Void {
        this.affectResists[a] = (v < 0.0 ? 0.0 : (v > 1.0 ? 1.0 : v));
    }

    public function refreshIcons(): Void {
        if (this.icons == null) {
            return;
        }
        for (e in this.icons) {
            e.dispose();
        }
        this.icons = ([] : Array<StatusIcon>);
        var dmgUps: Int = 0;
        var var6: Int = 0;
        while (var6 < Entity.maxAffects) {
            var i: Int = var6;
            var6++;
            var aff: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }> = cast this.affects[i];
            var count: Int;
            count = aff.length;
            if (count > 0) {
                var a2: Int = aff[0].a;
                var iconName: String;
                var lifeRatio: Float;
                var propsPrct: Float;
                switch (a2) {
                    case 8:
                        iconName = "affectStun";
                    case 15:
                        iconName = "affectRoot";
                    case 20:
                        iconName = "affectNextCrit";
                    case 23:
                        iconName = "affectFrost";
                    case 24:
                        iconName = "affectTime";
                    case 37:
                        iconName = "affectNoPower";
                    case 41:
                        iconName = "hitHeal";
                    case 46:
                        iconName = "affectPetrify";
                    case 50, 52:
                        iconName = "affectDmg";
                    case 51, 54, 55, 56, 57, 58, 108, 109, 110, 112, 118, 121, 122, 132:
                        dmgUps = count;
                        continue;
                    case 53:
                        iconName = "affectDef";
                    case 60:
                        lifeRatio = this.getLifeRatio();
                        propsPrct = cast((cast Data.item.byId.get("Pokecharge") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.prct, Float);
                        if (propsPrct < lifeRatio) {
                            continue;
                        }
                        iconName = "affectPokemonedOk";
                    case 75:
                        iconName = "skull";
                    case 85:
                        iconName = "affectTaunt";
                    case 87:
                        iconName = "affectNetworking";
                    case 88:
                        iconName = (this.affects[94].length > 0 ? "affectFireBlue" : "affectFire");
                    case 89:
                        iconName = "affectBleed";
                    case 90:
                        iconName = "affectPoison";
                    case 91:
                        iconName = "affectShock";
                    case 94:
                        iconName = "affectOil";
                    case 103:
                        iconName = "affectScoreBonus";
                    case 106:
                        iconName = "affectMark";
                    case 107:
                        iconName = "affectDmg";
                    case 120:
                        iconName = "partialBlock";
                    case 126:
                        iconName = "affectFlyingSword";
                    case 127:
                        iconName = "affectNotFlyingSword";
                    case 128:
                        iconName = "hardLightGunMark";
                    case 130:
                        iconName = "affectSuperBleed";
                    case 133:
                        iconName = "affectSlow";
                    case 134:
                        iconName = "affectBerserker";
                    case 135:
                        iconName = "affectMobiusString";
                    case 137:
                        iconName = "affectWet";
                    default:
                        continue;
                }
                for (affInf in aff) {
                    if (iconName != null) {
                        var assetsGameElements: SpriteLib;
                        assetsGameElements = Assets.gameElements;
                        var sbUi2: HSpriteBatch;
                        sbUi2 = this._level.sbUi;
                        if (sbUi2.tile.isDisposed() && assetsGameElements.pages.length == 1) {
                            sbUi2.tile.setTexture(assetsGameElements.pages[0].innerTex);
                        }
                        var hSpriteBE: HSpriteBE;
                        hSpriteBE = new HSpriteBE(sbUi2, assetsGameElements, iconName, 0);
                        var pivot2: SpritePivot;
                        pivot2 = hSpriteBE.pivot;
                        pivot2.centerFactorX = 0.0;
                        pivot2.centerFactorY = 0.0;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                        hSpriteBE.updateTile();
                        if (hSpriteBE._animManager == null) {
                            hSpriteBE._animManager = new AnimManager(hSpriteBE);
                            if (hSpriteBE.batch != null) {
                                hSpriteBE.batch.hasUpdate = true;
                            }
                            if (hSpriteBE.onAnimManAlloc != null) {
                                hSpriteBE.onAnimManAlloc(hSpriteBE._animManager);
                            }
                        }
                        hSpriteBE._animManager.play(iconName, 99999, null);
                        var s: StatusIcon;
                        s = new StatusIcon(hSpriteBE);
                        s.needToBlink = () -> this.statusNeedsToBlink(affInf, null);
                        this.icons.push(s);
                    }
                }
            }
        }
        if (dmgUps > 0) {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var sbUi3: HSpriteBatch = this._level.sbUi;
            if (sbUi3.tile.isDisposed() && assetsGameElements2.pages.length == 1) {
                sbUi3.tile.setTexture(assetsGameElements2.pages[0].innerTex);
            }
            var var151: String = switch (dmgUps) {
                case 1: "affectDmgUp0";
                case 2: "affectDmgUp1";
                case 3: "affectDmgUp2";
                default: "affectDmgUp3";
            }
            var i1: HSpriteBE = new HSpriteBE(sbUi3, assetsGameElements2, var151, 0);
            var i1Pivot: SpritePivot = i1.pivot;
            i1Pivot.centerFactorX = 0.0;
            i1Pivot.centerFactorY = 0.0;
            i1Pivot.usingFactor = true;
            i1Pivot.isUndefined = false;
            i1.updateTile();
            if (i1 != null) {
                this.icons.push(new StatusIcon(i1));
            }
        }
        for (k in this.customStatuses) {
            var assetsGameElements3: SpriteLib;
            assetsGameElements3 = Assets.gameElements;
            var sbUi4: HSpriteBatch;
            sbUi4 = this._level.sbUi;
            var tile2: h2d.Tile;
            tile2 = sbUi4.tile;
            if (sbUi4.tile.isDisposed() && assetsGameElements3.pages.length == 1) {
                sbUi4.tile.setTexture(assetsGameElements3.pages[0].innerTex);
            }
            var hSpriteBE2: HSpriteBE;
            hSpriteBE2 = new HSpriteBE(sbUi4, assetsGameElements3, k, 0);
            var pivot3: SpritePivot;
            pivot3 = hSpriteBE2.pivot;
            pivot3.centerFactorX = 0.0;
            pivot3.centerFactorY = 0.0;
            pivot3.usingFactor = true;
            pivot3.isUndefined = false;
            hSpriteBE2.updateTile();
            var s1: StatusIcon;
            s1 = new StatusIcon(hSpriteBE2);
            s1.needToBlink = () -> this.statusNeedsToBlink(null, k);
            this.icons.push(s1);
        }
        if (Std.is(this, en.Hero) && (cast this : en.Hero).hasAnySpeedBuff() && (cast this : en.Hero).inventory.hasItem("P_SpeedHeal")) {
            var icons2: Array<StatusIcon> = cast this.icons;
            var assetsGameElements4: SpriteLib = Assets.gameElements;
            var sbUi5: HSpriteBatch = this._level.sbUi;
            if (sbUi5.tile.isDisposed() && assetsGameElements4.pages.length == 1) {
                sbUi5.tile.setTexture(assetsGameElements4.pages[0].innerTex);
            }
            var hSpriteBE3: HSpriteBE = new HSpriteBE(sbUi5, assetsGameElements4, "hitHeal", 0);
            var pivot4: SpritePivot = hSpriteBE3.pivot;
            pivot4.centerFactorX = 0.0;
            pivot4.centerFactorY = 0.0;
            pivot4.usingFactor = true;
            pivot4.isUndefined = false;
            hSpriteBE3.updateTile();
            if (hSpriteBE3._animManager == null) {
                hSpriteBE3._animManager = new AnimManager(hSpriteBE3);
                if (hSpriteBE3.batch != null) {
                    hSpriteBE3.batch.hasUpdate = true;
                }
                if (hSpriteBE3.onAnimManAlloc != null) {
                    hSpriteBE3.onAnimManAlloc(hSpriteBE3._animManager);
                }
            }
            hSpriteBE3._animManager.play("hitHeal", 99999, null);
            icons2.push(new StatusIcon(hSpriteBE3));
        }
        this.postUpdateIcons();
    }

    public function statusNeedsToBlink(pa: { var a: Int; var t: Float; var uniqId: Int; var val: Float; }, s: String): Bool {
        if (pa != null && pa.a == 103 && pa.t <= 180.0) {
            return true;
        }
        return false;
    }

    public function updateSpriteClonesVector(): Void {
        var allClones: Array<Array<Dynamic>> = [this.iceClones, this.necromancyClones, this.rockClones];
        var length: Int = 0;
        for (cloneVector in allClones) {
            var var27: Int;
            if (cloneVector != null) {
                var27 = cloneVector.length;
            } else {
                var27 = 0;
            }
            length += var27;
        }
        if (length == 0) {
            this.spriteClones = null;
            return;
        }
        var var32: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }> = ([] : Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>);
        if (length > 0) {
            var32[length - 1] = null;
        }
        this.spriteClones = var32;
        var index: Int = 0;
        var allClonesLength: Int = allClones.length;
        for (i in 0...allClonesLength) {
            if (allClones[i] == null) {
                continue;
            }
            (cast this.spriteClones : hl.types.ArrayBase).blit(index, cast allClones[i], 0, allClones[i].length);
            index += allClones[i].length;
        }
    }

    public function initIceClones(): Void {
        if (this.iceClones != null || this.spr == null) {
            return;
        }
        var e: HSprite;
        var var47: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }> = ([] : Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>);
        var47[3] = null;
        this.iceClones = var47;
        var iceClonesLength: Int = this.iceClones.length;
        for (i in 0...iceClonesLength) {
            var var13: Null<Int>;
            var13 = this.spr.frame;
            if (var13 == null) {
                var13 = 0;
            }
            e = new HSprite(this.spr.lib, this.spr.groupName, var13, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this._level.scroller.addChildAt(e, this.curLayer);
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            e.pivot.copyFrom(this.spr.pivot);
            var var30: Null<Float>;
            var30 = cast 1;
            var var31: Null<Float>;
            var31 = null;
            if (var30 == null) {
                var30 = 1.0;
            }
            if (null == null) {
                var31 = 1.0 - cast(var30, Float);
            }
            var var68: Float;
            var68 = cast(var30, Float) * (cast 133) / 255.0;
            var var72: Float;
            var72 = cast(var30, Float) * (cast 122) / 255.0;
            var var76: Float;
            var76 = cast(var30, Float) * (cast 197) / 255.0;
            var var40: hl.Bytes;
            var40 = new hl.Bytes(128);
            var40.setF64(0 << 3, cast(var31, Float) + var68);
            var var81: Int;
            var81 = 0 + 1;
            var40.setF64(var81 << 3, var72);
            var var84: Int;
            var84 = var81 + 1;
            var40.setF64(var84 << 3, var76);
            var var87: Int;
            var87 = var84 + 1;
            var40.setF64(var87 << 3, 0.0);
            var var91: Int;
            var91 = var87 + 1;
            var40.setF64(var91 << 3, var68);
            var var94: Int;
            var94 = var91 + 1;
            var40.setF64(var94 << 3, cast(var31, Float) + var72);
            var var99: Int;
            var99 = var94 + 1;
            var40.setF64(var99 << 3, var76);
            var var102: Int;
            var102 = var99 + 1;
            var40.setF64(var102 << 3, 0.0);
            var var106: Int;
            var106 = var102 + 1;
            var40.setF64(var106 << 3, var68);
            var var109: Int;
            var109 = var106 + 1;
            var40.setF64(var109 << 3, var72);
            var var112: Int;
            var112 = var109 + 1;
            var40.setF64(var112 << 3, cast(var31, Float) + var76);
            var var117: Int;
            var117 = var112 + 1;
            var40.setF64(var117 << 3, 0.0);
            var var121: Int;
            var121 = var117 + 1;
            var40.setF64(var121 << 3, 0.0);
            var var125: Int;
            var125 = var121 + 1;
            var40.setF64(var125 << 3, 0.0);
            var var129: Int;
            var129 = var125 + 1;
            var40.setF64(var129 << 3, 0.0);
            var40.setF64(var129 + 1 << 3, 1.0);
            e.set_colorMatrix(h3d.Matrix.L(cast hl.types.ArrayBase.allocF64(var40, 16)));
            e.blendMode = h2d.BlendMode.Add;
            e.alpha = 0.3;
            var var142: Float;
            var142 = Math.random() * 0.04;
            var var149: Float;
            var149 = Std.random(2) * 2 - 1;
            e.posChanged = true;
            e.rotation = var142 * var149;
            e.set_visible(this.affects[23].length > 0);
            var iceClones2: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
            iceClones2 = cast this.iceClones;
            var var163: { var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; };
            var163 = cast {};
            var163.e = e;
            var163.offX = (i % 2 == 0 ? -2.0 : 1.0);
            var163.offY = (((i + 1) : Int) % 2 == 0 ? -2.0 : 1.0);
            var163.scaleBonus = 0.07;
            var163.notActualClone = false;
            var163.followHead = false;
            iceClones2[i] = var163;
        }
        this.updateSpriteClonesVector();
        if (this.affects[23].length > 0 && this.spr._animManager != null) {
            this.spr.get_anim().suspend();
        }
    }

    public function initNecromancyClones(): Void {
        if (this.necromancyClones != null || this.spr == null) {
            return;
        }
        var color: Int = -13238180;
        var nbClones: Int = Std.int(cast 3) * 4;
        var var61: Int = nbClones + 2;
        var e: HSprite;
        var var63: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }> = ([] : Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>);
        if (var61 > 0) {
            var63[var61 - 1] = null;
        }
        this.necromancyClones = var63;
        for (i in 0...nbClones) {
            var var17: Null<Int>;
            var17 = this.spr.frame;
            if (var17 == null) {
                var17 = 0;
            }
            e = new HSprite(this.spr.lib, this.spr.groupName, var17, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this._level.scroller.addChildAt(e, this.curLayer);
            this._level.scroller.under(e);
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            e.pivot.copyFrom(this.spr.pivot);
            var var33: Null<Float>;
            var33 = cast 1;
            var var34: Null<Float>;
            var34 = null;
            if (var33 == null) {
                var33 = 1.0;
            }
            if (null == null) {
                var34 = 1.0 - cast(var33, Float);
            }
            var var92: Float;
            var92 = cast(var33, Float) * (color >> 16 & 255) / 255.0;
            var var96: Float;
            var96 = cast(var33, Float) * (color >> 8 & 255) / 255.0;
            var var100: Float;
            var100 = cast(var33, Float) * (color & 255) / 255.0;
            var var43: hl.Bytes;
            var43 = new hl.Bytes(128);
            var43.setF64(0 << 3, cast(var34, Float) + var92);
            var var106: Int;
            var106 = 0 + 1;
            var43.setF64(var106 << 3, var96);
            var var109: Int;
            var109 = var106 + 1;
            var43.setF64(var109 << 3, var100);
            var var112: Int;
            var112 = var109 + 1;
            var43.setF64(var112 << 3, 0.0);
            var var116: Int;
            var116 = var112 + 1;
            var43.setF64(var116 << 3, var92);
            var var119: Int;
            var119 = var116 + 1;
            var43.setF64(var119 << 3, cast(var34, Float) + var96);
            var var124: Int;
            var124 = var119 + 1;
            var43.setF64(var124 << 3, var100);
            var var127: Int;
            var127 = var124 + 1;
            var43.setF64(var127 << 3, 0.0);
            var var131: Int;
            var131 = var127 + 1;
            var43.setF64(var131 << 3, var92);
            var var134: Int;
            var134 = var131 + 1;
            var43.setF64(var134 << 3, var96);
            var var137: Int;
            var137 = var134 + 1;
            var43.setF64(var137 << 3, cast(var34, Float) + var100);
            var var142: Int;
            var142 = var137 + 1;
            var43.setF64(var142 << 3, 0.0);
            var var146: Int;
            var146 = var142 + 1;
            var43.setF64(var146 << 3, 0.0);
            var var150: Int;
            var150 = var146 + 1;
            var43.setF64(var150 << 3, 0.0);
            var var154: Int;
            var154 = var150 + 1;
            var43.setF64(var154 << 3, 0.0);
            var43.setF64(var154 + 1 << 3, 1.0);
            e.set_colorMatrix(h3d.Matrix.L(cast hl.types.ArrayBase.allocF64(var43, 16)));
            e.blendMode = h2d.BlendMode.Add;
            e.alpha = 0.1;
            e.set_visible(this.affects[79].length > 0);
            var var176: Float;
            var176 = i / 4.0;
            var distPixel: Int;
            if (var176 >= 0.0) {
                distPixel = Std.int(var176);
            } else {
                var var178: Int;
                var178 = Std.int(var176);
                distPixel = (var176 == var178 ? var178 : var178 - 1);
            }
            var necromancyClones2: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>;
            necromancyClones2 = cast this.necromancyClones;
            var var182: Int;
            var182 = i % 4;
            var var188: Int;
            var var190: Int;
            switch (var182) {
                case 0, 1:
                case 2, 3:
                    var188 = i % 4;
                    var190 = switch (var188) {
                        case 0, 3: -1;
                        case 1, 2: 1;
                        default: 0;
                    }
                    necromancyClones2[i] = { e: e, offX: distPixel * -1, offY: distPixel * var190, scaleBonus: cast 0, notActualClone: false, followHead: false };
                    continue;
                default:
                    var188 = i % 4;
                    var190 = switch (var188) {
                        case 0, 3: -1;
                        case 1, 2: 1;
                        default: 0;
                    }
                    necromancyClones2[i] = { e: e, offX: distPixel * 0, offY: distPixel * var190, scaleBonus: cast 0, notActualClone: false, followHead: false };
                    continue;
            }
            var188 = i % 4;
            var190 = switch (var188) {
                case 0, 3: -1;
                case 1, 2: 1;
                default: 0;
            }
            necromancyClones2[i] = { e: e, offX: distPixel * 1, offY: distPixel * var190, scaleBonus: cast 0, notActualClone: false, followHead: false };
        }
        var distHalo: Float = -(cast 1) * this.sprScaleY * 24.0;
        var colorHalo: Int = -3505411;
        var var209: Null<Int> = 0;
        var var211: Null<Float> = 0.5;
        var var213: Null<Float> = 0.0;
        if (var213 == null) {
            var213 = 0.0;
        }
        if (var211 == null) {
            var211 = 0.0;
        }
        if (var209 == null) {
            var209 = 0;
        }
        var e1: HSprite = new HSprite(Assets.fx, "fxRaisedHalo", var209, null);
        if (null != null) {
            null.addChild(e1);
        }
        var e1Pivot: SpritePivot = e1.pivot;
        e1Pivot.centerFactorX = cast(var211, Float);
        e1Pivot.centerFactorY = cast(var213, Float);
        e1Pivot.usingFactor = true;
        e1Pivot.isUndefined = false;
        if (null != null) {
            e1.smooth = null;
        }
        this._level.scroller.addChildAt(e1, this.curLayer);
        this._level.scroller.under(e1);
        var var235: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var235[0] = cast { inner: colorHalo };
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var235);
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast e1.addShader(glowShader) : GlowKey);
        e1.set_visible(this.affects[79].length > 0);
        this.necromancyClones[nbClones] = { e: e1, offX: cast 0, offY: distHalo, scaleBonus: cast 0, notActualClone: true, followHead: true };
        var var253: Null<Int> = 0;
        var var255: Null<Float> = 0.5;
        var var257: Null<Float> = 0.0;
        if (var257 == null) {
            var257 = 0.0;
        }
        if (var255 == null) {
            var255 = 0.0;
        }
        if (var253 == null) {
            var253 = 0;
        }
        var e11: HSprite = new HSprite(Assets.fx, "fxRaisedHaloGlow", var253, null);
        if (null != null) {
            null.addChild(e11);
        }
        var e11Pivot: SpritePivot = e11.pivot;
        e11Pivot.centerFactorX = cast(var255, Float);
        e11Pivot.centerFactorY = cast(var257, Float);
        e11Pivot.usingFactor = true;
        e11Pivot.isUndefined = false;
        if (null != null) {
            e11.smooth = null;
        }
        this._level.scroller.addChildAt(e11, this.curLayer);
        this._level.scroller.under(e11);
        e11.blendMode = h2d.BlendMode.Add;
        e11.alpha = 0.5;
        e11.set_visible(this.affects[79].length > 0);
        this.necromancyClones[nbClones + 1] = { e: e11, offX: cast 0, offY: distHalo, scaleBonus: cast 0, notActualClone: true, followHead: true };
        this.updateSpriteClonesVector();
        if (this.affects[23].length > 0 && this.spr._animManager != null) {
            this.spr.get_anim().suspend();
        }
    }

    public function initRockClones(): Void {
        if (this.rockClones != null || this.spr == null) {
            return;
        }
        var e: HSprite;
        var offX: Int;
        var offY: Int;
        var var55: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }> = ([] : Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }>);
        var55[5] = null;
        this.rockClones = var55;
        var rockClonesLength: Int = this.rockClones.length;
        for (i in 0...rockClonesLength) {
            var var13: Null<Int>;
            var13 = this.spr.frame;
            if (var13 == null) {
                var13 = 0;
            }
            e = new HSprite(this.spr.lib, this.spr.groupName, var13, null);
            if (null != null) {
                null.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            e.pivot.copyFrom(this.spr.pivot);
            offX = 0;
            offY = 0;
            if (i == 0) {
                this._level.scroller.addChildAt(e, this.curLayer);
                this._level.scroller.over(e);
                var colorMapShader: ColorMap;
                colorMapShader = (cast this.spr.getShader(ColorMap) : ColorMap);
                if (colorMapShader != null) {
                    (cast e.addShader(colorMapShader) : ColorMap);
                }
                (cast e.addShader(new GradientHiLo(4934475, 11842740, null)) : GradientHiLo);
                if (this.nrmShader != null) {
                    (cast e.addShader(new NormalMap(this.nrmShader.texture__)) : NormalMap);
                }
                (cast e.addShader(new DirLighted()) : DirLighted);
                e.alpha = 1.0;
                e.blendMode = h2d.BlendMode.None;
            } else {
                this._level.scroller.addChildAt(e, this.curLayer);
                this._level.scroller.under(e);
                var var86: Null<Float>;
                var86 = cast 1;
                var var44: Null<Float>;
                var44 = null;
                if (var86 == null) {
                    var86 = 1.0;
                }
                if (null == null) {
                    var44 = 1.0 - cast(var86, Float);
                }
                var var97: Float;
                var97 = cast(var86, Float) * (cast 132) / 255.0;
                var var101: Float;
                var101 = cast(var86, Float) * (cast 133) / 255.0;
                var var105: Float;
                var105 = cast(var86, Float) * (cast 168) / 255.0;
                e.set_colorMatrix(h3d.Matrix.L([cast(var44, Float) + var97, var101, var105, 0.0, var97, cast(var44, Float) + var101, var105, 0.0, var97, var101, cast(var44, Float) + var105, 0.0, 0.0, 0.0, 0.0, 1.0]));
                e.alpha = 0.15;
                e.blendMode = h2d.BlendMode.Add;
                offX = (i % 2 == 0 ? -1 : 1);
                offY = (((i + 1) : Int) % 2 == 0 ? -1 : 1);
            }
            e.set_visible(true);
            this.rockClones[i] = { e: e, offX: offX, offY: offY, scaleBonus: 0.0, notActualClone: false, followHead: false };
        }
        this.updateSpriteClonesVector();
    }

    public function addTickAreaAffectInFront(a: Int, dist: Null<Int> = 2, aDurationS: Float, aValue: Float): Void {
        var var14: Int = cast(dist, Int) + 1;
        for (dx in 0...var14) {
            this._level.addTickAreaAffectS(this.cx + this.dir * dx, this.cy, a, aDurationS, aValue);
            this._level.addTickAreaAffectS(this.cx + this.dir * dx, this.cy - 1, a, aDurationS, aValue);
            this._level.addTickAreaAffectS(this.cx + this.dir * dx, this.cy - 2, a, aDurationS, aValue);
        }
    }

    public function oilExplosion(): Void {
        var cd2: tool.Cooldown = this.cd;
        var var23: Float = 0.6 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(6291456)) {
            var9 = true;
        } else {
            var var26: Float = Math.ffloor(var23 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(6291456);
            if (get2 != null && var26 < get2.frames && false) {
            } else {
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
                        var cdInst: tool.Cooldown.CdInst;
                        cdInst = new tool.Cooldown.CdInst(6291456, var26);
                        cd2.fastCheck.set(6291456, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9) {
            return;
        }
        var r: Int = 5;
        Bresenham.iterateDisc(this.cx, this.cy, r, (this_, x) -> {
        var var4: LevelMap;
        var var11: LevelMap;
        var var67: Bool;
        var var106: Float;
        var var116: Float;
        var var119: Float;
        var var121: Float;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.map;
        }
        if (this_ < 0 || this_ >= var4.wid || x + 1 < 0 || x + 1 >= var4.hei || var4.collisions[this_ + (x + 1) * var4.wid] & 1 != 0) {
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            var67 = !(this_ < 0 || this_ >= var11.wid || x < 0 || x >= var11.hei || var11.collisions[this_ + x * var11.wid] & 1 != 0);
        } else {
            var67 = false;
        }
        if (var67) {
            var var71: Float = this.cx + this.xr;
            var var80: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
            var var83: Float = this_ + 0.5;
            var var85: Float = x + 0.5;
            if (Math.sqrt((var71 - var83) * (var71 - var83) + (var80 - var85) * (var80 - var85)) < r * 0.5 || Std.random(100) < 50) {
                if (this.sightCheckCase(this_, x, false, null)) {
                    var106 = this.cx + this.xr;
                    var116 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                    var119 = this_ + 0.5;
                    var121 = x + 0.5;
                    this._level.addAreaAffectS(this_, x, 4.0 + 6.0 * (1.0 - Math.sqrt((var106 - var119) * (var106 - var119) + (var116 - var121) * (var116 - var121)) / r), 88, 2.0, 15.0, null);
                }
            }
        }
        return;
    });
        this.multiplyAffect(94, 0.66);
        if (this.countAffect(88) == 1) {
            this.minTimeAffect(88, 0.7);
        }
        this._level.fx.oilDeflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24 * r);
    }

    public function colorBlend(m: h3d.Matrix, c: Int, q: Float): Void {
        if (m == null) {
            return;
        }
        var nq: Float = 1.0 - q;
        m._11 = nq;
        m._22 = nq;
        m._33 = nq;
        m._41 = (c >> 16 & 255) / 255.0 * q;
        m._42 = (c >> 8 & 255) / 255.0 * q;
        m._43 = (c & 255) / 255.0 * q;
    }

    public function colorBlink(c: Int, pow_: Null<Float> = 1.0, t: Null<Float> = 0.1): Void {
        var spr: HSprite;
        if (this.damageSprOverride != null) {
            spr = this.damageSprOverride;
        } else {
            spr = this.spr;
        }
        if (this.destroyed || spr == null) {
            return;
        }
        if (spr.get_colorMatrix() == null) {
            spr.set_colorMatrix(h3d.Matrix.I());
        }
        var blinkPow: Array<Null<Float>> = [pow_];
        var tw2: Tweenie = this.tw;
        var var17: (Void -> Dynamic) = () -> blinkPow[0];
        var var18: (Void -> Float);
        if (var17 == null) {
            var18 = null;
        } else {
            var18 = () -> cast(var17(), Float);
        }
        var var19: ((Dynamic) -> Void) = (_setV) -> blinkPow[0] = _setV;
        var var20: ((Float) -> Void);
        var20 = var19;
        var _tween: Tween = Tweenie.inlineL357(tw2, var18, var20, null, 0.0, cast(t, Float) * 1000.0);
        var tween: Tween = _tween;
        _tween.onUpdate = () -> __anon_6874(__ClosureCtx_5117.Ctx(c, spr, blinkPow, _tween, this));
        _tween.onEnd = () -> __anon_6875(__ClosureCtx_5119.Ctx(spr, this));
    }

    public function globalShieldFx(): Void {
        this._level.fx.globalShield(this, 15305619, 1.0, this.getHighestAffectDurationS(28) <= 1.0 && this.cd.fastCheck.exists(14680064), null);
    }

    public function postUpdateIcons(): Void {
        var i: Int = 0;
        var var22: Int = 12 - (this.icons.length - 1) * 2;
        var w: Int = (var22 < 2 ? 2 : var22);
        for (e in this.icons) {
            var var34: Float;
            var34 = this.get_headX() - (this.icons.length - 1) * w * 0.5 + i * w;
            var var16: pr.Game;
            var16 = pr.Game.ME;
            var ftime2: Float;
            ftime2 = var16.ftime;
            var var38: Float;
            var38 = Math.cos(var16.ftime * 0.03);
            e.set_x(var34 + var38 * 2.0);
            var var45: Float;
            var45 = this.get_headY() - 25.0;
            var var47: pr.Game;
            var47 = pr.Game.ME;
            var ftime3: Float;
            ftime3 = var47.ftime;
            var var51: Float;
            var51 = Math.sin(var47.ftime * 0.1);
            e.set_y(var45 + var51 * 2.0);
            e.alpha = this.sprAlpha * this.invisibilityAlpha;
            e.set_visible(this.visible);
            i++;
        }
    }

    public function postUpdate(): Void {
        if (this.spr != null) {
            this.spriteUpdate();
        }
        if (this.life > 0 && !this.destroyed) {
            this.postUpdateIcons();
        }
        if (this.lifeBar != null) {
            var lifeBar2: LifeBar = this.lifeBar;
            lifeBar2.visible = this.life > 0 && this.life < this.maxLife && !ui.Console.ME.flags.exists(ui.Console.HIDE_UI);
            lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
            for (var53 in lifeBar2.lines) {
                var53.visible = lifeBar2.visible;
            }
            var lifeBar3: LifeBar = this.lifeBar;
            var life2: Float = this.life;
            if (lifeBar3.lastV != life2) {
                lifeBar3.lastPause = 12.0;
                var lastMaxScaleX: Float;
                lastMaxScaleX = lifeBar3.lastMax.scaleX;
                var barScaleX: Float;
                barScaleX = lifeBar3.bar.scaleX;
                var lastMax2: HSpriteBE;
                lastMax2 = lifeBar3.lastMax;
                var var23: Float;
                if (barScaleX < lastMaxScaleX) {
                    var23 = lastMaxScaleX;
                } else {
                    var23 = barScaleX;
                }
                lastMax2.scaleX = var23;
            }
            lifeBar3.lastV = life2;
            var var63: Float = life2 / lifeBar3.max;
            lifeBar3.bar.scaleX = (var63 < 0.0 ? 0.0 : (var63 > 1.0 ? 1.0 : var63)) * (lifeBar3.wid - lifeBar3.padding * 2) / lifeBar3.bar.t.width;
            lifeBar3.bar.scaleY = (lifeBar3.hei - lifeBar3.padding * 2) / lifeBar3.bar.t.height;
            lifeBar3.lastMax.scaleY = lifeBar3.bar.scaleY;
            var lifeBar4: LifeBar = this.lifeBar;
            var var101: Int = Std.int(this.spr.x - this.lifeBar.wid * 0.5);
            lifeBar4.x = var101;
            var outline2: HSpriteBE = lifeBar4.outline;
            outline2.x = lifeBar4.x;
            outline2.y = lifeBar4.y;
            var bg2: HSpriteBE = lifeBar4.bg;
            bg2.x = lifeBar4.x + lifeBar4.padding;
            bg2.y = lifeBar4.y + lifeBar4.padding;
            var bar2: HSpriteBE = lifeBar4.bar;
            bar2.x = lifeBar4.x + lifeBar4.padding;
            bar2.y = lifeBar4.y + lifeBar4.padding;
            var lastMax3: HSpriteBE = lifeBar4.lastMax;
            lastMax3.x = lifeBar4.bar.x;
            lastMax3.y = lifeBar4.bar.y;
            var var140: Float = (lifeBar4.wid - lifeBar4.padding * 2) / (lifeBar4.lines.length + 1);
            var var141: Int = 1;
            for (var145 in lifeBar4.lines) {
                var145.x = lifeBar4.x + lifeBar4.padding + var140 * var141;
                var145.y = lifeBar4.y;
                var141++;
            }
            if (this.lifeBarAbove) {
                var lifeBar5: LifeBar;
                lifeBar5 = this.lifeBar;
                var var163: Int;
                var163 = Std.int(this.spr.y - this.hei - 10.0);
                lifeBar5.y = var163;
                var outline3: HSpriteBE;
                outline3 = lifeBar5.outline;
                outline3.x = lifeBar5.x;
                outline3.y = lifeBar5.y;
                var bg3: HSpriteBE;
                bg3 = lifeBar5.bg;
                bg3.x = lifeBar5.x + lifeBar5.padding;
                bg3.y = lifeBar5.y + lifeBar5.padding;
                var bar3: HSpriteBE;
                bar3 = lifeBar5.bar;
                bar3.x = lifeBar5.x + lifeBar5.padding;
                bar3.y = lifeBar5.y + lifeBar5.padding;
                var lastMax4: HSpriteBE;
                lastMax4 = lifeBar5.lastMax;
                lastMax4.x = lifeBar5.bar.x;
                lastMax4.y = lifeBar5.bar.y;
                var var202: Float;
                var202 = (lifeBar5.wid - lifeBar5.padding * 2) / (lifeBar5.lines.length + 1);
                var var203: Int;
                var203 = 1;
                for (var208 in lifeBar5.lines) {
                    var208.x = lifeBar5.x + lifeBar5.padding + var202 * var203;
                    var208.y = lifeBar5.y;
                    var203++;
                }
            } else {
                var lifeBar6: LifeBar;
                lifeBar6 = this.lifeBar;
                var var224: Int;
                var224 = Std.int(this.spr.y + 2.0);
                lifeBar6.y = var224;
                var outline4: HSpriteBE;
                outline4 = lifeBar6.outline;
                outline4.x = lifeBar6.x;
                outline4.y = lifeBar6.y;
                var bg4: HSpriteBE;
                bg4 = lifeBar6.bg;
                bg4.x = lifeBar6.x + lifeBar6.padding;
                bg4.y = lifeBar6.y + lifeBar6.padding;
                var bar4: HSpriteBE;
                bar4 = lifeBar6.bar;
                bar4.x = lifeBar6.x + lifeBar6.padding;
                bar4.y = lifeBar6.y + lifeBar6.padding;
                var lastMax5: HSpriteBE;
                lastMax5 = lifeBar6.lastMax;
                lastMax5.x = lifeBar6.bar.x;
                lastMax5.y = lifeBar6.bar.y;
                var var263: Float;
                var263 = (lifeBar6.wid - lifeBar6.padding * 2) / (lifeBar6.lines.length + 1);
                var var264: Int;
                var264 = 1;
                for (var269 in lifeBar6.lines) {
                    var269.x = lifeBar6.x + lifeBar6.padding + var263 * var264;
                    var269.y = lifeBar6.y;
                    var264++;
                }
            }
            this.lifeBar.update(this.get_tmod());
        }
        if (this.spr != null) {
            var var305: HSprite;
            var var317: Float;
            if (this.affects[23].length > 0 && this.getHighestAffectDurationS(23) <= 0.5) {
                var305 = this.spr;
                var317 = var305.x + Std.random(2) * (Std.random(2) * 2 - 1);
                var305.posChanged = true;
                var305.x = var317;
            } else {
                if (this.affects[46].length > 0 && this.getHighestAffectDurationS(46) <= 0.5) {
                    var305 = this.spr;
                    var317 = var305.x + Std.random(2) * (Std.random(2) * 2 - 1);
                    var305.posChanged = true;
                    var305.x = var317;
                }
            }
        }
        var var354: Bool;
        if (this.affects[48].length > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var329: Float = 0.1 * this.cd.baseFps;
            var var31: Bool;
            if (cd2.fastCheck.exists(211812352)) {
                var31 = true;
            } else {
                var var336: Float;
                var336 = Math.ffloor(var329 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.CdInst;
                get2 = cd2.fastCheck.get(211812352);
                if (get2 != null && var336 < get2.frames && false) {
                } else {
                    if (var336 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var336;
                        } else {
                            var cdInst: tool.Cooldown.CdInst;
                            cdInst = new tool.Cooldown.CdInst(211812352, var336);
                            cd2.fastCheck.set(211812352, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var31 = false;
            }
            var354 = !var31;
        } else {
            var354 = false;
        }
        if (var354) {
            this._level.fx.invisibility(this);
        }
        var var397: Bool;
        if (this.affects[28].length > 0) {
            var cd3: tool.Cooldown = this.cd;
            var var368: Float = 0.06 * this.cd.baseFps;
            var var372: Bool;
            if (cd3.fastCheck.exists(213909504)) {
                var372 = true;
            } else {
                var var377: Float;
                var377 = Math.ffloor(var368 * 1000.0) / 1000.0;
                var get3: tool.Cooldown.CdInst;
                get3 = cd3.fastCheck.get(213909504);
                if (get3 != null && var377 < get3.frames && false) {
                } else {
                    if (var377 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var377;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(213909504, var377);
                            cd3.fastCheck.set(213909504, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var372 = false;
            }
            var397 = !var372;
        } else {
            var397 = false;
        }
        if (var397) {
            this.globalShieldFx();
        }
        var var444: Bool;
        if (this.affects[79].length > 0) {
            var cd4: tool.Cooldown = this.cd;
            var var415: Float = (0.3 + Math.random() * 0.3) * this.cd.baseFps;
            var var419: Bool;
            if (cd4.fastCheck.exists(216006656)) {
                var419 = true;
            } else {
                var var424: Float;
                var424 = Math.ffloor(var415 * 1000.0) / 1000.0;
                var get4: tool.Cooldown.CdInst;
                get4 = cd4.fastCheck.get(216006656);
                if (get4 != null && var424 < get4.frames && false) {
                } else {
                    if (var424 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd4.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd4.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var424;
                        } else {
                            var cdInst3: tool.Cooldown.CdInst;
                            cdInst3 = new tool.Cooldown.CdInst(216006656, var424);
                            cd4.fastCheck.set(216006656, cdInst3);
                            cd4.cdList.push(cdInst3);
                        }
                    }
                }
                var419 = false;
            }
            var444 = !var419;
        } else {
            var444 = false;
        }
        if (var444) {
            this._level.fx.necromancySparkle(this);
        }
        if (this.gameplayLabel != null) {
            var gameplayLabel2: Text = this.gameplayLabel;
            var globalUiX: Float = Std.int(this.get_globalUiX());
            var var460: Int = Std.int(this.get_globalUiY() - (this.hei + 25.0) * this._level.scroller.scaleX);
            gameplayLabel2.posChanged = true;
            gameplayLabel2.x = globalUiX;
            gameplayLabel2.posChanged = true;
            gameplayLabel2.y = var460;
            this.gameplayLabel.set_visible(!ui.Console.ME.flags.exists(ui.Console.HIDE_UI) && this.visible);
            this.gameplayLabel.alpha = this.sprAlpha;
        }
        for (s in this.icons) {
            s.update(this.get_tmod());
        }
    }

    public function spriteUpdate(): Void {
        var var14: Bool;
        var var126: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var recoilX2: Float;
        var var142: Float;
        var var160: Bool;
        var var165: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var hitDistort2: Float;
        var var185: Float;
        var spr12: HSprite;
        var frameData2: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var25: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var outlineDummy2: HSprite;
        var sprLib: SpriteLib;
        var sprGroupName: String;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var281: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var284: LibGroup;
        var var287: FrameData;
        var outlineDummy3: HSprite;
        var outlineDummy4: HSprite;
        var outlineDummy5: HSprite;
        var outlineDummy6: HSprite;
        var outlineDummy7: HSprite;
        var outlineDummy8: HSprite;
        var outlineDummy9: HSprite;
        var outlineDummy10: HSprite;
        if (this.easeSpritePos) {
            var r: Float = this._level.accu * 0.5;
            var spr2: HSprite = this.spr;
            var lastSprX2: Float = this.lastSprX;
            var var62: Float = (this.get_targetSprPosX() - lastSprX2) * r + lastSprX2;
            spr2.posChanged = true;
            spr2.x = var62;
            var spr3: HSprite = this.spr;
            var lastSprY2: Float = this.lastSprY;
            var var69: Float = (this.get_targetSprPosY() - lastSprY2) * r + lastSprY2;
            spr3.posChanged = true;
            spr3.y = var69;
        } else {
            var spr4: HSprite = this.spr;
            var targetSprPosX: Float = this.get_targetSprPosX();
            var targetSprPosY: Float = this.get_targetSprPosY();
            spr4.posChanged = true;
            spr4.x = targetSprPosX;
            spr4.posChanged = true;
            spr4.y = targetSprPosY;
        }
        var spr5: HSprite = this.spr;
        var var10: Int = Math.round(this.spr.x);
        spr5.posChanged = true;
        spr5.x = var10;
        var spr6: HSprite = this.spr;
        var10 = Math.round(this.spr.y);
        spr6.posChanged = true;
        spr6.y = var10;
        var spr7: HSprite = this.spr;
        spr7.posChanged = true;
        spr7.scaleX = this.sprScaleX * this.dir;
        var spr8: HSprite = this.spr;
        spr8.posChanged = true;
        spr8.scaleY = this.sprScaleY;
        var spr9: HSprite = this.spr;
        var alpha2: Float = spr9.alpha;
        var var100: Float = this.sprAlpha * this.invisibilityAlpha - this.spr.alpha;
        spr9.alpha = alpha2 + var100 * 0.16;
        if (!this.isOutOfGame) {
            this.spr.set_visible(this.visible && this.spr.alpha > 0.03);
        }
        if (this.recoilX != 0.0) {
            var spr10: HSprite = this.spr;
            spr10.posChanged = true;
            spr10.x += this.recoilX;
            var cd2: tool.Cooldown = this.cd;
            var var121: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(207618048)) {
                var14 = true;
            } else {
                var126 = Math.ffloor(var121 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(207618048);
                if (get2 != null && var126 < get2.frames && false) {
                } else {
                    if (var126 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var126;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(207618048, var126);
                            cd2.fastCheck.set(207618048, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            if (var14) {
                recoilX2 = this.recoilX;
                var142 = (0.0 - this.recoilX) * 0.3;
                this.recoilX = recoilX2 + var142;
            }
        }
        if (this.hitDistort != 0.0) {
            var spr11: HSprite = this.spr;
            spr11.posChanged = true;
            spr11.scaleY = this.sprScaleY + this.hitDistort * 0.1;
            var cd3: tool.Cooldown = this.cd;
            var var157: Float = 0.1 * this.cd.baseFps;
            if (cd3.fastCheck.exists(209715200)) {
                var160 = true;
            } else {
                var165 = Math.ffloor(var157 * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(209715200);
                if (get3 != null && var165 < get3.frames && false) {
                } else {
                    if (var165 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var165;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(209715200, var165);
                            cd3.fastCheck.set(209715200, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                var160 = false;
            }
            if (var160) {
                hitDistort2 = this.hitDistort;
                var185 = (0.0 - this.hitDistort) * 0.4;
                this.hitDistort = hitDistort2 + var185;
                if (this.hitDistort <= 0.02) {
                    this.hitDistort = 0.0;
                    spr12 = this.spr;
                    spr12.posChanged = true;
                    spr12.scaleY = this.sprScaleY;
                }
            }
        }
        if (this.glitchShader != null) {
            var glitchShader2: Glitch = this.glitchShader;
            var spr13: HSprite = this.spr;
            if (!spr13.destroyed && spr13.lib != null && spr13.groupName != null && spr13.frameData != null) {
                frameData2 = spr13.frameData;
                spr13.rawTile.setPosition(frameData2.x, frameData2.y);
                spr13.rawTile.setSize(frameData2.wid, frameData2.hei);
                realX2 = frameData2.realX;
                realY2 = frameData2.realY;
                realWid2 = frameData2.realWid;
                realHei2 = frameData2.realHei;
                var25 = new h2d.col.IPoint();
                if (!spr13.pivot.isUndefined && !spr13.pivot.usingFactor) {
                    var25.x = -Std.int(spr13.pivot.coordX + realX2);
                    var25.y = -Std.int(spr13.pivot.coordY + realY2);
                } else {
                    if (!spr13.pivot.isUndefined && spr13.pivot.usingFactor) {
                        var25.x = -Std.int(realWid2 * spr13.pivot.centerFactorX + realX2);
                        var25.y = -Std.int(realHei2 * spr13.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = spr13.rawTile.width;
                rawTileHeight = spr13.rawTile.height;
                var25 = new h2d.col.IPoint();
                if (!spr13.pivot.isUndefined && !spr13.pivot.usingFactor) {
                    var25.x = -Std.int(spr13.pivot.coordX);
                    var25.y = -Std.int(spr13.pivot.coordY);
                } else {
                    if (!spr13.pivot.isUndefined && spr13.pivot.usingFactor) {
                        var25.x = -Std.int(rawTileWidth * spr13.pivot.centerFactorX);
                        var25.y = -Std.int(rawTileHeight * spr13.pivot.centerFactorY);
                    }
                }
            }
            spr13.rawTile.dx = var25.x;
            spr13.rawTile.dy = var25.y;
            glitchShader2.updateSpriteTexture(spr13.rawTile.innerTex);
        }
        if (this.nrmShader != null) {
            var nrmShaderScale__: h3d.Vector = this.nrmShader.scale__;
            nrmShaderScale__.x = (this.dir < 0 ? -1.0 : 1.0);
            nrmShaderScale__.y = 1.0;
            nrmShaderScale__.z = 1.0;
            nrmShaderScale__.w = 1.0;
        }
        if (this.outlineShader != null) {
            if (this.outlineDummy != null) {
                if (this.spr.blendMode != h2d.BlendMode.Add) {
                    this.enableOutline();
                } else {
                    if (this.outlineDummy.lib != this.spr.lib) {
                        outlineDummy2 = this.outlineDummy;
                        sprLib = this.spr.lib;
                        sprGroupName = this.spr.groupName;
                        var10 = this.spr.frame;
                        if (sprLib != null) {
                            if (sprLib.pages == null || sprLib.pages.length == 0) {
                                throw "sprite sheet has no backing texture, please generate one";
                            }
                            if (sprGroupName == null) {
                                outlineDummy2.groupName = null;
                                outlineDummy2.group = null;
                                outlineDummy2.frameData = null;
                            }
                            if (outlineDummy2.allocated && outlineDummy2.lib != null) {
                                outlineDummy2.lib.removeChild(outlineDummy2);
                            }
                            outlineDummy2.lib = sprLib;
                            if (outlineDummy2.allocated) {
                                outlineDummy2.lib.addChild(outlineDummy2);
                            }
                            if (outlineDummy2.pivot.isUndefined) {
                                pivot2 = outlineDummy2.pivot;
                                pivot2.centerFactorX = outlineDummy2.lib.defaultCenterX;
                                pivot2.centerFactorY = outlineDummy2.lib.defaultCenterY;
                                pivot2.usingFactor = true;
                                pivot2.isUndefined = false;
                            }
                        }
                        if (sprGroupName != null && sprGroupName != outlineDummy2.groupName) {
                            outlineDummy2.groupName = sprGroupName;
                        }
                        if (!outlineDummy2.destroyed && outlineDummy2.lib != null && outlineDummy2.groupName != null) {
                            lib3 = outlineDummy2.lib;
                            groupName2 = outlineDummy2.groupName;
                            if (groupName2 == null) {
                                var281 = lib3.currentGroup;
                            } else {
                                var281 = lib3.groups.get(groupName2);
                            }
                            outlineDummy2.group = var281;
                            lib2 = outlineDummy2.lib;
                            groupName3 = outlineDummy2.groupName;
                            if (groupName3 == null) {
                                var284 = lib2.currentGroup;
                            } else {
                                var284 = lib2.groups.get(groupName3);
                            }
                            if (var284 == null) {
                                var287 = null;
                            } else {
                                var287 = var284.frames[var10];
                            }
                            outlineDummy2.frameData = var287;
                            if (outlineDummy2.frameData == null) {
                                throw 'Unknown frame: ${outlineDummy2.groupName}($var10)';
                            }
                            if (outlineDummy2.rawTile == null) {
                                outlineDummy2.rawTile = outlineDummy2.lib.pages[outlineDummy2.frameData.page].clone();
                            } else {
                                outlineDummy2.rawTile.setTexture(outlineDummy2.lib.pages[outlineDummy2.frameData.page].innerTex);
                            }
                            if (outlineDummy2.lastPage != outlineDummy2.frameData.page && outlineDummy2.onPageChange != null) {
                                outlineDummy2.onPageChange();
                            }
                            outlineDummy2.lastPage = outlineDummy2.frameData.page;
                            outlineDummy2.setFrame(var10);
                        } else {
                            outlineDummy2.setEmptyTexture();
                        }
                        this.outlineDummy.pivot.copyFrom(this.spr.pivot);
                    }
                    outlineDummy3 = this.outlineDummy;
                    outlineDummy3.posChanged = true;
                    outlineDummy3.x = this.spr.x;
                    outlineDummy4 = this.outlineDummy;
                    outlineDummy4.posChanged = true;
                    outlineDummy4.y = this.spr.y;
                    outlineDummy5 = this.outlineDummy;
                    outlineDummy5.posChanged = true;
                    outlineDummy5.scaleX = this.spr.scaleX;
                    outlineDummy6 = this.outlineDummy;
                    outlineDummy6.posChanged = true;
                    outlineDummy6.scaleY = this.spr.scaleY;
                }
            } else {
                if (this.spr.blendMode == h2d.BlendMode.Add) {
                    this.outlineDummy = new HSprite(this.spr.lib, this.spr.groupName, this.spr.frame, null);
                    outlineDummy7 = this.outlineDummy;
                    outlineDummy7.posChanged = true;
                    outlineDummy7.x = this.spr.x;
                    outlineDummy8 = this.outlineDummy;
                    outlineDummy8.posChanged = true;
                    outlineDummy8.y = this.spr.y;
                    outlineDummy9 = this.outlineDummy;
                    outlineDummy9.posChanged = true;
                    outlineDummy9.scaleX = this.spr.scaleX;
                    outlineDummy10 = this.outlineDummy;
                    outlineDummy10.posChanged = true;
                    outlineDummy10.scaleY = this.spr.scaleY;
                    this.outlineDummy.pivot.copyFrom(this.spr.pivot);
                    this.outlineDummy.alpha = 0.0;
                    (cast this.outlineDummy.addShader(this.outlineShader) : Outline);
                    this.spr.removeShader(this.outlineShader);
                    this._level.scroller.addChildAt(this.outlineDummy, this.curLayer);
                }
            }
            this.outlineShader.sprScaleX__ = this.sprScaleX;
            this.outlineShader.sprScaleY__ = this.sprScaleY;
        }
    }

    public function beforeRender(): Void {
        if (this.spr != null && this.spriteClones != null) {
            var var4: Int = 0;
            var spriteClones2: Array<{ var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; }> = cast this.spriteClones;
            while (var4 < spriteClones2.length) {
                var length2: Int;
                length2 = spriteClones2.length;
                var c: { var e: HSprite; var followHead: Bool; var notActualClone: Bool; var offX: Float; var offY: Float; var scaleBonus: Float; };
                c = spriteClones2[var4];
                var4++;
                if (!c.notActualClone) {
                    c.e.pivot.copyFrom(this.spr.pivot);
                    var cE: HSprite;
                    cE = c.e;
                    var sprGroupName: String;
                    sprGroupName = this.spr.groupName;
                    var sprFrame: Int;
                    sprFrame = this.spr.frame;
                    if (null != null) {
                        if (null.pages == null || null.pages.length == 0) {
                            throw "sprite sheet has no backing texture, please generate one";
                        }
                        if (sprGroupName == null) {
                            cE.groupName = null;
                            cE.group = null;
                            cE.frameData = null;
                        }
                        if (cE.allocated && cE.lib != null) {
                            cE.lib.removeChild(cE);
                        }
                        cE.lib = null;
                        if (cE.allocated) {
                            cE.lib.addChild(cE);
                        }
                        if (cE.pivot.isUndefined) {
                            var pivot2: SpritePivot;
                            pivot2 = cE.pivot;
                            pivot2.centerFactorX = cE.lib.defaultCenterX;
                            pivot2.centerFactorY = cE.lib.defaultCenterY;
                            pivot2.usingFactor = true;
                            pivot2.isUndefined = false;
                        }
                    }
                    if (sprGroupName != null && sprGroupName != cE.groupName) {
                        cE.groupName = sprGroupName;
                    }
                    if (!cE.destroyed && cE.lib != null && cE.groupName != null) {
                        var lib3: SpriteLib;
                        lib3 = cE.lib;
                        var groupName2: String;
                        groupName2 = cE.groupName;
                        var var72: LibGroup;
                        if (groupName2 == null) {
                            var72 = lib3.currentGroup;
                        } else {
                            var72 = lib3.groups.get(groupName2);
                        }
                        cE.group = var72;
                        var lib2: SpriteLib;
                        lib2 = cE.lib;
                        var groupName3: String;
                        groupName3 = cE.groupName;
                        var var75: LibGroup;
                        if (groupName3 == null) {
                            var75 = lib2.currentGroup;
                        } else {
                            var75 = lib2.groups.get(groupName3);
                        }
                        var var78: FrameData;
                        if (var75 == null) {
                            var78 = null;
                        } else {
                            var78 = var75.frames[sprFrame];
                        }
                        cE.frameData = var78;
                        if (cE.frameData == null) {
                            throw 'Unknown frame: ${cE.groupName}($sprFrame)';
                        }
                        if (cE.rawTile == null) {
                            cE.rawTile = cE.lib.pages[cE.frameData.page].clone();
                        } else {
                            cE.rawTile.setTexture(cE.lib.pages[cE.frameData.page].innerTex);
                        }
                        if (cE.lastPage != cE.frameData.page && cE.onPageChange != null) {
                            cE.onPageChange();
                        }
                        cE.lastPage = cE.frameData.page;
                        cE.setFrame(sprFrame);
                    } else {
                        cE.setEmptyTexture();
                    }
                }
                var cE2: HSprite;
                cE2 = c.e;
                var sprScaleX2: Float;
                sprScaleX2 = this.spr.scaleX;
                var sprScaleX: Float;
                sprScaleX = this.spr.scaleX;
                cE2.posChanged = true;
                cE2.scaleX = (sprScaleX2 > 0.0 ? 1 : (sprScaleX2 < 0.0 ? -1 : 0)) * ((sprScaleX < 0.0 ? -sprScaleX : sprScaleX) + c.scaleBonus);
                var cE3: HSprite;
                cE3 = c.e;
                var sprScaleY: Float;
                sprScaleY = this.spr.scaleY;
                var sprScaleY2: Float;
                sprScaleY2 = this.spr.scaleY;
                cE3.posChanged = true;
                cE3.scaleY = (sprScaleY > 0.0 ? 1 : (sprScaleY < 0.0 ? -1 : 0)) * ((sprScaleY2 < 0.0 ? -sprScaleY2 : sprScaleY2) + c.scaleBonus);
                if (c.followHead) {
                    var cE4: HSprite;
                    cE4 = c.e;
                    cE4.posChanged = true;
                    cE4.x = this.spr.x + c.offX;
                    var cE5: HSprite;
                    cE5 = c.e;
                    var sprY: Float;
                    sprY = this.spr.y;
                    var spr2: HSprite;
                    spr2 = this.spr;
                    var var41: h2d.col.IPoint;
                    if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
                        var frameData2: FrameData;
                        frameData2 = spr2.frameData;
                        spr2.rawTile.setPosition(frameData2.x, frameData2.y);
                        spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
                        var realX2: Float;
                        realX2 = frameData2.realX;
                        var realY2: Float;
                        realY2 = frameData2.realY;
                        var realWid2: Float;
                        realWid2 = frameData2.realWid;
                        var realHei2: Float;
                        realHei2 = frameData2.realHei;
                        var41 = new h2d.col.IPoint();
                        if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                            var41.x = -Std.int(spr2.pivot.coordX + realX2);
                            var41.y = -Std.int(spr2.pivot.coordY + realY2);
                        } else {
                            if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                                var41.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                                var41.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                            }
                        }
                    } else {
                        var rawTileWidth: Float;
                        rawTileWidth = spr2.rawTile.width;
                        var rawTileHeight: Float;
                        rawTileHeight = spr2.rawTile.height;
                        var41 = new h2d.col.IPoint();
                        if (!spr2.pivot.isUndefined && !spr2.pivot.usingFactor) {
                            var41.x = -Std.int(spr2.pivot.coordX);
                            var41.y = -Std.int(spr2.pivot.coordY);
                        } else {
                            if (!spr2.pivot.isUndefined && spr2.pivot.usingFactor) {
                                var41.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                                var41.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                            }
                        }
                    }
                    spr2.rawTile.dx = var41.x;
                    spr2.rawTile.dy = var41.y;
                    cE5.posChanged = true;
                    cE5.y = sprY - spr2.rawTile.height + c.offY;
                } else {
                    var cE6: HSprite;
                    cE6 = c.e;
                    cE6.posChanged = true;
                    cE6.x = this.spr.x + c.offX;
                    var cE7: HSprite;
                    cE7 = c.e;
                    cE7.posChanged = true;
                    cE7.y = this.spr.y + c.offY;
                }
            }
        }
    }

    public function preUpdate(): Void {
        var currentTmod: Float = this.get_tmod();
        this.cd.update(currentTmod);
        this.delayer.update(currentTmod);
        this.tw.update(currentTmod);
        this.updateDiminishingReturns(currentTmod);
        if (!this.permanentAffects) {
            var var10: Int = 0;
            while (var10 < Entity.maxAffects) {
                var i: Int;
                i = var10;
                var10++;
                var x: Int;
                x = 0;
                while (x < this.affects[i].length) {
                    var var20: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                    var20 = this.affects[i][x];
                    var20.t -= currentTmod;
                    var t2: Float;
                    t2 = this.affects[i][x].t;
                    if (t2 <= 0.0) {
                        this.removeAffects(this.affects[i][x]);
                        this.refreshIcons();
                    } else {
                        x++;
                    }
                }
            }
            for (e in this.receivedAffixes) {
                if (e.t > 0.0) {
                    e.t -= currentTmod;
                    if (e.t < 0.0) {
                        e.t = 0.0;
                    }
                }
            }
        }
        this.updateCulling();
    }

    public function updateCulling(): Void {
        var wasOnScreen: Bool = this.isOnScreen;
        this.isOnScreen = this._isOnScreen();
        if (!this.isOnScreen) {
            this.onScreenRecent -= this.get_tmod();
        } else {
            if (!wasOnScreen) {
                this.onScreenRecent = this.frameCountThresholdForOutOfGame;
            }
        }
        this.isOutOfGame = this._isOutOfGame();
        if (this.isOutOfGame != this.lastOutOfGame) {
            this.lastOutOfGame = this.isOutOfGame;
            this.onOutOfGameChange();
        }
    }

    public function onLand(floors: Float): Void {
    }

    public function onTouch(e: Entity): Void {
    }

    public function onFatalFallStart(delay: Float = 1.0): Void {
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(264241152);
        if (get2 != null && var20 < get2.frames && false) {
        } else {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(264241152, var20);
                    cd2.fastCheck.set(264241152, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var41: Float = Math.ffloor(delay * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(266338304);
        if (get3 != null && var41 < get3.frames && false) {
        } else {
            if (var41 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var41;
                } else {
                    var cdInst2: tool.Cooldown.CdInst;
                    cdInst2 = new tool.Cooldown.CdInst(266338304, var41);
                    cd3.fastCheck.set(266338304, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
    }

    public function onFatalFallDamage(): Void {
    }

    public function safeTpTo(targetCX: Int, targetCY: Int, targetXR: Float, targetYR: Float, ignoreColl: Bool): Bool {
        var line: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(this.cx, this.cy, targetCX, targetCY, true);
        var lastCoordOk: { var x: Int; var y: Int; } = { x: this.cx, y: this.cy };
        var success: Bool = true;
        for (caseCoord in line) {
            var var19: LevelMap;
            if (this._level == null) {
                var19 = null;
            } else {
                var19 = this._level.map;
            }
            var caseCoordX: Int;
            caseCoordX = caseCoord.x;
            var caseCoordY: Int;
            caseCoordY = caseCoord.y;
            if (caseCoordX < 0 || caseCoordX >= var19.wid || caseCoordY < 0 || caseCoordY >= var19.hei || var19.collisions[caseCoordX + caseCoordY * var19.wid] & 1 != 0) {
                if (!ignoreColl) {
                    success = false;
                    break;
                }
            } else {
                if (this._level.boss != null) {
                    for (trigger in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60264) : Array<en.inter.HiddenTrigger>)) {
                        if (!trigger.used && (caseCoord.x + 0.5) * 24.0 >= trigger.r.x && (caseCoord.y + 0.5) * 24.0 >= trigger.r.y && (caseCoord.x + 0.5) * 24.0 < trigger.r.x + trigger.r.w && (caseCoord.y + 0.5) * 24.0 < trigger.r.y + trigger.r.h) {
                            lastCoordOk = caseCoord;
                            success = false;
                            break;
                        }
                    }
                }
                if (!success) {
                    break;
                }
                lastCoordOk = caseCoord;
            }
        }
        this.setPosCase(lastCoordOk.x, lastCoordOk.y, targetXR, targetYR);
        return success;
    }

    public function isDodgingWithoutParry(): Bool {
        if (this.affects[3].length > 0) {
            return true;
        }
        return false;
    }

    public function onStep(): Void {
        var var1: LevelMap;
        var var9: Bool;
        var var23: Int;
        if (this._level == null) {
            var1 = null;
        } else {
            var1 = this._level.map;
        }
        var var18: Int = this.cx + this.cy * var1.wid;
        if (var18 >= var1.fastSpots.length) {
            var9 = false;
        } else {
            var var10: SpotFlags = var1.fastSpots[var18];
            if (var10 != null) {
                if (31 < 12) {
                    var23 = var10.high;
                } else {
                    var23 = var10.low;
                }
                var9 = var23 & 1 << 12 != 0;
            } else {
                var9 = false;
            }
        }
        if (var9 && !this.cd.fastCheck.exists(264241152)) {
            this.onFatalFallStart();
        }
    }

    public function onTouchWall(wDir: Int): Void {
        if (this.affects[3].length <= 0) {
            this.dx = 0.0;
        }
    }

    public function onTouchGround(): Void {
        if (this.cd.fastCheck.exists(268435456)) {
            this.dx *= 0.15;
            this.bdx *= 0.05;
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(268435456);
        }
        this.dy = this.bdy = 0.0;
    }

    public function onTouchCeil(): Void {
        this.bdy = 0.0;
        this.dy *= 0.8;
    }

    public function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public function canBeHit(): Bool {
        if (!this.destroyed) {
            return this.affects[5].length <= 0;
        }
        return false;
    }

    public function canBeHitBy(by: Entity): Bool {
        return this.canBeHit();
    }

    public function canReceiveAttack(a: tool.atk.AttackData): Bool {
        return this.canBeHit();
    }

    public function onActivate(by: en.Hero, longPress: Bool): Void {
    }

    public function setPermanentLightTip(lstr: String, col: Null<Int> = 16777215, pos: Direction): LightTip {
        this.permanentLT = new LightTip(this, (pos == null ? Direction.Down : pos));
        var permanentLT2: LightTip = this.permanentLT;
        permanentLT2.f.alpha = 1.0;
        permanentLT2.isPermanent = true;
        this.pText = this.permanentLT.addText(lstr, col);
        return this.permanentLT;
    }

    public function createLightTip(pos: Direction): LightTip {
        if (pos == null) {
            pos = Direction.Down;
        }
        this.removeLightTip();
        if (this.lightTip == null) {
            this.lightTip = new LightTip(this, pos);
        }
        this.lightTip.clear();
        this.lightTip.show();
        if (ui.Console.ME.flags.exists("lightTip")) {
            this.lightTip.hide();
        }
        return this.lightTip;
    }

    public function removeLightTip(): Void {
        if (this.lightTip == null) {
            return;
        }
        this.lightTip.hide();
    }

    public function onFocus(): Void {
    }

    public function onBeginLongPress(): Void {
    }

    public function onInterruptLongPress(): Void {
    }

    public function onBlur(): Void {
        this.removeLightTip();
        this.removeLargeTip();
    }

    public function createLargeTip(offset: Null<Float> = 80.0): Tooltip {
        if (this.largeTip == null) {
            this.largeTip = new Tooltip(this._level, Const.ROOT_DP_CTX_UI);
        }
        this.largeTip.clear();
        this.largeTip.trackEntity(this._level.viewport, this, Position.Top, offset);
        this.largeTip.show();
        this.largeTip.set_uMaxWid(140.0);
        this.largeTip.addPointer();
        this.largeTip.invalidated = true;
        return this.largeTip;
    }

    public function removeLargeTip(instant: Bool = false): Void {
        if (this.largeTip != null) {
            this.largeTip.hide(instant);
        }
    }

    public function getCurFallHeight(): Float {
        var var13: Float = (this.cy + this.yr) * 24.0 - this.fallStartY;
        var var15: Float = (this.cd.fastCheck.exists(270532608) ? 0.5 : 1.0);
        return (var13 < 0.0 ? 0.0 : var13) / 24.0 / (cast 6) * var15;
    }

    public function overrideOnScreenPadding(newPadding: Int = 100): Void {
        this.onScreenPadding = newPadding;
    }

    public function _isOnScreen(): Bool {
        if (pr.Game.ME.curLevel == this._level) {
            var viewport2: Viewport;
            var onScreenPadding2: Int;
            var var22: Float;
            if (this._level.viewport != null) {
                viewport2 = this._level.viewport;
                onScreenPadding2 = this.onScreenPadding;
                var var21: Float;
                var21 = (this.cx + this.xr) * 24.0 - viewport2.x;
                var22 = (var21 < 0.0 ? -var21 : var21);
            } else {
                return false;
            }
            var var39: Float;
            if ((viewport2.wid >> 1) + onScreenPadding2 >= var22) {
                var var37: Float;
                var37 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
                var39 = (var37 < 0.0 ? -var37 : var37);
            } else {
                return false;
            }
            return var39 <= (viewport2.hei >> 1) + onScreenPadding2;
        }
        return false;
    }

    public function _isOutOfGame(): Bool {
        if (pr.Game.ME.curLevel == this._level) {
            return !this.isOnScreen && this.cd != null && this.onScreenRecent <= 0.0;
        }
        return true;
    }

    public function onOutOfGameChange(): Void {
        if (this.spr != null) {
            this.spr.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.gameplayLabel != null) {
            this.gameplayLabel.set_visible(!this.isOutOfGame && this.visible);
        }
        if (ui.Console.ME.flags.exists("out") && Std.is(this, en.Mob)) {
            ui.Console.ME.log(this.toString(), this.isOutOfGame ? 16711680 : 65280);
        }
    }

    public function outOfGameUpdate(): Void {
    }

    public function onLeaveRoom(r: Room): Void {
    }

    public function onEnterRoom(r: Room): Void {
    }

    public function onLeaveMap(): Void {
        this.destroy();
    }

    public function onEnterWater(): Void {
    }

    public function onLeaveWater(): Void {
    }

    public function getAdjustedWeightFactor(against: Entity): Float {
        var var2: Int;
        if (against == null) {
            var2 = this.dir;
        } else {
            var2 = ((against.cx + against.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var9: Bool;
        if (var2 == -1) {
            var var24: Float;
            if (against.get_pf() == null) {
                var24 = 0.0;
            } else {
                var var32: Float;
                var32 = against.cx + against.xr - against.get_pf().left;
                var24 = (var32 < 0.0 ? -var32 : var32);
            }
            var9 = var24 <= 3.5;
        } else {
            var9 = false;
        }
        if (var9) {
            return 0.2;
        }
        var var36: Int;
        if (against == null) {
            var36 = this.dir;
        } else {
            var36 = ((against.cx + against.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var11: Bool;
        if (var36 == -1) {
            var var52: Float;
            if (against.get_pf() == null) {
                var52 = 0.0;
            } else {
                var var56: Float;
                var56 = against.cx + against.xr;
                var pf: Platform;
                pf = against.get_pf();
                var var66: Float;
                var66 = var56 - (pf.left + pf.wid - 1 + 1);
                var52 = (var66 < 0.0 ? -var66 : var66);
            }
            var11 = var52 <= 3.5;
        } else {
            var11 = false;
        }
        if (var11) {
            return 50.0;
        }
        var var70: Int;
        if (against == null) {
            var70 = this.dir;
        } else {
            var70 = ((against.cx + against.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var12: Bool;
        if (var70 == 1) {
            var var86: Float;
            if (against.get_pf() == null) {
                var86 = 0.0;
            } else {
                var var90: Float;
                var90 = against.cx + against.xr;
                var pf2: Platform;
                pf2 = against.get_pf();
                var var100: Float;
                var100 = var90 - (pf2.left + pf2.wid - 1 + 1);
                var86 = (var100 < 0.0 ? -var100 : var100);
            }
            var12 = var86 <= 3.5;
        } else {
            var12 = false;
        }
        if (var12) {
            return 0.2;
        }
        var var105: Int;
        if (against == null) {
            var105 = this.dir;
        } else {
            var105 = ((against.cx + against.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var13: Bool;
        if (var105 == 1) {
            var var121: Float;
            if (against.get_pf() == null) {
                var121 = 0.0;
            } else {
                var var129: Float;
                var129 = against.cx + against.xr - against.get_pf().left;
                var121 = (var129 < 0.0 ? -var129 : var129);
            }
            var13 = var121 <= 3.5;
        } else {
            var13 = false;
        }
        return (var13 ? 50.0 : 1.0);
    }

    public function updateDeployedBuffs(): Void {
        var var80: Bool;
        if (this._level.game.hero != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var80 = !(gameHero.life > 0 && !gameHero.destroyed);
        } else {
            var80 = true;
        }
        if (var80) {
            return;
        }
        if (this._level.game.hero.inventory.hasItem("P_DeployedDmg")) {
            var var108: en.Hero;
            var var14: Float;
            var var109: Float;
            var var116: Float;
            var var129: Float;
            var var22: Bool;
            var var137: en.Hero;
            var var28: Bool;
            var var27: LevelMap;
            var var142: Int;
            var var143: Int;
            var var167: Bool;
            var var176: Int;
            var var189: Int;
            var var198: Int;
            var var211: Int;
            var var212: Int;
            var var38: Int;
            var var39: Int;
            var var40: Int;
            var var214: LevelMap;
            var var31: LevelMap;
            var var46: Bool;
            var var300: LevelMap;
            var var302: Int;
            var var305: Int;
            var var48: Bool;
            var var49: SpotFlags;
            var var313: Int;
            var var319: LevelMap;
            var var44: LevelMap;
            var var50: Bool;
            var var410: LevelMap;
            var var412: Int;
            var var415: Int;
            var var51: Bool;
            var var420: SpotFlags;
            var var424: Int;
            var var429: Bool;
            var var432: Int;
            var var433: Int;
            var var435: Int;
            var var437: Int;
            var var438: Bool;
            var var439: Int;
            var var440: Int;
            var var441: Int;
            var var442: Int;
            var var444: Int;
            var var448: Int;
            var var55: Int;
            var var56: Int;
            var var449: Bool;
            var var58: Int;
            var var452: LevelMap;
            var var472: Array<Int>;
            var var473: Int;
            var var475: Int;
            var var477: Int;
            var var485: LevelMap;
            var var491: Array<Int>;
            var var492: Int;
            var var494: Int;
            var var496: Int;
            var var64: Bool;
            var var539: LevelMap;
            var var541: Int;
            var var542: Int;
            var var544: Int;
            var var66: Bool;
            var var547: Array<SpotFlags>;
            var var549: SpotFlags;
            var var553: Int;
            var var559: Int;
            var var565: Int;
            var var568: LevelMap;
            var var591: Array<Int>;
            var var592: Int;
            var var594: Int;
            var var596: Int;
            var var604: LevelMap;
            var var610: Array<Int>;
            var var611: Int;
            var var613: Int;
            var var615: Int;
            var var659: Bool;
            var var661: LevelMap;
            var var663: Int;
            var var664: Int;
            var var666: Int;
            var var669: Bool;
            var var670: Array<SpotFlags>;
            var var672: SpotFlags;
            var var676: Int;
            var var682: Int;
            var var686: Int;
            var var687: Int;
            var var688: Int;
            var var689: Int;
            var var67: ((Int, Int) -> Bool);
            var var693: Int;
            var var694: Int;
            var var696: Int;
            var var698: Int;
            var var699: Bool;
            var var700: Int;
            var var701: Int;
            var var702: Int;
            var var703: Int;
            var var707: Int;
            var var711: Int;
            var var712: Int;
            var var713: Int;
            var var714: Bool;
            var var717: Int;
            var var719: Bool;
            var var721: Int;
            var var727: Int;
            var var729: Bool;
            var var731: Int;
            if (this.affects[36].length > 0) {
                if (this.affects[37].length > 0) {
                    if (this.affects[36].length <= 0) {
                        var108 = this._level.game.hero;
                        if (var108 == null) {
                            var14 = 99999.0;
                        } else {
                            if (var108 == null) {
                                var109 = 99999.0;
                            } else {
                                var116 = this.cx + this.xr - (var108.cx + var108.xr);
                                var129 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var108.cy + var108.yr - 0.020833333333333332 * var108.hei);
                                var109 = var116 * var116 + var129 * var129;
                            }
                            var14 = Math.sqrt(var109);
                        }
                        var22 = var14 <= 9.0;
                    } else {
                        var22 = false;
                    }
                    if (var22) {
                        var137 = this._level.game.hero;
                        if (!Std.is(var137, en.inter.Door) && !Std.is(var137, en.active.EtheralDoorSocle)) {
                            var28 = false;
                        } else {
                            if (this._level == null) {
                                var27 = null;
                            } else {
                                var27 = this._level.map;
                            }
                            var142 = var137.cx;
                            var143 = var137.cy;
                            var28 = var142 < 0 || var142 >= var27.wid || var143 < 0 || var143 >= var27.hei || var27.collisions[var142 + var143 * var27.wid] & 1 != 0;
                        }
                        if (var28) {
                            var167 = this.sightCheckCase(var137.cx - 1, var137.cy, false, null) || this.sightCheckCase(var137.cx + 1, var137.cy, false, null);
                        } else {
                            var176 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var189 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var198 = Std.int((var137.cx + var137.xr) * 24.0 / 24.0);
                            var211 = Std.int(((var137.cy + var137.yr) * 24.0 - var137.hei * 0.5) / 24.0);
                            if (null != null) {
                                var212 = var176;
                                var38 = var189;
                                var39 = var198;
                                var40 = var211;
                                if (this._level == null) {
                                    var214 = null;
                                } else {
                                    var214 = this._level.map;
                                }
                                if (var176 >= 0 && var176 < var214.wid && var189 >= 0 && var189 < var214.hei) {
                                    if (var176 < 0 || var176 >= var214.wid || var189 < 0 || var189 >= var214.hei || var214.collisions[var176 + var189 * var214.wid] & 1 != 0 && var214.collisions[var176 + var189 * var214.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var31 = null;
                                            } else {
                                                var31 = this._level.map;
                                            }
                                            if (var176 >= 0 && var176 < var31.wid && var189 >= 0 && var189 < var31.hei) {
                                                if (var31.collisions[var176 + var189 * var31.wid] & 8 != 0) {
                                                    if (var176 < 0 || var176 >= var31.wid || var189 + 1 < 0 || var189 + 1 >= var31.hei || var31.collisions[var176 + (var189 + 1) * var31.wid] & 1 != 0) {
                                                        var46 = var176 >= 0 && var176 < var31.wid && var189 - 1 >= 0 && var189 - 1 < var31.hei && var31.collisions[var176 + (var189 - 1) * var31.wid] & 512 != 0;
                                                    } else {
                                                        var46 = true;
                                                    }
                                                } else {
                                                    var46 = false;
                                                }
                                            } else {
                                                var46 = false;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var31 = null;
                                        } else {
                                            var31 = this._level.map;
                                        }
                                        if (var176 >= 0 && var176 < var31.wid && var189 >= 0 && var189 < var31.hei) {
                                            if (var31.collisions[var176 + var189 * var31.wid] & 8 != 0) {
                                                if (var176 < 0 || var176 >= var31.wid || var189 + 1 < 0 || var189 + 1 >= var31.hei || var31.collisions[var176 + (var189 + 1) * var31.wid] & 1 != 0) {
                                                    var46 = var176 >= 0 && var176 < var31.wid && var189 - 1 >= 0 && var189 - 1 < var31.hei && var31.collisions[var176 + (var189 - 1) * var31.wid] & 512 != 0;
                                                } else {
                                                    var46 = true;
                                                }
                                            } else {
                                                var46 = false;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                }
                                if (!var46) {
                                    if (this._level == null) {
                                        var300 = null;
                                    } else {
                                        var300 = this._level.map;
                                    }
                                    var302 = cast(null, Int);
                                    var305 = var176 + var189 * var300.wid;
                                    if (var305 >= var300.fastSpots.length) {
                                        var48 = false;
                                    } else {
                                        var49 = var300.fastSpots[var305];
                                        if (var49 != null) {
                                            if (var302 > 31) {
                                                var313 = var49.high;
                                            } else {
                                                var313 = var49.low;
                                            }
                                            var48 = var313 & 1 << var302 != 0;
                                        } else {
                                            var48 = false;
                                        }
                                    }
                                } else {
                                    var48 = true;
                                }
                                if (var48) {
                                    if (this._level == null) {
                                        var319 = null;
                                    } else {
                                        var319 = this._level.map;
                                    }
                                    if (var198 >= 0 && var198 < var319.wid && var211 >= 0 && var211 < var319.hei) {
                                        if (var198 < 0 || var198 >= var319.wid || var211 < 0 || var211 >= var319.hei || var319.collisions[var198 + var211 * var319.wid] & 1 != 0 && var319.collisions[var198 + var211 * var319.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var44 = null;
                                                } else {
                                                    var44 = this._level.map;
                                                }
                                                if (var198 >= 0 && var198 < var44.wid && var211 >= 0 && var211 < var44.hei) {
                                                    if (var44.collisions[var198 + var211 * var44.wid] & 8 != 0) {
                                                        if (var198 < 0 || var198 >= var44.wid || var211 + 1 < 0 || var211 + 1 >= var44.hei || var44.collisions[var198 + (var211 + 1) * var44.wid] & 1 != 0) {
                                                            var50 = var198 >= 0 && var198 < var44.wid && var211 - 1 >= 0 && var211 - 1 < var44.hei && var44.collisions[var198 + (var211 - 1) * var44.wid] & 512 != 0;
                                                        } else {
                                                            var50 = true;
                                                        }
                                                    } else {
                                                        var50 = false;
                                                    }
                                                } else {
                                                    var50 = false;
                                                }
                                            } else {
                                                var50 = false;
                                            }
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var44 = null;
                                            } else {
                                                var44 = this._level.map;
                                            }
                                            if (var198 >= 0 && var198 < var44.wid && var211 >= 0 && var211 < var44.hei) {
                                                if (var44.collisions[var198 + var211 * var44.wid] & 8 != 0) {
                                                    if (var198 < 0 || var198 >= var44.wid || var211 + 1 < 0 || var211 + 1 >= var44.hei || var44.collisions[var198 + (var211 + 1) * var44.wid] & 1 != 0) {
                                                        var50 = var198 >= 0 && var198 < var44.wid && var211 - 1 >= 0 && var211 - 1 < var44.hei && var44.collisions[var198 + (var211 - 1) * var44.wid] & 512 != 0;
                                                    } else {
                                                        var50 = true;
                                                    }
                                                } else {
                                                    var50 = false;
                                                }
                                            } else {
                                                var50 = false;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    }
                                    if (!var50) {
                                        if (this._level == null) {
                                            var410 = null;
                                        } else {
                                            var410 = this._level.map;
                                        }
                                        var412 = cast(null, Int);
                                        var415 = var198 + var211 * var410.wid;
                                        if (var415 >= var410.fastSpots.length) {
                                            var51 = false;
                                        } else {
                                            var420 = var410.fastSpots[var415];
                                            if (var420 != null) {
                                                if (var412 > 31) {
                                                    var424 = var420.high;
                                                } else {
                                                    var424 = var420.low;
                                                }
                                                var51 = var424 & 1 << var412 != 0;
                                            } else {
                                                var51 = false;
                                            }
                                        }
                                    } else {
                                        var51 = true;
                                    }
                                    var429 = !var51;
                                } else {
                                    var429 = true;
                                }
                                if (var429) {
                                    var167 = false;
                                } else {
                                    var432 = var211 - var189;
                                    var433 = var198 - var176;
                                    var435 = (var432 < 0 ? -var432 : var432);
                                    var437 = (var433 < 0 ? -var433 : var433);
                                    var438 = var435 > var437;
                                    if (var435 > var437) {
                                        var212 = var189;
                                        var38 = var176;
                                        var39 = var211;
                                        var40 = var198;
                                    }
                                    if (var39 < var212) {
                                        var439 = var212;
                                        var212 = var39;
                                        var39 = var439;
                                        var440 = var38;
                                        var38 = var40;
                                        var40 = var440;
                                    }
                                    var441 = var39 - var212;
                                    var442 = var40 - var38;
                                    var444 = Math.floor((var40 - var38 < 0 ? -var442 : var442));
                                    var448 = Math.floor(var441 / 2.0);
                                    var55 = var38;
                                    var56 = (var38 < var40 ? 1 : -1);
                                    var449 = true;
                                    if (var438) {
                                        var58 = var39 + 1;
                                        for (var450 in var212...var58) {
                                            if (this._level == null) {
                                                var452 = null;
                                            } else {
                                                var452 = this._level.map;
                                            }
                                            if (var55 >= 0 && var55 < var452.wid && var450 >= 0 && var450 < var452.hei) {
                                                if (var55 < 0 || var55 >= var452.wid || var450 < 0 || var450 >= var452.hei || var452.collisions[var55 + var450 * var452.wid] & 1 != 0) {
                                                    var472 = var452.collisions;
                                                    var473 = var452.wid;
                                                    var475 = var55 + var450 * var473;
                                                    var477 = var472[var475];
                                                    if (var477 & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var485 = null;
                                                            } else {
                                                                var485 = this._level.map;
                                                            }
                                                            if (var55 >= 0 && var55 < var485.wid && var450 >= 0 && var450 < var485.hei) {
                                                                var491 = var485.collisions;
                                                                var492 = var485.wid;
                                                                var494 = var55 + var450 * var492;
                                                                var496 = var491[var494];
                                                                if (var496 & 8 != 0) {
                                                                    if (var55 < 0 || var55 >= var485.wid || var450 + 1 < 0 || var450 + 1 >= var485.hei || var485.collisions[var55 + (var450 + 1) * var485.wid] & 1 != 0) {
                                                                        var64 = var55 >= 0 && var55 < var485.wid && var450 - 1 >= 0 && var450 - 1 < var485.hei && var485.collisions[var55 + (var450 - 1) * var485.wid] & 512 != 0;
                                                                    } else {
                                                                        var64 = true;
                                                                    }
                                                                } else {
                                                                    var64 = false;
                                                                }
                                                            } else {
                                                                var64 = false;
                                                            }
                                                        } else {
                                                            var64 = false;
                                                        }
                                                    } else {
                                                        var64 = true;
                                                    }
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var485 = null;
                                                    } else {
                                                        var485 = this._level.map;
                                                    }
                                                    if (var55 >= 0 && var55 < var485.wid && var450 >= 0 && var450 < var485.hei) {
                                                        var491 = var485.collisions;
                                                        var492 = var485.wid;
                                                        var494 = var55 + var450 * var492;
                                                        var496 = var491[var494];
                                                        if (var496 & 8 != 0) {
                                                            if (var55 < 0 || var55 >= var485.wid || var450 + 1 < 0 || var450 + 1 >= var485.hei || var485.collisions[var55 + (var450 + 1) * var485.wid] & 1 != 0) {
                                                                var64 = var55 >= 0 && var55 < var485.wid && var450 - 1 >= 0 && var450 - 1 < var485.hei && var485.collisions[var55 + (var450 - 1) * var485.wid] & 512 != 0;
                                                            } else {
                                                                var64 = true;
                                                            }
                                                        } else {
                                                            var64 = false;
                                                        }
                                                    } else {
                                                        var64 = false;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            }
                                            if (!var64) {
                                                if (this._level == null) {
                                                    var539 = null;
                                                } else {
                                                    var539 = this._level.map;
                                                }
                                                var541 = cast(null, Int);
                                                var542 = var539.wid;
                                                var544 = var55 + var450 * var542;
                                                if (var544 >= var539.fastSpots.length) {
                                                    var66 = false;
                                                } else {
                                                    var547 = cast var539.fastSpots;
                                                    var549 = var547[var544];
                                                    if (var549 != null) {
                                                        if (var541 > 31) {
                                                            var553 = var549.high;
                                                        } else {
                                                            var553 = var549.low;
                                                        }
                                                        var66 = var553 & 1 << var541 != 0;
                                                    } else {
                                                        var66 = false;
                                                    }
                                                }
                                            } else {
                                                var66 = true;
                                            }
                                            if (!var66) {
                                                var449 = false;
                                                break;
                                            }
                                            var559 = var448 - var444;
                                            var448 = var559;
                                            if (var559 < 0) {
                                                var55 += var56;
                                                var448 += var441;
                                            }
                                        }
                                    } else {
                                        var565 = var39 + 1;
                                        for (var566 in var212...var565) {
                                            if (this._level == null) {
                                                var568 = null;
                                            } else {
                                                var568 = this._level.map;
                                            }
                                            if (var566 >= 0 && var566 < var568.wid && var55 >= 0 && var55 < var568.hei) {
                                                if (var566 < 0 || var566 >= var568.wid || var55 < 0 || var55 >= var568.hei || var568.collisions[var566 + var55 * var568.wid] & 1 != 0) {
                                                    var591 = var568.collisions;
                                                    var592 = var568.wid;
                                                    var594 = var566 + var55 * var592;
                                                    var596 = var591[var594];
                                                    if (var596 & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var604 = null;
                                                            } else {
                                                                var604 = this._level.map;
                                                            }
                                                            if (var566 >= 0 && var566 < var604.wid && var55 >= 0 && var55 < var604.hei) {
                                                                var610 = var604.collisions;
                                                                var611 = var604.wid;
                                                                var613 = var566 + var55 * var611;
                                                                var615 = var610[var613];
                                                                if (var615 & 8 != 0) {
                                                                    if (var566 < 0 || var566 >= var604.wid || var55 + 1 < 0 || var55 + 1 >= var604.hei || var604.collisions[var566 + (var55 + 1) * var604.wid] & 1 != 0) {
                                                                        var659 = var566 >= 0 && var566 < var604.wid && var55 - 1 >= 0 && var55 - 1 < var604.hei && var604.collisions[var566 + (var55 - 1) * var604.wid] & 512 != 0;
                                                                    } else {
                                                                        var659 = true;
                                                                    }
                                                                } else {
                                                                    var659 = false;
                                                                }
                                                            } else {
                                                                var659 = false;
                                                            }
                                                        } else {
                                                            var659 = false;
                                                        }
                                                    } else {
                                                        var659 = true;
                                                    }
                                                } else {
                                                    var659 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var604 = null;
                                                    } else {
                                                        var604 = this._level.map;
                                                    }
                                                    if (var566 >= 0 && var566 < var604.wid && var55 >= 0 && var55 < var604.hei) {
                                                        var610 = var604.collisions;
                                                        var611 = var604.wid;
                                                        var613 = var566 + var55 * var611;
                                                        var615 = var610[var613];
                                                        if (var615 & 8 != 0) {
                                                            if (var566 < 0 || var566 >= var604.wid || var55 + 1 < 0 || var55 + 1 >= var604.hei || var604.collisions[var566 + (var55 + 1) * var604.wid] & 1 != 0) {
                                                                var659 = var566 >= 0 && var566 < var604.wid && var55 - 1 >= 0 && var55 - 1 < var604.hei && var604.collisions[var566 + (var55 - 1) * var604.wid] & 512 != 0;
                                                            } else {
                                                                var659 = true;
                                                            }
                                                        } else {
                                                            var659 = false;
                                                        }
                                                    } else {
                                                        var659 = false;
                                                    }
                                                } else {
                                                    var659 = false;
                                                }
                                            }
                                            if (!var659) {
                                                if (this._level == null) {
                                                    var661 = null;
                                                } else {
                                                    var661 = this._level.map;
                                                }
                                                var663 = cast(null, Int);
                                                var664 = var661.wid;
                                                var666 = var566 + var55 * var664;
                                                if (var666 >= var661.fastSpots.length) {
                                                    var669 = false;
                                                } else {
                                                    var670 = cast var661.fastSpots;
                                                    var672 = var670[var666];
                                                    if (var672 != null) {
                                                        if (var663 > 31) {
                                                            var676 = var672.high;
                                                        } else {
                                                            var676 = var672.low;
                                                        }
                                                        var669 = var676 & 1 << var663 != 0;
                                                    } else {
                                                        var669 = false;
                                                    }
                                                }
                                            } else {
                                                var669 = true;
                                            }
                                            if (!var669) {
                                                var449 = false;
                                                break;
                                            }
                                            var682 = var448 - var444;
                                            var448 = var682;
                                            if (var682 < 0) {
                                                var55 += var56;
                                                var448 += var441;
                                            }
                                        }
                                    }
                                    var167 = var449;
                                }
                            } else {
                                var686 = var176;
                                var687 = var189;
                                var688 = var198;
                                var689 = var211;
                                if (false) {
                                    var67 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var67 = this.isPositionEmpty;
                                }
                                if (var67(var176, var189) && var67(var198, var211)) {
                                    var693 = var211 - var189;
                                    var694 = var198 - var176;
                                    var696 = (var693 < 0 ? -var693 : var693);
                                    var698 = (var694 < 0 ? -var694 : var694);
                                    var699 = var696 > var698;
                                    if (var696 > var698) {
                                        var686 = var189;
                                        var687 = var176;
                                        var688 = var211;
                                        var689 = var198;
                                    }
                                    if (var688 < var686) {
                                        var700 = var686;
                                        var686 = var688;
                                        var688 = var700;
                                        var701 = var687;
                                        var687 = var689;
                                        var689 = var701;
                                    }
                                    var702 = var688 - var686;
                                    var703 = var689 - var687;
                                    var707 = Math.floor((var689 - var687 < 0 ? -var703 : var703));
                                    var711 = Math.floor(var702 / 2.0);
                                    var712 = var687;
                                    var713 = (var687 < var689 ? 1 : -1);
                                    var714 = true;
                                    if (var699) {
                                        var717 = var688 + 1;
                                        for (var718 in var686...var717) {
                                            var719 = var67(var712, var718);
                                            if (!var719) {
                                                var714 = false;
                                                break;
                                            }
                                            var721 = var711 - var707;
                                            var711 = var721;
                                            if (var721 < 0) {
                                                var712 += var713;
                                                var711 += var702;
                                            }
                                        }
                                    } else {
                                        var727 = var688 + 1;
                                        for (var728 in var686...var727) {
                                            var729 = var67(var728, var712);
                                            if (!var729) {
                                                var714 = false;
                                                break;
                                            }
                                            var731 = var711 - var707;
                                            var711 = var731;
                                            if (var731 < 0) {
                                                var712 += var713;
                                                var711 += var702;
                                            }
                                        }
                                    }
                                    var167 = var714;
                                } else {
                                    var167 = false;
                                }
                            }
                        }
                    } else {
                        var167 = false;
                    }
                } else {
                    var167 = true;
                }
            } else {
                if (this.affects[36].length <= 0) {
                    var108 = this._level.game.hero;
                    if (var108 == null) {
                        var14 = 99999.0;
                    } else {
                        if (var108 == null) {
                            var109 = 99999.0;
                        } else {
                            var116 = this.cx + this.xr - (var108.cx + var108.xr);
                            var129 = this.cy + this.yr - 0.020833333333333332 * this.hei - (var108.cy + var108.yr - 0.020833333333333332 * var108.hei);
                            var109 = var116 * var116 + var129 * var129;
                        }
                        var14 = Math.sqrt(var109);
                    }
                    var22 = var14 <= 9.0;
                } else {
                    var22 = false;
                }
                if (var22) {
                    var137 = this._level.game.hero;
                    if (!Std.is(var137, en.inter.Door) && !Std.is(var137, en.active.EtheralDoorSocle)) {
                        var28 = false;
                    } else {
                        if (this._level == null) {
                            var27 = null;
                        } else {
                            var27 = this._level.map;
                        }
                        var142 = var137.cx;
                        var143 = var137.cy;
                        var28 = var142 < 0 || var142 >= var27.wid || var143 < 0 || var143 >= var27.hei || var27.collisions[var142 + var143 * var27.wid] & 1 != 0;
                    }
                    if (var28) {
                        var167 = this.sightCheckCase(var137.cx - 1, var137.cy, false, null) || this.sightCheckCase(var137.cx + 1, var137.cy, false, null);
                    } else {
                        var176 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                        var189 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                        var198 = Std.int((var137.cx + var137.xr) * 24.0 / 24.0);
                        var211 = Std.int(((var137.cy + var137.yr) * 24.0 - var137.hei * 0.5) / 24.0);
                        if (null != null) {
                            var212 = var176;
                            var38 = var189;
                            var39 = var198;
                            var40 = var211;
                            if (this._level == null) {
                                var214 = null;
                            } else {
                                var214 = this._level.map;
                            }
                            if (var176 >= 0 && var176 < var214.wid && var189 >= 0 && var189 < var214.hei) {
                                if (var176 < 0 || var176 >= var214.wid || var189 < 0 || var189 >= var214.hei || var214.collisions[var176 + var189 * var214.wid] & 1 != 0 && var214.collisions[var176 + var189 * var214.wid] & 4 == 0) {
                                    if (false) {
                                        if (this._level == null) {
                                            var31 = null;
                                        } else {
                                            var31 = this._level.map;
                                        }
                                        if (var176 >= 0 && var176 < var31.wid && var189 >= 0 && var189 < var31.hei) {
                                            if (var31.collisions[var176 + var189 * var31.wid] & 8 != 0) {
                                                if (var176 < 0 || var176 >= var31.wid || var189 + 1 < 0 || var189 + 1 >= var31.hei || var31.collisions[var176 + (var189 + 1) * var31.wid] & 1 != 0) {
                                                    var46 = var176 >= 0 && var176 < var31.wid && var189 - 1 >= 0 && var189 - 1 < var31.hei && var31.collisions[var176 + (var189 - 1) * var31.wid] & 512 != 0;
                                                } else {
                                                    var46 = true;
                                                }
                                            } else {
                                                var46 = false;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var31 = null;
                                    } else {
                                        var31 = this._level.map;
                                    }
                                    if (var176 >= 0 && var176 < var31.wid && var189 >= 0 && var189 < var31.hei) {
                                        if (var31.collisions[var176 + var189 * var31.wid] & 8 != 0) {
                                            if (var176 < 0 || var176 >= var31.wid || var189 + 1 < 0 || var189 + 1 >= var31.hei || var31.collisions[var176 + (var189 + 1) * var31.wid] & 1 != 0) {
                                                var46 = var176 >= 0 && var176 < var31.wid && var189 - 1 >= 0 && var189 - 1 < var31.hei && var31.collisions[var176 + (var189 - 1) * var31.wid] & 512 != 0;
                                            } else {
                                                var46 = true;
                                            }
                                        } else {
                                            var46 = false;
                                        }
                                    } else {
                                        var46 = false;
                                    }
                                } else {
                                    var46 = false;
                                }
                            }
                            if (!var46) {
                                if (this._level == null) {
                                    var300 = null;
                                } else {
                                    var300 = this._level.map;
                                }
                                var302 = cast(null, Int);
                                var305 = var176 + var189 * var300.wid;
                                if (var305 >= var300.fastSpots.length) {
                                    var48 = false;
                                } else {
                                    var49 = var300.fastSpots[var305];
                                    if (var49 != null) {
                                        if (var302 > 31) {
                                            var313 = var49.high;
                                        } else {
                                            var313 = var49.low;
                                        }
                                        var48 = var313 & 1 << var302 != 0;
                                    } else {
                                        var48 = false;
                                    }
                                }
                            } else {
                                var48 = true;
                            }
                            if (var48) {
                                if (this._level == null) {
                                    var319 = null;
                                } else {
                                    var319 = this._level.map;
                                }
                                if (var198 >= 0 && var198 < var319.wid && var211 >= 0 && var211 < var319.hei) {
                                    if (var198 < 0 || var198 >= var319.wid || var211 < 0 || var211 >= var319.hei || var319.collisions[var198 + var211 * var319.wid] & 1 != 0 && var319.collisions[var198 + var211 * var319.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var44 = null;
                                            } else {
                                                var44 = this._level.map;
                                            }
                                            if (var198 >= 0 && var198 < var44.wid && var211 >= 0 && var211 < var44.hei) {
                                                if (var44.collisions[var198 + var211 * var44.wid] & 8 != 0) {
                                                    if (var198 < 0 || var198 >= var44.wid || var211 + 1 < 0 || var211 + 1 >= var44.hei || var44.collisions[var198 + (var211 + 1) * var44.wid] & 1 != 0) {
                                                        var50 = var198 >= 0 && var198 < var44.wid && var211 - 1 >= 0 && var211 - 1 < var44.hei && var44.collisions[var198 + (var211 - 1) * var44.wid] & 512 != 0;
                                                    } else {
                                                        var50 = true;
                                                    }
                                                } else {
                                                    var50 = false;
                                                }
                                            } else {
                                                var50 = false;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var44 = null;
                                        } else {
                                            var44 = this._level.map;
                                        }
                                        if (var198 >= 0 && var198 < var44.wid && var211 >= 0 && var211 < var44.hei) {
                                            if (var44.collisions[var198 + var211 * var44.wid] & 8 != 0) {
                                                if (var198 < 0 || var198 >= var44.wid || var211 + 1 < 0 || var211 + 1 >= var44.hei || var44.collisions[var198 + (var211 + 1) * var44.wid] & 1 != 0) {
                                                    var50 = var198 >= 0 && var198 < var44.wid && var211 - 1 >= 0 && var211 - 1 < var44.hei && var44.collisions[var198 + (var211 - 1) * var44.wid] & 512 != 0;
                                                } else {
                                                    var50 = true;
                                                }
                                            } else {
                                                var50 = false;
                                            }
                                        } else {
                                            var50 = false;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                }
                                if (!var50) {
                                    if (this._level == null) {
                                        var410 = null;
                                    } else {
                                        var410 = this._level.map;
                                    }
                                    var412 = cast(null, Int);
                                    var415 = var198 + var211 * var410.wid;
                                    if (var415 >= var410.fastSpots.length) {
                                        var51 = false;
                                    } else {
                                        var420 = var410.fastSpots[var415];
                                        if (var420 != null) {
                                            if (var412 > 31) {
                                                var424 = var420.high;
                                            } else {
                                                var424 = var420.low;
                                            }
                                            var51 = var424 & 1 << var412 != 0;
                                        } else {
                                            var51 = false;
                                        }
                                    }
                                } else {
                                    var51 = true;
                                }
                                var429 = !var51;
                            } else {
                                var429 = true;
                            }
                            if (var429) {
                                var167 = false;
                            } else {
                                var432 = var211 - var189;
                                var433 = var198 - var176;
                                var435 = (var432 < 0 ? -var432 : var432);
                                var437 = (var433 < 0 ? -var433 : var433);
                                var438 = var435 > var437;
                                if (var435 > var437) {
                                    var212 = var189;
                                    var38 = var176;
                                    var39 = var211;
                                    var40 = var198;
                                }
                                if (var39 < var212) {
                                    var439 = var212;
                                    var212 = var39;
                                    var39 = var439;
                                    var440 = var38;
                                    var38 = var40;
                                    var40 = var440;
                                }
                                var441 = var39 - var212;
                                var442 = var40 - var38;
                                var444 = Math.floor((var40 - var38 < 0 ? -var442 : var442));
                                var448 = Math.floor(var441 / 2.0);
                                var55 = var38;
                                var56 = (var38 < var40 ? 1 : -1);
                                var449 = true;
                                if (var438) {
                                    var58 = var39 + 1;
                                    for (var450 in var212...var58) {
                                        if (this._level == null) {
                                            var452 = null;
                                        } else {
                                            var452 = this._level.map;
                                        }
                                        if (var55 >= 0 && var55 < var452.wid && var450 >= 0 && var450 < var452.hei) {
                                            if (var55 < 0 || var55 >= var452.wid || var450 < 0 || var450 >= var452.hei || var452.collisions[var55 + var450 * var452.wid] & 1 != 0) {
                                                var472 = var452.collisions;
                                                var473 = var452.wid;
                                                var475 = var55 + var450 * var473;
                                                var477 = var472[var475];
                                                if (var477 & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var485 = null;
                                                        } else {
                                                            var485 = this._level.map;
                                                        }
                                                        if (var55 >= 0 && var55 < var485.wid && var450 >= 0 && var450 < var485.hei) {
                                                            var491 = var485.collisions;
                                                            var492 = var485.wid;
                                                            var494 = var55 + var450 * var492;
                                                            var496 = var491[var494];
                                                            if (var496 & 8 != 0) {
                                                                if (var55 < 0 || var55 >= var485.wid || var450 + 1 < 0 || var450 + 1 >= var485.hei || var485.collisions[var55 + (var450 + 1) * var485.wid] & 1 != 0) {
                                                                    var64 = var55 >= 0 && var55 < var485.wid && var450 - 1 >= 0 && var450 - 1 < var485.hei && var485.collisions[var55 + (var450 - 1) * var485.wid] & 512 != 0;
                                                                } else {
                                                                    var64 = true;
                                                                }
                                                            } else {
                                                                var64 = false;
                                                            }
                                                        } else {
                                                            var64 = false;
                                                        }
                                                    } else {
                                                        var64 = false;
                                                    }
                                                } else {
                                                    var64 = true;
                                                }
                                            } else {
                                                var64 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var485 = null;
                                                } else {
                                                    var485 = this._level.map;
                                                }
                                                if (var55 >= 0 && var55 < var485.wid && var450 >= 0 && var450 < var485.hei) {
                                                    var491 = var485.collisions;
                                                    var492 = var485.wid;
                                                    var494 = var55 + var450 * var492;
                                                    var496 = var491[var494];
                                                    if (var496 & 8 != 0) {
                                                        if (var55 < 0 || var55 >= var485.wid || var450 + 1 < 0 || var450 + 1 >= var485.hei || var485.collisions[var55 + (var450 + 1) * var485.wid] & 1 != 0) {
                                                            var64 = var55 >= 0 && var55 < var485.wid && var450 - 1 >= 0 && var450 - 1 < var485.hei && var485.collisions[var55 + (var450 - 1) * var485.wid] & 512 != 0;
                                                        } else {
                                                            var64 = true;
                                                        }
                                                    } else {
                                                        var64 = false;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        }
                                        if (!var64) {
                                            if (this._level == null) {
                                                var539 = null;
                                            } else {
                                                var539 = this._level.map;
                                            }
                                            var541 = cast(null, Int);
                                            var542 = var539.wid;
                                            var544 = var55 + var450 * var542;
                                            if (var544 >= var539.fastSpots.length) {
                                                var66 = false;
                                            } else {
                                                var547 = cast var539.fastSpots;
                                                var549 = var547[var544];
                                                if (var549 != null) {
                                                    if (var541 > 31) {
                                                        var553 = var549.high;
                                                    } else {
                                                        var553 = var549.low;
                                                    }
                                                    var66 = var553 & 1 << var541 != 0;
                                                } else {
                                                    var66 = false;
                                                }
                                            }
                                        } else {
                                            var66 = true;
                                        }
                                        if (!var66) {
                                            var449 = false;
                                            break;
                                        }
                                        var559 = var448 - var444;
                                        var448 = var559;
                                        if (var559 < 0) {
                                            var55 += var56;
                                            var448 += var441;
                                        }
                                    }
                                } else {
                                    var565 = var39 + 1;
                                    for (var566 in var212...var565) {
                                        if (this._level == null) {
                                            var568 = null;
                                        } else {
                                            var568 = this._level.map;
                                        }
                                        if (var566 >= 0 && var566 < var568.wid && var55 >= 0 && var55 < var568.hei) {
                                            if (var566 < 0 || var566 >= var568.wid || var55 < 0 || var55 >= var568.hei || var568.collisions[var566 + var55 * var568.wid] & 1 != 0) {
                                                var591 = var568.collisions;
                                                var592 = var568.wid;
                                                var594 = var566 + var55 * var592;
                                                var596 = var591[var594];
                                                if (var596 & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var604 = null;
                                                        } else {
                                                            var604 = this._level.map;
                                                        }
                                                        if (var566 >= 0 && var566 < var604.wid && var55 >= 0 && var55 < var604.hei) {
                                                            var610 = var604.collisions;
                                                            var611 = var604.wid;
                                                            var613 = var566 + var55 * var611;
                                                            var615 = var610[var613];
                                                            if (var615 & 8 != 0) {
                                                                if (var566 < 0 || var566 >= var604.wid || var55 + 1 < 0 || var55 + 1 >= var604.hei || var604.collisions[var566 + (var55 + 1) * var604.wid] & 1 != 0) {
                                                                    var659 = var566 >= 0 && var566 < var604.wid && var55 - 1 >= 0 && var55 - 1 < var604.hei && var604.collisions[var566 + (var55 - 1) * var604.wid] & 512 != 0;
                                                                } else {
                                                                    var659 = true;
                                                                }
                                                            } else {
                                                                var659 = false;
                                                            }
                                                        } else {
                                                            var659 = false;
                                                        }
                                                    } else {
                                                        var659 = false;
                                                    }
                                                } else {
                                                    var659 = true;
                                                }
                                            } else {
                                                var659 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var604 = null;
                                                } else {
                                                    var604 = this._level.map;
                                                }
                                                if (var566 >= 0 && var566 < var604.wid && var55 >= 0 && var55 < var604.hei) {
                                                    var610 = var604.collisions;
                                                    var611 = var604.wid;
                                                    var613 = var566 + var55 * var611;
                                                    var615 = var610[var613];
                                                    if (var615 & 8 != 0) {
                                                        if (var566 < 0 || var566 >= var604.wid || var55 + 1 < 0 || var55 + 1 >= var604.hei || var604.collisions[var566 + (var55 + 1) * var604.wid] & 1 != 0) {
                                                            var659 = var566 >= 0 && var566 < var604.wid && var55 - 1 >= 0 && var55 - 1 < var604.hei && var604.collisions[var566 + (var55 - 1) * var604.wid] & 512 != 0;
                                                        } else {
                                                            var659 = true;
                                                        }
                                                    } else {
                                                        var659 = false;
                                                    }
                                                } else {
                                                    var659 = false;
                                                }
                                            } else {
                                                var659 = false;
                                            }
                                        }
                                        if (!var659) {
                                            if (this._level == null) {
                                                var661 = null;
                                            } else {
                                                var661 = this._level.map;
                                            }
                                            var663 = cast(null, Int);
                                            var664 = var661.wid;
                                            var666 = var566 + var55 * var664;
                                            if (var666 >= var661.fastSpots.length) {
                                                var669 = false;
                                            } else {
                                                var670 = cast var661.fastSpots;
                                                var672 = var670[var666];
                                                if (var672 != null) {
                                                    if (var663 > 31) {
                                                        var676 = var672.high;
                                                    } else {
                                                        var676 = var672.low;
                                                    }
                                                    var669 = var676 & 1 << var663 != 0;
                                                } else {
                                                    var669 = false;
                                                }
                                            }
                                        } else {
                                            var669 = true;
                                        }
                                        if (!var669) {
                                            var449 = false;
                                            break;
                                        }
                                        var682 = var448 - var444;
                                        var448 = var682;
                                        if (var682 < 0) {
                                            var55 += var56;
                                            var448 += var441;
                                        }
                                    }
                                }
                                var167 = var449;
                            }
                        } else {
                            var686 = var176;
                            var687 = var189;
                            var688 = var198;
                            var689 = var211;
                            if (false) {
                                var67 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var67 = this.isPositionEmpty;
                            }
                            if (var67(var176, var189) && var67(var198, var211)) {
                                var693 = var211 - var189;
                                var694 = var198 - var176;
                                var696 = (var693 < 0 ? -var693 : var693);
                                var698 = (var694 < 0 ? -var694 : var694);
                                var699 = var696 > var698;
                                if (var696 > var698) {
                                    var686 = var189;
                                    var687 = var176;
                                    var688 = var211;
                                    var689 = var198;
                                }
                                if (var688 < var686) {
                                    var700 = var686;
                                    var686 = var688;
                                    var688 = var700;
                                    var701 = var687;
                                    var687 = var689;
                                    var689 = var701;
                                }
                                var702 = var688 - var686;
                                var703 = var689 - var687;
                                var707 = Math.floor((var689 - var687 < 0 ? -var703 : var703));
                                var711 = Math.floor(var702 / 2.0);
                                var712 = var687;
                                var713 = (var687 < var689 ? 1 : -1);
                                var714 = true;
                                if (var699) {
                                    var717 = var688 + 1;
                                    for (var718 in var686...var717) {
                                        var719 = var67(var712, var718);
                                        if (!var719) {
                                            var714 = false;
                                            break;
                                        }
                                        var721 = var711 - var707;
                                        var711 = var721;
                                        if (var721 < 0) {
                                            var712 += var713;
                                            var711 += var702;
                                        }
                                    }
                                } else {
                                    var727 = var688 + 1;
                                    for (var728 in var686...var727) {
                                        var729 = var67(var728, var712);
                                        if (!var729) {
                                            var714 = false;
                                            break;
                                        }
                                        var731 = var711 - var707;
                                        var711 = var731;
                                        if (var731 < 0) {
                                            var712 += var713;
                                            var711 += var702;
                                        }
                                    }
                                }
                                var167 = var714;
                            } else {
                                var167 = false;
                            }
                        }
                    }
                } else {
                    var167 = false;
                }
            }
            if (var167) {
                var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
                inf = Data.item.byId.get("P_DeployedDmg");
                this._level.game.hero.setAffectS(58, cast(inf.props.duration, Float));
            }
        }
    }

    public function canCrawlThrought(x: Int, y: Int): Bool {
        return false;
    }

    public function updateLastSprPos(): Void {
        this.lastSprX = this.get_targetSprPosX();
        this.lastSprY = this.get_targetSprPosY();
    }

    public function slopeCollisionHandling(dir: Int, mval: Float): Void {
        var var3: LevelMap;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var vDir: Int = dir * (var3.collisions[this.cx + this.cy * var3.wid] & 1024 != 0 ? 1 : -1);
        var var55: Bool;
        if (vDir == 1 && (this.xr < 0.0 || this.xr > 1.0)) {
            var var9: LevelMap;
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            var var38: Int = this.cx + dir;
            var var40: Int = this.cy + vDir;
            var55 = !(var38 >= 0 && var38 < var9.wid && var40 >= 0 && var40 < var9.hei && var9.collisions[var38 + var40 * var9.wid] & 512 != 0);
        } else {
            var55 = false;
        }
        if (var55) {
            return;
        }
        if (vDir == 1 && this.dy < 0.0) {
            return;
        }
        this.yr += mval * vDir;
        while (this.yr < 0.0) {
            this.cy--;
            this.yr += 1.0;
        }
        while (this.yr > 1.0) {
            this.cy++;
            this.yr -= 1.0;
        }
        var newCx: Int = this.cx;
        var newXr: Float = this.xr;
        while (true) {
            if (!((1 + dir) / 2.0 < newXr * dir)) {
                break;
            }
            newCx += dir;
            newXr -= dir;
        }
        var var80: LevelMap;
        if (this._level == null) {
            var80 = null;
        } else {
            var80 = this._level.map;
        }
        this.yr = var80.getGroundYr(newCx, this.cy, newXr);
        var var84: LevelMap;
        if (this._level == null) {
            var84 = null;
        } else {
            var84 = this._level.map;
        }
        if (dir == (var84.collisions[this.cx + this.cy * var84.wid] & 1024 != 0 ? -1 : 1)) {
            var var102: Float = Math.abs(this.dx);
            var var104: Float = Math.abs(this.dy);
            if (var104 < var102 || this.dy > 0.0) {
                this.dy = 0.0;
            }
        } else {
            if (this.dy > 0.0) {
                this.dy = 0.0;
            }
        }
    }

    public function updatePositionXY(): Void {
        var accu: Float = this.dx + this.bdx;
        var mdir: Int = (accu > 0.0 ? 1 : -1);
        accu *= mdir;
        var var11: Bool;
        if (this._level != null) {
            var var8: LevelMap;
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            if (var8 != null && !this.ignoreSlopes) {
                var var61: LevelMap;
                if (this._level == null) {
                    var61 = null;
                } else {
                    var61 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var11 = cx2 >= 0 && cx2 < var61.wid && cy2 >= 0 && cy2 < var61.hei && var61.collisions[cx2 + cy2 * var61.wid] & 512 != 0;
            } else {
                var11 = false;
            }
        } else {
            var11 = false;
        }
        var var202: Bool;
        if (var11) {
            var var155: Bool;
            if (this.yr == 1.0) {
                var var77: LevelMap;
                if (this._level == null) {
                    var77 = null;
                } else {
                    var77 = this._level.map;
                }
                var var81: Int;
                var81 = this.cx + this.dir;
                var cy3: Int;
                cy3 = this.cy;
                if (var81 >= 0 && var81 < var77.wid && cy3 >= 0 && cy3 < var77.hei) {
                    if (var81 < 0 || var81 >= var77.wid || cy3 < 0 || cy3 >= var77.hei || var77.collisions[var81 + cy3 * var77.wid] & 225 == 1) {
                        var var19: Bool;
                        if (var81 >= 0 && var81 < var77.wid && cy3 >= 0 && cy3 < var77.hei) {
                            if (var77.collisions[var81 + cy3 * var77.wid] & 8 != 0) {
                                if (var81 < 0 || var81 >= var77.wid || cy3 + 1 < 0 || cy3 + 1 >= var77.hei || var77.collisions[var81 + (cy3 + 1) * var77.wid] & 1 != 0) {
                                    var19 = var81 >= 0 && var81 < var77.wid && cy3 - 1 >= 0 && cy3 - 1 < var77.hei && var77.collisions[var81 + (cy3 - 1) * var77.wid] & 512 != 0;
                                } else {
                                    var19 = true;
                                }
                            } else {
                                var19 = false;
                            }
                        } else {
                            var19 = false;
                        }
                        var155 = !var19;
                    } else {
                        var155 = false;
                    }
                } else {
                    var155 = false;
                }
            } else {
                var155 = true;
            }
            var var182: Bool;
            if (!var155) {
                var var160: LevelMap;
                if (this._level == null) {
                    var160 = null;
                } else {
                    var160 = this._level.map;
                }
                var var164: Int;
                var164 = this.cx + this.dir;
                var cy4: Int;
                cy4 = this.cy;
                var182 = var164 >= 0 && var164 < var160.wid && cy4 >= 0 && cy4 < var160.hei && var160.collisions[var164 + cy4 * var160.wid] & 32 != 0;
            } else {
                var182 = true;
            }
            if (!var182) {
                var var184: LevelMap;
                if (this._level == null) {
                    var184 = null;
                } else {
                    var184 = this._level.map;
                }
                var202 = var184.collisions[this.cx + (this.cy + 1) * var184.wid] & 128 != 0;
            } else {
                var202 = true;
            }
        } else {
            var202 = false;
        }
        var var206: Bool;
        if (var202) {
            var var205: Int = Type.enumIndex(this.collisionMode);
            var206 = switch (var205) {
                case 0, 7: true;
                default: false;
            }
        } else {
            var206 = false;
        }
        if (var206 && !this.ignoreSlopes && this.ignoreGround == null) {
            accu *= 0.8;
        }
        var mval: Float;
        while (accu > 0.0) {
            if (accu >= this.maxStep) {
                mval = this.maxStep;
            } else {
                mval = accu;
            }
            this.xr += mdir * mval;
            accu -= mval;
            var collisionMode2: CollisionMode = this.collisionMode;
            var var217: Int = Type.enumIndex(this.collisionMode);
            var var794: LevelMap;
            var var798: LevelMap;
            var var800: Int;
            var var801: Int;
            var var818: Bool;
            var var822: LevelMap;
            var var824: Int;
            var var825: Int;
            var var826: Int;
            var var827: Int;
            var var853: Array<Int>;
            var var854: Int;
            var var856: Int;
            var var858: Int;
            var var902: Bool;
            var var904: Bool;
            var var909: LevelMap;
            var var911: Int;
            var var912: Int;
            var var913: Int;
            var var914: Int;
            var var931: Bool;
            var var933: LevelMap;
            var var935: Array<Int>;
            var var936: Int;
            var var937: Int;
            var var952: Bool;
            var var955: CollisionMode;
            var var957: Bool;
            var var962: Int;
            var var963: Int;
            var var968: Int;
            var var969: Int;
            switch (var217) {
                case 0, 1, 3, 4, 5, 6:
                case 2, 7:
                    if (this._level != null) {
                        if (this._level == null) {
                            var794 = null;
                        } else {
                            var794 = this._level.map;
                        }
                        if (var794 != null && !this.ignoreSlopes) {
                            if (this._level == null) {
                                var798 = null;
                            } else {
                                var798 = this._level.map;
                            }
                            var800 = this.cx;
                            var801 = this.cy;
                            var818 = var800 >= 0 && var800 < var798.wid && var801 >= 0 && var801 < var798.hei && var798.collisions[var800 + var801 * var798.wid] & 512 != 0;
                        } else {
                            var818 = false;
                        }
                    } else {
                        var818 = false;
                    }
                    if (var818) {
                        if (this.yr == 1.0) {
                            if (this._level == null) {
                                var822 = null;
                            } else {
                                var822 = this._level.map;
                            }
                            var824 = this.cx;
                            var825 = this.dir;
                            var826 = var824 + var825;
                            var827 = this.cy;
                            if (var826 >= 0 && var826 < var822.wid && var827 >= 0 && var827 < var822.hei) {
                                if (var826 < 0 || var826 >= var822.wid || var827 < 0 || var827 >= var822.hei || var822.collisions[var826 + var827 * var822.wid] & 225 == 1) {
                                    if (var826 >= 0 && var826 < var822.wid && var827 >= 0 && var827 < var822.hei) {
                                        var853 = var822.collisions;
                                        var854 = var822.wid;
                                        var856 = var826 + var827 * var854;
                                        var858 = var853[var856];
                                        if (var858 & 8 != 0) {
                                            if (var826 < 0 || var826 >= var822.wid || var827 + 1 < 0 || var827 + 1 >= var822.hei || var822.collisions[var826 + (var827 + 1) * var822.wid] & 1 != 0) {
                                                var902 = var826 >= 0 && var826 < var822.wid && var827 - 1 >= 0 && var827 - 1 < var822.hei && var822.collisions[var826 + (var827 - 1) * var822.wid] & 512 != 0;
                                            } else {
                                                var902 = true;
                                            }
                                        } else {
                                            var902 = false;
                                        }
                                    } else {
                                        var902 = false;
                                    }
                                    var904 = !var902;
                                } else {
                                    var904 = false;
                                }
                            } else {
                                var904 = false;
                            }
                        } else {
                            var904 = true;
                        }
                        if (!var904) {
                            if (this._level == null) {
                                var909 = null;
                            } else {
                                var909 = this._level.map;
                            }
                            var911 = this.cx;
                            var912 = this.dir;
                            var913 = var911 + var912;
                            var914 = this.cy;
                            var931 = var913 >= 0 && var913 < var909.wid && var914 >= 0 && var914 < var909.hei && var909.collisions[var913 + var914 * var909.wid] & 32 != 0;
                        } else {
                            var931 = true;
                        }
                        if (!var931) {
                            if (this._level == null) {
                                var933 = null;
                            } else {
                                var933 = this._level.map;
                            }
                            var935 = var933.collisions;
                            var936 = this.cx;
                            var937 = this.cy;
                            this.cy + 1;
                            var952 = var935[var936 + (this.cy + 1) * var933.wid] & 128 != 0;
                        } else {
                            var952 = true;
                        }
                    } else {
                        var952 = false;
                    }
                    if (var952) {
                        var955 = this.collisionMode;
                        switch (var955) {
                            case Normal, IgnoreWalls:
                                var957 = true;
                            default:
                                var957 = false;
                        }
                    } else {
                        var957 = false;
                    }
                    if (var957 && !this.ignoreSlopes && this.ignoreGround == null) {
                        this.slopeCollisionHandling(mdir, mval);
                    }
                    while (true) {
                        if (!(1.0 < this.xr)) {
                            break;
                        }
                        var962 = this.cx;
                        var963 = this.cx + 1;
                        this.cx = var963;
                        this.xr -= 1.0;
                    }
                    while (true) {
                        if (!(this.xr < 0.0)) {
                            break;
                        }
                        var968 = this.cx;
                        var969 = this.cx - 1;
                        this.cx = var969;
                        this.xr += 1.0;
                    }
                    this.onStep();
                    continue;
                default:
                    if (this._level != null) {
                        if (this._level == null) {
                            var794 = null;
                        } else {
                            var794 = this._level.map;
                        }
                        if (var794 != null && !this.ignoreSlopes) {
                            if (this._level == null) {
                                var798 = null;
                            } else {
                                var798 = this._level.map;
                            }
                            var800 = this.cx;
                            var801 = this.cy;
                            var818 = var800 >= 0 && var800 < var798.wid && var801 >= 0 && var801 < var798.hei && var798.collisions[var800 + var801 * var798.wid] & 512 != 0;
                        } else {
                            var818 = false;
                        }
                    } else {
                        var818 = false;
                    }
                    if (var818) {
                        if (this.yr == 1.0) {
                            if (this._level == null) {
                                var822 = null;
                            } else {
                                var822 = this._level.map;
                            }
                            var824 = this.cx;
                            var825 = this.dir;
                            var826 = var824 + var825;
                            var827 = this.cy;
                            if (var826 >= 0 && var826 < var822.wid && var827 >= 0 && var827 < var822.hei) {
                                if (var826 < 0 || var826 >= var822.wid || var827 < 0 || var827 >= var822.hei || var822.collisions[var826 + var827 * var822.wid] & 225 == 1) {
                                    if (var826 >= 0 && var826 < var822.wid && var827 >= 0 && var827 < var822.hei) {
                                        var853 = var822.collisions;
                                        var854 = var822.wid;
                                        var856 = var826 + var827 * var854;
                                        var858 = var853[var856];
                                        if (var858 & 8 != 0) {
                                            if (var826 < 0 || var826 >= var822.wid || var827 + 1 < 0 || var827 + 1 >= var822.hei || var822.collisions[var826 + (var827 + 1) * var822.wid] & 1 != 0) {
                                                var902 = var826 >= 0 && var826 < var822.wid && var827 - 1 >= 0 && var827 - 1 < var822.hei && var822.collisions[var826 + (var827 - 1) * var822.wid] & 512 != 0;
                                            } else {
                                                var902 = true;
                                            }
                                        } else {
                                            var902 = false;
                                        }
                                    } else {
                                        var902 = false;
                                    }
                                    var904 = !var902;
                                } else {
                                    var904 = false;
                                }
                            } else {
                                var904 = false;
                            }
                        } else {
                            var904 = true;
                        }
                        if (!var904) {
                            if (this._level == null) {
                                var909 = null;
                            } else {
                                var909 = this._level.map;
                            }
                            var911 = this.cx;
                            var912 = this.dir;
                            var913 = var911 + var912;
                            var914 = this.cy;
                            var931 = var913 >= 0 && var913 < var909.wid && var914 >= 0 && var914 < var909.hei && var909.collisions[var913 + var914 * var909.wid] & 32 != 0;
                        } else {
                            var931 = true;
                        }
                        if (!var931) {
                            if (this._level == null) {
                                var933 = null;
                            } else {
                                var933 = this._level.map;
                            }
                            var935 = var933.collisions;
                            var936 = this.cx;
                            var937 = this.cy;
                            this.cy + 1;
                            var952 = var935[var936 + (this.cy + 1) * var933.wid] & 128 != 0;
                        } else {
                            var952 = true;
                        }
                    } else {
                        var952 = false;
                    }
                    if (var952) {
                        var955 = this.collisionMode;
                        switch (var955) {
                            case Normal, IgnoreWalls:
                                var957 = true;
                            default:
                                var957 = false;
                        }
                    } else {
                        var957 = false;
                    }
                    if (var957 && !this.ignoreSlopes && this.ignoreGround == null) {
                        this.slopeCollisionHandling(mdir, mval);
                    }
                    while (true) {
                        if (!(1.0 < this.xr)) {
                            break;
                        }
                        var962 = this.cx;
                        var963 = this.cx + 1;
                        this.cx = var963;
                        this.xr -= 1.0;
                    }
                    while (true) {
                        if (!(this.xr < 0.0)) {
                            break;
                        }
                        var968 = this.cx;
                        var969 = this.cx - 1;
                        this.cx = var969;
                        this.xr += 1.0;
                    }
                    this.onStep();
                    continue;
            }
            var var281: Bool;
            if (this.xr < 0.45) {
                var var221: LevelMap;
                if (this._level == null) {
                    var221 = null;
                } else {
                    var221 = this._level.map;
                }
                var cx3: Int = this.cx;
                var var225: Int = this.cx - 1;
                var cy5: Int = this.cy;
                var var280: Bool;
                if (var225 >= 0 && var225 < var221.wid && cy5 >= 0 && cy5 < var221.hei) {
                    var wid2: Int;
                    wid2 = var221.wid;
                    if (var221.collisions[var225 + cy5 * var221.wid] & 8 != 0) {
                        var var244: Int;
                        var244 = cy5 + 1;
                        var var261: Bool;
                        if (var225 >= 0 && var225 < var221.wid && cy5 + 1 >= 0 && cy5 + 1 < var221.hei) {
                            var wid3: Int;
                            wid3 = var221.wid;
                            var261 = var221.collisions[var225 + var244 * var221.wid] & 1 != 0;
                        } else {
                            var261 = true;
                        }
                        if (var261) {
                            if (var225 >= 0 && var225 < var221.wid && cy5 - 1 >= 0 && cy5 - 1 < var221.hei) {
                                var wid4: Int;
                                wid4 = var221.wid;
                                var280 = var221.collisions[var225 + (cy5 - 1) * var221.wid] & 512 != 0;
                            } else {
                                var280 = false;
                            }
                        } else {
                            var280 = true;
                        }
                    } else {
                        var280 = false;
                    }
                } else {
                    var280 = false;
                }
                var281 = !var280;
            } else {
                var281 = false;
            }
            var var312: Bool;
            if (var281) {
                var var284: LevelMap;
                if (this._level == null) {
                    var284 = null;
                } else {
                    var284 = this._level.map;
                }
                var cx4: Int = this.cx;
                var var288: Int = this.cx - 1;
                var cy6: Int = this.cy;
                var var306: Bool;
                if (var288 >= 0 && var288 < var284.wid && cy6 >= 0 && cy6 < var284.hei) {
                    var wid5: Int;
                    wid5 = var284.wid;
                    var306 = var284.collisions[var288 + cy6 * var284.wid] & 1 != 0;
                } else {
                    var306 = true;
                }
                var312 = var306 && !this.canCrawlThrought(this.cx - 1, this.cy);
            } else {
                var312 = false;
            }
            var var498: Bool;
            if (var312) {
                var var28: Bool;
                if (this._level != null) {
                    var var315: LevelMap;
                    if (this._level == null) {
                        var315 = null;
                    } else {
                        var315 = this._level.map;
                    }
                    if (var315 != null && !this.ignoreSlopes) {
                        var var319: LevelMap;
                        if (this._level == null) {
                            var319 = null;
                        } else {
                            var319 = this._level.map;
                        }
                        var cx5: Int;
                        cx5 = this.cx;
                        var cy7: Int;
                        cy7 = this.cy;
                        if (cx5 >= 0 && cx5 < var319.wid && cy7 >= 0 && cy7 < var319.hei) {
                            var wid6: Int;
                            wid6 = var319.wid;
                            var28 = var319.collisions[cx5 + cy7 * var319.wid] & 512 != 0;
                        } else {
                            var28 = false;
                        }
                    } else {
                        var28 = false;
                    }
                } else {
                    var28 = false;
                }
                var var469: Bool;
                if (var28) {
                    var var422: Bool;
                    if (this.yr == 1.0) {
                        var var342: LevelMap;
                        if (this._level == null) {
                            var342 = null;
                        } else {
                            var342 = this._level.map;
                        }
                        var dir2: Int;
                        dir2 = this.dir;
                        var var346: Int;
                        var346 = this.cx + this.dir;
                        var cy8: Int;
                        cy8 = this.cy;
                        if (var346 >= 0 && var346 < var342.wid && cy8 >= 0 && cy8 < var342.hei) {
                            var var368: Bool;
                            if (var346 >= 0 && var346 < var342.wid && cy8 >= 0 && cy8 < var342.hei) {
                                var wid7: Int;
                                wid7 = var342.wid;
                                var368 = var342.collisions[var346 + cy8 * var342.wid] & 225 == 1;
                            } else {
                                var368 = true;
                            }
                            if (var368) {
                                var var29: Bool;
                                if (var346 >= 0 && var346 < var342.wid && cy8 >= 0 && cy8 < var342.hei) {
                                    var wid8: Int;
                                    wid8 = var342.wid;
                                    if (var342.collisions[var346 + cy8 * var342.wid] & 8 != 0) {
                                        var var386: Int;
                                        var386 = cy8 + 1;
                                        var var403: Bool;
                                        if (var346 >= 0 && var346 < var342.wid && cy8 + 1 >= 0 && cy8 + 1 < var342.hei) {
                                            var wid9: Int;
                                            wid9 = var342.wid;
                                            var403 = var342.collisions[var346 + var386 * var342.wid] & 1 != 0;
                                        } else {
                                            var403 = true;
                                        }
                                        if (var403) {
                                            if (var346 >= 0 && var346 < var342.wid && cy8 - 1 >= 0 && cy8 - 1 < var342.hei) {
                                                var wid10: Int;
                                                wid10 = var342.wid;
                                                var29 = var342.collisions[var346 + (cy8 - 1) * var342.wid] & 512 != 0;
                                            } else {
                                                var29 = false;
                                            }
                                        } else {
                                            var29 = true;
                                        }
                                    } else {
                                        var29 = false;
                                    }
                                } else {
                                    var29 = false;
                                }
                                var422 = !var29;
                            } else {
                                var422 = false;
                            }
                        } else {
                            var422 = false;
                        }
                    } else {
                        var422 = true;
                    }
                    var var449: Bool;
                    if (!var422) {
                        var var427: LevelMap;
                        if (this._level == null) {
                            var427 = null;
                        } else {
                            var427 = this._level.map;
                        }
                        var dir3: Int;
                        dir3 = this.dir;
                        var var431: Int;
                        var431 = this.cx + this.dir;
                        var cy9: Int;
                        cy9 = this.cy;
                        if (var431 >= 0 && var431 < var427.wid && cy9 >= 0 && cy9 < var427.hei) {
                            var wid11: Int;
                            wid11 = var427.wid;
                            var449 = var427.collisions[var431 + cy9 * var427.wid] & 32 != 0;
                        } else {
                            var449 = false;
                        }
                    } else {
                        var449 = true;
                    }
                    if (!var449) {
                        var var451: LevelMap;
                        if (this._level == null) {
                            var451 = null;
                        } else {
                            var451 = this._level.map;
                        }
                        var cy10: Int;
                        cy10 = this.cy;
                        var var457: Int;
                        var457 = this.cy + 1;
                        var wid12: Int;
                        wid12 = var451.wid;
                        var469 = var451.collisions[this.cx + var457 * var451.wid] & 128 != 0;
                    } else {
                        var469 = true;
                    }
                } else {
                    var469 = false;
                }
                if (var469) {
                    var var473: LevelMap;
                    if (this._level == null) {
                        var473 = null;
                    } else {
                        var473 = this._level.map;
                    }
                    var cx6: Int;
                    cx6 = this.cx;
                    var var477: Int;
                    var477 = this.cx - 1;
                    var cy11: Int;
                    cy11 = this.cy;
                    var var480: Int;
                    var480 = this.cy - 1;
                    var var497: Bool;
                    if (var477 >= 0 && var477 < var473.wid && var480 >= 0 && var480 < var473.hei) {
                        var wid13: Int;
                        wid13 = var473.wid;
                        var497 = var473.collisions[var477 + var480 * var473.wid] & 1 != 0;
                    } else {
                        var497 = true;
                    }
                    var498 = var497;
                } else {
                    var498 = true;
                }
            } else {
                var498 = false;
            }
            if (var498) {
                this.onTouchWall(-1);
                this.xr = 0.45;
                accu = 0.0;
            }
            var var568: Bool;
            if (this.xr > 0.55) {
                var var507: LevelMap;
                if (this._level == null) {
                    var507 = null;
                } else {
                    var507 = this._level.map;
                }
                var cx7: Int = this.cx;
                var var511: Int = this.cx + 1;
                var cy12: Int = this.cy;
                var var566: Bool;
                if (var511 >= 0 && var511 < var507.wid && cy12 >= 0 && cy12 < var507.hei) {
                    var wid14: Int;
                    wid14 = var507.wid;
                    if (var507.collisions[var511 + cy12 * var507.wid] & 8 != 0) {
                        var var530: Int;
                        var530 = cy12 + 1;
                        var var547: Bool;
                        if (var511 >= 0 && var511 < var507.wid && cy12 + 1 >= 0 && cy12 + 1 < var507.hei) {
                            var wid15: Int;
                            wid15 = var507.wid;
                            var547 = var507.collisions[var511 + var530 * var507.wid] & 1 != 0;
                        } else {
                            var547 = true;
                        }
                        if (var547) {
                            if (var511 >= 0 && var511 < var507.wid && cy12 - 1 >= 0 && cy12 - 1 < var507.hei) {
                                var wid16: Int;
                                wid16 = var507.wid;
                                var566 = var507.collisions[var511 + (cy12 - 1) * var507.wid] & 512 != 0;
                            } else {
                                var566 = false;
                            }
                        } else {
                            var566 = true;
                        }
                    } else {
                        var566 = false;
                    }
                } else {
                    var566 = false;
                }
                var568 = !var566;
            } else {
                var568 = false;
            }
            var var599: Bool;
            if (var568) {
                var var571: LevelMap;
                if (this._level == null) {
                    var571 = null;
                } else {
                    var571 = this._level.map;
                }
                var cx8: Int = this.cx;
                var var575: Int = this.cx + 1;
                var cy13: Int = this.cy;
                var var593: Bool;
                if (var575 >= 0 && var575 < var571.wid && cy13 >= 0 && cy13 < var571.hei) {
                    var wid17: Int;
                    wid17 = var571.wid;
                    var593 = var571.collisions[var575 + cy13 * var571.wid] & 1 != 0;
                } else {
                    var593 = true;
                }
                var599 = var593 && !this.canCrawlThrought(this.cx + 1, this.cy);
            } else {
                var599 = false;
            }
            var var786: Bool;
            if (var599) {
                var var626: Bool;
                if (this._level != null) {
                    var var602: LevelMap;
                    if (this._level == null) {
                        var602 = null;
                    } else {
                        var602 = this._level.map;
                    }
                    if (var602 != null && !this.ignoreSlopes) {
                        var var606: LevelMap;
                        if (this._level == null) {
                            var606 = null;
                        } else {
                            var606 = this._level.map;
                        }
                        var cx9: Int;
                        cx9 = this.cx;
                        var cy14: Int;
                        cy14 = this.cy;
                        if (cx9 >= 0 && cx9 < var606.wid && cy14 >= 0 && cy14 < var606.hei) {
                            var wid18: Int;
                            wid18 = var606.wid;
                            var626 = var606.collisions[cx9 + cy14 * var606.wid] & 512 != 0;
                        } else {
                            var626 = false;
                        }
                    } else {
                        var626 = false;
                    }
                } else {
                    var626 = false;
                }
                var var757: Bool;
                if (var626) {
                    var var710: Bool;
                    if (this.yr == 1.0) {
                        var var630: LevelMap;
                        if (this._level == null) {
                            var630 = null;
                        } else {
                            var630 = this._level.map;
                        }
                        var dir4: Int;
                        dir4 = this.dir;
                        var var634: Int;
                        var634 = this.cx + this.dir;
                        var cy15: Int;
                        cy15 = this.cy;
                        if (var634 >= 0 && var634 < var630.wid && cy15 >= 0 && cy15 < var630.hei) {
                            var var656: Bool;
                            if (var634 >= 0 && var634 < var630.wid && cy15 >= 0 && cy15 < var630.hei) {
                                var wid19: Int;
                                wid19 = var630.wid;
                                var656 = var630.collisions[var634 + cy15 * var630.wid] & 225 == 1;
                            } else {
                                var656 = true;
                            }
                            if (var656) {
                                var var32: Bool;
                                if (var634 >= 0 && var634 < var630.wid && cy15 >= 0 && cy15 < var630.hei) {
                                    var wid20: Int;
                                    wid20 = var630.wid;
                                    if (var630.collisions[var634 + cy15 * var630.wid] & 8 != 0) {
                                        var var674: Int;
                                        var674 = cy15 + 1;
                                        var var691: Bool;
                                        if (var634 >= 0 && var634 < var630.wid && cy15 + 1 >= 0 && cy15 + 1 < var630.hei) {
                                            var wid21: Int;
                                            wid21 = var630.wid;
                                            var691 = var630.collisions[var634 + var674 * var630.wid] & 1 != 0;
                                        } else {
                                            var691 = true;
                                        }
                                        if (var691) {
                                            if (var634 >= 0 && var634 < var630.wid && cy15 - 1 >= 0 && cy15 - 1 < var630.hei) {
                                                var wid22: Int;
                                                wid22 = var630.wid;
                                                var32 = var630.collisions[var634 + (cy15 - 1) * var630.wid] & 512 != 0;
                                            } else {
                                                var32 = false;
                                            }
                                        } else {
                                            var32 = true;
                                        }
                                    } else {
                                        var32 = false;
                                    }
                                } else {
                                    var32 = false;
                                }
                                var710 = !var32;
                            } else {
                                var710 = false;
                            }
                        } else {
                            var710 = false;
                        }
                    } else {
                        var710 = true;
                    }
                    var var737: Bool;
                    if (!var710) {
                        var var715: LevelMap;
                        if (this._level == null) {
                            var715 = null;
                        } else {
                            var715 = this._level.map;
                        }
                        var dir5: Int;
                        dir5 = this.dir;
                        var var719: Int;
                        var719 = this.cx + this.dir;
                        var cy16: Int;
                        cy16 = this.cy;
                        if (var719 >= 0 && var719 < var715.wid && cy16 >= 0 && cy16 < var715.hei) {
                            var wid23: Int;
                            wid23 = var715.wid;
                            var737 = var715.collisions[var719 + cy16 * var715.wid] & 32 != 0;
                        } else {
                            var737 = false;
                        }
                    } else {
                        var737 = true;
                    }
                    if (!var737) {
                        var var739: LevelMap;
                        if (this._level == null) {
                            var739 = null;
                        } else {
                            var739 = this._level.map;
                        }
                        var cy17: Int;
                        cy17 = this.cy;
                        var var745: Int;
                        var745 = this.cy + 1;
                        var wid24: Int;
                        wid24 = var739.wid;
                        var757 = var739.collisions[this.cx + var745 * var739.wid] & 128 != 0;
                    } else {
                        var757 = true;
                    }
                } else {
                    var757 = false;
                }
                if (var757) {
                    var var761: LevelMap;
                    if (this._level == null) {
                        var761 = null;
                    } else {
                        var761 = this._level.map;
                    }
                    var cx10: Int;
                    cx10 = this.cx;
                    var var765: Int;
                    var765 = this.cx + 1;
                    var cy18: Int;
                    cy18 = this.cy;
                    var var768: Int;
                    var768 = this.cy - 1;
                    var var785: Bool;
                    if (var765 >= 0 && var765 < var761.wid && var768 >= 0 && var768 < var761.hei) {
                        var wid25: Int;
                        wid25 = var761.wid;
                        var785 = var761.collisions[var765 + var768 * var761.wid] & 1 != 0;
                    } else {
                        var785 = true;
                    }
                    var786 = var785;
                } else {
                    var786 = true;
                }
            } else {
                var786 = false;
            }
            if (var786) {
                this.onTouchWall(1);
                this.xr = 0.55;
                accu = 0.0;
            }
            if (this._level != null) {
                if (this._level == null) {
                    var794 = null;
                } else {
                    var794 = this._level.map;
                }
                if (var794 != null && !this.ignoreSlopes) {
                    if (this._level == null) {
                        var798 = null;
                    } else {
                        var798 = this._level.map;
                    }
                    var800 = this.cx;
                    var801 = this.cy;
                    var818 = var800 >= 0 && var800 < var798.wid && var801 >= 0 && var801 < var798.hei && var798.collisions[var800 + var801 * var798.wid] & 512 != 0;
                } else {
                    var818 = false;
                }
            } else {
                var818 = false;
            }
            if (var818) {
                if (this.yr == 1.0) {
                    if (this._level == null) {
                        var822 = null;
                    } else {
                        var822 = this._level.map;
                    }
                    var824 = this.cx;
                    var825 = this.dir;
                    var826 = var824 + var825;
                    var827 = this.cy;
                    if (var826 >= 0 && var826 < var822.wid && var827 >= 0 && var827 < var822.hei) {
                        if (var826 < 0 || var826 >= var822.wid || var827 < 0 || var827 >= var822.hei || var822.collisions[var826 + var827 * var822.wid] & 225 == 1) {
                            if (var826 >= 0 && var826 < var822.wid && var827 >= 0 && var827 < var822.hei) {
                                var853 = var822.collisions;
                                var854 = var822.wid;
                                var856 = var826 + var827 * var854;
                                var858 = var853[var856];
                                if (var858 & 8 != 0) {
                                    if (var826 < 0 || var826 >= var822.wid || var827 + 1 < 0 || var827 + 1 >= var822.hei || var822.collisions[var826 + (var827 + 1) * var822.wid] & 1 != 0) {
                                        var902 = var826 >= 0 && var826 < var822.wid && var827 - 1 >= 0 && var827 - 1 < var822.hei && var822.collisions[var826 + (var827 - 1) * var822.wid] & 512 != 0;
                                    } else {
                                        var902 = true;
                                    }
                                } else {
                                    var902 = false;
                                }
                            } else {
                                var902 = false;
                            }
                            var904 = !var902;
                        } else {
                            var904 = false;
                        }
                    } else {
                        var904 = false;
                    }
                } else {
                    var904 = true;
                }
                if (!var904) {
                    if (this._level == null) {
                        var909 = null;
                    } else {
                        var909 = this._level.map;
                    }
                    var911 = this.cx;
                    var912 = this.dir;
                    var913 = var911 + var912;
                    var914 = this.cy;
                    var931 = var913 >= 0 && var913 < var909.wid && var914 >= 0 && var914 < var909.hei && var909.collisions[var913 + var914 * var909.wid] & 32 != 0;
                } else {
                    var931 = true;
                }
                if (!var931) {
                    if (this._level == null) {
                        var933 = null;
                    } else {
                        var933 = this._level.map;
                    }
                    var935 = var933.collisions;
                    var936 = this.cx;
                    var937 = this.cy;
                    var952 = var935[var936 + (this.cy + 1) * var933.wid] & 128 != 0;
                } else {
                    var952 = true;
                }
            } else {
                var952 = false;
            }
            if (var952) {
                var955 = this.collisionMode;
                switch (var955) {
                    case Normal, IgnoreWalls:
                        var957 = true;
                    default:
                        var957 = false;
                }
            } else {
                var957 = false;
            }
            if (var957 && !this.ignoreSlopes && this.ignoreGround == null) {
                this.slopeCollisionHandling(mdir, mval);
            }
            while (true) {
                if (!(1.0 < this.xr)) {
                    break;
                }
                var962 = this.cx;
                var963 = this.cx + 1;
                this.cx = var963;
                this.xr -= 1.0;
            }
            while (true) {
                if (!(this.xr < 0.0)) {
                    break;
                }
                var968 = this.cx;
                var969 = this.cx - 1;
                this.cx = var969;
                var xr2: Float = this.xr;
                this.xr += 1.0;
            }
            this.onStep();
        }
        var dx2: Float = this.dx;
        var var975: Float;
        if (this.tempFrict >= 0.0) {
            var975 = this.tempFrict;
        } else {
            var975 = this.frict;
        }
        var var976: Float = dx2 * var975;
        this.dx = var976;
        if ((var976 < 0.0 ? -var976 : var976) <= 0.01) {
            this.dx = 0.0;
        }
        var bdx2: Float = this.bdx;
        var var983: Float;
        if (this.tempBumpFrict >= 0.0) {
            var983 = this.tempBumpFrict;
        } else {
            var983 = this.bumpFrict;
        }
        var var984: Float = bdx2 * var983;
        this.bdx = var984;
        if ((var984 < 0.0 ? -var984 : var984) <= 0.01) {
            this.bdx = 0.0;
        }
        var var988: LevelMap;
        if (this._level == null) {
            var988 = null;
        } else {
            var988 = this._level.map;
        }
        var grYr: Float = var988.getGroundYr(this.cx, this.cy, this.xr, this.yr);
        var var26: Float;
        var var1011: Bool;
        if (this.dy + this.bdy == 0.0) {
            if (this.affects[4].length <= 0) {
                if (this.affects[61].length <= 0 && this.hasGravity && this.yr < grYr) {
                    var26 = this.yr;
                    var var1009: Float;
                    var1009 = grYr - var26;
                    var26 = (grYr - var26 < 0.0 ? -var1009 : var1009);
                    var1011 = var26 <= 0.3;
                } else {
                    var1011 = false;
                }
            } else {
                var1011 = false;
            }
        } else {
            var1011 = false;
        }
        var var1057: Bool;
        if (var1011 && this.collisionMode != CollisionMode.None) {
            var var1014: LevelMap;
            if (this._level == null) {
                var1014 = null;
            } else {
                var1014 = this._level.map;
            }
            var cx11: Int = this.cx;
            var var1019: Int = this.cy + 1;
            if (!(cx11 < 0 || cx11 >= var1014.wid || var1019 < 0 || var1019 >= var1014.hei || var1014.collisions[cx11 + var1019 * var1014.wid] & 1 != 0)) {
                var var14: LevelMap;
                if (this._level == null) {
                    var14 = null;
                } else {
                    var14 = this._level.map;
                }
                var cx12: Int;
                cx12 = this.cx;
                var cy19: Int;
                cy19 = this.cy;
                var1057 = cx12 >= 0 && cx12 < var14.wid && cy19 >= 0 && cy19 < var14.hei && var14.collisions[cx12 + cy19 * var14.wid] & 512 != 0;
            } else {
                var1057 = true;
            }
        } else {
            var1057 = false;
        }
        if (var1057 && (this.ignoreGround == null || this.cy >= this.ignoreGround.untilY)) {
            this.yr = grYr;
        }
        var var1131: Bool;
        if (this.affects[4].length <= 0) {
            if (this.affects[61].length <= 0 && this.hasGravity) {
                var var1127: Bool;
                if (!(this.yr < grYr) && !(grYr < this.yr)) {
                    var var1082: LevelMap;
                    if (this._level == null) {
                        var1082 = null;
                    } else {
                        var1082 = this._level.map;
                    }
                    var cx13: Int;
                    cx13 = this.cx;
                    var var1087: Int;
                    var1087 = this.cy + 1;
                    if (!(cx13 < 0 || cx13 >= var1082.wid || var1087 < 0 || var1087 >= var1082.hei || var1082.collisions[cx13 + var1087 * var1082.wid] & 1 != 0)) {
                        var var1106: LevelMap;
                        if (this._level == null) {
                            var1106 = null;
                        } else {
                            var1106 = this._level.map;
                        }
                        var cx14: Int;
                        cx14 = this.cx;
                        var cy20: Int;
                        cy20 = this.cy;
                        var1127 = !(cx14 >= 0 && cx14 < var1106.wid && cy20 >= 0 && cy20 < var1106.hei && var1106.collisions[cx14 + cy20 * var1106.wid] & 512 != 0);
                    } else {
                        var1127 = false;
                    }
                } else {
                    var1127 = true;
                }
                var1131 = var1127 || this.collisionMode == CollisionMode.None;
            } else {
                var1131 = false;
            }
        } else {
            var1131 = false;
        }
        if (var1131) {
            this.dy += this.gravity * (this.affects[11].length > 0 ? 1.5 : 1.0) * (this.affects[46].length > 0 ? 1.5 : 1.0);
        }
        var var1215: Bool;
        if (this._level != null) {
            var var1155: LevelMap;
            if (this._level == null) {
                var1155 = null;
            } else {
                var1155 = this._level.map;
            }
            if (var1155 != null) {
                var var1158: LevelMap;
                if (this._level == null) {
                    var1158 = null;
                } else {
                    var1158 = this._level.map;
                }
                var cx15: Int;
                cx15 = this.cx;
                var var1163: Int;
                var1163 = this.cy + 1;
                var var1195: LevelMap;
                var var1197: Int;
                var var1198: Int;
                if (cx15 < 0 || cx15 >= var1158.wid || var1163 < 0 || var1163 >= var1158.hei || var1158.collisions[cx15 + var1163 * var1158.wid] & 1 != 0) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var1183: LevelMap;
                    if (this._level == null) {
                        var1183 = null;
                    } else {
                        var1183 = this._level.map;
                    }
                    var26 = var1183.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= var26 && this.dy == 0.0) {
                        var1215 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var1195 = null;
                            } else {
                                var1195 = this._level.map;
                            }
                            var1197 = this.cx;
                            var1198 = this.cy;
                            var1215 = var1197 >= 0 && var1197 < var1195.wid && var1198 >= 0 && var1198 < var1195.hei && var1195.collisions[var1197 + var1198 * var1195.wid] & 512 != 0;
                        } else {
                            var1215 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var1195 = null;
                        } else {
                            var1195 = this._level.map;
                        }
                        var1197 = this.cx;
                        var1198 = this.cy;
                        var1215 = var1197 >= 0 && var1197 < var1195.wid && var1198 >= 0 && var1198 < var1195.hei && var1195.collisions[var1197 + var1198 * var1195.wid] & 512 != 0;
                    } else {
                        var1215 = false;
                    }
                }
            } else {
                var1215 = false;
            }
        } else {
            var1215 = false;
        }
        var var43: Float;
        if (!var1215 && this.collisionMode != CollisionMode.Ladder && this.collisionMode != CollisionMode.WallGrab && !(0.0 >= this.dy)) {
            var var1228: Float = (this.cy + this.yr) * 24.0;
            var fallStartY2: Float = this.fallStartY;
            if (var1228 < fallStartY2) {
                var43 = var1228;
            } else {
                var43 = fallStartY2;
            }
            this.fallStartY = var43;
        } else {
            this.fallStartY = (this.cy + this.yr) * 24.0;
        }
        accu = this.dy + this.bdy;
        mdir = (accu > 0.0 ? 1 : -1);
        accu *= mdir;
        var var1254: Bool;
        if (this.ignoreGround != null) {
            var var1232: LevelMap;
            if (this._level == null) {
                var1232 = null;
            } else {
                var1232 = this._level.map;
            }
            var cx16: Int = this.cx;
            var var1237: Int = this.cy + 1;
            var1254 = cx16 < 0 || cx16 >= var1232.wid || var1237 < 0 || var1237 >= var1232.hei || var1232.collisions[cx16 + var1237 * var1232.wid] & 1 != 0;
        } else {
            var1254 = false;
        }
        var var1317: Bool;
        if (var1254) {
            var var1256: LevelMap;
            if (this._level == null) {
                var1256 = null;
            } else {
                var1256 = this._level.map;
            }
            var cx17: Int = this.cx;
            var var1261: Int = this.cy + 1;
            var var1315: Bool;
            if (cx17 >= 0 && cx17 < var1256.wid && var1261 >= 0 && var1261 < var1256.hei) {
                if (var1256.collisions[cx17 + var1261 * var1256.wid] & 8 != 0) {
                    if (cx17 < 0 || cx17 >= var1256.wid || var1261 + 1 < 0 || var1261 + 1 >= var1256.hei || var1256.collisions[cx17 + (var1261 + 1) * var1256.wid] & 1 != 0) {
                        var1315 = cx17 >= 0 && cx17 < var1256.wid && var1261 - 1 >= 0 && var1261 - 1 < var1256.hei && var1256.collisions[cx17 + (var1261 - 1) * var1256.wid] & 512 != 0;
                    } else {
                        var1315 = true;
                    }
                } else {
                    var1315 = false;
                }
            } else {
                var1315 = false;
            }
            var1317 = !var1315;
        } else {
            var1317 = false;
        }
        if (var1317) {
            this.ignoreGround = null;
        }
        var grYr1: Float;
        while (accu > 0.0) {
            if (accu >= this.maxStep) {
                mval = this.maxStep;
            } else {
                mval = accu;
            }
            var43 = this.yr;
            var43 = this.yr + mdir * mval;
            this.yr = var43;
            accu -= mval;
            var var1322: LevelMap;
            if (this._level == null) {
                var1322 = null;
            } else {
                var1322 = this._level.map;
            }
            var43 = this.xr;
            var yr3: Float = this.yr;
            grYr1 = var1322.getGroundYr(this.cx, this.cy, var43, this.yr);
            var collisionMode3: CollisionMode = this.collisionMode;
            var var1330: Int = Type.enumIndex(this.collisionMode);
            var var45: Float;
            var var1808: LevelMap;
            var var1810: Int;
            var var1811: Int;
            var var1813: Int;
            var var1830: Bool;
            var var1832: LevelMap;
            var var1834: Int;
            var var1835: Int;
            var var1840: Float;
            var var52: Float;
            var var1845: Int;
            var var1846: Int;
            var var1852: Int;
            var var1853: Int;
            var var1778: Bool;
            var var1804: Bool;
            switch (var1330) {
                case 0, 1, 6, 7:
                case 2:
                    var45 = this.yr;
                    if (var45 > 1.0) {
                        if (this._level == null) {
                            var1808 = null;
                        } else {
                            var1808 = this._level.map;
                        }
                        var1810 = this.cx;
                        var1811 = this.cy;
                        var1813 = this.cy + 1;
                        var1830 = var1810 >= 0 && var1810 < var1808.wid && var1813 >= 0 && var1813 < var1808.hei && var1808.collisions[var1810 + var1813 * var1808.wid] & 512 != 0;
                    } else {
                        var1830 = false;
                    }
                    if (var1830) {
                        if (this._level == null) {
                            var1832 = null;
                        } else {
                            var1832 = this._level.map;
                        }
                        var1834 = this.cx;
                        var1835 = this.cy;
                        this.cy + 1;
                        var45 = this.xr;
                        var1840 = cast 0;
                        grYr1 = var1832.getGroundYr(var1834, this.cy + 1, var45, var1840);
                        var52 = this.yr;
                        this.yr = Math.min(var52, 1.0 + grYr1);
                    }
                    while (true) {
                        if (!(1.0 < this.yr)) {
                            break;
                        }
                        var1845 = this.cy;
                        var1846 = this.cy + 1;
                        this.cy = var1846;
                        this.yr -= 1.0;
                    }
                    while (true) {
                        if (!(this.yr < 0.0)) {
                            break;
                        }
                        var1852 = this.cy;
                        var1853 = this.cy - 1;
                        this.cy = var1853;
                        this.yr += 1.0;
                    }
                    this.onStep();
                    continue;
                case 3, 4, 5:
                    if (grYr1 < this.yr) {
                        var var1756: LevelMap;
                        if (this._level == null) {
                            var1756 = null;
                        } else {
                            var1756 = this._level.map;
                        }
                        var cx30: Int;
                        cx30 = this.cx;
                        var cy34: Int;
                        cy34 = this.cy;
                        var var1761: Int;
                        var1761 = this.cy + 1;
                        if (cx30 >= 0 && cx30 < var1756.wid && var1761 >= 0 && var1761 < var1756.hei) {
                            var wid44: Int;
                            wid44 = var1756.wid;
                            var1778 = var1756.collisions[cx30 + var1761 * var1756.wid] & 1 != 0;
                        } else {
                            var1778 = true;
                        }
                    } else {
                        var1778 = false;
                    }
                    if (var1778) {
                        var var1780: LevelMap;
                        if (this._level == null) {
                            var1780 = null;
                        } else {
                            var1780 = this._level.map;
                        }
                        var cy35: Int;
                        cy35 = this.cy;
                        var var1786: Int;
                        var1786 = this.cy + 1;
                        var wid45: Int;
                        wid45 = var1780.wid;
                        var var1789: Int;
                        var1789 = this.cx + var1786 * var1780.wid;
                        var var1792: Bool;
                        if (var1789 >= var1780.fastSpots.length) {
                            var1792 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            fastSpots2 = cast var1780.fastSpots;
                            var var50: SpotFlags;
                            var50 = var1780.fastSpots[var1789];
                            if (var50 != null) {
                                var var1798: Int;
                                if (31 < 0) {
                                    var1798 = var50.high;
                                } else {
                                    var1798 = var50.low;
                                }
                                var1792 = var1798 & 1 << 0 != 0;
                            } else {
                                var1792 = false;
                            }
                        }
                        var1804 = !var1792;
                    } else {
                        var1804 = false;
                    }
                    if (var1804) {
                        this.yr = grYr1;
                        this.onTouchGround();
                    }
                    var45 = this.yr;
                    if (var45 > 1.0) {
                        if (this._level == null) {
                            var1808 = null;
                        } else {
                            var1808 = this._level.map;
                        }
                        var1810 = this.cx;
                        var1811 = this.cy;
                        var1813 = this.cy + 1;
                        var1830 = var1810 >= 0 && var1810 < var1808.wid && var1813 >= 0 && var1813 < var1808.hei && var1808.collisions[var1810 + var1813 * var1808.wid] & 512 != 0;
                    } else {
                        var1830 = false;
                    }
                    if (var1830) {
                        if (this._level == null) {
                            var1832 = null;
                        } else {
                            var1832 = this._level.map;
                        }
                        var1834 = this.cx;
                        var1835 = this.cy;
                        this.cy + 1;
                        var45 = this.xr;
                        var1840 = cast 0;
                        grYr1 = var1832.getGroundYr(var1834, this.cy + 1, var45, var1840);
                        var52 = this.yr;
                        this.yr = Math.min(var52, 1.0 + grYr1);
                    }
                    while (true) {
                        if (!(1.0 < this.yr)) {
                            break;
                        }
                        var1845 = this.cy;
                        var1846 = this.cy + 1;
                        this.cy = var1846;
                        this.yr -= 1.0;
                    }
                    while (true) {
                        if (!(this.yr < 0.0)) {
                            break;
                        }
                        var1852 = this.cy;
                        var1853 = this.cy - 1;
                        this.cy = var1853;
                        this.yr += 1.0;
                    }
                    this.onStep();
                    continue;
                default:
                    var45 = this.yr;
                    if (var45 > 1.0) {
                        if (this._level == null) {
                            var1808 = null;
                        } else {
                            var1808 = this._level.map;
                        }
                        var1810 = this.cx;
                        var1811 = this.cy;
                        var1813 = this.cy + 1;
                        var1830 = var1810 >= 0 && var1810 < var1808.wid && var1813 >= 0 && var1813 < var1808.hei && var1808.collisions[var1810 + var1813 * var1808.wid] & 512 != 0;
                    } else {
                        var1830 = false;
                    }
                    if (var1830) {
                        if (this._level == null) {
                            var1832 = null;
                        } else {
                            var1832 = this._level.map;
                        }
                        var1834 = this.cx;
                        var1835 = this.cy;
                        this.cy + 1;
                        var45 = this.xr;
                        var1840 = cast 0;
                        grYr1 = var1832.getGroundYr(var1834, this.cy + 1, var45, var1840);
                        var52 = this.yr;
                        this.yr = Math.min(var52, 1.0 + grYr1);
                    }
                    while (true) {
                        if (!(1.0 < this.yr)) {
                            break;
                        }
                        var1845 = this.cy;
                        var1846 = this.cy + 1;
                        this.cy = var1846;
                        this.yr -= 1.0;
                    }
                    while (true) {
                        if (!(this.yr < 0.0)) {
                            break;
                        }
                        var1852 = this.cy;
                        var1853 = this.cy - 1;
                        this.cy = var1853;
                        this.yr += 1.0;
                    }
                    this.onStep();
                    continue;
            }
            var var1354: Bool;
            if (this.yr < grYr1) {
                var var1332: LevelMap;
                if (this._level == null) {
                    var1332 = null;
                } else {
                    var1332 = this._level.map;
                }
                var cx18: Int = this.cx;
                var cy21: Int = this.cy;
                var var1337: Int = this.cy - 1;
                if (cx18 >= 0 && cx18 < var1332.wid && var1337 >= 0 && var1337 < var1332.hei) {
                    var wid26: Int;
                    wid26 = var1332.wid;
                    var1354 = var1332.collisions[cx18 + var1337 * var1332.wid] & 1 != 0;
                } else {
                    var1354 = true;
                }
            } else {
                var1354 = false;
            }
            var var1419: Bool;
            if (var1354) {
                var var1356: LevelMap;
                if (this._level == null) {
                    var1356 = null;
                } else {
                    var1356 = this._level.map;
                }
                var cx19: Int = this.cx;
                var cy22: Int = this.cy;
                var var1361: Int = this.cy - 1;
                var var1415: Bool;
                if (cx19 >= 0 && cx19 < var1356.wid && var1361 >= 0 && var1361 < var1356.hei) {
                    var wid27: Int;
                    wid27 = var1356.wid;
                    if (var1356.collisions[cx19 + var1361 * var1356.wid] & 8 != 0) {
                        var var1379: Int;
                        var1379 = var1361 + 1;
                        var var1396: Bool;
                        if (cx19 >= 0 && cx19 < var1356.wid && var1361 + 1 >= 0 && var1361 + 1 < var1356.hei) {
                            var wid28: Int;
                            wid28 = var1356.wid;
                            var1396 = var1356.collisions[cx19 + var1379 * var1356.wid] & 1 != 0;
                        } else {
                            var1396 = true;
                        }
                        if (var1396) {
                            if (cx19 >= 0 && cx19 < var1356.wid && var1361 - 1 >= 0 && var1361 - 1 < var1356.hei) {
                                var wid29: Int;
                                wid29 = var1356.wid;
                                var1415 = var1356.collisions[cx19 + (var1361 - 1) * var1356.wid] & 512 != 0;
                            } else {
                                var1415 = false;
                            }
                        } else {
                            var1415 = true;
                        }
                    } else {
                        var1415 = false;
                    }
                } else {
                    var1415 = false;
                }
                var1419 = !var1415 || this.collisionMode == CollisionMode.All;
            } else {
                var1419 = false;
            }
            if (var1419 && this.ignoreCeilingUntil >= this.cy) {
                this.onTouchCeil();
                if (!this.ignoreOnTouchCeilYr) {
                    this.yr = grYr1;
                }
            }
            var var1448: Bool;
            if (this.hei >= 38.400000000000006 && this.yr < 1.0) {
                var var1426: LevelMap;
                if (this._level == null) {
                    var1426 = null;
                } else {
                    var1426 = this._level.map;
                }
                var cx20: Int = this.cx;
                var cy23: Int = this.cy;
                var var1431: Int = this.cy - 2;
                if (cx20 >= 0 && cx20 < var1426.wid && var1431 >= 0 && var1431 < var1426.hei) {
                    var wid30: Int;
                    wid30 = var1426.wid;
                    var1448 = var1426.collisions[cx20 + var1431 * var1426.wid] & 1 != 0;
                } else {
                    var1448 = true;
                }
            } else {
                var1448 = false;
            }
            var var1513: Bool;
            if (var1448) {
                var var1450: LevelMap;
                if (this._level == null) {
                    var1450 = null;
                } else {
                    var1450 = this._level.map;
                }
                var cx21: Int = this.cx;
                var cy24: Int = this.cy;
                var var1455: Int = this.cy - 2;
                var var1509: Bool;
                if (cx21 >= 0 && cx21 < var1450.wid && var1455 >= 0 && var1455 < var1450.hei) {
                    var wid31: Int;
                    wid31 = var1450.wid;
                    if (var1450.collisions[cx21 + var1455 * var1450.wid] & 8 != 0) {
                        var var1473: Int;
                        var1473 = var1455 + 1;
                        var var1490: Bool;
                        if (cx21 >= 0 && cx21 < var1450.wid && var1455 + 1 >= 0 && var1455 + 1 < var1450.hei) {
                            var wid32: Int;
                            wid32 = var1450.wid;
                            var1490 = var1450.collisions[cx21 + var1473 * var1450.wid] & 1 != 0;
                        } else {
                            var1490 = true;
                        }
                        if (var1490) {
                            if (cx21 >= 0 && cx21 < var1450.wid && var1455 - 1 >= 0 && var1455 - 1 < var1450.hei) {
                                var wid33: Int;
                                wid33 = var1450.wid;
                                var1509 = var1450.collisions[cx21 + (var1455 - 1) * var1450.wid] & 512 != 0;
                            } else {
                                var1509 = false;
                            }
                        } else {
                            var1509 = true;
                        }
                    } else {
                        var1509 = false;
                    }
                } else {
                    var1509 = false;
                }
                var1513 = !var1509 || this.collisionMode == CollisionMode.All;
            } else {
                var1513 = false;
            }
            if (var1513 && this.ignoreCeilingUntil >= this.cy) {
                this.onTouchCeil();
                if (!this.ignoreOnTouchCeilYr) {
                    this.yr = grYr1;
                }
            }
            var45 = this.yr;
            var var1563: Bool;
            if (var45 >= grYr1) {
                var var1519: LevelMap;
                if (this._level == null) {
                    var1519 = null;
                } else {
                    var1519 = this._level.map;
                }
                var cx22: Int = this.cx;
                var cy25: Int = this.cy;
                var var1524: Int = this.cy + 1;
                var var1541: Bool;
                if (cx22 >= 0 && cx22 < var1519.wid && var1524 >= 0 && var1524 < var1519.hei) {
                    var wid34: Int;
                    wid34 = var1519.wid;
                    var1541 = var1519.collisions[cx22 + var1524 * var1519.wid] & 1 != 0;
                } else {
                    var1541 = true;
                }
                if (!var1541) {
                    var var1543: LevelMap;
                    if (this._level == null) {
                        var1543 = null;
                    } else {
                        var1543 = this._level.map;
                    }
                    var cx23: Int;
                    cx23 = this.cx;
                    var cy26: Int;
                    cy26 = this.cy;
                    if (cx23 >= 0 && cx23 < var1543.wid && cy26 >= 0 && cy26 < var1543.hei) {
                        var wid35: Int;
                        wid35 = var1543.wid;
                        var1563 = var1543.collisions[cx23 + cy26 * var1543.wid] & 512 != 0;
                    } else {
                        var1563 = false;
                    }
                } else {
                    var1563 = true;
                }
            } else {
                var1563 = false;
            }
            var var1631: Bool;
            if (var1563) {
                var var1565: LevelMap;
                if (this._level == null) {
                    var1565 = null;
                } else {
                    var1565 = this._level.map;
                }
                var cx24: Int = this.cx;
                var cy27: Int = this.cy;
                var var1585: Bool;
                if (cx24 >= 0 && cx24 < var1565.wid && cy27 >= 0 && cy27 < var1565.hei) {
                    var wid36: Int;
                    wid36 = var1565.wid;
                    var1585 = var1565.collisions[cx24 + cy27 * var1565.wid] & 1 != 0;
                } else {
                    var1585 = true;
                }
                var var1607: Bool;
                if (var1585) {
                    var var1587: LevelMap;
                    if (this._level == null) {
                        var1587 = null;
                    } else {
                        var1587 = this._level.map;
                    }
                    var cx25: Int;
                    cx25 = this.cx;
                    var cy28: Int;
                    cy28 = this.cy;
                    if (cx25 >= 0 && cx25 < var1587.wid && cy28 >= 0 && cy28 < var1587.hei) {
                        var wid37: Int;
                        wid37 = var1587.wid;
                        var1607 = var1587.collisions[cx25 + cy28 * var1587.wid] & 64 != 0;
                    } else {
                        var1607 = false;
                    }
                } else {
                    var1607 = true;
                }
                if (!var1607) {
                    var var1609: LevelMap;
                    if (this._level == null) {
                        var1609 = null;
                    } else {
                        var1609 = this._level.map;
                    }
                    var cx26: Int;
                    cx26 = this.cx;
                    var cy29: Int;
                    cy29 = this.cy;
                    var var1614: Int;
                    var1614 = this.cy - 1;
                    var var47: Bool;
                    if (cx26 >= 0 && cx26 < var1609.wid && var1614 >= 0 && var1614 < var1609.hei) {
                        var wid38: Int;
                        wid38 = var1609.wid;
                        var47 = var1609.collisions[cx26 + var1614 * var1609.wid] & 512 != 0;
                    } else {
                        var47 = false;
                    }
                    var1631 = var47;
                } else {
                    var1631 = true;
                }
            } else {
                var1631 = false;
            }
            var var1657: Bool;
            if (var1631) {
                var var1635: LevelMap;
                if (this._level == null) {
                    var1635 = null;
                } else {
                    var1635 = this._level.map;
                }
                var cx27: Int = this.cx;
                var cy30: Int = this.cy;
                var var1640: Int = this.cy + 1;
                if (cx27 >= 0 && cx27 < var1635.wid && var1640 >= 0 && var1640 < var1635.hei) {
                    var wid39: Int;
                    wid39 = var1635.wid;
                    var1657 = var1635.collisions[cx27 + var1640 * var1635.wid] & 2 != 0;
                } else {
                    var1657 = false;
                }
            } else {
                var1657 = false;
            }
            var var1720: Bool;
            if (var1657) {
                if (this.collisionMode == CollisionMode.IgnoreOneWay) {
                    var var1661: LevelMap;
                    if (this._level == null) {
                        var1661 = null;
                    } else {
                        var1661 = this._level.map;
                    }
                    var cx28: Int;
                    cx28 = this.cx;
                    var cy31: Int;
                    cy31 = this.cy;
                    var var1666: Int;
                    var1666 = this.cy + 1;
                    var var48: Bool;
                    if (cx28 >= 0 && cx28 < var1661.wid && var1666 >= 0 && var1666 < var1661.hei) {
                        var wid40: Int;
                        wid40 = var1661.wid;
                        if (var1661.collisions[cx28 + var1666 * var1661.wid] & 8 != 0) {
                            var var1684: Int;
                            var1684 = var1666 + 1;
                            var var1701: Bool;
                            if (cx28 >= 0 && cx28 < var1661.wid && var1666 + 1 >= 0 && var1666 + 1 < var1661.hei) {
                                var wid41: Int;
                                wid41 = var1661.wid;
                                var1701 = var1661.collisions[cx28 + var1684 * var1661.wid] & 1 != 0;
                            } else {
                                var1701 = true;
                            }
                            if (var1701) {
                                if (cx28 >= 0 && cx28 < var1661.wid && var1666 - 1 >= 0 && var1666 - 1 < var1661.hei) {
                                    var wid42: Int;
                                    wid42 = var1661.wid;
                                    var48 = var1661.collisions[cx28 + (var1666 - 1) * var1661.wid] & 512 != 0;
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            var48 = false;
                        }
                    } else {
                        var48 = false;
                    }
                    var1720 = !var48;
                } else {
                    var1720 = true;
                }
            } else {
                var1720 = false;
            }
            var var1746: Bool;
            if (var1720) {
                var var1724: LevelMap;
                if (this._level == null) {
                    var1724 = null;
                } else {
                    var1724 = this._level.map;
                }
                var cx29: Int = this.cx;
                var cy32: Int = this.cy;
                if (cx29 >= 0 && cx29 < var1724.wid && cy32 >= 0 && cy32 < var1724.hei) {
                    var wid43: Int;
                    wid43 = var1724.wid;
                    var1746 = var1724.collisions[cx29 + cy32 * var1724.wid] & 512 == 0 || this.dy + this.bdy >= 0.0;
                } else {
                    var1746 = true;
                }
            } else {
                var1746 = false;
            }
            if (var1746 && (this.ignoreGround == null || this.cy >= this.ignoreGround.untilY)) {
                this.ignoreGround = null;
                this.yr = grYr1;
                this.onTouchGround();
                var45 = this.getCurFallHeight();
                this.onLand(var45);
                var cy33: Int = this.cy;
                var45 = this.cy;
                var yr4: Float = this.yr;
                var45 += this.yr;
                var45 *= 24.0;
                this.fallStartY = var45;
            }
            var45 = this.yr;
            if (var45 > 1.0) {
                if (this._level == null) {
                    var1808 = null;
                } else {
                    var1808 = this._level.map;
                }
                var1810 = this.cx;
                var1811 = this.cy;
                var1813 = this.cy + 1;
                var1830 = var1810 >= 0 && var1810 < var1808.wid && var1813 >= 0 && var1813 < var1808.hei && var1808.collisions[var1810 + var1813 * var1808.wid] & 512 != 0;
            } else {
                var1830 = false;
            }
            if (var1830) {
                if (this._level == null) {
                    var1832 = null;
                } else {
                    var1832 = this._level.map;
                }
                var1834 = this.cx;
                var1835 = this.cy;
                var var1837: Int = this.cy + 1;
                var45 = this.xr;
                var1840 = cast 0;
                grYr1 = var1832.getGroundYr(var1834, var1837, var45, var1840);
                var52 = this.yr;
                this.yr = Math.min(var52, 1.0 + grYr1);
            }
            while (true) {
                if (!(1.0 < this.yr)) {
                    break;
                }
                var1845 = this.cy;
                var1846 = this.cy + 1;
                this.cy = var1846;
                var yr5: Float = this.yr;
                this.yr -= 1.0;
            }
            while (true) {
                if (!(this.yr < 0.0)) {
                    break;
                }
                var1852 = this.cy;
                var1853 = this.cy - 1;
                this.cy = var1853;
                var yr6: Float = this.yr;
                this.yr += 1.0;
            }
            this.onStep();
        }
        var var1858: LevelMap;
        if (this._level == null) {
            var1858 = null;
        } else {
            var1858 = this._level.map;
        }
        grYr1 = var1858.getGroundYr(this.cx, this.cy, this.xr, this.yr);
        var var1935: Bool;
        if (this.collisionMode != CollisionMode.Normal && this.collisionMode != CollisionMode.IgnoreWalls && this.collisionMode != CollisionMode.All) {
            if (this.collisionMode == CollisionMode.IgnoreOneWay) {
                var var1874: LevelMap;
                if (this._level == null) {
                    var1874 = null;
                } else {
                    var1874 = this._level.map;
                }
                var cx31: Int;
                cx31 = this.cx;
                var var1879: Int;
                var1879 = this.cy + 1;
                var var1933: Bool;
                if (cx31 >= 0 && cx31 < var1874.wid && var1879 >= 0 && var1879 < var1874.hei) {
                    if (var1874.collisions[cx31 + var1879 * var1874.wid] & 8 != 0) {
                        if (cx31 < 0 || cx31 >= var1874.wid || var1879 + 1 < 0 || var1879 + 1 >= var1874.hei || var1874.collisions[cx31 + (var1879 + 1) * var1874.wid] & 1 != 0) {
                            var1933 = cx31 >= 0 && cx31 < var1874.wid && var1879 - 1 >= 0 && var1879 - 1 < var1874.hei && var1874.collisions[cx31 + (var1879 - 1) * var1874.wid] & 512 != 0;
                        } else {
                            var1933 = true;
                        }
                    } else {
                        var1933 = false;
                    }
                } else {
                    var1933 = false;
                }
                var1935 = !var1933;
            } else {
                var1935 = false;
            }
        } else {
            var1935 = true;
        }
        var var1962: Bool;
        if (var1935 && grYr1 < this.yr) {
            var var1940: LevelMap;
            if (this._level == null) {
                var1940 = null;
            } else {
                var1940 = this._level.map;
            }
            var cx32: Int = this.cx;
            var var1945: Int = this.cy + 1;
            var1962 = cx32 < 0 || cx32 >= var1940.wid || var1945 < 0 || var1945 >= var1940.hei || var1940.collisions[cx32 + var1945 * var1940.wid] & 1 != 0;
        } else {
            var1962 = false;
        }
        var var1986: Bool;
        if (var1962) {
            var var1964: LevelMap;
            if (this._level == null) {
                var1964 = null;
            } else {
                var1964 = this._level.map;
            }
            var cx33: Int = this.cx;
            var var1969: Int = this.cy + 1;
            var1986 = cx33 >= 0 && cx33 < var1964.wid && var1969 >= 0 && var1969 < var1964.hei && var1964.collisions[cx33 + var1969 * var1964.wid] & 2 != 0;
        } else {
            var1986 = false;
        }
        var var2009: Bool;
        if (var1986) {
            var var1988: LevelMap;
            if (this._level == null) {
                var1988 = null;
            } else {
                var1988 = this._level.map;
            }
            var cx34: Int = this.cx;
            var cy36: Int = this.cy;
            var2009 = !(cx34 < 0 || cx34 >= var1988.wid || cy36 < 0 || cy36 >= var1988.hei || var1988.collisions[cx34 + cy36 * var1988.wid] & 1 != 0);
        } else {
            var2009 = false;
        }
        var var2032: Bool;
        if (var2009) {
            var var2011: LevelMap;
            if (this._level == null) {
                var2011 = null;
            } else {
                var2011 = this._level.map;
            }
            var cx35: Int = this.cx;
            var cy37: Int = this.cy;
            var2032 = !(cx35 >= 0 && cx35 < var2011.wid && cy37 >= 0 && cy37 < var2011.hei && var2011.collisions[cx35 + cy37 * var2011.wid] & 512 != 0);
        } else {
            var2032 = false;
        }
        if (var2032 && (this.ignoreGround == null || this.cy >= this.ignoreGround.untilY)) {
            this.ignoreGround = null;
            this.yr = grYr1;
            this.onTouchGround();
            var curFallHeight: Float = this.getCurFallHeight();
            this.onLand(curFallHeight);
            this.fallStartY = (this.cy + this.yr) * 24.0;
        }
        var dy2: Float = this.dy;
        var var2047: Float;
        if (this.hasGravity) {
            var2047 = this.gravityFrict;
        } else {
            if (this.collisionMode == CollisionMode.Ladder) {
                var2047 = 0.5;
            } else {
                var2047 = this.frict;
            }
        }
        var var2050: Float = dy2 * var2047;
        this.dy = var2050;
        if ((var2050 < 0.0 ? -var2050 : var2050) <= 0.01) {
            this.dy = 0.0;
        }
        var var2056: Float = this.bdy * 0.94;
        this.bdy = var2056;
        if ((var2056 < 0.0 ? -var2056 : var2056) <= 0.01) {
            this.bdy = 0.0;
        }
    }

    public function fixedUpdate(): Void {
        var var4: LevelMap;
        var var108: LevelMap;
        var cx3: Int;
        var var5: Int;
        var var7: Bool;
        var yr2: Float;
        var var9: LevelMap;
        var groundYr: Float;
        var var19: Bool;
        var var132: LevelMap;
        var var134: Int;
        var var135: Int;
        var var157: LevelMap;
        var rId: Int;
        var var167: LevelMap;
        var var179: Int;
        var var186: LevelMap;
        var var193: LevelMap;
        var affInfA: Int;
        var cd6: tool.Cooldown;
        var cd3: tool.Cooldown;
        var var18: Float;
        var var221: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists2: Bool;
        var var35: Bool;
        var var225: Float;
        var var227: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get3: Dynamic;
        var var231: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var245: pr.Level;
        var fx2: Fx;
        var affects3: Array<Dynamic>;
        var var249: Array<Dynamic>;
        var length2: Int;
        var dps1: Float;
        var tick: Null<Float>;
        var cd7: tool.Cooldown;
        var affInfUniqId2: Int;
        var var259: Int;
        var cd4: tool.Cooldown;
        var var260: Float;
        var fastCheck5: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists3: Bool;
        var var42: Bool;
        var var263: Float;
        var var265: Float;
        var fastCheck6: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get4: Dynamic;
        var var268: tool.Cooldown.CdInst;
        var cdList4: Array<tool.Cooldown.CdInst>;
        var cdInst2: tool.Cooldown.CdInst;
        var fastCheck7: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var286: Dynamic;
        var var47: DamageType;
        var atk: tool.atk.AttackData;
        var affects4: Array<Dynamic>;
        var cd8: tool.Cooldown;
        var affInfUniqId3: Int;
        var var300: Int;
        var cd9: tool.Cooldown;
        var var303: Float;
        var fastCheck8: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists4: Bool;
        var var306: Bool;
        var var309: Float;
        var var311: Float;
        var fastCheck9: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get5: Dynamic;
        var var314: tool.Cooldown.CdInst;
        var cdList5: Array<tool.Cooldown.CdInst>;
        var cdInst3: tool.Cooldown.CdInst;
        var fastCheck10: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var333: Dynamic;
        var var334: DamageType;
        var is2: Bool;
        var is3: Bool;
        var cd10: tool.Cooldown;
        var cd11: tool.Cooldown;
        var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var get6: Dynamic;
        var var57: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var props2: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsCoolDown: Float;
        var baseFps2: Float;
        var var357: Float;
        var fastCheck11: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists5: Bool;
        var var361: Bool;
        var var364: Float;
        var var366: Float;
        var fastCheck12: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get7: Dynamic;
        var var370: tool.Cooldown.CdInst;
        var cdList6: Array<tool.Cooldown.CdInst>;
        var cdInst4: tool.Cooldown.CdInst;
        var fastCheck13: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var dataAffix2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var get8: Dynamic;
        var var391: { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; };
        var props3: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; };
        var propsPower: Dynamic;
        var survivalTier2: Int;
        var var396: Int;
        var tacticTier2: Int;
        var scaleHeroValueToTier2: Float;
        var cd12: tool.Cooldown;
        var affInfUniqId4: Int;
        var var411: Int;
        var cd13: tool.Cooldown;
        var var414: Float;
        var fastCheck14: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists6: Bool;
        var var417: Bool;
        var var420: Float;
        var var422: Float;
        var fastCheck15: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get9: Dynamic;
        var var425: tool.Cooldown.CdInst;
        var cdList7: Array<tool.Cooldown.CdInst>;
        var cdInst5: tool.Cooldown.CdInst;
        var fastCheck16: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var440: Bool;
        var var447: Dynamic;
        var var448: DamageType;
        var cd14: tool.Cooldown;
        var cd15: tool.Cooldown;
        var var452: Float;
        var fastCheck17: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists7: Bool;
        var var456: Bool;
        var var459: Float;
        var var461: Float;
        var fastCheck18: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get10: Dynamic;
        var var465: tool.Cooldown.CdInst;
        var cdList8: Array<tool.Cooldown.CdInst>;
        var cdInst6: tool.Cooldown.CdInst;
        var fastCheck19: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var481: pr.Level;
        var range: Float;
        var targets: Int;
        var maxTargets: Int;
        var canSuperConduct: Bool;
        var cd16: tool.Cooldown;
        var affInfUniqId: Int;
        var var487: Int;
        var cd17: tool.Cooldown;
        var var490: Float;
        var fastCheck20: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists8: Bool;
        var var60: Bool;
        var var494: Float;
        var var496: Float;
        var fastCheck21: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get11: Dynamic;
        var var499: tool.Cooldown.CdInst;
        var cdList9: Array<tool.Cooldown.CdInst>;
        var cdInst7: tool.Cooldown.CdInst;
        var fastCheck22: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var517: pr.Level;
        var game2: pr.Game;
        var hero2: en.Hero;
        var hasItem2: Bool;
        var cd18: tool.Cooldown;
        var cd5: tool.Cooldown;
        var var538: Float;
        var var540: Float;
        var fastCheck23: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get12: Dynamic;
        var var544: tool.Cooldown.CdInst;
        var cdList10: Array<tool.Cooldown.CdInst>;
        var cdInst8: tool.Cooldown.CdInst;
        var fastCheck24: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var560: Int;
        var var64: tool.Team;
        var members2: Array<Entity>;
        var e: Entity;
        var newRange: Float;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var get13: Dynamic;
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var infProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var infProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var576: Float;
        var var577: Float;
        var cx4: Int;
        var cx2: Float;
        var xr2: Float;
        var var579: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var583: Float;
        var cy3: Int;
        var cy4: Float;
        var yr4: Float;
        var var587: Float;
        var hei2: Float;
        var var589: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var593: Float;
        var eHei: Float;
        var var595: Float;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var get14: Dynamic;
        var infProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var dmgMult: Null<Float>;
        var eCd: tool.Cooldown;
        var eCd2: tool.Cooldown;
        var var71: Float;
        var fastCheck25: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get15: Dynamic;
        var var619: tool.Cooldown.CdInst;
        var cdList3: Array<tool.Cooldown.CdInst>;
        var cdInst9: tool.Cooldown.CdInst;
        var fastCheck26: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var635: Float;
        var var642: Dynamic;
        var var643: DamageType;
        var cy5: Int;
        var cy6: Float;
        var yr5: Float;
        var var651: Float;
        var hei3: Float;
        var var655: Float;
        var eCy3: Int;
        var eCy4: Float;
        var eYr2: Float;
        var var661: Float;
        var eHei2: Float;
        var var665: Float;
        var var666: Float;
        var midY: Float;
        var cx5: Int;
        var cx6: Float;
        var xr3: Float;
        var var673: Float;
        var eCx3: Int;
        var eCx4: Float;
        var eXr2: Float;
        var midX: Float;
        var var682: pr.Level;
        var fx3: Fx;
        var cx7: Int;
        var cx8: Float;
        var xr4: Float;
        var var687: Float;
        var cy7: Int;
        var cy8: Float;
        var yr3: Float;
        var var692: Float;
        var hei4: Float;
        var var696: Float;
        var random2: Float;
        var var702: pr.Level;
        var fx4: Fx;
        var eCx5: Int;
        var eCx6: Float;
        var eXr3: Float;
        var var707: Float;
        var eCy5: Int;
        var eCy6: Float;
        var eYr3: Float;
        var var715: Float;
        var eHei3: Float;
        var cd19: tool.Cooldown;
        var cd20: tool.Cooldown;
        var var729: Float;
        var fastCheck27: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists9: Bool;
        var var733: Bool;
        var var736: Float;
        var var738: Float;
        var fastCheck28: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get16: Dynamic;
        var var742: tool.Cooldown.CdInst;
        var cdList11: Array<tool.Cooldown.CdInst>;
        var cdInst10: tool.Cooldown.CdInst;
        var fastCheck29: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var758: pr.Level;
        var cd21: tool.Cooldown;
        var affInfUniqId5: Int;
        var var765: Int;
        var cd22: tool.Cooldown;
        var var768: Float;
        var fastCheck30: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists10: Bool;
        var var771: Bool;
        var var774: Float;
        var var776: Float;
        var fastCheck31: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get17: Dynamic;
        var var779: tool.Cooldown.CdInst;
        var cdList12: Array<tool.Cooldown.CdInst>;
        var cdInst11: tool.Cooldown.CdInst;
        var fastCheck32: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var794: Dynamic;
        var var795: DamageType;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var get18: Dynamic;
        var infProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var affects5: Array<Dynamic>;
        var cd23: tool.Cooldown;
        var affInfUniqId6: Int;
        var var815: Int;
        var cd24: tool.Cooldown;
        var fastCheck33: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists11: Bool;
        var var820: Bool;
        var var823: Float;
        var var825: Float;
        var fastCheck34: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get19: Dynamic;
        var var828: tool.Cooldown.CdInst;
        var cdList13: Array<tool.Cooldown.CdInst>;
        var cdInst12: tool.Cooldown.CdInst;
        var fastCheck35: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var843: Bool;
        var var845: Dynamic;
        var var846: DamageType;
        var cd25: tool.Cooldown;
        var affInfUniqId7: Int;
        var var852: Int;
        var cd26: tool.Cooldown;
        var var855: Float;
        var fastCheck36: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists12: Bool;
        var var858: Bool;
        var var861: Float;
        var var863: Float;
        var fastCheck37: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get20: Dynamic;
        var var866: tool.Cooldown.CdInst;
        var cdList14: Array<tool.Cooldown.CdInst>;
        var cdInst13: tool.Cooldown.CdInst;
        var fastCheck38: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var885: Dynamic;
        var var886: DamageType;
        var var899: Bool;
        var var904: Float;
        var get21: tool.Cooldown.CdInst;
        var cdInst14: tool.Cooldown.CdInst;
        var var920: Bool;
        var var83: tool.LevelAreaAffect;
        var var949: Bool;
        var var956: Bool;
        var var961: Float;
        var get22: tool.Cooldown.CdInst;
        var cdInst15: tool.Cooldown.CdInst;
        var var976: Bool;
        var frostCount: Int;
        var var1027: Float;
        var var1038: Float;
        var dps: Int;
        var var1044: tool.Cooldown;
        var var1047: Float;
        var var1051: Bool;
        var var1056: Float;
        var var1060: tool.Cooldown.CdInst;
        var var1070: tool.Cooldown.CdInst;
        var var1092: Bool;
        var var1097: Float;
        var get23: tool.Cooldown.CdInst;
        var cdInst16: tool.Cooldown.CdInst;
        var var1112: Bool;
        var var1118: LevelMap;
        var var1121: LevelMap;
        var var1125: Int;
        var yr6: Float;
        var var1145: LevelMap;
        var var1179: Bool;
        var var1159: LevelMap;
        var var1161: Int;
        var var1162: Int;
        var var1181: LevelMap;
        var var1200: Bool;
        var var1202: LevelMap;
        var var90: Bool;
        var var91: SpotFlags;
        var var1216: Int;
        var var1221: Bool;
        var cdInst17: tool.Cooldown.CdInst;
        var var1263: Bool;
        var var1268: Float;
        var get25: tool.Cooldown.CdInst;
        var cdInst18: tool.Cooldown.CdInst;
        var var1283: Bool;
        var var1319: LevelMap;
        var var1329: Bool;
        var var1332: SpotFlags;
        var var1336: Int;
        var var1342: LevelMap;
        var var1368: LevelMap;
        var var1377: Int;
        var var97: Bool;
        var var1382: SpotFlags;
        var var1386: Int;
        var cd32: tool.Cooldown;
        var var1400: Float;
        var get26: tool.Cooldown.CdInst;
        var cdInst19: tool.Cooldown.CdInst;
        var cd33: tool.Cooldown;
        var var1429: Float;
        var get27: tool.Cooldown.CdInst;
        var cdInst20: tool.Cooldown.CdInst;
        var cd34: tool.Cooldown;
        var cd35: tool.Cooldown;
        var var1515: Bool;
        var parent3: Entity;
        var var1553: Bool;
        var parent4: Entity;
        var var1556: Float;
        var var1558: Float;
        var var1568: Float;
        var var1583: Float;
        var cd36: tool.Cooldown;
        var var1613: Float;
        var var101: Bool;
        var var1621: Float;
        var get30: tool.Cooldown.CdInst;
        var cdInst21: tool.Cooldown.CdInst;
        var var1641: Bool;
        var parent5: Entity;
        var parent2: Entity;
        var cd37: tool.Cooldown;
        var var1695: Float;
        var var1699: Bool;
        var var1704: Float;
        var get31: tool.Cooldown.CdInst;
        var cdInst22: tool.Cooldown.CdInst;
        var var1724: Bool;
        var var1749: LevelMap;
        this.updateLastSprPos();
        this.oldLife = this.life;
        if (this._level != null) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            if (var4 != null) {
                if (this._level == null) {
                    var108 = null;
                } else {
                    var108 = this._level.map;
                }
                cx3 = this.cx;
                var5 = this.cy + 1;
                if (cx3 >= 0 && cx3 < var108.wid && var5 >= 0 && var5 < var108.hei) {
                    var7 = var108.collisions[cx3 + var5 * var108.wid] & 1 != 0;
                } else {
                    var7 = true;
                }
                if (var7) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var9 = null;
                    } else {
                        var9 = this._level.map;
                    }
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var132 = null;
                            } else {
                                var132 = this._level.map;
                            }
                            var134 = this.cx;
                            var135 = this.cy;
                            if (var134 >= 0 && var134 < var132.wid && var135 >= 0 && var135 < var132.hei) {
                                var19 = var132.collisions[var134 + var135 * var132.wid] & 512 != 0;
                            } else {
                                var19 = false;
                            }
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var132 = null;
                        } else {
                            var132 = this._level.map;
                        }
                        var134 = this.cx;
                        var135 = this.cy;
                        if (var134 >= 0 && var134 < var132.wid && var135 >= 0 && var135 < var132.hei) {
                            var19 = var132.collisions[var134 + var135 * var132.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (var19) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(37748736);
            if (this._level == null) {
                var157 = null;
            } else {
                var157 = this._level.map;
            }
            this.lastPf = var157.platformGrid[this.cx + (this.cy + 1) * var157.wid];
        }
        if (this._level == null) {
            rId = -1;
        } else {
            if (this._level == null) {
                var167 = null;
            } else {
                var167 = this._level.map;
            }
            var5 = this.cx;
            var cy2: Int = this.cy;
            if (var5 >= 0 && var5 < var167.wid && cy2 >= 0 && cy2 < var167.hei) {
                var179 = var167.cellToRoom[var5 + cy2 * var167.wid];
            } else {
                var179 = -1;
            }
            rId = var179;
        }
        if (rId > -1 && this.lastRoomId != rId) {
            if (this.lastRoomId != -1) {
                if (this._level == null) {
                    var186 = null;
                } else {
                    var186 = this._level.map;
                }
                this.onLeaveRoom(var186.rooms[this.lastRoomId]);
            }
            if (this._level == null) {
                var193 = null;
            } else {
                var193 = this._level.map;
            }
            this.onEnterRoom(var193.rooms[rId]);
            this.lastRoomId = rId;
        }
        this.updatePositionXY();
        if (this.textIdx > 0 && !this.cd.fastCheck.exists(8388608)) {
            this.textIdx = 0;
        }
        if (this.dmgIdx > 0 && !this.cd.fastCheck.exists(272629760)) {
            this.dmgIdx = 0;
        }
        var5 = 0;
        while (var5 < Entity.maxAffects) {
            var i: Int = var5;
            var5++;
            var affects2: Array<Array<Affect>> = this.affects;
            var aff: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }> = cast this.affects[i];
            for (affInf in aff) {
                affInfA = affInf.a;
                switch (affInfA) {
                    case 88:
                        cd6 = this.cd;
                        cd3 = this.cd;
                        var18 = this.cd.baseFps;
                        var221 = 0.06 * var18;
                        fastCheck2 = cd6.fastCheck;
                        exists2 = cd6.fastCheck.exists(283115520);
                        if (exists2) {
                            var35 = true;
                        } else {
                            var225 = Math.ffloor(var221 * 1000.0);
                            var227 = var225 / 1000.0;
                            fastCheck3 = cd6.fastCheck;
                            get3 = cd6.fastCheck.get(283115520);
                            var231 = get3;
                            if (var231 != null && var227 < var231.frames && false) {
                            } else {
                                if (var227 <= 0.0 && var231 != null) {
                                    if (var231 != null) {
                                        cdList2 = cast cd6.cdList;
                                        cd6.cdList.remove(var231);
                                        var231.frames = 0.0;
                                        cd6.fastCheck.remove(var231.k);
                                    }
                                } else {
                                    if (var231 != null) {
                                        var231.frames = var227;
                                    } else {
                                        cdInst = new tool.Cooldown.CdInst(283115520, var227);
                                        fastCheck4 = cd6.fastCheck;
                                        cd6.fastCheck.set(283115520, cdInst);
                                        cd6.cdList.push(cdInst);
                                    }
                                }
                            }
                            var35 = false;
                        }
                        if (!var35) {
                            var245 = this._level;
                            fx2 = this._level.fx;
                            affects3 = this.affects;
                            var249 = this.affects[94];
                            length2 = var249.length;
                            fx2.fireAffect(this, var249.length > 0);
                        }
                        dps1 = affInf.val;
                        tick = 0.4;
                        cd7 = this.cd;
                        affInfUniqId2 = affInf.uniqId;
                        var259 = 285212672 | (affInf.uniqId & 2097151);
                        cd4 = this.cd;
                        var260 = tick * this.cd.baseFps;
                        fastCheck5 = cd7.fastCheck;
                        exists3 = cd7.fastCheck.exists(var259);
                        if (exists3) {
                            var42 = true;
                        } else {
                            var263 = Math.ffloor(var260 * 1000.0);
                            var265 = var263 / 1000.0;
                            fastCheck6 = cd7.fastCheck;
                            get4 = cd7.fastCheck.get(var259);
                            var268 = get4;
                            if (var268 != null && var265 < var268.frames && false) {
                            } else {
                                if (var265 <= 0.0 && var268 != null) {
                                    if (var268 != null) {
                                        cdList4 = cast cd7.cdList;
                                        cd7.cdList.remove(var268);
                                        var268.frames = 0.0;
                                        cd7.fastCheck.remove(var268.k);
                                    }
                                } else {
                                    if (var268 != null) {
                                        var268.frames = var265;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(var259, var265);
                                        fastCheck7 = cd7.fastCheck;
                                        cd7.fastCheck.set(var259, cdInst2);
                                        cd7.cdList.push(cdInst2);
                                    }
                                }
                            }
                            var42 = false;
                        }
                        if (var42 || !(this.getAffectResist(88) < 1.0)) {
                            continue;
                        }
                        var286 = tick * dps1;
                        var47 = DamageType.Fire;
                        atk = tool.atk.AttackUtils.createFromDot(this, var286, var47);
                        tool.atk.AttackUtils.hit(atk, this);
                        affects4 = this.affects;
                        if (this.affects[94].length > 0) {
                            this.oilExplosion();
                        } else {
                            continue;
                        }
                    case 89:
                        dps1 = affInf.val;
                        tick = 0.2;
                        cd8 = this.cd;
                        affInfUniqId3 = affInf.uniqId;
                        var300 = 278921216 | (affInf.uniqId & 2097151);
                        cd9 = this.cd;
                        var303 = tick * this.cd.baseFps;
                        fastCheck8 = cd8.fastCheck;
                        exists4 = cd8.fastCheck.exists(var300);
                        if (exists4) {
                            var306 = true;
                        } else {
                            var309 = Math.ffloor(var303 * 1000.0);
                            var311 = var309 / 1000.0;
                            fastCheck9 = cd8.fastCheck;
                            get5 = cd8.fastCheck.get(var300);
                            var314 = get5;
                            if (var314 != null && var311 < var314.frames && false) {
                            } else {
                                if (var311 <= 0.0 && var314 != null) {
                                    if (var314 != null) {
                                        cdList5 = cast cd8.cdList;
                                        cd8.cdList.remove(var314);
                                        var314.frames = 0.0;
                                        cd8.fastCheck.remove(var314.k);
                                    }
                                } else {
                                    if (var314 != null) {
                                        var314.frames = var311;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(var300, var311);
                                        fastCheck10 = cd8.fastCheck;
                                        cd8.fastCheck.set(var300, cdInst3);
                                        cd8.cdList.push(cdInst3);
                                    }
                                }
                            }
                            var306 = false;
                        }
                        if (var306 || !(this.getAffectResist(89) < 1.0)) {
                            continue;
                        }
                        var333 = tick * dps1;
                        var334 = DamageType.Bleed;
                        atk = tool.atk.AttackUtils.createFromDot(this, var333, var334);
                        tool.atk.AttackUtils.hit(atk, this);
                    case 90:
                        dps1 = affInf.val;
                        tick = 0.2;
                        is2 = Std.is(this, en.Hero);
                        if (is2 && ((cast this : en.Hero).inventory.hasEquipedAffix("PoisonImmunity") || (cast this : en.Hero).inventory.hasEquipedAffix("PoisonHeal") || this.life == 1)) {
                            dps1 = 0.0;
                        }
                        is3 = Std.is(this, en.Hero);
                        if (is3 && (cast this : en.Hero).inventory.hasEquipedAffix("PoisonHeal")) {
                            dps1 = 0.0;
                            cd10 = this.cd;
                            cd11 = this.cd;
                            dataAffix = Data.affix;
                            byId2 = dataAffix.byId;
                            get6 = dataAffix.byId.get("PoisonHeal");
                            var57 = get6;
                            props2 = var57.props;
                            propsCoolDown = cast(var57.props.coolDown, Float);
                            baseFps2 = cd11.baseFps;
                            var357 = propsCoolDown * cd11.baseFps;
                            fastCheck11 = cd10.fastCheck;
                            exists5 = cd10.fastCheck.exists(274726912);
                            if (exists5) {
                                var361 = true;
                            } else {
                                var364 = Math.ffloor(var357 * 1000.0);
                                var366 = var364 / 1000.0;
                                fastCheck12 = cd10.fastCheck;
                                get7 = cd10.fastCheck.get(274726912);
                                var370 = get7;
                                if (var370 != null && var366 < var370.frames && false) {
                                } else {
                                    if (var366 <= 0.0 && var370 != null) {
                                        if (var370 != null) {
                                            cdList6 = cast cd10.cdList;
                                            cd10.cdList.remove(var370);
                                            var370.frames = 0.0;
                                            cd10.fastCheck.remove(var370.k);
                                        }
                                    } else {
                                        if (var370 != null) {
                                            var370.frames = var366;
                                        } else {
                                            cdInst4 = new tool.Cooldown.CdInst(274726912, var366);
                                            fastCheck13 = cd10.fastCheck;
                                            cd10.fastCheck.set(274726912, cdInst4);
                                            cd10.cdList.push(cdInst4);
                                        }
                                    }
                                }
                                var361 = false;
                            }
                            if (!var361) {
                                dataAffix2 = Data.affix;
                                byId3 = dataAffix2.byId;
                                get8 = dataAffix2.byId.get("PoisonHeal");
                                var391 = get8;
                                props3 = var391.props;
                                propsPower = var391.props.power;
                                survivalTier2 = this.survivalTier;
                                var396 = this.brutalityTier + this.survivalTier;
                                tacticTier2 = this.tacticTier;
                                scaleHeroValueToTier2 = Const.scaleHeroValueToTier(propsPower, Std.int((var396 + this.tacticTier) / 3.0));
                                this.heal(Std.int(scaleHeroValueToTier2));
                            }
                        }
                        if (dps1 > 0.0) {
                            cd12 = this.cd;
                            affInfUniqId4 = affInf.uniqId;
                            var411 = 276824064 | (affInf.uniqId & 2097151);
                            cd13 = this.cd;
                            var414 = tick * this.cd.baseFps;
                            fastCheck14 = cd12.fastCheck;
                            exists6 = cd12.fastCheck.exists(var411);
                            if (exists6) {
                                var417 = true;
                            } else {
                                var420 = Math.ffloor(var414 * 1000.0);
                                var422 = var420 / 1000.0;
                                fastCheck15 = cd12.fastCheck;
                                get9 = cd12.fastCheck.get(var411);
                                var425 = get9;
                                if (var425 != null && var422 < var425.frames && false) {
                                } else {
                                    if (var422 <= 0.0 && var425 != null) {
                                        if (var425 != null) {
                                            cdList7 = cast cd12.cdList;
                                            cd12.cdList.remove(var425);
                                            var425.frames = 0.0;
                                            cd12.fastCheck.remove(var425.k);
                                        }
                                    } else {
                                        if (var425 != null) {
                                            var425.frames = var422;
                                        } else {
                                            cdInst5 = new tool.Cooldown.CdInst(var411, var422);
                                            fastCheck16 = cd12.fastCheck;
                                            cd12.fastCheck.set(var411, cdInst5);
                                            cd12.cdList.push(cdInst5);
                                        }
                                    }
                                }
                                var417 = false;
                            }
                            var440 = !var417;
                        } else {
                            var440 = false;
                        }
                        if (!var440 || !(this.getAffectResist(90) < 1.0)) {
                            continue;
                        }
                        var447 = tick * dps1;
                        var448 = DamageType.Poison;
                        atk = tool.atk.AttackUtils.createFromDot(this, var447, var448);
                        tool.atk.AttackUtils.hit(atk, this);
                    case 91:
                        cd14 = this.cd;
                        cd15 = this.cd;
                        var18 = this.cd.baseFps;
                        var452 = 0.06 * var18;
                        fastCheck17 = cd14.fastCheck;
                        exists7 = cd14.fastCheck.exists(287309824);
                        if (exists7) {
                            var456 = true;
                        } else {
                            var459 = Math.ffloor(var452 * 1000.0);
                            var461 = var459 / 1000.0;
                            fastCheck18 = cd14.fastCheck;
                            get10 = cd14.fastCheck.get(287309824);
                            var465 = get10;
                            if (var465 != null && var461 < var465.frames && false) {
                            } else {
                                if (var461 <= 0.0 && var465 != null) {
                                    if (var465 != null) {
                                        cdList8 = cast cd14.cdList;
                                        cd14.cdList.remove(var465);
                                        var465.frames = 0.0;
                                        cd14.fastCheck.remove(var465.k);
                                    }
                                } else {
                                    if (var465 != null) {
                                        var465.frames = var461;
                                    } else {
                                        cdInst6 = new tool.Cooldown.CdInst(287309824, var461);
                                        fastCheck19 = cd14.fastCheck;
                                        cd14.fastCheck.set(287309824, cdInst6);
                                        cd14.cdList.push(cdInst6);
                                    }
                                }
                            }
                            var456 = false;
                        }
                        if (!var456) {
                            var481 = this._level;
                            this._level.fx.shockAffect(this);
                        }
                        dps1 = affInf.val;
                        tick = 0.3;
                        range = cast 5;
                        targets = 0;
                        maxTargets = 99999;
                        canSuperConduct = false;
                        cd16 = this.cd;
                        affInfUniqId = affInf.uniqId;
                        var487 = 289406976 | (affInf.uniqId & 2097151);
                        cd17 = this.cd;
                        var490 = tick * this.cd.baseFps;
                        fastCheck20 = cd16.fastCheck;
                        exists8 = cd16.fastCheck.exists(var487);
                        if (exists8) {
                            var60 = true;
                        } else {
                            var494 = Math.ffloor(var490 * 1000.0);
                            var496 = var494 / 1000.0;
                            fastCheck21 = cd16.fastCheck;
                            get11 = cd16.fastCheck.get(var487);
                            var499 = get11;
                            if (var499 != null && var496 < var499.frames && false) {
                            } else {
                                if (var496 <= 0.0 && var499 != null) {
                                    if (var499 != null) {
                                        cdList9 = cast cd16.cdList;
                                        cd16.cdList.remove(var499);
                                        var499.frames = 0.0;
                                        cd16.fastCheck.remove(var499.k);
                                    }
                                } else {
                                    if (var499 != null) {
                                        var499.frames = var496;
                                    } else {
                                        cdInst7 = new tool.Cooldown.CdInst(var487, var496);
                                        fastCheck22 = cd16.fastCheck;
                                        cd16.fastCheck.set(var487, cdInst7);
                                        cd16.cdList.push(cdInst7);
                                    }
                                }
                            }
                            var60 = false;
                        }
                        if (var60 || !(this.getAffectResist(91) < 1.0)) {
                            continue;
                        }
                        var517 = this._level;
                        game2 = this._level.game;
                        hero2 = game2.hero;
                        hasItem2 = game2.hero.inventory.hasItem("ASP_Superconductor");
                        if (hasItem2 && !this.cd.fastCheck.exists(291504128) && !this.cd.fastCheck.exists(293601280)) {
                            canSuperConduct = true;
                            cd18 = this.cd;
                            cd5 = this.cd;
                            var538 = Math.ffloor((cast 3) * this.cd.baseFps * 1000.0);
                            var540 = var538 / 1000.0;
                            fastCheck23 = cd18.fastCheck;
                            get12 = cd18.fastCheck.get(291504128);
                            var544 = get12;
                            if (var544 != null && var540 < var544.frames && false) {
                            } else {
                                if (var540 <= 0.0 && var544 != null) {
                                    if (var544 != null) {
                                        cdList10 = cast cd18.cdList;
                                        cd18.cdList.remove(var544);
                                        var544.frames = 0.0;
                                        cd18.fastCheck.remove(var544.k);
                                    }
                                } else {
                                    if (var544 != null) {
                                        var544.frames = var540;
                                    } else {
                                        cdInst8 = new tool.Cooldown.CdInst(291504128, var540);
                                        fastCheck24 = cd18.fastCheck;
                                        cd18.fastCheck.set(291504128, cdInst8);
                                        cd18.cdList.push(cdInst8);
                                    }
                                }
                            }
                        }
                        var560 = 0;
                        var64 = this._team;
                        members2 = cast this._team.members;
                        while (true) {
                            if (var560 >= members2.length) {
                                break;
                            }
                            e = members2[var560];
                            var560++;
                            newRange = range;
                            if (canSuperConduct) {
                                dataItem = Data.item;
                                byId4 = dataItem.byId;
                                get13 = dataItem.byId.get("ASP_Superconductor");
                                inf = get13;
                                infProps = inf.props;
                                newRange = cast(inf.props.range, Float);
                                infProps2 = inf.props;
                                maxTargets = cast(inf.props.power, Int);
                            }
                            if (e == null) {
                                var576 = 99999.0;
                            } else {
                                if (e == null) {
                                    var577 = 99999.0;
                                } else {
                                    cx4 = this.cx;
                                    cx2 = this.cx;
                                    xr2 = this.xr;
                                    var579 = cx2 + this.xr;
                                    eCx = e.cx;
                                    eCx2 = e.cx;
                                    eXr = e.xr;
                                    var583 = var579 - (eCx2 + e.xr);
                                    cy3 = this.cy;
                                    cy4 = this.cy;
                                    yr4 = this.yr;
                                    var587 = cy4 + this.yr;
                                    hei2 = this.hei;
                                    var589 = var587 - 0.020833333333333332 * this.hei;
                                    eCy = e.cy;
                                    eCy2 = e.cy;
                                    eYr = e.yr;
                                    var593 = eCy2 + e.yr;
                                    eHei = e.hei;
                                    var595 = var593 - 0.020833333333333332 * e.hei;
                                    var577 = var583 * var583 + (var589 - var595) * (var589 - var595);
                                }
                                var576 = Math.sqrt(var577);
                            }
                            if (!(newRange < var576) && Std.is(e, en.Mob)) {
                                if (canSuperConduct && e != this && !e.cd.fastCheck.exists(291504128)) {
                                    dataItem2 = Data.item;
                                    byId5 = dataItem2.byId;
                                    get14 = dataItem2.byId.get("ASP_Superconductor");
                                    inf = get14;
                                    infProps3 = inf.props;
                                    dmgMult = inf.props.prct;
                                    eCd = e.cd;
                                    eCd2 = e.cd;
                                    var71 = e.cd.baseFps;
                                    var71 = Math.ffloor(tick * e.cd.baseFps * 1000.0);
                                    var71 /= 1000.0;
                                    fastCheck25 = eCd.fastCheck;
                                    get15 = eCd.fastCheck.get(293601280);
                                    var619 = get15;
                                    if (var619 != null && var71 < var619.frames && false) {
                                    } else {
                                        if (var71 <= 0.0 && var619 != null) {
                                            if (var619 != null) {
                                                cdList3 = cast eCd.cdList;
                                                eCd.cdList.remove(var619);
                                                var619.frames = 0.0;
                                                eCd.fastCheck.remove(var619.k);
                                            }
                                        } else {
                                            if (var619 != null) {
                                                var619.frames = var71;
                                            } else {
                                                cdInst9 = new tool.Cooldown.CdInst(293601280, var71);
                                                fastCheck26 = eCd.fastCheck;
                                                eCd.fastCheck.set(293601280, cdInst9);
                                                eCd.cdList.push(cdInst9);
                                            }
                                        }
                                    }
                                    var635 = cast 3;
                                    e.setAffectS(91, var635, dps1 * (1.0 + cast(dmgMult, Float)), null);
                                    targets++;
                                    if (targets >= maxTargets) {
                                        canSuperConduct = false;
                                    }
                                }
                                var642 = tick * dps1;
                                var643 = DamageType.Electricity;
                                atk = tool.atk.AttackUtils.createFromDot(this, var642, var643);
                                atk.setTag(8, e == this);
                                tool.atk.AttackUtils.hit(atk, e);
                                cy5 = this.cy;
                                cy6 = this.cy;
                                yr5 = this.yr;
                                var651 = (cy6 + this.yr) * 24.0;
                                hei3 = this.hei;
                                var655 = var651 - this.hei * 0.5;
                                eCy3 = e.cy;
                                eCy4 = e.cy;
                                eYr2 = e.yr;
                                var661 = (eCy4 + e.yr) * 24.0;
                                eHei2 = e.hei;
                                var665 = var661 - e.hei * 0.5;
                                if (var655 < var665) {
                                    var666 = var655;
                                } else {
                                    var666 = var665;
                                }
                                midY = var666 - 24.0;
                                cx5 = this.cx;
                                cx6 = this.cx;
                                xr3 = this.xr;
                                var673 = (cx6 + this.xr) * 24.0;
                                eCx3 = e.cx;
                                eCx4 = e.cx;
                                eXr2 = e.xr;
                                midX = (var673 + (eCx4 + e.xr) * 24.0) / 2.0;
                                var682 = this._level;
                                fx3 = this._level.fx;
                                cx7 = this.cx;
                                cx8 = this.cx;
                                xr4 = this.xr;
                                var687 = cx8 + this.xr;
                                cy7 = this.cy;
                                cy8 = this.cy;
                                yr3 = this.yr;
                                var692 = cy8 + this.yr;
                                hei4 = this.hei;
                                var696 = this.hei * 0.5;
                                random2 = Math.random();
                                fx3.lightningBoltWhip(var687 * 24.0, var692 * 24.0 - var696, midX, midY, random2 * 2.5, 8158428, 16770905, true);
                                var702 = this._level;
                                fx4 = this._level.fx;
                                eCx5 = e.cx;
                                eCx6 = e.cx;
                                eXr3 = e.xr;
                                var707 = eCx6 + e.xr;
                                eCy5 = e.cy;
                                eCy6 = e.cy;
                                eYr3 = e.yr;
                                var715 = (eCy6 + e.yr) * 24.0;
                                eHei3 = e.hei;
                                fx4.lightningBoltWhip(midX, midY, var707 * 24.0, var715 - e.hei * 0.5, Math.random() * 2.5, 8158428, 16770905, true);
                            }
                        }
                    case 93:
                        cd19 = this.cd;
                        cd20 = this.cd;
                        var18 = this.cd.baseFps;
                        var729 = 0.06 * var18;
                        fastCheck27 = cd19.fastCheck;
                        exists9 = cd19.fastCheck.exists(295698432);
                        if (exists9) {
                            var733 = true;
                        } else {
                            var736 = Math.ffloor(var729 * 1000.0);
                            var738 = var736 / 1000.0;
                            fastCheck28 = cd19.fastCheck;
                            get16 = cd19.fastCheck.get(295698432);
                            var742 = get16;
                            if (var742 != null && var738 < var742.frames && false) {
                            } else {
                                if (var738 <= 0.0 && var742 != null) {
                                    if (var742 != null) {
                                        cdList11 = cast cd19.cdList;
                                        cd19.cdList.remove(var742);
                                        var742.frames = 0.0;
                                        cd19.fastCheck.remove(var742.k);
                                    }
                                } else {
                                    if (var742 != null) {
                                        var742.frames = var738;
                                    } else {
                                        cdInst10 = new tool.Cooldown.CdInst(295698432, var738);
                                        fastCheck29 = cd19.fastCheck;
                                        cd19.fastCheck.set(295698432, cdInst10);
                                        cd19.cdList.push(cdInst10);
                                    }
                                }
                            }
                            var733 = false;
                        }
                        if (!var733) {
                            var758 = this._level;
                            this._level.fx.electricityAffect(this);
                        }
                        dps1 = affInf.val;
                        tick = 0.4;
                        cd21 = this.cd;
                        affInfUniqId5 = affInf.uniqId;
                        var765 = 297795584 | (affInf.uniqId & 2097151);
                        cd22 = this.cd;
                        var768 = tick * this.cd.baseFps;
                        fastCheck30 = cd21.fastCheck;
                        exists10 = cd21.fastCheck.exists(var765);
                        if (exists10) {
                            var771 = true;
                        } else {
                            var774 = Math.ffloor(var768 * 1000.0);
                            var776 = var774 / 1000.0;
                            fastCheck31 = cd21.fastCheck;
                            get17 = cd21.fastCheck.get(var765);
                            var779 = get17;
                            if (var779 != null && var776 < var779.frames && false) {
                            } else {
                                if (var776 <= 0.0 && var779 != null) {
                                    if (var779 != null) {
                                        cdList12 = cast cd21.cdList;
                                        cd21.cdList.remove(var779);
                                        var779.frames = 0.0;
                                        cd21.fastCheck.remove(var779.k);
                                    }
                                } else {
                                    if (var779 != null) {
                                        var779.frames = var776;
                                    } else {
                                        cdInst11 = new tool.Cooldown.CdInst(var765, var776);
                                        fastCheck32 = cd21.fastCheck;
                                        cd21.fastCheck.set(var765, cdInst11);
                                        cd21.cdList.push(cdInst11);
                                    }
                                }
                            }
                            var771 = false;
                        }
                        if (var771) {
                            continue;
                        }
                        var794 = tick * dps1;
                        var795 = DamageType.Electricity;
                        atk = tool.atk.AttackUtils.createFromDot(this, var794, var795);
                        tool.atk.AttackUtils.hit(atk, this);
                    case 102:
                        dataItem3 = Data.item;
                        byId6 = dataItem3.byId;
                        get18 = dataItem3.byId.get("RootBomb");
                        inf = get18;
                        dps1 = affInf.val;
                        infProps4 = inf.props;
                        tick = inf.props.tick;
                        affects5 = this.affects;
                        if (this.affects[15].length > 0) {
                            cd23 = this.cd;
                            affInfUniqId6 = affInf.uniqId;
                            var815 = 299892736 | (affInf.uniqId & 2097151);
                            var18 = cast(tick, Float);
                            cd24 = this.cd;
                            var18 *= this.cd.baseFps;
                            fastCheck33 = cd23.fastCheck;
                            exists11 = cd23.fastCheck.exists(var815);
                            if (exists11) {
                                var820 = true;
                            } else {
                                var823 = Math.ffloor(var18 * 1000.0);
                                var825 = var823 / 1000.0;
                                fastCheck34 = cd23.fastCheck;
                                get19 = cd23.fastCheck.get(var815);
                                var828 = get19;
                                if (var828 != null && var825 < var828.frames && false) {
                                } else {
                                    if (var825 <= 0.0 && var828 != null) {
                                        if (var828 != null) {
                                            cdList13 = cast cd23.cdList;
                                            cd23.cdList.remove(var828);
                                            var828.frames = 0.0;
                                            cd23.fastCheck.remove(var828.k);
                                        }
                                    } else {
                                        if (var828 != null) {
                                            var828.frames = var825;
                                        } else {
                                            cdInst12 = new tool.Cooldown.CdInst(var815, var825);
                                            fastCheck35 = cd23.fastCheck;
                                            cd23.fastCheck.set(var815, cdInst12);
                                            cd23.cdList.push(cdInst12);
                                        }
                                    }
                                }
                                var820 = false;
                            }
                            var843 = !var820;
                        } else {
                            var843 = false;
                        }
                        if (!var843) {
                            continue;
                        }
                        var18 = cast(tick, Float);
                        var18 *= dps1;
                        var845 = var18;
                        var846 = DamageType.PhysicalAffect;
                        atk = tool.atk.AttackUtils.createFromDot(this, var845, var846);
                        tool.atk.AttackUtils.hit(atk, this);
                    case 130:
                        dps1 = affInf.val;
                        tick = 0.05;
                        cd25 = this.cd;
                        affInfUniqId7 = affInf.uniqId;
                        var852 = 281018368 | (affInf.uniqId & 2097151);
                        cd26 = this.cd;
                        var855 = tick * this.cd.baseFps;
                        fastCheck36 = cd25.fastCheck;
                        exists12 = cd25.fastCheck.exists(var852);
                        if (exists12) {
                            var858 = true;
                        } else {
                            var861 = Math.ffloor(var855 * 1000.0);
                            var863 = var861 / 1000.0;
                            fastCheck37 = cd25.fastCheck;
                            get20 = cd25.fastCheck.get(var852);
                            var866 = get20;
                            if (var866 != null && var863 < var866.frames && false) {
                            } else {
                                if (var863 <= 0.0 && var866 != null) {
                                    if (var866 != null) {
                                        cdList14 = cast cd25.cdList;
                                        cd25.cdList.remove(var866);
                                        var866.frames = 0.0;
                                        cd25.fastCheck.remove(var866.k);
                                    }
                                } else {
                                    if (var866 != null) {
                                        var866.frames = var863;
                                    } else {
                                        cdInst13 = new tool.Cooldown.CdInst(var852, var863);
                                        fastCheck38 = cd25.fastCheck;
                                        cd25.fastCheck.set(var852, cdInst13);
                                        cd25.cdList.push(cdInst13);
                                    }
                                }
                            }
                            var858 = false;
                        }
                        if (var858 || !(this.getAffectResist(89) < 1.0)) {
                            continue;
                        }
                        var885 = tick * dps1;
                        var886 = DamageType.Bleed;
                        atk = tool.atk.AttackUtils.createFromDot(this, var885, var886);
                        tool.atk.AttackUtils.hit(atk, this);
                }
            }
        }
        if (this.affects[75].length > 0) {
            var cd27: tool.Cooldown = this.cd;
            var var896: Float = (cast 1) * this.cd.baseFps;
            if (cd27.fastCheck.exists(301989888)) {
                var899 = true;
            } else {
                var904 = Math.ffloor(var896 * 1000.0) / 1000.0;
                get21 = cd27.fastCheck.get(301989888);
                if (get21 != null && var904 < get21.frames && false) {
                } else {
                    if (var904 <= 0.0 && get21 != null) {
                        if (get21 != null) {
                            cd27.cdList.remove(get21);
                            get21.frames = 0.0;
                            cd27.fastCheck.remove(get21.k);
                        }
                    } else {
                        if (get21 != null) {
                            get21.frames = var904;
                        } else {
                            cdInst14 = new tool.Cooldown.CdInst(301989888, var904);
                            cd27.fastCheck.set(301989888, cdInst14);
                            cd27.cdList.push(cdInst14);
                        }
                    }
                }
                var899 = false;
            }
            var920 = !var899;
        } else {
            var920 = false;
        }
        if (var920) {
            atk = tool.atk.AttackUtils.createFromDot(this, this.maxLife * 0.02, DamageType.DarkMatter);
            tool.atk.AttackUtils.hit(atk, this);
        }
        var5 = this.affects[15].length;
        if (var5 > 0) {
            var var932: pr.Level = this._level;
            var5 = this.cx;
            var cy9: Int = this.cy;
            if (var5 >= 0 && var5 < var932.map.wid && cy9 >= 0 && cy9 < var932.map.hei) {
                var83 = var932.fastAoeAccess[var5 + cy9 * var932.map.wid];
            } else {
                var83 = null;
            }
            var949 = var83 != null && var83.a == 92;
        } else {
            var949 = false;
        }
        if (var949) {
            var cd28: tool.Cooldown = this.cd;
            var var953: Float = 0.06 * this.cd.baseFps;
            if (cd28.fastCheck.exists(304087040)) {
                var956 = true;
            } else {
                var961 = Math.ffloor(var953 * 1000.0) / 1000.0;
                get22 = cd28.fastCheck.get(304087040);
                if (get22 != null && var961 < get22.frames && false) {
                } else {
                    if (var961 <= 0.0 && get22 != null) {
                        if (get22 != null) {
                            cd28.cdList.remove(get22);
                            get22.frames = 0.0;
                            cd28.fastCheck.remove(get22.k);
                        }
                    } else {
                        if (get22 != null) {
                            get22.frames = var961;
                        } else {
                            cdInst15 = new tool.Cooldown.CdInst(304087040, var961);
                            cd28.fastCheck.set(304087040, cdInst15);
                            cd28.cdList.push(cdInst15);
                        }
                    }
                }
                var956 = false;
            }
            var976 = !var956;
        } else {
            var976 = false;
        }
        if (var976) {
            var fx5: Fx = this._level.fx;
            var var981: Float = this.cx + this.xr;
            var18 = Math.random() * 10.0;
            var18 *= Std.random(2) * 2 - 1;
            fx5.aoeIce(var981 * 24.0 + var18, (this.cy + this.yr) * 24.0 - (15.0 + Math.random() * 15.0));
        }
        var hero: en.Hero = pr.Game.ME.hero;
        if (this.isOpponent(hero) && hero.inventory.hasItem("P_ColdDmg")) {
            var5 = this.affects[133].length;
            if (var5 <= 0) {
                var5 = this.affects[23].length;
                if (var5 > 0) {
                    inf = Data.item.byId.get("P_ColdDmg");
                    var5 = this.affects[23].length;
                    if (var5 > 0) {
                        frostCount = 5;
                    } else {
                        frostCount = this.countAffect(133);
                    }
                    var1027 = cast(inf.props.tick, Float) - frostCount * 0.02;
                    tick = (var1027 < 0.1 ? 0.1 : (var1027 > 0.2 ? 0.2 : var1027));
                    var1038 = Const.scaleHeroValueToTier(inf.props.dps, this._level.game.hero.getRelevantPerkTier(inf.id)) * frostCount;
                    dps = Std.int((var1038 > 0.0 ? var1038 + 0.5 : (var1038 < 0.0 ? var1038 - 0.5 : 0.0)));
                    var1044 = this.cd;
                    var1047 = tick * this.cd.baseFps;
                    if (var1044.fastCheck.exists(306184192)) {
                        var1051 = true;
                    } else {
                        var1056 = Math.ffloor(var1047 * 1000.0) / 1000.0;
                        var1060 = var1044.fastCheck.get(306184192);
                        if (var1060 != null && var1056 < var1060.frames && false) {
                        } else {
                            if (var1056 <= 0.0 && var1060 != null) {
                                if (var1060 != null) {
                                    var1044.cdList.remove(var1060);
                                    var1060.frames = 0.0;
                                    var1044.fastCheck.remove(var1060.k);
                                }
                            } else {
                                if (var1060 != null) {
                                    var1060.frames = var1056;
                                } else {
                                    var1070 = new tool.Cooldown.CdInst(306184192, var1056);
                                    var1044.fastCheck.set(306184192, var1070);
                                    var1044.cdList.push(var1070);
                                }
                            }
                        }
                        var1051 = false;
                    }
                    if (!var1051) {
                        atk = tool.atk.AttackUtils.createFromDot(this, tick * dps, DamageType.Frost);
                        tool.atk.AttackUtils.hit(atk, this);
                    }
                }
            } else {
                inf = Data.item.byId.get("P_ColdDmg");
                var5 = this.affects[23].length;
                if (var5 > 0) {
                    frostCount = 5;
                } else {
                    frostCount = this.countAffect(133);
                }
                var1027 = cast(inf.props.tick, Float) - frostCount * 0.02;
                tick = (var1027 < 0.1 ? 0.1 : (var1027 > 0.2 ? 0.2 : var1027));
                var1038 = Const.scaleHeroValueToTier(inf.props.dps, this._level.game.hero.getRelevantPerkTier(inf.id)) * frostCount;
                dps = Std.int((var1038 > 0.0 ? var1038 + 0.5 : (var1038 < 0.0 ? var1038 - 0.5 : 0.0)));
                var1044 = this.cd;
                var1047 = tick * this.cd.baseFps;
                if (var1044.fastCheck.exists(306184192)) {
                    var1051 = true;
                } else {
                    var1056 = Math.ffloor(var1047 * 1000.0) / 1000.0;
                    var1060 = var1044.fastCheck.get(306184192);
                    if (var1060 != null && var1056 < var1060.frames && false) {
                    } else {
                        if (var1056 <= 0.0 && var1060 != null) {
                            if (var1060 != null) {
                                var1044.cdList.remove(var1060);
                                var1060.frames = 0.0;
                                var1044.fastCheck.remove(var1060.k);
                            }
                        } else {
                            if (var1060 != null) {
                                var1060.frames = var1056;
                            } else {
                                var1070 = new tool.Cooldown.CdInst(306184192, var1056);
                                var1044.fastCheck.set(306184192, var1070);
                                var1044.cdList.push(var1070);
                            }
                        }
                    }
                    var1051 = false;
                }
                if (!var1051) {
                    atk = tool.atk.AttackUtils.createFromDot(this, tick * dps, DamageType.Frost);
                    tool.atk.AttackUtils.hit(atk, this);
                }
            }
        }
        if (this.affects[94].length > 0) {
            var cd29: tool.Cooldown = this.cd;
            var var1089: Float = 0.06 * this.cd.baseFps;
            if (cd29.fastCheck.exists(308281344)) {
                var1092 = true;
            } else {
                var1097 = Math.ffloor(var1089 * 1000.0) / 1000.0;
                get23 = cd29.fastCheck.get(308281344);
                if (get23 != null && var1097 < get23.frames && false) {
                } else {
                    if (var1097 <= 0.0 && get23 != null) {
                        if (get23 != null) {
                            cd29.cdList.remove(get23);
                            get23.frames = 0.0;
                            cd29.fastCheck.remove(get23.k);
                        }
                    } else {
                        if (get23 != null) {
                            get23.frames = var1097;
                        } else {
                            cdInst16 = new tool.Cooldown.CdInst(308281344, var1097);
                            cd29.fastCheck.set(308281344, cdInst16);
                            cd29.cdList.push(cdInst16);
                        }
                    }
                }
                var1092 = false;
            }
            var1112 = !var1092;
        } else {
            var1112 = false;
        }
        if (var1112) {
            this._level.fx.oilAffect(this);
        }
        if (this._level != null) {
            if (this._level == null) {
                var1118 = null;
            } else {
                var1118 = this._level.map;
            }
            if (var1118 != null) {
                if (this._level == null) {
                    var1121 = null;
                } else {
                    var1121 = this._level.map;
                }
                var5 = this.cx;
                var1125 = this.cy + 1;
                if (var5 < 0 || var5 >= var1121.wid || var1125 < 0 || var1125 >= var1121.hei || var1121.collisions[var5 + var1125 * var1121.wid] & 1 != 0) {
                    yr6 = this.yr;
                    if (this._level == null) {
                        var1145 = null;
                    } else {
                        var1145 = this._level.map;
                    }
                    var18 = var1145.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr6 >= var18 && this.dy == 0.0) {
                        var1179 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var1159 = null;
                            } else {
                                var1159 = this._level.map;
                            }
                            var1161 = this.cx;
                            var1162 = this.cy;
                            if (var1161 >= 0 && var1161 < var1159.wid && var1162 >= 0 && var1162 < var1159.hei) {
                                var1179 = var1159.collisions[var1161 + var1162 * var1159.wid] & 512 != 0;
                            } else {
                                var1179 = false;
                            }
                        } else {
                            var1179 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var1159 = null;
                        } else {
                            var1159 = this._level.map;
                        }
                        var1161 = this.cx;
                        var1162 = this.cy;
                        if (var1161 >= 0 && var1161 < var1159.wid && var1162 >= 0 && var1162 < var1159.hei) {
                            var1179 = var1159.collisions[var1161 + var1162 * var1159.wid] & 512 != 0;
                        } else {
                            var1179 = false;
                        }
                    } else {
                        var1179 = false;
                    }
                }
            } else {
                var1179 = false;
            }
        } else {
            var1179 = false;
        }
        if (var1179) {
            if (this._level == null) {
                var1181 = null;
            } else {
                var1181 = this._level.map;
            }
            var5 = this.cx;
            var cy10: Int = this.cy;
            var1200 = !(var5 < 0 || var5 >= var1181.wid || cy10 < 0 || cy10 >= var1181.hei || var1181.collisions[var5 + cy10 * var1181.wid] & 1 != 0);
        } else {
            var1200 = false;
        }
        if (var1200) {
            if (this._level == null) {
                var1202 = null;
            } else {
                var1202 = this._level.map;
            }
            var var1208: Int = this.cx + this.cy * var1202.wid;
            if (var1208 >= var1202.fastSpots.length) {
                var90 = false;
            } else {
                var91 = var1202.fastSpots[var1208];
                if (var91 != null) {
                    if (31 < 23) {
                        var1216 = var91.high;
                    } else {
                        var1216 = var91.low;
                    }
                    var90 = var1216 & 1 << 23 != 0;
                } else {
                    var90 = false;
                }
            }
            var1221 = !var90;
        } else {
            var1221 = false;
        }
        if (var1221 && !this.cd.fastCheck.exists(264241152)) {
            var cd30: tool.Cooldown = this.cd;
            var var1235: Float = Math.ffloor(0.25 * this.cd.baseFps * 1000.0) / 1000.0;
            var get24: tool.Cooldown.CdInst = cd30.fastCheck.get(39845888);
            if (get24 != null && var1235 < get24.frames && false) {
            } else {
                if (var1235 <= 0.0 && get24 != null) {
                    if (get24 != null) {
                        cd30.cdList.remove(get24);
                        get24.frames = 0.0;
                        cd30.fastCheck.remove(get24.k);
                    }
                } else {
                    if (get24 != null) {
                        get24.frames = var1235;
                    } else {
                        cdInst17 = new tool.Cooldown.CdInst(39845888, var1235);
                        cd30.fastCheck.set(39845888, cdInst17);
                        cd30.cdList.push(cdInst17);
                    }
                }
            }
            var lastStablePt2: tool.CPoint = this.lastStablePt;
            lastStablePt2.cx = this.cx;
            lastStablePt2.cy = this.cy;
        }
        if (this.affects[137].length > 0) {
            var cd31: tool.Cooldown = this.cd;
            var var1260: Float = 0.06 * this.cd.baseFps;
            if (cd31.fastCheck.exists(310378496)) {
                var1263 = true;
            } else {
                var1268 = Math.ffloor(var1260 * 1000.0) / 1000.0;
                get25 = cd31.fastCheck.get(310378496);
                if (get25 != null && var1268 < get25.frames && false) {
                } else {
                    if (var1268 <= 0.0 && get25 != null) {
                        if (get25 != null) {
                            cd31.cdList.remove(get25);
                            get25.frames = 0.0;
                            cd31.fastCheck.remove(get25.k);
                        }
                    } else {
                        if (get25 != null) {
                            get25.frames = var1268;
                        } else {
                            cdInst18 = new tool.Cooldown.CdInst(310378496, var1268);
                            cd31.fastCheck.set(310378496, cdInst18);
                            cd31.cdList.push(cdInst18);
                        }
                    }
                }
                var1263 = false;
            }
            var1283 = !var1263;
        } else {
            var1283 = false;
        }
        if (var1283) {
            this._level.fx.bloodDrop(this, (this.cx + this.xr) * 24.0 + Math.random() * 9.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + (-20.0 + Math.random() * 30.0), 52977, 24045);
        }
        if (this.detectsWater) {
            if (this._level == null) {
                var1319 = null;
            } else {
                var1319 = this._level.map;
            }
            var var1326: Int = this.cx + this.cy * var1319.wid;
            if (var1326 >= var1319.fastSpots.length) {
                var1329 = false;
            } else {
                var1332 = var1319.fastSpots[var1326];
                if (var1332 != null) {
                    if (31 < 5) {
                        var1336 = var1332.high;
                    } else {
                        var1336 = var1332.low;
                    }
                    var1329 = var1336 & 1 << 5 != 0;
                } else {
                    var1329 = false;
                }
            }
            if (var1329) {
                if (this._level == null) {
                    var1342 = null;
                } else {
                    var1342 = this._level.map;
                }
                this.lastWaterY = var1342.getWaterSurfaceY(this.cx, this.cy);
                if ((this.cy + this.yr) * 24.0 >= this.lastWaterY) {
                    if (!this.cd.fastCheck.exists(10485760)) {
                        this.onEnterWater();
                        this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
                    }
                    if (this._level == null) {
                        var1368 = null;
                    } else {
                        var1368 = this._level.map;
                    }
                    var1377 = this.cx + (this.cy - 1) * var1368.wid;
                    if (var1377 >= var1368.fastSpots.length) {
                        var97 = false;
                    } else {
                        var1382 = var1368.fastSpots[var1377];
                        if (var1382 != null) {
                            if (31 < 5) {
                                var1386 = var1382.high;
                            } else {
                                var1386 = var1382.low;
                            }
                            var97 = var1386 & 1 << 5 != 0;
                        } else {
                            var97 = false;
                        }
                    }
                    if (var97) {
                        cd32 = this.cd;
                        var1400 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                        get26 = cd32.fastCheck.get(270532608);
                        if (get26 != null && var1400 < get26.frames && false) {
                        } else {
                            if (var1400 <= 0.0 && get26 != null) {
                                if (get26 != null) {
                                    cd32.cdList.remove(get26);
                                    get26.frames = 0.0;
                                    cd32.fastCheck.remove(get26.k);
                                }
                            } else {
                                if (get26 != null) {
                                    get26.frames = var1400;
                                } else {
                                    cdInst19 = new tool.Cooldown.CdInst(270532608, var1400);
                                    cd32.fastCheck.set(270532608, cdInst19);
                                    cd32.cdList.push(cdInst19);
                                }
                            }
                        }
                    }
                    cd33 = this.cd;
                    var1429 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                    get27 = cd33.fastCheck.get(10485760);
                    if (get27 != null && var1429 < get27.frames && false) {
                    } else {
                        if (var1429 <= 0.0 && get27 != null) {
                            if (get27 != null) {
                                cd33.cdList.remove(get27);
                                get27.frames = 0.0;
                                cd33.fastCheck.remove(get27.k);
                            }
                        } else {
                            if (get27 != null) {
                                get27.frames = var1429;
                            } else {
                                cdInst20 = new tool.Cooldown.CdInst(10485760, var1429);
                                cd33.fastCheck.set(10485760, cdInst20);
                                cd33.cdList.push(cdInst20);
                            }
                        }
                    }
                }
            }
            if (this.cd.fastCheck.exists(10485760) && (this.cy + this.yr) * 24.0 < this.lastWaterY) {
                this.onLeaveWater();
                cd34 = this.cd;
                cd34._unsetK(10485760);
                cd35 = this.cd;
                cd35._unsetK(270532608);
                this._level.fx.waterHeavyHit((this.cx + this.xr) * 24.0, this.lastWaterY);
            }
            if (this.cd.fastCheck.exists(10485760)) {
                if (this.affects[88].length > 0) {
                    this._level.fx.fireWatered(this);
                    this.removeAllAffects(88);
                }
            }
        }
        if (this.lastSay != null) {
            var lastSay2: Saying = this.lastSay;
            var1515 = lastSay2.destroyed || lastSay2.charId >= lastSay2.chars.length - 1;
        } else {
            var1515 = false;
        }
        if (var1515 && !this.cd.fastCheck.exists(226492416) && (this.lastAnswer == null || this.lastAnswer.destroyed) && (!this._level.game.hasCinematic() || this.dx + this.bdx != 0.0 || this.dy + this.bdy != 0.0)) {
            this.closeSay();
        }
        if (this.affects[36].length > 0) {
            if (this.affects[38].length <= 0) {
                if (this.parent != null) {
                    parent3 = this.parent;
                    var1553 = parent3.life > 0 && !parent3.destroyed;
                } else {
                    var1553 = false;
                }
                if (var1553) {
                    parent4 = this.parent;
                    if (parent4 == null) {
                        var1556 = 99999.0;
                    } else {
                        if (parent4 == null) {
                            var1558 = 99999.0;
                        } else {
                            var1568 = this.cx + this.xr - (parent4.cx + parent4.xr);
                            var1583 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent4.cy + parent4.yr - 0.020833333333333332 * parent4.hei);
                            var1558 = var1568 * var1568 + var1583 * var1583;
                        }
                        var1556 = Math.sqrt(var1558);
                    }
                    if ((cast 9) * this.powerDistMul * (this.parent.lastPf == this.lastPf ? 2 : 1) < var1556) {
                        this.setAffectS(37, 0.1);
                    } else {
                        this.removeAllAffects(37);
                    }
                    if (this.affects[37].length <= 0) {
                        cd36 = this.cd;
                        var1613 = 0.06 * this.cd.baseFps;
                        if (cd36.fastCheck.exists(312475648)) {
                            var101 = true;
                        } else {
                            var1621 = Math.ffloor(var1613 * 1000.0) / 1000.0;
                            get30 = cd36.fastCheck.get(312475648);
                            if (get30 != null && var1621 < get30.frames && false) {
                            } else {
                                if (var1621 <= 0.0 && get30 != null) {
                                    if (get30 != null) {
                                        cd36.cdList.remove(get30);
                                        get30.frames = 0.0;
                                        cd36.fastCheck.remove(get30.k);
                                    }
                                } else {
                                    if (get30 != null) {
                                        get30.frames = var1621;
                                    } else {
                                        cdInst21 = new tool.Cooldown.CdInst(312475648, var1621);
                                        cd36.fastCheck.set(312475648, cdInst21);
                                        cd36.cdList.push(cdInst21);
                                    }
                                }
                            }
                            var101 = false;
                        }
                        var1641 = !var101;
                    } else {
                        var1641 = false;
                    }
                    if (var1641) {
                        parent5 = this.parent;
                        parent2 = this.parent;
                        this._level.fx.powerLink((parent5.cx + parent5.xr) * 24.0, (parent2.cy + parent2.yr) * 24.0 - parent2.hei * 0.5, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, Math.random() * 3.0, 7458145, null);
                    }
                    if (this.affects[37].length > 0) {
                        cd37 = this.cd;
                        var1695 = 0.3 * this.cd.baseFps;
                        if (cd37.fastCheck.exists(312475648)) {
                            var1699 = true;
                        } else {
                            var1704 = Math.ffloor(var1695 * 1000.0) / 1000.0;
                            get31 = cd37.fastCheck.get(312475648);
                            if (get31 != null && var1704 < get31.frames && false) {
                            } else {
                                if (var1704 <= 0.0 && get31 != null) {
                                    if (get31 != null) {
                                        cd37.cdList.remove(get31);
                                        get31.frames = 0.0;
                                        cd37.fastCheck.remove(get31.k);
                                    }
                                } else {
                                    if (get31 != null) {
                                        get31.frames = var1704;
                                    } else {
                                        cdInst22 = new tool.Cooldown.CdInst(312475648, var1704);
                                        cd37.fastCheck.set(312475648, cdInst22);
                                        cd37.cdList.push(cdInst22);
                                    }
                                }
                            }
                            var1699 = false;
                        }
                        var1724 = !var1699;
                    } else {
                        var1724 = false;
                    }
                    if (var1724) {
                        this._level.fx.noPower((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                    }
                } else {
                    this.setAffectS(37, 0.1);
                }
            }
        }
        if (this._level == null) {
            var1749 = null;
        } else {
            var1749 = this._level.map;
        }
        var cx9: Int = this.cx;
        if (cx9 < 0 || cx9 >= var1749.wid || this.cy < 0 || this.cy >= var1749.hei) {
            this.onLeaveMap();
        }
    }

    public function disableRepellingForS(d: Float, includeContactAtk: Null<Bool> = false): Void {
        var cd2: tool.Cooldown = this.cd;
        var var19: Float = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(67108864);
        if (get2 == null || !(var19 < get2.frames)) {
            if (var19 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var19;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(67108864, var19);
                    cd2.fastCheck.set(67108864, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.hasRepelling = false;
        if (cast(includeContactAtk, Bool)) {
            var cd3: tool.Cooldown = this.cd;
            var var42: Float = Math.ffloor(d * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(69206016);
            if (get3 == null || !(var42 < get3.frames)) {
                if (var42 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var42;
                    } else {
                        var cdInst2: tool.Cooldown.CdInst;
                        cdInst2 = new tool.Cooldown.CdInst(69206016, var42);
                        cd3.fastCheck.set(69206016, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public function enableRepelling(): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(67108864);
        this.hasRepelling = true;
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(69206016);
    }

    public function canApplyRepelling(): Bool {
        if (this.get_weight() > 0.0 && this.hasRepelling) {
            return !this.useRectHitbox;
        }
        return false;
    }

    public function canHaveRepellingWith(entity: Entity): Bool {
        return true;
    }

    public function getEntityCLIDS(): Array<Int> {
        return Entity.__eclids;
    }

    public function getCLID(): Int {
        return Entity.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.cd);
        var lastUniqId2: Int = this.lastUniqId;
        if (lastUniqId2 >= 0 && lastUniqId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = lastUniqId2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), lastUniqId2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this._level);
        var cx2: Int = this.cx;
        if (cx2 >= 0 && cx2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out5.b);
            var pos4: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos4 + 1;
            b4[pos4] = cx2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), cx2);
            @:privateAccess out7.pos += 4;
        }
        var cy2: Int = this.cy;
        if (cy2 >= 0 && cy2 < 128) {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out8.b);
            var pos6: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos6 + 1;
            b6[pos6] = cy2;
        } else {
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                (@:privateAccess out9.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out9.b);
            var pos7: Int = (@:privateAccess out9.pos);
            @:privateAccess out9.pos = pos7 + 1;
            b7[pos7] = 128;
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                (@:privateAccess out10.__expand(0));
            }
            (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), cy2);
            @:privateAccess out10.pos += 4;
        }
        var xr2: Float = this.xr;
        var out11: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out11.size) < (@:privateAccess out11.pos) + 4) {
            (@:privateAccess out11.__expand(0));
        }
        if ((@:privateAccess out11.pos) & 3 == 0) {
            (@:privateAccess out11.b).setF32((@:privateAccess out11.pos), xr2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, xr2);
            ((@:privateAccess out11.b)).blit((@:privateAccess out11.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out11.pos += 4;
        var yr2: Float = this.yr;
        var out12: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
            (@:privateAccess out12.__expand(0));
        }
        if ((@:privateAccess out12.pos) & 3 == 0) {
            (@:privateAccess out12.b).setF32((@:privateAccess out12.pos), yr2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, yr2);
            ((@:privateAccess out12.b)).blit((@:privateAccess out12.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out12.pos += 4;
        var dx2: Float = this.dx;
        var out13: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
            (@:privateAccess out13.__expand(0));
        }
        if ((@:privateAccess out13.pos) & 3 == 0) {
            (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), dx2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, dx2);
            ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out13.pos += 4;
        var dy2: Float = this.dy;
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
            (@:privateAccess out14.__expand(0));
        }
        if ((@:privateAccess out14.pos) & 3 == 0) {
            (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), dy2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, dy2);
            ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out14.pos += 4;
        var bdx2: Float = this.bdx;
        var out15: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out15.size) < (@:privateAccess out15.pos) + 4) {
            (@:privateAccess out15.__expand(0));
        }
        if ((@:privateAccess out15.pos) & 3 == 0) {
            (@:privateAccess out15.b).setF32((@:privateAccess out15.pos), bdx2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, bdx2);
            ((@:privateAccess out15.b)).blit((@:privateAccess out15.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out15.pos += 4;
        var bdy2: Float = this.bdy;
        var out16: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out16.size) < (@:privateAccess out16.pos) + 4) {
            (@:privateAccess out16.__expand(0));
        }
        if ((@:privateAccess out16.pos) & 3 == 0) {
            (@:privateAccess out16.b).setF32((@:privateAccess out16.pos), bdy2);
        } else {
            var bytesAlignBuffer6: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer6.setF32(0, bdy2);
            ((@:privateAccess out16.b)).blit((@:privateAccess out16.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out16.pos += 4;
        var maxStep2: Float = this.maxStep;
        var out17: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
            (@:privateAccess out17.__expand(0));
        }
        if ((@:privateAccess out17.pos) & 3 == 0) {
            (@:privateAccess out17.b).setF32((@:privateAccess out17.pos), maxStep2);
        } else {
            var bytesAlignBuffer7: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer7.setF32(0, maxStep2);
            ((@:privateAccess out17.b)).blit((@:privateAccess out17.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out17.pos += 4;
        var recoilX2: Float = this.recoilX;
        var out18: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
            (@:privateAccess out18.__expand(0));
        }
        if ((@:privateAccess out18.pos) & 3 == 0) {
            (@:privateAccess out18.b).setF32((@:privateAccess out18.pos), recoilX2);
        } else {
            var bytesAlignBuffer8: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer8.setF32(0, recoilX2);
            ((@:privateAccess out18.b)).blit((@:privateAccess out18.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out18.pos += 4;
        var hitDistort2: Float = this.hitDistort;
        var out19: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out19.size) < (@:privateAccess out19.pos) + 4) {
            (@:privateAccess out19.__expand(0));
        }
        if ((@:privateAccess out19.pos) & 3 == 0) {
            (@:privateAccess out19.b).setF32((@:privateAccess out19.pos), hitDistort2);
        } else {
            var bytesAlignBuffer9: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer9.setF32(0, hitDistort2);
            ((@:privateAccess out19.b)).blit((@:privateAccess out19.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out19.pos += 4;
        var sprScaleX2: Float = this.sprScaleX;
        var out20: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out20.size) < (@:privateAccess out20.pos) + 4) {
            (@:privateAccess out20.__expand(0));
        }
        if ((@:privateAccess out20.pos) & 3 == 0) {
            (@:privateAccess out20.b).setF32((@:privateAccess out20.pos), sprScaleX2);
        } else {
            var bytesAlignBuffer10: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer10.setF32(0, sprScaleX2);
            ((@:privateAccess out20.b)).blit((@:privateAccess out20.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out20.pos += 4;
        var sprScaleY2: Float = this.sprScaleY;
        var out21: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
            (@:privateAccess out21.__expand(0));
        }
        if ((@:privateAccess out21.pos) & 3 == 0) {
            (@:privateAccess out21.b).setF32((@:privateAccess out21.pos), sprScaleY2);
        } else {
            var bytesAlignBuffer11: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer11.setF32(0, sprScaleY2);
            ((@:privateAccess out21.b)).blit((@:privateAccess out21.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out21.pos += 4;
        var sprAlpha2: Float = this.sprAlpha;
        var out22: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
            (@:privateAccess out22.__expand(0));
        }
        if ((@:privateAccess out22.pos) & 3 == 0) {
            (@:privateAccess out22.b).setF32((@:privateAccess out22.pos), sprAlpha2);
        } else {
            var bytesAlignBuffer12: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer12.setF32(0, sprAlpha2);
            ((@:privateAccess out22.b)).blit((@:privateAccess out22.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out22.pos += 4;
        var invisibilityAlpha2: Float = this.invisibilityAlpha;
        var out23: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out23.size) < (@:privateAccess out23.pos) + 4) {
            (@:privateAccess out23.__expand(0));
        }
        if ((@:privateAccess out23.pos) & 3 == 0) {
            (@:privateAccess out23.b).setF32((@:privateAccess out23.pos), invisibilityAlpha2);
        } else {
            var bytesAlignBuffer13: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer13.setF32(0, invisibilityAlpha2);
            ((@:privateAccess out23.b)).blit((@:privateAccess out23.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out23.pos += 4;
        var frict2: Float = this.frict;
        var out24: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out24.size) < (@:privateAccess out24.pos) + 4) {
            (@:privateAccess out24.__expand(0));
        }
        if ((@:privateAccess out24.pos) & 3 == 0) {
            (@:privateAccess out24.b).setF32((@:privateAccess out24.pos), frict2);
        } else {
            var bytesAlignBuffer14: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer14.setF32(0, frict2);
            ((@:privateAccess out24.b)).blit((@:privateAccess out24.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out24.pos += 4;
        var tempFrict2: Float = this.tempFrict;
        var out25: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out25.size) < (@:privateAccess out25.pos) + 4) {
            (@:privateAccess out25.__expand(0));
        }
        if ((@:privateAccess out25.pos) & 3 == 0) {
            (@:privateAccess out25.b).setF32((@:privateAccess out25.pos), tempFrict2);
        } else {
            var bytesAlignBuffer15: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer15.setF32(0, tempFrict2);
            ((@:privateAccess out25.b)).blit((@:privateAccess out25.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out25.pos += 4;
        var bumpFrict2: Float = this.bumpFrict;
        var out26: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out26.size) < (@:privateAccess out26.pos) + 4) {
            (@:privateAccess out26.__expand(0));
        }
        if ((@:privateAccess out26.pos) & 3 == 0) {
            (@:privateAccess out26.b).setF32((@:privateAccess out26.pos), bumpFrict2);
        } else {
            var bytesAlignBuffer16: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer16.setF32(0, bumpFrict2);
            ((@:privateAccess out26.b)).blit((@:privateAccess out26.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out26.pos += 4;
        var tempBumpFrict2: Float = this.tempBumpFrict;
        var out27: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
            (@:privateAccess out27.__expand(0));
        }
        if ((@:privateAccess out27.pos) & 3 == 0) {
            (@:privateAccess out27.b).setF32((@:privateAccess out27.pos), tempBumpFrict2);
        } else {
            var bytesAlignBuffer17: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer17.setF32(0, tempBumpFrict2);
            ((@:privateAccess out27.b)).blit((@:privateAccess out27.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out27.pos += 4;
        var gravityFrict2: Float = this.gravityFrict;
        var out28: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out28.size) < (@:privateAccess out28.pos) + 4) {
            (@:privateAccess out28.__expand(0));
        }
        if ((@:privateAccess out28.pos) & 3 == 0) {
            (@:privateAccess out28.b).setF32((@:privateAccess out28.pos), gravityFrict2);
        } else {
            var bytesAlignBuffer18: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer18.setF32(0, gravityFrict2);
            ((@:privateAccess out28.b)).blit((@:privateAccess out28.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out28.pos += 4;
        var circularRepel2: Float = this.circularRepel;
        var out29: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out29.size) < (@:privateAccess out29.pos) + 4) {
            (@:privateAccess out29.__expand(0));
        }
        if ((@:privateAccess out29.pos) & 3 == 0) {
            (@:privateAccess out29.b).setF32((@:privateAccess out29.pos), circularRepel2);
        } else {
            var bytesAlignBuffer19: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer19.setF32(0, circularRepel2);
            ((@:privateAccess out29.b)).blit((@:privateAccess out29.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out29.pos += 4;
        var dir2: Int = this.dir;
        if (dir2 >= 0 && dir2 < 128) {
            var out30: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out30.pos) == (@:privateAccess out30.size)) {
                (@:privateAccess out30.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out30.b);
            var pos8: Int = (@:privateAccess out30.pos);
            @:privateAccess out30.pos = pos8 + 1;
            b8[pos8] = dir2;
        } else {
            var out31: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                (@:privateAccess out31.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out31.b);
            var pos9: Int = (@:privateAccess out31.pos);
            @:privateAccess out31.pos = pos9 + 1;
            b9[pos9] = 128;
            var out32: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out32.size) < (@:privateAccess out32.pos) + 4) {
                (@:privateAccess out32.__expand(0));
            }
            (@:privateAccess out32.b).setI32((@:privateAccess out32.pos), dir2);
            @:privateAccess out32.pos += 4;
        }
        var hei2: Float = this.hei;
        var out33: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out33.size) < (@:privateAccess out33.pos) + 4) {
            (@:privateAccess out33.__expand(0));
        }
        if ((@:privateAccess out33.pos) & 3 == 0) {
            (@:privateAccess out33.b).setF32((@:privateAccess out33.pos), hei2);
        } else {
            var bytesAlignBuffer20: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer20.setF32(0, hei2);
            ((@:privateAccess out33.b)).blit((@:privateAccess out33.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out33.pos += 4;
        var radius2: Float = this.radius;
        var out34: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
            (@:privateAccess out34.__expand(0));
        }
        if ((@:privateAccess out34.pos) & 3 == 0) {
            (@:privateAccess out34.b).setF32((@:privateAccess out34.pos), radius2);
        } else {
            var bytesAlignBuffer21: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer21.setF32(0, radius2);
            ((@:privateAccess out34.b)).blit((@:privateAccess out34.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out34.pos += 4;
        var var719: Int = (this.useRectHitbox ? 1 : 0);
        var out35: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
            (@:privateAccess out35.__expand(0));
        }
        var b10: hl.Bytes = (@:privateAccess out35.b);
        var pos10: Int = (@:privateAccess out35.pos);
        @:privateAccess out35.pos = pos10 + 1;
        b10[pos10] = var719;
        var life2: Int = this.life;
        if (life2 >= 0 && life2 < 128) {
            var out36: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                (@:privateAccess out36.__expand(0));
            }
            var b11: hl.Bytes = (@:privateAccess out36.b);
            var pos11: Int = (@:privateAccess out36.pos);
            @:privateAccess out36.pos = pos11 + 1;
            b11[pos11] = life2;
        } else {
            var out37: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out37.pos) == (@:privateAccess out37.size)) {
                (@:privateAccess out37.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out37.b);
            var pos12: Int = (@:privateAccess out37.pos);
            @:privateAccess out37.pos = pos12 + 1;
            b12[pos12] = 128;
            var out38: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out38.size) < (@:privateAccess out38.pos) + 4) {
                (@:privateAccess out38.__expand(0));
            }
            (@:privateAccess out38.b).setI32((@:privateAccess out38.pos), life2);
            @:privateAccess out38.pos += 4;
        }
        var maxLife2: Int = this.maxLife;
        if (maxLife2 >= 0 && maxLife2 < 128) {
            var out39: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                (@:privateAccess out39.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out39.b);
            var pos13: Int = (@:privateAccess out39.pos);
            @:privateAccess out39.pos = pos13 + 1;
            b13[pos13] = maxLife2;
        } else {
            var out40: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                (@:privateAccess out40.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out40.b);
            var pos14: Int = (@:privateAccess out40.pos);
            @:privateAccess out40.pos = pos14 + 1;
            b14[pos14] = 128;
            var out41: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                (@:privateAccess out41.__expand(0));
            }
            (@:privateAccess out41.b).setI32((@:privateAccess out41.pos), maxLife2);
            @:privateAccess out41.pos += 4;
        }
        var bonusLife2: Int = this.bonusLife;
        if (bonusLife2 >= 0 && bonusLife2 < 128) {
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b15: hl.Bytes = (@:privateAccess out42.b);
            var pos15: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos15 + 1;
            b15[pos15] = bonusLife2;
        } else {
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.pos) == (@:privateAccess out43.size)) {
                (@:privateAccess out43.__expand(0));
            }
            var b16: hl.Bytes = (@:privateAccess out43.b);
            var pos16: Int = (@:privateAccess out43.pos);
            @:privateAccess out43.pos = pos16 + 1;
            b16[pos16] = 128;
            var out44: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out44.size) < (@:privateAccess out44.pos) + 4) {
                (@:privateAccess out44.__expand(0));
            }
            (@:privateAccess out44.b).setI32((@:privateAccess out44.pos), bonusLife2);
            @:privateAccess out44.pos += 4;
        }
        var dmgSoftCapMin2: Float = this.dmgSoftCapMin;
        var out45: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out45.size) < (@:privateAccess out45.pos) + 4) {
            (@:privateAccess out45.__expand(0));
        }
        if ((@:privateAccess out45.pos) & 3 == 0) {
            (@:privateAccess out45.b).setF32((@:privateAccess out45.pos), dmgSoftCapMin2);
        } else {
            var bytesAlignBuffer22: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer22.setF32(0, dmgSoftCapMin2);
            ((@:privateAccess out45.b)).blit((@:privateAccess out45.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out45.pos += 4;
        var dmgSoftCapMax2: Float = this.dmgSoftCapMax;
        var out46: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out46.size) < (@:privateAccess out46.pos) + 4) {
            (@:privateAccess out46.__expand(0));
        }
        if ((@:privateAccess out46.pos) & 3 == 0) {
            (@:privateAccess out46.b).setF32((@:privateAccess out46.pos), dmgSoftCapMax2);
        } else {
            var bytesAlignBuffer23: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer23.setF32(0, dmgSoftCapMax2);
            ((@:privateAccess out46.b)).blit((@:privateAccess out46.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out46.pos += 4;
        var var876: Int = (this.visible ? 1 : 0);
        var out47: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
            (@:privateAccess out47.__expand(0));
        }
        var b17: hl.Bytes = (@:privateAccess out47.b);
        var pos17: Int = (@:privateAccess out47.pos);
        @:privateAccess out47.pos = pos17 + 1;
        b17[pos17] = var876;
        var var886: Int = (this.detectsWater ? 1 : 0);
        var out48: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out48.pos) == (@:privateAccess out48.size)) {
            (@:privateAccess out48.__expand(0));
        }
        var b18: hl.Bytes = (@:privateAccess out48.b);
        var pos18: Int = (@:privateAccess out48.pos);
        @:privateAccess out48.pos = pos18 + 1;
        b18[pos18] = var886;
        var var896: Int = (this.dontStopBullets ? 1 : 0);
        var out49: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
            (@:privateAccess out49.__expand(0));
        }
        var b19: hl.Bytes = (@:privateAccess out49.b);
        var pos19: Int = (@:privateAccess out49.pos);
        @:privateAccess out49.pos = pos19 + 1;
        b19[pos19] = var896;
        var powerDistMul2: Float = this.powerDistMul;
        var out50: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out50.size) < (@:privateAccess out50.pos) + 4) {
            (@:privateAccess out50.__expand(0));
        }
        if ((@:privateAccess out50.pos) & 3 == 0) {
            (@:privateAccess out50.b).setF32((@:privateAccess out50.pos), powerDistMul2);
        } else {
            var bytesAlignBuffer24: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer24.setF32(0, powerDistMul2);
            ((@:privateAccess out50.b)).blit((@:privateAccess out50.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out50.pos += 4;
        var tacticTier2: Int = this.tacticTier;
        if (tacticTier2 >= 0 && tacticTier2 < 128) {
            var out51: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out51.pos) == (@:privateAccess out51.size)) {
                (@:privateAccess out51.__expand(0));
            }
            var b20: hl.Bytes = (@:privateAccess out51.b);
            var pos20: Int = (@:privateAccess out51.pos);
            @:privateAccess out51.pos = pos20 + 1;
            b20[pos20] = tacticTier2;
        } else {
            var out52: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                (@:privateAccess out52.__expand(0));
            }
            var b21: hl.Bytes = (@:privateAccess out52.b);
            var pos21: Int = (@:privateAccess out52.pos);
            @:privateAccess out52.pos = pos21 + 1;
            b21[pos21] = 128;
            var out53: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out53.size) < (@:privateAccess out53.pos) + 4) {
                (@:privateAccess out53.__expand(0));
            }
            (@:privateAccess out53.b).setI32((@:privateAccess out53.pos), tacticTier2);
            @:privateAccess out53.pos += 4;
        }
        var brutalityTier2: Int = this.brutalityTier;
        if (brutalityTier2 >= 0 && brutalityTier2 < 128) {
            var out54: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out54.pos) == (@:privateAccess out54.size)) {
                (@:privateAccess out54.__expand(0));
            }
            var b22: hl.Bytes = (@:privateAccess out54.b);
            var pos22: Int = (@:privateAccess out54.pos);
            @:privateAccess out54.pos = pos22 + 1;
            b22[pos22] = brutalityTier2;
        } else {
            var out55: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                (@:privateAccess out55.__expand(0));
            }
            var b23: hl.Bytes = (@:privateAccess out55.b);
            var pos23: Int = (@:privateAccess out55.pos);
            @:privateAccess out55.pos = pos23 + 1;
            b23[pos23] = 128;
            var out56: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out56.size) < (@:privateAccess out56.pos) + 4) {
                (@:privateAccess out56.__expand(0));
            }
            (@:privateAccess out56.b).setI32((@:privateAccess out56.pos), brutalityTier2);
            @:privateAccess out56.pos += 4;
        }
        var survivalTier2: Int = this.survivalTier;
        if (survivalTier2 >= 0 && survivalTier2 < 128) {
            var out57: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                (@:privateAccess out57.__expand(0));
            }
            var b24: hl.Bytes = (@:privateAccess out57.b);
            var pos24: Int = (@:privateAccess out57.pos);
            @:privateAccess out57.pos = pos24 + 1;
            b24[pos24] = survivalTier2;
        } else {
            var out58: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                (@:privateAccess out58.__expand(0));
            }
            var b25: hl.Bytes = (@:privateAccess out58.b);
            var pos25: Int = (@:privateAccess out58.pos);
            @:privateAccess out58.pos = pos25 + 1;
            b25[pos25] = 128;
            var out59: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out59.size) < (@:privateAccess out59.pos) + 4) {
                (@:privateAccess out59.__expand(0));
            }
            (@:privateAccess out59.b).setI32((@:privateAccess out59.pos), survivalTier2);
            @:privateAccess out59.pos += 4;
        }
        var diffLayer2: Int = this.diffLayer;
        if (diffLayer2 >= 0 && diffLayer2 < 128) {
            var out60: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                (@:privateAccess out60.__expand(0));
            }
            var b26: hl.Bytes = (@:privateAccess out60.b);
            var pos26: Int = (@:privateAccess out60.pos);
            @:privateAccess out60.pos = pos26 + 1;
            b26[pos26] = diffLayer2;
        } else {
            var out61: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                (@:privateAccess out61.__expand(0));
            }
            var b27: hl.Bytes = (@:privateAccess out61.b);
            var pos27: Int = (@:privateAccess out61.pos);
            @:privateAccess out61.pos = pos27 + 1;
            b27[pos27] = 128;
            var out62: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out62.size) < (@:privateAccess out62.pos) + 4) {
                (@:privateAccess out62.__expand(0));
            }
            (@:privateAccess out62.b).setI32((@:privateAccess out62.pos), diffLayer2);
            @:privateAccess out62.pos += 4;
        }
        var var1057: Int = (this.isAlwaysUpdated ? 1 : 0);
        var out63: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out63.pos) == (@:privateAccess out63.size)) {
            (@:privateAccess out63.__expand(0));
        }
        var b28: hl.Bytes = (@:privateAccess out63.b);
        var pos28: Int = (@:privateAccess out63.pos);
        @:privateAccess out63.pos = pos28 + 1;
        b28[pos28] = var1057;
        var onScreenPadding2: Int = this.onScreenPadding;
        if (onScreenPadding2 >= 0 && onScreenPadding2 < 128) {
            var out64: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                (@:privateAccess out64.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out64.b);
            var pos29: Int = (@:privateAccess out64.pos);
            @:privateAccess out64.pos = pos29 + 1;
            b29[pos29] = onScreenPadding2;
        } else {
            var out65: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                (@:privateAccess out65.__expand(0));
            }
            var b30: hl.Bytes = (@:privateAccess out65.b);
            var pos30: Int = (@:privateAccess out65.pos);
            @:privateAccess out65.pos = pos30 + 1;
            b30[pos30] = 128;
            var out66: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out66.size) < (@:privateAccess out66.pos) + 4) {
                (@:privateAccess out66.__expand(0));
            }
            (@:privateAccess out66.b).setI32((@:privateAccess out66.pos), onScreenPadding2);
            @:privateAccess out66.pos += 4;
        }
        var bumpResistance2: Float = this.bumpResistance;
        var out67: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out67.size) < (@:privateAccess out67.pos) + 4) {
            (@:privateAccess out67.__expand(0));
        }
        if ((@:privateAccess out67.pos) & 3 == 0) {
            (@:privateAccess out67.b).setF32((@:privateAccess out67.pos), bumpResistance2);
        } else {
            var bytesAlignBuffer25: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer25.setF32(0, bumpResistance2);
            ((@:privateAccess out67.b)).blit((@:privateAccess out67.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out67.pos += 4;
        var baseWeight2: Float = this.baseWeight;
        var out68: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out68.size) < (@:privateAccess out68.pos) + 4) {
            (@:privateAccess out68.__expand(0));
        }
        if ((@:privateAccess out68.pos) & 3 == 0) {
            (@:privateAccess out68.b).setF32((@:privateAccess out68.pos), baseWeight2);
        } else {
            var bytesAlignBuffer26: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer26.setF32(0, baseWeight2);
            ((@:privateAccess out68.b)).blit((@:privateAccess out68.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out68.pos += 4;
        hxbit.enumSer.Macros.CollisionMode.doSerialize(__ctx, this.collisionMode);
        var var1152: Int = (this.hasEntityTouchChecks ? 1 : 0);
        var out69: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
            (@:privateAccess out69.__expand(0));
        }
        var b31: hl.Bytes = (@:privateAccess out69.b);
        var pos31: Int = (@:privateAccess out69.pos);
        @:privateAccess out69.pos = pos31 + 1;
        b31[pos31] = var1152;
        var affects2: Array<Dynamic> = this.affects;
        if (affects2 == null) {
            var out70: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                (@:privateAccess out70.__expand(0));
            }
            var b32: hl.Bytes = (@:privateAccess out70.b);
            var pos32: Int = (@:privateAccess out70.pos);
            @:privateAccess out70.pos = pos32 + 1;
            b32[pos32] = 0;
        } else {
            var var1172: Int = affects2.length + 1;
            if (var1172 >= 0 && var1172 < 128) {
                var out71: haxe.io.BytesBuffer;
                out71 = __ctx.out;
                if ((@:privateAccess out71.pos) == (@:privateAccess out71.size)) {
                    (@:privateAccess out71.__expand(0));
                }
                var b33: hl.Bytes;
                b33 = (@:privateAccess out71.b);
                var pos33: Int;
                pos33 = (@:privateAccess out71.pos);
                @:privateAccess out71.pos = pos33 + 1;
                b33[pos33] = var1172;
            } else {
                var out72: haxe.io.BytesBuffer;
                out72 = __ctx.out;
                if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                    (@:privateAccess out72.__expand(0));
                }
                var b34: hl.Bytes;
                b34 = (@:privateAccess out72.b);
                var pos34: Int;
                pos34 = (@:privateAccess out72.pos);
                @:privateAccess out72.pos = pos34 + 1;
                b34[pos34] = 128;
                var out73: haxe.io.BytesBuffer;
                out73 = __ctx.out;
                if ((@:privateAccess out73.size) < (@:privateAccess out73.pos) + 4) {
                    (@:privateAccess out73.__expand(0));
                }
                (@:privateAccess out73.b).setI32((@:privateAccess out73.pos), var1172);
                @:privateAccess out73.pos += 4;
            }
            for (var19 in affects2) {
                if (var19 == null) {
                    var out74: haxe.io.BytesBuffer;
                    out74 = __ctx.out;
                    if ((@:privateAccess out74.pos) == (@:privateAccess out74.size)) {
                        (@:privateAccess out74.__expand(0));
                    }
                    var b35: hl.Bytes;
                    b35 = (@:privateAccess out74.b);
                    var pos35: Int;
                    pos35 = (@:privateAccess out74.pos);
                    @:privateAccess out74.pos = pos35 + 1;
                    b35[pos35] = 0;
                } else {
                    var length2: Int;
                    length2 = var19.length;
                    var var1217: Int;
                    var1217 = var19.length + 1;
                    if (var1217 >= 0 && var1217 < 128) {
                        var out75: haxe.io.BytesBuffer;
                        out75 = __ctx.out;
                        if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                            (@:privateAccess out75.__expand(0));
                        }
                        var b36: hl.Bytes;
                        b36 = (@:privateAccess out75.b);
                        var pos36: Int;
                        pos36 = (@:privateAccess out75.pos);
                        @:privateAccess out75.pos = pos36 + 1;
                        b36[pos36] = var1217;
                    } else {
                        var out76: haxe.io.BytesBuffer;
                        out76 = __ctx.out;
                        if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                            (@:privateAccess out76.__expand(0));
                        }
                        var b37: hl.Bytes;
                        b37 = (@:privateAccess out76.b);
                        var pos37: Int;
                        pos37 = (@:privateAccess out76.pos);
                        @:privateAccess out76.pos = pos37 + 1;
                        b37[pos37] = 128;
                        var out77: haxe.io.BytesBuffer;
                        out77 = __ctx.out;
                        var pos38: Int;
                        pos38 = (@:privateAccess out77.pos);
                        if ((@:privateAccess out77.size) < (@:privateAccess out77.pos) + 4) {
                            (@:privateAccess out77.__expand(0));
                        }
                        var b38: hl.Bytes;
                        b38 = (@:privateAccess out77.b);
                        var pos39: Int;
                        pos39 = (@:privateAccess out77.pos);
                        b38.setI32((@:privateAccess out77.pos), var1217);
                        var pos40: Int;
                        pos40 = (@:privateAccess out77.pos);
                        @:privateAccess out77.pos += 4;
                    }
                    for (var23 in (cast var19 : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>)) {
                        if (var23 == null) {
                            var out78: haxe.io.BytesBuffer;
                            out78 = __ctx.out;
                            if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                (@:privateAccess out78.__expand(0));
                            }
                            var b39: hl.Bytes;
                            b39 = (@:privateAccess out78.b);
                            var pos41: Int;
                            pos41 = (@:privateAccess out78.pos);
                            @:privateAccess out78.pos = pos41 + 1;
                            b39[pos41] = 0;
                        } else {
                            var var1263: Int;
                            var1263 = 0 + 1;
                            if (0 + 1 >= 0 && 0 + 1 < 128) {
                                var out79: haxe.io.BytesBuffer;
                                out79 = __ctx.out;
                                if ((@:privateAccess out79.pos) == (@:privateAccess out79.size)) {
                                    (@:privateAccess out79.__expand(0));
                                }
                                var b40: hl.Bytes;
                                b40 = (@:privateAccess out79.b);
                                var pos42: Int;
                                pos42 = (@:privateAccess out79.pos);
                                @:privateAccess out79.pos = pos42 + 1;
                                b40[pos42] = var1263;
                            } else {
                                var out80: haxe.io.BytesBuffer;
                                out80 = __ctx.out;
                                if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                                    (@:privateAccess out80.__expand(0));
                                }
                                var b41: hl.Bytes;
                                b41 = (@:privateAccess out80.b);
                                var pos43: Int;
                                pos43 = (@:privateAccess out80.pos);
                                @:privateAccess out80.pos = pos43 + 1;
                                b41[pos43] = 128;
                                var out81: haxe.io.BytesBuffer;
                                out81 = __ctx.out;
                                var pos44: Int;
                                pos44 = (@:privateAccess out81.pos);
                                if ((@:privateAccess out81.size) < (@:privateAccess out81.pos) + 4) {
                                    (@:privateAccess out81.__expand(0));
                                }
                                var b42: hl.Bytes;
                                b42 = (@:privateAccess out81.b);
                                var pos45: Int;
                                pos45 = (@:privateAccess out81.pos);
                                b42.setI32((@:privateAccess out81.pos), var1263);
                                var pos46: Int;
                                pos46 = (@:privateAccess out81.pos);
                                @:privateAccess out81.pos += 4;
                            }
                            var a2: Int;
                            a2 = var23.a;
                            if (a2 >= 0 && a2 < 128) {
                                var out82: haxe.io.BytesBuffer;
                                out82 = __ctx.out;
                                if ((@:privateAccess out82.pos) == (@:privateAccess out82.size)) {
                                    (@:privateAccess out82.__expand(0));
                                }
                                var b43: hl.Bytes;
                                b43 = (@:privateAccess out82.b);
                                var pos47: Int;
                                pos47 = (@:privateAccess out82.pos);
                                @:privateAccess out82.pos = pos47 + 1;
                                b43[pos47] = a2;
                            } else {
                                var out83: haxe.io.BytesBuffer;
                                out83 = __ctx.out;
                                if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                                    (@:privateAccess out83.__expand(0));
                                }
                                var b44: hl.Bytes;
                                b44 = (@:privateAccess out83.b);
                                var pos48: Int;
                                pos48 = (@:privateAccess out83.pos);
                                @:privateAccess out83.pos = pos48 + 1;
                                b44[pos48] = 128;
                                var out84: haxe.io.BytesBuffer;
                                out84 = __ctx.out;
                                var pos49: Int;
                                pos49 = (@:privateAccess out84.pos);
                                if ((@:privateAccess out84.size) < (@:privateAccess out84.pos) + 4) {
                                    (@:privateAccess out84.__expand(0));
                                }
                                var b45: hl.Bytes;
                                b45 = (@:privateAccess out84.b);
                                var pos50: Int;
                                pos50 = (@:privateAccess out84.pos);
                                b45.setI32((@:privateAccess out84.pos), a2);
                                var pos51: Int;
                                pos51 = (@:privateAccess out84.pos);
                                @:privateAccess out84.pos += 4;
                            }
                            var t2: Float;
                            t2 = var23.t;
                            var out85: haxe.io.BytesBuffer;
                            out85 = __ctx.out;
                            var pos52: Int;
                            pos52 = (@:privateAccess out85.pos);
                            if ((@:privateAccess out85.size) < (@:privateAccess out85.pos) + 4) {
                                (@:privateAccess out85.__expand(0));
                            }
                            var pos53: Int;
                            pos53 = (@:privateAccess out85.pos);
                            if ((@:privateAccess out85.pos) & 3 == 0) {
                                (@:privateAccess out85.b).setF32((@:privateAccess out85.pos), t2);
                            } else {
                                var bytesAlignBuffer27: hl.Bytes;
                                bytesAlignBuffer27 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1340: Single;
                                var1340 = t2;
                                bytesAlignBuffer27.setF32(0, var1340);
                                ((@:privateAccess out85.b)).blit((@:privateAccess out85.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos54: Int;
                            pos54 = (@:privateAccess out85.pos);
                            var var1349: Int;
                            var1349 = (@:privateAccess out85.pos) + 4;
                            @:privateAccess out85.pos = var1349;
                            var uniqId2: Int;
                            uniqId2 = var23.uniqId;
                            if (uniqId2 >= 0 && uniqId2 < 128) {
                                var out86: haxe.io.BytesBuffer;
                                out86 = __ctx.out;
                                if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                                    (@:privateAccess out86.__expand(0));
                                }
                                var b46: hl.Bytes;
                                b46 = (@:privateAccess out86.b);
                                var pos55: Int;
                                pos55 = (@:privateAccess out86.pos);
                                @:privateAccess out86.pos = pos55 + 1;
                                b46[pos55] = uniqId2;
                            } else {
                                var out87: haxe.io.BytesBuffer;
                                out87 = __ctx.out;
                                if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                    (@:privateAccess out87.__expand(0));
                                }
                                var b47: hl.Bytes;
                                b47 = (@:privateAccess out87.b);
                                var pos56: Int;
                                pos56 = (@:privateAccess out87.pos);
                                @:privateAccess out87.pos = pos56 + 1;
                                b47[pos56] = 128;
                                var out88: haxe.io.BytesBuffer;
                                out88 = __ctx.out;
                                var pos57: Int;
                                pos57 = (@:privateAccess out88.pos);
                                if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                                    (@:privateAccess out88.__expand(0));
                                }
                                var b48: hl.Bytes;
                                b48 = (@:privateAccess out88.b);
                                var pos58: Int;
                                pos58 = (@:privateAccess out88.pos);
                                b48.setI32((@:privateAccess out88.pos), uniqId2);
                                var pos59: Int;
                                pos59 = (@:privateAccess out88.pos);
                                @:privateAccess out88.pos += 4;
                            }
                            var val2: Float;
                            val2 = var23.val;
                            var out89: haxe.io.BytesBuffer;
                            out89 = __ctx.out;
                            var pos60: Int;
                            pos60 = (@:privateAccess out89.pos);
                            if ((@:privateAccess out89.size) < (@:privateAccess out89.pos) + 4) {
                                (@:privateAccess out89.__expand(0));
                            }
                            var pos61: Int;
                            pos61 = (@:privateAccess out89.pos);
                            if ((@:privateAccess out89.pos) & 3 == 0) {
                                (@:privateAccess out89.b).setF32((@:privateAccess out89.pos), val2);
                            } else {
                                var bytesAlignBuffer28: hl.Bytes;
                                bytesAlignBuffer28 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                var var1398: Single;
                                var1398 = val2;
                                bytesAlignBuffer28.setF32(0, var1398);
                                ((@:privateAccess out89.b)).blit((@:privateAccess out89.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            var pos62: Int;
                            pos62 = (@:privateAccess out89.pos);
                            @:privateAccess out89.pos += 4;
                        }
                    }
                }
            }
        }
        var customStatuses2: Array<String> = cast this.customStatuses;
        if (customStatuses2 == null) {
            var out90: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                (@:privateAccess out90.__expand(0));
            }
            var b49: hl.Bytes = (@:privateAccess out90.b);
            var pos63: Int = (@:privateAccess out90.pos);
            @:privateAccess out90.pos = pos63 + 1;
            b49[pos63] = 0;
        } else {
            var var1420: Int = customStatuses2.length + 1;
            if (var1420 >= 0 && var1420 < 128) {
                var out91: haxe.io.BytesBuffer;
                out91 = __ctx.out;
                if ((@:privateAccess out91.pos) == (@:privateAccess out91.size)) {
                    (@:privateAccess out91.__expand(0));
                }
                var b50: hl.Bytes;
                b50 = (@:privateAccess out91.b);
                var pos64: Int;
                pos64 = (@:privateAccess out91.pos);
                @:privateAccess out91.pos = pos64 + 1;
                b50[pos64] = var1420;
            } else {
                var out92: haxe.io.BytesBuffer;
                out92 = __ctx.out;
                if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                    (@:privateAccess out92.__expand(0));
                }
                var b51: hl.Bytes;
                b51 = (@:privateAccess out92.b);
                var pos65: Int;
                pos65 = (@:privateAccess out92.pos);
                @:privateAccess out92.pos = pos65 + 1;
                b51[pos65] = 128;
                var out93: haxe.io.BytesBuffer;
                out93 = __ctx.out;
                if ((@:privateAccess out93.size) < (@:privateAccess out93.pos) + 4) {
                    (@:privateAccess out93.__expand(0));
                }
                (@:privateAccess out93.b).setI32((@:privateAccess out93.pos), var1420);
                @:privateAccess out93.pos += 4;
            }
            for (var26 in customStatuses2) {
                if (var26 == null) {
                    var out94: haxe.io.BytesBuffer;
                    out94 = __ctx.out;
                    if ((@:privateAccess out94.pos) == (@:privateAccess out94.size)) {
                        (@:privateAccess out94.__expand(0));
                    }
                    var b52: hl.Bytes;
                    b52 = (@:privateAccess out94.b);
                    var pos66: Int;
                    pos66 = (@:privateAccess out94.pos);
                    @:privateAccess out94.pos = pos66 + 1;
                    b52[pos66] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(var26, null);
                    var length3: Int;
                    length3 = ofString2.length;
                    var var1467: Int;
                    var1467 = ofString2.length + 1;
                    if (var1467 >= 0 && var1467 < 128) {
                        var out95: haxe.io.BytesBuffer;
                        out95 = __ctx.out;
                        if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                            (@:privateAccess out95.__expand(0));
                        }
                        var b53: hl.Bytes;
                        b53 = (@:privateAccess out95.b);
                        var pos67: Int;
                        pos67 = (@:privateAccess out95.pos);
                        @:privateAccess out95.pos = pos67 + 1;
                        b53[pos67] = var1467;
                    } else {
                        var out96: haxe.io.BytesBuffer;
                        out96 = __ctx.out;
                        if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                            (@:privateAccess out96.__expand(0));
                        }
                        var b54: hl.Bytes;
                        b54 = (@:privateAccess out96.b);
                        var pos68: Int;
                        pos68 = (@:privateAccess out96.pos);
                        @:privateAccess out96.pos = pos68 + 1;
                        b54[pos68] = 128;
                        var out97: haxe.io.BytesBuffer;
                        out97 = __ctx.out;
                        var pos69: Int;
                        pos69 = (@:privateAccess out97.pos);
                        if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
                            (@:privateAccess out97.__expand(0));
                        }
                        var b55: hl.Bytes;
                        b55 = (@:privateAccess out97.b);
                        var pos70: Int;
                        pos70 = (@:privateAccess out97.pos);
                        b55.setI32((@:privateAccess out97.pos), var1467);
                        var pos71: Int;
                        pos71 = (@:privateAccess out97.pos);
                        @:privateAccess out97.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
        }
        var affectResists2: Array<Float> = this.affectResists;
        if (affectResists2 == null) {
            var out98: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                (@:privateAccess out98.__expand(0));
            }
            var b56: hl.Bytes = (@:privateAccess out98.b);
            var pos72: Int = (@:privateAccess out98.pos);
            @:privateAccess out98.pos = pos72 + 1;
            b56[pos72] = 0;
        } else {
            var var1513: Int = affectResists2.length + 1;
            if (var1513 >= 0 && var1513 < 128) {
                var out99: haxe.io.BytesBuffer;
                out99 = __ctx.out;
                if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                    (@:privateAccess out99.__expand(0));
                }
                var b57: hl.Bytes;
                b57 = (@:privateAccess out99.b);
                var pos73: Int;
                pos73 = (@:privateAccess out99.pos);
                @:privateAccess out99.pos = pos73 + 1;
                b57[pos73] = var1513;
            } else {
                var out100: haxe.io.BytesBuffer;
                out100 = __ctx.out;
                if ((@:privateAccess out100.pos) == (@:privateAccess out100.size)) {
                    (@:privateAccess out100.__expand(0));
                }
                var b58: hl.Bytes;
                b58 = (@:privateAccess out100.b);
                var pos74: Int;
                pos74 = (@:privateAccess out100.pos);
                @:privateAccess out100.pos = pos74 + 1;
                b58[pos74] = 128;
                var out101: haxe.io.BytesBuffer;
                out101 = __ctx.out;
                if ((@:privateAccess out101.size) < (@:privateAccess out101.pos) + 4) {
                    (@:privateAccess out101.__expand(0));
                }
                (@:privateAccess out101.b).setI32((@:privateAccess out101.pos), var1513);
                @:privateAccess out101.pos += 4;
            }
            for (var1547 in affectResists2) {
                var out102: haxe.io.BytesBuffer;
                out102 = __ctx.out;
                var pos75: Int;
                pos75 = (@:privateAccess out102.pos);
                if ((@:privateAccess out102.size) < (@:privateAccess out102.pos) + 4) {
                    (@:privateAccess out102.__expand(0));
                }
                var pos76: Int;
                pos76 = (@:privateAccess out102.pos);
                if ((@:privateAccess out102.pos) & 3 == 0) {
                    (@:privateAccess out102.b).setF32((@:privateAccess out102.pos), var1547);
                } else {
                    var bytesAlignBuffer29: hl.Bytes;
                    bytesAlignBuffer29 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    var var1567: Single;
                    var1567 = var1547;
                    bytesAlignBuffer29.setF32(0, var1567);
                    ((@:privateAccess out102.b)).blit((@:privateAccess out102.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                var pos77: Int;
                pos77 = (@:privateAccess out102.pos);
                @:privateAccess out102.pos += 4;
            }
        }
        var ignoreCeilingUntil2: Int = this.ignoreCeilingUntil;
        if (ignoreCeilingUntil2 >= 0 && ignoreCeilingUntil2 < 128) {
            var out103: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                (@:privateAccess out103.__expand(0));
            }
            var b59: hl.Bytes = (@:privateAccess out103.b);
            var pos78: Int = (@:privateAccess out103.pos);
            @:privateAccess out103.pos = pos78 + 1;
            b59[pos78] = ignoreCeilingUntil2;
        } else {
            var out104: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                (@:privateAccess out104.__expand(0));
            }
            var b60: hl.Bytes = (@:privateAccess out104.b);
            var pos79: Int = (@:privateAccess out104.pos);
            @:privateAccess out104.pos = pos79 + 1;
            b60[pos79] = 128;
            var out105: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out105.size) < (@:privateAccess out105.pos) + 4) {
                (@:privateAccess out105.__expand(0));
            }
            (@:privateAccess out105.b).setI32((@:privateAccess out105.pos), ignoreCeilingUntil2);
            @:privateAccess out105.pos += 4;
        }
        var var1609: Int = (this.ignoreOnTouchCeilYr ? 1 : 0);
        var out106: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
            (@:privateAccess out106.__expand(0));
        }
        var b61: hl.Bytes = (@:privateAccess out106.b);
        var pos80: Int = (@:privateAccess out106.pos);
        @:privateAccess out106.pos = pos80 + 1;
        b61[pos80] = var1609;
        var v: { var cx: Int; var untilY: Int; } = this.ignoreGround;
        if (v == null) {
            var out107: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                (@:privateAccess out107.__expand(0));
            }
            var b62: hl.Bytes = (@:privateAccess out107.b);
            var pos81: Int = (@:privateAccess out107.pos);
            @:privateAccess out107.pos = pos81 + 1;
            b62[pos81] = 0;
        } else {
            var fbits: Int = 0;
            var var1628: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out108: haxe.io.BytesBuffer;
                out108 = __ctx.out;
                if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                    (@:privateAccess out108.__expand(0));
                }
                var b63: hl.Bytes;
                b63 = (@:privateAccess out108.b);
                var pos82: Int;
                pos82 = (@:privateAccess out108.pos);
                @:privateAccess out108.pos = pos82 + 1;
                b63[pos82] = var1628;
            } else {
                var out109: haxe.io.BytesBuffer;
                out109 = __ctx.out;
                if ((@:privateAccess out109.pos) == (@:privateAccess out109.size)) {
                    (@:privateAccess out109.__expand(0));
                }
                var b64: hl.Bytes;
                b64 = (@:privateAccess out109.b);
                var pos83: Int;
                pos83 = (@:privateAccess out109.pos);
                @:privateAccess out109.pos = pos83 + 1;
                b64[pos83] = 128;
                var out110: haxe.io.BytesBuffer;
                out110 = __ctx.out;
                if ((@:privateAccess out110.size) < (@:privateAccess out110.pos) + 4) {
                    (@:privateAccess out110.__expand(0));
                }
                (@:privateAccess out110.b).setI32((@:privateAccess out110.pos), var1628);
                @:privateAccess out110.pos += 4;
            }
            var vCx: Int = v.cx;
            if (vCx >= 0 && vCx < 128) {
                var out111: haxe.io.BytesBuffer;
                out111 = __ctx.out;
                if ((@:privateAccess out111.pos) == (@:privateAccess out111.size)) {
                    (@:privateAccess out111.__expand(0));
                }
                var b65: hl.Bytes;
                b65 = (@:privateAccess out111.b);
                var pos84: Int;
                pos84 = (@:privateAccess out111.pos);
                @:privateAccess out111.pos = pos84 + 1;
                b65[pos84] = vCx;
            } else {
                var out112: haxe.io.BytesBuffer;
                out112 = __ctx.out;
                if ((@:privateAccess out112.pos) == (@:privateAccess out112.size)) {
                    (@:privateAccess out112.__expand(0));
                }
                var b66: hl.Bytes;
                b66 = (@:privateAccess out112.b);
                var pos85: Int;
                pos85 = (@:privateAccess out112.pos);
                @:privateAccess out112.pos = pos85 + 1;
                b66[pos85] = 128;
                var out113: haxe.io.BytesBuffer;
                out113 = __ctx.out;
                if ((@:privateAccess out113.size) < (@:privateAccess out113.pos) + 4) {
                    (@:privateAccess out113.__expand(0));
                }
                (@:privateAccess out113.b).setI32((@:privateAccess out113.pos), vCx);
                @:privateAccess out113.pos += 4;
            }
            var vUntilY: Int = v.untilY;
            if (vUntilY >= 0 && vUntilY < 128) {
                var out114: haxe.io.BytesBuffer;
                out114 = __ctx.out;
                if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                    (@:privateAccess out114.__expand(0));
                }
                var b67: hl.Bytes;
                b67 = (@:privateAccess out114.b);
                var pos86: Int;
                pos86 = (@:privateAccess out114.pos);
                @:privateAccess out114.pos = pos86 + 1;
                b67[pos86] = vUntilY;
            } else {
                var out115: haxe.io.BytesBuffer;
                out115 = __ctx.out;
                if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                    (@:privateAccess out115.__expand(0));
                }
                var b68: hl.Bytes;
                b68 = (@:privateAccess out115.b);
                var pos87: Int;
                pos87 = (@:privateAccess out115.pos);
                @:privateAccess out115.pos = pos87 + 1;
                b68[pos87] = 128;
                var out116: haxe.io.BytesBuffer;
                out116 = __ctx.out;
                if ((@:privateAccess out116.size) < (@:privateAccess out116.pos) + 4) {
                    (@:privateAccess out116.__expand(0));
                }
                (@:privateAccess out116.b).setI32((@:privateAccess out116.pos), vUntilY);
                @:privateAccess out116.pos += 4;
            }
        }
        var fallStartY2: Float = this.fallStartY;
        var out117: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out117.size) < (@:privateAccess out117.pos) + 4) {
            (@:privateAccess out117.__expand(0));
        }
        if ((@:privateAccess out117.pos) & 3 == 0) {
            (@:privateAccess out117.b).setF32((@:privateAccess out117.pos), fallStartY2);
        } else {
            var bytesAlignBuffer30: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer30.setF32(0, fallStartY2);
            ((@:privateAccess out117.b)).blit((@:privateAccess out117.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out117.pos += 4;
        var activationPriority2: Float = this.activationPriority;
        var out118: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out118.size) < (@:privateAccess out118.pos) + 4) {
            (@:privateAccess out118.__expand(0));
        }
        if ((@:privateAccess out118.pos) & 3 == 0) {
            (@:privateAccess out118.b).setF32((@:privateAccess out118.pos), activationPriority2);
        } else {
            var bytesAlignBuffer31: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer31.setF32(0, activationPriority2);
            ((@:privateAccess out118.b)).blit((@:privateAccess out118.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out118.pos += 4;
        var var1776: Int = (this.needsLongPress ? 1 : 0);
        var out119: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
            (@:privateAccess out119.__expand(0));
        }
        var b69: hl.Bytes = (@:privateAccess out119.b);
        var pos88: Int = (@:privateAccess out119.pos);
        @:privateAccess out119.pos = pos88 + 1;
        b69[pos88] = var1776;
        var frameCountThresholdForOutOfGame2: Int = this.frameCountThresholdForOutOfGame;
        if (frameCountThresholdForOutOfGame2 >= 0 && frameCountThresholdForOutOfGame2 < 128) {
            var out120: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out120.pos) == (@:privateAccess out120.size)) {
                (@:privateAccess out120.__expand(0));
            }
            var b70: hl.Bytes = (@:privateAccess out120.b);
            var pos89: Int = (@:privateAccess out120.pos);
            @:privateAccess out120.pos = pos89 + 1;
            b70[pos89] = frameCountThresholdForOutOfGame2;
        } else {
            var out121: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                (@:privateAccess out121.__expand(0));
            }
            var b71: hl.Bytes = (@:privateAccess out121.b);
            var pos90: Int = (@:privateAccess out121.pos);
            @:privateAccess out121.pos = pos90 + 1;
            b71[pos90] = 128;
            var out122: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out122.size) < (@:privateAccess out122.pos) + 4) {
                (@:privateAccess out122.__expand(0));
            }
            (@:privateAccess out122.b).setI32((@:privateAccess out122.pos), frameCountThresholdForOutOfGame2);
            @:privateAccess out122.pos += 4;
        }
        var gravity2: Float = this.gravity;
        var out123: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
            (@:privateAccess out123.__expand(0));
        }
        if ((@:privateAccess out123.pos) & 3 == 0) {
            (@:privateAccess out123.b).setF32((@:privateAccess out123.pos), gravity2);
        } else {
            var bytesAlignBuffer32: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer32.setF32(0, gravity2);
            ((@:privateAccess out123.b)).blit((@:privateAccess out123.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out123.pos += 4;
        var var1844: Int = (this.hasGravity ? 1 : 0);
        var out124: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
            (@:privateAccess out124.__expand(0));
        }
        var b72: hl.Bytes = (@:privateAccess out124.b);
        var pos91: Int = (@:privateAccess out124.pos);
        @:privateAccess out124.pos = pos91 + 1;
        b72[pos91] = var1844;
        var lastRoomId2: Int = this.lastRoomId;
        if (lastRoomId2 >= 0 && lastRoomId2 < 128) {
            var out125: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                (@:privateAccess out125.__expand(0));
            }
            var b73: hl.Bytes = (@:privateAccess out125.b);
            var pos92: Int = (@:privateAccess out125.pos);
            @:privateAccess out125.pos = pos92 + 1;
            b73[pos92] = lastRoomId2;
        } else {
            var out126: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out126.pos) == (@:privateAccess out126.size)) {
                (@:privateAccess out126.__expand(0));
            }
            var b74: hl.Bytes = (@:privateAccess out126.b);
            var pos93: Int = (@:privateAccess out126.pos);
            @:privateAccess out126.pos = pos93 + 1;
            b74[pos93] = 128;
            var out127: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out127.size) < (@:privateAccess out127.pos) + 4) {
                (@:privateAccess out127.__expand(0));
            }
            (@:privateAccess out127.b).setI32((@:privateAccess out127.pos), lastRoomId2);
            @:privateAccess out127.pos += 4;
        }
        var diminishingReturns2: Array<Int> = this.diminishingReturns;
        if (diminishingReturns2 == null) {
            var out128: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                (@:privateAccess out128.__expand(0));
            }
            var b75: hl.Bytes = (@:privateAccess out128.b);
            var pos94: Int = (@:privateAccess out128.pos);
            @:privateAccess out128.pos = pos94 + 1;
            b75[pos94] = 0;
        } else {
            var var1895: Int = diminishingReturns2.length + 1;
            if (var1895 >= 0 && var1895 < 128) {
                var out129: haxe.io.BytesBuffer;
                out129 = __ctx.out;
                if ((@:privateAccess out129.pos) == (@:privateAccess out129.size)) {
                    (@:privateAccess out129.__expand(0));
                }
                var b76: hl.Bytes;
                b76 = (@:privateAccess out129.b);
                var pos95: Int;
                pos95 = (@:privateAccess out129.pos);
                @:privateAccess out129.pos = pos95 + 1;
                b76[pos95] = var1895;
            } else {
                var out130: haxe.io.BytesBuffer;
                out130 = __ctx.out;
                if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                    (@:privateAccess out130.__expand(0));
                }
                var b77: hl.Bytes;
                b77 = (@:privateAccess out130.b);
                var pos96: Int;
                pos96 = (@:privateAccess out130.pos);
                @:privateAccess out130.pos = pos96 + 1;
                b77[pos96] = 128;
                var out131: haxe.io.BytesBuffer;
                out131 = __ctx.out;
                if ((@:privateAccess out131.size) < (@:privateAccess out131.pos) + 4) {
                    (@:privateAccess out131.__expand(0));
                }
                (@:privateAccess out131.b).setI32((@:privateAccess out131.pos), var1895);
                @:privateAccess out131.pos += 4;
            }
            for (var1929 in diminishingReturns2) {
                if (var1929 >= 0 && var1929 < 128) {
                    var out132: haxe.io.BytesBuffer;
                    out132 = __ctx.out;
                    if ((@:privateAccess out132.pos) == (@:privateAccess out132.size)) {
                        (@:privateAccess out132.__expand(0));
                    }
                    var b78: hl.Bytes;
                    b78 = (@:privateAccess out132.b);
                    var pos97: Int;
                    pos97 = (@:privateAccess out132.pos);
                    @:privateAccess out132.pos = pos97 + 1;
                    b78[pos97] = var1929;
                } else {
                    var out133: haxe.io.BytesBuffer;
                    out133 = __ctx.out;
                    if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                        (@:privateAccess out133.__expand(0));
                    }
                    var b79: hl.Bytes;
                    b79 = (@:privateAccess out133.b);
                    var pos98: Int;
                    pos98 = (@:privateAccess out133.pos);
                    @:privateAccess out133.pos = pos98 + 1;
                    b79[pos98] = 128;
                    var out134: haxe.io.BytesBuffer;
                    out134 = __ctx.out;
                    var pos99: Int;
                    pos99 = (@:privateAccess out134.pos);
                    if ((@:privateAccess out134.size) < (@:privateAccess out134.pos) + 4) {
                        (@:privateAccess out134.__expand(0));
                    }
                    var b80: hl.Bytes;
                    b80 = (@:privateAccess out134.b);
                    var pos100: Int;
                    pos100 = (@:privateAccess out134.pos);
                    b80.setI32((@:privateAccess out134.pos), var1929);
                    var pos101: Int;
                    pos101 = (@:privateAccess out134.pos);
                    @:privateAccess out134.pos += 4;
                }
            }
        }
        var diminishingReturnsTimers2: Array<Float> = this.diminishingReturnsTimers;
        if (diminishingReturnsTimers2 == null) {
            var out135: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out135.pos) == (@:privateAccess out135.size)) {
                (@:privateAccess out135.__expand(0));
            }
            var b81: hl.Bytes = (@:privateAccess out135.b);
            var pos102: Int = (@:privateAccess out135.pos);
            @:privateAccess out135.pos = pos102 + 1;
            b81[pos102] = 0;
        } else {
            var var1975: Int = diminishingReturnsTimers2.length + 1;
            if (var1975 >= 0 && var1975 < 128) {
                var out136: haxe.io.BytesBuffer;
                out136 = __ctx.out;
                if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                    (@:privateAccess out136.__expand(0));
                }
                var b82: hl.Bytes;
                b82 = (@:privateAccess out136.b);
                var pos103: Int;
                pos103 = (@:privateAccess out136.pos);
                @:privateAccess out136.pos = pos103 + 1;
                b82[pos103] = var1975;
            } else {
                var out137: haxe.io.BytesBuffer;
                out137 = __ctx.out;
                if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                    (@:privateAccess out137.__expand(0));
                }
                var b83: hl.Bytes;
                b83 = (@:privateAccess out137.b);
                var pos104: Int;
                pos104 = (@:privateAccess out137.pos);
                @:privateAccess out137.pos = pos104 + 1;
                b83[pos104] = 128;
                var out138: haxe.io.BytesBuffer;
                out138 = __ctx.out;
                if ((@:privateAccess out138.size) < (@:privateAccess out138.pos) + 4) {
                    (@:privateAccess out138.__expand(0));
                }
                (@:privateAccess out138.b).setI32((@:privateAccess out138.pos), var1975);
                @:privateAccess out138.pos += 4;
            }
            for (var2009 in diminishingReturnsTimers2) {
                var out139: haxe.io.BytesBuffer;
                out139 = __ctx.out;
                var pos105: Int;
                pos105 = (@:privateAccess out139.pos);
                if ((@:privateAccess out139.size) < (@:privateAccess out139.pos) + 4) {
                    (@:privateAccess out139.__expand(0));
                }
                var pos106: Int;
                pos106 = (@:privateAccess out139.pos);
                if ((@:privateAccess out139.pos) & 3 == 0) {
                    (@:privateAccess out139.b).setF32((@:privateAccess out139.pos), var2009);
                } else {
                    var bytesAlignBuffer33: hl.Bytes;
                    bytesAlignBuffer33 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                    var var2029: Single;
                    var2029 = var2009;
                    bytesAlignBuffer33.setF32(0, var2029);
                    ((@:privateAccess out139.b)).blit((@:privateAccess out139.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                }
                var pos107: Int;
                pos107 = (@:privateAccess out139.pos);
                @:privateAccess out139.pos += 4;
            }
        }
        var var2040: Int = (this.isObstructingTrap ? 1 : 0);
        var out140: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
            (@:privateAccess out140.__expand(0));
        }
        var b84: hl.Bytes = (@:privateAccess out140.b);
        var pos108: Int = (@:privateAccess out140.pos);
        @:privateAccess out140.pos = pos108 + 1;
        b84[pos108] = var2040;
        var receivedAffixes2: Array<{ var k: String; var t: Float; }> = cast this.receivedAffixes;
        if (receivedAffixes2 == null) {
            var out141: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out141.pos) == (@:privateAccess out141.size)) {
                (@:privateAccess out141.__expand(0));
            }
            var b85: hl.Bytes = (@:privateAccess out141.b);
            var pos109: Int = (@:privateAccess out141.pos);
            @:privateAccess out141.pos = pos109 + 1;
            b85[pos109] = 0;
        } else {
            var var2061: Int = receivedAffixes2.length + 1;
            if (var2061 >= 0 && var2061 < 128) {
                var out142: haxe.io.BytesBuffer;
                out142 = __ctx.out;
                if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                    (@:privateAccess out142.__expand(0));
                }
                var b86: hl.Bytes;
                b86 = (@:privateAccess out142.b);
                var pos110: Int;
                pos110 = (@:privateAccess out142.pos);
                @:privateAccess out142.pos = pos110 + 1;
                b86[pos110] = var2061;
            } else {
                var out143: haxe.io.BytesBuffer;
                out143 = __ctx.out;
                if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                    (@:privateAccess out143.__expand(0));
                }
                var b87: hl.Bytes;
                b87 = (@:privateAccess out143.b);
                var pos111: Int;
                pos111 = (@:privateAccess out143.pos);
                @:privateAccess out143.pos = pos111 + 1;
                b87[pos111] = 128;
                var out144: haxe.io.BytesBuffer;
                out144 = __ctx.out;
                if ((@:privateAccess out144.size) < (@:privateAccess out144.pos) + 4) {
                    (@:privateAccess out144.__expand(0));
                }
                (@:privateAccess out144.b).setI32((@:privateAccess out144.pos), var2061);
                @:privateAccess out144.pos += 4;
            }
            for (var32 in receivedAffixes2) {
                if (var32 == null) {
                    var out145: haxe.io.BytesBuffer;
                    out145 = __ctx.out;
                    if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                        (@:privateAccess out145.__expand(0));
                    }
                    var b88: hl.Bytes;
                    b88 = (@:privateAccess out145.b);
                    var pos112: Int;
                    pos112 = (@:privateAccess out145.pos);
                    @:privateAccess out145.pos = pos112 + 1;
                    b88[pos112] = 0;
                } else {
                    var var2106: Int;
                    var2106 = 0;
                    if (var32.k != null) {
                        var2106 = var2106 | 1;
                    }
                    var var2111: Int;
                    var2111 = var2106 + 1;
                    if (var2106 + 1 >= 0 && var2106 + 1 < 128) {
                        var out146: haxe.io.BytesBuffer;
                        out146 = __ctx.out;
                        if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                            (@:privateAccess out146.__expand(0));
                        }
                        var b89: hl.Bytes;
                        b89 = (@:privateAccess out146.b);
                        var pos113: Int;
                        pos113 = (@:privateAccess out146.pos);
                        @:privateAccess out146.pos = pos113 + 1;
                        b89[pos113] = var2111;
                    } else {
                        var out147: haxe.io.BytesBuffer;
                        out147 = __ctx.out;
                        if ((@:privateAccess out147.pos) == (@:privateAccess out147.size)) {
                            (@:privateAccess out147.__expand(0));
                        }
                        var b90: hl.Bytes;
                        b90 = (@:privateAccess out147.b);
                        var pos114: Int;
                        pos114 = (@:privateAccess out147.pos);
                        @:privateAccess out147.pos = pos114 + 1;
                        b90[pos114] = 128;
                        var out148: haxe.io.BytesBuffer;
                        out148 = __ctx.out;
                        var pos115: Int;
                        pos115 = (@:privateAccess out148.pos);
                        if ((@:privateAccess out148.size) < (@:privateAccess out148.pos) + 4) {
                            (@:privateAccess out148.__expand(0));
                        }
                        var b91: hl.Bytes;
                        b91 = (@:privateAccess out148.b);
                        var pos116: Int;
                        pos116 = (@:privateAccess out148.pos);
                        b91.setI32((@:privateAccess out148.pos), var2111);
                        var pos117: Int;
                        pos117 = (@:privateAccess out148.pos);
                        @:privateAccess out148.pos += 4;
                    }
                    if (var2106 & 1 != 0) {
                        var k2: String;
                        k2 = var32.k;
                        if (k2 == null) {
                            var out149: haxe.io.BytesBuffer;
                            out149 = __ctx.out;
                            if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                                (@:privateAccess out149.__expand(0));
                            }
                            var b92: hl.Bytes;
                            b92 = (@:privateAccess out149.b);
                            var pos118: Int;
                            pos118 = (@:privateAccess out149.pos);
                            @:privateAccess out149.pos = pos118 + 1;
                            b92[pos118] = 0;
                        } else {
                            var ofString3: haxe.io.Bytes;
                            ofString3 = haxe.io.Bytes.ofString(k2, null);
                            var length4: Int;
                            length4 = ofString3.length;
                            var var2159: Int;
                            var2159 = ofString3.length + 1;
                            if (var2159 >= 0 && var2159 < 128) {
                                var out150: haxe.io.BytesBuffer;
                                out150 = __ctx.out;
                                if ((@:privateAccess out150.pos) == (@:privateAccess out150.size)) {
                                    (@:privateAccess out150.__expand(0));
                                }
                                var b93: hl.Bytes;
                                b93 = (@:privateAccess out150.b);
                                var pos119: Int;
                                pos119 = (@:privateAccess out150.pos);
                                @:privateAccess out150.pos = pos119 + 1;
                                b93[pos119] = var2159;
                            } else {
                                var out151: haxe.io.BytesBuffer;
                                out151 = __ctx.out;
                                if ((@:privateAccess out151.pos) == (@:privateAccess out151.size)) {
                                    (@:privateAccess out151.__expand(0));
                                }
                                var b94: hl.Bytes;
                                b94 = (@:privateAccess out151.b);
                                var pos120: Int;
                                pos120 = (@:privateAccess out151.pos);
                                @:privateAccess out151.pos = pos120 + 1;
                                b94[pos120] = 128;
                                var out152: haxe.io.BytesBuffer;
                                out152 = __ctx.out;
                                var pos121: Int;
                                pos121 = (@:privateAccess out152.pos);
                                if ((@:privateAccess out152.size) < (@:privateAccess out152.pos) + 4) {
                                    (@:privateAccess out152.__expand(0));
                                }
                                var b95: hl.Bytes;
                                b95 = (@:privateAccess out152.b);
                                var pos122: Int;
                                pos122 = (@:privateAccess out152.pos);
                                b95.setI32((@:privateAccess out152.pos), var2159);
                                var pos123: Int;
                                pos123 = (@:privateAccess out152.pos);
                                @:privateAccess out152.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                        }
                    }
                    var t3: Float;
                    t3 = var32.t;
                    var out153: haxe.io.BytesBuffer;
                    out153 = __ctx.out;
                    var pos124: Int;
                    pos124 = (@:privateAccess out153.pos);
                    if ((@:privateAccess out153.size) < (@:privateAccess out153.pos) + 4) {
                        (@:privateAccess out153.__expand(0));
                    }
                    var pos125: Int;
                    pos125 = (@:privateAccess out153.pos);
                    if ((@:privateAccess out153.pos) & 3 == 0) {
                        (@:privateAccess out153.b).setF32((@:privateAccess out153.pos), t3);
                    } else {
                        var bytesAlignBuffer34: hl.Bytes;
                        bytesAlignBuffer34 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        var var2211: Single;
                        var2211 = t3;
                        bytesAlignBuffer34.setF32(0, var2211);
                        ((@:privateAccess out153.b)).blit((@:privateAccess out153.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    var pos126: Int;
                    pos126 = (@:privateAccess out153.pos);
                    @:privateAccess out153.pos += 4;
                }
            }
        }
        __ctx.addKnownRef(this.lastHitHero);
        __ctx.addKnownRef(this.lastStablePt);
        var lastWaterY2: Float = this.lastWaterY;
        var out154: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out154.size) < (@:privateAccess out154.pos) + 4) {
            (@:privateAccess out154.__expand(0));
        }
        if ((@:privateAccess out154.pos) & 3 == 0) {
            (@:privateAccess out154.b).setF32((@:privateAccess out154.pos), lastWaterY2);
        } else {
            var bytesAlignBuffer35: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer35.setF32(0, lastWaterY2);
            ((@:privateAccess out154.b)).blit((@:privateAccess out154.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out154.pos += 4;
        __ctx.addKnownRef(this._team);
        var var2252: Int = (this._targetable ? 1 : 0);
        var out155: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out155.pos) == (@:privateAccess out155.size)) {
            (@:privateAccess out155.__expand(0));
        }
        var b96: hl.Bytes = (@:privateAccess out155.b);
        var pos127: Int = (@:privateAccess out155.pos);
        @:privateAccess out155.pos = pos127 + 1;
        b96[pos127] = var2252;
        var var2262: Int = (this.ignoreDetection ? 1 : 0);
        var out156: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out156.pos) == (@:privateAccess out156.size)) {
            (@:privateAccess out156.__expand(0));
        }
        var b97: hl.Bytes = (@:privateAccess out156.b);
        var pos128: Int = (@:privateAccess out156.pos);
        @:privateAccess out156.pos = pos128 + 1;
        b97[pos128] = var2262;
        var var2272: Int = (this.ignoreSlopes ? 1 : 0);
        var out157: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out157.pos) == (@:privateAccess out157.size)) {
            (@:privateAccess out157.__expand(0));
        }
        var b98: hl.Bytes = (@:privateAccess out157.b);
        var pos129: Int = (@:privateAccess out157.pos);
        @:privateAccess out157.pos = pos129 + 1;
        b98[pos129] = var2272;
        var colLayer2: Int = this.colLayer;
        if (colLayer2 >= 0 && colLayer2 < 128) {
            var out158: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out158.pos) == (@:privateAccess out158.size)) {
                (@:privateAccess out158.__expand(0));
            }
            var b99: hl.Bytes = (@:privateAccess out158.b);
            var pos130: Int = (@:privateAccess out158.pos);
            @:privateAccess out158.pos = pos130 + 1;
            b99[pos130] = colLayer2;
        } else {
            var out159: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out159.pos) == (@:privateAccess out159.size)) {
                (@:privateAccess out159.__expand(0));
            }
            var b100: hl.Bytes = (@:privateAccess out159.b);
            var pos131: Int = (@:privateAccess out159.pos);
            @:privateAccess out159.pos = pos131 + 1;
            b100[pos131] = 128;
            var out160: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out160.size) < (@:privateAccess out160.pos) + 4) {
                (@:privateAccess out160.__expand(0));
            }
            (@:privateAccess out160.b).setI32((@:privateAccess out160.pos), colLayer2);
            @:privateAccess out160.pos += 4;
        }
        var var2313: Int = (this.isFreeze ? 1 : 0);
        var out161: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out161.pos) == (@:privateAccess out161.size)) {
            (@:privateAccess out161.__expand(0));
        }
        var b101: hl.Bytes = (@:privateAccess out161.b);
        var pos132: Int = (@:privateAccess out161.pos);
        @:privateAccess out161.pos = pos132 + 1;
        b101[pos132] = var2313;
        var var2323: Int = (this.hasRepelling ? 1 : 0);
        var out162: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out162.pos) == (@:privateAccess out162.size)) {
            (@:privateAccess out162.__expand(0));
        }
        var b102: hl.Bytes = (@:privateAccess out162.b);
        var pos133: Int = (@:privateAccess out162.pos);
        @:privateAccess out162.pos = pos133 + 1;
        b102[pos133] = var2323;
        __ctx.addKnownRef(this.parent);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("cd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Cooldown"));
        schema.fieldsNames.push("lastUniqId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("_level");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.fieldsNames.push("cx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("xr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("yr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bdx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bdy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("maxStep");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("recoilX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("hitDistort");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sprScaleX");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sprScaleY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("sprAlpha");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("invisibilityAlpha");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frict");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tempFrict");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bumpFrict");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tempBumpFrict");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("gravityFrict");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("circularRepel");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("radius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("useRectHitbox");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("life");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("maxLife");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bonusLife");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("dmgSoftCapMin");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("dmgSoftCapMax");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("visible");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("detectsWater");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dontStopBullets");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("powerDistMul");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tacticTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("brutalityTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("survivalTier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("diffLayer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isAlwaysUpdated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("onScreenPadding");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("bumpResistance");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("baseWeight");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("collisionMode");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("CollisionMode"));
        schema.fieldsNames.push("hasEntityTouchChecks");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("affects");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var8: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(4);
        var8[0] = cast { name: "a", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var8[2] = cast { name: "uniqId", opt: false, type: hxbit.PropTypeDesc.PInt };
        var8[3] = cast { name: "val", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var8)) : Dynamic)) : Dynamic)));
        schema.fieldsNames.push("customStatuses");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PString : Dynamic)));
        schema.fieldsNames.push("affectResists");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("ignoreCeilingUntil");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("ignoreOnTouchCeilYr");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ignoreGround");
        var schemaFieldsTypes2: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var353: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var353[0] = cast { name: "cx", opt: false, type: hxbit.PropTypeDesc.PInt };
        var353[1] = cast { name: "untilY", opt: false, type: hxbit.PropTypeDesc.PInt };
        schemaFieldsTypes2.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var353)));
        schema.fieldsNames.push("fallStartY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("activationPriority");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("needsLongPress");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("frameCountThresholdForOutOfGame");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("gravity");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("hasGravity");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("lastRoomId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("diminishingReturns");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PInt : Dynamic)));
        schema.fieldsNames.push("diminishingReturnsTimers");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PVector((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.fieldsNames.push("isObstructingTrap");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("receivedAffixes");
        var schemaFieldsTypes3: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var435: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(2);
        var435[0] = cast { name: "k", opt: false, type: hxbit.PropTypeDesc.PString };
        var435[1] = cast { name: "t", opt: false, type: hxbit.PropTypeDesc.PFloat };
        schemaFieldsTypes3.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var435)) : Dynamic)));
        schema.fieldsNames.push("lastHitHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("lastStablePt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("lastWaterY");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("_team");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Team"));
        schema.fieldsNames.push("_targetable");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ignoreDetection");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ignoreSlopes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("colLayer");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("isFreeze");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasRepelling");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("parent");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(Entity.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.outlineColor = -16777216;
        this.initDone = false;
        this.maxStep = 0.5;
        this.ignoreCeilingUntil = 99999;
        this.ignoreOnTouchCeilYr = false;
        this.frameCountThresholdForOutOfGame = 120;
        this.onScreenRecent = 0.0;
        this.isObstructingTrap = false;
        this.ignoreDetection = false;
        this.lastOutOfGame = false;
        this.permanentAffects = false;
        this.ignoreSlopes = false;
        this.isFreeze = false;
        this.hasRepelling = true;
        this.onDirChange = null;
        this.dmgIdx = 0;
        this.textIdx = 0;
        this.onDieDone = false;
        this.lastSprX = 0.0;
        this.lastSprY = 0.0;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.cd = (cast __ctx.getRef(tool.Cooldown, tool.Cooldown.__clid) : tool.Cooldown);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var8: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var104: Int = input2.get(inPos4);
        if (var104 == 128) {
            var104 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastUniqId = var104;
        this._level = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var115: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var117: Int = input3.get(inPos5);
        if (var117 == 128) {
            var117 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cx = var117;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var126: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var var128: Int = input4.get(inPos6);
        if (var128 == 128) {
            var128 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cy = var128;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.xr = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.yr = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dx = float3;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dy = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bdx = float5;
        var float6: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bdy = float6;
        var float7: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.maxStep = float7;
        var float8: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.recoilX = float8;
        var float9: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hitDistort = float9;
        var float10: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.sprScaleX = float10;
        var float11: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.sprScaleY = float11;
        var float12: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.set_sprAlpha(float12);
        var float24: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.invisibilityAlpha = (float24 < 0.0 ? 0.0 : (float24 > 1.0 ? 1.0 : float24));
        var float25: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.frict = float25;
        var float13: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tempFrict = float13;
        var float26: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bumpFrict = float26;
        var float27: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tempBumpFrict = float27;
        var float14: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.gravityFrict = float14;
        var float15: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.circularRepel = float15;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var237: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var239: Int = input5.get(inPos7);
        if (var239 == 128) {
            var239 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var247: Int = (var239 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var247) {
            this.onDirChange(var247);
        }
        this.dir = var247;
        var float16: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hei = float16;
        var float28: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.radius = float28;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos8: Int = __ctx.inPos;
        __ctx.inPos = inPos8 + 1;
        this.useRectHitbox = input6.get(inPos8) != 0;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos9: Int = __ctx.inPos;
        var var269: Int = inPos9;
        __ctx.inPos = inPos9 + 1;
        var var271: Int = input7.get(inPos9);
        if (var271 == 128) {
            var271 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.life = var271;
        var input8: haxe.io.Bytes = __ctx.input;
        var inPos10: Int = __ctx.inPos;
        var var281: Int = inPos10;
        __ctx.inPos = inPos10 + 1;
        var var283: Int = input8.get(inPos10);
        if (var283 == 128) {
            var283 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxLife = var283;
        var input9: haxe.io.Bytes = __ctx.input;
        var inPos11: Int = __ctx.inPos;
        var var292: Int = inPos11;
        __ctx.inPos = inPos11 + 1;
        var var294: Int = input9.get(inPos11);
        if (var294 == 128) {
            var294 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bonusLife = var294;
        var float29: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dmgSoftCapMin = float29;
        var float17: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dmgSoftCapMax = float17;
        var input10: haxe.io.Bytes = __ctx.input;
        var inPos12: Int = __ctx.inPos;
        __ctx.inPos = inPos12 + 1;
        this.visible = input10.get(inPos12) != 0;
        var input11: haxe.io.Bytes = __ctx.input;
        var inPos13: Int = __ctx.inPos;
        __ctx.inPos = inPos13 + 1;
        this.detectsWater = input11.get(inPos13) != 0;
        var input12: haxe.io.Bytes = __ctx.input;
        var inPos14: Int = __ctx.inPos;
        __ctx.inPos = inPos14 + 1;
        this.dontStopBullets = input12.get(inPos14) != 0;
        var float18: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.powerDistMul = float18;
        var input13: haxe.io.Bytes = __ctx.input;
        var inPos15: Int = __ctx.inPos;
        var var340: Int = inPos15;
        __ctx.inPos = inPos15 + 1;
        var var342: Int = input13.get(inPos15);
        if (var342 == 128) {
            var342 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tacticTier = var342;
        var input14: haxe.io.Bytes = __ctx.input;
        var inPos16: Int = __ctx.inPos;
        var var351: Int = inPos16;
        __ctx.inPos = inPos16 + 1;
        var var353: Int = input14.get(inPos16);
        if (var353 == 128) {
            var353 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.brutalityTier = var353;
        var input15: haxe.io.Bytes = __ctx.input;
        var inPos17: Int = __ctx.inPos;
        var var362: Int = inPos17;
        __ctx.inPos = inPos17 + 1;
        var var364: Int = input15.get(inPos17);
        if (var364 == 128) {
            var364 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.survivalTier = var364;
        var input16: haxe.io.Bytes = __ctx.input;
        var inPos18: Int = __ctx.inPos;
        var var373: Int = inPos18;
        __ctx.inPos = inPos18 + 1;
        var var375: Int = input16.get(inPos18);
        if (var375 == 128) {
            var375 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.diffLayer = var375;
        var input17: haxe.io.Bytes = __ctx.input;
        var inPos19: Int = __ctx.inPos;
        __ctx.inPos = inPos19 + 1;
        this.isAlwaysUpdated = input17.get(inPos19) != 0;
        var input18: haxe.io.Bytes = __ctx.input;
        var inPos20: Int = __ctx.inPos;
        var var391: Int = inPos20;
        __ctx.inPos = inPos20 + 1;
        var var393: Int = input18.get(inPos20);
        if (var393 == 128) {
            var393 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.onScreenPadding = var393;
        var float19: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bumpResistance = float19;
        var float20: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseWeight = float20;
        var __e: CollisionMode = hxbit.enumSer.Macros.CollisionMode.doUnserialize(__ctx);
        this.collisionMode = __e;
        var input19: haxe.io.Bytes = __ctx.input;
        var inPos21: Int = __ctx.inPos;
        __ctx.inPos = inPos21 + 1;
        this.hasEntityTouchChecks = input19.get(inPos21) != 0;
        var input20: haxe.io.Bytes = __ctx.input;
        var inPos22: Int = __ctx.inPos;
        var var419: Int = inPos22;
        __ctx.inPos = inPos22 + 1;
        var var421: Int = input20.get(inPos22);
        if (var421 == 128) {
            var421 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var53: Array<Array<Affect>>;
        if (var421 == 0) {
            var53 = null;
        } else {
            var var429: Int = var421 - 1;
            var var431: Array<Array<Affect>> = [];
            if (var429 > 0) {
                var431[var429 - 1] = cast null;
            }
            for (var59 in 0...var429) {
                var input21: haxe.io.Bytes;
                input21 = __ctx.input;
                var inPos2: Int;
                inPos2 = __ctx.inPos;
                var var61: Int;
                var61 = inPos2;
                __ctx.inPos = inPos2 + 1;
                var var442: Int;
                var442 = input21.get(inPos2);
                if (var442 == 128) {
                    var442 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e0: Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>;
                if (var442 == 0) {
                    e0 = null;
                } else {
                    var var450: Int;
                    var450 = var442 - 1;
                    e0 = ([] : Array<{ var a: Int; var t: Float; var uniqId: Int; var val: Float; }>);
                    for (var65 in 0...var450) {
                        var input22: haxe.io.Bytes;
                        input22 = __ctx.input;
                        var inPos3: Int;
                        inPos3 = __ctx.inPos;
                        var var67: Int;
                        var67 = inPos3;
                        __ctx.inPos = inPos3 + 1;
                        var var458: Int;
                        var458 = input22.get(inPos3);
                        if (var458 == 128) {
                            var458 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var70: { var a: Int; var t: Float; var uniqId: Int; var val: Float; };
                        if (var458 == 0) {
                            var70 = null;
                        } else {
                            var input23: haxe.io.Bytes;
                            input23 = __ctx.input;
                            var inPos23: Int;
                            inPos23 = __ctx.inPos;
                            var var469: Int;
                            var469 = inPos23;
                            __ctx.inPos = inPos23 + 1;
                            var var471: Int;
                            var471 = input23.get(inPos23);
                            if (var471 == 128) {
                                var471 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var var478: Int;
                            var478 = var471;
                            var float21: Float;
                            float21 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var input24: haxe.io.Bytes;
                            input24 = __ctx.input;
                            var inPos24: Int;
                            inPos24 = __ctx.inPos;
                            var var486: Int;
                            var486 = inPos24;
                            __ctx.inPos = inPos24 + 1;
                            var var488: Int;
                            var488 = input24.get(inPos24);
                            if (var488 == 128) {
                                var488 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            var float23: Float;
                            float23 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            var70 = { a: var478, t: float21, uniqId: var488, val: float23 };
                        }
                        e0[var65] = var70;
                    }
                }
                var431[var59] = e0;
            }
            var53 = var431;
        }
        this.affects = var53;
        var input25: haxe.io.Bytes = __ctx.input;
        var inPos25: Int = __ctx.inPos;
        var var505: Int = inPos25;
        __ctx.inPos = inPos25 + 1;
        var var507: Int = input25.get(inPos25);
        if (var507 == 128) {
            var507 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var517: Array<String>;
        if (var507 == 0) {
            var517 = null;
        } else {
            var517 = ([] : Array<String>);
            var var523: Int = var507 - 1;
            for (var524 in 0...var523) {
                var input26: haxe.io.Bytes;
                input26 = __ctx.input;
                var inPos26: Int;
                inPos26 = __ctx.inPos;
                var var527: Int;
                var527 = inPos26;
                __ctx.inPos = inPos26 + 1;
                var var529: Int;
                var529 = input26.get(inPos26);
                if (var529 == 128) {
                    var529 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e01: String;
                if (var529 == 0) {
                    e01 = null;
                } else {
                    e01 = __ctx.input.getString(__ctx.inPos, var529 - 1, null);
                    __ctx.inPos += var529 - 1;
                }
                var517[var524] = e01;
            }
        }
        this.customStatuses = var517;
        var input27: haxe.io.Bytes = __ctx.input;
        var inPos27: Int = __ctx.inPos;
        var var548: Int = inPos27;
        __ctx.inPos = inPos27 + 1;
        var var550: Int = input27.get(inPos27);
        if (var550 == 128) {
            var550 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var81: Array<Float>;
        var e03: Float;
        if (var550 == 0) {
            var81 = null;
        } else {
            var var560: Int = var550 - 1;
            var var564: Array<Float> = ([] : Array<Float>);
            if (var560 > 0) {
                var564[var560 - 1] = cast(null, Float);
            }
            for (var576 in 0...var560) {
                e03 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var564[var576] = e03;
            }
            var81 = var564;
        }
        this.affectResists = var81;
        var input28: haxe.io.Bytes = __ctx.input;
        var inPos28: Int = __ctx.inPos;
        var var588: Int = inPos28;
        __ctx.inPos = inPos28 + 1;
        var var590: Int = input28.get(inPos28);
        if (var590 == 128) {
            var590 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.ignoreCeilingUntil = var590;
        var input29: haxe.io.Bytes = __ctx.input;
        var inPos29: Int = __ctx.inPos;
        __ctx.inPos = inPos29 + 1;
        this.ignoreOnTouchCeilYr = input29.get(inPos29) != 0;
        var input30: haxe.io.Bytes = __ctx.input;
        var inPos30: Int = __ctx.inPos;
        var var607: Int = inPos30;
        __ctx.inPos = inPos30 + 1;
        var var609: Int = input30.get(inPos30);
        if (var609 == 128) {
            var609 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var609;
        if (var609 == 0) {
            this.ignoreGround = null;
        } else {
            fbits--;
            var input31: haxe.io.Bytes = __ctx.input;
            var inPos31: Int = __ctx.inPos;
            var var620: Int = inPos31;
            __ctx.inPos = inPos31 + 1;
            var cx: Int = input31.get(inPos31);
            if (cx == 128) {
                cx = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            var input32: haxe.io.Bytes = __ctx.input;
            var inPos32: Int = __ctx.inPos;
            var var631: Int = inPos32;
            __ctx.inPos = inPos32 + 1;
            var untilY: Int = input32.get(inPos32);
            if (untilY == 128) {
                untilY = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            this.ignoreGround = { cx: cx, untilY: untilY };
        }
        var float30: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.fallStartY = float30;
        var float22: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.activationPriority = float22;
        var input33: haxe.io.Bytes = __ctx.input;
        var inPos33: Int = __ctx.inPos;
        __ctx.inPos = inPos33 + 1;
        this.needsLongPress = input33.get(inPos33) != 0;
        var input34: haxe.io.Bytes = __ctx.input;
        var inPos34: Int = __ctx.inPos;
        var var661: Int = inPos34;
        __ctx.inPos = inPos34 + 1;
        var var663: Int = input34.get(inPos34);
        if (var663 == 128) {
            var663 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.frameCountThresholdForOutOfGame = var663;
        var float31: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.gravity = float31;
        var input35: haxe.io.Bytes = __ctx.input;
        var inPos35: Int = __ctx.inPos;
        __ctx.inPos = inPos35 + 1;
        this.hasGravity = input35.get(inPos35) != 0;
        var input36: haxe.io.Bytes = __ctx.input;
        var inPos36: Int = __ctx.inPos;
        var var686: Int = inPos36;
        __ctx.inPos = inPos36 + 1;
        var var688: Int = input36.get(inPos36);
        if (var688 == 128) {
            var688 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.lastRoomId = var688;
        var input37: haxe.io.Bytes = __ctx.input;
        var inPos37: Int = __ctx.inPos;
        var var698: Int = inPos37;
        __ctx.inPos = inPos37 + 1;
        var var700: Int = input37.get(inPos37);
        if (var700 == 128) {
            var700 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var86: Array<Int>;
        if (var700 == 0) {
            var86 = null;
        } else {
            var var710: Int = var700 - 1;
            var var715: Array<Int> = ([] : Array<Int>);
            if (var710 > 0) {
                var715[var710 - 1] = cast(null, Int);
            }
            for (var727 in 0...var710) {
                var input38: haxe.io.Bytes;
                input38 = __ctx.input;
                var inPos38: Int;
                inPos38 = __ctx.inPos;
                var var730: Int;
                var730 = inPos38;
                __ctx.inPos = inPos38 + 1;
                var e031: Int;
                e031 = input38.get(inPos38);
                if (e031 == 128) {
                    e031 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var715[var727] = e031;
            }
            var86 = var715;
        }
        this.diminishingReturns = var86;
        var input39: haxe.io.Bytes = __ctx.input;
        var inPos39: Int = __ctx.inPos;
        var var745: Int = inPos39;
        __ctx.inPos = inPos39 + 1;
        var var747: Int = input39.get(inPos39);
        if (var747 == 128) {
            var747 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var758: Array<Float>;
        if (var747 == 0) {
            var758 = null;
        } else {
            var var759: Int = var747 - 1;
            var var764: Array<Float> = ([] : Array<Float>);
            if (var759 > 0) {
                var764[var759 - 1] = cast(null, Float);
            }
            for (var776 in 0...var759) {
                e03 = __ctx.input.getFloat(__ctx.inPos);
                __ctx.inPos += 4;
                var764[var776] = e03;
            }
            var758 = var764;
        }
        this.diminishingReturnsTimers = var758;
        var input40: haxe.io.Bytes = __ctx.input;
        var inPos40: Int = __ctx.inPos;
        __ctx.inPos = inPos40 + 1;
        this.isObstructingTrap = input40.get(inPos40) != 0;
        var input41: haxe.io.Bytes = __ctx.input;
        var inPos41: Int = __ctx.inPos;
        var var795: Int = inPos41;
        __ctx.inPos = inPos41 + 1;
        var var797: Int = input41.get(inPos41);
        if (var797 == 128) {
            var797 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var807: Array<{ var k: String; var t: Float; }>;
        if (var797 == 0) {
            var807 = null;
        } else {
            var807 = ([] : Array<{ var k: String; var t: Float; }>);
            var var813: Int = var797 - 1;
            for (var814 in 0...var813) {
                var input42: haxe.io.Bytes;
                input42 = __ctx.input;
                var inPos42: Int;
                inPos42 = __ctx.inPos;
                var var817: Int;
                var817 = inPos42;
                __ctx.inPos = inPos42 + 1;
                var var819: Int;
                var819 = input42.get(inPos42);
                if (var819 == 128) {
                    var819 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var e02: { var k: String; var t: Float; };
                if (var819 == 0) {
                    e02 = null;
                } else {
                    var var77: String;
                    var77 = null;
                    if (var819 - 1 & 1 != 0) {
                        var input43: haxe.io.Bytes;
                        input43 = __ctx.input;
                        var inPos43: Int;
                        inPos43 = __ctx.inPos;
                        var var835: Int;
                        var835 = inPos43;
                        __ctx.inPos = inPos43 + 1;
                        var var837: Int;
                        var837 = input43.get(inPos43);
                        if (var837 == 128) {
                            var837 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var80: String;
                        if (var837 == 0) {
                            var80 = null;
                        } else {
                            var80 = __ctx.input.getString(__ctx.inPos, var837 - 1, null);
                            __ctx.inPos += var837 - 1;
                        }
                        var77 = var80;
                    }
                    var float32: Float;
                    float32 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    e02 = { k: var77, t: float32 };
                }
                var807[var814] = e02;
            }
        }
        this.receivedAffixes = var807;
        this.lastHitHero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        this.lastStablePt = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        var float33: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.lastWaterY = float33;
        this._team = (cast __ctx.getRef(tool.Team, tool.Team.__clid) : tool.Team);
        var input44: haxe.io.Bytes = __ctx.input;
        var inPos44: Int = __ctx.inPos;
        __ctx.inPos = inPos44 + 1;
        this._targetable = input44.get(inPos44) != 0;
        var input45: haxe.io.Bytes = __ctx.input;
        var inPos45: Int = __ctx.inPos;
        __ctx.inPos = inPos45 + 1;
        this.ignoreDetection = input45.get(inPos45) != 0;
        var input46: haxe.io.Bytes = __ctx.input;
        var inPos46: Int = __ctx.inPos;
        __ctx.inPos = inPos46 + 1;
        this.ignoreSlopes = input46.get(inPos46) != 0;
        var input47: haxe.io.Bytes = __ctx.input;
        var inPos47: Int = __ctx.inPos;
        var var896: Int = inPos47;
        __ctx.inPos = inPos47 + 1;
        var v0: Int = input47.get(inPos47);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.colLayer = v0;
        var input48: haxe.io.Bytes = __ctx.input;
        var inPos48: Int = __ctx.inPos;
        __ctx.inPos = inPos48 + 1;
        this.isFreeze = input48.get(inPos48) != 0;
        var input49: haxe.io.Bytes = __ctx.input;
        var inPos49: Int = __ctx.inPos;
        __ctx.inPos = inPos49 + 1;
        this.hasRepelling = input49.get(inPos49) != 0;
        this.parent = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }

    public function __string(): hl.Bytes {
        return (@:privateAccess this.toString().bytes);
    }

    public static function __anon_6874(c: __ClosureCtx_5117): Void {
        if ((switch (c) { case __ClosureCtx_5117.Ctx(_, _, _, _, __param): __param; }).destroyed) {
            (switch (c) { case __ClosureCtx_5117.Ctx(_, _, _, __param, _): __param; }).endWithoutCallbacks();
            return;
        }
        var colorMatrix: h3d.Matrix = (switch (c) { case __ClosureCtx_5117.Ctx(_, __param, _, _, _): __param; }).get_colorMatrix();
        (switch (c) { case __ClosureCtx_5117.Ctx(_, _, _, _, __param): __param; }).colorBlend(colorMatrix, (switch (c) { case __ClosureCtx_5117.Ctx(__param, _, _, _, _): __param; }), cast((switch (c) { case __ClosureCtx_5117.Ctx(_, _, __param, _, _): __param; })[0], Float));
    }

    public static function __anon_6875(spr: __ClosureCtx_5119): Void {
        if ((switch (spr) { case __ClosureCtx_5119.Ctx(_, __param): __param; }).destroyed) {
            return;
        }
        (switch (spr) { case __ClosureCtx_5119.Ctx(__param, _): __param; }).set_colorMatrix((switch (spr) { case __ClosureCtx_5119.Ctx(_, __param): __param; }).colorMatrix);
    }

    public static function __anon_37941(): Int {
        return 138;
    }
}
