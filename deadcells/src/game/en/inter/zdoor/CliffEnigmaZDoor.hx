// This file has been completely decompiled.
package en.inter.zdoor;

import cine.Cinematic.UseChallengeZDoor;
import level.LevelMap;
import level.ZDoorType;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.DefLighted;
import shader.NormalMap;
class CliffEnigmaZDoor extends en.inter.zdoor.ChallengeZDoor {
    public static var __eclids: Array<Int> = [50608, 62601, 3929, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.zdoor.CliffEnigmaZDoor);

    public var runes: en.inter.zdoor.CliffRuneCombo;
    public var correctFound: Bool;
    public var hsRune1: HSprite;
    public var hsRune2: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, destMap: LevelMap, linkId: Int, isArrival: Bool, runes: en.inter.zdoor.CliffRuneCombo) {
        super(lvl, x, y, destMap, linkId, isArrival, ZDoorType.CliffEnigma);
        this.runes = runes;
        this.correctFound = isArrival;
    }

    public override function checkChallengeCondition(): Void {
        if (this.state != 0) {
            return;
        }
        if (Type.enumIndex(this.type) == 5) {
            if (this.runes == this._level.getCliffEnigmaAnswer()) {
                this.correctFound = true;
                this.permaOpen();
            } else {
                this.permaClose();
            }
            for (otherDoor in (cast pr.Level.inlineL41(this._level.entitiesByClass, 50608) : Array<en.inter.zdoor.CliffEnigmaZDoor>)) {
                if (otherDoor != this) {
                    otherDoor.correctFound = this.correctFound;
                    otherDoor.permaClose();
                }
            }
        } else {
            ui.Console.ME.logError("Unexpected ChallengeZDoor with " + Std.string(this.type) + " type");
        }
    }

    public override function initGfx(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.initGfx();
        var cd2: tool.Cooldown = this.cd;
        var var62: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(918552576);
        if (get2 == null || !(var62 < get2.frames) || !false) {
            if (var62 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var62;
                } else {
                    cdInst = new tool.Cooldown.CdInst(918552576, var62);
                    cd2.fastCheck.set(918552576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.hsFront != null) {
            var hsFront2: HSprite = this.hsFront;
            if (hsFront2 != null && hsFront2.parent != null) {
                hsFront2.parent.removeChild(hsFront2);
            }
        }
        var var17: Null<Int> = 0;
        var var18: Null<Float> = 0.5;
        var var19: Null<Float> = cast 1;
        if (var19 == null) {
            var19 = 0.0;
        }
        if (var18 == null) {
            var18 = 0.0;
        }
        if (var17 == null) {
            var17 = 0;
        }
        var hSprite: HSprite = new HSprite(this._level.slib, "enigmaDoorFrame", var17, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var18, Float);
        pivot2.centerFactorY = cast(var19, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.hsFront = hSprite;
        this.hsFront.blendMode = h2d.BlendMode.None;
        (cast this.hsFront.addShader(new DefLighted(0.85)) : DefLighted);
        (cast this.hsFront.addShader(new NormalMap(this._level.norm)) : NormalMap);
        this._level.lDisp.applyLayerConf(this.hsFront, "MainBackWalls");
        this._level.scroller.addChildAt(this.hsFront, this.curLayer);
        var runeName1: String = (this.runes == en.inter.zdoor.CliffRuneCombo.BC ? "enigmaRune2" : "enigmaRune1");
        var runeName2: String = (this.runes == en.inter.zdoor.CliffRuneCombo.AB ? "enigmaRune2" : "enigmaRune3");
        var var99: Null<Int> = 0;
        var var101: Null<Float> = 0.5;
        var var43: Null<Float> = 0.5;
        if (var43 == null) {
            var43 = 0.0;
        }
        if (var101 == null) {
            var101 = 0.0;
        }
        if (var99 == null) {
            var99 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.fx, runeName1, var99, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var101, Float);
        pivot3.centerFactorY = cast(var43, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.hsRune1 = hSprite2;
        this._level.scroller.addChildAt(this.hsRune1, Const.DP_ROOM_MAIN_FX);
        var hsRune12: HSprite = this.hsRune1;
        hsRune12.posChanged = true;
        hsRune12.x = (this.cx + this.xr) * 24.0 - 12.0;
        hsRune12.posChanged = true;
        hsRune12.y = (this.cy + this.yr) * 24.0 - 84.0;
        var var134: Null<Int> = 0;
        var var136: Null<Float> = 0.5;
        var var53: Null<Float> = 0.5;
        if (var53 == null) {
            var53 = 0.0;
        }
        if (var136 == null) {
            var136 = 0.0;
        }
        if (var134 == null) {
            var134 = 0;
        }
        var hSprite3: HSprite = new HSprite(Assets.fx, runeName2, var134, null);
        if (null != null) {
            null.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var136, Float);
        pivot4.centerFactorY = cast(var53, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (null != null) {
            hSprite3.smooth = null;
        }
        this.hsRune2 = hSprite3;
        this._level.scroller.addChildAt(this.hsRune2, Const.DP_ROOM_MAIN_FX);
        var hsRune22: HSprite = this.hsRune2;
        hsRune22.posChanged = true;
        hsRune22.x = (this.cx + this.xr) * 24.0 + 12.0;
        hsRune22.posChanged = true;
        hsRune22.y = (this.cy + this.yr) * 24.0 - 84.0;
        this.updateRunesGlowColor();
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.hsRune1 != null) {
            var hsRune12: HSprite = this.hsRune1;
            if (hsRune12 != null && hsRune12.parent != null) {
                hsRune12.parent.removeChild(hsRune12);
            }
            this.hsRune1 = null;
        }
        if (this.hsRune2 != null) {
            var hsRune22: HSprite = this.hsRune2;
            if (hsRune22 != null && hsRune22.parent != null) {
                hsRune22.parent.removeChild(hsRune22);
            }
            this.hsRune2 = null;
        }
    }

    public function updateRunesGlowColor(): Void {
        var glowColor: Int = (this.state == 1 ? 12278476 : (this.state == 2 ? 5570560 : 6036618));
        super.setGlowColor(glowColor, null, null, this.hsRune1);
        super.setGlowColor(glowColor, null, null, this.hsRune2);
    }

    public override function getClueIconId(forMap: Bool): String {
        if (!forMap) {
            return null;
        }
        return super.getClueIconId(forMap);
    }

    public override function onActivate(by: en.Hero, longPress: Bool): Void {
        this.visited = true;
        super.minimapTracking();
        by.cancelMainSkills(null);
        by.cancelVelocities();
        this.enter(by);
    }

    public override function permaClose(): Void {
        super.removeAllLights(false);
        var l: tool.EntityLight = super.createConfLight("ChallengeZDoorFailed");
        l.offY = -28.0;
        this.state = 2;
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEventAt((cast loader1.loadCache("sfx/inter/door_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.7, null, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/spell_ice_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8, null, null);
        this.updateRunesGlowColor();
    }

    public override function permaOpen(): Void {
        super.removeAllLights(false);
        var l: tool.EntityLight = super.createConfLight("ChallengeZDoorSuccess");
        l.offY = -28.0;
        super.open();
        this.state = 1;
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - 84.0, 979350, 120.0, 1.5, null, null);
        this.updateRunesGlowColor();
    }

    public override function enter(h: en.Hero): Void {
        if (this.state == 1) {
            new UseChallengeZDoor(h, this, true, function() {
                cine.LevelTransition.gotoSub(this.destMap, this.linkId);
            });
        } else {
            new UseChallengeZDoor(h, this, false, this.checkChallengeCondition);
        }
    }

    public override function postUpdate(): Void {
        var var10: Bool;
        var var26: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var42: Bool;
        super.postUpdate();
        if (this.state == 2) {
            var cd2: tool.Cooldown = this.cd;
            var var22: Float = 0.06 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1486880768)) {
                var10 = true;
            } else {
                var26 = Math.ffloor(var22 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1486880768);
                if (get2 == null || !(var26 < get2.frames) || !false) {
                    if (var26 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var26;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1486880768, var26);
                            cd2.fastCheck.set(-1486880768, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var10 = false;
            }
            var42 = !var10;
        } else {
            var42 = false;
        }
        if (var42) {
            this._level.fx.lockChain((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 4.0, 108.0, 0.9, 8394966, null);
            this._level.fx.lockChain((this.cx + this.xr) * 24.0 + 5.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 5.0, 120.0, -1.2, 8394966, 0.7);
            this._level.fx.lockChain((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 20.0, 72.0, -0.4, 8394966, 0.5);
            this._level.fx.lockChain((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, 72.0, 0.2, 8394966, 0.8);
        }
    }

    public override function fixedUpdate(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.zdoor.CliffEnigmaZDoor.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.zdoor.CliffEnigmaZDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        hxbit.enumSer.Macros.En_inter_zdoor_CliffRuneCombo.doSerialize(__ctx, this.runes);
        var var4: Int = (this.correctFound ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("runes");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PEnum("en.inter.zdoor.CliffRuneCombo"));
        schema.fieldsNames.push("correctFound");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.zdoor.CliffEnigmaZDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var __e: en.inter.zdoor.CliffRuneCombo = hxbit.enumSer.Macros.En_inter_zdoor_CliffRuneCombo.doUnserialize(__ctx);
        this.runes = __e;
        this.correctFound = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
