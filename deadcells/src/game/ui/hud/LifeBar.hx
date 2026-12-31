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

class LifeBar extends h2d.Object {
    public var curState: Pkg_ui_hud_LifeBar_State;
    public var oldState: Pkg_ui_hud_LifeBar_State;
    public var stateFade: Float;
    public var freezed: Bool;
    public var buffFlow: h2d.Flow;

    public dynamic function get_pixelScale(): Float {
        return Main.ME.pixelScale;
    }

    public var lowLife: Bool;
    public var bg: h2d.ScaleGrid;
    public var border: h2d.ScaleGrid;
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

    public function new(colorMode: LifeBarColorMode = LifeBarColorMode.Normal, p: h2d.Object) {
        this.lastHealTime = 0.0;
        super(p);
        this.stateFade = 1.0;
        this.curState = new Pkg_ui_hud_LifeBar_State();
        this.oldState = new Pkg_ui_hud_LifeBar_State();
        this.colorMode = colorMode;
        this.bg = new h2d.ScaleGrid(Assets.ui.getTile("boxHud"), 2, 2, this);
        var layoutKey: String = "hud_bgOpacity";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.bg.alpha = cast(v02, Float);
        this.border = new h2d.ScaleGrid(Assets.ui.getTile(this.getBoxName()), 2, 2, this);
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
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 1;
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        if (sb7.tile.isDisposed() && assetsUi2.pages.length == 1) {
            sb7.tile.setTexture(assetsUi2.pages[0].innerTex);
        }
        var hSpriteBE: HSpriteBE = new HSpriteBE(sb7, assetsUi2, startEndName2, n);
        var pivot2: SpritePivot = hSpriteBE.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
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
        var beHealGrad: HSpriteBE = this.beHealGrad;
        var rtChannelWeight: Float = 1.0;
        var value: Float = (((16777215 : UInt) >>> 16) : UInt);
        beHealGrad.r = libs.MLib.round(value + ((((16776960 : UInt) >>> 16) : UInt) - value) * rtChannelWeight) / 255.0;
        var value2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        beHealGrad.g = libs.MLib.round(value2 + ((((16776960 : UInt) >>> 8 & 255) : UInt) - value2) * rtChannelWeight) / 255.0;
        var value3: Float = (((16777215 : UInt) & 255) : UInt);
        beHealGrad.b = libs.MLib.round(value3 + ((((16776960 : UInt) & 255) : UInt) - value3) * rtChannelWeight) / 255.0;
        this.fInfection = new h2d.Flow(this);
        this.buffFlow = new h2d.Flow(this);
        this.buffFlow.set_visible(false);
        this.buffFlow.set_isVertical(false);
        this.buffFlow.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.buffFlow.set_verticalAlign(h2d.Flow.FlowAlign.Bottom);
        this.setSize(512, Std.int(16.0 * this.get_pixelScale()));
        var curStateMaxLife: Float = this.curState.maxLife;
        if (curStateMaxLife != 100.0) {
            this.curState.maxLife = 100.0;
            this.updateContent();
        }
        if (this.curState.life != 100.0) {
            var oldStateLife: Float = this.oldState.life;
            var value4: Float = (this.curState.life - oldStateLife) * this.stateFade + oldStateLife;
            this.curState.life = 100.0;
            this.updateContent();
            if (!this.isInit) {
                var oldStateLife2: Float;
                oldStateLife2 = this.oldState.life;
                if (value4 < (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2) {
                    var oldStateLife3: Float;
                    oldStateLife3 = this.oldState.life;
                    this.onHeal(value4, (this.curState.life - oldStateLife3) * this.stateFade + oldStateLife3);
                }
                var oldStateLife4: Float;
                oldStateLife4 = this.oldState.life;
                if ((this.curState.life - oldStateLife4) * this.stateFade + oldStateLife4 < value4) {
                    var oldStateLife5: Float;
                    oldStateLife5 = this.oldState.life;
                    this.onDamage(value4, (this.curState.life - oldStateLife5) * this.stateFade + oldStateLife5);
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
        this.colorMode = colorMode;
        var assetsUi: SpriteLib = Assets.ui;
        var boxName: String = this.getBoxName();
        this.border.tile = assetsUi.getTile(boxName);
        {
            var beLeft: HSpriteBE = this.beLeft;
            var zzLib0: SpriteLib = null;
            var startEndName: String = this.getStartEndName();
            var f0: Int = cast 0;
            var flag: Bool = false;
            if (zzLib0 != null && zzLib0 != beLeft.lib) {
                flag = true;
                if (startEndName == null) {
                    beLeft.groupName = null;
                    beLeft.group = null;
                    beLeft.frameData = null;
                }
                if (beLeft.allocated && beLeft.lib != null) {
                    beLeft.lib.removeChild(beLeft);
                }
                beLeft.lib = zzLib0;
                if (beLeft.allocated) {
                    beLeft.lib.addChild(beLeft);
                }
                if (beLeft.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = beLeft.pivot;
                    pivot2.centerFactorX = beLeft.lib.defaultCenterX;
                    pivot2.centerFactorY = beLeft.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    beLeft.updateTile();
                }
            }
            if (startEndName != null && startEndName != beLeft.groupName) {
                flag = true;
                beLeft.groupName = startEndName;
            }
            if (f0 != beLeft.frame) {
                flag = true;
                beLeft.frame = f0;
            }
            if (!beLeft.destroyed && beLeft.groupName != null && flag) {
                var lib3: SpriteLib = beLeft.lib;
                var groupName2: String = beLeft.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                beLeft.group = currentGroup;
                var lib2: SpriteLib = beLeft.lib;
                var groupName3: String = beLeft.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[f0]);
                beLeft.frameData = frame;
                if (beLeft.frameData == null) {
                    throw 'Unknown frame: ${beLeft.groupName}(${f0})';
                }
                beLeft.updateTile();
                if (beLeft.onFrameChange != null) {
                    beLeft.onFrameChange();
                }
            }
        }
        {
            var beRight: HSpriteBE = this.beRight;
            var zzLib1: SpriteLib = null;
            var startEndName2: String = this.getStartEndName();
            var f1: Int = cast 0;
            var flag2: Bool = false;
            if (zzLib1 != null && zzLib1 != beRight.lib) {
                flag2 = true;
                if (startEndName2 == null) {
                    beRight.groupName = null;
                    beRight.group = null;
                    beRight.frameData = null;
                }
                if (beRight.allocated && beRight.lib != null) {
                    beRight.lib.removeChild(beRight);
                }
                beRight.lib = zzLib1;
                if (beRight.allocated) {
                    beRight.lib.addChild(beRight);
                }
                if (beRight.pivot.isUndefined) {
                    var pivot3: SpritePivot;
                    pivot3 = beRight.pivot;
                    pivot3.centerFactorX = beRight.lib.defaultCenterX;
                    pivot3.centerFactorY = beRight.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    beRight.updateTile();
                }
            }
            if (startEndName2 != null && startEndName2 != beRight.groupName) {
                flag2 = true;
                beRight.groupName = startEndName2;
            }
            if (f1 != beRight.frame) {
                flag2 = true;
                beRight.frame = f1;
            }
            if (!beRight.destroyed && beRight.groupName != null && flag2) {
                var lib4: SpriteLib = beRight.lib;
                var groupName4: String = beRight.groupName;
                var currentGroup3: LibGroup = (groupName4 == null ? lib4.currentGroup : lib4.groups.get(groupName4));
                beRight.group = currentGroup3;
                var lib5: SpriteLib = beRight.lib;
                var groupName5: String = beRight.groupName;
                var currentGroup4: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                var frame2: FrameData = (currentGroup4 == null ? null : currentGroup4.frames[f1]);
                beRight.frameData = frame2;
                if (beRight.frameData == null) {
                    throw 'Unknown frame: ${beRight.groupName}(${f1})';
                }
                beRight.updateTile();
                if (beRight.onFrameChange != null) {
                    beRight.onFrameChange();
                }
            }
        }
        {
            var beFull: HSpriteBE = this.beFull;
            var zzLib2: SpriteLib = null;
            var fullName: String = this.getFullName();
            var f2: Int = cast 0;
            var flag3: Bool = false;
            if (zzLib2 != null && zzLib2 != beFull.lib) {
                flag3 = true;
                if (fullName == null) {
                    beFull.groupName = null;
                    beFull.group = null;
                    beFull.frameData = null;
                }
                if (beFull.allocated && beFull.lib != null) {
                    beFull.lib.removeChild(beFull);
                }
                beFull.lib = zzLib2;
                if (beFull.allocated) {
                    beFull.lib.addChild(beFull);
                }
                if (beFull.pivot.isUndefined) {
                    var pivot4: SpritePivot;
                    pivot4 = beFull.pivot;
                    pivot4.centerFactorX = beFull.lib.defaultCenterX;
                    pivot4.centerFactorY = beFull.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                    beFull.updateTile();
                }
            }
            if (fullName != null && fullName != beFull.groupName) {
                flag3 = true;
                beFull.groupName = fullName;
            }
            if (f2 != beFull.frame) {
                flag3 = true;
                beFull.frame = f2;
            }
            if (!beFull.destroyed && beFull.groupName != null && flag3) {
                var lib6: SpriteLib = beFull.lib;
                var groupName6: String = beFull.groupName;
                var currentGroup5: LibGroup = (groupName6 == null ? lib6.currentGroup : lib6.groups.get(groupName6));
                beFull.group = currentGroup5;
                var lib7: SpriteLib = beFull.lib;
                var groupName7: String = beFull.groupName;
                var currentGroup6: LibGroup = (groupName7 == null ? lib7.currentGroup : lib7.groups.get(groupName7));
                var frame3: FrameData = (currentGroup6 == null ? null : currentGroup6.frames[f2]);
                beFull.frameData = frame3;
                if (beFull.frameData == null) {
                    throw 'Unknown frame: ${beFull.groupName}(${f2})';
                }
                beFull.updateTile();
                if (beFull.onFrameChange != null) {
                    beFull.onFrameChange();
                }
            }
        }
    }

    public function getBoxName(): String {
        var enumIndex: Int = Type.enumIndex(this.colorMode);
        switch (enumIndex) {
            case 0:
                return "boxLife";
            case 1, 2:
                return "boxLifeBoss";
            default:
                return null;
        }
    }

    public function getStartEndName(): String {
        var enumIndex: Int = Type.enumIndex(this.colorMode);
        switch (enumIndex) {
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
        var enumIndex: Int = Type.enumIndex(this.colorMode);
        switch (enumIndex) {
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
        this.isInit = true;
        if (max == null) {
            max = life;
        }
        var maxLife: Float = cast(max, Float);
        if (this.curState.maxLife != maxLife) {
            this.curState.maxLife = maxLife;
            this.updateContent();
        }
        var life2: Float = cast(life, Float);
        if (this.curState.life != life2) {
            var oldStateLife: Float = this.oldState.life;
            var value: Float = (this.curState.life - oldStateLife) * this.stateFade + oldStateLife;
            this.curState.life = life2;
            this.updateContent();
            if (!this.isInit) {
                var oldStateLife2: Float;
                oldStateLife2 = this.oldState.life;
                if (value < (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2) {
                    var oldStateLife3: Float;
                    oldStateLife3 = this.oldState.life;
                    this.onHeal(value, (this.curState.life - oldStateLife3) * this.stateFade + oldStateLife3);
                }
                var oldStateLife4: Float;
                oldStateLife4 = this.oldState.life;
                if ((this.curState.life - oldStateLife4) * this.stateFade + oldStateLife4 < value) {
                    var oldStateLife5: Float;
                    oldStateLife5 = this.oldState.life;
                    this.onDamage(value, (this.curState.life - oldStateLife5) * this.stateFade + oldStateLife5);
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
            var value2: Float = (this.curState.bonusLife - oldStateBonusLife) * this.stateFade + oldStateBonusLife;
            this.curState.bonusLife = 0.0;
            this.updateContent();
            var flag: Bool;
            if (!this.isInit) {
                var oldStateBonusLife2: Float;
                oldStateBonusLife2 = this.oldState.bonusLife;
                flag = (this.curState.bonusLife - oldStateBonusLife2) * this.stateFade + oldStateBonusLife2 < value2;
            } else {
                flag = false;
            }
            if (flag) {
                var oldStateBonusLife3: Float;
                oldStateBonusLife3 = this.oldState.bonusLife;
                this.onDamageBonus(value2, (this.curState.bonusLife - oldStateBonusLife3) * this.stateFade + oldStateBonusLife3);
            }
        }
        this.healTrail = cast(max, Float);
        this.isInit = false;
    }

    public function onHeal(oldLife: Float, newLife: Float): Void {
        this.lastHealTime = 0.0;
        var oldStateLife: Float = this.oldState.life;
        var healTrail: Float = this.healTrail;
        if (healTrail >= (this.curState.life - oldStateLife) * this.stateFade + oldStateLife) {
            this.healTrail = oldLife;
        }
        if (this.visible) {
            var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.sb.x + this.beFull.x + this.beFull.scaleX, this.sb.y + this.beFull.y);
            var p: HParticle = HUD.ME.createPart(Assets.fx.getTile("fxLineGreen"), null, null, null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var oldStateOuterHei: Float = this.oldState.outerHei;
            var value: Float = (Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale())) * 1.5;
            var tHeight: Int = p.t.height;
            p.scaleX = p.scaleY = value / tHeight;
            var ptX: Float = pt.x;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var y: Float = pt.y + (Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale())) * 0.5;
            p.x = ptX;
            p.y = y;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.25);
            p.rotation = Math.PI / 2.0;
        }
    }

    public function onDamage(oldLife: Float, newLife: Float): Void {
        if (this.visible) {
            var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.sb.x + this.beFull.x + this.beFull.scaleX + this.get_pixelScale(), this.sb.y + this.beFull.y);
            var p: HParticle = HUD.ME.createPart(Assets.fx.getTile("fxPixelWhite"), null, null, null);
            var oldStateOuterHei: Float = this.oldState.outerHei;
            p.scaleY = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale());
            var oldStateOuterWid: Float = this.oldState.outerWid;
            var value: Float = (oldLife - newLife) * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale()));
            var oldStateMaxLife: Float = this.oldState.maxLife;
            p.scaleX = value / ((this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife);
            p.x = pt.x;
            p.y = pt.y;
            p.gy = 0.1;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.75);
            p = HUD.ME.createPart(Assets.fx.getTile("fxLineRed"), null, null, null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var value2: Float = (Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale())) * 1.5;
            var tHeight: Int = p.t.height;
            p.scaleX = p.scaleY = value2 / tHeight;
            var ptX: Float = pt.x;
            var oldStateOuterHei3: Float = this.oldState.outerHei;
            var y: Float = pt.y + (Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale())) * 0.5;
            p.x = ptX;
            p.y = y;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.25);
            p.rotation = Math.PI / 2.0;
        }
    }

    public function onDamageBonus(oldBonusLife: Float, newBonusLife: Float): Void {
        if (this.visible) {
            var pt: h2d.col.Point = Main.ME.localToGlobal(this, this.sb.x + this.beBonus.x + this.beBonus.scaleX + this.get_pixelScale(), this.sb.y + this.beBonus.y);
            var oldStateLife: Float = this.oldState.life;
            var oldStateRecover: Float = this.oldState.recover;
            var oldStateBonusLife: Float = this.oldState.bonusLife;
            var value: Float = (this.curState.life - oldStateLife) * this.stateFade + oldStateLife + ((this.curState.recover - oldStateRecover) * this.stateFade + oldStateRecover) + ((this.curState.bonusLife - oldStateBonusLife) * this.stateFade + oldStateBonusLife);
            var oldStateMaxLife: Float = this.oldState.maxLife;
            var value2: Float = (this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife;
            var displayedMaxLife: Float = (value2 < value ? value : value2);
            var p: HParticle = HUD.ME.createPart(Assets.fx.getTile("fxPixelWhite"), null, null, null);
            var oldStateOuterHei: Float = this.oldState.outerHei;
            p.scaleY = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale());
            var oldStateOuterWid: Float = this.oldState.outerWid;
            p.scaleX = (oldBonusLife - newBonusLife) * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale())) / displayedMaxLife;
            p.x = pt.x;
            p.y = pt.y;
            p.gy = 0.1;
            p.set_lifeF(0.0);
            p.setFadeS(1.0, 0.0, 0.75);
            p = HUD.ME.createPart(Assets.fx.getTile("fxLineRed"), null, null, null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var value3: Float = (Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale())) * 1.5;
            var tHeight: Int = p.t.height;
            p.scaleX = p.scaleY = value3 / tHeight;
            var ptX: Float = pt.x;
            var oldStateOuterHei3: Float = this.oldState.outerHei;
            var y: Float = pt.y + (Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale())) * 0.5;
            p.x = ptX;
            p.y = y;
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
        this.fInfection.removeChildren();
        var steps: Array<HSprite> = ([] : Array<HSprite>);
        var beActiveStep: HSpriteBE;
        var beBackground: HSpriteBE;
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
                    var assetsUi2: SpriteLib = Assets.ui;
                    if (hSpriteBatch.tile.isDisposed() && assetsUi2.pages.length == 1) {
                        hSpriteBatch.tile.setTexture(assetsUi2.pages[0].innerTex);
                    }
                    var hSpriteBE: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsUi2, "walterWhite", 0);
                    var pivot2: SpritePivot = hSpriteBE.pivot;
                    pivot2.centerFactorX = 0.0;
                    pivot2.centerFactorY = 0.0;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    hSpriteBE.updateTile();
                    beBackground = hSpriteBE;
                    var rtChannelWeight53: Float = 1.0;
                    {
                    var value: Float = (((16777215 : UInt) >>> 16) : UInt);
                    var value2: Float = value + ((((3487029 : UInt) >>> 16) : UInt) - value) * rtChannelWeight53;
                    beBackground.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
                    var outerWid: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                    var value3: Float = outerWid + ((((3487029 : UInt) >>> 8 & 255) : UInt) - outerWid) * rtChannelWeight53;
                    beBackground.g = Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) / 255.0;
                    var value4: Float = (((16777215 : UInt) & 255) : UInt);
                    var value5: Float = value4 + ((((3487029 : UInt) & 255) : UInt) - value4) * rtChannelWeight53;
                    beBackground.b = Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) / 255.0;
                    }
                    var assetsUi3: SpriteLib = Assets.ui;
                    if (hSpriteBatch.tile.isDisposed() && assetsUi3.pages.length == 1) {
                        hSpriteBatch.tile.setTexture(assetsUi3.pages[0].innerTex);
                    }
                    var hSpriteBE2: HSpriteBE = new HSpriteBE(hSpriteBatch, assetsUi3, "walterWhite", 0);
                    var pivot3: SpritePivot = hSpriteBE2.pivot;
                    pivot3.centerFactorX = 0.0;
                    pivot3.centerFactorY = 0.0;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                    hSpriteBE2.updateTile();
                    beActiveStep = hSpriteBE2;
                    var rtChannelWeight74: Float = 1.0;
                    {
                    var value6: Float = (((16777215 : UInt) >>> 16) : UInt);
                    var value7: Float = value6 + ((((16744448 : UInt) >>> 16) : UInt) - value6) * rtChannelWeight74;
                    beActiveStep.r = Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) / 255.0;
                    var value8: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
                    var value9: Float = value8 + ((((16744448 : UInt) >>> 8 & 255) : UInt) - value8) * rtChannelWeight74;
                    beActiveStep.g = Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) / 255.0;
                    var value10: Float = (((16777215 : UInt) & 255) : UInt);
                    var value11: Float = value10 + ((((16744448 : UInt) & 255) : UInt) - value10) * rtChannelWeight74;
                    beActiveStep.b = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / 255.0;
                    }
                    this.fInfection.addChild(hSpriteBatch);
                } else {
                    var zzSmooth: Null<Bool> = null;
                    var fInfection: h2d.Object = this.fInfection;
                    var step: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
                    if (fInfection != null) {
                        fInfection.addChild(step);
                    }
                    var stepPivot: SpritePivot = step.pivot;
                    stepPivot.centerFactorX = 0.0;
                    stepPivot.centerFactorY = 0.0;
                    stepPivot.usingFactor = true;
                    stepPivot.isUndefined = false;
                    if (zzSmooth != null) {
                        step.smooth = zzSmooth;
                    }
                    var stepColor: h3d.Vector = step.color;
                    var value12: Null<Float> = 1.0;
                    if (value12 == null) {
                        value12 = 1.0;
                    }
                    var n2: Int = Std.int(cast(value12, Float) * 255.0) << 24 | (i < fullStep ? 16744448 : 3487029);
                    stepColor.x = (n2 >> 16 & 255) / 255.0;
                    stepColor.y = (n2 >> 8 & 255) / 255.0;
                    stepColor.z = (n2 & 255) / 255.0;
                    stepColor.w = (n2 >>> 24) / 255.0;
                    steps.push(step);
                }
            }
        }
        this.fInfection.onBeforeReflow = function(): Void {
            var outerWid2: Float;
            var w: Float;
            var h: Int;
            var n3: Int;
            var n: Int;
            var s: HSprite;
            var sprite: HSpriteBE;
            var n4: Int;
            var sprite2: HSpriteBE;
            var n5: Int;
            var outerWid: Float;
            var value13: Float;
            var value4: h2d.Flow;
            var n6: Null<Int>;
            if (infectionValue > 0.0 || isAlwaysShown) {
                    outerWid2 = this.oldState.outerWid;
                    w = (Std.int((this.curState.outerWid - outerWid2) * this.stateFade + outerWid2) - 2 * Std.int(3.0 * this.get_pixelScale())) / tierCount - Std.int(this.get_pixelScale());
                    h = Std.int(this.get_pixelScale() * 3.0);
                    for (s in steps) {
                        s.scaleX = w;
                        s.scaleY = h;
                    }
                    if (infectionValue != max) {
                        beBackground.scaleX = w / beBackground.frameData.wid;
                        beBackground.scaleY = h / beBackground.frameData.hei;
                        beActiveStep.scaleX = w * activeStepRatio / beActiveStep.frameData.wid;
                        beActiveStep.scaleY = h / beActiveStep.frameData.hei;
                    }
                    outerWid = this.oldState.outerWid;
                    value13 = (this.curState.outerWid - outerWid) * this.stateFade + outerWid;
                    this.fInfection.set_minWidth(this.fInfection.set_maxWidth(Std.int(value13)));
                    this.fInfection.set_minHeight(isAlwaysShown ? h : null);
                    this.fInfection.set_horizontalSpacing(Std.int(this.get_pixelScale()));
                }
        };
        this.fInfection.reflow();
        this.updateSize();
    }

    public function updateSize(): Void {
        var bg2: h2d.ScaleGrid = this.bg;
        var pixelScale: Float = this.get_pixelScale();
        bg2.scaleX = pixelScale;
        bg2.scaleY = pixelScale;
        var border5: h2d.ScaleGrid = this.border;
        var pixelScale6: Float = this.get_pixelScale();
        border5.scaleX = pixelScale6;
        border5.scaleY = pixelScale6;
        var buffFlow: h2d.Flow = this.buffFlow;
        var pixelScale7: Float = this.get_pixelScale();
        buffFlow.scaleX = pixelScale7;
        buffFlow.scaleY = pixelScale7;
        var bg4: h2d.ScaleGrid = this.bg;
        var oldStateOuterWid: Float = this.oldState.outerWid;
        var n: Int = Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid);
        var pixelScale2: Float = n / this.get_pixelScale();
        bg4.set_width(Std.int(pixelScale2));
        var bg3: h2d.ScaleGrid = this.bg;
        var oldStateOuterHei2: Float = this.oldState.outerHei;
        var n2: Int = Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2);
        var outerHeight: Int = this.fInfection.get_outerHeight();
        var pixelScale3: Float = (n2 + outerHeight) / this.get_pixelScale();
        bg3.set_height(Std.int(pixelScale3));
        var border2: h2d.ScaleGrid = this.border;
        var oldStateOuterWid2: Float = this.oldState.outerWid;
        var n3: Int = Std.int((this.curState.outerWid - oldStateOuterWid2) * this.stateFade + oldStateOuterWid2) - 2 * Std.int(3.0 * this.get_pixelScale());
        var pixelScale4: Float = n3 / this.get_pixelScale() + 2.0;
        border2.set_width(Std.int(pixelScale4));
        var border3: h2d.ScaleGrid = this.border;
        var oldStateOuterHei3: Float = this.oldState.outerHei;
        var n4: Int = Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale());
        var pixelScale5: Float = n4 / this.get_pixelScale();
        border3.set_height(Std.int(pixelScale5));
        this.fInfection.reflow();
        var sb2: HSpriteBatch = this.sb;
        var x: Float = Std.int(3.0 * this.get_pixelScale());
        var oldStateOuterHei: Float = this.oldState.outerHei;
        var n5: Int = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) + this.fInfection.get_outerHeight();
        var oldStateOuterHei4: Float = this.oldState.outerHei;
        var n6: Int = n5 - (Std.int((this.curState.outerHei - oldStateOuterHei4) * this.stateFade + oldStateOuterHei4) - 2 * Std.int(2.0 * this.get_pixelScale()));
        var n7: Int = (this.fInfection.get_outerHeight() > 0 ? this.fInfection.get_outerHeight() + Std.int(this.get_pixelScale()) : 0);
        var n8: Int = (this.fInfection.get_outerHeight() > 0 ? this.fInfection.get_outerHeight() + Std.int(this.get_pixelScale()) : 0);
        sb2.x = x;
        sb2.y = (n6 - n7 >> 1) + n8;
        var sbAdd: HSpriteBatch = this.sbAdd;
        sbAdd.x = this.sb.x;
        sbAdd.y = this.sb.y;
        var border4: h2d.ScaleGrid = this.border;
        var x2: Float = this.sb.x - Std.int(this.get_pixelScale());
        border4.x = x2;
        border4.y = this.sb.y;
        var oldStateOuterHei5: Float = this.oldState.outerHei;
        var sliceScale: Float = (Std.int((this.curState.outerHei - oldStateOuterHei5) * this.stateFade + oldStateOuterHei5) - 2 * Std.int(2.0 * this.get_pixelScale())) / this.beFull.t.height;
        var beRight: HSpriteBE = this.beRight;
        var beLeft: HSpriteBE = this.beLeft;
        var beFull: HSpriteBE = this.beFull;
        var beRecover: HSpriteBE = this.beRecover;
        var beBonus: HSpriteBE = this.beBonus;
        beRight.scaleY = beLeft.scaleY = beFull.scaleY = beRecover.scaleY = beBonus.scaleY = this.beBonusRight.scaleY = sliceScale;
        var oldStateOuterHei6: Float = this.oldState.outerHei;
        var n9: Int = Std.int((this.curState.outerHei - oldStateOuterHei6) * this.stateFade + oldStateOuterHei6) - 2 * Std.int(2.0 * this.get_pixelScale());
        this.beHealZone.scaleY = n9 / this.beHealZone.t.height;
        var oldStateOuterHei7: Float = this.oldState.outerHei;
        var n10: Int = Std.int((this.curState.outerHei - oldStateOuterHei7) * this.stateFade + oldStateOuterHei7) - 2 * Std.int(2.0 * this.get_pixelScale());
        this.beHealGrad.scaleY = n10 / this.beHealGrad.t.height;
        this.updateContent();
    }

    public function updateContent(): Void {
        this.beLeft.scaleX = this.get_pixelScale();
        this.beRight.scaleX = this.get_pixelScale();
        this.beBonusRight.scaleX = this.get_pixelScale();
        var oldStateLife2: Float = this.oldState.life;
        var oldStateRecover: Float = this.oldState.recover;
        var oldStateBonusLife: Float = this.oldState.bonusLife;
        var value: Float = (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2 + ((this.curState.recover - oldStateRecover) * this.stateFade + oldStateRecover) + ((this.curState.bonusLife - oldStateBonusLife) * this.stateFade + oldStateBonusLife);
        var oldStateMaxLife2: Float = this.oldState.maxLife;
        var value2: Float = (this.curState.maxLife - oldStateMaxLife2) * this.stateFade + oldStateMaxLife2;
        var displayedMaxLife: Float = (value2 < value ? value : value2);
        var oldStateLife: Float = this.oldState.life;
        var scaleX: Float;
        if ((this.curState.life - oldStateLife) * this.stateFade + oldStateLife <= 1.0) {
            scaleX = 0.0;
        } else {
            var oldStateLife3: Float = this.oldState.life;
            var value3: Float = ((this.curState.life - oldStateLife3) * this.stateFade + oldStateLife3) / displayedMaxLife;
            var oldStateOuterWid: Float = this.oldState.outerWid;
            scaleX = value3 * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale()));
        }
        this.beFull.scaleX = scaleX;
        var oldStateRecover2: Float = this.oldState.recover;
        var value4: Float = ((this.curState.recover - oldStateRecover2) * this.stateFade + oldStateRecover2) / displayedMaxLife;
        var oldStateOuterWid2: Float = this.oldState.outerWid;
        var n: Int = Std.int((this.curState.outerWid - oldStateOuterWid2) * this.stateFade + oldStateOuterWid2) - 2 * Std.int(3.0 * this.get_pixelScale());
        this.beRecover.scaleX = value4 * n;
        var oldStateBonusLife3: Float = this.oldState.bonusLife;
        var value5: Float = ((this.curState.bonusLife - oldStateBonusLife3) * this.stateFade + oldStateBonusLife3) / displayedMaxLife;
        var oldStateOuterWid3: Float = this.oldState.outerWid;
        var n2: Int = Std.int((this.curState.outerWid - oldStateOuterWid3) * this.stateFade + oldStateOuterWid3) - 2 * Std.int(3.0 * this.get_pixelScale());
        this.beBonus.scaleX = value5 * n2;
        this.beRecover.x = this.beFull.scaleX;
        this.beBonus.x = this.beFull.scaleX + this.beRecover.scaleX;
        this.beBonusRight.x = this.beBonus.x + this.beBonus.scaleX;
        var oldStateBonusLife4: Float = this.oldState.bonusLife;
        var visible: Bool;
        if ((this.curState.bonusLife - oldStateBonusLife4) * this.stateFade + oldStateBonusLife4 > 0.0) {
            var oldStateLife4: Float = this.oldState.life;
            var oldStateRecover3: Float = this.oldState.recover;
            var oldStateBonusLife2: Float = this.oldState.bonusLife;
            var oldStateMaxLife: Float = this.oldState.maxLife;
            visible = (this.curState.life - oldStateLife4) * this.stateFade + oldStateLife4 + ((this.curState.recover - oldStateRecover3) * this.stateFade + oldStateRecover3) + ((this.curState.bonusLife - oldStateBonusLife2) * this.stateFade + oldStateBonusLife2) >= (this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife;
        } else {
            visible = false;
        }
        this.beBonusRight.visible = visible;
        var oldStateOuterWid4: Float = this.oldState.outerWid;
        var wid: Int = Std.int((this.curState.outerWid - oldStateOuterWid4) * this.stateFade + oldStateOuterWid4) - 2 * Std.int(3.0 * this.get_pixelScale());
        if (this.iconTacticLimit != null) {
            var iconTacticLimit2: HSprite = this.iconTacticLimit;
            var pixelScale: Float = this.get_pixelScale();
            iconTacticLimit2.scaleX = pixelScale;
            var iconTacticLimit3: HSprite = this.iconTacticLimit;
            var oldStateOuterHei: Float = this.oldState.outerHei;
            var scaleY: Float = Std.int((this.curState.outerHei - oldStateOuterHei) * this.stateFade + oldStateOuterHei) - 2 * Std.int(2.0 * this.get_pixelScale());
            iconTacticLimit3.scaleY = scaleY;
            var iconTacticLimit4: HSprite = this.iconTacticLimit;
            var n3: Int = Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid5: Float = this.oldState.outerWid;
            var n4: Int = Std.int((this.curState.outerWid - oldStateOuterWid5) * this.stateFade + oldStateOuterWid5) - 2 * Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid6: Float = this.oldState.outerWid;
            var totalvar314: Int = Std.int((this.curState.outerWid - oldStateOuterWid6) * this.stateFade + oldStateOuterWid6);
            var padvar314: Float = 3.0 * this.get_pixelScale();
            var x: Float = n3 + (n4 - (totalvar314 - 2 * Std.int(padvar314)) / 2.0);
            iconTacticLimit4.x = x;
            var iconTacticLimit5: HSprite = this.iconTacticLimit;
            var y: Float = Std.int(2.0 * this.get_pixelScale());
            iconTacticLimit5.y = y;
        }
        if (this.iconSurvivalLimit != null) {
            var iconSurvivalLimit2: HSprite = this.iconSurvivalLimit;
            var pixelScale2: Float = this.get_pixelScale();
            iconSurvivalLimit2.scaleX = pixelScale2;
            var iconSurvivalLimit3: HSprite = this.iconSurvivalLimit;
            var oldStateOuterHei2: Float = this.oldState.outerHei;
            var scaleY2: Float = Std.int((this.curState.outerHei - oldStateOuterHei2) * this.stateFade + oldStateOuterHei2) - 2 * Std.int(2.0 * this.get_pixelScale());
            iconSurvivalLimit3.scaleY = scaleY2;
            var iconSurvivalLimit4: HSprite = this.iconSurvivalLimit;
            var n5: Int = Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid7: Float = this.oldState.outerWid;
            var n6: Int = Std.int((this.curState.outerWid - oldStateOuterWid7) * this.stateFade + oldStateOuterWid7) - 2 * Std.int(3.0 * this.get_pixelScale());
            var oldStateOuterWid8: Float = this.oldState.outerWid;
            var totalvar401: Int = Std.int((this.curState.outerWid - oldStateOuterWid8) * this.stateFade + oldStateOuterWid8);
            var padvar401: Float = 3.0 * this.get_pixelScale();
            var x2: Float = n5 + (n6 - (totalvar401 - 2 * Std.int(padvar401)) / 3.0);
            iconSurvivalLimit4.x = x2;
            var iconSurvivalLimit5: HSprite = this.iconSurvivalLimit;
            var y2: Float = Std.int(2.0 * this.get_pixelScale());
            iconSurvivalLimit5.y = y2;
        }
        this.beRight.x = this.beFull.x + this.beFull.scaleX;
        var oldStateLife5: Float = this.oldState.life;
        var oldStateMaxLife3: Float = this.oldState.maxLife;
        this.beRight.visible = (this.curState.life - oldStateLife5) * this.stateFade + oldStateLife5 == (this.curState.maxLife - oldStateMaxLife3) * this.stateFade + oldStateMaxLife3;
        if (this.label != null) {
            this.label.get_pixelScale = this.get_pixelScale;
            this.label.onResize();
            var oldStateLife6: Float = this.oldState.life;
            var value6: Float = (this.curState.life - oldStateLife6) * this.stateFade + oldStateLife6;
            this.label.set_text(Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) + "");
            var oldStateBonusLife5: Float = this.oldState.bonusLife;
            if ((this.curState.bonusLife - oldStateBonusLife5) * this.stateFade + oldStateBonusLife5 > 0.0) {
                var label2: Text;
                label2 = this.label;
                var oldStateBonusLife6: Float;
                oldStateBonusLife6 = this.oldState.bonusLife;
                var value7: Float;
                value7 = (this.curState.bonusLife - oldStateBonusLife6) * this.stateFade + oldStateBonusLife6;
                label2.set_text(label2.text + (" (+" + Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) + ")"));
            }
            var label3: Text = this.label;
            var oldStateMaxLife4: Float = this.oldState.maxLife;
            var value8: Float = (this.curState.maxLife - oldStateMaxLife4) * this.stateFade + oldStateMaxLife4;
            label3.set_text(label3.text + (" / " + Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0)))));
            if (Main.ME.options.showLifeAsPct) {
                var label4: Text;
                label4 = this.label;
                var oldStateLife7: Float;
                oldStateLife7 = this.oldState.life;
                var oldStateMaxLife5: Float;
                oldStateMaxLife5 = this.oldState.maxLife;
                var value9: Float;
                value9 = ((this.curState.life - oldStateLife7) * this.stateFade + oldStateLife7) / ((this.curState.maxLife - oldStateMaxLife5) * this.stateFade + oldStateMaxLife5) * 100.0;
                label4.set_text(label4.text + (" (" + Std.int((value9 > 0.0 ? value9 + 0.5 : (value9 < 0.0 ? value9 - 0.5 : 0.0))) + "%)"));
            }
            var label5: Text = this.label;
            var oldStateOuterWid9: Float = this.oldState.outerWid;
            var x3: Float = (Std.int((this.curState.outerWid - oldStateOuterWid9) * this.stateFade + oldStateOuterWid9) - 2 * Std.int(3.0 * this.get_pixelScale()) - this.label.get_textWidth() * this.label.scaleX) * 0.5 + this.sb.x;
            label5.x = x3;
            var label6: Text = this.label;
            var oldStateOuterHei3: Float = this.oldState.outerHei;
            var y3: Float = (Std.int((this.curState.outerHei - oldStateOuterHei3) * this.stateFade + oldStateOuterHei3) - 2 * Std.int(2.0 * this.get_pixelScale()) - this.label.get_textHeight() * this.label.scaleY) * 0.5 + this.sb.y;
            label6.y = y3;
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
        var flag: Bool;
        if (this.lowLife) {
            var cd2: Cooldown = HUD.ME.cd;
            var value: Float = 0.5 * HUD.ME.cd.baseFps;
            if (cd2.fastCheck.exists(721420288)) {
                flag = true;
            } else {
                cd2._setCd(721420288, value, false, null);
                flag = false;
            }
            if (!flag) {
                var _tween: Tween = Tweenie.inlineL357(HUD.ME.tw, function(): Dynamic { return this.beFull.a; }, function(_setV: Dynamic): Void { this.beFull.a = cast(_setV, Float); }, 1, 0.0, 500.0);
                var _tween2: Tween = Tweenie.inlineL357(HUD.ME.tw, function(): Dynamic { return this.beLeft.a; }, function(_setV: Dynamic): Void { this.beLeft.a = cast(_setV, Float); }, 1, 0.0, 500.0);
                var _tween3: Tween = Tweenie.inlineL357(HUD.ME.tw, function(): Dynamic { return this.beRight.a; }, function(_setV: Dynamic): Void { this.beRight.a = cast(_setV, Float); }, 1, 0.0, 500.0);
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
        if (!this.freezed) {
            return;
        }
        this.freezed = false;
        if (!cast(animated, Bool)) {
            this.stateFade = 1.0;
            return;
        }
        var tw2: Tweenie = HUD.ME.tw;
        var _tween: Tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.stateFade; }, function(_setV: Dynamic): Void { this.stateFade = cast(_setV, Float); }, 0.0, 1.0, cast 1000);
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
            var value: Float = this.beFull.x + this.get_pixelScale();
            var oldStateOuterWid: Float = this.oldState.outerWid;
            var value2: Float = this.healTrail * (Std.int((this.curState.outerWid - oldStateOuterWid) * this.stateFade + oldStateOuterWid) - 2 * Std.int(3.0 * this.get_pixelScale()));
            var oldStateMaxLife: Float = this.oldState.maxLife;
            this.beHealZone.x = value + value2 / ((this.curState.maxLife - oldStateMaxLife) * this.stateFade + oldStateMaxLife);
            var oldStateLife2: Float = this.oldState.life;
            var value3: Float = (this.curState.life - oldStateLife2) * this.stateFade + oldStateLife2 - this.healTrail;
            var oldStateOuterWid2: Float = this.oldState.outerWid;
            var value4: Float = value3 * (Std.int((this.curState.outerWid - oldStateOuterWid2) * this.stateFade + oldStateOuterWid2) - 2 * Std.int(3.0 * this.get_pixelScale()));
            var oldStateMaxLife2: Float = this.oldState.maxLife;
            this.beHealZone.scaleX = value4 / ((this.curState.maxLife - oldStateMaxLife2) * this.stateFade + oldStateMaxLife2);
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
            var buffFlow: h2d.Flow = this.buffFlow;
            var oldStateOuterWid4: Float = this.oldState.outerWid;
            var x: Float = Std.int((this.curState.outerWid - oldStateOuterWid4) * this.stateFade + oldStateOuterWid4) - this.buffFlow.get_outerWidth() * this.buffFlow.scaleX - 4.0 * this.get_pixelScale();
            var y: Float = this.buffFlow.get_outerHeight() * this.buffFlow.scaleY * -0.5 + 1.5 * this.get_pixelScale() * Math.cos(ctx.time * 8.0);
            buffFlow.x = x;
            buffFlow.y = y;
        }
        var fInfection: h2d.Flow = this.fInfection;
        var sbX: Float = this.sb.x;
        var y2: Float = this.sb.y - this.fInfection.get_outerHeight() - Std.int(this.get_pixelScale());
        fInfection.x = sbX;
        fInfection.y = y2;
    }
}
