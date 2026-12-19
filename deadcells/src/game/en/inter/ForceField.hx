// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.Room;
import ui.HUD;
import libs.data.GetText;
class ForceField extends en.Interactive {
    public static var __eclids: Array<Int> = [47407, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.ForceField);

    public var closed: Bool;
    public var cHei: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, startClosed: Bool) {
        super(lvl, x, y);
        this.closed = false;
        this.radius = 12.0;
        this.cHei = 1;
        while (true) {
            var var11: LevelMap;
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            var cx2: Int;
            cx2 = this.cx;
            var var23: Int;
            var23 = this.cy - this.cHei;
            if (cx2 < 0 || cx2 >= var11.wid || var23 < 0 || var23 >= var11.hei || var11.collisions[cx2 + var23 * var11.wid] & 225 == 1 || this.cy - this.cHei <= 0) {
                break;
            }
            this.cHei++;
        }
        this.hei = this.cHei * 24;
        this.isAlwaysUpdated = true;
        this.triggerability = Triggerability.Always;
        super.disableAllPhysics();
        this.applyCollisions();
        if (startClosed) {
            this.close(false);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this._level.game.isScoring()) {
            var var6: Room;
            if (this._level == null) {
                var6 = null;
            } else {
                var var7: LevelMap;
                if (this._level == null) {
                    var7 = null;
                } else {
                    var7 = this._level.map;
                }
                var6 = var7.getRoomAt(this.cx, this.cy);
            }
            if (var6.rType == "ScoreDoor" && this.closed) {
                HUD.ME.minimap.track(this, 14300965, "minimapMagicGate", null, null, null, null, null);
            }
        }
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        super.onDistantTrigger(trigger, by);
        if (this.closed) {
            this.open();
        } else {
            this.close(null);
        }
    }

    public function applyCollisions(): Void {
        var cHei2: Int = this.cHei;
        for (d in 0...cHei2) {
            var var6: LevelMap;
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var c: Int;
            c = var6.collisions[this.cx + (this.cy - d) * var6.wid];
            c = c & -3;
            c = (this.closed ? c | 1 : c & -2);
            c = c & -5;
            c = c | 32;
            var var9: LevelMap;
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            var9.collisions[this.cx + (this.cy - d) * var9.wid] = c;
        }
    }

    public function open(): Void {
        if (!this.closed) {
            return;
        }
        this.closed = false;
        this.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        var cHei2: Int = this.cHei;
        for (d in 0...cHei2) {
            this._level.fx.columnWallOpening((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (0.5 + d) * 24.0, 5988300);
        }
        if (this._level.game.isScoring()) {
            var var16: Room;
            if (this._level == null) {
                var16 = null;
            } else {
                var var17: LevelMap;
                if (this._level == null) {
                    var17 = null;
                } else {
                    var17 = this._level.map;
                }
                var16 = var17.getRoomAt(this.cx, this.cy);
            }
            if (var16.rType == "ScoreDoor") {
                HUD.ME.minimap.stopTracking(this);
            }
        }
    }

    public function close(feedbacks: Null<Bool> = true): Void {
        if (this.closed) {
            return;
        }
        this.closed = true;
        this.applyCollisions();
        this._level.needReparsePlatforms(new tool.CPoint(this.cx, this.cy));
        if (cast(feedbacks, Bool)) {
            var la: level.LevelAudio = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            la.playEventOn((cast loader.loadCache("sfx/enm/enm_behemoth_barrierspop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
            this._level.fx.columnWallClosing((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cHei * 24, 5988300);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.closed && !this.cd._hasSetS(1006632960, 0.06, false)) {
            this._level.fx.columnWall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cHei * 24, 5098971, 4542635);
        }
        var var118: Bool;
        if (this._level.game.isScoring() && !this._level.game.scoring.endOpened && !this._level.game.hasCinematic()) {
            var gameHero: en.Hero = this._level.game.hero;
            var var89: Float;
            if (gameHero == null) {
                var89 = 99999.0;
            } else {
                var var91: Float;
                if (gameHero == null) {
                    var91 = 99999.0;
                } else {
                    var var99: Float;
                    var99 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var112: Float;
                    var112 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var91 = var99 * var99 + var112 * var112;
                }
                var89 = Math.sqrt(var91);
            }
            var118 = var89 <= 2.0;
        } else {
            var118 = false;
        }
        if (var118 && !this.cd._hasSetS(520093696, 99999.0, false)) {
            var gameHero2: en.Hero = this._level.game.hero;
            var var157: String = GetText.inlineL113(Lang.t, "Il y a sûrement quelque part un moyen d'ouvrir cette barrière...", null);
            if (gameHero2.life > 0 && !gameHero2.destroyed) {
                gameHero2.say(var157, null, null, null);
                if (gameHero2.lastSay != null) {
                    var cd4: tool.Cooldown;
                    cd4 = gameHero2.cd;
                    var cd5: tool.Cooldown;
                    cd5 = gameHero2.cd;
                    var get4: tool.Cooldown.CdInst;
                    get4 = gameHero2.cd.fastCheck.get(226492416);
                    var var167: Float;
                    if (get4 == null) {
                        var167 = 0.0;
                    } else {
                        var167 = get4.frames;
                    }
                    cd4._setF(226492416, var167 / gameHero2.cd.baseFps * 0.7 * cd5.baseFps, false);
                    gameHero2.lastSay.hideBg();
                    gameHero2.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var gameHero3: en.Hero = this._level.game.hero;
            var var206: Float;
            if (gameHero3 == null) {
                var206 = 99999.0;
            } else {
                var var208: Float;
                if (gameHero3 == null) {
                    var208 = 99999.0;
                } else {
                    var var218: Float;
                    var218 = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                    var var233: Float;
                    var233 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
                    var208 = var218 * var218 + var233 * var233;
                }
                var206 = Math.sqrt(var208);
            }
            if (var206 > 4.0) {
                var cd6: tool.Cooldown;
                cd6 = this.cd;
                cd6._unsetK(520093696);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ForceField.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.ForceField.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.closed ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var cHei2: Int = this.cHei;
        if (cHei2 >= 0 && cHei2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = cHei2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), cHei2);
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("closed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("cHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.ForceField.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.closed = __ctx.input.get(__ctx.inPos++) != 0;
        var var15: Int = __ctx.input.get(__ctx.inPos++);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.cHei = var15;
    }
}
