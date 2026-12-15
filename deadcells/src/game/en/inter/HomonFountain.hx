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
        var var10: User;
        super.onFocus();
        if (this._level.game.hero.inventory.hasItem("HomKey") && !this._level.game.hasCinematic() && !this._level.game.hero.controlsLocked()) {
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
        var var4: User;
        super.onActivateHomunculus(by);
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
        var var4: Float;
        var var39: Float;
        var var67: Float;
        var var76: Float;
        var var16: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var27: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var30: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        super.postUpdate();
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        glow2.x = var4;
        glow2.posChanged = true;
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
        if (this.spr != null) {
            var67 = this.spr.x;
        } else {
            var67 = (this.cx + this.xr) * 24.0;
        }
        flowers2.x = var67;
        flowers2.posChanged = true;
        if (this.spr != null) {
            var76 = this.spr.y;
        } else {
            var76 = (this.cy + this.yr) * 24.0;
        }
        flowers2.y = var76 + 18.0;
        var cd2: tool.Cooldown = this.cd;
        var var86: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1157627904)) {
            var16 = true;
        } else {
            var var91: Float = Math.ffloor(var86 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1157627904);
            if (get2 == null || !(var91 < get2.frames) || !false) {
                if (var91 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var91;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1157627904, var91);
                        cd2.fastCheck.set(1157627904, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var16 = false;
        }
        if (!var16) {
            this._level.fx.throneFountainDrips((this.cx + this.xr) * 24.0 - 55.199999999999996, (this.cy + this.yr) * 24.0 - 60.0, 1 + Std.random(3), 7979208);
        }
        var cd4: tool.Cooldown = this.cd;
        var var135: Float = (0.7 + Math.random() * 1.8) * this.cd.baseFps;
        if (cd4.fastCheck.exists(1159725056)) {
            var27 = true;
        } else {
            var var142: Float = Math.ffloor(var135 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd4.fastCheck.get(1159725056);
            if (get3 == null || !(var142 < get3.frames) || !false) {
                if (var142 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd4.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd4.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var142;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1159725056, var142);
                        cd4.fastCheck.set(1159725056, cdInst2);
                        cd4.cdList.push(cdInst2);
                    }
                }
            }
            var27 = false;
        }
        if (!var27) {
            this._level.fx.throneFountainDrips((this.cx + this.xr) * 24.0 + 54.0, (this.cy + this.yr) * 24.0 - 60.0, 1, 7979208);
        }
        var cd3: tool.Cooldown = this.cd;
        var var184: Float = 0.03 * this.cd.baseFps;
        if (cd3.fastCheck.exists(1161822208)) {
            var30 = true;
        } else {
            var var191: Float = Math.ffloor(var184 * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1161822208);
            if (get4 == null || !(var191 < get4.frames) || !false) {
                if (var191 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var191;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1161822208, var191);
                        cd3.fastCheck.set(1161822208, cdInst3);
                        cd3.cdList.push(cdInst3);
                    }
                }
            }
            var30 = false;
        }
        if (!var30) {
            this._level.fx.throneFountainGlow((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 24.0, 5957607);
        }
    }

    public override function fixedUpdate(): Void {
        var var6: Float;
        var var19: Float;
        var var27: Float;
        var var33: Float;
        var var41: Float;
        var var15: Bool;
        super.fixedUpdate();
        if (this.homonTip != null) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var6 = 99999.0;
            } else {
                var19 = (this.cx + this.xr) * 24.0;
                var27 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var33 = (gameHero.cx + gameHero.xr) * 24.0;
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
