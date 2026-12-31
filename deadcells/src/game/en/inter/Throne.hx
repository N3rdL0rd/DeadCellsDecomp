// This file has been completely decompiled.
package en.inter;

import cine.kf.KillKingCinem;
import level.LevelMap;
import ui.LightTip;
import cine.kf.RevealedCinem;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Throne extends en.Interactive {
    public static var __eclids: Array<Int> = [7136, 47977, 38538];

    public var fireSpots: Array<tool.CPoint>;
    public var glow: HSprite;
    @:s public var isEndingState: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 84.0;
        this.radius = 36.0;
        this.onScreenPadding = 200;
        super.initLife(100000.0, null);
        super.set_targetable(!this.kingIsDead());
        super.set_team(this._level.teamMob);
        super.setAffectS(25, 99999.0);
        super.setAffectS(26, 99999.0);
        super.disableAllPhysics();
    }

    public function kingIsDead(): Bool {
        var user: User = (this._level == null ? null : this._level.game.user);
        var story: tool.StoryManager = user.story;
        var counter: Null<Int> = (story.counters.exists("kingKilled") ? story.counters.get("kingKilled") : 0);
        return counter == 1;
    }

    public function inBossBattle(): Bool {
        var inlineL41: en.mob.boss.KingsHand;
        if (!this._level.game.hasCinematic() && (pr.Level.inlineL41(this._level.entitiesByClass, 50208) : Array<en.mob.boss.KingsHand>).length > 0) {
            inlineL41 = (pr.Level.inlineL41(this._level.entitiesByClass, 50208) : Array<en.mob.boss.KingsHand>)[0];
        } else {
            return false;
        }
        if (inlineL41.life > 0) {
            return !inlineL41.destroyed;
        }
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(this._level.slib, (this.kingIsDead() ? "trhoneBroken" : "throne"), 0.42, 1.0, Const.DP_ROOM_BACK, null, null, null);
        var flag: Bool;
        if (!this.kingIsDead()) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var story: tool.StoryManager = user.story;
            var counter: Null<Int> = (story.counters.exists("kickedBackByBerserk") ? story.counters.get("kickedBackByBerserk") : 0);
            flag = counter == 1;
        } else {
            flag = false;
        }
        if (flag) {
            super.setGlitch(true);
            var tmp: SpriteLib = Assets.lib.get("atlas/king.atlas");
        }
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.42;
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
        var hSprite: HSprite = new HSprite(this._level.slib, "trhoneBrokenGlow", n);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        this._level.scroller.addChildAt(this.glow, Const.DP_ROOM_BACK);
        this.glow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.under(this.glow);
        this._level.scroller.under(this.spr);
        var user2: User = (this._level == null ? null : this._level.game.user);
        if (user2.itemMeta.hasUnlockedItem("KingDefault") || this._level.game.isBossRush()) {
            this.isEndingState = true;
            var spr: HSprite = this.spr;
                        spr.set(null, "throneEmpty");
        }
    }

    public function setEndingRTCState(): Void {
        this.isEndingState = true;
        var spr: HSprite = this.spr;
                spr.set(null, "throneEnding");
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by) && !this.kingIsDead()) {
            return this.affects[28].length > 0;
        }
        return false;
    }

    public function loseShield(): Void {
        Boot.ME.slowMo(1.0, 0.4, true, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/cine/king_shield_off.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        this._level.fx.throneShieldExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var value: Null<Float> = 0.4;
        var value2: Null<Float> = 1.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16427525, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this._level.viewport.shakeS(0.5, 0.5, 4.0);
        super.setGlitch(false);
        super.removeAllAffects(28);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
            e.bump((e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1)) * 0.9, -0.1, null);
            e.setAffectS(8, 1.0);
            e.spr.get_anim().stopWithStateAnims();
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        if (a.hitResult == HitResult.Block) {
            if (this.affects[28].length > 0) {
                if (a.hasTag(18) || a.source != null && a.carrier == null && !a.hasTag(14) && !a.hasTag(29)) {
                    a.source.bump(-a.dirSourceToTarget() * 0.3, 0.0, null);
                }
                this._level.fx.globalShieldHit(this, 14436179);
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (this.affects[28].length > 0) {
            this.loseShield();
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Tuer", null), null, null);
    }

    public override function onFocusHomunculus(by: en.Homunculus): Void {
        super.onFocusHomunculus(by);
        if (this.affects[28].length > 0) {
            return;
        }
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Posséder", null), null, null);
    }

    public override function canBeActivatedByHomunculus(by: en.Homunculus): Bool {
        var flag: Bool;
        if (!this.kingIsDead() && !this.isEndingState) {
            flag = this._level.game.isTraining() && this._level.map.id != "TrainingDojo";
        } else {
            return false;
        }
        return !flag;
    }

    public override function dispose(): Void {
        super.dispose();
        var glow: HSprite = this.glow;
        if (glow != null && glow.parent != null) {
            glow.parent.removeChild(glow);
        }
        this.glow = null;
        this.fireSpots = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (super.canBeActivated(by)) {
            if (this.affects[28].length <= 0 && !this.kingIsDead() && !this.isEndingState) {
                return !(this._level.game.isTraining() && this._level.map.id != "TrainingDojo");
            }
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this._level.viewport.stopTracking();
        by.cancelVelocities();
        by.cancelMainSkills(null);
        by.interruptHeroSkills();
        super.set_targetable(false);
        new KillKingCinem(() -> this.nextScene(by));
    }

    public override function onActivateHomunculus(hom: en.Homunculus): Void {
        super.onActivateHomunculus(hom);
        new RevealedCinem(() -> {
        var pivot: SpritePivot;
        var libGroup: LibGroup;
        var libGroup2: LibGroup;
        var frameData: FrameData;
        hom.comeBack();
        this.isEndingState = true;
        var spr: HSprite = this.spr;
                spr.set(null, "throneEmpty");
        return;
    });
    }

    public function nextScene(by: en.Hero): Void {
        var user: User;
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        user.story.counters.set("kingKilled", 1);
        var spr: HSprite = this.spr;
        var slib: SpriteLib = this._level.slib;
                spr.set(slib, "trhoneBroken");
        var user2: User;
        if (this._level == null) {
            user2 = null;
        } else {
            user2 = this._level.game.user;
        }
        var hasPermanentItem: Bool = user2.itemMeta.hasPermanentItem("HomKey");
        if (!hasPermanentItem) {
            var user3: User;
            if (this._level == null) {
                user3 = null;
            } else {
                user3 = this._level.game.user;
            }
            user3.itemMeta.addPermanentItem("HomKey");
        }
        by.visible = false;
        by.setHeadMode(tool.HeadMode.None, 99999.0, null);
        var e: en.Homunculus = new en.Homunculus(this._level, by.cx, by.cy, false, false, null);
        e.init();
        e.hasMoveSounds = false;
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
    }

    public override function globalShieldFx(): Void {
    }

    public override function postUpdate(): Void {
        var x2: Float;
        var y: Float;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var infosProps: Rows.LevelRowProps;
        this.hitDistort = 0.0;
        super.postUpdate();
        if (!this.isEndingState) {
            if (this.kingIsDead()) {
                var spr: HSprite = this.spr;
                spr.posChanged = true;
                @:bypassAccessor spr.x -= 24.0;
            }
            this.glow.set_visible(this.kingIsDead());
            var value: Float = 0.1 * Math.cos(pr.Game.ME.ftime * 0.3 + Math.random() * 0.1 * (Std.random(2) * 2 - 1));
            this.glow.alpha = 0.9 + value;
            var glow: HSprite = this.glow;
            glow.posChanged = true;
            if (this.spr != null) {
                x2 = this.spr.x;
            } else {
                x2 = (this.cx + this.xr) * 24.0;
            }
            @:bypassAccessor glow.x = x2;
            glow.posChanged = true;
            if (this.spr != null) {
                y = this.spr.y;
            } else {
                y = (this.cy + this.yr) * 24.0;
            }
            @:bypassAccessor glow.y = y;
            if (this.kingIsDead() && !this.cd._hasSetF(417333248, ({ var rate: tool.Cooldown = this.cd; (this.inBossBattle() ? 1.0 : 0.1) * rate.baseFps; }), false)) {
                                this._level.fx.throneSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast((this._level == null ? null : this._level.map).infos.props.wind, Float), 790036);
            }
            if (this.affects[28].length > 0 && !this.cd._hasSetF(1176502272, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.throneShield((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 15.0, 50.0, 70.0, 9263335);
            }
            if (this.fireSpots == null && this.kingIsDead()) {
                var xs: Array<Int> = ([] : Array<Int>);
                xs.push(this.cx + -6);
                xs.push(this.cx + -5);
                xs.push(this.cx + -4);
                xs.push(this.cx + -3);
                xs.push(this.cx + -2);
                xs.push(this.cx + -1);
                xs.push(this.cx);
                xs.push(this.cx + 1);
                xs.push(this.cx + 2);
                xs.push(this.cx + 3);
                xs.push(this.cx + 4);
                xs.push(this.cx + 5);
                xs.push(this.cx + 6);
                this.fireSpots = new Array();
                var x: Int = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
                x = (cast xs.splice(Std.random(xs.length), 1) : Array<Int>)[0];
                this.fireSpots.push(new tool.CPoint(x, this.cy));
            }
            if (this.fireSpots != null && !this.cd._hasSetF(1178599424, ({ var rate: tool.Cooldown = this.cd; (this.inBossBattle() ? 0.5 : 0.1) * rate.baseFps; }), false)) {
                for (pt in this.fireSpots) {
                    this._level.fx.throneMinorSmoke((pt.cx + 0.5) * 24.0, (pt.cy + 0.5) * 24.0, cast((this._level == null ? null : this._level.map).infos.props.wind, Float), 790036);
                    this._level.fx.aoeFire((pt.cx + 0.5) * 24.0, (pt.cy + 1) * 24, false);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.cancelVelocities();
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Throne.__eclids;
    }
}
