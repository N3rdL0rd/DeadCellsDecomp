// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.Room;
import ui.HUD;

class MIChallengeRoom extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.MIChallengeRoom);
    public static var __eclids: Array<Int> = [37352, 38538];

    public var hero: en.Hero;
    public var respawnSpot: tool.CPoint;
    public var active: Bool;
    public var retryCount: Int;
    public var mainDoor: en.inter.door.BossDoor;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        this.mainDoor = null;
        this.retryCount = 0;
        this.active = false;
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
        var var4: Room;
        if (this._level == null) {
            var4 = null;
        } else {
            var var6: LevelMap;
            if (this._level == null) {
                var6 = null;
            } else {
                var6 = this._level.map;
            }
            var4 = var6.getRoomAt(this.cx, this.cy);
        }
        for (m in var4.markers) {
            if (m.kind == "SubTeleportTarget" && m.customId == "MI_BankChallenge") {
                var var23: Room;
                if (this._level == null) {
                    var23 = null;
                } else {
                    var var25: LevelMap;
                    if (this._level == null) {
                        var25 = null;
                    } else {
                        var25 = this._level.map;
                    }
                    var23 = var25.getRoomAt(this.cx, this.cy);
                }
                var var31: Int;
                var31 = var23.x + m.cx;
                var var33: Room;
                if (this._level == null) {
                    var33 = null;
                } else {
                    var var35: LevelMap;
                    if (this._level == null) {
                        var35 = null;
                    } else {
                        var35 = this._level.map;
                    }
                    var33 = var35.getRoomAt(this.cx, this.cy);
                }
                this.respawnSpot = new tool.CPoint(var31, var33.y + m.cy);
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
            var var15: User;
            if (this._level == null) {
                var15 = null;
            } else {
                var15 = this._level.game.user;
            }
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
                var var13: LevelMap;
                if (door._level == null) {
                    var13 = null;
                } else {
                    var13 = door._level.map;
                }
                var12 = var13.getRoomAt(door.cx, door.cy);
            }
            var hero2: en.Hero;
            hero2 = this.hero;
            var var15: Room;
            if (hero2._level == null) {
                var15 = null;
            } else {
                var var26: LevelMap;
                if (hero2._level == null) {
                    var26 = null;
                } else {
                    var26 = hero2._level.map;
                }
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
                var var13: LevelMap;
                if (door._level == null) {
                    var13 = null;
                } else {
                    var13 = door._level.map;
                }
                var12 = var13.getRoomAt(door.cx, door.cy);
            }
            var hero2: en.Hero;
            hero2 = this.hero;
            var var15: Room;
            if (hero2._level == null) {
                var15 = null;
            } else {
                var var26: LevelMap;
                if (hero2._level == null) {
                    var26 = null;
                } else {
                    var26 = hero2._level.map;
                }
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
                gc.cm.__add(() -> {}, 800, null);
                gc.cm.__add(() -> this.hero.spr.get_anim().play("what", null, null).stopOnLastFrame(), 0, null);
                gc.cm.__add(() -> {}, 1100, null);
                gc.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        arg0Hero.dir = 1;
    }, 0, null);
                gc.cm.__add(() -> this.openDoor(), 0, null);
                gc.cm.__add(() -> {}, 200, null);
                gc.cm.__add(() -> this.hero.spr.get_anim().play("determined", null, null).stopOnLastFrame(), 0, null);
                gc.cm.__add(() -> {}, 1000, null);
                gc.cm.__add(() -> gc.destroyed = true, 0, null);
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
                gc1.cm.__add(() -> {}, 1000, null);
                gc1.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        arg0Hero.dir = 1;
    }, 0, null);
                gc1.cm.__add(() -> this.hero.spr.get_anim().play("fuckOff", null, null).stopOnLastFrame(), 0, null);
                gc1.cm.__add(() -> {}, 1500, null);
                gc1.cm.__add(() -> gc1.destroyed = true, 0, null);
            }
        }
        this.hero.setPauseInfection(false);
        this.unlockHeroInventory();
        this.active = false;
    }

    public override function fixedUpdate(): Void {
    }

    public override function getCLID(): Int {
        return en.MIChallengeRoom.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.respawnSpot);
        var var5: Int = (this.active ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
        var retryCount2: Int = this.retryCount;
        if (retryCount2 >= 0 && retryCount2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = retryCount2;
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
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), retryCount2);
            @:privateAccess out5.pos += 4;
        }
        __ctx.addKnownRef(this.mainDoor);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("respawnSpot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.CPoint"));
        schema.fieldsNames.push("active");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("retryCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("mainDoor");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.door.BossDoor"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.MIChallengeRoom.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.active = false;
        this.retryCount = 0;
        this.mainDoor = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.respawnSpot = (cast __ctx.getRef(tool.CPoint, tool.CPoint.__clid) : tool.CPoint);
        this.active = __ctx.input.get(__ctx.inPos++) != 0;
        var var23: Int = __ctx.input.get(__ctx.inPos++);
        if (var23 == 128) {
            var23 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.retryCount = var23;
        this.mainDoor = (cast __ctx.getRef(en.inter.door.BossDoor, en.inter.door.BossDoor.__clid) : en.inter.door.BossDoor);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.MIChallengeRoom.__eclids;
    }

}
