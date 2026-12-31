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
        var hero: en.Hero = this.hero;
        var flag: Bool;
        if (hero._level != null) {
            var levelMap: LevelMap = (hero._level == null ? null : hero._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (hero._level == null ? null : hero._level.map);
                var cx2: Int;
                cx2 = hero.cx;
                var n: Int;
                n = hero.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && hero.yr >= (hero._level == null ? null : hero._level.map).getGroundYr(hero.cx, hero.cy, hero.xr, hero.yr) && hero.dy == 0.0) {
                    flag = true;
                } else {
                    if (!hero.ignoreSlopes && Math.abs(hero.dy) < 0.1) {
                        if (hero._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = hero._level.map;
                        }
                        cx = hero.cx;
                        cy = hero.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.dodgeLock = false;
        }
    }

    public override function activeFixedUpdate(): Void {
        this.applyDodgeMovement();
    }

    public override function activePostUpdate(): Void {
        var frames: Float = 1.0 - this.cd._getRatio(721420288);
        var flag: Bool;
        if (frames > 0.2) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(721420288);
            if (get2 == null) {
                frames = 0.0;
            } else {
                frames = get2.frames;
            }
            frames /= this.cd.baseFps;
            flag = frames > 0.05;
        } else {
            flag = false;
        }
        if (flag && !this.cd._hasSetF(1239416832, 2.0, false)) {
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
        var n: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var axisValue: Float = heroController.axisValue(11, 13, heroController.getMovementSticks(null), heroController.leftDeadZone, n);
        if (axisValue < 0.0) {
            var hero5: en.Hero = this.hero;
            if (hero5.onDirChange != null && hero5.dir != -1) {
                hero5.onDirChange(-1);
            }
            @:bypassAccessor hero5.dir = -1;
        } else {
            var heroController2: tool.Controller.ControllerAccess = this.hero.controller;
            var n2: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
            var axisValue2: Float = heroController2.axisValue(11, 13, heroController2.getMovementSticks(null), heroController2.leftDeadZone, n2);
            if (axisValue2 > 0.0) {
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
        var flag: Bool;
        if (hero7.collisionMode != CollisionMode.Ladder && hero7.collisionMode != CollisionMode.WallGrab) {
            flag = false;
        } else {
            var hero3: en.Hero = this.hero;
            if (!((hero3.dy + hero3.bdy) < 0.0)) {
                var heroController3: tool.Controller.ControllerAccess;
                heroController3 = this.hero.controller;
                var n3: Int;
                n3 = (Main.ME.options.invertPlayerMovements ? -1 : 1);
                heroController3.getMovementSticks(true);
                var value: Float;
                var back: Int = 12;
                var forward: Int = 10;
                if (!heroController3.isInputLocked()) {
                    if (heroController3.parent.isHeld(back)) {
                        value = -1.0 * n3;
                    } else if (heroController3.parent.isHeld(forward)) {
                        value = 1.0 * n3;
                    } else {
                        value = 0.0;
                    }
                } else {
                    value = 0.0;
                }
                flag = value > 0.0;
            } else {
                flag = true;
            }
        }
        if (flag) {
            var map2: LevelMap = this.hero._level.map;
            var n4: Int = this.hero.cx + (this.hero.cy - 3) * map2.wid;
            var flag2: Bool;
            if (n4 >= map2.fastSpots.length) {
                flag2 = false;
            } else {
                var fastSpot: SpotFlags;
                fastSpot = map2.fastSpots[n4];
                var spotK: Int = 1;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag2 = true; } else { flag2 = false; }
            }
            if (flag2) {
                this.hero.cy -= 2;
                this.hero.cancelVelocities();
                this.hero.dy = -0.5;
            }
            var map3: LevelMap = this.hero._level.map;
            var n5: Int = this.hero.cx + (this.hero.cy - 2) * map3.wid;
            var flag3: Bool;
            if (n5 >= map3.fastSpots.length) {
                flag3 = false;
            } else {
                var fastSpot2: SpotFlags;
                fastSpot2 = map3.fastSpots[n5];
                var spotK2: Int = 1;
                if (fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0) { flag3 = true; } else { flag3 = false; }
            }
            if (flag3) {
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
        var flag4: Bool;
        flag4 = (hero11._level != null) && (((hero11._level == null ? null : hero11._level.map)) != null) && (((hero11._level == null ? null : hero11._level.map)).hasColl(hero11.cx, (hero11.cy + 1)) && hero11.yr >= ((hero11._level == null ? null : hero11._level.map)).getGroundYr(hero11.cx, hero11.cy, hero11.xr, hero11.yr) && hero11.dy == 0.0 || !hero11.ignoreSlopes && Math.abs(hero11.dy) < 0.1 && ({ var levelMap: LevelMap = (hero11._level == null ? null : hero11._level.map); var cx: Int = hero11.cx; var cy: Int = hero11.cy; cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0; }));
        if (flag4) {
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
                var team: tool.Team;
                team = hero2._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var flag: Bool;
                if (Std.is(e1, en.Mob)) {
                    var hero3: en.Hero;
                    hero3 = this.hero;
                    if (e1 == null) {
                        flag = false;
                    } else {
                        var value: Float;
                        if (e1 == null) {
                            value = 99999.0;
                        } else {
                            var value2: Float;
                            value2 = (hero3.cx + hero3.xr) * 24.0;
                            var value3: Float;
                            value3 = (hero3.cy + hero3.yr) * 24.0 - hero3.hei * 0.5;
                            var value4: Float;
                            value4 = (e1.cx + e1.xr) * 24.0;
                            var value5: Float;
                            value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                        }
                        flag = value <= (hero3.radius + e1.radius) * (hero3.radius + e1.radius);
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    this.extendDodgeRoll(0.1);
                    this.cd._setF(1243611136, this.cd.baseFps * 0.5, false);
                    return;
                }
            }
        }
        var map2: LevelMap = this.hero._level.map;
        var heroCx: Int = this.hero.cx;
        var heroCy: Int = this.hero.cy;
        var flag2: Bool;
        if (map2.hasColl(heroCx, heroCy)) {
            var map3: LevelMap = this.hero._level.map;
            var heroCx2: Int = this.hero.cx;
            var heroCy2: Int = this.hero.cy;
            flag2 = heroCx2 >= 0 && heroCx2 < map3.wid && heroCy2 >= 0 && heroCy2 < map3.hei && map3.collisions[heroCx2 + heroCy2 * map3.wid] & 64 != 0;
        } else {
            flag2 = false;
        }
        var hasCollEq: Bool;
        if (flag2) {
            this.extendDodgeRoll(0.1);
            var map5: LevelMap = this.hero._level.map;
            var n: Int = this.hero.cx + this.hero.dir;
            var heroCy3: Int = this.hero.cy;
            hasCollEq = map5.hasCollEq(n, heroCy3, 225, 1);
        } else {
            this.applyEndDodgeMovement();
            this.hero.hasGravity = true;
            return;
        }
        var flag3: Bool;
        if (hasCollEq) {
            var map4: LevelMap = this.hero._level.map;
            var n2: Int = this.hero.cx + this.hero.dir;
            var heroCy4: Int = this.hero.cy;
            flag3 = !(n2 >= 0 && n2 < map4.wid && heroCy4 >= 0 && heroCy4 < map4.hei && map4.collisions[n2 + heroCy4 * map4.wid] & 64 != 0);
        } else {
            flag3 = false;
        }
        if (flag3) {
            var hero4: en.Hero = this.hero;
            var dir: Int = (-this.hero.dir >= 0 ? 1 : -1);
            if (hero4.onDirChange != null && hero4.dir != dir) {
                hero4.onDirChange(dir);
            }
            @:bypassAccessor hero4.dir = dir;
        }
    }

    public override function onCancel(): Void {
        this.hero.hasGravity = true;
        if (this.hero.affects[3].length <= 0) {
            return;
        }
        var hero: en.Hero = this.hero;
        hero.dx *= 0.5;
        var heroCd: tool.Cooldown = this.hero.cd;
        heroCd._unsetK(0);
        super.onCancel();
    }

    public function applyDodgeMovement(): Void {
        var heroDir: Int = this.hero.dir;
        var propsSpeedComboRoll: Float = this.hero.get_infos().props.speedComboRoll;
        var hero: en.Hero = this.hero;
        var heroDir2: Float = heroDir;
        var spdComboKills: Float = hero.spdComboKills;
        var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; } = hero.get_infos().props;
        var value: Float = (spdComboKills >= props.speedComboMaxMobs ? 1.0 : (hero.spdComboKills >= hero.get_infos().props.speedComboMaxMobs * 0.5 ? 0.5 : 0.0));
        var value2: Float = 1.0 + propsSpeedComboRoll * value;
        var highestAffectValue: Float = (this.hero.affects[116].length > 0 ? this.hero.getHighestAffectValue(116) : 0.0);
        var prct: Null<Float> = (this.hero.affects[72].length > 0 ? (cast Data.item.byId.get("P_Traps") : Rows.ItemRow2).props.prct2 : 0.0);
        var value3: Float = heroDir2 * (value2 + 0.33 * (highestAffectValue + cast(prct, Float) + (this.hero.affects[69].length > 0 ? 0.4 : 0.0) + (this.hero.affects[71].length > 0 ? 0.2 : 0.0) + (this.hero.affects[70].length > 0 ? 0.2 : 0.0) + this.hero.activeSkillsManager.getDodgeSpeedMul()));
        var propsSpeed: Float = cast(this.skillInfos.props.speed, Float);
        var value4: Float = cast(this.skillInfos.props.speed, Float) * cast(this.skillInfos.props.pct, Float);
        var getRatio: Float = this.cd._getRatio(721420288);
        this.hero.dx = value3 * ((value4 - propsSpeed) * ((1.0 - getRatio) * (1.0 - getRatio)) + propsSpeed);
        this.hero.dy = 0.0;
    }

    public function applyEndDodgeMovement(): Void {
        var map: LevelMap = this.hero._level.map;
        var n: Int = this.hero.cx + this.hero.dir;
        var heroCy: Int = this.hero.cy;
        if (!(map.hasColl(n, heroCy))) {
            var hero: en.Hero = this.hero;
            hero.dx *= 0.75;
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
        var enumParam: String;
        switch (iKind) {
            case Weapon(enumParam38):
                enumParam = enumParam38;
            case Active(enumParam39):
                enumParam = enumParam39;
            case Talisman(enumParam40):
                enumParam = enumParam40;
            case BagItem(enumParam41):
                enumParam = enumParam41;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam42):
                enumParam = enumParam42;
            case PreciousLoot(enumParam43):
                enumParam = enumParam43;
            case Meta(enumParam44):
                enumParam = enumParam44;
            case Perk(enumParam45):
                enumParam = enumParam45;
            case Skin(enumParam46):
                enumParam = enumParam46;
            case Head(enumParam47):
                enumParam = enumParam47;
            case Aspect(enumParam48):
                enumParam = enumParam48;
            case BossRushStatueUnlock(enumParam49):
                enumParam = enumParam49;
        }
        if (enumParam == this.skillInfos.requiredItem && this.hero._level.game.user.tutorial.tryToStart("RichterDodge")) {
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
            var map: LevelMap = this.hero._level.map;
            var collision: Int;
            if (cx >= 0 && cx < map.wid && cy >= 0 && cy < map.hei) {
                collision = map.collisions[cx + cy * map.wid];
            } else {
                return false;
            }
            return collision & 64 != 0;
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
