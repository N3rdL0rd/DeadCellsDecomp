// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.DirLighted;
import tool.Cooldown.__ClosureCtx_9656;
class SlayTheSpireNeow extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.SlayTheSpireNeow);
    public static var __eclids: Array<Int> = [13224, 151, 47977, 38538];

    public var activated: Bool;
    public var dropped: Bool;
    public var mouth: HSprite;
    public var back: HSprite;
    public var noses: Array<HSprite>;
    public var eyes: Array<HSprite>;
    public var speechSfx: RandDeck;

    public function new(lvl: pr.Level, r: Room) {
        this.eyes = ([] : Array<HSprite>);
        this.noses = ([] : Array<HSprite>);
        this.dropped = false;
        this.activated = false;
        super(lvl, NpcId.SlayTheSpireNeow);
        super.autoPlace(r, "SlayTheSpireNeow", null);
        this.greetDistance = 7;
        super.overrideOnScreenPadding(500);
        this.radius = 72.0;
        this.hei = 96.0;
        this.requireNoMobAround = true;
    }

    public override function get_interactX(): Float {
        return (this.cx + this.xr) * 24.0 + 408.0;
    }

    public override function get_interactY(): Float {
        return (this.cy + this.yr) * 24.0 + (cast -24) - 1.0;
    }

    public override function get_globalUiX(): Float {
        return this.get_interactX() * this._level.scroller.scaleX + this._level.scroller.x;
    }

    public override function get_globalUiY(): Float {
        return this.get_interactY() * this._level.scroller.scaleY + this._level.scroller.y;
    }

    public override function initGfx(): Void {
        var nPivot: SpritePivot;
        var ePivot: SpritePivot;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "whaleBody", 0.0, 1.0, Const.DP_ROOM_MAIN, null, null, null);
        this.mouth = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "whaleMouth", 0, null);
        var mouth2: HSprite = this.mouth;
        mouth2.posChanged = true;
        mouth2.x = (this.cx + this.xr) * 24.0 + 216.0;
        mouth2.posChanged = true;
        mouth2.y = (this.cy + this.yr) * 24.0 + (cast -24) - 1.0;
        var mouthPivot: SpritePivot = this.mouth.pivot;
        mouthPivot.centerFactorX = 0.0;
        mouthPivot.centerFactorY = 1.0;
        mouthPivot.usingFactor = true;
        mouthPivot.isUndefined = false;
        (cast this.mouth.addShader(new DirLighted()) : DirLighted);
        this._level.scroller.addChildAt(this.mouth, Const.DP_ROOM_MAIN);
        this.back = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "whaleBack", 0, null);
        var back2: HSprite = this.back;
        back2.posChanged = true;
        back2.x = (this.cx + this.xr) * 24.0;
        back2.posChanged = true;
        back2.y = (this.cy + this.yr) * 24.0 + (cast -264);
        this.back.get_anim().registerStateAnim("whaleBack", 0, 0.05, () -> true, true, null);
        var backPivot: SpritePivot = this.back.pivot;
        backPivot.centerFactorX = 0.0;
        backPivot.centerFactorY = 1.0;
        backPivot.usingFactor = true;
        backPivot.isUndefined = false;
        (cast this.back.addShader(new DirLighted()) : DirLighted);
        this._level.scroller.addChildAt(this.back, Const.DP_ROOM_MAIN);
        var holeA: HSprite = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "holeA", 0, null);
        holeA.posChanged = true;
        holeA.x = (this.cx + this.xr) * 24.0 + 360.0;
        holeA.posChanged = true;
        holeA.y = (this.cy + this.yr) * 24.0 + -187.2;
        this.noses.push(holeA);
        var holeB: HSprite = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "holeB", 0, null);
        holeB.posChanged = true;
        holeB.x = (this.cx + this.xr) * 24.0 + 324.0;
        holeB.posChanged = true;
        holeB.y = (this.cy + this.yr) * 24.0 + (cast -216);
        this.noses.push(holeB);
        var holeC: HSprite = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "holeC", 0, null);
        holeC.posChanged = true;
        holeC.x = (this.cx + this.xr) * 24.0 + 360.0;
        holeC.posChanged = true;
        holeC.y = (this.cy + this.yr) * 24.0 + -204.0;
        this.noses.push(holeC);
        for (n in this.noses) {
            nPivot = n.pivot;
            nPivot.centerFactorX = 0.0;
            nPivot.centerFactorY = 1.0;
            nPivot.usingFactor = true;
            nPivot.isUndefined = false;
            (cast n.addShader(new DirLighted()) : DirLighted);
            this._level.scroller.addChildAt(n, Const.DP_ROOM_MAIN);
        }
        this.breath();
        var eyeA: HSprite = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "eyeA", 0, null);
        eyeA.posChanged = true;
        eyeA.x = (this.cx + this.xr) * 24.0 + 264.0;
        eyeA.posChanged = true;
        eyeA.y = (this.cy + this.yr) * 24.0 + (cast -48) - 1.0;
        this.eyes.push(eyeA);
        var eyeB: HSprite = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "eyeB", 0, null);
        eyeB.posChanged = true;
        eyeB.x = (this.cx + this.xr) * 24.0 + 288.0;
        eyeB.posChanged = true;
        eyeB.y = (this.cy + this.yr) * 24.0 + (cast -48) - 1.0;
        this.eyes.push(eyeB);
        var eyeC: HSprite = new HSprite(Assets.lib.get("atlas/slayTheSpireNPC.atlas"), "eyeC", 0, null);
        eyeC.posChanged = true;
        eyeC.x = (this.cx + this.xr) * 24.0 + 336.0;
        eyeC.posChanged = true;
        eyeC.y = (this.cy + this.yr) * 24.0 + (cast -48) - 1.0;
        this.eyes.push(eyeC);
        for (e in this.eyes) {
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 1.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            (cast e.addShader(new DirLighted()) : DirLighted);
            this._level.scroller.addChildAt(e, Const.DP_ROOM_MAIN);
        }
        this.blinkEye();
        this.speechSfx = new RandDeck(null);
        this.speechSfx.push((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_slaythespire01.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfx.push((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_slaythespire02.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfx.push((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_slaythespire03.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfx.shuffle();
    }

    public function blinkEye(): Void {
        var i: Int = Std.random(3);
        var play2: AnimManager = this.eyes[i].get_anim().play(this.eyes[i].groupName, null, null);
        var var31: Float = 0.18 + Math.random() * 0.07;
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var31;
        }
        play2.onEnd(() -> this.eyes[i].get_anim().setFrame(0));
        this.delayer.addS("blinkEye", this.blinkEye, 0.3 + Math.random() * 0.7);
    }

    public function breath(): Void {
        var play2: AnimManager;
        var var26: Float;
        for (n in this.noses) {
            play2 = n.get_anim().play(n.groupName, null, null);
            var26 = 0.04 + Math.random() * 0.010000000000000002;
            if (!play2.destroyed && play2.stack.length > 0) {
                play2.stack[play2.stack.length - 1].speed = var26;
            }
            play2.onEnd(() -> n.get_anim().setFrame(0));
        }
        this.delayer.addS("breath", this.breath, 1.5 + Math.random() * 1.5);
    }

    public override function checkCanGreet(): Void {
        var var12: Bool;
        var var20: Bool;
        var var64: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var80: Bool;
        if (!this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var var30: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var gameHero2: en.Hero = this._level.game.hero;
            var var40: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            var interactX: Float = this.get_interactX();
            var interactY: Float = this.get_interactY();
            var12 = Math.sqrt((var30 - interactX) * (var30 - interactX) + (var40 - interactY) * (var40 - interactY)) <= this.greetDistance * 24;
        } else {
            var12 = false;
        }
        if (var12 && super.canGreet(this._level.game.hero)) {
            var cd2: tool.Cooldown = this.cd;
            var var57: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(520093696)) {
                var20 = true;
            } else {
                var64 = Math.ffloor(var57 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(520093696);
                if (get2 == null || var64 >= get2.frames || !false) {
                    if (var64 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var64;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(520093696, var64);
                            cd2.fastCheck.set(520093696, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var20 = false;
            }
            var80 = !var20;
        } else {
            var80 = false;
        }
        if (var80) {
            this.onGreet(this._level.game.hero);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.activated;
        }
        return false;
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        super.say(GetText.inlineL113(Lang.t, "U32_NEOW_GREET_1", null), null, null, null);
        this.talk();
    }

    public override function onActivate(hero: en.Hero, longPress: Bool): Void {
        super.onActivate(hero, longPress);
        this.activated = true;
        var onComplete: (Void -> Void) = () -> {
        this.closeAllSays();
        hero.spr.get_anim().stopWithStateAnims();
        this._level.viewport.track(hero, null);
        this.dropItem();
        return;
    };
        var gc: GameCinematic = new GameCinematic();
        gc.allowAutoSkipOption = false;
        gc.disableBars();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "U32_NEOW_CINE_1", null), null, null, null), 0, null);
        gc.cm.__add(() -> this.talk(), 0, null);
        gc.cm.__add(__anon_26267, 0, "");
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "U32_NEOW_CINE_2", null), null, null, null), 0, null);
        gc.cm.__add(() -> this.talk(), 0, null);
        gc.cm.__add(__anon_26271, 0, "");
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(() -> this.dropItem(), 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "U32_NEOW_CINE_3", null), null, null, null), 0, null);
        gc.cm.__add(() -> this.talk(), 0, null);
        gc.cm.__add(__anon_26276, 800, null);
        gc.cm.__add(__anon_26277, 0, "");
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(function() {
        var var7: Int = (hero.dir * -1 >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var7) {
            hero.onDirChange(var7);
        }
        hero.dir = var7;
    }, 0, null);
        gc.cm.__add((__anon_26280).bind(__ClosureCtx_9656.Ctx(hero, gc)), 0, null);
        gc.cm.__add(__anon_26282, 0, "anim");
        gc.cm.__add(function() {
        var var7: Int = (hero.dir * -1 >= 0 ? 1 : -1);
        if (hero.onDirChange != null && hero.dir != var7) {
            hero.onDirChange(var7);
        }
        hero.dir = var7;
    }, 0, null);
        gc.cm.__add(__anon_26284, 1000, null);
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "U32_NEOW_CINE_4", null), null, null, null), 0, null);
        gc.cm.__add(() -> this.talk(), 0, null);
        gc.cm.__add(__anon_26288, 200, null);
        gc.cm.__add(__anon_26289, 0, "");
        gc.cm.__add(() -> this.closeAllSays(), 0, null);
        gc.cm.__add((__anon_26291).bind(__ClosureCtx_9656.Ctx(hero, gc)), 0, null);
        gc.cm.__add(__anon_26293, 0, "anim");
        gc.cm.__add(() -> hero.spr.get_anim().stopWithStateAnims(), 0, null);
        gc.cm.__add(() -> this._level.viewport.track(hero, null), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        gc.onSkip = onComplete;
    }

    public override function initSpeechDeck(): Void {
    }

    public function talk(): Void {
        var var25: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var anim: AnimManager = this.mouth.get_anim();
        anim.play("whaleMouth", null, null).loop(null);
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].playDuration = 30.0;
        }
        var var44: Float = 0.18 + Math.random() * 0.07;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var44;
        }
        anim.onEnd(() -> this.mouth.get_anim().setFrame(0));
        if (this.speechSfx == null) {
            return;
        }
        var cd2: tool.Cooldown = this.cd;
        var var60: Float = 0.2 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1012924416)) {
            var25 = true;
        } else {
            var var65: Float = Math.ffloor(var60 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1012924416);
            if (get2 == null || var65 >= get2.frames || !false) {
                if (var65 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var65;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1012924416, var65);
                        cd2.fastCheck.set(1012924416, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var25 = false;
        }
        if (var25) {
            return;
        }
        Audio.ME.playSpeechEvent(this.speechSfx.pop(), 1.4, null);
    }

    public function dropItem(): Void {
        if (this.dropped) {
            return;
        }
        this.dropped = true;
        this._level.game.user.itemMeta.unlockItem("DiverseDeckJuggernaut");
        var i: tool.InventItem = tool.InventItem.fromItem("DiverseDeckJuggernaut", this._level.map.lootLevel);
        var lootGen: level.LootGen = new level.LootGen(this._level.game.user, [this._level.map], this._level.map.seed, this._level.game.data.tierDistribution, this._level.game.hero, false, true);
        lootGen.finalizeItem(i, null, false, null, null);
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, Std.int(this.get_interactX() / 24.0), Std.int(this.get_interactY() / 24.0) - 1, i, true, false);
        e.init();
        e.onDropAsLoot();
        e.dx = 0.8 * this.dir;
    }

    public override function getCLID(): Int {
        return en.inter.npc.SlayTheSpireNeow.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.activated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var14: Int = (this.dropped ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var14;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("dropped");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.SlayTheSpireNeow.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.activated = false;
        this.dropped = false;
        this.noses = ([] : Array<HSprite>);
        this.eyes = ([] : Array<HSprite>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.activated = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.dropped = input3.get(inPos3) != 0;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.SlayTheSpireNeow.__eclids;
    }

    public static function __anon_26267(): Void {
    }

    public static function __anon_26271(): Void {
    }

    public static function __anon_26276(): Void {
    }

    public static function __anon_26277(): Void {
    }

    public static function __anon_26280(hero: __ClosureCtx_9656): Void {
        (switch (hero) { case __ClosureCtx_9656.Ctx(__param, _): __param; }).spr.get_anim().play("what", null, null).onEnd(() -> (switch (hero) { case __ClosureCtx_9656.Ctx(_, __param): __param; }).cm.signal("anim"));
    }

    public static function __anon_26282(): Void {
    }

    public static function __anon_26284(): Void {
    }

    public static function __anon_26288(): Void {
    }

    public static function __anon_26289(): Void {
    }

    public static function __anon_26291(hero: __ClosureCtx_9656): Void {
        (switch (hero) { case __ClosureCtx_9656.Ctx(__param, _): __param; }).spr.get_anim().play("ohYes", null, null).onEnd(() -> (switch (hero) { case __ClosureCtx_9656.Ctx(_, __param): __param; }).cm.signal("anim"));
    }

    public static function __anon_26293(): Void {
    }
}
