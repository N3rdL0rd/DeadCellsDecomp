// This file has been completely decompiled.
package en.inter;

import ui.HUD;
import ui.LightTip;
import libs.data.GetText;

class TentacleNote extends en.Interactive {
    public static var __eclids: Array<Int> = [56485, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TentacleNote);

    public var isActive: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.isActive = true;
        super(lvl, x, y);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "letterFisherMan", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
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
        gc.cm.__add(() -> gc.heroWalkUntil(by, (this.cx + 1) * 24, -1, 2.0, null), 0, null);
        gc.cm.__add(__anon_24687, 0, "");
        gc.cm.__add(__anon_24688, 200, null);
        gc.cm.__add(() -> this._level.viewport.goTo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null), 0, null);
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(() -> by.spr.get_anim().play("crouchInteract", null, null).loop(null), 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "Dear prisonner, || Fisherman's Letter", null), null, null, null), 0, null);
        gc.cm.__add(__anon_24693, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "Tired of killing the same monsters over and over?", null), null, null, null), 0, null);
        gc.cm.__add(__anon_24695, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "Bored by the landscapes of this small island?", null), null, null, null), 0, null);
        gc.cm.__add(__anon_24697, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "Well, I definitely am.", null), null, null, null), 0, null);
        gc.cm.__add(__anon_24699, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "I think we can help each other.", null), null, null, null), 0, null);
        gc.cm.__add(__anon_24701, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "Meet me in the sewers, where I’m restocking for food.", null), null, null, null), 0, null);
        gc.cm.__add(__anon_24703, 0, "");
        gc.cm.__add(() -> this.onCompleteCine(), 0, null);
        gc.cm.__add(() -> gc.destroyed = true, 0, null);
        gc.onSkip = this.onCompleteCine;
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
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

    public function show(): Void {
        this.isActive = true;
        this.visible = true;
    }

    public function hide(): Void {
        this.isActive = false;
        this.visible = false;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TentacleNote.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TentacleNote.__clid;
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
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.TentacleNote.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isActive = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isActive = input2.get(inPos2) != 0;
    }

    public static function __anon_24687(): Void {
    }

    public static function __anon_24688(): Void {
    }

    public static function __anon_24693(): Void {
    }

    public static function __anon_24695(): Void {
    }

    public static function __anon_24697(): Void {
    }

    public static function __anon_24699(): Void {
    }

    public static function __anon_24701(): Void {
    }

    public static function __anon_24703(): Void {
    }
}
