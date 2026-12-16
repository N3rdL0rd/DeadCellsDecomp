// This file has been completely decompiled.
package en.mob;

import libs.heaps.slib.AnimManager;
import libs.heaps.slib.HSprite;
class NunchuckPitcher extends en.mob.Pitcher {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.NunchuckPitcher);
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.NunchuckPitcher {
        var e: en.mob.NunchuckPitcher = new en.mob.NunchuckPitcher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, dmgTier, lifeTier);
        this.hide(0.4);
        super.lockAiS(99999.0);
        super.setAffectS(5, 99999.0);
        if (this.onDirChange != null && this.dir != 1) {
            this.onDirChange(1);
        }
        this.dir = 1;
    }

    public static var __eclids: Array<Int> = [54329, 33887, 32068, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        this.spr.get_anim().play("land", null, null).stopOnLastFrame();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += 30.0;
        this.visible = true;
    }

    public override function spriteUpdate(): Void {
        if (this.hidden) {
            return;
        }
        super.spriteUpdate();
    }

    public function forceReveal(): Void {
        this.reveal();
    }

    public override function reveal(): Void {
        var var5: Int;
        var cdInst: tool.Cooldown.CdInst;
        if (!this.hidden) {
            return;
        }
        this.hidden = false;
        super.enableRepelling();
        if (this.revealer != null) {
            var revealer2: Entity = this.revealer;
            if (revealer2 == null) {
                var5 = this.dir;
            } else {
                var5 = ((revealer2.cx + revealer2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var48: Int = (var5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var48) {
                this.onDirChange(var48);
            }
            this.dir = var48;
            super.addThreat(this.revealer, 100.0);
        }
        super.lockAiS(this.revealDurationS);
        var cd2: tool.Cooldown = this.cd;
        var var63: Float = Math.ffloor(this.revealDurationS * 0.75 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(260046848);
        if (get2 == null || !(var63 < get2.frames) || !false) {
            if (var63 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var63;
                } else {
                    cdInst = new tool.Cooldown.CdInst(260046848, var63);
                    cd2.fastCheck.set(260046848, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var play2: AnimManager = this.spr.get_anim().play("rise", null, null);
        var var83: Float = 0.6 + Math.random() * 0.09999999999999998;
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = var83;
        }
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.revealDurationS, 14305573, 1501552);
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_rising.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, "enm_rise");
    }

    public override function canBeRevealedBy(h: en.Hero): Bool {
        return false;
    }

    public override function hide(revealDurationS: Float): Void {
        this.hidden = true;
        super.disableRepellingForS(99999.0, true);
        this.revealDurationS = revealDurationS;
    }

    public function onCineEnd(): Void {
        this.grabHardyAtk.prepare(null);
        super.unlockAi();
        super.removeAllAffects(5);
    }

    public override function dropLoot(): Void {
        var var4: User;
        super.dropLoot();
        if (this._level == null) {
            var4 = null;
        } else {
            var4 = this._level.game.user;
        }
        if (!var4.itemMeta.hasRevealedItem("NunchuckPan")) {
            this._level.game.user.itemMeta.unlockItem("NunchuckPan");
            var r: String = Cdb.getBlueprintRarity("NunchuckPan");
            this._level.game.log.blueprint("NunchuckPan", r, true, false);
            this._level.viewport.shakeS(0.4, 0.4, 0.6);
            Boot.ME.slowMo(1.5, 0.4, true, null);
            var i: tool.InventItem = tool.InventItem.fromItem("NunchuckPan", this._level.map.lootLevel);
            var lootGen: level.LootGen = new level.LootGen(this._level.game.user, [this._level.map], this._level.map.seed, this._level.game.data.tierDistribution, this._level.game.hero, false, true);
            lootGen.finalizeItem(i, null, false, null, null);
            var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.lastStablePt.cx, this.lastStablePt.cy, i, true, false);
            e.init();
            e.onDropAsLoot();
            e.dx = 0.15 * this._level.game.hero.dir;
        }
    }

    public override function getCLID(): Int {
        return en.mob.NunchuckPitcher.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.NunchuckPitcher.__eclids;
    }
}
