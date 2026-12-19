// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class TrainingMobSwitch extends en.Interactive {
    public static var __eclids: Array<Int> = [43840, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TrainingMobSwitch);

    public var isActivated: Bool;
    public var hasLinkedSpawners: Bool;
    public var linkedSpawners: Array<en.inter.TrainingMobSpawnerStatue>;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.linkedSpawners = ([] : Array<en.inter.TrainingMobSpawnerStatue>);
        this.hasLinkedSpawners = false;
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "switchMobGlow", null, null, null, null, null, null);
        super.setGlowColor(16744448, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.hasLinkedSpawners) {
            for (spawner in (cast pr.Level.inlineL41(this._level.entitiesByClass, 33156) : Array<en.inter.TrainingMobSpawnerStatue>)) {
                var var13: Room;
                if (spawner._level == null) {
                    var13 = null;
                } else {
                    var var14: LevelMap;
                    if (spawner._level == null) {
                        var14 = null;
                    } else {
                        var14 = spawner._level.map;
                    }
                    var13 = var14.getRoomAt(spawner.cx, spawner.cy);
                }
                var var15: Room;
                if (this._level == null) {
                    var15 = null;
                } else {
                    var var25: LevelMap;
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    var15 = var25.getRoomAt(this.cx, this.cy);
                }
                if (var13 == var15) {
                    this.linkedSpawners.push(spawner);
                }
            }
            this.hasLinkedSpawners = true;
        }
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

    public function disable(): Void {
        this.isActivated = true;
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
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchMob") {
            spr2.groupName = "switchMob";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var51: LibGroup;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var51 == null) {
                var21 = null;
            } else {
                var21 = var51.frames[0];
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

    public function enable(): Void {
        this.isActivated = false;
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
                var pivot2: SpritePivot;
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchMobGlow") {
            spr2.groupName = "switchMobGlow";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            var var16: LibGroup;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            var var51: LibGroup;
            if (groupName3 == null) {
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
            var var21: FrameData;
            if (var51 == null) {
                var21 = null;
            } else {
                var21 = var51.frames[0];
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

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.fx.activateATSwitch(this, 16744448);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), 16744448);
        for (spawner in this.linkedSpawners) {
            if (!spawner.hasSpawned) {
                spawner.spawnMob();
            }
        }
        this.disable();
        this.delayer.addS(null, this.enable, 0.5);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingMobSwitch.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TrainingMobSwitch.__clid;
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
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("isActivated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.TrainingMobSwitch.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasLinkedSpawners = false;
        this.linkedSpawners = ([] : Array<en.inter.TrainingMobSpawnerStatue>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.isActivated = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
