// This file has been completely decompiled.
package en.inter.door;

import achievements.EAchievement;
import level.GameplayMod;
import level.LevelMap;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class TimedDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.TimedDoor);
    public static var __eclids: Array<Int> = [8743, 30924, 47977, 38538];

    public var limitS: Float;
    public var frozenTime: Null<Float>;
    public var dLight: HSprite;
    public var dGlow: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, absoluteTimeS: Float) {
        super(lvl, x, y);
        this.limitS = absoluteTimeS;
        this.hei = 96.0;
        this.radius = 24.0;
        this.locked = true;
        super.set_breakable(false);
        this.autoClose = false;
        super.set_closed(true);
        var var11: LevelMap = (this._level == null ? null : this._level.map);
        var var14: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var11.infos.flagsProps;
        var var42: Bool;
        if (null != null) {
            var42 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var42 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var14 != null) {
                    var42 = infosFlagsProps.gameplayFlags & 1 << cast(var14, Int) != 0;
                } else {
                    if (null != null) {
                        var42 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var42 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var42 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var11.infos.group != 3 && var11.infos.group != 1) {
            var var76: pr.Level = this._level;
            var cx2: Int = this.cx;
            var var78: Float;
            if (super.get_pf() == null) {
                var78 = 0.0;
            } else {
                var var85: Float;
                var85 = this.cx + this.xr - super.get_pf().left;
                var78 = (var85 < 0.0 ? -var85 : var85);
            }
            var var27: Null<Bool> = true;
            if (var27 == null) {
                var27 = false;
            }
            (new en.inter.DarknessRemover(var76, cx2 + (var78 >= 4.0 ? -3 : 3), this.cy, null, var27)).init();
        }
    }

    public override function init(): Void {
        super.init();
        this.openSfx = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initDoorSkin((this.broken ? "timeDoorBroken" : "timeDoor"), "timeDoorSide", "hingeTimeDoor", null, 7, null);
        this.openSideId = "timeDoorSideOpen";
        var var40: Null<Int> = 0;
        var var11: Null<Float> = 0.5;
        var var12: Null<Float> = cast 1;
        if (var12 == null) {
            var12 = 0.0;
        }
        if (var11 == null) {
            var11 = 0.0;
        }
        if (var40 == null) {
            var40 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.common, "timeDoorLightOn", var40);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var11, Float);
        pivot2.centerFactorY = cast(var12, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.dLight = hSprite;
        this._level.scroller.addChildAt(this.dLight, Const.DP_ROOM_MAIN);
        var var51: Null<Int> = 0;
        var var53: Null<Float> = 0.5;
        var var28: Null<Float> = 0.5;
        if (var28 == null) {
            var28 = 0.0;
        }
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var51 == null) {
            var51 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "timeDoorLightOnGlow", var51);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var53, Float);
        pivot3.centerFactorY = cast(var28, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.dGlow = hSprite2;
        this._level.scroller.addChildAt(this.dGlow, Const.DP_ROOM_MAIN);
        this.dGlow.blendMode = h2d.BlendMode.Add;
        this.updateDoorLights();
        super.setPermanentLightTip(Lang.t.untranslated(""), null, Direction.Up);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.dLight != null) {
            this.dLight.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.dGlow != null) {
            this.dGlow.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        HUD.ME.minimap.track(this, 16744448, "minimapTimedDoor", null, null, null, null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var var38: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((var38 < 0.0 ? 0.0 : var38) <= 0.0 && !this.cd._hasSetS(1115684864, 0.4, false) && !this.cd.fastCheck.exists(1117782016)) {
            var var75: String = GetText.inlineL113(Lang.t, "Cette porte a été condamnée il y a ::time::. Dommage...", { _time: Lang.ftime(this._level.game.data.gameTimeS - this.limitS, true, null) });
            if (by.life > 0 && !by.destroyed) {
                by.say(var75, null, null, null);
                if (by.lastSay != null) {
                    var byCd: tool.Cooldown;
                    byCd = by.cd;
                    var byCd2: tool.Cooldown;
                    byCd2 = by.cd;
                    var get3: tool.Cooldown.CdInst;
                    get3 = by.cd.fastCheck.get(226492416);
                    var var84: Float = (get3 == null ? 0.0 : get3.frames);
                    byCd._setF(226492416, var84 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "autoOpen") {
            var gameHero: en.Hero = this._level.game.hero;
            var var5: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            super.openFast(-var5, null);
            super.applyPermanentlyOpen();
        }
        if (k == "announce") {
            this._level.game.log.text(GetText.inlineL113(Lang.t, "Porte minutée déverrouillée !", null), null, null, null);
            Achievements.setAchievement(EAchievement.EXPLO_FIRST_TIMEDDOOR);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var dLight2: HSprite = this.dLight;
        dLight2.posChanged = true;
        dLight2.x = this.side.x;
        dLight2.posChanged = true;
        dLight2.y = this.side.y;
        var var21: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((var21 < 0.0 ? 0.0 : var21) > 0.0) {
            var dGlow2: HSprite = this.dGlow;
            dGlow2.posChanged = true;
            dGlow2.x = this.side.x;
            dGlow2.posChanged = true;
            dGlow2.y = this.side.y - 67.19999999999999;
        } else {
            var dGlow3: HSprite = this.dGlow;
            dGlow3.posChanged = true;
            dGlow3.x = this.side.x;
            dGlow3.posChanged = true;
            dGlow3.y = this.side.y - 24.0;
        }
        var var47: Float = 0.03 * Math.cos(pr.Game.ME.ftime * 0.15);
        this.dGlow.alpha = 0.09 + var47;
        var var54: Float = 1.0 - this.openFactor * 2.0;
        var dGlow4: HSprite = this.dGlow;
        dGlow4.alpha *= (var54 < 0.0 ? 0.0 : (var54 > 1.0 ? 1.0 : var54));
        var var64: Float = 1.0 - this.openFactor * 2.0;
        this.dLight.alpha = (var64 < 0.0 ? 0.0 : (var64 > 1.0 ? 1.0 : var64));
        var dGlow5: HSprite = this.dGlow;
        var dLight3: HSprite = this.dLight;
        dLight3.posChanged = true;
        dGlow5.posChanged = true;
        dGlow5.scaleX = dLight3.scaleX = this.side.scaleX;
    }

    public function updateDoorLights(): Void {
        var var35: Float = this.limitS - this._level.game.data.gameTimeS;
        if ((var35 < 0.0 ? 0.0 : var35) > 0.0) {
            var dLight2: HSprite = this.dLight;
                        dLight2.set(null, "timeDoorLightOn");
            var dGlow2: HSprite = this.dGlow;
                        dGlow2.set(null, "timeDoorLightOnGlow");
        } else {
            var dLight3: HSprite = this.dLight;
                        dLight3.set(null, "timeDoorLightOff");
            var dGlow3: HSprite = this.dGlow;
                        dGlow3.set(null, "timeDoorLightOffGlow");
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.permanentLT.offY = -40.0 * this._level.scroller.scaleY;
        var var66: Float = this.limitS - this._level.game.data.gameTimeS;
        var remain: Float = (var66 < 0.0 ? 0.0 : var66) + 1.0;
        if (this.frozenTime != null) {
            this.pText.set_text(Lang.ftime(cast(this.frozenTime, Float), null, null));
            this.pText.set_textColor(9226015);
        } else {
            if (this._level.game.data.gameTimeS >= this.limitS) {
                if (!this.cd._hasSetF(796917760, 99999.0 * this.cd.baseFps, false)) {
                    var tw2: Tweenie;
                    tw2 = this.tw;
                    

                    
                    

                    

                    var _tween: Tween;
                    _tween = tw2.create_(function(): Dynamic { return this.fxOpenFactor; }, function(_setV: Dynamic): Void { this.fxOpenFactor = cast(_setV, Float); }, 0.1, 0.0, TType.TLinear, cast 200);
                    this._level.fx.timedDoorCondemned(this);
                    this.updateDoorLights();
                }
                if (!this.cd._hasSetF(1119879168, 0.03 * this.cd.baseFps, false)) {
                    this._level.fx.timedDoorCondemnedState(this);
                }
                this.pText.set_text(Lang.t.untranslated(""));
            } else {
                this.pText.set_text(Lang.ftime(remain, null, null));
                this.pText.set_textColor((remain > 10.0 ? 16777215 : 16711680));
            }
        }
        var var164: Bool;
        if (!this.cd.fastCheck.exists(1117782016)) {
            var var160: Float = this.limitS - this._level.game.data.gameTimeS;
            var164 = (var160 < 0.0 ? 0.0 : var160) > 0.0;
        } else {
            var164 = false;
        }
        if (var164) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var173: Float;
                if (e == null) {
                    var173 = 99999.0;
                } else {
                    var var175: Float;
                    if (e == null) {
                        var175 = 99999.0;
                    } else {
                        var var184: Float;
                        var184 = this.cx + this.xr - (e.cx + e.xr);
                        var var197: Float;
                        var197 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                        var175 = var184 * var184 + var197 * var197;
                    }
                    var173 = Math.sqrt(var175);
                }
                if (var173 <= 3.0 && (e.sightCheckCase(this.cx - 1, this.cy, false, null) || e.sightCheckCase(this.cx + 1, this.cy, false, null))) {
                    this._level.fx.timedDoorReached(this);
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEventAt((cast loader.loadCache("sfx/inter/door_speed.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    this.frozenTime = this.limitS - this._level.game.data.gameTimeS + 1.0;
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(1121976320, 0.8 * this.cd.baseFps, false);
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd5._setF(914358272, 1.2 * this.cd.baseFps, false);
                    var cd6: tool.Cooldown;
                    cd6 = this.cd;
                    cd6._setF(1117782016, 99999.0 * this.cd.baseFps, false);
                    if (this._level.game.data._twitchMode && Main.ME.options.twitchCommentary) {
                        new tool.vote.Praise(GetText.inlineL113(Lang.t, "Porte minutée ouverte !", null));
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.inter.door.TimedDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var limitS2: Float = this.limitS;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), limitS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, limitS2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        if (this.frozenTime == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 1;
            var frozenTime2: Float = cast(this.frozenTime, Float);
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            if ((@:privateAccess out5.pos) & 3 == 0) {
                (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), frozenTime2);
            } else {
                var bytesAlignBuffer2: hl.Bytes;
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, frozenTime2);
                ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("limitS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frozenTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.TimedDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.limitS = float;
        if (__ctx.input.get(__ctx.inPos++) == 0) {
            this.frozenTime = null;
        } else {
            var float2: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.frozenTime = float2;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.TimedDoor.__eclids;
    }
}
