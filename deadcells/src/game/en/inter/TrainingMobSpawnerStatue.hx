// This file has been completely decompiled.
package en.inter;

import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
import shader.Stone;
import ui.sel.TrainingMobSelector;

class TrainingMobSpawnerStatue extends en.Interactive {
    public static var __eclids: Array<Int> = [33156, 47977, 38538];

    public var trainingMobs: Array<Rows.MobRow> = ([] : Array<Rows.MobRow>);
    public var selectedMob: String;
    public var spawnedMob: en.Mob;
    public var offsetY: Float = 0.5;
    public var frontLight: tool.EntityLight;
    public var backLight: tool.EntityLight;
    public var hasSpawned: Bool;

    public function new(lvl: pr.Level, cx: Int, cy: Int) {
        super(lvl, cx, cy);
        this.xr = 0.5;
        super.disableAllPhysics();
        this.isAlwaysUpdated = true;
        this.selectedMob = "Zombie";
    }

    public function get_training(): tool.training.TrainingMode {
        return this._level.game.training;
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.updateStatueVisual();
        this.frontLight = super.createConfLight("MobSpawnerOn");
        this.frontLight.offX = 20.0;
        this.frontLight.l.visibilityGroup = 1;
        this.frontLight.globalAlpha = 1.0;
        this.backLight = super.createConfLight("MobSpawnerOff");
        this.backLight.offX = -20.0;
        this.backLight.offY = -20.0;
        this.backLight.l.visibilityGroup = 1;
        this.backLight.globalAlpha = 1.0;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            return !this.hasSpawned;
        }
        return false;
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Select a mob || Mob select", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.spawnUI();
    }

    public function spawnUI(): Void {
        new TrainingMobSelector([0, 1, 2, 3, 4], this.onCloseUI);
    }

    public function onCloseUI(selectedMob: String): Void {
        this.selectedMob = selectedMob;
        this.updateStatueVisual();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.hasSpawned) {
            var spawnedMob: en.Mob = this.spawnedMob;
            flag = !(spawnedMob.life > 0 && !spawnedMob.destroyed);
        } else {
            flag = false;
        }
        if (flag) {
            this.onMobKilled();
        }
    }

    public function spawnMob(): Void {
        if (this.selectedMob == "NoMob") {
            return;
        }
        this.spawnedMob = en.Mob.create(this.selectedMob, this._level, this.cx, this.cy, this.get_training().getDmgTier(), this.get_training().getLifeTier());
        this.hasSpawned = true;
        this.visible = false;
        this.frontLight.globalAlpha = 0.0;
        this.backLight.globalAlpha = 0.0;
        this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, null);
    }

    public function onMobKilled(): Void {
        this.hasSpawned = false;
        this.visible = true;
        this.frontLight.globalAlpha = 1.0;
        this.backLight.globalAlpha = 1.0;
        this._level.fx.statueExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10197915, 14671839, this.radius * 2.0, this.hei, (this.cy + this.yr) * 24.0, null);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/env/item_break2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
    }

    public function updateStatueVisual(): Void {
        if (this.spr != null) {
            this._level.scroller.removeChild(this.spr);
        }
        if (this.selectedMob == null) {
            return;
        }
        var selectedMob: String = this.selectedMob;
        var offsetY: Float = switch (selectedMob) {
            case "BatDasher", "BatDasherPurple", "BatKamikaze", "BoilerRoom", "Fly", "GoldenBatKamikaze", "NoMob", "Shielder", "Spawner": 1.0;
            default: 0.5;
        }
        this.offsetY = offsetY;
        if (this.selectedMob == "NoMob") {
            var loreAtlas: libs.heaps.slib.SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.Lore);
            if (loreAtlas != null) {
                var centerFactorX: Null<Float>;
                centerFactorX = 0.5;
                var centerFactorY: Null<Float>;
                centerFactorY = (0 : Float);
                if (centerFactorY == null) {
                    centerFactorY = 0.0;
                }
                if (centerFactorX == null) {
                    centerFactorX = 0.0;
                }
                var hSprite: libs.heaps.slib.HSprite;
                hSprite = new libs.heaps.slib.HSprite(loreAtlas, "dummyTrainingRoom", 0, null);
                if (null != null) {
                    null.addChild(hSprite);
                }
                var pivot2: libs.heaps.slib.SpritePivot;
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = cast(centerFactorX, Float);
                pivot2.centerFactorY = cast(centerFactorY, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                this.spr = hSprite;
            }
        } else {
            this.spr = Assets.getSprMob(this.selectedMob, false);
        }
        this._level.scroller.addChildAt(this.spr, Const.DP_ROOM_MAIN_BACK);
        this.spr.get_anim().stopWithoutStateAnims(null, null);
        var sprPivot: libs.heaps.slib.SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = this.offsetY;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        (cast this.spr.addShader(new shader.Stone(1.25, 3.0)) : shader.Stone);
        this.nrmShader = (cast this.spr.getShader(shader.NormalMap) : shader.NormalMap);
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        var spr2: libs.heaps.slib.HSprite = this.spr;
        var iPoint: h2d.col.IPoint;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null && spr2.frameData != null) {
            var frameData2: libs.heaps.slib.FrameData = spr2.frameData;
            spr2.rawTile.setPosition(frameData2.x, frameData2.y);
            spr2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            iPoint = new h2d.col.IPoint();
            var pivot3: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot3.isUndefined && !pivot3.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX + realX2);
                iPoint.y = -Std.int(spr2.pivot.coordY + realY2);
            } else {
                var pivot4: libs.heaps.slib.SpritePivot;
                pivot4 = spr2.pivot;
                if (!pivot4.isUndefined && pivot4.usingFactor) {
                    iPoint.x = -Std.int(realWid2 * spr2.pivot.centerFactorX + realX2);
                    iPoint.y = -Std.int(realHei2 * spr2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = spr2.rawTile.width;
            var rawTileHeight: Float = spr2.rawTile.height;
            iPoint = new h2d.col.IPoint();
            var pivot5: libs.heaps.slib.SpritePivot = spr2.pivot;
            if (!pivot5.isUndefined && !pivot5.usingFactor) {
                iPoint.x = -Std.int(spr2.pivot.coordX);
                iPoint.y = -Std.int(spr2.pivot.coordY);
            } else {
                var pivot6: libs.heaps.slib.SpritePivot;
                pivot6 = spr2.pivot;
                if (!pivot6.isUndefined && pivot6.usingFactor) {
                    iPoint.x = -Std.int(rawTileWidth * spr2.pivot.centerFactorX);
                    iPoint.y = -Std.int(rawTileHeight * spr2.pivot.centerFactorY);
                }
            }
        }
        spr2.rawTile.dx = iPoint.x;
        spr2.rawTile.dy = iPoint.y;
        this.hei = spr2.rawTile.height;
        var spr3: libs.heaps.slib.HSprite = this.spr;
        var iPoint2: h2d.col.IPoint;
        if (!spr3.destroyed && spr3.lib != null && spr3.groupName != null && spr3.frameData != null) {
            var frameData3: libs.heaps.slib.FrameData = spr3.frameData;
            spr3.rawTile.setPosition(frameData3.x, frameData3.y);
            spr3.rawTile.setSize(frameData3.wid, frameData3.hei);
            var realX3: Float = frameData3.realX;
            var realY3: Float = frameData3.realY;
            var realWid3: Float = frameData3.realWid;
            var realHei3: Float = frameData3.realHei;
            iPoint2 = new h2d.col.IPoint();
            var pivot7: libs.heaps.slib.SpritePivot = spr3.pivot;
            if (!pivot7.isUndefined && !pivot7.usingFactor) {
                iPoint2.x = -Std.int(spr3.pivot.coordX + realX3);
                iPoint2.y = -Std.int(spr3.pivot.coordY + realY3);
            } else {
                var pivot8: libs.heaps.slib.SpritePivot;
                pivot8 = spr3.pivot;
                if (!pivot8.isUndefined && pivot8.usingFactor) {
                    iPoint2.x = -Std.int(realWid3 * spr3.pivot.centerFactorX + realX3);
                    iPoint2.y = -Std.int(realHei3 * spr3.pivot.centerFactorY + realY3);
                }
            }
        } else {
            var rawTileWidth2: Float = spr3.rawTile.width;
            var rawTileHeight2: Float = spr3.rawTile.height;
            iPoint2 = new h2d.col.IPoint();
            var pivot9: libs.heaps.slib.SpritePivot = spr3.pivot;
            if (!pivot9.isUndefined && !pivot9.usingFactor) {
                iPoint2.x = -Std.int(spr3.pivot.coordX);
                iPoint2.y = -Std.int(spr3.pivot.coordY);
            } else {
                var pivot10: libs.heaps.slib.SpritePivot;
                pivot10 = spr3.pivot;
                if (!pivot10.isUndefined && pivot10.usingFactor) {
                    iPoint2.x = -Std.int(rawTileWidth2 * spr3.pivot.centerFactorX);
                    iPoint2.y = -Std.int(rawTileHeight2 * spr3.pivot.centerFactorY);
                }
            }
        }
        spr3.rawTile.dx = iPoint2.x;
        spr3.rawTile.dy = iPoint2.y;
        this.radius = spr3.rawTile.width >> 1;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TrainingMobSpawnerStatue.__eclids;
    }
}
