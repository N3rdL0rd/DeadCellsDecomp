// This file has been completely decompiled.
package cine;

import ui.EndScoreMode;
import libs.data.GetText;
import light.TopFx;
import ui.GameOver;
import ui.Process;

class HeroDeathBase extends GameCinematic {
    public var container: TopFx;
    public var hom: en.Homunculus;
    public var hero: en.Hero;
    public var corpse: en.HeroDeadCorpse;
    public var mask: h2d.Bitmap;
    public var attacker: Entity;
    public var gameOver: Process;

    public function new(e: en.Hero, lostBody: Bool) {
        super();
        this.hero = e;
        pr.Game.ME.data.stopGameTime = true;
        this.container = new TopFx(null);
        this.hero._level.scroller.addChildAt(this.container, Const.DP_FOREGROUND);
        this.mask = new h2d.Bitmap(h2d.Tile.fromColor(Const.color("TransitionMaskColor"), 1, 1, null, null), this.container);
        var maskTile: h2d.Tile = this.mask.tile;
        maskTile.dx = -Std.int(0.5 * maskTile.width);
        maskTile.dy = -Std.int(0.5 * maskTile.height);
        var heroDeadCorpse: en.HeroDeadCorpse = new en.HeroDeadCorpse(this, this.hero);
        heroDeadCorpse.init();
        this.corpse = heroDeadCorpse;
        this.container.addChild(this.corpse.spr);
        if (!lostBody) {
            pr.Game.ME.curLevel.viewport.track(this.corpse, null);
        }
        var source: Entity = (this.hero.lastAtkData != null && this.hero.lastAtkData.source != null && Std.is(this.hero.lastAtkData.source, en.Mob) ? this.hero.lastAtkData.source : null);
        this.attacker = source;
        if (this.attacker != null) {
            var attacker: Entity = this.attacker;
            var mob: en.Mob = Std.downcast(attacker, en.Mob);
            var hasHighlightOnKill: Bool = mob != null && mob.infos.props != null && mob.infos.props.highlightOnKill != null;
            if (hasHighlightOnKill && !cast(mob.infos.props.highlightOnKill, Bool)) {
                this.attacker = null;
            }
        }
        var dooku: Array<en.mob.boss.Dooku> = pr.Game.ME.curLevel.getEntities(en.mob.boss.Dooku);
        if (dooku.length > 0) {
            dooku[0].deathTaunt();
        }
        if (this.attacker != null && this.attacker.spr != null) {
            var corpse: en.HeroDeadCorpse = this.corpse;
            corpse.dir = -this.hero.lastAtkData.dirSourceToTarget();
            this.attacker.setSpriteParent(this.container);
        }
        for (e in this.hero._level.entities) {
            e.setAffectS(22, 99999.0);
        }
        this.cancellable = false;
    }

    public function sendDeathStats(): Void {
        if (pr.Game.ME.serverStats != null) {
            pr.Game.ME.updateServerStatsHistory();
            pr.Game.ME.serverStats.endKind = "Death";
        }
        tool.ServerApi.sendStats(pr.Game.ME.user, pr.Game.ME.serverStats);
    }

    public function createHomunculus(): Void {
        var homunculus: en.Homunculus = new en.Homunculus(this.hero._level, 0, 0, true, false, null);
        homunculus.init();
        this.hom = homunculus;
        this.hom.setSpriteParent(this.container);
        this.hom.hasGravity = false;
        this.hom.disableRepellingForS(99999.0, true);
        this.hom.bodyScale = 0.0;
        var hom: en.Homunculus = this.hom;
        hom.dir = -this.corpse.dir;
    }

    public function gameOverTitle(): Void {
        if (!ui.Console.ME.flags.exists(ui.Console.HIDE_UI)) {
            var hero2: en.Hero = this.hero;
            var t: String;
            if (hero2._level.game.data.heroInfection >= hero2.getInfectionMax()) {
                t = Lang.t._("Mort par infection");
            } else {
                var hero3: en.Hero = this.hero;
                if (hero3.affects[32].length <= 0 && !hero3.hasWeaponEquipped("EvilSword") && !hero3.hasWeaponEquippedInBackpack("EvilSword") || this.hero.inventory.hasItem("ASP_Damned")) {
                    if (this.hero.inventory.hasEquipedAffix("QuadDamage")) {
                        t = Lang.t._("Corps détruit (dégâts x4)");
                    } else {
                        if (!this.hero.inventory.hasEquipedAffix("DoubleDamage") && !this.hero.inventory.hasEquipedAffix("DoubleDamage")) {
                            t = Lang.t._("Corps détruit");
                        } else {
                            t = Lang.t._("Corps détruit (dégâts x2)");
                        }
                    }
                } else {
                    t = Lang.t._("Mort par malédiction");
                }
            }
            this.gameOver = new GameOver(t, true, null);
        }
    }

    public function endScoreMode(): Void {
        if (GameOver.ME != null) {
            GameOver.ME.destroyed = true;
        }
        this.bars = 0.0;
        super.updateBars();
        new EndScoreMode();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var mask2: h2d.Bitmap = this.mask;
        mask2.scaleX = pr.Game.ME.curLevel.viewport.wid + 10;
        var mask3: h2d.Bitmap = this.mask;
        mask3.scaleY = pr.Game.ME.curLevel.viewport.hei + 10;
        var mask4: h2d.Bitmap = this.mask;
        mask4.x = pr.Game.ME.curLevel.viewport.x - this.mask.scaleX * 0.5;
        var mask5: h2d.Bitmap = this.mask;
        mask5.y = pr.Game.ME.curLevel.viewport.y - this.mask.scaleY * 0.5;
    }
}
