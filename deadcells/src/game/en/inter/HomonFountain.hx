// This file has been completely decompiled.
package en.inter;

import cine.HomunculusFountainExit;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class HomonFountain extends en.Interactive {
    public static var __eclids: Array<Int> = [37908, 47977, 38538];

    public var glow: HSprite;
    public var flowers: HSprite;
    public var homonTip: LightTip;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 84.0;
        this.radius = 36.0;
        this.onScreenPadding = 360;
        super.disableAllPhysics();
    }

    public override function get_interactX(): Float {
        return (this.cx + this.xr) * 24.0 - 55.0;
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(this._level.slib, "fountain", 0.5, 1.0, Const.DP_ROOM_FRONT, null, null, null);
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "fountain_add", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glow = hSprite;
        this.glow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_FRONT);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "fountainFlowers", n2);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        this.flowers = hSprite2;
        this.flowers.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.flowers, Const.DP_ROOM_FRONT);
    }

    public override function dispose(): Void {
        super.dispose();
        var glow: HSprite = this.glow;
        if (glow != null && glow.parent != null) {
            glow.parent.removeChild(glow);
        }
        this.glow = null;
        var flowers: HSprite = this.flowers;
        if (flowers != null && flowers.parent != null) {
            flowers.parent.removeChild(flowers);
        }
        this.flowers = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo") && !this._level.game.isBossRush();
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        return (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo") && !this._level.game.isBossRush();
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._level.game.hero.inventory.hasItem("HomKey") && !this._level.game.hasCinematic() && !this._level.game.hero.controlsLocked()) {
            var user: User = (this._level == null ? null : this._level.game.user);
            if (user.br_numActivated() != 5) {
                this.homonTip = this._level.game.hero.createTutoControlTip(28, GetText.inlineL113(Lang.t, "Quitter le corps", null));
            }
        }
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Sortir", null), null, null);
        if (this.homonTip != null) {
            this.homonTip.hide();
        }
    }

    public override function onActivateHomunculus(by: en.Homunculus): Void {
        super.onActivateHomunculus(by);
        var user: User = (this._level == null ? null : this._level.game.user);
        if (user.br_numActivated() == 5 && by.attachedToHero) {
            by.say(GetText.inlineL113(Lang.t, "L'évacuation semble être bouchée...Il doit sûrement y avoir une autre issue.", null), null, null, null);
        } else {
            new HomunculusFountainExit();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glow: HSprite = this.glow;
        glow.posChanged = true;
        var x: Float;
        if (this.spr != null) {
            x = this.spr.x;
        } else {
            x = (this.cx + this.xr) * 24.0;
        }
        @:bypassAccessor glow.x = x;
        glow.posChanged = true;
        var y: Float;
        if (this.spr != null) {
            y = this.spr.y;
        } else {
            y = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor glow.y = y;
        var value: Float = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.12);
        var value2: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1);
        this.glow.alpha = value + value2;
        var flowers: HSprite = this.flowers;
        flowers.posChanged = true;
        var x2: Float;
        if (this.spr != null) {
            x2 = this.spr.x;
        } else {
            x2 = (this.cx + this.xr) * 24.0;
        }
        @:bypassAccessor flowers.x = x2;
        flowers.posChanged = true;
        var value3: Float;
        if (this.spr != null) {
            value3 = this.spr.y;
        } else {
            value3 = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor flowers.y = value3 + 18.0;
        if (!this.cd._hasSetF(1157627904, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.throneFountainDrips((this.cx + this.xr) * 24.0 - 55.199999999999996, (this.cy + this.yr) * 24.0 - 60.0, 1 + Std.random(3), 7979208);
        }
        var rtClock = this.cd;
        var rtRate = this.cd;
        if (!rtClock._hasSetF(1159725056, (0.7 + Math.random() * 1.8) * rtRate.baseFps, false)) {
            this._level.fx.throneFountainDrips((this.cx + this.xr) * 24.0 + 54.0, (this.cy + this.yr) * 24.0 - 60.0, 1, 7979208);
        }
        if (!this.cd._hasSetF(1161822208, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.throneFountainGlow((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 24.0, 5957607);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.homonTip != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                value2 = (this.cx + this.xr) * 24.0;
                var value3: Float;
                value3 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var value4: Float;
                value4 = (gameHero.cx + gameHero.xr) * 24.0;
                var value5: Float;
                value5 = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
                value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
            }
            flag = value > 120.0;
        } else {
            flag = false;
        }
        if (flag) {
            this.homonTip.hide();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.HomonFountain.__eclids;
    }
}
