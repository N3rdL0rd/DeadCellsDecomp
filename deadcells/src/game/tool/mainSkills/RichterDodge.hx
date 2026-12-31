// This file has been completely decompiled.
package tool.mainSkills;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetText;
import libs.heaps.GamePad;
import shader.ColorBlend;
import shader.ColorMap;
import tool.Cooldown.Weapon;
import en.Active;

class RichterDodge extends tool.mainSkills.Dodge {
    @:s public var dodgeLock: Bool = false;

    public function new(hero: en.Hero, game: pr.Game, skillInfos: Rows.HeroSkillsRow) {
        super(hero, game, skillInfos);
    }

    public override function init(): Void {
        super.init();
        this.hero.heroSignals.backpackWeaponHitSignal.add(this.onBackpackWeaponHit, null, null, null);
    }

    public override function destroy(): Void {
        super.destroy();
        this.hero.heroSignals.backpackWeaponHitSignal.remove(this.onBackpackWeaponHit);
    }

    public override function passivePreUpdate(): Void {
        super.passivePreUpdate();
        var hero2: en.Hero = this.hero;
        var var20: Bool;
        if (hero2._level != null) {
            var var4: LevelMap = (hero2._level == null ? null : hero2._level.map);
            if (var4 != null) {
                var var26: LevelMap = (hero2._level == null ? null : hero2._level.map);
                var cx2: Int;
                cx2 = hero2.cx;
                var var28: Int;
                var28 = hero2.cy + 1;
                var var51: LevelMap;
                var var53: Int;
                var var54: Int;
                if ((cx2 >= 0 && cx2 < var26.wid && var28 >= 0 && var28 < var26.hei ? var26.collisions[cx2 + var28 * var26.wid] & 1 != 0 : true) && hero2.yr >= (hero2._level == null ? null : hero2._level.map).getGroundYr(hero2.cx, hero2.cy, hero2.xr, hero2.yr) && hero2.dy == 0.0) {
                    var20 = true;
                } else {
                    if (!hero2.ignoreSlopes && Math.abs(hero2.dy) < 0.1) {
                        if (hero2._level == null) {
                            var51 = null;
                        } else {
                            var51 = hero2._level.map;
                        }
                        var53 = hero2.cx;
                        var54 = hero2.cy;
                        var20 = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        var20 = false;
                    }
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        if (var20) {
            this.dodgeLock = false;
        }
    }

    public override function activeFixedUpdate(): Void {
        this.applyDodgeMovement();
    }

    public override function activePostUpdate(): Void {
        var var2: Float = 1.0 - this.cd._getRatio(721420288);
        var var9: Bool;
        if (var2 > 0.2) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(721420288);
            if (get2 == null) {
                var2 = 0.0;
            } else {
                var2 = get2.frames;
            }
            var2 /= this.cd.baseFps;
            var9 = var2 > 0.05;
        } else {
            var9 = false;
        }
        if (var9 && !this.cd._hasSetF(1239416832, 2.0, false)) {
            this.createOnionSkin(this.skillInfos.props.alpha, this.skillInfos.props.duration3);
        }
    }

    public override function canUse(): Bool {
        if (super.canUse()) {
            return !this.dodgeLock;
        }
        return false;
    }

    public override function onReady(): Void {
        if (Main.ME.options.showDodgeCd) {
            this.hero.colorBlink(6737407, 0.7, 0.12);
        }
    }

    public override function onStart(): Void {
        super.onStart();
        var hero2: en.Hero = this.hero;
        if (((hero2._level == null ? null : hero2._level.game.user)).tutorial.complete("RichterDodge") && hero2.tutoTip != null) {
            hero2.tutoTip.hide();
        }
        var heroController: tool.Controller.ControllerAccess = this.hero.controller;
        var var13: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var var105: Float = heroController.axisValue(11, 13, heroController.getMovementSticks(null), heroController.leftDeadZone, var13);
        if (var105 < 0.0) {
            var hero5: en.Hero = this.hero;
            if (hero5.onDirChange != null && hero5.dir != -1) {
                hero5.onDirChange(-1);
            }
            @:bypassAccessor hero5.dir = -1;
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var var272: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var var287: Float = heroController2.axisValue(11, 13, heroController2.getMovementSticks(null), heroController2.leftDeadZone, var272);
            if (var287 > 0.0) {
                var hero6: en.Hero;
                hero6 = this.hero;
                if (hero6.onDirChange != null && hero6.dir != 1) {
                    hero6.onDirChange(1);
                }
                @:bypassAccessor hero6.dir = 1;
            }
        }
        this.cd._unsetK(1241513984);
        var hero7: en.Hero = this.hero;
        var var640: Bool;
        if (hero7.collisionMode != CollisionMode.Ladder && hero7.collisionMode != CollisionMode.WallGrab) {
            var640 = false;
        } else {
            var hero3: en.Hero = this.hero;
            if (!((hero3.dy + hero3.bdy) < 0.0)) {
                var heroController3: tool.Controller.ControllerAccess;
                heroController3 = this.hero.controller;
                var var486: Int;
                var486 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                heroController3.getMovementSticks(true);
                var var39: Float;
                var back: Int = 12;
                var forward: Int = 10;
                if (!heroController3.isInputLocked()) {
                    if (heroController3.parent.isHeld(back)) {
                        var39 = -1.0 * var486;
                    } else if (heroController3.parent.isHeld(forward)) {
                        var39 = 1.0 * var486;
                    } else {
                        var39 = 0.0;
                    }
                } else {
                    var39 = 0.0;
                }
                var640 = var39 > 0.0;
            } else {
                var640 = true;
            }
        }
        if (var640) {
            var map2: LevelMap = this.hero._level.map;
            var var652: Int = this.hero.cx + (this.hero.cy - 3) * map2.wid;
            var var655: Bool;
            if (var652 >= map2.fastSpots.length) {
                var655 = false;
            } else {
                var var72: SpotFlags;
                var72 = map2.fastSpots[var652];
                var spotK: Int = 1;
                if (var72 != null && (spotK > 31 ? var72.high : var72.low) & 1 << spotK != 0) { var655 = true; } else { var655 = false; }
            }
            if (var655) {
                this.hero.cy -= 2;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
            var map3: LevelMap = this.hero._level.map;
            var var683: Int = this.hero.cx + (this.hero.cy - 2) * map3.wid;
            var var686: Bool;
            if (var683 >= map3.fastSpots.length) {
                var686 = false;
            } else {
                var var689: SpotFlags;
                var689 = map3.fastSpots[var683];
                var spotK2: Int = 1;
                if (var689 != null && (spotK2 > 31 ? var689.high : var689.low) & 1 << spotK2 != 0) { var686 = true; } else { var686 = false; }
            }
            if (var686) {
                this.hero.cy -= 1;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
        }
        this.hero.weaponsManager.startBackpackEffects(this.duration);
        this.hero.cancelMainSkills(tool.mainSkills.DiveAttack);
        this.hero.ignoreGround = null;
        var hero10: en.Hero = this.hero;
        FlashLight.create(hero10._level, (hero10.cx + hero10.xr) * 24.0, (hero10.cy + hero10.yr) * 24.0 - hero10.hei * 0.5, 24831, 96.0, 1.0, null, null);
        this.hero.stopClimbing();
        var hero11: en.Hero = this.hero;
        var var789: Bool;
        var789 = (hero11._level != null) && (((hero11._level == null ? null : hero11._level.map)) != null) && (((hero11._level == null ? null : hero11._level.map)).hasColl(hero11.cx, (hero11.cy + 1)) && hero11.yr >= ((hero11._level == null ? null : hero11._level.map)).getGroundYr(hero11.cx, hero11.cy, hero11.xr, hero11.yr) && hero11.dy == 0.0 || !hero11.ignoreSlopes && Math.abs(hero11.dy) < 0.1 && ({ var var769: LevelMap = (hero11._level == null ? null : hero11._level.map); var var771: Int = hero11.cx; var var772: Int = hero11.cy; var771 >= 0 && var771 < var769.wid && var772 >= 0 && var772 < var769.hei && var769.collisions[var771 + var772 * var769.wid] & 512 != 0; }));
        if (var789) {
            var hero12: en.Hero = this.hero;
            var hero4: en.Hero = this.hero;
            this.hero._level.fx.dodgeStart((hero12.cx + hero12.xr) * 24.0, (hero4.cy + hero4.yr) * 24.0, -this.hero.dir, 33023);
        }
        this.hero._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/hero/purpleDLC_richterMode_dash.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.66, null, null);
        this.hero.removeAllAffects(100);
        this.hero.removeAllAffects(98);
        this.hero.removeAllAffects(96);
        this.hero.disableRepellingForS(this.duration, true);
        this.hero.hasGravity = false;
        this.dodgeLock = true;
        this.hero.spr.get_anim().play("richterMode_tackle_start", null, null);
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (!this.cd.fastCheck.exists(1243611136) && !ui.Console.ME.flags.exists("roll")) {
            var hero2: en.Hero = this.hero;
            var e: tool.Team.TeamIterator;
            if (hero2._team == null) {
                e = null;
            } else {
                var var48: tool.Team;
                var48 = hero2._team;
                e = var48.opponentsIterator.reset(var48);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var17: Bool;
                if (Std.is(e1, en.Mob)) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    if (e1 == null) {
                        var17 = false;
                    } else {
                        var var18: Float;
                        if (e1 == null) {
                            var18 = 99999.0;
                        } else {
                            var var57: Float;
                            var57 = (hero3.cx + hero3.xr) * 24.0;
                            var var65: Float;
                            var65 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                            var var71: Float;
                            var71 = (e1.cx + e1.xr) * 24.0;
                            var var79: Float;
                            var79 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var18 = (var57 - var71) * (var57 - var71) + (var65 - var79) * (var65 - var79);
                        }
                        var17 = var18 <= (hero3.radius + e1.radius) * (hero3.radius + e1.radius);
                    }
                } else {
                    var17 = false;
                }
                if (var17) {
                    this.extendDodgeRoll(0.1);
                    this.cd._setF(1243611136, this.cd.baseFps * 0.5, false);
                    return;
                }
            }
        }
        var map2: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        var var154: Bool;
        if (map2.hasColl(heroCx, heroCy)) {
            var map3: LevelMap = this.hero._level.map;
            var heroCx2: Int = this.hero.cx;
            var heroCy2: Int = this.hero.cy;
            var154 = heroCx2 >= 0 && heroCx2 < map3.wid && heroCy2 >= 0 && heroCy2 < map3.hei && map3.collisions[heroCx2 + heroCy2 * map3.wid] & 64 != 0;
        } else {
            var154 = false;
        }
        var var182: Bool;
        if (var154) {
            this.extendDodgeRoll(0.1);
            var map5: LevelMap = this.hero._level.map;
            var var163: Int = this.hero.cx + this.hero.dir;
            var heroCy3: Int = this.hero.cy;
            var182 = map5.hasCollEq(var163, heroCy3, 225, 1);
        } else {
            this.applyEndDodgeMovement();
            this.hero.hasGravity = true;
            return;
        }
        var var206: Bool;
        if (var182) {
            var map4: LevelMap = this.hero._level.map;
            var var189: Int = this.hero.cx + this.hero.dir;
            var heroCy4: Int = this.hero.cy;
            var206 = !(var189 >= 0 && var189 < map4.wid && heroCy4 >= 0 && heroCy4 < map4.hei && map4.collisions[var189 + heroCy4 * map4.wid] & 64 != 0);
        } else {
            var206 = false;
        }
        if (var206) {
            var hero4: en.Hero = this.hero;
            var var212: Int = (-this.hero.dir >= 0 ? 1 : -1);
            if (hero4.onDirChange != null && hero4.dir != var212) {
                hero4.onDirChange(var212);
            }
            @:bypassAccessor hero4.dir = var212;
        }
    }

    public override function onCancel(): Void {
        this.hero.hasGravity = true;
        if (this.hero.affects[3].length <= 0) {
            return;
        }
        var hero2: en.Hero = this.hero;
        hero2.dx *= 0.5;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(0);
        super.onCancel();
    }

    public function applyDodgeMovement(): Void {
        var heroDir: Int = this.hero.dir;
        var propsSpeedComboRoll: Float = this.hero.get_infos().props.speedComboRoll;
        var hero2: en.Hero = this.hero;
        var var7: Float = heroDir;
        var spdComboKills2: Float = hero2.spdComboKills;
        var props2: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = hero2.get_infos().props;
        var var35: Float = (spdComboKills2 >= props2.speedComboMaxMobs ? 1.0 : (hero2.spdComboKills >= hero2.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        var var42: Float = 1.0 + propsSpeedComboRoll * var35;
        var var50: Float = (this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0);
        var var19: Null<Float> = (this.hero.affects[72].length > 0 ? (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2 : 0.0);
        var var102: Float = var7 * (var42 + 0.33 * (var50 + cast(var19, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
        var propsSpeed: Float = cast(this.skillInfos.props.speed, Float);
        var var113: Float = cast(this.skillInfos.props.speed, Float) * cast(this.skillInfos.props.pct, Float);
        var var116: Float = this.cd._getRatio(721420288);
        this.hero.dx = var102 * ((var113 - propsSpeed) * ((1.0 - var116) * (1.0 - var116)) + propsSpeed);
        this.hero.dy = 0.0;
    }

    public function applyEndDodgeMovement(): Void {
        var map2: LevelMap = this.hero._level.map;
        var var17: Int = this.hero.cx + this.hero.dir;
        var heroCy: Int = this.hero.cy;
        if (!(map2.hasColl(var17, heroCy))) {
            var hero2: en.Hero = this.hero;
            hero2.dx *= 0.75;
        } else {
            this.hero.dx = 0.0;
        }
    }

    public function extendDodgeRoll(sec: Float): Void {
        this.hero.setAffectS(3, sec);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(721420288, sec * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(719323136, sec * this.cd.baseFps, false);
        this.hero.disableRepellingForS(sec, null);
    }

    public function createOnionSkin(alpha: Float = 0.3, sec: Float = 1.0): Void {
        var onionSkin: tool.OnionSkin = tool.OnionSkin.fromEntity(this.hero, null, null, alpha, sec);
        onionSkin.blendMode = h2d.BlendMode.Alpha;
        onionSkin.ds = 0.0;
        var s: ColorMap = (cast this.hero.spr.getShader(ColorMap) : ColorMap);
        if (s != null) {
            onionSkin.addAdditionnalShader(s);
        }
        onionSkin.addAdditionnalShader(new ColorBlend(0, 0.5));
    }

    public function onBackpackWeaponHit(weapon: tool.Cooldown.Weapon, target: Entity): Void {
        var targetCd: tool.Cooldown = target.cd;
        targetCd._setF(1237319680, this.cooldown * target.cd.baseFps, false);
    }

    public override function onAffectChange(x: Int, isActive: Bool): Void {
        super.onAffectChange(x, isActive);
        switch (x) {
            case 15:
                if (isActive) {
                    super.cancel();
                }
            case 77:
                if (isActive) {
                    this.cooldown = this.skillInfos.cooldown * cast((cast Data.item.byId.get("ExtraHeal") : Rows.ItemRow2).props.buff, Float);
                } else {
                    this.cooldown = this.skillInfos.cooldown;
                }
        }
    }

    public override function onPickItem(from: Entity, i: tool.InventItem): Void {
        super.onPickItem(from, i);
        var iKind: tool.InventItemKind = i.kind;
        var var7: String;
        switch (iKind) {
            case Weapon(enumParam38):
                var7 = enumParam38;
            case Active(enumParam39):
                var7 = enumParam39;
            case Talisman(enumParam40):
                var7 = enumParam40;
            case BagItem(enumParam41):
                var7 = enumParam41;
            case __D_Passive:
                var7 = null;
            case Consumable(enumParam42):
                var7 = enumParam42;
            case PreciousLoot(enumParam43):
                var7 = enumParam43;
            case Meta(enumParam44):
                var7 = enumParam44;
            case Perk(enumParam45):
                var7 = enumParam45;
            case Skin(enumParam46):
                var7 = enumParam46;
            case Head(enumParam47):
                var7 = enumParam47;
            case Aspect(enumParam48):
                var7 = enumParam48;
            case BossRushStatueUnlock(enumParam49):
                var7 = enumParam49;
        }
        if (var7 == this.skillInfos.requiredItem && this.hero._level.game.user.tutorial.tryToStart("RichterDodge")) {
            this.hero.createTutoControlTip(1, GetText.inlineL113(Lang.t, "DLCP_DASH_RUNE_NAME", null));
        }
    }

    public override function shouldHaveSmallHitbox(): Bool {
        return this.hero.affects[3].length > 0;
    }

    public override function canWallGrab(): Bool {
        return !super.isActive();
    }

    public override function canJumpThroughUp(): Bool {
        return !super.isActive();
    }

    public override function canPreventStuckInWall(cx: Int, cy: Int): Bool {
        if (super.isActive()) {
            var map2: LevelMap = this.hero._level.map;
            var var17: Int;
            if (cx >= 0 && cx < map2.wid && cy >= 0 && cy < map2.hei) {
                var17 = map2.collisions[cx + cy * map2.wid];
            } else {
                return false;
            }
            return var17 & 64 != 0;
        }
        return false;
    }

    public override function canBreakDoors(): Bool {
        return super.isActive();
    }

    public override function canBreakTiles(): Bool {
        return super.isActive();
    }
}
