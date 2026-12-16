// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;

class BankDoorSign extends en.Interactive {
    public static var __eclids: Array<Int> = [35093, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.BankDoorSign);

    public var droppedKey: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.droppedKey = false;
        super(lvl, x, y);
        this.activationPriority = 1.0;
        this.radius = 12.0;
        this.hei = this.radius * 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public override function init(): Void {
        var var34: Int;
        super.init();
        var var8: en.inter.door.BankNpcDoor = (pr.Level.inlineL41(this._level.entitiesByClass, 28307) : Array<Dynamic>)[0];
        if (var8 == null) {
            var34 = this.dir;
        } else {
            var34 = ((var8.cx + var8.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var45: Int = (var34 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var45) {
            this.onDirChange(var45);
        }
        this.dir = var45;
        if (cast(pr.Game.ME.getBiomeVisitCount("Bank"), Int) > 1 && !this.droppedKey) {
            this.droppedKey = true;
            var key: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, tool.InventItem.fromItem("BankFloor1Keycard", null), true, false);
            key.init();
            key.dx = 0.65;
            key.dy = -0.6;
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/drop_key.wav", hxd.res.Sound) : hxd.res.Sound), (key.cx + key.xr) * 24.0, (key.cy + key.yr) * 24.0 - key.hei * 0.5, null, null, null);
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.fx, "collectorDoorSign", null, null, null, null, null, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get("Inspecter", null), null, null);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        super.onActivate(by, longPress);
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(() -> by.lookAt(this), 0, null);
        gc.cm.__add(function() { by.spr.get_anim().play("remain", null, null).loop(null); }, 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U28_BANKER_SIGN_DIALOG_1", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(function() { by.spr.get_anim().play("what", null, null); }, 0, null);
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U28_BANKER_SIGN_DIALOG_2", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.say(GetText.inlineL113(Lang.t, "U28_BANKER_SIGN_DIALOG_3", null), null, null, null), 0, null);
        gc.cm.__add(function() {}, 0, "");
        gc.cm.__add(() -> by.closeSay(), 0, null);
        gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.BankDoorSign.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.BankDoorSign.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.droppedKey ? 1 : 0);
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
        schema.fieldsNames.push("droppedKey");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.BankDoorSign.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.droppedKey = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.droppedKey = __ctx.input.get(__ctx.inPos++) != 0;
    }

    public static function __anon_23221(): Void {
    }

    public static function __anon_23224(): Void {
    }

    public static function __anon_23226(): Void {
    }
}
