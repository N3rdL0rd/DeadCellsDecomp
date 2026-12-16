// This file has been completely decompiled.
package en;

import level.ItemGen;
import libs.RandDeck;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class SpeakingFlyingSword extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.SpeakingFlyingSword);
    public static var __eclids: Array<Int> = [52045, 38538];

    public var cachedPositionX: Float;
    public var cachedPositionY: Float;
    public var anchorPositionX: Float;
    public var moveState: Bool;
    public var idleState: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dir: Int) {
        this.idleState = false;
        this.moveState = false;
        super(lvl, x, y);
        super.set_targetable(false);
        super.disableAllPhysics();
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(73, 99999.0);
        var var25: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var25) {
            this.onDirChange(var25);
        }
        this.dir = var25;
        this.anchorPositionX = 0.0;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_sword8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/FlyingSword.atlas");
        var var6: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/FlyingSword0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setGlowColor(cast((cast Data.item.byId.get("FlyingSword") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.color, Int), (cast Data.item.byId.get("FlyingSword") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.color2, null, null);
        this.spr.get_anim().play("idle", null, null).loop(null);
        this.visible = false;
    }

    public function playFirstAnim(): Void {
        var var14: (Void -> Float);
        var var16: ((Float) -> Void);
        var var64: (Void -> Float);
        var var66: ((Float) -> Void);
        this.visible = true;
        this.moveState = true;
        var targetX: Int = this.cx * 24;
        var targetY: Int = this.cy * 24;
        var cxOffset: Int = 72;
        var startX: Int = (this.dir < 0 ? targetX - cxOffset : targetX + cxOffset);
        super.setPosPixel(startX, (this.cy + this.yr) * 24.0 + 24.0);
        this.cachedPositionX = startX;
        this.cachedPositionY = (this.cy + this.yr) * 24.0 + 24.0;
        this.anchorPositionX = targetX;
        var tw2: Tweenie = this.tw;
        var var13: (Void -> Dynamic) = () -> this.cachedPositionX;
        if (var13 == null) {
            var14 = null;
        } else {
            var14 = () -> cast(var13(), Float);
        }
        var var15: ((Dynamic) -> Void) = (_setV) -> this.cachedPositionX = cast(_setV, Float);
        var16 = var15;
        var var18: TType = TType.TLinear;
        var _tween: Tween = tw2.create_(var14, var16, null, targetX, var18, 500.0);
        var tweenie: Tween = _tween;
        var tw3: Tweenie = this.tw;
        var var63: (Void -> Dynamic) = () -> this.cachedPositionY;
        if (var63 == null) {
            var64 = null;
        } else {
            var64 = () -> cast(var63(), Float);
        }
        var var65: ((Dynamic) -> Void) = (_setV) -> this.cachedPositionY = cast(_setV, Float);
        var66 = var65;
        var var69: TType = TType.TLinear;
        var _tween1: Tween = tw3.create_(var64, var66, null, targetY, var69, 500.0);
        _tween.onEnd = () -> this.moveState = false;
        var play2: AnimManager = this.spr.get_anim().play("atkC", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 0.8;
        }
        play2.play("idle", 1, true);
        play2.loop(null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/active/active_sword_pop.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.moveState) {
            super.setPosPixel(this.cachedPositionX, this.cachedPositionY);
        } else {
            if (this.idleState) {
                super.setPosPixel(this.anchorPositionX + Math.cos(pr.Game.ME.ftime * 0.04) * 8.0, (this.cy + this.yr) * 24.0);
            }
        }
    }

    public function forceEquipItem(): Void {
        var var24: User;
        var activeItem: tool.InventItem = this._level.game.hero.inventory.getActiveOn(0);
        if (activeItem != null) {
            var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this._level.game.hero.cx, this._level.game.hero.cy, activeItem, false, false);
            e.init();
            e.dx = -this.dir * 0.2;
            e.dy = -0.2;
            this._level.game.hero.inventory.remove(activeItem);
        }
        var up: Int = 0;
        var legendary: Bool = true;
        var colorless: Bool = true;
        var ig: ItemGen = new ItemGen(Std.random(999999), false);
        var swordItem: tool.InventItem = tool.InventItem.fromItem("FlyingSword", this._level.map.lootLevel);
        if (this._level == null) {
            var24 = null;
        } else {
            var24 = this._level.game.user;
        }
        ig.generateStats(swordItem, var24, up, legendary, colorless, false, 0, null);
        swordItem.addAffix("Colorless");
        this._level.game.hero.inventory.add(swordItem);
        this._level.game.hero.onEquipedItemsChange(true);
    }

    public function setIdleState(): Void {
        this.idleState = true;
    }

    public override function getCLID(): Int {
        return en.SpeakingFlyingSword.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.moveState = false;
        this.idleState = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.SpeakingFlyingSword.__eclids;
    }
}
