// This file has been completely decompiled.
package en.inter;

import cine.TakeControlCultist;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
class DeadCultist extends en.Interactive {
    public static var __eclids: Array<Int> = [31951, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.DeadCultist);

    public var hasBlueprintToDrop: Bool;
    public var hasBeenActivated: Bool;
    public var deadCultistID: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, deadCultistID: Int, dir: Int) {
        this.hasBeenActivated = false;
        this.hasBlueprintToDrop = true;
        super(lvl, x, y);
        super.disableAllPhysics();
        var var8: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var8) {
            this.onDirChange(var8);
        }
        this.dir = var8;
        this.deadCultistID = deadCultistID;
    }

    public override function init(): Void {
        var var4: User;
        super.init();
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        this.hasBlueprintToDrop = !var4.itemMeta.hasRevealedItem("Cultist");
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DeadCultist.atlas");
        var var29: String = "dead" + this.deadCultistID;
        var var30: Int = Const.DP_ROOM_MAIN_BACK;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, var29, 0.5, 0.5, var30, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DeadCultist0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().play("dead" + this.deadCultistID, null, null).stopOnLastFrame();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by) && this.hasBlueprintToDrop) {
            return !by.hasBlueprint("Cultist");
        }
        return false;
    }

    public override function onFocus(): Void {
        var var5: User;
        super.onFocus();
        if (this.hasBeenActivated || !this.hasBlueprintToDrop) {
            return;
        }
        if (this._level == null) {
            var5 = null;
        } else {
            var5 = this._level.game.user;
        }
        this.hasBlueprintToDrop = !var5.itemMeta.hasRevealedItem("Cultist");
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Inspecter", null), null, null);
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        if (this._level.game.hero.hasSkin(null, "Cultist")) {
            return;
        }
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Posséder", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.hasBeenActivated) {
            return;
        }
        HUD.ME.minimap.stopTracking(this);
        this.dropSkin();
        this.hasBeenActivated = true;
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return !this._level.game.hero.hasSkin(null, "Cultist");
    }

    public override function onActivateHomunculus(hom: en.Homunculus): Void {
        super.onActivateHomunculus(hom);
        new TakeControlCultist(this._level.game.hero, hom, this, () -> this.destroy());
    }

    public function dropSkin(): Void {
        var e: en.loot.Blueprint = new en.loot.Blueprint(this._level, this.cx, this.cy, "Cultist");
        e.init();
        e.dx = this.dir * 0.2;
        e.dy = -0.2;
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = 0.3 * this.cd.baseFps;
        if (cd2.fastCheck.exists(840957952)) {
            var9 = true;
        } else {
            var var28: Float = Math.ffloor(var25 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(840957952);
            if (get2 == null || var28 >= get2.frames || !false) {
                if (var28 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var28;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(840957952, var28);
                        cd2.fastCheck.set(840957952, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var offsetX: Int = 0;
            var offsetY: Int = 0;
            var deadCultistID2: Int = this.deadCultistID;
            switch (deadCultistID2) {
                case 1:
                    offsetX = 0;
                    offsetY = 0;
                case 2:
                    offsetX = 12 * this.dir;
                    offsetY = 0;
                case 3:
                    offsetX = 0;
                    offsetY = -24;
            }
            this._level.fx.bloodDrop(this, (this.cx + this.xr) * 24.0 + offsetX + Math.random() * 9.0 * (Std.random(2) * 2 - 1), (this.cy + this.yr) * 24.0 - this.hei * 0.5 + offsetY + (-10.0 + Math.random() * 20.0));
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.DeadCultist.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.DeadCultist.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.hasBlueprintToDrop ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var15: Int = (this.hasBeenActivated ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var15;
        var deadCultistID2: Int = this.deadCultistID;
        if (deadCultistID2 >= 0 && deadCultistID2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = deadCultistID2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), deadCultistID2);
            @:privateAccess out6.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hasBlueprintToDrop");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hasBeenActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("deadCultistID");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.DeadCultist.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasBlueprintToDrop = true;
        this.hasBeenActivated = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasBlueprintToDrop = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.hasBeenActivated = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var20: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var22: Int = input4.get(inPos4);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.deadCultistID = var22;
    }
}
