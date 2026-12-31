// This file has been completely decompiled.
package en.inter.elevator;

import cine.dlcp.BrokenElevator;
import level.LevelAudio.Event;
import en.inter.elevator.SimpleElevator;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class PurpleElevator extends SimpleElevator {
    public static var __eclids: Array<Int> = [24519, 51935, 63654, 47977, 38538];

    @:s public var activated: Bool = true;
    public var cineRotation: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, initAtTop: Bool) {
        super(lvl, x, y, w, h, initAtTop);
    }

    public override function renderPlatform(): Void {
        var __dcNs: Null<Bool> = null;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.6;
        var spr: h2d.Object = this.spr;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "elevatorPurple", n);
        if (spr != null) {
            spr.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
    }

    public override function isReady(): Bool {
        return true;
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        if (!this.activated) {
            this.refusal(by);
            return;
        }
        if (this.cy != this.yTop && this.cy != this.yBottom) {
            var yBottom: Int = (this.isGoingTo(this.yTop) ? this.yBottom : this.yTop);
            this.ty = (yBottom + 1) * 24;
            this.moveDir = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
            if ((this.cy + this.yr) * 24.0 != this.ty) {
                this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                var playEventOn: Event;
                playEventOn = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
                playEventOn.fadeInTime = 1.5;
                playEventOn.holdWhile(this.isMoving, true, (null : Null<(hxd.snd.Channel) -> Void>));
            }
        } else {
            super.onActivate(by, longPress);
        }
    }

    public function refusal(hero: en.Hero): Void {
        hero.closeSay();
        hero.say(GetText.inlineL113(Lang.t, "DLCP_ELEVATOR_BLOCKED_ALUCARD || Quand on essaie d'intéragir avec l'ascenseur bloqué par alucard", null), null, null, null);
        this._level.fx.refusal((hero.cx + hero.xr) * 24.0, (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5, null);
    }

    public override function initChains(): Void {
        this.sideChainLayer = Const.DP_ROOM_BACK;
        super.initChains();
    }

    public override function onFocus(): Void {
        var lt: LightTip = super.createLightTip(null);
        lt.distance = Std.int(lt.get_pixelScale() * 14.0);
        var inlineL113: String = (this.isGoingTo(this.yTop) ? GetText.inlineL113(Lang.t, "U28_ELEVATOR_GO_DOWN", null) : GetText.inlineL113(Lang.t, "U28_ELEVATOR_GO_UP", null));
        lt.addActivate(inlineL113, null, null);
    }

    public function isGoingTo(cy: Int): Bool {
        return this.ty == (cy + 1) * 24;
    }

    public override function onArrival(aDir: Int): Void {
        var flag: Bool;
        if (aDir == 1) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var story: tool.StoryManager = user.story;
            var counter: Null<Int> = (story.counters.exists("purpleElevatorFirstStop") ? story.counters.get("purpleElevatorFirstStop") : 0);
            flag = counter != 1;
        } else {
            flag = false;
        }
        if (flag) {
            var user2: User = (this._level == null ? null : this._level.game.user);
            user2.story.counters.set("purpleElevatorFirstStop", 1);
            if (super.isSnapping(this._level.game.hero)) {
                new BrokenElevator(this);
            }
        }
        super.onArrival(aDir);
    }

    public function cineShake(): Void {
        var tw2: Tweenie = this.tw;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.cineRotation; }, function(_setV: Dynamic): Void { this.cineRotation = cast(_setV, Float); }, null, 0.03, TType.TShakeBoth, cast 1000);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1138753536, this.cd.baseFps, false);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(1138753536)) {
            var spr: HSprite = this.spr;
            spr.rotation = this.cineRotation;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.elevator.PurpleElevator.__eclids;
    }
}
