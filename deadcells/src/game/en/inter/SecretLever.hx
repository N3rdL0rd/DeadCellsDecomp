// This file has been completely decompiled.
package en.inter;

import cine.SecretExitOpening;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.Outline;
class SecretLever extends en.Interactive {
    public static var __eclids: Array<Int> = [48324, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.SecretLever);

    public var portal: en.inter.Portal;
    public var isUsed: Bool;
    public var runeScale: Float;
    public var runeShake: Float;
    public var rune: HSprite;
    public var int: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, portal: en.inter.Portal) {
        this.int = 0.0;
        this.runeShake = 0.0;
        this.runeScale = 1.0;
        super(lvl, x, y);
        this.portal = portal;
        this.isUsed = false;
        this.activationPriority = 2.0;
        super.set_team(this._level.teamHero);
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        var var67: Float;
        var var74: Float;
        super.initGfx();
        var var3: Null<Int> = 0;
        var var5: Null<Float> = 0.5;
        var var6: Null<Float> = 0.5;
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var5 == null) {
            var5 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "portalRune", var3, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var5, Float);
        pivot2.centerFactorY = cast(var6, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.rune = hSprite;
        this._level.scroller.addChildAt(this.rune, Const.DP_FOREGROUND);
        this.rune.blendMode = h2d.BlendMode.Add;
        var var45: Null<Int> = 0;
        var var47: Null<Float> = 0.5;
        var var26: Null<Float> = 0.5;
        if (var26 == null) {
            var26 = 0.0;
        }
        if (var47 == null) {
            var47 = 0.0;
        }
        if (var45 == null) {
            var45 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.common, "wallSecret", var45, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var47, Float);
        pivot3.centerFactorY = cast(var26, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.outlineDummy = hSprite2;
        this.outlineDummy.alpha = 0.0;
        var outlineDummy2: HSprite = this.outlineDummy;
        outlineDummy2.posChanged = true;
        if (this.spr != null) {
            var67 = this.spr.x;
        } else {
            var67 = (this.cx + this.xr) * 24.0;
        }
        outlineDummy2.x = var67;
        outlineDummy2.posChanged = true;
        if (this.spr != null) {
            var74 = this.spr.y;
        } else {
            var74 = (this.cy + this.yr) * 24.0;
        }
        outlineDummy2.y = var74 + 12.0;
        this._level.scroller.addChildAt(this.outlineDummy, Const.DP_FOREGROUND);
        this.outlineColor = Main.ME.options.outlineSecretsColor;
        if (Main.ME.options.outlineSecrets) {
            this.enableOutline();
        }
    }

    public override function enableOutline(): Void {
        var var15: h2d.col.IPoint;
        this.disableOutline();
        var outlineDummy2: HSprite = this.outlineDummy;
        if (!outlineDummy2.destroyed && outlineDummy2.lib != null && outlineDummy2.groupName != null && outlineDummy2.frameData != null) {
            var frameData2: FrameData = outlineDummy2.frameData;
            outlineDummy2.rawTile.setPosition(frameData2.x, frameData2.y);
            outlineDummy2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var15 = new h2d.col.IPoint();
            if (!outlineDummy2.pivot.isUndefined && !outlineDummy2.pivot.usingFactor) {
                var15.x = -Std.int(outlineDummy2.pivot.coordX + realX2);
                var15.y = -Std.int(outlineDummy2.pivot.coordY + realY2);
            } else {
                if (!outlineDummy2.pivot.isUndefined && outlineDummy2.pivot.usingFactor) {
                    var15.x = -Std.int(realWid2 * outlineDummy2.pivot.centerFactorX + realX2);
                    var15.y = -Std.int(realHei2 * outlineDummy2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = outlineDummy2.rawTile.width;
            var rawTileHeight: Float = outlineDummy2.rawTile.height;
            var15 = new h2d.col.IPoint();
            if (!outlineDummy2.pivot.isUndefined && !outlineDummy2.pivot.usingFactor) {
                var15.x = -Std.int(outlineDummy2.pivot.coordX);
                var15.y = -Std.int(outlineDummy2.pivot.coordY);
            } else {
                if (!outlineDummy2.pivot.isUndefined && outlineDummy2.pivot.usingFactor) {
                    var15.x = -Std.int(rawTileWidth * outlineDummy2.pivot.centerFactorX);
                    var15.y = -Std.int(rawTileHeight * outlineDummy2.pivot.centerFactorY);
                }
            }
        }
        outlineDummy2.rawTile.dx = var15.x;
        outlineDummy2.rawTile.dy = var15.y;
        var curTex: h3d.mat.Texture = outlineDummy2.rawTile.innerTex;
        this.outlineShader = new Outline(curTex, this.outlineColor);
        (cast this.outlineDummy.addShader(this.outlineShader) : Outline);
    }

    public override function disableOutline(): Void {
        if (this.outlineShader != null) {
            this.outlineDummy.removeShader(this.outlineShader);
            this.outlineShader = null;
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.rune != null) {
            this.rune.set_visible(!this.isUsed && !this.isOutOfGame && this.visible);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var gameHero: en.Hero;
        var var22: Bool;
        var heroCd: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (!this.isUsed) {
            if (this._level.game.hero != null) {
                gameHero = this._level.game.hero;
                var22 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                var22 = false;
            }
            if (var22) {
                heroCd = this._level.game.hero.cd;
                get2 = heroCd.fastCheck.get(427819008);
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            }
            new SecretExitOpening(by, this, this.portal);
        }
    }

    public override function disposeGfx(): Void {
        var rune2: HSprite = this.rune;
        if (rune2 != null && rune2.parent != null) {
            rune2.parent.removeChild(rune2);
        }
        var outlineDummy2: HSprite = this.outlineDummy;
        if (outlineDummy2 != null && outlineDummy2.parent != null) {
            outlineDummy2.parent.removeChild(outlineDummy2);
        }
        super.disposeGfx();
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (!this.isUsed) {
            var e: LightTip = super.createLightTip(null);
            e.setDelayS(1.5);
            e.distance = 24.0;
            e.addActivate(GetText.inlineL113(Lang.t, "Utiliser la rune", null), null, 16767232);
        }
    }

    public override function postUpdate(): Void {
        var var50: Float;
        var var63: Float;
        var var15: Bool;
        var var94: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var110: Bool;
        var var119: Float;
        var var128: Float;
        var var141: Float;
        var int2: Float;
        var var149: Float;
        var var151: Float;
        var var160: Float;
        var var173: Float;
        var var181: Float;
        var var182: Float;
        var gameHero: en.Hero;
        var var310: Bool;
        var heroCd: tool.Cooldown;
        var var329: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var361: Bool;
        var var366: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var386: Bool;
        var var412: Float;
        var var414: Float;
        var var424: Float;
        var var439: Float;
        var cd4: tool.Cooldown;
        var var449: Float;
        var var453: Bool;
        var var458: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var var478: Bool;
        super.postUpdate();
        this.rune.set_visible(!this.isUsed);
        var rune2: HSprite = this.rune;
        var runeScale2: Float = this.runeScale;
        rune2.posChanged = true;
        rune2.scaleX = runeScale2;
        rune2.posChanged = true;
        rune2.scaleY = runeScale2;
        var rune3: HSprite = this.rune;
        if (this.spr != null) {
            var50 = this.spr.x;
        } else {
            var50 = (this.cx + this.xr) * 24.0;
        }
        var var60: Float = var50 + Math.sin(0.8 + pr.Game.ME.ftime * 1.2) * this.runeShake;
        if (this.spr != null) {
            var63 = this.spr.y;
        } else {
            var63 = (this.cy + this.yr) * 24.0;
        }
        var var79: Float = var63 + Math.cos(pr.Game.ME.ftime * 1.5) * 2.0 * this.runeShake;
        rune3.posChanged = true;
        rune3.x = var60;
        rune3.posChanged = true;
        rune3.y = var79 + 12.0;
        if (!this.isUsed) {
            var cd2: tool.Cooldown = this.cd;
            var var87: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(396361728)) {
                var15 = true;
            } else {
                var94 = Math.ffloor(var87 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(396361728);
                if (get2 == null || var94 >= get2.frames || !false) {
                    if (var94 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var94;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(396361728, var94);
                            cd2.fastCheck.set(396361728, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var15 = false;
            }
            var110 = !var15;
        } else {
            var110 = false;
        }
        if (var110) {
            var max: Int = 9;
            this.int = 0.0;
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e == null) {
                    var119 = 99999.0;
                } else {
                    var128 = this.cx + this.xr - (e.cx + e.xr);
                    var141 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var119 = var128 * var128 + var141 * var141;
                }
                if (max * max >= var119) {
                    int2 = this.int;
                    if (e == null) {
                        var149 = 99999.0;
                    } else {
                        if (e == null) {
                            var151 = 99999.0;
                        } else {
                            var160 = this.cx + this.xr - (e.cx + e.xr);
                            var173 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                            var151 = var160 * var160 + var173 * var173;
                        }
                        var149 = Math.sqrt(var151);
                    }
                    var181 = 1.0 - var149 / max;
                    if (var181 < int2) {
                        var182 = int2;
                    } else {
                        var182 = var181;
                    }
                    this.int = var182;
                }
            }
            var var202: Float = 0.6 * this.int + this.int * 0.1 * Math.cos(pr.Game.ME.ftime * 0.12 * this.int) + (this.runeScale - 1.0);
            this.rune.alpha = (var202 < 0.0 ? 0.0 : (var202 > 1.0 ? 1.0 : var202));
            var int3: Float = this.int;
            var var212: Float = 16711680 >>> 16;
            var var219: Float = var212 + ((3458418 >>> 16) - var212) * int3;
            var var225: Float = 16711680 >>> 8 & 255;
            var var234: Float = var225 + ((3458418 >>> 8 & 255) - var225) * int3;
            var var238: Float = 16711680 & 255;
            var var245: Float = var238 + ((3458418 & 255) - var238) * int3;
            var var269: Int = Std.int((var219 > 0.0 ? var219 + 0.5 : (var219 < 0.0 ? var219 - 0.5 : 0.0))) << 16 | Std.int((var234 > 0.0 ? var234 + 0.5 : (var234 < 0.0 ? var234 - 0.5 : 0.0))) << 8 | Std.int((var245 > 0.0 ? var245 + 0.5 : (var245 < 0.0 ? var245 - 0.5 : 0.0)));
            var runeColor: h3d.Vector = this.rune.color;
            var var34: Null<Float> = 1.0;
            if (var34 == null) {
                var34 = 1.0;
            }
            var var278: Int = Std.int(cast(var34, Float) * 255.0) << 24 | var269;
            runeColor.x = (var278 >> 16 & 255) / 255.0;
            runeColor.y = (var278 >> 8 & 255) / 255.0;
            runeColor.z = (var278 & 255) / 255.0;
            runeColor.w = (var278 >>> 24) / 255.0;
            if (this._level.game.hero != null) {
                gameHero = this._level.game.hero;
                var310 = gameHero.life > 0 && !gameHero.destroyed;
            } else {
                var310 = false;
            }
            if (var310 && this.int >= 0.1) {
                heroCd = this._level.game.hero.cd;
                var329 = Math.ffloor((cast 25) * this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
                get3 = heroCd.fastCheck.get(427819008);
                if (get3 == null || var329 >= get3.frames || !false) {
                    if (var329 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            heroCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            heroCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var329;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(427819008, var329);
                            heroCd.fastCheck.set(427819008, cdInst2);
                            heroCd.cdList.push(cdInst2);
                        }
                    }
                }
            }
            if (this.outlineShader != null) {
                this.outlineShader.color__.w = this.int;
            }
        }
        if (!this.isUsed) {
            var cd3: tool.Cooldown = this.cd;
            var var357: Float = 0.06 * this.cd.baseFps;
            if (cd3.fastCheck.exists(423624704)) {
                var361 = true;
            } else {
                var366 = Math.ffloor(var357 * 1000.0) / 1000.0;
                get4 = cd3.fastCheck.get(423624704);
                if (get4 == null || var366 >= get4.frames || !false) {
                    if (var366 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var366;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(423624704, var366);
                            cd3.fastCheck.set(423624704, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
                var361 = false;
            }
            var386 = !var361;
        } else {
            var386 = false;
        }
        if (var386) {
            this._level.fx.secretGlow((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 33023, this.int);
        }
        if (!this.isUsed && this._level.game.hero.inventory.hasEquipedAffix("SecretHint")) {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var412 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var414 = 99999.0;
                } else {
                    var424 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var439 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var414 = var424 * var424 + var439 * var439;
                }
                var412 = Math.sqrt(var414);
            }
            if (var412 <= 4.0) {
                cd4 = this.cd;
                var449 = 2.0 * this.cd.baseFps;
                if (cd4.fastCheck.exists(398458880)) {
                    var453 = true;
                } else {
                    var458 = Math.ffloor(var449 * 1000.0) / 1000.0;
                    get5 = cd4.fastCheck.get(398458880);
                    if (get5 == null || var458 >= get5.frames || !false) {
                        if (var458 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd4.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd4.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var458;
                            } else {
                                cdInst4 = new tool.Cooldown.CdInst(398458880, var458);
                                cd4.fastCheck.set(398458880, cdInst4);
                                cd4.cdList.push(cdInst4);
                            }
                        }
                    }
                    var453 = false;
                }
                var478 = !var453;
            } else {
                var478 = false;
            }
            if (var478) {
                this._level.fx.secretHint(this.rune.x, this.rune.y, 33023, 1.0);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.SecretLever.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.SecretLever.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.portal);
        var var5: Int = (this.isUsed ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("portal");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.Portal"));
        schema.fieldsNames.push("isUsed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.SecretLever.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.runeScale = 1.0;
        this.runeShake = 0.0;
        this.int = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.portal = (cast __ctx.getRef(en.inter.Portal, en.inter.Portal.__clid) : en.inter.Portal);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isUsed = input2.get(inPos2) != 0;
    }
}
