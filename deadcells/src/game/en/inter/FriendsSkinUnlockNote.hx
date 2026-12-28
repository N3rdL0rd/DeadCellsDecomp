// This file has been completely decompiled.
package en.inter;

import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;

class FriendsSkinUnlockNote extends en.Interactive {
    public static var __eclids: Array<Int> = [29426, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.FriendsSkinUnlockNote);

    public var isActive: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.isActive = true;
        super(lvl, x, y);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "bookClueSkin", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.set_visible(false);
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.isActive) {
            var e: LightTip = super.createLightTip(null);
            e.distance = 24.0;
            e.addActivate(GetText.inlineL113(Lang.t, "Inspecter", null), null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return this.isActive;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        HUD.ME.minimap.stopTracking(this);
        var itemMeta: tool.ItemMetaManager = pr.Game.ME.user.itemMeta;
        var gc: GameCinematic = new GameCinematic();
        gc.allowAutoSkipOption = false;
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx - 1) * 24, 1, (null : (Void -> Void))), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() {}, 200, null);
        gc.cm.__add(() -> this._level.viewport.goTo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null), 0, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("idleThink", null, null).stopOnLastFrame(); }, 0, null);
        gc.cm.__add(function() {}, 800, null);
        gc.cm.__add(function() { by.spr.get_anim().play("think", null, null).loop(null); }, 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_START_SKINUNLOCK", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_START_BIS_SKINUNLOCK", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        if (this._level.game.hasRevealedAllFriendsSkin()) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_ENDEDOPT_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.onCompleteCine(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("Blasphemous") && !this._level.game.hero.hasBlueprint("Blasphemous")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_BLASPHEMOUS_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        var play2: AnimManager = by.spr.get_anim().play("what", null, null);
        play2.play("idleThink", 1, true);
        play2.play("think", 99999, true);
    }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_BLASPHEMOUS_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("HyperLightDrifter") && !this._level.game.hero.hasBlueprint("HyperLightDrifter")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_HLD_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        var play2: AnimManager = by.spr.get_anim().play("yes", null, null);
        play2.play("idleThink", 1, true);
        play2.play("think", 99999, true);
    }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_HLD_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("HollowKnight") && !this._level.game.hero.hasBlueprint("HollowKnight")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_HK_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        var play2: AnimManager = by.spr.get_anim().play("travolta", null, null);
        play2.play("travoltaIdle", 1, true);
        play2.play("idleThink", 1, true);
        play2.play("think", 99999, true);
    }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_HK_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("Guacamelee") && !this._level.game.hero.hasBlueprint("Guacamelee")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_GUACAMELEE_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("idleFight", null, null).play("fightStance", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_GUACAMELEE_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        var play2: AnimManager = by.spr.get_anim().play("fightIdle", null, null);
        play2.play("idleThink", 1, true);
        play2.play("think", 99999, true);
    }, 0, null);
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("CurseofTheDeadGods") && !this._level.game.hero.hasBlueprint("CurseofTheDeadGods")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_COTDG_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {
        var play2: AnimManager = by.spr.get_anim().play("AtkBlasphemousFlask", null, null);
        play2.play("idleThink", 1, true);
        play2.play("think", 99999, true);
    }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_COTDG_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("Skul") && !this._level.game.hero.hasBlueprint("Skul")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_SKUL_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U26_SKUL_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("remainIdle", null, null); }, 0, null);
        }
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_START_BIS_SKINUNLOCK", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        if (!this._level.game.user.itemMeta.hasRevealedItem("ShovelKnight") && !this._level.game.hero.hasBlueprint("ShovelKnight")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_SHOVELKNIGHT_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("idleThink", null, null).play("think", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_SHOVELKNIGHT_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("remainIdle", null, null); }, 0, null);
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("HotlineMiamiChicken") && !this._level.game.hero.hasBlueprint("HotlineMiamiChicken")) {
            gc.cm.__add(function() { by.spr.get_anim().play("idleThink", null, null).play("think", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_HOTLINEMIAMI_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("what", null, null); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_HOTLINEMIAMI_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("KatanaZero") && !this._level.game.hero.hasBlueprint("KatanaZero")) {
            gc.cm.__add(function() { by.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_KATANAZERO_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("remainIdle", null, null).play("yes", 1, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_KATANAZERO_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("RiskOfRain") && !this._level.game.hero.hasBlueprint("RiskOfRain")) {
            gc.cm.__add(function() { by.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_RISKOFRAIN_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("remainIdle", null, null).play("determined", 1, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_RISKOFRAIN_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("Terraria") && !this._level.game.hero.hasBlueprint("Terraria")) {
            gc.cm.__add(function() { by.spr.get_anim().play("idleRemain", null, null).play("remain", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_TERRARIA_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("remainIdle", null, null).play("no", 1, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_TERRARIA_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
        }
        if (!this._level.game.user.itemMeta.hasRevealedItem("SlayTheSpire") && !this._level.game.hero.hasBlueprint("SlayTheSpire")) {
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_SLAYTHESPIRE_SKINUNLOCK", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("idleThink", null, null).play("think", 99999, true); }, 0, null);
            gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U32_SLAYTHESPIRE_SKINUNLOCK_REACT", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() { by.spr.get_anim().play("thinkIdle", null, null); }, 0, null);
        }
        gc.cm.__add(() -> this.onCompleteCine(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
        gc.onSkip = this.onCompleteCine;
    }

    public function onCompleteCine(): Void {
        this.closeAllSays();
        var hero: en.Hero = pr.Game.ME.hero;
        hero.spr.get_anim().stopWithStateAnims();
        this._level.viewport.track(hero, null);
    }

    public function closeAllSays(): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38538) : Array<Entity>)) {
            e.closeSay();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FriendsSkinUnlockNote.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.FriendsSkinUnlockNote.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isActive ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActive");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.FriendsSkinUnlockNote.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isActive = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isActive = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_23807(): Void {
    }

    public static function __anon_23808(): Void {
    }

    public static function __anon_23812(): Void {
    }

    public static function __anon_23815(): Void {
    }

    public static function __anon_23817(): Void {
    }

    public static function __anon_23819(): Void {
    }

    public static function __anon_23823(): Void {
    }

    public static function __anon_23826(): Void {
    }

    public static function __anon_23828(): Void {
    }

    public static function __anon_23831(): Void {
    }

    public static function __anon_23833(): Void {
    }

    public static function __anon_23836(): Void {
    }

    public static function __anon_23838(): Void {
    }

    public static function __anon_23841(): Void {
    }

    public static function __anon_23844(): Void {
    }

    public static function __anon_23847(): Void {
    }

    public static function __anon_23849(): Void {
    }

    public static function __anon_23852(): Void {
    }

    public static function __anon_23855(): Void {
    }

    public static function __anon_23857(): Void {
    }

    public static function __anon_23860(): Void {
    }

    public static function __anon_23864(): Void {
    }

    public static function __anon_23867(): Void {
    }

    public static function __anon_23870(): Void {
    }

    public static function __anon_23873(): Void {
    }

    public static function __anon_23876(): Void {
    }

    public static function __anon_23879(): Void {
    }

    public static function __anon_23882(): Void {
    }

    public static function __anon_23885(): Void {
    }

    public static function __anon_23887(): Void {
    }

    public static function __anon_23890(): Void {
    }
}
