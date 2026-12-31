// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import level.LevelMap;
import level.Room;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Shielder extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Shielder {
        var e: en.mob.Shielder = new en.mob.Shielder(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [39426, 32068, 38538];

    @:s public var da: Float = 0.0;
    public var addHS: HSprite;
    public var shieldingSomeone: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "Shielder", dmgTier, lifeTier);
        this.hei = 50.400000000000006;
        this.radius = 19.200000000000003;
        this.onScreenPadding = 350;
    }

    public override function init(): Void {
        super.init();
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        var loop: Event = audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_shielder_loop1.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, null);
        loop.holdWhile(this.isAlive, true, 0.25, null);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        var activeLoop: Event = audioTmp2.playEventOn((cast loaderTmp2.loadCache("sfx/enm/enm_shielder_loop2.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        activeLoop.holdWhile(this.isAlive, true, 0.25, function(chan: hxd.snd.Channel) {
        var target: Float = (this.shieldingSomeone ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.gameElements, "shielder", 0.5, 0.95, null, true, null, null);
        this.spr.get_anim().registerStateAnim("shielder", 0, null, null);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.95;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "shielderAdd", 0, null);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.addHS = hSprite;
        this.addHS.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.addHS, this.curLayer);
    }

    public override function behaviourAi(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var carrier: Entity = (a.carrier != null ? a.carrier : a.source);
        if (carrier != null) {
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var value: Float = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) / 150.0;
            var p: Float = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            var spr: HSprite = this.spr;
            var carrier2: Entity = (a.carrier != null ? a.carrier : a.source);
            spr.rotation += -((this.cx + this.xr) * 24.0 < (carrier2.cx + carrier2.xr) * 24.0 ? -1 : 1) * (0.1 + 0.8 * p);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var addHS2: HSprite = this.addHS;
        if (addHS2 != null && addHS2.parent != null) {
            addHS2.parent.removeChild(addHS2);
        }
        this.addHS = null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2:HSprite = this.spr;
        var sprScaleX:Float = this.spr.scaleX;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        this.da += (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        var da:Float = this.da;
        if ((da < 0.0 ? -da : da) >= 0.5) {
            var da2:Float = this.da;
            this.da = (da2 > 0.0 ? 1 : (da2 < 0.0 ? -1 : 0)) * 0.5;
        }
        var spr3:HSprite = this.spr;
        var value:Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.rotation = (value < -1.57 ? -1.57 : (value > 1.57 ? 1.57 : value));
        this.da *= Math.pow(0.9, super.get_tmod());
        var addHS2:HSprite = this.addHS;
        addHS2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        addHS2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var addHS3:HSprite = this.addHS;
        addHS3.rotation = this.spr.rotation;
        this.addHS.alpha = Math.cos(pr.Game.ME.ftime / 10.0) * 0.2 + 0.35;
        var addHS4:HSprite = this.addHS;
        addHS4.scaleX = this.spr.scaleX;
        var addHS5:HSprite = this.addHS;
        addHS5.scaleY = this.spr.scaleY;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(721420288) && !this.cd.fastCheck.exists(2101346304)) {
            this.cd._setS(721420288, 4.0, false);
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(721420288);
            var frames: Float = (get3 == null ? 0.0 : get3.frames);
            cd3._setF(2101346304, (frames / this.cd.baseFps + 1.5) * cd4.baseFps, false);
        }
        if (!super.isUnconscious()) {
            if (this.affects[23].length <= 0 && this.cd.fastCheck.exists(721420288)) {
                if (this.isOnScreen) {
                    this._level.fx.emitShield((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14436179);
                }
                if (!this.cd._hasSetS(1463812096, 0.2, false)) {
                    this.shieldingSomeone = false;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var propsRange: Null<Float>;
                    propsRange = this._infos.props.range;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    var d2: Float;
                    d2 = cast(propsRange, Float) * cast(this._infos.props.range, Float);
                    for (e in this._team.members) {
                        if (e == this) {
                            continue;
                        }
                        var flag: Bool;
                        if (!super.isOpponent(e)) {
                            var value: Float;
                            if (e == null) {
                                value = 99999.0;
                            } else {
                                var value2: Float;
                                value2 = this.cx + this.xr - (e.cx + e.xr);
                                var value3: Float;
                                value3 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                value = value2 * value2 + value3 * value3;
                            }
                            flag = value >= d2;
                        } else {
                            flag = true;
                        }
                        if (!flag) {
                            var roomAt: Room;
                            if (this._level == null) {
                                roomAt = null;
                            } else {
                                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                                roomAt = levelMap.getRoomAt(this.cx, this.cy);
                            }
                            var roomAt2: Room;
                            if (e._level == null) {
                                roomAt2 = null;
                            } else {
                                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                                roomAt2 = levelMap2.getRoomAt(e.cx, e.cy);
                            }
                            if (roomAt == roomAt2 && Std.is(e, en.Mob)) {
                                var e1: en.Mob;
                                e1 = (cast e : en.Mob);
                                if (e1._infos == null) {
                                    e1._infos = Data.mob.byId.get(e1.type);
                                }
                                if (!cast(e1._infos.props.cannotBeShield, Bool) && !e1.cd.fastCheck.exists(322961408) && !e1.hidden) {
                                    e1.setAffectS(28, 0.4);
                                    if (!this.isOnScreen && !e1.isOnScreen) {
                                        continue;
                                    }
                                    this._level.fx.shielderLink(super.get_headX(), super.get_headY(), (e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5, Math.random() * 10.0, 14436179);
                                    this.shieldingSomeone = true;
                                }
                            }
                        }
                    }
                }
            } else {
                this.shieldingSomeone = false;
            }
        } else {
            this.shieldingSomeone = false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Shielder.__eclids;
    }
}
