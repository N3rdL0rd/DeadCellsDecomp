// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Harpoon extends en.Interactive {
    public static var __eclids: Array<Int> = [6581, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Harpoon);

    public var isActivated: Bool;
    public var target: en.Mob;
    public var door: en.inter.door.TriggeredDoor;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "todoRed", null, null, null, null, null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.isActivated;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.distance = 24.0;
        e.addActivate(GetText.inlineL113(Lang.t, "Activer", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this.isActivated = true;
        var bu: en.inter.Harpoon.HarpoonBullet = new en.inter.Harpoon.HarpoonBullet(this, this.target, this.door);
        bu.init();
        this.door.open(((this.cx + this.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1), null, null);
        this._level.viewport.track(this, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Harpoon.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Harpoon.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.isActivated ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.target);
        __ctx.addKnownRef(this.door);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("target");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Mob"));
        schema.fieldsNames.push("door");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.door.TriggeredDoor"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Harpoon.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isActivated = input2.get(inPos2) != 0;
        this.target = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
        this.door = (cast __ctx.getRef(en.inter.door.TriggeredDoor, en.inter.door.TriggeredDoor.__clid) : en.inter.door.TriggeredDoor);
    }
}

class HarpoonBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [29989, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Harpoon.HarpoonBullet);

    public function new(from: Entity, target: Entity, door: en.inter.door.TriggeredDoor) {
        var dx: Float = (target.cx + target.xr) * 24.0 - (from.cx + from.xr) * 24.0;
        var dy: Float = (target.cy + target.yr) * 24.0 - target.hei * 0.5 - ((from.cy + from.yr) * 24.0 - from.hei * 0.5);
        var da: Float = Math.atan2(dy, dx);
        super(from, tool.atk.AttackUtils.createFromHero(pr.Game.ME.hero, 1, null), da, null, null);
        this.ignoreWalls = true;
        this.maxDist = 99999.0;
        this.isAlwaysUpdated = true;
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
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
        if (spr2.groupName != "saw") {
            spr2.groupName = "saw";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            spr2.frameData = var21;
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
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Harpoon.HarpoonBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Harpoon.HarpoonBullet.__clid;
    }
}
