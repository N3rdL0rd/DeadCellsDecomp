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
class TrainingArmoryButton extends en.Interactive {
    public static var __eclids: Array<Int> = [6096, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TrainingArmoryButton);

    public var isActivated: Bool;
    public var linkedSpawners: Array<en.inter.RandomWeaponSpawner>;
    public var hasLinkedSpawners: Bool;
    public var spawnedItemsWaves: Array<Array<en.inter.ItemDrop>>;
    public var flushLimit: Int;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        this.flushLimit = 2;
        this.spawnedItemsWaves = [];
        this.hasLinkedSpawners = false;
        this.linkedSpawners = ([] : Array<en.inter.RandomWeaponSpawner>);
        super(lvl, x, y);
        this.hei = 31.200000000000003;
        this.isActivated = false;
    }

    public override function init(): Void {
        super.init();
        super.setAffectS(31, 99999.0);
    }

    public override function postUpdate(): Void {
        var var23: Float;
        super.postUpdate();
        if (!this.hasLinkedSpawners) {
            for (spawner in (cast pr.Level.inlineL41(this._level.entitiesByClass, 63211) : Array<en.inter.RandomWeaponSpawner>)) {
                var23 = spawner.cx + spawner.xr - (this.cx + this.xr);
                if ((var23 < 0.0 ? -var23 : var23) < 2.0) {
                    this.linkedSpawners.push(spawner);
                }
            }
            this.hasLinkedSpawners = true;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, "switchCopper", null, null, null, null, null, null);
        super.setGlowColor(10946356, null, null, null);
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
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var51: LibGroup;
        var var21: FrameData;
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
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchCopper_off") {
            spr2.groupName = "switchCopper_off";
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
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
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
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var51: LibGroup;
        var var21: FrameData;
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
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "switchCopper") {
            spr2.groupName = "switchCopper";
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
                var51 = lib2.currentGroup;
            } else {
                var51 = lib2.groups.get(groupName3);
            }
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

    public function respawnItems(): Void {
        for (spawner in this.linkedSpawners) {
            this.delayer.addF(null, spawner.respawnInArmory, spawner.spawnDelayF);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var20: Room;
        var var21: LevelMap;
        var var64: Room;
        var var66: LevelMap;
        var var31: Room;
        var var72: LevelMap;
        var itemCd: tool.Cooldown;
        var var81: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var105: Float;
        super.onActivate(by, lp);
        this.flush();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/temple_switch.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.fx.activateATSwitch(this, 10946356);
        this._level.fx.radiusATSwitch(super.get_headX(), super.get_headY(), 10946356);
        if (this._level == null) {
            var20 = null;
        } else {
            if (this._level == null) {
                var21 = null;
            } else {
                var21 = this._level.map;
            }
            var20 = var21.getRoomAt(this.cx, this.cy);
        }
        if (var20 == null) {
            return;
        }
        var droppedItems: Array<en.inter.ItemDrop> = new Array();
        for (item in (cast pr.Level.inlineL41(this._level.entitiesByClass, 21201) : Array<en.inter.ItemDrop>)) {
            if (item._level == null) {
                var64 = null;
            } else {
                if (item._level == null) {
                    var66 = null;
                } else {
                    var66 = item._level.map;
                }
                var64 = var66.getRoomAt(item.cx, item.cy);
            }
            if (this._level == null) {
                var31 = null;
            } else {
                if (this._level == null) {
                    var72 = null;
                } else {
                    var72 = this._level.map;
                }
                var31 = var72.getRoomAt(this.cx, this.cy);
            }
            if (var64 == var31) {
                itemCd = item.cd;
                var81 = Math.ffloor(item.cd.baseFps * 1000.0) / 1000.0;
                get2 = itemCd.fastCheck.get(425721856);
                if (get2 == null || !(var81 < get2.frames) || !false) {
                    if (var81 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            itemCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            itemCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var81;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(425721856, var81);
                            itemCd.fastCheck.set(425721856, cdInst);
                            itemCd.cdList.push(cdInst);
                        }
                    }
                }
                var105 = item.cx + item.xr - (this.cx + this.xr);
                if ((var105 < 0.0 ? -var105 : var105) < 3.0) {
                    item.inArmory = false;
                    item.hasGravity = true;
                    item.deinterlaceBumpStrength = 0.5;
                    droppedItems.push(item);
                }
            }
        }
        this.spawnedItemsWaves.unshift(droppedItems);
        this.disable();
        this.delayer.addS(null, this.respawnItems, 0.1);
        this.delayer.addS(null, this.enable, 0.5);
    }

    public function flush(): Void {
        if (this.spawnedItemsWaves.length >= this.flushLimit) {
            for (item in (cast this.spawnedItemsWaves[this.flushLimit - 1] : Array<en.inter.ItemDrop>)) {
                item.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingArmoryButton.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TrainingArmoryButton.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.linkedSpawners = ([] : Array<en.inter.RandomWeaponSpawner>);
        this.hasLinkedSpawners = false;
        
        this.spawnedItemsWaves = [];
        this.flushLimit = 2;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
