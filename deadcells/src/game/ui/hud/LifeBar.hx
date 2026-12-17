// This file has been completely decompiled.
package ui.hud;

import libs.heaps.HParticle;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.Text;
import ui.hud.LifeBar.State as Pkg_ui_hud_LifeBar_State;
import ui.hud.LifeBarColorMode;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import libs.Cooldown.__ClosureCtx_24504;
class State {
    public var maxLife: Float;
    public var life: Float;
    public var recover: Float;
    public var bonusLife: Float;
    public var outerWid: Int;
    public var outerHei: Int;

    public function new() {
    }

    public function load(o: ui.hud.LifeBar.State): Void {
        this.maxLife = o.maxLife;
        this.life = o.life;
        this.recover = o.recover;
        this.bonusLife = o.bonusLife;
        this.outerWid = o.outerWid;
        this.outerHei = o.outerHei;
    }
}

class LifeBar extends h2d.Object<h2d.TileGroup.ScaleGrid> {
    public var curState: Pkg_ui_hud_LifeBar_State;
    public var oldState: Pkg_ui_hud_LifeBar_State;
    public var stateFade: Float;
    public var freezed: Bool;
    public var buffFlow: h2d.Flow;
    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }
    public var lowLife: Bool;
    public var bg: h2d.TileGroup.ScaleGrid;
    public var border: h2d.TileGroup.ScaleGrid;
    public var sb: HSpriteBatch;
    public var sbAdd: HSpriteBatch;
    public var beLeft: HSpriteBE;
    public var beRight: HSpriteBE;
    public var beFull: HSpriteBE;
    public var beRecover: HSpriteBE;
    public var beBonus: HSpriteBE;
    public var beBonusRight: HSpriteBE;
    public var iconTacticLimit: HSprite;
    public var iconSurvivalLimit: HSprite;
    public var beHealZone: HSpriteBE;
    public var beHealGrad: HSpriteBE;
    public var fInfection: h2d.Flow;
    public var healTrail: Float;
    public var colorMode: LifeBarColorMode;
    public var label: Text;
    public var isInit: Bool;
    public var lastHealTime: Float;

    public function new(colorMode: LifeBarColorMode, p: h2d.Object<Dynamic>) {
        var oldStateLife2: Float;
        var oldStateLife3: Float;
        var oldStateLife4: Float;
        var oldStateLife5: Float;
        if (colorMode == null) {
            colorMode = LifeBarColorMode.Normal;
        }
        this.lastHealTime = 0.0;
        super(p);
        this.stateFade = 1.0;
        this.curState = new Pkg_ui_hud_LifeBar_State();
        this.oldState = new Pkg_ui_hud_LifeBar_State();
        this.colorMode = colorMode;
        this.bg = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxHud", 0, (null : libs.heaps.slib.TileFlipMode)), 2, 2, this);
        var v02: Null<Float> = (cast Data.gui.byId.get("hud_bgOpacity") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "hud_bgOpacity";
        }
        this.bg.alpha = cast(v02, Float);
        this.border = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile(this.getBoxName(), 0, (null : libs.heaps.slib.TileFlipMode)), 2, 2, this);
        var assetsUi10: SpriteLib = Assets.ui;
        if (assetsUi10.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sb = new HSpriteBatch(assetsUi10.pages[0], this);
        this.sb.hasRotationScale = true;
        var assetsUi: SpriteLib = Assets.ui;
        if (assetsUi.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbAdd = new HSpriteBatch(assetsUi.pages[0], this);
        this.sbAdd.hasRotationScale = true;
        this.sbAdd.blendMode = h2d.BlendMode.Add;
        var assetsUi2: SpriteLib = Assets.ui;
        var sb7: HSpriteBatch = this.sb;
        var startEndName2: String = this.getStartEndName();
        var var35: Null<Int> = 0;
        var var26: Null<Float> = cast 1;
        if (var26 == null) {
            var26 = 0.0;
        }
        if (var35 == null) {
            var35 = 0;
        }
        if (sb7.tile.isDisposed() && assetsUi2.pages.length == 1) {
            sb7.tile.setTexture(assetsUi2.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sb7, assetsUi2, startEndName2, var35);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(var26, Float);
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        hSpriteBE.updateTile();
        this.beLeft = hSpriteBE;
        var assetsUi3: SpriteLib = Assets.ui;
        var sb2: HSpriteBatch = this.sb;
        var startEndName: String = this.getStartEndName();
        if (sb2.tile.isDisposed() && assetsUi3.pages.length == 1) {
            sb2.tile.setTexture(assetsUi3.pages[0].innerTex);
        }
        var hSpriteBE2: HSpriteBE = new HSpriteBE(sb2, assetsUi3, startEndName, 0);
        var pivot3: SpritePivot = hSpriteBE2.pivot;
        pivot3.centerFactorX = 0.0;
        pivot3.centerFactorY = 0.0;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        hSpriteBE2.updateTile();
        this.beRight = hSpriteBE2;
        var assetsUi4: SpriteLib = Assets.ui;
        var sb3: HSpriteBatch = this.sb;
        var fullName: String = this.getFullName();
        if (sb3.tile.isDisposed() && assetsUi4.pages.length == 1) {
            sb3.tile.setTexture(assetsUi4.pages[0].innerTex);
        }
        var hSpriteBE3: HSpriteBE = new HSpriteBE(sb3, assetsUi4, fullName, 0);
        var pivot4: SpritePivot = hSpriteBE3.pivot;
        pivot4.centerFactorX = 0.0;
        pivot4.centerFactorY = 0.0;
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        hSpriteBE3.updateTile();
        this.beFull = hSpriteBE3;
        var assetsUi5: SpriteLib = Assets.ui;
        var sb4: HSpriteBatch = this.sb;
        if (sb4.tile.isDisposed() && assetsUi5.pages.length == 1) {
            sb4.tile.setTexture(assetsUi5.pages[0].innerTex);
        }
        var hSpriteBE4: HSpriteBE = new HSpriteBE(sb4, assetsUi5, "lifeDecay", 0);
        var pivot5: SpritePivot = hSpriteBE4.pivot;
        pivot5.centerFactorX = 0.0;
        pivot5.centerFactorY = 0.0;
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        hSpriteBE4.updateTile();
        this.beRecover = hSpriteBE4;
        var assetsUi6: SpriteLib = Assets.ui;
        var sb5: HSpriteBatch = this.sb;
        if (sb5.tile.isDisposed() && assetsUi6.pages.length == 1) {
            sb5.tile.setTexture(assetsUi6.pages[0].innerTex);
        }
        var hSpriteBE5: HSpriteBE = new HSpriteBE(sb5, assetsUi6, "lifeBonusFull", 0);
        var pivot6: SpritePivot = hSpriteBE5.pivot;
        pivot6.centerFactorX = 0.0;
        pivot6.centerFactorY = 0.0;
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        hSpriteBE5.updateTile();
        this.beBonus = hSpriteBE5;
        var assetsUi7: SpriteLib = Assets.ui;
        var sb6: HSpriteBatch = this.sb;
        if (sb6.tile.isDisposed() && assetsUi7.pages.length == 1) {
            sb6.tile.setTexture(assetsUi7.pages[0].innerTex);
        }
        var hSpriteBE6: HSpriteBE = new HSpriteBE(sb6, assetsUi7, "lifeBonusStartEnd", 0);
        var pivot7: SpritePivot = hSpriteBE6.pivot;
        pivot7.centerFactorX = 0.0;
        pivot7.centerFactorY = 0.0;
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        hSpriteBE6.updateTile();
        this.beBonusRight = hSpriteBE6;
        var assetsUi8: SpriteLib = Assets.ui;
        var sbAdd2: HSpriteBatch = this.sbAdd;
        if (sbAdd2.tile.isDisposed() && assetsUi8.pages.length == 1) {
            sbAdd2.tile.setTexture(assetsUi8.pages[0].innerTex);
        }
        var hSpriteBE7: HSpriteBE = new HSpriteBE(sbAdd2, assetsUi8, "walterWhite", 0);
        var pivot8: SpritePivot = hSpriteBE7.pivot;
        pivot8.centerFactorX = 0.0;
        pivot8.centerFactorY = 0.0;
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        hSpriteBE7.updateTile();
        this.beHealZone = hSpriteBE7;
        var assetsUi9: SpriteLib = Assets.ui;
        var sbAdd3: HSpriteBatch = this.sbAdd;
        if (sbAdd3.tile.isDisposed() && assetsUi9.pages.length == 1) {
            sbAdd3.tile.setTexture(assetsUi9.pages[0].innerTex);
        }
        var hSpriteBE8: HSpriteBE = new HSpriteBE(sbAdd3, assetsUi9, "alphaRamp", 0);
        var pivot9: SpritePivot = hSpriteBE8.pivot;
        pivot9.centerFactorX = 0.0;
        pivot9.centerFactorY = 0.0;
        pivot9.usingFactor = true;
        pivot9.isUndefined = false;
        hSpriteBE8.updateTile();
        this.beHealGrad = hSpriteBE8;
        var beHealGrad2: HSpriteBE = this.beHealGrad;
        var var74: Float = 16777215 >>> 16;
        var var75: Float = var74 + ((16776960 >>> 16) - var74) * 1.0;
        beHealGrad2.r = Std.int((var75 > 0.0 ? var75 + 0.5 : (var75 < 0.0 ? var75 - 0.5 : 0.0))) / 255.0;
        var var274: Float = 16777215 >>> 8 & 255;
        var var282: Float = var274 + ((16776960 >>> 8 & 255) - var274) * 1.0;
        beHealGrad2.g = Std.int((var282 > 0.0 ? var282 + 0.5 : (var282 < 0.0 ? var282 - 0.5 : 0.0))) / 255.0;
        var var294: Float = 16777215 & 255;
        var var300: Float = var294 + ((16776960 & 255) - var294) * 1.0;
        beHealGrad2.b = Std.int((var300 > 0.0 ? var300 + 0.5 : (var300 < 0.0 ? var300 - 0.5 : 0.0))) / 255.0;
        this.fInfection = new h2d.Flow(this);
        this.buffFlow = new h2d.Flow(this);
        this.buffFlow.set_visible(false);
        this.buffFlow.set_isVertical(false);
        this.buffFlow.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.buffFlow.set_verticalAlign(h2d.FlowAlign.Bottom);
        this.setSize(512, Std.int(16.0 * this.get_pixelScale()));
        var curStateMaxLife: Float = this.curState.maxLife;
        if (curStateMaxLife != 100.0) {
            this.curState.maxLife = 100.0;
            this.updateContent();
        }
        if (this.curState.life != 100.0) {
            var oldStateLife: Float = this.oldState.life;
            var var342: Float = (this.curState.life - oldStateLife) * this.stateFade + oldStateLife;
            this.curState.life = 100.0;
            this.updateContent();
            if (!this.isInit) {
                oldStateLife2 = this.oldState.life;
                if (var342 < (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2) {
                    oldStateLife3 = this.oldState.life;
                    this.onHeal(var342, (this.curState.life - oldStateLife3) * this.stateFade + oldStateLife3);
                }
                oldStateLife4 = this.oldState.life;
                if ((this.curState.life - oldStateLife4) * this.stateFade + oldStateLife4 < var342) {
                    oldStateLife5 = this.oldState.life;
                    this.onDamage(var342, (this.curState.life - oldStateLife5) * this.stateFade + oldStateLife5);
                }
            }
        }
        var curStateRecover: Float = this.curState.recover;
        if (curStateRecover != 25.0) {
            this.curState.recover = 25.0;
            this.updateContent();
        }
        this.healTrail = Math.POSITIVE_INFINITY;
    }

    public function setColorMode(colorMode: LifeBarColorMode): Void {
        var pivot2: SpritePivot;
        var var56: LibGroup;
        var var58: LibGroup;
        var var61: FrameData;
        var pivot3: SpritePivot;
        var var108: LibGroup;
        var var113: LibGroup;
        var var116: FrameData;
        var pivot4: SpritePivot;
        var var169: LibGroup;
        var var174: LibGroup;
        var var177: FrameData;
        this.colorMode = colorMode;
        var assetsUi: SpriteLib = Assets.ui;
        var boxName: String = this.getBoxName();
        this.border.tile = assetsUi.getTile(boxName, 0, (null : libs.heaps.slib.TileFlipMode));
        var beLeft2: HSpriteBE = this.beLeft;
        var startEndName: String = this.getStartEndName();
        var var16: Bool = false;
        var zzLib0: Dynamic = null;
        if (zzLib0 != null && beLeft2.lib != null) {
            var16 = true;
            if (startEndName == null) {
                beLeft2.groupName = null;
                beLeft2.group = null;
                beLeft2.frameData = null;
            }
            if (beLeft2.allocated && beLeft2.lib != null) {
                beLeft2.lib.removeChild(beLeft2);
            }
            beLeft2.lib = zzLib0;
            if (beLeft2.allocated) {
                beLeft2.lib.addChild(beLeft2);
            }
            if (beLeft2.pivot.isUndefined) {
                pivot2 = beLeft2.pivot;
                pivot2.centerFactorX = beLeft2.lib.defaultCenterX;
                pivot2.centerFactorY = beLeft2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                beLeft2.updateTile();
            }
        }
        if (startEndName != null && startEndName != beLeft2.groupName) {
            var16 = true;
            beLeft2.groupName = startEndName;
        }
        if (beLeft2.frame != 0) {
            var16 = true;
            beLeft2.frame = 0;
        }
        if (!beLeft2.destroyed && beLeft2.groupName != null && var16) {
            var lib3: SpriteLib = beLeft2.lib;
            var groupName2: String = beLeft2.groupName;
            if (groupName2 == null) {
                var56 = lib3.currentGroup;
            } else {
                var56 = lib3.groups.get(groupName2);
            }
            beLeft2.group = var56;
            var lib2: SpriteLib = beLeft2.lib;
            var groupName3: String = beLeft2.groupName;
            if (groupName3 == null) {
                var58 = lib2.currentGroup;
            } else {
                var58 = lib2.groups.get(groupName3);
            }
            if (var58 == null) {
                var61 = null;
            } else {
                var61 = var58.frames[0];
            }
            beLeft2.frameData = var61;
            if (beLeft2.frameData == null) {
                throw 'Unknown frame: ${beLeft2.groupName}(${0})';
            }
            beLeft2.updateTile();
            if (beLeft2.onFrameChange != null) {
                beLeft2.onFrameChange();
            }
        }
        var beRight2: HSpriteBE = this.beRight;
        var startEndName2: String = this.getStartEndName();
        var var78: Bool = false;
        var zzLib1: Dynamic = null;
        if (zzLib1 != null && beRight2.lib != null) {
            var78 = true;
            if (startEndName2 == null) {
                beRight2.groupName = null;
                beRight2.group = null;
                beRight2.frameData = null;
            }
            if (beRight2.allocated && beRight2.lib != null) {
                beRight2.lib.removeChild(beRight2);
            }
            beRight2.lib = zzLib1;
            if (beRight2.allocated) {
                beRight2.lib.addChild(beRight2);
            }
            if (beRight2.pivot.isUndefined) {
                pivot3 = beRight2.pivot;
                pivot3.centerFactorX = beRight2.lib.defaultCenterX;
                pivot3.centerFactorY = beRight2.lib.defaultCenterY;
                pivot3.usingFactor = true;
                pivot3.isUndefined = false;
                beRight2.updateTile();
            }
        }
        if (startEndName2 != null && startEndName2 != beRight2.groupName) {
            var78 = true;
            beRight2.groupName = startEndName2;
        }
        if (beRight2.frame != 0) {
            var78 = true;
            beRight2.frame = 0;
        }
        if (!beRight2.destroyed && beRight2.groupName != null && var78) {
            var lib4: SpriteLib = beRight2.lib;
            var groupName4: String = beRight2.groupName;
            if (groupName4 == null) {
                var108 = lib4.currentGroup;
            } else {
                var108 = lib4.groups.get(groupName4);
            }
            beRight2.group = var108;
            var lib5: SpriteLib = beRight2.lib;
            var groupName5: String = beRight2.groupName;
            if (groupName5 == null) {
                var113 = lib5.currentGroup;
            } else {
                var113 = lib5.groups.get(groupName5);
            }
            if (var113 == null) {
                var116 = null;
            } else {
                var116 = var113.frames[0];
            }
            beRight2.frameData = var116;
            if (beRight2.frameData == null) {
                throw 'Unknown frame: ${beRight2.groupName}(${0})';
            }
            beRight2.updateTile();
            if (beRight2.onFrameChange != null) {
                beRight2.onFrameChange();
            }
        }
        var beFull2: HSpriteBE = this.beFull;
        var fullName: String = this.getFullName();
        var var139: Bool = false;
        var zzLib2: Dynamic = null;
        if (zzLib2 != null && beFull2.lib != null) {
            var139 = true;
            if (fullName == null) {
                beFull2.groupName = null;
                beFull2.group = null;
                beFull2.frameData = null;
            }
            if (beFull2.allocated && beFull2.lib != null) {
                beFull2.lib.removeChild(beFull2);
            }
            beFull2.lib = zzLib2;
            if (beFull2.allocated) {
                beFull2.lib.addChild(beFull2);
            }
            if (beFull2.pivot.isUndefined) {
                pivot4 = beFull2.pivot;
                pivot4.centerFactorX = beFull2.lib.defaultCenterX;
                pivot4.centerFactorY = beFull2.lib.defaultCenterY;
                pivot4.usingFactor = true;
                pivot4.isUndefined = false;
                beFull2.updateTile();
            }
        }
        if (fullName != null && fullName != beFull2.groupName) {
            var139 = true;
            beFull2.groupName = fullName;
        }
        if (beFull2.frame != 0) {
            var139 = true;
            beFull2.frame = 0;
        }
        if (!beFull2.destroyed && beFull2.groupName != null && var139) {
            var lib6: SpriteLib = beFull2.lib;
            var groupName6: String = beFull2.groupName;
            if (groupName6 == null) {
                var169 = lib6.currentGroup;
            } else {
                var169 = lib6.groups.get(groupName6);
            }
            beFull2.group = var169;
            var lib7: SpriteLib = beFull2.lib;
            var groupName7: String = beFull2.groupName;
            if (groupName7 == null) {
                var174 = lib7.currentGroup;
            } else {
                var174 = lib7.groups.get(groupName7);
            }
            if (var174 == null) {
                var177 = null;
            } else {
                var177 = var174.frames[0];
            }
            beFull2.frameData = var177;
            if (beFull2.frameData == null) {
                throw 'Unknown frame: ${beFull2.groupName}(${0})';
            }
            beFull2.updateTile();
            if (beFull2.onFrameChange != null) {
                beFull2.onFrameChange();
            }
        }
    }

    public function getBoxName(): String {
        var var1: Int = Type.enumIndex(this.colorMode);
        switch (var1) {
            case 0:
                return "boxLife";
            case 1, 2:
                return "boxLifeBoss";
            default:
                return null;
        }
    }

    public function getStartEndName(): String {
        var var1: Int = Type.enumIndex(this.colorMode);
        switch (var1) {
            case 0:
                return "lifeStartEnd";
            case 1:
                return "lifeBossStartEnd";
            case 2:
                return "lifeBossModifiedStartEnd";
            default:
                return null;
        }
    }

    public function getFullName(): String {
        var var1: Int = Type.enumIndex(this.colorMode);
        switch (var1) {
            case 0:
                return "lifeFull";
            case 1:
                return "lifeFullBoss";
            case 2:
                return "lifeFullBossModified";
            default:
                return null;
        }
    }

    public function showBuff(icons: Array<h2d.Tile>): Void {
        this.buffFlow.set_visible(true);
        this.buffFlow.removeChildren();
        for (e in icons) {
            new h2d.Bitmap(e, this.buffFlow);
        }
    }

    public function hideBuff(): Void {
        this.buffFlow.set_visible(false);
    }

    public function enableText(): Void {
        if (this.label != null) {
            return;
        }
        this.label = Assets.makeText("???", 16777215, null, this);
        this.label.get_pixelScale = this.get_pixelScale;
        this.updateContent();
    }

    public function init(life: Null<Float>, max: Null<Float>): Void {
        var oldStateLife2: Float;
        var oldStateLife3: Float;
        var oldStateLife4: Float;
        var oldStateLife5: Float;
        var oldStateBonusLife2: Float;
        var var15: Bool;
        var oldStateBonusLife3: Float;
        this.isInit = true;
        if (max == null) {
            max = life;
        }
        var var5: Float = cast(max, Float);
        if (this.curState.maxLife != var5) {
            this.curState.maxLife = var5;
            this.updateContent();
        }
        var var17: Float = cast(life, Float);
        if (this.curState.life != var17) {
            var oldStateLife: Float = this.oldState.life;
            var var25: Float = (this.curState.life - oldStateLife) * this.stateFade + oldStateLife;
            this.curState.life = var17;
            this.updateContent();
            if (!this.isInit) {
                oldStateLife2 = this.oldState.life;
                if (var25 < (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2) {
                    oldStateLife3 = this.oldState.life;
                    this.onHeal(var25, (this.curState.life - oldStateLife3) * this.stateFade + oldStateLife3);
                }
                oldStateLife4 = this.oldState.life;
                if ((this.curState.life - oldStateLife4) * this.stateFade + oldStateLife4 < var25) {
                    oldStateLife5 = this.oldState.life;
                    this.onDamage(var25, (this.curState.life - oldStateLife5) * this.stateFade + oldStateLife5);
                }
            }
        }
        var curStateRecover: Float = this.curState.recover;
        if (curStateRecover != 0.0) {
            this.curState.recover = 0.0;
            this.updateContent();
        }
        if (this.curState.bonusLife != 0.0) {
            var oldStateBonusLife: Float = this.oldState.bonusLife;
            var var70: Float = (this.curState.bonusLife - oldStateBonusLife) * this.stateFade + oldStateBonusLife;
            this.curState.bonusLife = 0.0;
            this.updateContent();
            if (!this.isInit) {
                oldStateBonusLife2 = this.oldState.bonusLife;
                var15 = (this.curState.bonusLife - oldStateBonusLife2) * this.stateFade + oldStateBonusLife2 < var70;
            } else {
                var15 = false;
            }
            if (var15) {
                oldStateBonusLife3 = this.oldState.bonusLife;
                this.onDamageBonus(var70, (this.curState.bonusLife - oldStateBonusLife3) * this.stateFade + oldStateBonusLife3);
            }
        }
        this.healTrail = cast(max, Float);
        this.isInit = false;
    }

    public function onHeal(oldLife: Float, newLife: Float): Void {
        this.lastHealTime = 0.0;
        var oldStateLife: Float = this.oldState.life;
        var healTrail2: Float = this.healTrail;
        if (healTrail2 >= (this.curState.life - oldStateLife) * this.stateFade + oldStateLife) {
            this.healTrail = oldLife;
        }
        if (this.visible) {
            var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.sb.x + this.beFull.x + this.beFull.scaleX, this.sb.y + this.beFull.y);
            var p: HParticle = HUD.ME.createPart(Assets.fx.getTile("fxLineGreen", 0, (null : libs.heaps.slib.TileFlipMode)), null, null, null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var oldStateOuterHei: Float = this.oldState.outerHei;
            var var77: Float = (Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale())) * 1.5;
            var tHeight: Int = p.t.height;
            p.scaleX = p.scaleY = var77 / tHeight;
            var ptX: Float = pt.x;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var var103: Float = pt.y + (Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale())) * 0.5;
            p.x = ptX;
            p.y = var103;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.25);
            p.rotation = Math.PI / 2.0;
        }
    }

    public function onDamage(oldLife: Float, newLife: Float): Void {
        if (this.visible) {
            var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.sb.x + this.beFull.x + this.beFull.scaleX + this.get_pixelScale(), this.sb.y + this.beFull.y);
            var p: HParticle = HUD.ME.createPart(Assets.fx.getTile("fxPixelWhite", 0, (null : libs.heaps.slib.TileFlipMode)), null, null, null);
            var oldStateOuterHei: Float = this.oldState.outerHei;
            p.scaleY = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale());
            var oldStateOuterWid: Float = this.oldState.outerWid;
            var var85: Float = (oldLife - newLife) * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale()));
            var oldStateMaxLife: Float = this.oldState.maxLife;
            p.scaleX = var85 / ((this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife);
            p.x = pt.x;
            p.y = pt.y;
            p.gy = 0.1;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.75);
            p = HUD.ME.createPart(Assets.fx.getTile("fxLineRed", 0, (null : libs.heaps.slib.TileFlipMode)), null, null, null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var var146: Float = (Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale())) * 1.5;
            var tHeight: Int = p.t.height;
            p.scaleX = p.scaleY = var146 / tHeight;
            var ptX: Float = pt.x;
            var oldStateOuterHei3: Float = this.oldState.outerHei;
            var var172: Float = pt.y + (Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale())) * 0.5;
            p.x = ptX;
            p.y = var172;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.25);
            p.rotation = Math.PI / 2.0;
        }
    }

    public function onDamageBonus(oldBonusLife: Float, newBonusLife: Float): Void {
        var displayedMaxLife: Float;
        if (this.visible) {
            var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.sb.x + this.beBonus.x + this.beBonus.scaleX + this.get_pixelScale(), this.sb.y + this.beBonus.y);
            var oldStateLife: Float = this.oldState.life;
            var oldStateRecover: Float = this.oldState.recover;
            var oldStateBonusLife: Float = this.oldState.bonusLife;
            var var79: Float = (this.curState.life - oldStateLife) * this.stateFade + oldStateLife + ((this.curState.recover - oldStateRecover) * this.stateFade + oldStateRecover) + ((this.curState.bonusLife - oldStateBonusLife) * this.stateFade + oldStateBonusLife);
            var oldStateMaxLife: Float = this.oldState.maxLife;
            var var86: Float = (this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife;
            if (var86 < var79) {
                displayedMaxLife = var79;
            } else {
                displayedMaxLife = var86;
            }
            var p: HParticle = HUD.ME.createPart(Assets.fx.getTile("fxPixelWhite", 0, (null : libs.heaps.slib.TileFlipMode)), null, null, null);
            var oldStateOuterHei: Float = this.oldState.outerHei;
            p.scaleY = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale());
            var oldStateOuterWid: Float = this.oldState.outerWid;
            p.scaleX = (oldBonusLife - newBonusLife) * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale())) / displayedMaxLife;
            p.x = pt.x;
            p.y = pt.y;
            p.gy = 0.1;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.75);
            p = HUD.ME.createPart(Assets.fx.getTile("fxLineRed", 0, (null : libs.heaps.slib.TileFlipMode)), null, null, null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var var172: Float = (Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale())) * 1.5;
            var tHeight: Int = p.t.height;
            p.scaleX = p.scaleY = var172 / tHeight;
            var ptX: Float = pt.x;
            var oldStateOuterHei3: Float = this.oldState.outerHei;
            var var198: Float = pt.y + (Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale())) * 0.5;
            p.x = ptX;
            p.y = var198;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.25);
            p.rotation = Math.PI / 2.0;
        }
    }

    public function setSize(width: Int, height: Int): Void {
        this.curState.outerWid = width;
        this.curState.outerHei = height;
        this.updateSize();
    }

    public function setInfection(infectionValue: Float, max: Float, tierCount: Int, isAlwaysShown: Bool): Void {
        var assetsUi2: SpriteLib;
        var hSpriteBE: HSpriteBE;
        var pivot2: SpritePivot;
        var beBackground: HSpriteBE = cast null;
        var var80: Float;
        var var40: Float;
        var var91: Float;
        var var96: Float;
        var var106: Float;
        var var112: Float;
        var assetsUi3: SpriteLib;
        var hSpriteBE2: HSpriteBE;
        var pivot3: SpritePivot;
        var beActiveStep: HSpriteBE = cast null;
        var var140: Float;
        var var145: Float;
        var var159: Float;
        var var168: Float;
        var var180: Float;
        var var187: Float;
        var fInfection2: h2d.Flow;
        var step: HSprite;
        var stepPivot: SpritePivot;
        var stepColor: h3d.Vector;
        var var55: Null<Float>;
        var var217: Int;
        this.fInfection.removeChildren();
        var steps: Array<HSprite> = ([] : Array<HSprite>);
        var stepMax: Float = max / tierCount;
        var fullStep: Int = Std.int(infectionValue / stepMax);
        var activeStepRatio: Float = infectionValue % stepMax / stepMax;
        var assetsUi: SpriteLib = Assets.ui;
        if (assetsUi.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        var hSpriteBatch: HSpriteBatch = new HSpriteBatch(assetsUi.pages[0], null);
        hSpriteBatch.hasRotationScale = true;
        if (0.0 < infectionValue || isAlwaysShown) {
            for (i in 0...tierCount) {
                if (i == fullStep) {
                    assetsUi2 = Assets.ui;
                    if (hSpriteBatch.tile.isDisposed() && assetsUi2.pages.length == 1) {
                        hSpriteBatch.tile.setTexture(assetsUi2.pages[0].innerTex);
                    }
                    hSpriteBE = new HSpriteBE(hSpriteBatch, assetsUi2, "walterWhite", 0);
                    pivot2 = hSpriteBE.pivot;
                    pivot2.centerFactorX = 0.0;
                    pivot2.centerFactorY = 0.0;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    hSpriteBE.updateTile();
                    beBackground = hSpriteBE;
                    var80 = 16777215 >>> 16;
                    var40 = var80 + ((3487029 >>> 16) - var80) * 1.0;
                    beBackground.r = Std.int((var40 > 0.0 ? var40 + 0.5 : (var40 < 0.0 ? var40 - 0.5 : 0.0))) / 255.0;
                    var91 = 16777215 >>> 8 & 255;
                    var96 = var91 + ((3487029 >>> 8 & 255) - var91) * 1.0;
                    beBackground.g = Std.int((var96 > 0.0 ? var96 + 0.5 : (var96 < 0.0 ? var96 - 0.5 : 0.0))) / 255.0;
                    var106 = 16777215 & 255;
                    var112 = var106 + ((3487029 & 255) - var106) * 1.0;
                    beBackground.b = Std.int((var112 > 0.0 ? var112 + 0.5 : (var112 < 0.0 ? var112 - 0.5 : 0.0))) / 255.0;
                    assetsUi3 = Assets.ui;
                    if (hSpriteBatch.tile.isDisposed() && assetsUi3.pages.length == 1) {
                        hSpriteBatch.tile.setTexture(assetsUi3.pages[0].innerTex);
                    }
                    hSpriteBE2 = new HSpriteBE(hSpriteBatch, assetsUi3, "walterWhite", 0);
                    pivot3 = hSpriteBE2.pivot;
                    pivot3.centerFactorX = 0.0;
                    pivot3.centerFactorY = 0.0;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    hSpriteBE2.updateTile();
                    beActiveStep = hSpriteBE2;
                    var140 = 16777215 >>> 16;
                    var145 = var140 + ((16744448 >>> 16) - var140) * 1.0;
                    beActiveStep.r = Std.int((var145 > 0.0 ? var145 + 0.5 : (var145 < 0.0 ? var145 - 0.5 : 0.0))) / 255.0;
                    var159 = 16777215 >>> 8 & 255;
                    var168 = var159 + ((16744448 >>> 8 & 255) - var159) * 1.0;
                    beActiveStep.g = Std.int((var168 > 0.0 ? var168 + 0.5 : (var168 < 0.0 ? var168 - 0.5 : 0.0))) / 255.0;
                    var180 = 16777215 & 255;
                    var187 = var180 + ((16744448 & 255) - var180) * 1.0;
                    beActiveStep.b = Std.int((var187 > 0.0 ? var187 + 0.5 : (var187 < 0.0 ? var187 - 0.5 : 0.0))) / 255.0;
                    this.fInfection.addChild(hSpriteBatch);
                } else {
                    fInfection2 = this.fInfection;
                    step = new HSprite(Assets.ui, "walterWhite", 0, null);
                    if (fInfection2 != null) {
                        fInfection2.addChild(step);
                    }
                    stepPivot = step.pivot;
                    stepPivot.centerFactorX = 0.0;
                    stepPivot.centerFactorY = 0.0;
                    stepPivot.usingFactor = true;
                    stepPivot.isUndefined = false;
                    var zzSmooth0: Null<Bool> = null;
                    if (zzSmooth0 != null) {
                        step.smooth = zzSmooth0;
                    }
                    stepColor = step.color;
                    var55 = 1.0;
                    if (var55 == null) {
                        var55 = 1.0;
                    }
                    var217 = Std.int(cast(var55, Float) * 255.0) << 24 | (i < fullStep ? 16744448 : 3487029);
                    stepColor.x = (var217 >> 16 & 255) / 255.0;
                    stepColor.y = (var217 >> 8 & 255) / 255.0;
                    stepColor.z = (var217 & 255) / 255.0;
                    stepColor.w = (var217 >>> 24) / 255.0;
                    steps.push(step);
                }
            }
        }
        this.fInfection.onBeforeReflow = () -> __anon_37739(__ClosureCtx_24504.Ctx(infectionValue, max, tierCount, isAlwaysShown, steps, beActiveStep, beBackground, activeStepRatio, this));
        this.fInfection.reflow();
        this.updateSize();
    }

    public function updateSize(): Void {
        var var175: Int;
        var var185: Int;
        var bg2: h2d.TileGroup.ScaleGrid = this.bg;
        var pixelScale: Float = this.get_pixelScale();
        bg2.posChanged = true;
        bg2.scaleX = pixelScale;
        bg2.posChanged = true;
        bg2.scaleY = pixelScale;
        var border5: h2d.TileGroup.ScaleGrid = this.border;
        var pixelScale6: Float = this.get_pixelScale();
        border5.posChanged = true;
        border5.scaleX = pixelScale6;
        border5.posChanged = true;
        border5.scaleY = pixelScale6;
        var buffFlow2: h2d.Flow = this.buffFlow;
        var pixelScale7: Float = this.get_pixelScale();
        buffFlow2.posChanged = true;
        buffFlow2.scaleX = pixelScale7;
        buffFlow2.posChanged = true;
        buffFlow2.scaleY = pixelScale7;
        var bg4: h2d.TileGroup.ScaleGrid = this.bg;
        var oldStateOuterWid: Float = this.oldState.outerWid;
        var var73: Int = Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid);
        var pixelScale2: Float = this.get_pixelScale();
        bg4.set_width(Std.int(var73 / pixelScale2));
        var bg3: h2d.TileGroup.ScaleGrid = this.bg;
        var oldStateOuterHei2: Float = this.oldState.outerHei;
        var var87: Int = Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2);
        var outerHeight: Int = this.fInfection.get_outerHeight();
        var pixelScale3: Float = this.get_pixelScale();
        bg3.set_height(Std.int((var87 + outerHeight) / pixelScale3));
        var border2: h2d.TileGroup.ScaleGrid = this.border;
        var oldStateOuterWid2: Float = this.oldState.outerWid;
        var var108: Int = Std.int((this.curState.outerWid - oldStateOuterWid2) * this.stateFade + oldStateOuterWid2) - 2 * Std.int(3.0 * this.get_pixelScale());
        var pixelScale4: Float = this.get_pixelScale();
        border2.set_width(Std.int(var108 / pixelScale4 + 2.0));
        var border3: h2d.TileGroup.ScaleGrid = this.border;
        var oldStateOuterHei3: Float = this.oldState.outerHei;
        var var130: Int = Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale());
        var pixelScale5: Float = this.get_pixelScale();
        border3.set_height(Std.int(var130 / pixelScale5));
        this.fInfection.reflow();
        var sb2: HSpriteBatch = this.sb;
        var var141: Float = Std.int(3.0 * this.get_pixelScale());
        var oldStateOuterHei: Float = this.oldState.outerHei;
        var var152: Int = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) + this.fInfection.get_outerHeight();
        var oldStateOuterHei4: Float = this.oldState.outerHei;
        var var166: Int = var152 - (Std.int((this.curState.outerHei - oldStateOuterHei4) * this.stateFade + oldStateOuterHei4) - 2 * Std.int(2.0 * this.get_pixelScale()));
        if (this.fInfection.get_outerHeight() > 0) {
            var175 = this.fInfection.get_outerHeight() + Std.int(this.get_pixelScale());
        } else {
            var175 = 0;
        }
        if (this.fInfection.get_outerHeight() > 0) {
            var185 = this.fInfection.get_outerHeight() + Std.int(this.get_pixelScale());
        } else {
            var185 = 0;
        }
        sb2.posChanged = true;
        sb2.x = var141;
        sb2.posChanged = true;
        sb2.y = (var166 - var175 >> 1) + var185;
        var sbAdd2: HSpriteBatch = this.sbAdd;
        sbAdd2.posChanged = true;
        sbAdd2.x = this.sb.x;
        sbAdd2.posChanged = true;
        sbAdd2.y = this.sb.y;
        var border4: h2d.TileGroup.ScaleGrid = this.border;
        var var206: Float = this.sb.x - Std.int(this.get_pixelScale());
        border4.posChanged = true;
        border4.x = var206;
        border4.posChanged = true;
        border4.y = this.sb.y;
        var oldStateOuterHei5: Float = this.oldState.outerHei;
        var sliceScale: Float = (Std.int((this.curState.outerHei - oldStateOuterHei5) * this.stateFade + oldStateOuterHei5) - 2 * Std.int(2.0 * this.get_pixelScale())) / this.beFull.t.height;
        var beRight2: HSpriteBE = this.beRight;
        var beLeft2: HSpriteBE = this.beLeft;
        var beFull2: HSpriteBE = this.beFull;
        var beRecover2: HSpriteBE = this.beRecover;
        var beBonus2: HSpriteBE = this.beBonus;
        this.beBonusRight.scaleY = sliceScale;
        beBonus2.scaleY = sliceScale;
        beRecover2.scaleY = sliceScale;
        beFull2.scaleY = sliceScale;
        beLeft2.scaleY = sliceScale;
        beRight2.scaleY = sliceScale;
        var oldStateOuterHei6: Float = this.oldState.outerHei;
        var var252: Int = Std.int((this.curState.outerHei - oldStateOuterHei6) * this.stateFade + oldStateOuterHei6) - 2 * Std.int(2.0 * this.get_pixelScale());
        this.beHealZone.scaleY = var252 / this.beHealZone.t.height;
        var oldStateOuterHei7: Float = this.oldState.outerHei;
        var var275: Int = Std.int((this.curState.outerHei - oldStateOuterHei7) * this.stateFade + oldStateOuterHei7) - 2 * Std.int(2.0 * this.get_pixelScale());
        this.beHealGrad.scaleY = var275 / this.beHealGrad.t.height;
        this.updateContent();
    }

    public function updateContent(): Void {
        var displayedMaxLife: Float;
        var var107: Float;
        var var36: Bool;
        var label2: Text;
        var oldStateBonusLife6: Float;
        var var474: Float;
        var var479: Float;
        var label4: Text;
        var oldStateLife7: Float;
        var oldStateMaxLife5: Float;
        var var533: Float;
        var var538: Float;
        this.beLeft.scaleX = this.get_pixelScale();
        this.beRight.scaleX = this.get_pixelScale();
        this.beBonusRight.scaleX = this.get_pixelScale();
        var oldStateLife2: Float = this.oldState.life;
        var oldStateRecover: Float = this.oldState.recover;
        var oldStateBonusLife: Float = this.oldState.bonusLife;
        var var92: Float = (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2 + ((this.curState.recover - oldStateRecover) * this.stateFade + oldStateRecover) + ((this.curState.bonusLife - oldStateBonusLife) * this.stateFade + oldStateBonusLife);
        var oldStateMaxLife2: Float = this.oldState.maxLife;
        var var99: Float = (this.curState.maxLife - oldStateMaxLife2) * this.stateFade + oldStateMaxLife2;
        if (var99 < var92) {
            displayedMaxLife = var92;
        } else {
            displayedMaxLife = var99;
        }
        var oldStateLife: Float = this.oldState.life;
        if ((this.curState.life - oldStateLife) * this.stateFade + oldStateLife <= 1.0) {
            var107 = 0.0;
        } else {
            var oldStateLife3: Float = this.oldState.life;
            var var114: Float = ((this.curState.life - oldStateLife3) * this.stateFade + oldStateLife3) / displayedMaxLife;
            var oldStateOuterWid: Float = this.oldState.outerWid;
            var107 = var114 * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale()));
        }
        this.beFull.scaleX = var107;
        var oldStateRecover2: Float = this.oldState.recover;
        var var137: Float = ((this.curState.recover - oldStateRecover2) * this.stateFade + oldStateRecover2) / displayedMaxLife;
        var oldStateOuterWid2: Float = this.oldState.outerWid;
        var var156: Int = Std.int((this.curState.outerWid - oldStateOuterWid2) * this.stateFade + oldStateOuterWid2) - 2 * Std.int(3.0 * this.get_pixelScale());
        this.beRecover.scaleX = var137 * var156;
        var oldStateBonusLife3: Float = this.oldState.bonusLife;
        var var167: Float = ((this.curState.bonusLife - oldStateBonusLife3) * this.stateFade + oldStateBonusLife3) / displayedMaxLife;
        var oldStateOuterWid3: Float = this.oldState.outerWid;
        var var181: Int = Std.int((this.curState.outerWid - oldStateOuterWid3) * this.stateFade + oldStateOuterWid3) - 2 * Std.int(3.0 * this.get_pixelScale());
        this.beBonus.scaleX = var167 * var181;
        this.beRecover.x = this.beFull.scaleX;
        this.beBonus.x = this.beFull.scaleX + this.beRecover.scaleX;
        this.beBonusRight.x = this.beBonus.x + this.beBonus.scaleX;
        var oldStateBonusLife4: Float = this.oldState.bonusLife;
        if ((this.curState.bonusLife - oldStateBonusLife4) * this.stateFade + oldStateBonusLife4 > 0.0) {
            var oldStateLife4: Float = this.oldState.life;
            var oldStateRecover3: Float = this.oldState.recover;
            var oldStateBonusLife2: Float = this.oldState.bonusLife;
            var oldStateMaxLife: Float = this.oldState.maxLife;
            var36 = (this.curState.life - oldStateLife4) * this.stateFade + oldStateLife4 + ((this.curState.recover - oldStateRecover3) * this.stateFade + oldStateRecover3) + ((this.curState.bonusLife - oldStateBonusLife2) * this.stateFade + oldStateBonusLife2) >= (this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife;
        } else {
            var36 = false;
        }
        this.beBonusRight.visible = var36;
        var oldStateOuterWid4: Float = this.oldState.outerWid;
        var wid: Int = Std.int((this.curState.outerWid - oldStateOuterWid4) * this.stateFade + oldStateOuterWid4) - 2 * Std.int(3.0 * this.get_pixelScale());
        if (this.iconTacticLimit != null) {
            var iconTacticLimit2: HSprite = this.iconTacticLimit;
            var pixelScale: Float = this.get_pixelScale();
            iconTacticLimit2.posChanged = true;
            iconTacticLimit2.scaleX = pixelScale;
            var iconTacticLimit3: HSprite = this.iconTacticLimit;
            var oldStateOuterHei: Float = this.oldState.outerHei;
            var var273: Int = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale());
            iconTacticLimit3.posChanged = true;
            iconTacticLimit3.scaleY = var273;
            var iconTacticLimit4: HSprite = this.iconTacticLimit;
            var var281: Int = Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid5: Float = this.oldState.outerWid;
            var var298: Int = Std.int((this.curState.outerWid - oldStateOuterWid5) * this.stateFade + oldStateOuterWid5) - 2 * Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid6: Float = this.oldState.outerWid;
            var var314: Float = (Std.int((this.curState.outerWid - oldStateOuterWid6) * this.stateFade + oldStateOuterWid6) - 2 * Std.int(3.0 * this.get_pixelScale())) / 2.0;
            var var316: Float = var281 + (var298 - var314);
            iconTacticLimit4.posChanged = true;
            iconTacticLimit4.x = var316;
            var iconTacticLimit5: HSprite = this.iconTacticLimit;
            var var323: Int = Std.int(2.0 * this.get_pixelScale());
            iconTacticLimit5.posChanged = true;
            iconTacticLimit5.y = var323;
        }
        if (this.iconSurvivalLimit != null) {
            var iconSurvivalLimit2: HSprite = this.iconSurvivalLimit;
            var pixelScale2: Float = this.get_pixelScale();
            iconSurvivalLimit2.posChanged = true;
            iconSurvivalLimit2.scaleX = pixelScale2;
            var iconSurvivalLimit3: HSprite = this.iconSurvivalLimit;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var var350: Int = Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale());
            iconSurvivalLimit3.posChanged = true;
            iconSurvivalLimit3.scaleY = var350;
            var iconSurvivalLimit4: HSprite = this.iconSurvivalLimit;
            var var358: Int = Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid7: Float = this.oldState.outerWid;
            var var377: Int = Std.int((this.curState.outerWid - oldStateOuterWid7) * this.stateFade + oldStateOuterWid7) - 2 * Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid8: Float = this.oldState.outerWid;
            var var401: Float = (Std.int((this.curState.outerWid - oldStateOuterWid8) * this.stateFade + oldStateOuterWid8) - 2 * Std.int(3.0 * this.get_pixelScale())) / 3.0;
            var var403: Float = var358 + (var377 - var401);
            iconSurvivalLimit4.posChanged = true;
            iconSurvivalLimit4.x = var403;
            var iconSurvivalLimit5: HSprite = this.iconSurvivalLimit;
            var var410: Int = Std.int(2.0 * this.get_pixelScale());
            iconSurvivalLimit5.posChanged = true;
            iconSurvivalLimit5.y = var410;
        }
        this.beRight.x = this.beFull.x + this.beFull.scaleX;
        var oldStateLife5: Float = this.oldState.life;
        var oldStateMaxLife3: Float = this.oldState.maxLife;
        this.beRight.visible = (this.curState.life - oldStateLife5) * this.stateFade + oldStateLife5 == (this.curState.maxLife - oldStateMaxLife3) * this.stateFade + oldStateMaxLife3;
        if (this.label != null) {
            this.label.get_pixelScale = this.get_pixelScale;
            this.label.onResize();
            var oldStateLife6: Float = this.oldState.life;
            var var447: Float = (this.curState.life - oldStateLife6) * this.stateFade + oldStateLife6;
            var var451: Float = (var447 > 0.0 ? var447 + 0.5 : (var447 < 0.0 ? var447 - 0.5 : 0.0));
            this.label.set_text(Std.int(var451) + "");
            var oldStateBonusLife5: Float = this.oldState.bonusLife;
            if ((this.curState.bonusLife - oldStateBonusLife5) * this.stateFade + oldStateBonusLife5 > 0.0) {
                label2 = this.label;
                oldStateBonusLife6 = this.oldState.bonusLife;
                var474 = (this.curState.bonusLife - oldStateBonusLife6) * this.stateFade + oldStateBonusLife6;
                var479 = (var474 > 0.0 ? var474 + 0.5 : (var474 < 0.0 ? var474 - 0.5 : 0.0));
                label2.set_text(label2.text + " (+" + Std.int(var479) + ")");
            }
            var label3: Text = this.label;
            var oldStateMaxLife4: Float = this.oldState.maxLife;
            var var498: Float = (this.curState.maxLife - oldStateMaxLife4) * this.stateFade + oldStateMaxLife4;
            var var503: Float = (var498 > 0.0 ? var498 + 0.5 : (var498 < 0.0 ? var498 - 0.5 : 0.0));
            label3.set_text(label3.text + " / " + Std.int(var503));
            if (Main.ME.options.showLifeAsPct) {
                label4 = this.label;
                oldStateLife7 = this.oldState.life;
                oldStateMaxLife5 = this.oldState.maxLife;
                var533 = ((this.curState.life - oldStateLife7) * this.stateFade + oldStateLife7) / ((this.curState.maxLife - oldStateMaxLife5) * this.stateFade + oldStateMaxLife5) * 100.0;
                var538 = (var533 > 0.0 ? var533 + 0.5 : (var533 < 0.0 ? var533 - 0.5 : 0.0));
                label4.set_text(label4.text + " (" + Std.int(var538) + "%)");
            }
            var label5: Text = this.label;
            var oldStateOuterWid9: Float = this.oldState.outerWid;
            var var580: Float = (Std.int((this.curState.outerWid - oldStateOuterWid9) * this.stateFade + oldStateOuterWid9) - 2 * Std.int(3.0 * this.get_pixelScale()) - this.label.get_textWidth() * this.label.scaleX) * 0.5 + this.sb.x;
            label5.posChanged = true;
            label5.x = var580;
            var label6: Text = this.label;
            var oldStateOuterHei3: Float = this.oldState.outerHei;
            var var614: Float = (Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale()) - this.label.get_textHeight() * this.label.scaleY) * 0.5 + this.sb.y;
            label6.posChanged = true;
            label6.y = var614;
        }
        this.fInfection.reflow();
