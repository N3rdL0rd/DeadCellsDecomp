// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.Room;
import ui.HUD;

class MIChallengeRoom extends Entity {
    @:generated public static var __eclids: Array<Int> = [37352, 38538];

    public var hero: en.Hero;
    @:s public var respawnSpot: tool.CPoint;
    @:s public var active: Bool = false;
    @:s public var retryCount: Int = 0;
    @:s public var mainDoor: en.inter.door.BossDoor = null;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        super(lvl, cx, cy);
        this.collisionMode = CollisionMode.None;
        this.hero = hero;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.getRespawnSpot();
        this.colLayer = 0;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function getRespawnSpot(): Void {
        for (m in (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).markers) {
            if (m.kind == "SubTeleportTarget" && m.customId == "MI_BankChallenge") {
                this.respawnSpot = new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + m.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + m.cy);
            }
        }
    }


    public function startChallenge(): Void {
        if (this.active) {
            return;
        }
        this.populateChest();
        this.lockHeroInventory();
        this.hero.setPauseInfection(true);
        this.closeDoor();
        this.active = true;
    }

    public function populateChest(): Void {
        var var1: Array<en.inter.TreasureChest> = ([] : Array<en.inter.TreasureChest>);
        for (var12 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 5789) : Array<en.inter.TreasureChest>)) {
            if (var12.hasMultipleInvItem()) {
                var1.push(var12);
            }
        }
        var tc: en.inter.TreasureChest = var1[0];
        if (tc != null) {
            var var15: User = (this._level == null ? null : this._level.game.user);
            if (!var15.itemMeta.hasRevealedItem("Banker")) {
                tc.addBlueprint("Banker");
            }
        }
    }

    public override function init(): Void {
        super.init();
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
        if (this.active) {
            for (i in this.hero.inventory.items) {
                HUD.ME.setSkillFade(i, true);
            }
        }
    }

    public function lockHeroInventory(): Void {
        this.hero.weaponsManager.addWeaponLock("bankChallenge");
        this.hero.activeSkillsManager.addSkillLock("bankChallenge");
        this.refreshHeroInventoryHud(true);
    }

    public function unlockHeroInventory(): Void {
        this.hero.weaponsManager.removeWeaponLock("bankChallenge");
        this.hero.activeSkillsManager.removeSkillLock("bankChallenge");
        this.refreshHeroInventoryHud(false);
    }

    public function refreshHeroInventoryHud(isInventoryAvailable: Bool): Void {
        for (i in this.hero.inventory.items) {
            HUD.ME.setSkillFade(i, isInventoryAvailable);
            if (isInventoryAvailable) {
                this.hero.highlighHudSlotFor(i, 16724736, cast 2);
            }
        }
    }

    public function closeDoor(): Void {
        if (this.mainDoor != null) {
            this.mainDoor.closeAndLock(null);
            return;
        }
        for (door in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            var var12: Room;
            if (door._level == null) {
                var12 = null;
            } else {
                var var13: LevelMap = (door._level == null ? null : door._level.map);
                var12 = var13.getRoomAt(door.cx, door.cy);
            }
            var hero2: en.Hero;
            hero2 = this.hero;
            var var15: Room;
            if (hero2._level == null) {
                var15 = null;
            } else {
                var var26: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var15 = var26.getRoomAt(hero2.cx, hero2.cy);
            }
            if (var12 == var15) {
                this.mainDoor = door;
                door.closeAndLock(null);
            }
        }
    }

    public function openDoor(): Void {
        if (this.mainDoor != null) {
            this.mainDoor.openAndUnlock();
            return;
        }
        for (door in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
            var var12: Room;
            if (door._level == null) {
                var12 = null;
            } else {
                var var13: LevelMap = (door._level == null ? null : door._level.map);
                var12 = var13.getRoomAt(door.cx, door.cy);
            }
            var hero2: en.Hero;
            hero2 = this.hero;
            var var15: Room;
            if (hero2._level == null) {
                var15 = null;
            } else {
                var var26: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var15 = var26.getRoomAt(hero2.cx, hero2.cy);
            }
            if (var12 == var15) {
                door.openAndUnlock();
            }
        }
    }

    public function tpFeedback(from: tool.FPoint): Void {
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEvent((cast loader.loadCache("sfx/env/trap_electric_tp.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var hero2: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        this._level.fx.entityTeleport(from.x, from.y, (hero2.cx + hero2.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5, 16711680);
        var hero4: en.Hero = this.hero;
        var hero5: en.Hero = this.hero;
        this._level.fx.heroRespawnArrival((hero4.cx + hero4.xr) * 24.0 + this.hero.dir * 5, (hero5.cy + hero5.yr) * 24.0, 13796397);
    }

    public function endChallenge(win: Bool = false): Void {
        if (!win) {
            var var39: Bool;
            if (this.hero.life > 0) {
                var hero2: en.Hero;
                hero2 = this.hero;
                var39 = (hero2.affects[32].length > 0 || hero2.hasWeaponEquipped("EvilSword") || hero2.hasWeaponEquippedInBackpack("EvilSword")) && !this.hero.inventory.hasItem("ASP_Damned");
            } else {
                var39 = true;
            }
            if (var39) {
                return;
            }
            if (this.respawnSpot == null) {
                this.getRespawnSpot();
            }
            var hero3: en.Hero = this.hero;
            var from: tool.FPoint = new tool.FPoint((hero3.cx + hero3.xr) * 24.0, (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5);
            this.hero.setPosCase(this.respawnSpot.cx, this.respawnSpot.cy, null, null);
            this.tpFeedback(from);
            this.retryCount++;
            this.hero.spr.get_anim().stopWithStateAnims();
            if (this.retryCount < 3) {
                var gc: GameCinematic;
                gc = new GameCinematic();
                gc.cm.__beginNewQueue();
                gc.cm.__add(function() {}, 800, null);
                gc.cm.__add(function() { this.hero.spr.get_anim().play("what", null, null).stopOnLastFrame(); }, 0, null);
                gc.cm.__add(function() {}, 1100, null);
                gc.cm.__add(function() {
                    var arg0Hero: en.Hero = this.hero;
                    if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
                        arg0Hero.onDirChange(1);
                    }
                    @:bypassAccessor arg0Hero.dir = 1;
                }, 0, null);
                gc.cm.__add(function() { this.openDoor(); }, 0, null);
                gc.cm.__add(function() {}, 200, null);
                gc.cm.__add(function() { this.hero.spr.get_anim().play("determined", null, null).stopOnLastFrame(); }, 0, null);
                gc.cm.__add(function() {}, 1000, null);
                gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
            } else {
                this.openDoor();
            }
        } else {
            if (this.mainDoor != null && !this.mainDoor._closed) {
                this.mainDoor.closeAndLock(null);
                return;
            }
            if (this.retryCount > 2) {
                this.hero.spr.get_anim().stopWithStateAnims();
                var gc1: GameCinematic;
                gc1 = new GameCinematic();
                gc1.cm.__beginNewQueue();
                gc1.cm.__add(function() {}, 1000, null);
                gc1.cm.__add(function() {
                    var arg0Hero: en.Hero = this.hero;
                    if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
                        arg0Hero.onDirChange(1);
                    }
                    @:bypassAccessor arg0Hero.dir = 1;
                }, 0, null);
                gc1.cm.__add(function() { this.hero.spr.get_anim().play("fuckOff", null, null).stopOnLastFrame(); }, 0, null);
                gc1.cm.__add(function() {}, 1500, null);
                gc1.cm.__add(function() { gc1.destroyed = true; }, 0, null);
            }
        }
        this.hero.setPauseInfection(false);
        this.unlockHeroInventory();
        this.active = false;
    }

    public override function fixedUpdate(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.MIChallengeRoom.__eclids;
    }

}
