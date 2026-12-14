// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import ui.HUD;
class CardLockedDoor extends en.inter.door.LockedDoor {
    public static var __eclids: Array<Int> = [63440, 13827, 30924, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.CardLockedDoor);

    public var heroHasCard: Bool;

    public function new(lvl: pr.Level, cx: Int, cy: Int, key: String, customId: String) {
        super(lvl, cx, cy, key, customId);
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast hxd.Res.get_loader().loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var keyKind2: String = this.keyKind;
        switch (keyKind2) {
            case "BankFloor1Keycard":
                super.initDoorSkin("entrance/floor1Door", "entrance/floor1DoorSide", "entrance/hingefloor1Door", null, null, this._level.slib);
            case "BankFloor2Keycard":
                super.initDoorSkin("entrance/floor2Door", "entrance/floor2DoorSide", "entrance/hingefloor2Door", null, null, this._level.slib);
            case "BankFloor3Keycard":
                super.initDoorSkin("entrance/floor3Door", "entrance/floor3DoorSide", "entrance/hingefloor3Door", null, null, this._level.slib);
        }
        this.gradient.alpha = 0.3;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.applyAttackResult(a);
        if (this._closed && !this._breakable && a.sourceWeapon != null && Std.is(a.sourceWeapon, tool.weap.ThrowingSpearWeapon)) {
            var cd2: tool.Cooldown = this.cd;
            var var24: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(635437056);
            if (get2 == null || var24 >= get2.frames || !false) {
                if (var24 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var24;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(635437056, var24);
                        cd2.fastCheck.set(635437056, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "resetTpItems") {
            this._level.game.hero.resetTpItems();
        }
    }

    public override function minimapTracking(): Void {
        var var3: LevelMap;
        super.minimapTracking();
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        if (!var3.hasMarker("NoMinimap", this.cx, this.cy)) {
            var minimapSpriteId: String = "";
            var keyKind2: String = this.keyKind;
            switch (keyKind2) {
                case "BankFloor1Keycard":
                    minimapSpriteId = "minimapLockDoorBank1";
                case "BankFloor2Keycard":
                    minimapSpriteId = "minimapLockDoorBank2";
                case "BankFloor3Keycard":
                    minimapSpriteId = "minimapLockDoorBank3";
            }
            if (!this.heroHasCard) {
                HUD.ME.minimap.track(this, null, minimapSpriteId, null, null, null, null, null);
            } else {
                HUD.ME.minimap.track(this, null, minimapSpriteId, null, true, null, null, null);
                HUD.ME.minimap.focusOnFullscreen(this);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.CardLockedDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.door.CardLockedDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.heroHasCard ? 1 : 0);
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
        schema.fieldsNames.push("heroHasCard");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.CardLockedDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.heroHasCard = input2.get(inPos2) != 0;
    }
}