#if deadcells_windows
        if (chroma.effects.ChromaEffectList.mainKeyboardEffect != null) {
            var keyCount: Int = 13;
            var oldStateLife8: Float = this.oldState.life;
            var oldStateMaxLife6: Float = this.oldState.maxLife;
            var remainingHealth: Int = Math.round(((this.curState.life - oldStateLife8) * this.stateFade + oldStateLife8) / ((this.curState.maxLife - oldStateMaxLife6) * this.stateFade + oldStateMaxLife6) * keyCount);
            var oldStateLife9: Float;
            var hasLife: Bool;
            if (remainingHealth == 0) {
                oldStateLife9 = this.oldState.life;
                hasLife = (this.curState.life - oldStateLife9) * this.stateFade + oldStateLife9 > 0.0;
            } else {
                hasLife = false;
            }
            if (hasLife) {
                remainingHealth = 1;
            }
            var keyIndex: Int = 1;
            var i: Int = 0;
            while (i < remainingHealth) {
                i++;
                var mainKeyboardEffect: chroma.Api.KeyboardCustomKeyEffect = chroma.effects.ChromaEffectList.mainKeyboardEffect;
                var key: Int = keyIndex;
                keyIndex++;
                mainKeyboardEffect.setPermaColor(1, key, 65280);
            }
            var lastKey: Int = keyCount + 1;
            for (keyIndex in keyIndex...lastKey) {
                (chroma.effects.ChromaEffectList.mainKeyboardEffect : chroma.Api.KeyboardCustomKeyEffect).setPermaColor(1, keyIndex, 0);
            }
            WindowsNative.setKeyboardKeysEffect(chroma.effects.ChromaEffectList.mainKeyboardEffect);
        }
