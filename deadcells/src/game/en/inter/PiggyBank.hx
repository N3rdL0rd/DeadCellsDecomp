// This file has been completely decompiled.
package en.inter;

import level.LevelAudio;
import ui.LightTip;
import libs.data.GetText;

class PiggyBank extends en.Interactive {
    public static var __eclids: Array<Int> = [31900, 47977, 38538];
    @:s public var kid: en.inter.npc.PiggyBankKid = null;
    @:s public var goldGaveByHero: Int = 0;
    public var maxGold: Int = 5;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.frict = 0.7;
        this.hei = 16.799999999999997;
        this.radius = 12.0;
        this.baseWeight = 0.0;
        super.initLife(3.0, null);
        this.ignoreDetection = true;
        super.set_targetable(true);
        super.set_team(this._level.teamMob);
        super.setAffectS(26, 99999.0);
        super.setAffectS(21, 99999.0);
        this.bumpResistance = 1.0;
    }

    public override function onFocus(): Void {
        if (!this.canBeActivated(this._level.game.hero)) {
            return;
        }
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "U28_PIGGYBANK_GIVE_MONEY ::amountGive::", { _amountGive: 1 }), null, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return this.goldGaveByHero < this.maxGold && this._level.game.data.money > 0 && this.life > 0;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        super.colorBlink(16767334, 0.2 + this.goldGaveByHero / (this.maxGold * 2), 0.25);
        var gameHero: en.Hero = this._level.game.hero;
        var heroPos: Float = (gameHero.cx + gameHero.xr) * 24.0;
        super.recoil(((this.cx + this.xr) * 24.0 < heroPos ? -1 : 1) * this.goldGaveByHero);
        by.substractMoney(1, true);
        this.goldGaveByHero++;
        if (this.goldGaveByHero == this.maxGold) {
            var audioRecv1 = this._level.lAudio;
            var loader1: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv1.playEventAt((cast loader1.loadCache("sfx/inter/bank_piggybank_coin_full.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            if (this.kid == null) {
                this.kid = (pr.Level.inlineL41(this._level.entitiesByClass, 47065) : Array<en.inter.npc.PiggyBankKid>)[0];
            }
            this._level.fx.wormGrenadeParry(this.kid);
        } else {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventAt((cast loader.loadCache("sfx/inter/bank_piggybank_coin.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function init(): Void {
        super.init();
        this.kid = (pr.Level.inlineL41(this._level.entitiesByClass, 47065) : Array<en.inter.npc.PiggyBankKid>)[0];
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.setSprite();
    }

    public function setSprite(): Void {
        var life2: Int = this.life;
        switch (life2) {
            case 1:
                super.initSprite(this._level.slib, "lore/piggyBankBroken", 0.5, cast 1, Const.DP_ROOM_MAIN, true, null, this._level.norm);
                this.spr.setFrame(1);
            case 2:
                super.initSprite(this._level.slib, "lore/piggyBankBroken", 0.5, cast 1, Const.DP_ROOM_MAIN, true, null, this._level.norm);
            case 3:
                super.initSprite(this._level.slib, "lore/piggyBank", 0.5, cast 1, Const.DP_ROOM_MAIN, true, null, this._level.norm);
            default:
                super.initSprite(this._level.slib, "lore/piggyBankBroken", 0.5, cast 1, Const.DP_ROOM_MAIN, true, null, this._level.norm);
                this.spr.setFrame(2);
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        super.colorBlink(16767334, cast 1, 0.25);
        this.setSprite();
    }

    public override function onDie(): Void {
        this._level.fx.jarExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - (5.0 + Math.random() * 5.0), 15704666, 8859423, this.lastAtkData != null ? this.lastAtkData.dirSourceToTarget() : 0);
        this.dropLoot(4 + this.goldGaveByHero, 4 + this.goldGaveByHero);
        if (this.kid == null) {
            this.kid = (pr.Level.inlineL41(this._level.entitiesByClass, 47065) : Array<en.inter.npc.PiggyBankKid>)[0];
        }
        this.kid.setCrying();
        var lAudio2: LevelAudio = this._level.lAudio;
        var random2: Int = Std.random(4);
        var var25: hxd.res.Sound = switch (random2) {
            case 0: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break1.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 1: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break2.wav", hxd.res.Sound); }) : hxd.res.Sound);
            case 2: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break3.wav", hxd.res.Sound); }) : hxd.res.Sound);
            default: (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/item_break4.wav", hxd.res.Sound); }) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var25, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.8 + Math.random() * 0.19999999999999996, null, null);
    }

    public function drop(amount: Int, speed: Float): Void {
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this._level, this.cx, this.cy);
        droppedGold.dy = Math.random() * speed * (Std.random(2) * 2 - 1);
        droppedGold.dx = Math.random() * speed * (Std.random(2) * 2 - 1);
    }

    public function dropLoot(goldAmount: Int, dropNumber: Int, speed: Float = 0.6): Void {
        var totalDropped: Int = 0;
        var i: Int = 0;
        var var8: Int = dropNumber - 1;
        while (i < var8) {
            i++;
            var droppedAmount: Int = Math.floor(goldAmount / dropNumber);
            totalDropped += droppedAmount;
            this.drop(droppedAmount, speed);
        }
        if (goldAmount - totalDropped > 0) {
            this.drop(goldAmount - totalDropped, speed);
        }
    }

    public override function fixedUpdate(): Void {
        this.dx = 0.0;
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.PiggyBank.__eclids;
    }

}
