// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import libs.RandDeck;

class PiggyBankKid extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.PiggyBankKid);
    public static var __eclids: Array<Int> = [47065, 151, 47977, 38538];

    public var headFlip: Bool;
    public var crying: Bool;
    public var piggy: en.inter.PiggyBank;

    public function new(lvl: pr.Level, r: Room) {
        this.piggy = null;
        this.crying = false;
        this.headFlip = false;
        super(lvl, NpcId.PiggyBankKid);
        super.autoPlace(r, "PiggyBankKid", 1);
        this.radius = 24.0;
        this.hei = 60.0;
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        var var33: Int;
        this.piggy = (pr.Level.inlineL41(this._level.entitiesByClass, 31900) : Array<Dynamic>)[0];
        var piggy2: en.inter.PiggyBank = this.piggy;
        if (piggy2 == null) {
            var33 = this.dir;
        } else {
            var33 = ((piggy2.cx + piggy2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        var var44: Int = (var33 >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var44) {
            this.onDirChange(var44);
        }
        this.dir = var44;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/bankGuillains.atlas"), "GuillainKidIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("GuillainKidCrying", 2, 0.2, () -> this.crying, true, null);
        this.spr.get_anim().registerStateAnim("GuillainKidIdleFlip", 1, 0.2, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim("GuillainKidIdle", 0, 0.2, null, true, null);
    }

    public override function onFocus(): Void {
    }

    public function setCrying(): Void {
        this._level.fx.dispShockWave(super.get_headX(), super.get_headY(), 72.0, cast 1, 0.15);
        this.crying = true;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/npc/bank_piggybank_cry.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this);
    }

    public override function fixedUpdate(): Void {
        var var32: Int;
        var var53: Int;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(520093696)) {
            return;
        }
        var cx2: Float = this.cx;
        var cy2: Float = this.cy;
        var heroCx: Float = this._level.game.hero.cx;
        var heroCy: Float = this._level.game.hero.cy;
        if (Math.sqrt((cx2 - heroCx) * (cx2 - heroCx) + (cy2 - heroCy) * (cy2 - heroCy)) > 9.0) {
            var piggy2: en.inter.PiggyBank = this.piggy;
            if (piggy2 == null) {
                var32 = this.dir;
            } else {
                var32 = ((piggy2.cx + piggy2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var45: Int = (var32 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var45) {
                this.onDirChange(var45);
            }
            this.dir = var45;
            this.headFlip = false;
            return;
        }
        if (!this.crying) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero == null) {
                var53 = this.dir;
            } else {
                var53 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.headFlip = var53 != this.dir;
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.PiggyBankKid.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.crying ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        __ctx.addKnownRef(this.piggy);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("crying");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("piggy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.PiggyBank"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.PiggyBankKid.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.crying = false;
        this.piggy = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.crying = input2.get(inPos2) != 0;
        this.piggy = (cast __ctx.getRef(en.inter.PiggyBank, en.inter.PiggyBank.__clid) : en.inter.PiggyBank);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.PiggyBankKid.__eclids;
    }
}