#end
    }

    public function postUpdate(): Void {
        var var11: Bool;
        var var45: Float;
        var var15: CdInst;
        var var64: CdInst;
        var tw2: Tweenie;
        var var26: (Void -> Dynamic);
        var var27: (Void -> Float);
        var var28: ((Dynamic) -> Void);
        var var29: ((Float) -> Void);
        var _tween: Tween;
        var tw3: Tweenie;
        var var85: (Void -> Dynamic);
        var var86: (Void -> Float);
        var var87: ((Dynamic) -> Void);
        var var88: ((Float) -> Void);
        var tw4: Tweenie;
        var var100: (Void -> Dynamic);
        var var101: (Void -> Float);
        var var102: ((Dynamic) -> Void);
        var var103: ((Float) -> Void);
        if (this.lowLife) {
            var cd2: Cooldown = HUD.ME.cd;
            var var41: Float = 0.5 * HUD.ME.cd.baseFps;
            if (cd2.fastCheck.exists(721420288)) {
                var11 = true;
            } else {
                var45 = Math.ffloor(var41 * 1000.0) / 1000.0;
                var15 = cd2._getCdObject(721420288);
                if (var15 == null || !(var45 < var15.frames) || !false) {
                    if (var45 <= 0.0) {
                        if (var15 != null) {
                            cd2.cdList.remove(var15);
                            var15.frames = 0.0;
                            var15.cb = null;
                            cd2.fastCheck.remove(var15.k);
                        }
                    } else {
                        cd2.fastCheck.set(721420288, true);
                        if (var15 != null) {
                            var15.frames = var45;
                        } else {
                            cd2.cdList.push(new CdInst(721420288, var45));
                        }
                    }
                    var zzCb0: (Void -> Dynamic) = null;
                    if (zzCb0 != null) {
                        if (var45 <= 0.0) {
                            (zzCb0 : () -> Dynamic)();
                        } else {
                            var64 = cd2._getCdObject(721420288);
                            if (var64 == null) {
                                throw 'cannot bind onComplete(${721420288}): cooldown ${721420288} isn\'t running';
                            }
                            var64.cb = null;
                        }
                    }
                }
                var11 = false;
            }
            if (!var11) {
                tw2 = HUD.ME.tw;
                var26 = () -> this.beFull.a;
                if (var26 == null) {
                    var27 = null;
                } else {
                    var27 = () -> cast(var26(), Float);
                }
                var28 = (_setV) -> this.beFull.a = cast(_setV, Float);
                var29 = var28;
                _tween = Tweenie.inlineL357(tw2, var27, var29, cast 1, 0.0, 500.0);
                tw3 = HUD.ME.tw;
                var85 = () -> this.beLeft.a;
                if (var85 == null) {
                    var86 = null;
                } else {
                    var86 = () -> cast(var85(), Float);
                }
                var87 = (_setV) -> this.beLeft.a = cast(_setV, Float);
                var88 = var87;
                _tween = Tweenie.inlineL357(tw3, var86, var88, cast 1, 0.0, 500.0);
                tw4 = HUD.ME.tw;
                var100 = () -> this.beRight.a;
                if (var100 == null) {
                    var101 = null;
                } else {
                    var101 = () -> cast(var100(), Float);
                }
                var102 = (_setV) -> this.beRight.a = cast(_setV, Float);
                var103 = var102;
                _tween = Tweenie.inlineL357(tw4, var101, var103, cast 1, 0.0, 500.0);
            }
        } else {
            this.beLeft.a = this.beRight.a = this.beFull.a = 1.0;
        }
    }

    public function freeze(): Void {
        this.oldState.load(this.curState);
        this.stateFade = 0.0;
        this.freezed = true;
    }

    public function unfreeze(animated: Null<Bool> = true): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        if (!this.freezed) {
            return;
        }
        this.freezed = false;
        if (!cast(animated, Bool)) {
            this.stateFade = 1.0;
            return;
        }
        var tw2: Tweenie = HUD.ME.tw;
        var var9: (Void -> Dynamic) = () -> this.stateFade;
        if (var9 == null) {
            var10 = null;
        } else {
            var10 = () -> cast(var9(), Float);
        }
        var var11: ((Dynamic) -> Void) = (_setV) -> this.stateFade = cast(_setV, Float);
        var12 = var11;
        var _tween: Tween = Tweenie.inlineL357(tw2, var10, var12, 0.0, 1.0, cast 1000);
        var t: Tween = _tween;
        _tween.onUpdate = function() {
        this.updateSize();
        var oldStateLife: Float = this.oldState.life;
        this.healTrail = (this.curState.life - oldStateLife) * this.stateFade + oldStateLife;
    };
    }

    public override function sync(ctx: h2d.RenderContext): Void {
        super.sync(ctx);
        if (!this.visible) {
            return;
        }
        var oldStateLife: Float = this.oldState.life;
        if (this.healTrail < (this.curState.life - oldStateLife) * this.stateFade + oldStateLife) {
            this.beHealZone.visible = true;
            var var45: Float = this.beFull.x + this.get_pixelScale();
            var oldStateOuterWid: Float = this.oldState.outerWid;
            var var59: Float = this.healTrail * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale()));
            var oldStateMaxLife: Float = this.oldState.maxLife;
            this.beHealZone.x = var45 + var59 / ((this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife);
            var oldStateLife2: Float = this.oldState.life;
            var var76: Float = (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2 - this.healTrail;
            var oldStateOuterWid2: Float = this.oldState.outerWid;
            var var93: Float = var76 * (Std.int((this.curState.outerWid - oldStateOuterWid2) * this.stateFade + oldStateOuterWid2) - 2 * Std.int(3.0 * this.get_pixelScale()));
            var oldStateMaxLife2: Float = this.oldState.maxLife;
            this.beHealZone.scaleX = var93 / ((this.curState.maxLife - oldStateMaxLife2) * this.stateFade + oldStateMaxLife2);
            var oldStateMaxLife3: Float = this.oldState.maxLife;
            this.healTrail += ctx.elapsedTime * ((this.curState.maxLife - oldStateMaxLife3) * this.stateFade + oldStateMaxLife3) / 4.0;
        } else {
            this.beHealZone.visible = false;
        }
        var fxTime: Float = 0.5;
        if (this.lastHealTime < fxTime) {
            this.beHealGrad.visible = true;
            this.lastHealTime += ctx.elapsedTime;
            var q: Float = (fxTime - this.lastHealTime) / fxTime;
            var oldStateOuterWid3: Float = this.oldState.outerWid;
            var wid: Float = (Std.int((this.curState.outerWid - oldStateOuterWid3) * this.stateFade + oldStateOuterWid3) - 2 * Std.int(3.0 * this.get_pixelScale())) * 0.5 * q;
            this.beHealGrad.x = this.beHealZone.x - wid;
            var beHealGradX: Float = this.beHealGrad.x;
            if (beHealGradX < 0.0) {
                wid += this.beHealGrad.x;
                this.beHealGrad.x = 0.0;
            }
            this.beHealGrad.scaleX = wid / this.beHealGrad.t.width;
            this.beHealGrad.a = q;
        } else {
            this.beHealGrad.visible = false;
        }
        if (this.buffFlow.visible) {
            var buffFlow2: h2d.Flow = this.buffFlow;
            var oldStateOuterWid4: Float = this.oldState.outerWid;
            var var188: Float = Std.int((this.curState.outerWid - oldStateOuterWid4) * this.stateFade + oldStateOuterWid4) - this.buffFlow.get_outerWidth() * this.buffFlow.scaleX - 4.0 * this.get_pixelScale();
            var var206: Float = this.buffFlow.get_outerHeight() * this.buffFlow.scaleY * -0.5 + 1.5 * this.get_pixelScale() * Math.cos(ctx.time * 8.0);
            buffFlow2.posChanged = true;
            buffFlow2.x = var188;
            buffFlow2.posChanged = true;
            buffFlow2.y = var206;
        }
        var fInfection2: h2d.Flow = this.fInfection;
        var sbX: Float = this.sb.x;
        var var221: Float = this.sb.y - this.fInfection.get_outerHeight() - Std.int(this.get_pixelScale());
        fInfection2.posChanged = true;
        fInfection2.x = sbX;
        fInfection2.posChanged = true;
        fInfection2.y = var221;
    }

    public static function __anon_37739(infectionValue: __ClosureCtx_24504): Void {
        var var31: Float;
        var w: Float;
        var h: Int;
        var var56: Int;
        var var18: Int;
        var s: HSprite;
        var var66: HSpriteBE;
        var var70: Int;
        var var81: HSpriteBE;
        var var85: Int;
        var var91: Float;
        var var99: Float;
        var var106: h2d.Flow;
        var var108: Null<Int>;
        if (!(0.0 < (switch (infectionValue) { case __ClosureCtx_24504.Ctx(__param, _, _, _, _, _, _, _, _): __param; }))) {
            if ((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, __param, _, _, _, _, _): __param; })) {
                var31 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).oldState.outerWid;
                w = (Std.int(((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).curState.outerWid - var31) * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).stateFade + var31) - 2 * Std.int(3.0 * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale())) / (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, __param, _, _, _, _, _, _): __param; }) - Std.int((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale());
                h = Std.int((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale() * 3.0);
                var56 = 0;
                while (true) {
                    var18 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, __param, _, _, _, _): __param; }).length;
                    if (var56 >= var18) {
                        break;
                    }
                    s = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, __param, _, _, _, _): __param; })[var56];
                    var56++;
                    s.posChanged = true;
                    s.scaleX = w;
                    s.posChanged = true;
                    s.scaleY = h;
                }
                if ((switch (infectionValue) { case __ClosureCtx_24504.Ctx(__param, _, _, _, _, _, _, _, _): __param; }) != (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, __param, _, _, _, _, _, _, _): __param; })) {
                    (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; }).scaleX = w / (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; }).frameData.wid;
                    var66 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; });
                    var70 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; }).frameData.hei;
                    var66.scaleY = h / var70;
                    (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).scaleX = w * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, __param, _): __param; }) / (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).frameData.wid;
                    var81 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; });
                    var85 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).frameData.hei;
                    var81.scaleY = h / var85;
                }
                var91 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).oldState.outerWid;
                var99 = ((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).curState.outerWid - var91) * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).stateFade + var91;
                (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection.set_minWidth((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection.set_maxWidth(Std.int(var99)));
                var106 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection;
                if ((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, __param, _, _, _, _, _): __param; })) {
                    var108 = h;
                } else {
                    var108 = null;
                }
                var106.set_minHeight(var108);
                (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection.set_horizontalSpacing(Std.int((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale()));
            }
        } else {
            var31 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).oldState.outerWid;
            w = (Std.int(((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).curState.outerWid - var31) * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).stateFade + var31) - 2 * Std.int(3.0 * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale())) / (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, __param, _, _, _, _, _, _): __param; }) - Std.int((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale());
            h = Std.int((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale() * 3.0);
            var56 = 0;
            while (true) {
                var18 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, __param, _, _, _, _): __param; }).length;
                if (var56 >= var18) {
                    break;
                }
                s = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, __param, _, _, _, _): __param; })[var56];
                var56++;
                s.posChanged = true;
                s.scaleX = w;
                s.posChanged = true;
                s.scaleY = h;
            }
            if ((switch (infectionValue) { case __ClosureCtx_24504.Ctx(__param, _, _, _, _, _, _, _, _): __param; }) != (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, __param, _, _, _, _, _, _, _): __param; })) {
                (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; }).scaleX = w / (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; }).frameData.wid;
                var66 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; });
                var70 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, __param, _, _): __param; }).frameData.hei;
                var66.scaleY = h / var70;
                (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).scaleX = w * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, __param, _): __param; }) / (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).frameData.wid;
                var81 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; });
                var85 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, __param, _, _, _): __param; }).frameData.hei;
                var81.scaleY = h / var85;
            }
            var91 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).oldState.outerWid;
            var99 = ((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).curState.outerWid - var91) * (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).stateFade + var91;
            (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection.set_minWidth((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection.set_maxWidth(Std.int(var99)));
            var106 = (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection;
            if ((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, __param, _, _, _, _, _): __param; })) {
                var108 = h;
            } else {
                var108 = null;
            }
            var106.set_minHeight(var108);
            (switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).fInfection.set_horizontalSpacing(Std.int((switch (infectionValue) { case __ClosureCtx_24504.Ctx(_, _, _, _, _, _, _, _, __param): __param; }).get_pixelScale()));
        }
    }
}
