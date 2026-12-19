// This file has been completely decompiled.
package en.inter;

import cine.HomunculusFountainExit;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class HomonFountain extends en.Interactive {
    public static var __eclids: Array<Int> = [37908, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.HomonFountain);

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
        super.initGfx();
        super.initSprite(this._level.slib, "fountain", 0.5, 1.0, Const.DP_ROOM_FRONT, null, null, null);
        var var33: Null<Int> = 0;
        var var35: Null<Float> = 0.5;
        var var37: Null<Float> = cast 1;
        if (var37 == null) {
            var37 = 0.0;
        }
        if (var35 == null) {
            var35 = 0.0;
        }
        if (var33 == null) {
            var33 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "fountain_add", var33, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var35, Float);
        pivot2.centerFactorY = cast(var37, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this.glow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_FRONT);
        var var52: Null<Int> = 0;
        var var54: Null<Float> = 0.5;
        var var26: Null<Float> = cast 1;
        if (var26 == null) {
            var26 = 0.0;
        }
        if (var54 == null) {
            var54 = 0.0;
        }
        if (var52 == null) {
            var52 = 0;
        }
        var hSprite2: HSprite = new HSprite(this._level.slib, "fountainFlowers", var52, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var54, Float);
        pivot3.centerFactorY = cast(var26, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.flowers = hSprite2;
        this.flowers.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.flowers, Const.DP_ROOM_FRONT);
    }

    public override function dispose(): Void {
        super.dispose();
        var glow2: HSprite = this.glow;
        if (glow2 != null && glow2.parent != null) {
            glow2.parent.removeChild(glow2);
        }
        this.glow = null;
        var flowers2: HSprite = this.flowers;
        if (flowers2 != null && flowers2.parent != null) {
            flowers2.parent.removeChild(flowers2);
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
            var var10: User;
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.game.user;
            }
            if (var10.br_numActivated() != 5) {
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
        var var4: User;
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        if (var4.br_numActivated() == 5 && by.attachedToHero) {
            by.say(GetText.inlineL113(Lang.t, "L'évacuation semble être bouchée...Il doit sûrement y avoir une autre issue.", null), null, null, null);
        } else {
            new HomunculusFountainExit();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        var var4: Float;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        glow2.x = var4;
        glow2.posChanged = true;
        var var39: Float;
        if (this.spr != null) {
            var39 = this.spr.y;
        } else {
            var39 = (this.cy + this.yr) * 24.0;
        }
        glow2.y = var39;
        var var50: Float = 0.8 + 0.2 * Math.cos(pr.Game.ME.ftime * 0.12);
        var var60: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1);
        this.glow.alpha = var50 + var60;
        var flowers2: HSprite = this.flowers;
        flowers2.posChanged = true;
        var var67: Float;
        if (this.spr != null) {
            var67 = this.spr.x;
        } else {
            var67 = (this.cx + this.xr) * 24.0;
        }
        flowers2.x = var67;
        flowers2.posChanged = true;
        var var76: Float;
        if (this.spr != null) {
            var76 = this.spr.y;
        } else {
            var76 = (this.cy + this.yr) * 24.0;
        }
        flowers2.y = var76 + 18.0;
        if (!this.cd._hasSetF(1157627904, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.throneFountainDrips((this.cx + this.xr) * 24.0 - 55.199999999999996, (this.cy + this.yr) * 24.0 - 60.0, 1 + Std.random(3), 7979208);
        }
        if (!this.cd._hasSetF(1159725056, (0.7 + Math.random() * 1.8) * this.cd.baseFps, false)) {
            this._level.fx.throneFountainDrips((this.cx + this.xr) * 24.0 + 54.0, (this.cy + this.yr) * 24.0 - 60.0, 1, 7979208);
        }
        if (!this.cd._hasSetF(1161822208, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.throneFountainGlow((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 24.0, 5957607);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var15: Bool;
        if (this.homonTip != null) {
            var gameHero: en.Hero = this._level.game.hero;
            var var6: Float;
            if (gameHero == null) {
                var6 = 99999.0;
            } else {
                var var19: Float;
                var19 = (this.cx + this.xr) * 24.0;
                var var27: Float;
                var27 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var var33: Float;
                var33 = (gameHero.cx + gameHero.xr) * 24.0;
                var var41: Float;
                var41 = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
                var6 = Math.sqrt((var19 - var33) * (var19 - var33) + (var27 - var41) * (var27 - var41));
            }
            var15 = var6 > 120.0;
        } else {
            var15 = false;
        }
        if (var15) {
            this.homonTip.hide();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.HomonFountain.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.HomonFountain.__clid;
    }
}
