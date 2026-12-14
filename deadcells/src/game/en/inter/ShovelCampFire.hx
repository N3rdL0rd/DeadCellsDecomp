// This file has been completely decompiled.
package en.inter;

import cine.ShovelSleep;
import level.LevelAudio;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GradientHiLo;

class ShovelCampFire extends en.Interactive {
    public static var __eclids: Array<Int> = [61907, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ShovelCampFire);

    public var activated: Bool;
    public var fire: HSprite;
    public var fireSfx: hxd.snd.Channel;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.activated = false;
        super(lvl, x, y);
        this.activated = false;
        this.hei = 16.799999999999997;
        this.radius = 12.0;
        this.baseWeight = 0.0;
        super.initLife(3.0, null);
        this.ignoreDetection = true;
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        super.setAffectS(26, 99999.0, 0.0, null);
        super.setAffectS(21, 99999.0, 0.0, null);
        super.setAffectS(25, 99999.0, 0.0, null);
        this.bumpResistance = 1000.0;
    }

    public override function onFocus(): Void {
        if (!this.canBeActivated(this._level.game.hero)) {
            return;
        }
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "U32_SHOVEL_SLEEP", null), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return super.canBeActivated(by) && this.activated == false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.activated = true;
        new ShovelSleep(by, this);
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var friendAtlas: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Friends);
        super.initSprite(friendAtlas, "SKR_firecampStone", 0.5, cast 1, Const.DP_ROOM_MAIN, true, null, null);
        var fxLevelFire: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.LevelFire);
        var hSprite: HSprite = new HSprite(fxLevelFire, "fxLHFireSmall", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.fire = hSprite;
        this._level.scroller.addChildAt(this.fire, Const.DP_ROOM_MAIN_FX);
        var fire2: HSprite = this.fire;
        fire2.posChanged = true;
        fire2.x = (this.cx + this.xr) * 24.0;
        fire2.posChanged = true;
        fire2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var firePivot: SpritePivot = this.fire.pivot;
        firePivot.centerFactorX = 0.6;
        firePivot.centerFactorY = 0.5;
        firePivot.usingFactor = true;
        firePivot.isUndefined = false;
        this.fire.get_anim().play("fxLHFireSmall", null, null).loop(null);
        var anim: AnimManager = this.fire.get_anim();
        var var88: Float = 0.4 + Math.random() * 0.19999999999999996;
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = var88;
        }
        (cast this.fire.addShader(new GradientHiLo(16753152, 16769570, null)) : GradientHiLo);
        this.fireSfx = this._level.lAudio.addAmbientPoint((cast hxd.Res.get_loader().loadCache("sfx/inter/loreroom_shovelknight_campfire.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null);
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        if (this.activated && a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.Shovel)) {
            super.applyAttackResult(a);
            return;
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var i: tool.InventItem;
        var id: en.inter.ItemDrop;
        var id1: en.inter.ItemDrop;
        var id11: en.inter.ItemDrop;
        if (!this.activated || a.sourceWeapon == null || !Std.is(a.sourceWeapon, tool.weap.Shovel)) {
            return;
        }
        super.colorBlink(16767334, cast 1, 0.25);
        var life2: Int = this.life;
        switch (life2) {
            case 0:
                i = tool.InventItem.fromItem("BigGem", null);
                id = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id.init();
                id.onDropAsLoot();
                i = tool.InventItem.fromItem("MediumGem", null);
                id = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id.init();
                id.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("MediumGem", null);
                id1 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id1.init();
                id1.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id1.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("SmallGem", null);
                id11 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id11.init();
                id11.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id11.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("SmallGem", null);
                id = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id.init();
                id.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("SmallGem", null);
                id1 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id1.init();
                id1.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id1.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("SmallGem", null);
                id11 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id11.init();
                id11.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id11.dy = -(0.3 + Math.random() * 0.3);
            case 1:
                i = tool.InventItem.fromItem("MediumGem", null);
                id = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id.init();
                id.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("MediumGem", null);
                id1 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id1.init();
                id1.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id1.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("SmallGem", null);
                id11 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id11.init();
                id11.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id11.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("SmallGem", null);
                id = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id.init();
                id.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id.dy = -(0.3 + Math.random() * 0.3);
            case 2:
                i = tool.InventItem.fromItem("SmallGem", null);
                id = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id.init();
                id.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id.dy = -(0.3 + Math.random() * 0.3);
                i = tool.InventItem.fromItem("SmallGem", null);
                id1 = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, true, false);
                id1.init();
                id1.dx = (0.1 + Math.random() * 0.19999999999999998) * (Std.random(2) * 2 - 1);
                id1.dy = -(0.3 + Math.random() * 0.3);
        }
        super.onDamage(a);
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (Std.is(by, en.Hero)) {
            return super.canBeHitBy(by);
        }
        return false;
    }

    public override function onDie(): Void {
        var var11: Null<Int>;
        var fx2: Fx = this._level.fx;
        var var23: Float = this.cx + this.xr;
        var var34: Float = (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0);
        if (this.lastAtkData != null) {
            var11 = this.lastAtkData.dirSourceToTarget();
        } else {
            var11 = 0;
        }
        fx2.jarExplosion(var23 * 24.0, var34, 15704666, 8859423, var11);
        var lAudio2: LevelAudio = this._level.lAudio;
        var random2: Int = Std.random(4);
        var var19: hxd.res.Sound = switch (random2) {
            case 0: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break1.wav", hxd.res.Sound) : hxd.res.Sound);
            case 1: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound);
            case 2: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break3.wav", hxd.res.Sound) : hxd.res.Sound);
            default: (cast hxd.Res.get_loader().loadCache("sfx/env/item_break4.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var19, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
        super.onDie();
    }

    public override function fixedUpdate(): Void {
        this.dx = 0.0;
        this.dy = 0.0;
        this.bdx = 0.0;
        this.bdy = 0.0;
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ShovelCampFire.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ShovelCampFire.__clid;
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ShovelCampFire.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.activated = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.activated = input2.get(inPos2) != 0;
    }
}
