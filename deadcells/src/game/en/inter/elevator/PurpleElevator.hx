// This file has been completely decompiled.
package en.inter.elevator;

import cine.dlcp.BrokenElevator;
import level.LevelAudio.Event;
import en.inter.elevator.SimpleElevator;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class PurpleElevator extends SimpleElevator {
    public static var __eclids: Array<Int> = [24519, 51935, 63654, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.elevator.PurpleElevator);

    public var activated: Bool;
    public var cineRotation: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, w: Int, h: Int, initAtTop: Bool) {
        this.activated = true;
        super(lvl, x, y, w, h, initAtTop);
    }

    public override function renderPlatform(): Void {
        var var2: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.6;
        var spr2: h2d.Object<Dynamic> = this.spr;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var2 == null) {
            var2 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "elevatorPurple", var2, null);
        if (spr2 != null) {
            spr2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
    }

    public override function isReady(): Bool {
        return true;
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        var var24: Int;
        var playEventOn2: Event;
        if (!this.activated) {
            this.refusal(by);
            return;
        }
        if (this.cy != this.yTop && this.cy != this.yBottom) {
            if (this.isGoingTo(this.yTop)) {
                var24 = this.yBottom;
            } else {
                var24 = this.yTop;
            }
            this.ty = (var24 + 1) * 24;
            this.moveDir = ((this.cy + this.yr) * 24.0 < this.ty ? 1 : -1);
            if ((this.cy + this.yr) * 24.0 != this.ty) {
                this._level.lAudio.playEventAt(this.sfxElevatorStart, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                playEventOn2 = this._level.lAudio.playEventOn(this.sfxElevatorLoop, this, null, null, null);
                playEventOn2.fadeInTime = 1.5;
                playEventOn2.holdWhile(this.isMoving, true, 0.0, null);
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
        var var18: String;
        var lt: LightTip = super.createLightTip(null);
        lt.distance = Std.int(lt.get_pixelScale() * 14.0);
        if (this.isGoingTo(this.yTop)) {
            var18 = GetText.inlineL113(Lang.t, "U28_ELEVATOR_GO_DOWN", null);
        } else {
            var18 = GetText.inlineL113(Lang.t, "U28_ELEVATOR_GO_UP", null);
        }
        lt.addActivate(var18, null, null);
    }

    public function isGoingTo(cy: Int): Bool {
        return this.ty == (cy + 1) * 24;
    }

    public override function onArrival(aDir: Int): Void {
        var var6: User;
        var var10: Null<Int>;
        var var21: Bool;
        var var23: User;
        if (aDir == 1) {
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.game.user;
            }
            var story2: tool.StoryManager = var6.story;
            if (story2.counters.exists("purpleElevatorFirstStop")) {
                var10 = story2.counters.get("purpleElevatorFirstStop");
            } else {
                var10 = 0;
            }
            var21 = var10 != 1;
        } else {
            var21 = false;
        }
        if (var21) {
            if (this._level == null) {
                var23 = null;
            } else {
                var23 = this._level.game.user;
            }
            var23.story.counters.set("purpleElevatorFirstStop", 1);
            if (super.isSnapping(this._level.game.hero)) {
                new BrokenElevator(this);
            }
        }
        super.onArrival(aDir);
    }

    public function cineShake(): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        var tw2: Tweenie = this.tw;
        var var4: (Void -> Dynamic) = () -> this.cineRotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (_setV) -> this.cineRotation = cast(_setV, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.03, TType.TShakeBoth, cast 1000);
        var cd2: tool.Cooldown = this.cd;
        var var28: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1138753536);
        if (get2 == null || var28 >= get2.frames || !false) {
            if (var28 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var28;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1138753536, var28);
                    cd2.fastCheck.set(1138753536, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(1138753536)) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.rotation = this.cineRotation;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.elevator.PurpleElevator.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.elevator.PurpleElevator.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.activated ? 1 : 0);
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
        schema.fieldsNames.push("activated");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.elevator.PurpleElevator.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.activated = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.activated = input2.get(inPos2) != 0;
    }
}
