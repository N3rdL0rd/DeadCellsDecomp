// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Delayer;
import libs.heaps.HParticle;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import libs.misc.Tweenie;

class AmazonTactic extends en.mob.AmazonBase {
    @:generated public static var __eclids: Array<Int> = [52880, 31269, 32068, 38538];

    @:s public var jumpData: tool.skill.mobSkill.TeleJump.TeleJumpData;
    public var teleportPhase: Bool = false;
    public var forcedTp: Bool = false;
    public var currentSpot: tool.CPoint = new tool.CPoint(0, 0);
    public var curTarget: tool.CPoint;
    public var curTargetEntity: Entity;
    public var spawnSpots: Array<tool.CPoint> = ([] : Array<tool.CPoint>);
    public var tryToPreventDeathBool: Bool = false;
    public var startHolding: Bool = false;
    public var airShoot: Bool = false;
    public var airShootIsDownAnim: Bool = false;
    public var curTargetIsHero: Bool = false;
    public var needResetFromPos: Bool = false;
    public var nextIsTpOnTopOfHero: Bool = false;
    public var angle: Float;
    public var shootStarsFx: Array<HParticle>;
    public var targetedShootWidth: Float = 2.0;
    public var curTargetedShootX: Float;
    public var curTargetedShootY: Float;
    public var curTargetedShootAngle: Float;
    public var amazonTargetFxBig: HParticle;
    public var amazonTargetFxMedium: HParticle;
    public var amazonTargetFxLittle: HParticle;
    public var amazonTargetMediumScale: Float = 0.7;
    public var amazonTargetMediumAlpha: Float = 0.7;
    public var amazonTargetMediumDist: Int = -42;
    public var amazonTargetLittleScale: Float = 0.5;
    public var amazonTargetLittleAlpha: Float = 0.5;
    public var amazonTargetLittleDist: Int = -72;
    public var amazonTargetedShootArrowFx: HParticle;
    public var airShootTargetX: Float;
    public var airShootTargetY: Float;
    public var amazonAirShootArrowFx: HParticle;
    public var secondBossFightPotionTaken: Bool = false;
    public var dirOnShootChargeStart: Int;
    public var isChargingTargetedShoot: Bool = false;
    public var targetedShootRowCounter: Int = 0;
    public var targetedShootMaxRow: Int = 0;
    public var acrossBossRoomAirShootChance: Float = 0.0;
    public var acrossBossRoomAirShootVertical: Bool = false;
    public var acrossBossRoomAirShootStartSpot: Marker = null;
    public var acrossBossRoomAirShootTargetSpot: Marker = null;
    public var acrossBossRoomAirShootForced: Bool = false;
    public var acrossBossRoomAirShootForcedFromTp: Bool = false;
    public var acrossBossRoomAirShootPlayed: Bool = false;
    public var telejumping: Bool = false;
    public var bossRoomHitBeforeJump: Int = 0;
    public var bossRoomHitCount: Int = 0;
    public var bossRoomJumpAway: Bool = false;
    @:s public var tacticBossRushModifiers: { var airShootArrowCount: Int; var shootChargeMultiplier: Float; var shootChargeTriggerDelay: Float; };
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool) {
        super(lvl, x, y, "AmazonTactic", dmgTier, lifeTier, reveal);
        this.hei = 57.599999999999994;
        this.isAlwaysUpdated = true;
        super.setAffectResist(8, 1.0);
        this.tacticBossRushModifiers = { shootChargeMultiplier: 1.0, shootChargeTriggerDelay: 0.0, airShootArrowCount: 3 };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int, reveal: Bool): en.mob.AmazonTactic {
        var e: en.mob.AmazonTactic = new en.mob.AmazonTactic(lvl, x, y, dmgTier, lifeTier, reveal);
        e.init();
        return e;
    }

    public function get_avoidLookTowardHero(): Bool {
        if (!this.isChargingTargetedShoot && !this.cd.has("bumpDown")) {
            return this.cd.has("avoidLookTowardHero");
        }
        return true;
    }

    public override function get_shootX(): Float {
        if (!this.airShoot) {
            return (this.cx + this.xr) * 24.0 + this.dir * 18;
        }
        if (this.airShootIsDownAnim) {
            return (this.cx + this.xr) * 24.0 - this.dir * 5;
        }
        return (this.cx + this.xr) * 24.0 + this.dir * 28;
    }

    public override function get_shootY(): Float {
        if (!this.airShoot) {
            return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 8.0;
        }
        if (this.airShootIsDownAnim) {
            return (this.cy + this.yr) * 24.0 - 12.0;
        }
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 38.0;
    }

    public function get_shootStartX(): Int {
        return Std.int(this.get_shootX());
    }

    public function get_shootStartY(): Int {
        return Std.int(this.get_shootY());
    }

    public override function registerToManager(): Void {
        this.manager.amazonTactic = this;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var fxServante: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxServante);
        if (fxServante != null) {
            if (fxServante.pages.length > 1) {
                throw "Cannot access tile when there is multiple pages";
            }
            this.sbFx = new HSpriteBatch(fxServante.pages[0], null);
            this.sbFx.blendMode = h2d.BlendMode.Add;
            this.sbFx.hasRotationScale = true;
            this._level.scroller.addChildAt(this.sbFx, Const.DP_FOREGROUND_FX);
        }
        var lib: SpriteLib = Assets.lib.get("atlas/ServanteB.atlas");
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        super.initSprite(lib, null, 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.ServanteB0_n));
        super.setColorMap("ServanteB", "default", null);
        super.setGlowColor(16744448, 16711680, null, null);
        this.spr.get_anim().registerStateAnim("stun", 10, null, function(): Bool {
        if (this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15) {
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("jumpUp", 9, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag && this.dy < 0.0 && !this.hasSkillCharging() && !this.startHolding) {
            return !this.cd.has("bumpDown");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("jumpDown", 9, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag && this.dy >= 0.0 && !this.hasSkillCharging() && !this.startHolding) {
            return !this.cd.has("bumpDown");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 9, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag && this.cd.has("land")) {
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("stun", 1, 1.75, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var loader: Bool;
        if (flag) {
            var arg0Dx: Float = this.dx;
            loader = (arg0Dx < 0.0 ? -arg0Dx : arg0Dx) >= 0.03;
        } else {
            loader = false;
        }
        if (loader && !this.isUnconscious() && !this.moveBlocked() && !this.aiLocked()) {
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, function(): Bool {
        var flag: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var dpRoomMain: LevelMap = (this._level == null ? null : this._level.map);
                    var levelMap: Int = this.cx;
                    var cy2: Int = this.cy;
                    flag = levelMap >= 0 && levelMap < dpRoomMain.wid && cy2 >= 0 && cy2 < dpRoomMain.hei && dpRoomMain.collisions[levelMap + cy2 * dpRoomMain.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return !this.startHolding;
        }
        return false;
    });
        this.spr.get_anim().registerTransition("stun", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("jumpUp", "jumpDown", "jumpTransition", null, null, null);
        this.spr.get_anim().play("wait", null, null).loop(null);
    }

    public override function getSkillSpeedMul(): Float {
        return super.getSkillSpeedMul() * (this.elite ? 1.5 : 1.0);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var oldSkill: OldSkill;
        switch (k) {
            case "prepareTeleJump":
                this.teleJump.prepare(null);
            case "tpAway":
                super.removeAllAffects(8);
                this.teleJump.interrupt();
                if (!this.manager.openedDoors) {
                    this.tpAwayFromHeroBool = true;
                }
                this.unlockAi();
                oldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            case "tpInsideBossRoom":
                if (!this.cd.has("noChaseTpAway") && !super.insideRoom()) {
                    this.teleJump.interrupt();
                    this.unlockAi();
                    oldSkill = super.getOldSkill("teleport");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "teleport";
                    }
                    Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
        }
    }

    public override function unlockAi(): Void {
        if (this.tryToPreventDeathBool == false) {
            super.unlockAi();
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        super.setAffectS(64, 99999.0);
        for (r in (this._level==null?null:this._level.map).rooms) {
            if(r.tplName=="LH_AmazonTacticBossRoom" || r.tplName=="LH_AmazonBrutalBossRoom") continue;
            for (m in (cast r.markers : Array<Marker>)) {
                if (m.kind == "SpawnSpot") {
                    this.spawnSpots.push(new tool.CPoint(r.x + m.cx, r.y + m.cy));
                }
            }
        }
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("teleport");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.canUse = this.teleportIf;
        atk.ignoreUnconsciousness = true;
        atk.ignoreInterrupt = true;
        atk.addSurroundingCircle(inf.radius);
        atk.dynOnChargeStart = () -> {
            var levelMap4: LevelMap;
            var levelMap: LevelMap;
            var cd2: tool.Cooldown;
            var toolCdInst: tool.Cooldown.ToolCdInst;
            var cd3: tool.Cooldown;
            var cdInst: tool.Cooldown.ToolCdInst;
            var newPos: { var x: Int; var y: Int; };
            var cdInst2: tool.Cooldown.ToolCdInst;
            if(!this.cd.has("behindDoor")){
                this.tpResistance(true);
                this.hasGravity = true;
                this.baseWeight = 1.0;
                this.frict = 0.3;
                this.collisionMode = CollisionMode.Normal;
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                if(this.fledChase){
                    this.startHolding = false;
                    var teleportTo2: tool.CPoint = this.teleportTo;
                    var chaseFleeSpotX: Int = this.manager.getChaseFleeSpotX(1);
                    var chaseFleeSpotY: Int = this.manager.getChaseFleeSpotY(1);
                    teleportTo2.cx = chaseFleeSpotX;
                    teleportTo2.cy = chaseFleeSpotY;
                } else {
                    if(this.tpAwayFromHeroBool){
                        this.startHolding = false;
                        this.pickASpotToTP(this.endBossFightBool);
                        this.endBossFightBool = false;
                        this.acrossBossRoomAirShootForced = false;
                    } else {
                        var amazonManager: en.AmazonManager;
                        var str: String;
                        if(this.inBossRoom() && this.manager.currentHeroRoom!=null && this.manager.currentHeroRoom.rType=="Boss" && !this.cd.has("deactivated")){
                            var pickAcrossRoomAirShoot: Bool = false;
                            var activeAmazonLength: Int = this.manager.activeAmazon.length;
                            if (activeAmazonLength > 1) {
                                pickAcrossRoomAirShoot = Math.random() <= this.acrossBossRoomAirShootChance;
                            }
                            if (!pickAcrossRoomAirShoot) {
                                this.dx = 0.0;
                                this.dy = 0.0;
                                var checkX:Int=this._level.game.hero.cx;var checkY:Int=this._level.game.hero.cy;
                                var ceilY: Int = checkY;
                                var foundOneWay: Bool = false;
                                var foundCeiling: Bool = false;
                                var pickSecureSpot = () -> {
                                    var safeMarker: Marker = this.currentBossRoom.getMarker("CustomSpot", "tacticSecureTp");
                                    checkX=this.currentBossRoom.x+safeMarker.cx;checkY=this.currentBossRoom.y+safeMarker.cy;
                                    return;
                                };
                                var groundCheckRoom:Room=(this._level==null?null:this._level.map).getRoomAt(checkX,(this._level==null?null:this._level.map).getGroundY(checkX,checkY));
                                if(groundCheckRoom==null||groundCheckRoom.rType!="Boss")pickSecureSpot();else {
                                    var levelMap5: LevelMap;
                                    if (this._level == null) {
                                        levelMap5 = null;
                                    } else {
                                        levelMap5 = this._level.map;
                                    }
                                    var leftCheckX: Int = checkX - 1;
                                    var flag:Bool;var blockedLeft:Bool;
                                    if(leftCheckX>=0&&leftCheckX<levelMap5.wid&&checkY>=0&&checkY<levelMap5.hei)blockedLeft=levelMap5.collisions[leftCheckX+checkY*levelMap5.wid]&1!=0;else blockedLeft=true;if(blockedLeft){
                                        if (this._level == null) {
                                            levelMap4 = null;
                                        } else {
                                            levelMap4 = this._level.map;
                                        }
                                        var leftCheckX: Int = checkX - 1;
                                        var flag2:Bool;                                            if (leftCheckX >= 0 && leftCheckX < levelMap4.wid && checkY >= 0 && checkY < levelMap4.hei) {
                                            if (leftCheckX >= 0 && leftCheckX < levelMap4.wid && checkY >= 0 && checkY < levelMap4.hei) {
                                                if (levelMap4.collisions[leftCheckX + checkY * levelMap4.wid] & 8 != 0) {
                                                    var belowCheckY: Int = checkY + 1;
                                                    if(levelMap4.hasColl(leftCheckX,belowCheckY)){
                                                        var aboveCheckY: Int = checkY - 1;
                                                        flag2 = leftCheckX >= 0 && leftCheckX < levelMap4.wid && aboveCheckY >= 0 && aboveCheckY < levelMap4.hei && levelMap4.collisions[leftCheckX + aboveCheckY * levelMap4.wid] & 512 != 0;
                                                    } else {
                                                        flag2 = true;
                                                    }
                                                } else {
                                                    flag2 = false;
                                                }
                                            } else {
                                                flag2 = false;
                                            }
                                        } else {
                                            flag2 = false;
                                        }
                                        flag = !flag2;
                                    } else {
                                        flag = false;
                                    }
                                    if (flag) {
                                        checkX++;
                                    } else {
                                        if (this._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = this._level.map;
                                        }
                                        var rightCheckX: Int = checkX + 1;
                                        var flag3: Bool;
                                        if (rightCheckX >= 0 && rightCheckX < levelMap.wid && checkY >= 0 && checkY < levelMap.hei) {
                                            flag3 = levelMap.collisions[rightCheckX + checkY * levelMap.wid] & 1 != 0;
                                        } else {
                                            flag3 = true;
                                        }
                                        var flag4: Bool;
                                        if (flag3) {
                                            var levelMap7: LevelMap;
                                            if (this._level == null) {
                                                levelMap7 = null;
                                            } else {
                                                levelMap7 = this._level.map;
                                            }
                                            var rightCheckX: Int = checkX + 1;
                                            var flag5: Bool;
                                            if (rightCheckX >= 0 && rightCheckX < levelMap7.wid && checkY >= 0 && checkY < levelMap7.hei) {
                                                if (rightCheckX >= 0 && rightCheckX < levelMap7.wid && checkY >= 0 && checkY < levelMap7.hei) {
                                                    if (levelMap7.collisions[rightCheckX + checkY * levelMap7.wid] & 8 != 0) {
                                                        var belowCheckY: Int = checkY + 1;
                                                        if (levelMap7.hasColl(rightCheckX, belowCheckY)) {
                                                            var aboveCheckY: Int = checkY - 1;
                                                            flag5 = rightCheckX >= 0 && rightCheckX < levelMap7.wid && aboveCheckY >= 0 && aboveCheckY < levelMap7.hei && levelMap7.collisions[rightCheckX + aboveCheckY * levelMap7.wid] & 512 != 0;
                                                        } else {
                                                            flag5 = true;
                                                        }
                                                    } else {
                                                        flag5 = false;
                                                    }
                                                } else {
                                                    flag5 = false;
                                                }
                                            } else {
                                                flag5 = false;
                                            }
                                            flag4 = !flag5;
                                        } else {
                                            flag4 = false;
                                        }
                                        if (flag4) {
                                            checkX--;
                                        }
                                    }
                                    var i = 0;
                                    while (i < 30) {
                                        i++;
                                        checkY--;
                                        var levelMap9: LevelMap;
                                        if (this._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = this._level.map;
                                        }
                                        var checkRoom: Room = levelMap9.getRoomAt(checkX, checkY);
                                        if(checkRoom==null||checkRoom.rType!="Boss"){pickSecureSpot();break;}else {
                                            var levelMap10: LevelMap;
                                            if (this._level == null) {
                                                levelMap10 = null;
                                            } else {
                                                levelMap10 = this._level.map;
                                            }
                                            var flag7: Bool;
                                            if (checkX >= 0 && checkX < levelMap10.wid && checkY >= 0 && checkY < levelMap10.hei) {
                                                flag7 = levelMap10.collisions[checkX + checkY * levelMap10.wid] & 1 != 0;
                                            } else {
                                                flag7 = true;
                                            }
                                            if (flag7) {
                                                var levelMap11: LevelMap;
                                                if (this._level == null) {
                                                    levelMap11 = null;
                                                } else {
                                                    levelMap11 = this._level.map;
                                                }
                                                var flag8: Bool;
                                                if (checkX >= 0 && checkX < levelMap11.wid && checkY >= 0 && checkY < levelMap11.hei) {
                                                    if (checkX >= 0 && checkX < levelMap11.wid && checkY >= 0 && checkY < levelMap11.hei) {
                                                        if (levelMap11.collisions[checkX + checkY * levelMap11.wid] & 8 != 0) {
                                                            var belowCheckY: Int = checkY + 1;
                                                            if(levelMap11.hasColl(checkX,belowCheckY)){
                                                                var aboveCheckY: Int = checkY - 1;
                                                                flag8 = checkX >= 0 && checkX < levelMap11.wid && aboveCheckY >= 0 && aboveCheckY < levelMap11.hei && levelMap11.collisions[checkX + aboveCheckY * levelMap11.wid] & 512 != 0;
                                                            } else {
                                                                flag8 = true;
                                                            }
                                                        } else {
                                                            flag8 = false;
                                                        }
                                                    } else {
                                                        flag8 = false;
                                                    }
                                                } else {
                                                    flag8 = false;
                                                }
                                                if (flag8) {
                                                    var foundCorrectSpot: Bool = false;
                                                    var baseCheckX: Int = checkX;
                                                    var j: Int = 0;
                                                    while (j < 30) {
                                                        j++;
                                                        checkX--;
                                                        var levelMap8: LevelMap;
                                                        if (this._level == null) {
                                                            levelMap8 = null;
                                                        } else {
                                                            levelMap8 = this._level.map;
                                                        }
                                                        var flag9: Bool;
                                                        if (checkX >= 0 && checkX < levelMap8.wid && checkY >= 0 && checkY < levelMap8.hei) {
                                                            flag9 = levelMap8.collisions[checkX + checkY * levelMap8.wid] & 1 != 0;
                                                        } else {
                                                            flag9 = true;
                                                        }
                                                        if (flag9) {
                                                            var levelMap6: LevelMap;
                                                            if (this._level == null) {
                                                                levelMap6 = null;
                                                            } else {
                                                                levelMap6 = this._level.map;
                                                            }
                                                            var flag10: Bool;
                                                            if (checkX >= 0 && checkX < levelMap6.wid && checkY >= 0 && checkY < levelMap6.hei) {
                                                                if(levelMap6.hasCollEq(checkX,checkY,225,1)){
                                                                    var flag6: Bool;
                                                                    if (checkX >= 0 && checkX < levelMap6.wid && checkY >= 0 && checkY < levelMap6.hei) {
                                                                        if (levelMap6.collisions[checkX + checkY * levelMap6.wid] & 8 != 0) {
                                                                            var belowCheckY: Int = checkY + 1;
                                                                            if(levelMap6.hasColl(checkX,belowCheckY)){
                                                                                var aboveCheckY: Int = checkY - 1;
                                                                                flag6 = checkX >= 0 && checkX < levelMap6.wid && aboveCheckY >= 0 && aboveCheckY < levelMap6.hei && levelMap6.collisions[checkX + aboveCheckY * levelMap6.wid] & 512 != 0;
                                                                            } else {
                                                                                flag6 = true;
                                                                            }
                                                                        } else {
                                                                            flag6 = false;
                                                                        }
                                                                    } else {
                                                                        flag6 = false;
                                                                    }
                                                                    flag10 = !flag6;
                                                                } else {
                                                                    flag10 = false;
                                                                }
                                                            } else {
                                                                flag10 = false;
                                                            }
                                                            if (flag10) {
                                                                break;
                                                            }
                                                        } else {
                                                            foundCorrectSpot = true;
                                                            break;
                                                        }
                                                    }
                                                    if(foundCorrectSpot)break;
                                                    checkX = baseCheckX;
                                                    var j = 0;
                                                    while (j < 30) {
                                                        j++;
                                                        checkX++;
                                                        var levelMap12: LevelMap;
                                                        if (this._level == null) {
                                                            levelMap12 = null;
                                                        } else {
                                                            levelMap12 = this._level.map;
                                                        }
                                                        var flag11: Bool;
                                                        if (checkX >= 0 && checkX < levelMap12.wid && checkY >= 0 && checkY < levelMap12.hei) {
                                                            flag11 = levelMap12.collisions[checkX + checkY * levelMap12.wid] & 1 != 0;
                                                        } else {
                                                            flag11 = true;
                                                        }
                                                        if(flag11){
                                                            var levelMap13: LevelMap;
                                                            if (this._level == null) {
                                                                levelMap13 = null;
                                                            } else {
                                                                levelMap13 = this._level.map;
                                                            }
                                                            var flag12: Bool;
                                                            if (checkX >= 0 && checkX < levelMap13.wid && checkY >= 0 && checkY < levelMap13.hei) {
                                                                if(levelMap13.hasCollEq(checkX,checkY,225,1)){
                                                                    var flag13: Bool;
                                                                    if (checkX >= 0 && checkX < levelMap13.wid && checkY >= 0 && checkY < levelMap13.hei) {
                                                                        if (levelMap13.collisions[checkX + checkY * levelMap13.wid] & 8 != 0) {
                                                                            var belowCheckY: Int = checkY + 1;
                                                                            if(levelMap13.hasColl(checkX,belowCheckY)){
                                                                                var aboveCheckY: Int = checkY - 1;
                                                                                flag13 = checkX >= 0 && checkX < levelMap13.wid && aboveCheckY >= 0 && aboveCheckY < levelMap13.hei && levelMap13.collisions[checkX + aboveCheckY * levelMap13.wid] & 512 != 0;
                                                                            } else {
                                                                                flag13 = true;
                                                                            }
                                                                        } else {
                                                                            flag13 = false;
                                                                        }
                                                                    } else {
                                                                        flag13 = false;
                                                                    }
                                                                    flag12 = !flag13;
                                                                } else {
                                                                    flag12 = false;
                                                                }
                                                            } else {
                                                                flag12 = false;
                                                            }
                                                            if (flag12) {
                                                                break;
                                                            }
                                                        }else break;} } else {foundCeiling=true;} break;}}}}
                                if (foundCeiling) {
                                    ceilY = checkY;
                                } else {
                                    var levelMap14: LevelMap;
                                    if (this._level == null) {
                                        levelMap14 = null;
                                    } else {
                                        levelMap14 = this._level.map;
                                    }
                                    ceilY = levelMap14.getCeilY(checkX, checkY, true, null);
                                }
                                var minDistFromCeil: Int = 3;
                                var maxDistFromCeil: Int = 7;
                                this.teleportTo.cx = checkX;
                                var n23: Int = Std.int(this._level.game.hero.get_headY() * 0.041666666666666664) - 1 - ceilY;
                                this.teleportTo.cy=ceilY+(n23<minDistFromCeil?minDistFromCeil:maxDistFromCeil<n23?maxDistFromCeil:n23);
                                var levelMap15: LevelMap;
                                if (this._level == null) {
                                    levelMap15 = null;
                                } else {
                                    levelMap15 = this._level.map;
                                }
                                var n24: Int = levelMap15.getGroundY(this.teleportTo.cx, this.teleportTo.cy) - this.teleportTo.cy;
                                if (n24 <= 1) {
                                    var teleportTo4: tool.CPoint = this.teleportTo;
                                    teleportTo4.cy--;
                                }
                                cd2 = this.cd;
                                toolCdInst = cd2.fastCheck.get(cd2.key("outOfBossRoomWait"));
                                if (toolCdInst != null) {
                                    cd2.cdList.remove(toolCdInst);
                                    toolCdInst.frames = 0.0;
                                    cd2.fastCheck.remove(toolCdInst.k);
                                }
                                cd3 = this.cd;
                                cd3.unset("behindDoor");
                                this.cd.setF("justTpInsideBossRoom", this.cd.baseFps, false);
                                this.hasGravity = false;
                                this.gravity = 0.0;
                                this.baseWeight = 0.0;
                            } else {
                                this.dx = 0.0;
                                this.dy = 0.0;
                                this.acrossBossRoomAirShootForced = true;
                                this.acrossBossRoomAirShootForcedFromTp = true;
                                var pickLeft: Bool = Math.random() < 0.5;
                                this.acrossBossRoomAirShootStartSpot = this.manager.currentHeroRoom.getMarker("CustomSpot", (pickLeft ? "airShootLeft" : "airShootRight"));
                                this.acrossBossRoomAirShootTargetSpot = this.manager.currentHeroRoom.getMarker("CustomSpot", (pickLeft ? "airShootRight" : "airShootLeft"));
                                this.teleportTo.cx=this.manager.currentHeroRoom.x+this.acrossBossRoomAirShootStartSpot.cx;this.teleportTo.cy=this.manager.currentHeroRoom.y+this.acrossBossRoomAirShootStartSpot.cy;
                                var cd5: tool.Cooldown = this.cd;
                                cd5.unset("outOfBossRoomWait");
                                var cd6: tool.Cooldown = this.cd;
                                cd6.unset("behindDoor");
                            }
                        } else if (!this.tpAwayFromHeroBool) {    if (!this.inBossRoom() && this.manager.currentHeroRoom!=null && this.manager.currentHeroRoom.rType!="Boss"){newPos=this.getSpotPosition();       if(newPos==null)this.teleportCloseToHero();else{this.teleportTo.cx=newPos.x;this.teleportTo.cy=newPos.y;}    } else this.teleportCloseToHero();}
                    }
                }
            } else {
                var cd7: tool.Cooldown = this.cd;
                cd7.unset("tpAway");
            }
            if (this.inBossRoom()) {
                this.addAfterImage((this.teleportTo.cx + 4 * this.dir * -1) * 24, (this.teleportTo.cy - 4) * 24, this.dir);
            }
            this.forcedTp = false;
            this.cd.setF("teleport", this.cd.baseFps, false);
            var flag14: Bool;
            if(this._level!=null&&(this._level==null?null:this._level.map)!=null){
                var levelMap16: LevelMap;
                if (this._level == null) {
                    levelMap16 = null;
                } else {
                    levelMap16 = this._level.map;
                }
                var cx2 = this.cx;
                var belowCy: Int = this.cy + 1;
                if (!(levelMap16.hasColl(cx2,belowCy) && this.yr >= (this._level==null?null:this._level.map).getGroundYr(this.cx,this.cy,this.xr,this.yr) && this.dy==0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap17:LevelMap;                        if (this._level == null) {
                            levelMap17 = null;
                        } else {
                            levelMap17 = this._level.map;
                        }
                        var cx3 = this.cx;
                        var cy2 = this.cy;
                        flag14 = cx3 >= 0 && cx3 < levelMap17.wid && cy2 >= 0 && cy2 < levelMap17.hei && levelMap17.collisions[cx3 + cy2 * levelMap17.wid] & 512 != 0;
                    } else {
                        flag14 = false;
                    }
                }else flag14=true;
            } else {
                flag14 = false;
            }
            if (flag14) {
                this.spr.get_anim().play(inf.chargeAnim, null, null);
            }
            atk.playChargeSfx(null, null);
            this.targetedShootRowCounter = 0;
            this.bossRoomHitCount = 0;
            this.bossRoomJumpAway = false;
            this.acrossBossRoomAirShootPlayed = false;
            var oldSkill: OldSkill = this.getOldSkill("shoot");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "shoot";
            }
            var shootAtk: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (shootAtk.chargeF > 0.0) {
                shootAtk.interrupt();
            }
            return;
        };
        atk.dynOnInterrupt = function(_arg: Float) {
            this.tpResistance(false);
            this.forcedTp = false;
            this.bossRoomJumpAway = false;
            this.acrossBossRoomAirShootForced = false;
            this.acrossBossRoomAirShootForcedFromTp = false;
        };
        atk.dynOnCharging = (r) -> {
            var hero2: Bool;
            var flag2: Float;
            var toolCdInst: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            if (r > 0.3) {
                this.spr.get_anim().play(inf.execAnim, null, null);
            }
            if (r >= 0.4 && !this.cd.hasSetF("ArrivalOnion", this.cd.baseFps, false)) {
                var this10: en.mob.AmazonTactic = this;
                var o: tool.OnionSkin = tool.OnionSkin.fromEntity(this10, null, 16776960, cast 1, inf.charge*0.8, false);
                var x2: Float = (this.teleportTo.cx + 0.5) * 24.0;
                var y2: Int = (this.teleportTo.cy + 1) * 24;
                o.x = x2;
                o.y = y2;
                if (!this.inBossRoom()) {
                    this._level.fx.dust_effect((this.teleportTo.cx + 0.5) * 24.0, (this.teleportTo.cy + 1) * 24 - 15.0, 1.0, 12299659);
                }
            }
            this._level.fx.chargeCaster(this, r, 15286550);
            return;
        };
        atk.dynOnChargeComplete = function(): Void {
            this.needResetFromPos = true;
            if(this.tpAwayFromHeroBool || this.fledChase){
                atk.playReleaseSfx(null, null);
                this._level.fx.entityTeleport((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,this.teleportTo.cx*24,(this.teleportTo.cy+1)*24-this.hei*0.5,16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                this.tpAwayFromHeroBool = false;
            } else {
                this._level.fx.entityTeleport((this.cx+this.xr)*24.0,(this.cy+this.yr)*24.0-this.hei*0.5,this.teleportTo.cx*24,(this.teleportTo.cy+1)*24-this.hei*0.5,16612096);
                this.setPosCase(this.teleportTo.cx, this.teleportTo.cy, null, null);
                atk.playReleaseSfx(null, null);
            }
            this.teleJump.interrupt();
            var teleJump: tool.skill.mobSkill.TeleJump = this.teleJump;
            if (teleJump.jumpData != null) {
                this.teleJump.jumpData.jumpFrom = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
                this.teleJump.jumpData.jumpTo = new tool.FPoint(this.teleportTo.cx * 24, this.teleportTo.cy * 24);
            }
            this.tpResistance(false);
            if (this.cd.has("tpInsideRoom")) {
                var cd2: tool.Cooldown = this.cd;
                cd2.unset("tpInsideRoom");
            }
            var aTarget: Entity = this.aTarget;
            var dir5 = aTarget == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget.cx + aTarget.xr) * 24.0 ? -1 : 1);
            var dir6: Int = (dir5 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir6) {
                this.onDirChange(dir6);
            }
            @:bypassAccessor this.dir = dir6;
            if (this.cd.has("behindDoor")) {
                this.spr.get_anim().play("weak", null, null).loop(null);
            } else {
                this.spr.get_anim().play(inf.execAnim, null, null).onEnd(() -> this.spr.get_anim().stopWithStateAnims());
            }
            this.bossRoomJumpAway = false;
            if (!this.acrossBossRoomAirShootForcedFromTp) {
                this.acrossBossRoomAirShootForced = false;
            } else {
                this.acrossBossRoomAirShootForcedFromTp = false;
            }
            if(this.inSecondBossFight||this.inThirdBossFight)this.cd.unset("teleport");
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        var shootChargeTriggerDelay: Float = (this.bossRushModifiers.modifiersEnabled && this.tacticBossRushModifiers.shootChargeTriggerDelay > 0.0 ? this.tacticBossRushModifiers.shootChargeTriggerDelay : cast(inf4.props.triggerDelay, Float));
        this.targetedShootMaxRow = Std.int(shootChargeTriggerDelay);
        atk1.addFrontRect(cast(inf4.props.range, Int), 3.0, null, null, null);
        var targetedShootArrowFxStarted: Bool = false;
        var killTargetedShootFx: (Void -> Void) = function() {
            if (this.amazonTargetedShootArrowFx != null) {
                this.amazonTargetedShootArrowFx.kill();
                this.amazonTargetedShootArrowFx.resetAnimCursor();
            }
            this.amazonTargetFxBig.kill();
            this.amazonTargetFxBig.resetAnimCursor();
            this.amazonTargetFxMedium.kill();
            this.amazonTargetFxMedium.resetAnimCursor();
            this.amazonTargetFxLittle.kill();
            this.amazonTargetFxLittle.resetAnimCursor();
            if (this.shootStarsFx != null) {
                for (p in this.shootStarsFx) {
                    p.kill();
                    p.resetAnimCursor();
                }
            }
            this.amazonTargetedShootArrowFx = null;
            this.shootStarsFx = null;
        };
        atk1.dynOnChargeStart = () -> {
            if (this.curTarget == null) {
                return;
            }
            var atk4: tool.skill.OldMobSkill = atk1;
            atk4.setChargeMul(this.bossRushModifiers.modifiersEnabled?this.tacticBossRushModifiers.shootChargeMultiplier:1.0);
            this.airShootIsDownAnim = false;
            this.startHolding = false;
            targetedShootArrowFxStarted=false;
            this.dirOnShootChargeStart = this.dir;
            atk1.playChargeSfx(null, null);
            this.airShoot = false;
            this.spr.get_anim().play(inf4.chargeAnim, null, null).onEnd(this.holdBeforeShot);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf4.chargeAnimSpd, Float);
            }
            this.lookAt(this.aTarget);
            this.curTargetedShootX = this.get_shootStartX();
            this.curTargetedShootY = this.get_shootStartY();
            var y: Int = this.get_shootStartY() - this.curTarget.cy;
            var x: Int = this.get_shootStartX() - this.curTarget.cx;
            this.angle = Math.atan2(y, x);
            this.curTargetedShootAngle = this.angle;
            var fx2: Fx = this._level.fx;
            var sbFx2: HSpriteBatch = this.sbFx;
            var curTargetedShootX2: Float = this.curTargetedShootX;
            var curTargetedShootY4: Float = this.curTargetedShootY;
            var dir4: Int = this.dir;
            var speed: Float = 2.0 * atk1.getCastSpeed();
            this.amazonTargetFxBig = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX2, curTargetedShootY4, dir4, false, true, 90, 1.0, speed);
            var fx3: Fx = this._level.fx;
            var sbFx3: HSpriteBatch = this.sbFx;
            var curTargetedShootX3: Float = this.curTargetedShootX;
            var curTargetedShootY2: Float = this.curTargetedShootY;
            var dir2: Int = this.dir;
            var speed2: Float = 2.0 * atk1.getCastSpeed();
            this.amazonTargetFxMedium = fx3.playDynamicAtlasAnim(sbFx3, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX3, curTargetedShootY2, dir2, false, true, 90, 1.0, speed2);
            this.amazonTargetFxMedium.a = this.amazonTargetMediumAlpha;
            var amazonTargetFxMedium3: HParticle = this.amazonTargetFxMedium;
            var amazonTargetFxMedium2: HParticle = this.amazonTargetFxMedium;
            var this4: en.mob.AmazonTactic = this;
            amazonTargetFxMedium3.scaleX = amazonTargetFxMedium2.scaleY = this4.amazonTargetMediumScale;
            var fx4: Fx = this._level.fx;
            var sbFx4: HSpriteBatch = this.sbFx;
            var curTargetedShootX4: Float = this.curTargetedShootX;
            var curTargetedShootY3: Float = this.curTargetedShootY;
            var dir3: Int = this.dir;
            var speed3: Float = 2.0 * atk1.getCastSpeed();
            this.amazonTargetFxLittle = fx4.playDynamicAtlasAnim(sbFx4, DynamicLoadAtlas.FxServante, "fxTarget", curTargetedShootX4, curTargetedShootY3, dir3, false, true, 90, 1.0, speed3);
            this.amazonTargetFxLittle.a = this.amazonTargetLittleAlpha;
            var amazonTargetFxLittle2: HParticle = this.amazonTargetFxLittle;
            var amazonTargetFxLittle3: HParticle = this.amazonTargetFxLittle;
            var this5: en.mob.AmazonTactic = this;
            amazonTargetFxLittle2.scaleX = amazonTargetFxLittle3.scaleY = this5.amazonTargetLittleScale;
            var fx5: Fx = this._level.fx;
            var shootX: Float = this.get_shootX();
            var shootY: Float = this.get_shootY();
            this.shootStarsFx = fx5.chargeStarFree(shootX, shootY, inf4.charge, 11836390);
            this.isChargingTargetedShoot = true;
            var this6: en.mob.AmazonTactic = this;
            this6.targetedShootRowCounter++;
            return;
        };
        atk1.dynOnCharging = (atk) -> {
            var fx2: Fx;
            var sbFx2: HSpriteBatch;
            var dir2: Int;
            var castSpeed: Float;
            if (atk <= 0.66) {
                var curTargetEntity2: Entity = this.curTargetEntity;
                var targetX: Float = (curTargetEntity2.cx + curTargetEntity2.xr) * 24.0;
                var curTargetEntity3: Entity = this.curTargetEntity;
                var targetY: Float = (curTargetEntity3.cy + curTargetEntity3.yr) * 24.0 - curTargetEntity3.hei * 0.5;
                var this7: en.mob.AmazonTactic = this;
                var curTargetedShootX3: Float = this7.curTargetedShootX;
                var dx: Float = targetX - this.curTargetedShootX;
                this7.curTargetedShootX = curTargetedShootX3 + dx / 15.0;
                var this2: en.mob.AmazonTactic = this;
                var curTargetedShootY2: Float = this2.curTargetedShootY;
                var dy: Float = targetY - this.curTargetedShootY;
                this2.curTargetedShootY = curTargetedShootY2 + dy / 15.0;
                var shootStartY: Float = this.get_shootStartY();
                var dy2: Float = shootStartY - this.curTargetedShootY;
                var shootStartX: Float = this.get_shootStartX();
                var dx2: Float = shootStartX - this.curTargetedShootX;
                this.angle = Math.atan2(dy2, dx2);
                this.curTargetedShootAngle = this.angle;
                this.amazonTargetFxBig.x = this.curTargetedShootX;
                this.amazonTargetFxBig.y = this.curTargetedShootY;
                this.amazonTargetFxBig.rotation = this.angle;
                var otherTargetsDistRatio: Float = atk * 2.0;
                if (otherTargetsDistRatio > 1.0) {
                    otherTargetsDistRatio = 1.0;
                }
                var curTargetedShootX2: Float = this.curTargetedShootX;
                var n2: Int = Std.int(Math.cos(this.angle) * this.amazonTargetMediumDist * otherTargetsDistRatio);
                this.amazonTargetFxMedium.x = curTargetedShootX2 - n2;
                var curTargetedShootY3: Float = this.curTargetedShootY;
                var n6: Int = Std.int(Math.sin(this.angle) * this.amazonTargetMediumDist * otherTargetsDistRatio);
                this.amazonTargetFxMedium.y = curTargetedShootY3 - n6;
                this.amazonTargetFxMedium.rotation = this.angle;
                var curTargetedShootX4: Float = this.curTargetedShootX;
                var n3: Int = Std.int(Math.cos(this.angle) * this.amazonTargetLittleDist * otherTargetsDistRatio);
                this.amazonTargetFxLittle.x = curTargetedShootX4 - n3;
                var curTargetedShootY4: Float = this.curTargetedShootY;
                var value5: Int = Std.int(Math.sin(this.angle) * this.amazonTargetLittleDist * otherTargetsDistRatio);
                this.amazonTargetFxLittle.y = curTargetedShootY4 - value5;
                this.amazonTargetFxLittle.rotation = this.angle;
                var dx3: Float = this.curTargetedShootX - (this.cx + this.xr) * 24.0;
                var tempDiff: Int = (dx3 > 0.0 ? 1 : (dx3 < 0.0 ? -1 : 0));
                if (tempDiff != 0) {
                    var dir: Int = (tempDiff >= 0 ? 1 : -1);
                    if (this.onDirChange != null && this.dir != dir) {
                        this.onDirChange(dir);
                    }
                    @:bypassAccessor this.dir = dir;
                }
            }
            if (atk >= 0.2) {
                if(!targetedShootArrowFxStarted){
                    targetedShootArrowFxStarted=true;
                    fx2 = this._level.fx;
                    sbFx2 = this.sbFx;
                    var xPx: Float = (this.cx + this.xr)*24.0;
                    var yPx: Float = (this.cy + this.yr)*24.0;
                    dir2 = this.dir;
                    var csNow = atk1.getCastSpeed();
                    this.amazonTargetedShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, "fxServanteBAtkALoad", xPx, yPx, dir2, false, true, 90, 1.0, csNow);
                    this._level.fx.attachToEntity(this.amazonTargetedShootArrowFx, this, null, null);
                }
            }
            return;
        };
        atk1.dynOnExecute = (inf) -> {
            var value6: Float;
            var value13: Float;
            var levelMap4: Float;
            var dir2: Int;
            var cdInst: tool.Cooldown.ToolCdInst;
            var hero: en.Hero = this._level.game.hero;
            this.spr.get_anim().play(inf4.execAnim, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
            }
            atk1.playReleaseSfx(null, null);
            this.startHolding = false;
            if (inf4.fxId != null) {
                var p: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, inf4.fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, true, 90, 1.0, atk1.getCastSpeed());
                this._level.fx.attachToEntity(p, this, null, null);
            }
            var ang: Float = this.curTargetedShootAngle;
            this._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, 16711680);
            var shootStartX: Float = this.get_shootStartX();
            var shootStartY: Float = this.get_shootStartY();
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf4.power, null);
            a.addTag(14);
            a.addTag(19);
            var arBarrel: Array<en.inter.ExplosiveBarrel> = cast (cast this._level.entitiesByClass.get(51275));
            for (barrel in arBarrel) {
                if (barrel != null && barrel.isOnScreen) {
                    var barrelX: Float = (barrel.cx + barrel.xr) * 24.0;
                    var barrelCenterY: Float = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                    var value15: Float = shootStartX + Math.cos(ang);
                    var value16: Float = shootStartY + Math.sin(ang);
                    value6 = (barrelX - shootStartX) * (value15 - shootStartX) + (barrelCenterY - shootStartY) * (value16 - shootStartY);
                    value13 = shootStartX + value6 * (value15 - shootStartX); var hitY = shootStartY + value6 * (value16 - shootStartY);
                    var barrelTouchesLine: Bool = Math.sqrt((barrelX - value13) * (barrelX - value13) + (barrelCenterY - hitY) * (barrelCenterY - hitY)) <= barrel.radius + this.targetedShootWidth;
                    if (barrelTouchesLine) {
                        tool.atk.AttackUtils.hit(a, barrel);
                    }
                }
            }
            var arPulley: Array<en.ltrap.Pulley> = cast (cast this._level.entitiesByClass.get(29422));
            for (pulley in arPulley) {
                if (this.inBossRoom()) {
                    break;
                }
                if (pulley != null) {
                    var pulleyPlate: en.inter.PulleyAttachPoint = pulley.triggerPlate;
                    if(!pulleyPlate.active)continue; if(pulleyPlate!=null&&pulleyPlate.isOnScreen){
                        var pulleyPlateX: Float = (pulleyPlate.cx + pulleyPlate.xr) * 24.0;
                        var pulleyPlateCenterY: Float = (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5;
                        levelMap4 = shootStartX + Math.cos(ang);
                        var value19: Float = shootStartY + Math.sin(ang);
                        var value20: Float = (pulleyPlateX - shootStartX) * (levelMap4 - shootStartX) + (pulleyPlateCenterY - shootStartY) * (value19 - shootStartY);
                        var value21: Float = shootStartX + value20 * (levelMap4 - shootStartX); var hitY = shootStartY + value20 * (value19 - shootStartY);
                        var pulleyTouchesLine: Bool = Math.sqrt((pulleyPlateX - value21) * (pulleyPlateX - value21) + (pulleyPlateCenterY - hitY) * (pulleyPlateCenterY - hitY)) <= pulleyPlate.radius + this.targetedShootWidth;
                        if (pulleyTouchesLine) {
                            tool.atk.AttackUtils.hit(a, pulleyPlate);
                            pulley.overrideSuspendedWeightSource(this);
                            var dx: Float = (pulleyPlate.cx + pulleyPlate.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                            var hitDir: Int = (dx > 0.0 ? 1 : (dx < 0.0 ? -1 : 0));
                            this._level.fx.pulleyExplosion((pulleyPlate.cx + pulleyPlate.xr) * 24.0, (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5, 14063996, 16776960);
                            this._level.fx.wood((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 50, hitDir);
                            this._level.lAudio.playEventAt(hxd.Res.sfx.inter.door_break, (pulleyPlate.cx + pulleyPlate.xr) * 24.0, (pulleyPlate.cy + pulleyPlate.yr) * 24.0 - pulleyPlate.hei * 0.5, null, null, null);
                        }}
                }
            }
            var dist: Int = 1440;
            var x: Int = this.get_shootStartX() - Std.int(Math.cos(ang) * dist);
            var shootStartY2: Int = this.get_shootStartY();
            var dy: Int = Std.int(Math.sin(ang) * dist);
            var farTarget: tool.FPoint = new tool.FPoint(x, shootStartY2 - dy);
            var ptUnderLine: Array<{x:Int,y:Int}> = cast Bresenham.getFatLine(Math.floor(this.get_shootStartX() / 24.0), Math.floor(this.get_shootStartY() / 24.0), Math.floor(farTarget.x / 24.0), Math.floor(farTarget.y / 24.0), null);
            a.removeTag(19);
            var heroX: Float = (hero.cx + hero.xr) * 24.0;
            var heroCenterY: Float = (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5;
            var value25: Float = shootStartX + Math.cos(ang);
            var value26: Float = shootStartY + Math.sin(ang);
            var value27: Float = (heroX - shootStartX) * (value25 - shootStartX) + (heroCenterY - shootStartY) * (value26 - shootStartY);
            var value28: Float = shootStartX + value27 * (value25 - shootStartX); var hitY = shootStartY + value27 * (value26 - shootStartY);
            var heroTouchesLine: Bool = Math.sqrt((heroX - value28) * (heroX - value28) + (heroCenterY - hitY) * (heroCenterY - hitY)) <= hero.radius + this.targetedShootWidth;
            if(heroTouchesLine && ((hero.cx+hero.xr)*24.0<(this.cx+this.xr)*24.0 && this.dir==-1 || (this.cx+this.xr)*24.0<(hero.cx+hero.xr)*24.0 && this.dir==1)) tool.atk.AttackUtils.hit(a,hero);
            for (pt in ptUnderLine) {
                for(entity in this._level.listCurrentQuadElements){
                    if (entity.cx == pt.x && entity.cy == pt.y) {
                        if (Std.is(entity, en.Mob)) {
                            a.onHit= function(b: Entity, entity: Entity): Void { var n3: Bool; if (entity._level != null) { var levelMap: LevelMap = (entity._level == null ? null : entity._level.map); if (levelMap != null) { var dir: LevelMap = (entity._level == null ? null : entity._level.map); var entityCx: Int; entityCx = entity.cx; var belowEntityCy: Int; belowEntityCy = entity.cy + 1; var levelMap2: LevelMap; var cx: Int; var cy: Int; if(dir.hasColl(entityCx,belowEntityCy)&&entity.yr >= (entity._level==null?null:entity._level.map).getGroundYr(entity.cx,entity.cy,entity.xr,entity.yr) && entity.dy==0.0){n3=true;}else{if (!entity.ignoreSlopes && Math.abs(entity.dy) < 0.1) { if (entity._level == null) { levelMap2 = null; } else { levelMap2 = entity._level.map; } cx = entity.cx; cy = entity.cy; n3 = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0; } else { n3 = false; } } }else n3=false;}else n3=false;if (!n3) { var y2: Float = b.dir * (0.02 + Math.random() * 0.06999999999999999); var rand: Float = Math.random() * 0.02 * (Std.random(2) * 2 - 1); entity.bump(y2, rand, null); } else { var rand: Float = b.dir * (0.01 + Math.random() * 0.03); entity.bump(rand, 0.0, null); } };
                        }
                        tool.atk.AttackUtils.hit(a, entity);
                    }
                }
            }
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y + 2.0, 16711680, 1.0, 2.0, 0.3);
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y - 2.0, 16711680, 1.0, 2.0, 0.3);
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y, 16711680, 1.0, 2.0, 0.3);
            this._level.fx.railgunLine(this.get_shootX(), this.get_shootY(), farTarget.x, farTarget.y, 16772710, 1.0, 2.0, 0.5);
            killTargetedShootFx();
            this.isChargingTargetedShoot = false;
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("avoidLookTowardHero"));
            if (toolCdInst != null && frames < toolCdInst.frames && false) {} else {
                if (frames <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        cd2.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        cd2.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(4194304, frames);
                        cd2.fastCheck.set(cd2.key("avoidLookTowardHero"), cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            return;
        };
        atk1.dynOnInterrupt = (r) -> {
            this.isChargingTargetedShoot = false;
            killTargetedShootFx();
            return;
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("topDownShoot");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        atk2.dynOnChargeStart = () -> {
            var inf4: Rows.MobSkillRow;
            var props: Rows.MobSkillRowProps;
            var cx2: Int;
            var cx: Int;
            if (this.curTarget == null) {
                return;
            }
            atk2.playChargeSfx(null, null);
            this.hasGravity = false;
            this.gravity = 0.0;
            this.baseWeight = 0.0;
            this.lockAiS(1.5);
            this.spr.get_anim().play(inf2.chargeAnim, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
            }
            this.lookAt(this.aTarget);
            this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 + 100.0, null);
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var targetGroundCy: Int = levelMap.getGroundY(this.cx, this.cy) + 1;
            for (i in 0...(Std.int(cast(inf2.props.distance, Float)) : Int) * 2 + 1) {
                inf4 = inf2;
                props = inf4.props;
                var ox: Int = (Std.int(cast(props.distance, Float)) : Int) - i;
                var levelMap3: LevelMap;
                if (this._level == null) {
                    levelMap3 = null;
                } else {
                    levelMap3 = this._level.map;
                }
                var this8: en.mob.AmazonTactic = this;
                cx2 = this8.cx;
                cx = cx2 + ox;
                if (levelMap3.hasColl(cx, targetGroundCy)) {
                    this._level.fx.tacticServantDiveAttackSign((this.cx + 0.5 + ox) * 24.0, targetGroundCy * 24, 16724787, inf2.charge, 0.7);
                }
            }
            this.targetedShootRowCounter = 0;
            return;
        };
        atk2.dynOnExecute = (inf) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            var cdInst2: tool.Cooldown.ToolCdInst;
            var hero: en.Hero = this._level.game.hero;
            this.spr.get_anim().play(inf2.execAnim, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
            }
            atk2.playReleaseSfx(null, null);
            this.teleJump.interrupt();
            this.cd.setF("stompAttack", (1.25) * this.cd.baseFps, false);
            this.bump(0.0, cast(inf2.props.speed, Float), null);
            var cd3: tool.Cooldown = this.cd;
            cd3.setF("bumpDown", this.cd.baseFps, false);
            this.collisionMode = CollisionMode.Normal;
            return;
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("airShoot");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect((11:Float) * (this.elite ? 2 : 1), 3.0, null, null, null);
        atk3.dynOnChargeStart = () -> {
            var this10: en.Hero;
            var x2: Float;
            var hero2: en.Hero;
            var game: pr.Game = this._level.game;
            if (game.hero == null) {
                return;
            }
            this.startHolding = false;
            atk3.playChargeSfx(null, null);
            this.airShoot = true;
            this.dirOnShootChargeStart = this.dir;
            this.airShootIsDownAnim = false;
            var sideDist: Float;
            var downDist: Float;
            if(this.acrossBossRoomAirShootForced && this.acrossBossRoomAirShootVertical){
                this.airShootIsDownAnim = true;
            } else {
                this10 = this._level.game.hero;
                x2 = (this10.cx + this10.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                sideDist = (x2 < 0.0 ? -x2 : x2);
                hero2 = this._level.game.hero;
                downDist = (hero2.cy + hero2.yr) * 24.0 - (this.cy + this.yr) * 24.0;
                this.airShootIsDownAnim = downDist > sideDist;
            }
            var chargeAnimId: String = '${inf3.chargeAnim}${(this.airShootIsDownAnim ? "_down" : "_side")}';
            this.spr.get_anim().play(chargeAnimId, null, null).onEnd(this.holdBeforeShot);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
            }
            var chargeFxId: String = (this.airShootIsDownAnim ? "fxServanteBAtkBLoad_down" : "fxServanteBAtkBLoad_side");
            var fx2: Fx = this._level.fx;
            var sbFx2: HSpriteBatch = this.sbFx;
            var xPx: Float = (this.cx + this.xr)*24.0;
            var yPx: Float = (this.cy + this.yr)*24.0;
            var dir2: Int = this.dir;
            var speed: Float = cast(inf3.chargeAnimSpd, Float) * atk3.getCastSpeed();
            this.amazonAirShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, chargeFxId, xPx, yPx, dir2, false, true, 90, 1.0, speed);
            this._level.fx.attachToEntity(this.amazonAirShootArrowFx, this, null, null);
            this.lookAt(this.aTarget);
            this.shootStarsFx = this._level.fx.chargeStar(this, inf3.charge, 11836390, null);
            var gameHero: en.Hero = this._level.game.hero;
            this.airShootTargetX = (gameHero.cx + gameHero.xr) * 24.0;
            var gameHero2: en.Hero = this._level.game.hero;
            this.airShootTargetY = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
            this.targetedShootRowCounter = 0;
            return;
        };
        atk3.dynOnExecute = function(inf: Float): Void {
            var execAnimId: String = '${inf3.execAnim}${(this.airShootIsDownAnim ? "_down" : "_side")}';
            this.spr.get_anim().play(execAnimId, null, null);
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
            }
            atk3.playReleaseSfx(null, null);
            this.startHolding = false;
            this.amazonAirShootArrowFx.kill();
            this.amazonAirShootArrowFx.resetAnimCursor();
            this.amazonAirShootArrowFx = null;
            if (inf3.fxId != null) {
                var shotFxId: String = '${inf3.fxId}${(this.airShootIsDownAnim ? "_down" : "_side")}';
                var fx2: Fx = this._level.fx;
                var sbFx2: HSpriteBatch = this.sbFx;
                var xPx: Float = (this.cx + this.xr)*24.0;
                var yPx: Float = (this.cy + this.yr)*24.0;
                var dir2: Int = this.dir;
                var castSpeed: Float = atk3.getCastSpeed();
                this.amazonAirShootArrowFx = fx2.playDynamicAtlasAnim(sbFx2, DynamicLoadAtlas.FxServante, shotFxId, xPx, yPx, dir2, false, true, 90, 1.0, castSpeed);
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf3.power, null);
            a.onHit = function(inf: Entity, atk: Entity) {
                var atkCd: tool.Cooldown = atk.cd;
                var n3: Int = 1690304512 | (this.__uid & 2097151);
                atkCd._setF(n3, atk.cd.baseFps, false);
            };
            var arrowCount: Int = 3;
            var bossRushModifiers: { var enabled: Bool; var modifiersEnabled: Bool; } = this.bossRushModifiers;
            var bossRushModifiers3: { var enabled: Bool; var modifiersEnabled: Bool; };
            if (bossRushModifiers.enabled && !this.bossRushModifiers.modifiersEnabled){
                arrowCount = 2;
            } else {
                bossRushModifiers3 = this.bossRushModifiers;
                if (bossRushModifiers3.modifiersEnabled) {
                    arrowCount = this.tacticBossRushModifiers.airShootArrowCount;
                }
            }
            for (i in 0...arrowCount) {
                var charge: Float = inf3.charge / (2 * arrowCount / 3.0) * i;
                this.delayer.addS(null, function(): Void {
                    if (this.telejumping && !this.playingDeathAnim && !this.playingPotionAnim) {
                        var gameHero: en.Hero = this._level.game.hero;
                        var value34: Float = this.get_shootStartX() / 24.0;
                        var x2: Float = this.get_shootStartY() / 24.0;
                        var gameHeroCellX: Float = gameHero.cx + gameHero.xr;
                        var gameHeroCenterY: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
                        var value37: Float = value34 + 0.5;
                        var distToHero: Float = Math.sqrt((gameHeroCellX - value37) * (gameHeroCellX - value37) + (gameHeroCenterY - (x2 + 0.5)) * (gameHeroCenterY - (x2 + 0.5)));
                        if (!this.inBossRoom()) {
                            var propsTriggerDelay: Float;
                            propsTriggerDelay = cast(inf3.props.triggerDelay, Float);
                            if (distToHero < propsTriggerDelay) {
                                return;
                            }
                        }
                        var shootDown: Bool = this.acrossBossRoomAirShootForced && this.acrossBossRoomAirShootVertical;
                        if (shootDown) {
                            this.angle = -1.5707963267948966;
                        } else {
                            var shootStartY: Int;
                            shootStartY = this.get_shootStartY();
                            var this9: en.mob.AmazonTactic;
                            this9 = this;
                            var dy: Float;
                            dy = shootStartY - this9.airShootTargetY;
                            var shootStartX: Int;
                            shootStartX = this.get_shootStartX();
                            var this3: en.mob.AmazonTactic;
                            this3 = this;
                            var levelMap3: Float;
                            levelMap3 = shootStartX - this3.airShootTargetX;
                            this.angle = Math.atan2(dy, levelMap3);
                        }
                        var spd: Null<Float> = 0.5;
                        if (spd == null) {
                            spd = 1.0;
                        }
                        var b: en.Bullet = new en.Bullet(this, a, this.angle + 3.141592653589793, spd, "smallArrow");
                        b.init();
                        var diffHeight: Float = 5.0;
                        b.setPosPixel((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5 + diffHeight);
                        b.maxDist = (cast 11) * 2.0 * 24.0;
                        b.tail = en.BulletTail.Line(16772710, 1.0, null);
                        var bSpr: HSprite = b.spr;
                        bSpr.set(null, "amazonArrow");
                        b.ammoSkin = "brokenAmazonArrow";
                        var value39: Null<Float> = cast 2;
                        if (value39 == null) {
                            value39 = 1.0;
                        }
                        b.removeAllLights(true);
                        b.createLight(16772710, 1.2 * cast(value39, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
                        b.sprScaleX = b.sprScaleY = 1.0;
                        b.radius = 24.0 * cast(inf3.props.width, Float);
                        b.canHit = (inf) -> !inf.cd.has("arrowHit" + this.__uid);
                        this._level.fx.shoot(this.get_shootX(), this.get_shootY(), Math.atan2(b.dy + b.bdy, b.dx + b.bdx), 16772710);
                        return;
                    }
                }, charge);
            }
        };
        atk3.dynOnInterrupt = function(r: Float) {
            if (this.amazonAirShootArrowFx != null) {
                this.amazonAirShootArrowFx.kill();
                this.amazonAirShootArrowFx.resetAnimCursor();
                this.amazonAirShootArrowFx = null;
            }
        };
        this.acrossBossRoomAirShootChance = cast(inf3.props.chance, Float);
        this.acrossBossRoomAirShootVertical = inf3.props.lock != (cast 0);
        this.bossRoomHitBeforeJump = Std.int(cast(inf3.props.triggerDelay2, Float) * this.maxLife);
        this.jumpData = new tool.skill.mobSkill.TeleJump.TeleJumpData();
        this.teleJump = super.addAttack_tool_skill_mobSkill_TeleJump(tool.skill.mobSkill.TeleJump, "teleportJump");
        this.teleJump.setTeleJumpData(this.jumpData);
        this.teleJump.chooseDestination = this.getSpotPosition;
        this.teleJump.listAlikes = function(): Array<Entity> {
            var result: Array<Entity> = ([] : Array<Entity>);
            for (item in (cast this._level.entitiesByClass.get(52880) : Array<en.mob.AmazonTactic>)) {
                result.push(item);
            }
            return result;
        };
        this.teleJump.onJumpChargeStartCallback = function() {
            this.playingDelayTpAction = true;
            this.telejumping = true;
        };
        this.teleJump.dynOnInterrupt = function(r: Float) {
            this.playingDelayTpAction = false;
            this.telejumping = false;
            if (this.nextIsTPBool) {
                this.nextIsTPBool = false;
                this.tpAwayFromHero(0.15, true);
            }
        };
        this.teleJump.onJumpEndCallback = function() {
            this.telejumping = false;
            var arg0BossRoomJumpAway: Bool = this.bossRoomJumpAway;
            if (arg0BossRoomJumpAway) {
                this.bossRoomJumpAway = false;
                this.acrossBossRoomAirShootForced = true;
                this.teleJump.resetCoolDown();
            } else {
                if (this.acrossBossRoomAirShootForced) {
                    this.acrossBossRoomAirShootForced = false;
                    this.acrossBossRoomAirShootPlayed = true;
                }
            }
            var oldSkill: OldSkill = this.getOldSkill("airShoot");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "airShoot";
            }
            var airShootAttack: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            if (airShootAttack.chargeF > 0.0) {
                airShootAttack.interrupt();
            }
            this.playingDelayTpAction = false;
            if (this.nextIsTPBool) {
                this.nextIsTPBool = false;
                this.tpAwayFromHero(0.15, true);
            }
            this.airShoot = false;
            this.shootStarsFx = null;
            if (this.amazonAirShootArrowFx != null) {
                this.amazonAirShootArrowFx.kill();
                this.amazonAirShootArrowFx.resetAnimCursor();
                this.amazonAirShootArrowFx = null;
            }
        };
    }

    public function updateShootFxLocations(): Void {
        if (!this.airShoot && !this.isChargingTargetedShoot) {
            return;
        }
        if (this.dir != this.dirOnShootChargeStart) {
            this.dirOnShootChargeStart = this.dir;
            this.flipShootsChargeFx();
        }
        if (this.shootStarsFx != null) {
            for (p in this.shootStarsFx) {
                var shootX: Float;
                shootX = this.get_shootX();
                var shootY: Float;
                shootY = this.get_shootY();
                p.x = shootX;
                p.y = shootY;
            }
        }
    }

    public function flipShootsChargeFx(): Void {
        if (this.amazonTargetedShootArrowFx != null) {
            this.amazonTargetedShootArrowFx.scaleX = this.dirOnShootChargeStart;
        }
        if (this.amazonAirShootArrowFx != null) {
            this.amazonAirShootArrowFx.scaleX = this.dirOnShootChargeStart;
        }
    }

    public function checkDiveAttackHit(): Void {
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("topDownShoot");
        var atkX: Float = (this.cx + this.xr) * 24.0 + cast(inf.props.x, Float) * 24.0 * this.dir;
        var atkY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + cast(inf.props.y, Float) * 24.0;
        var targetHero: en.Hero = this._level.game.hero;
        if (targetHero.canBeHitBy(this) && !targetHero.cd.has("hitDiveServant") && targetHero._team != this._team) {
            if (targetHero.affects[3].length <= 0) {
                var targetHeroX: Float;
                targetHeroX = (targetHero.cx + targetHero.xr) * 24.0;
                var targetHeroCenterY: Float;
                targetHeroCenterY = (targetHero.cy + targetHero.yr) * 24.0 - targetHero.hei * 0.5;
                var dist: Float;
                dist = Math.sqrt((targetHeroX - atkX) * (targetHeroX - atkX) + (targetHeroCenterY - atkY) * (targetHeroCenterY - atkY));
                if (cast(inf.props.width, Float) * 24.0 + targetHero.radius >= dist) {
                    var infPower: Dynamic;
                    infPower = inf.power;
                    var rand: libs.Rand;
                    rand = null;
                    var flag: Bool;
                    flag = false;
                    var infPower2: Float;
                    if (infPower == null) {
                        infPower2 = 0.0;
                    } else {
                        var typeof: Type.ValueType;
                        typeof = Type.typeof(infPower);
                        switch (typeof) {
                            case TInt, TFloat:
                                infPower2 = cast(infPower, Float);
                            case TBool:
                                infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var infPower3: Array<Float>;
                                infPower3 = infPower;
                                if (infPower3.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        infPower2 = infPower3[0];
                                    } else {
                                        var infPower4: Float = infPower3[0];
                                        var value4: Float;
                                        if (rand == null) {
                                            value4 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value4 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value5: Float = infPower4 * value4;
                                        infPower2 = (Type.typeof(infPower3[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                                    }
                                } else {
                                    if (flag) {
                                        infPower2 = (infPower3[0] + infPower3[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var infPower5: Float = infPower3[0];
                                            var infPower6: Float = infPower3[1];
                                            infPower2 = infPower5 + Math.random() * (infPower6 - infPower5);
                                        } else {
                                            var infPower7: Float = infPower3[0];
                                            var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            infPower2 = infPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (infPower3[1] - infPower7);
                                        }
                                    }
                                }
                            case TClass(String):
                                infPower2 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                            default:
                                infPower2 = 0.0;
                        }
                    }
                    var atkData: tool.atk.AttackData;
                    atkData = tool.atk.AttackUtils.createFromMob(this, infPower2, null);
                    atkData.addTag(7);
                    tool.atk.AttackUtils.hit(atkData, targetHero);
                    if (atkData.hitResult != HitResult.Miss) {
                        var targetHeroCd: tool.Cooldown;
                        targetHeroCd = targetHero.cd;
                        var frames: Float;
                        frames = Math.ffloor(cast(inf.props.triggerDelay, Float) * targetHero.cd.baseFps * 1000.0) / 1000.0;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = targetHeroCd.fastCheck.get(targetHeroCd.key("hitDiveServant"));
                        if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
                            if (frames <= 0.0 && toolCdInst != null) {
                                if (toolCdInst != null) {
                                    targetHeroCd.cdList.remove(toolCdInst);
                                    toolCdInst.frames = 0.0;
                                    targetHeroCd.fastCheck.remove(toolCdInst.k);
                                }
                            } else {
                                if (toolCdInst != null) {
                                    toolCdInst.frames = frames;
                                } else {
                                    var cdInst: tool.Cooldown.ToolCdInst;
                                    cdInst = new tool.Cooldown.ToolCdInst(-1736441856, frames);
                                    targetHeroCd.fastCheck.set(targetHeroCd.key("hitDiveServant"), cdInst);
                                    targetHeroCd.cdList.push(cdInst);
                                }
                            }
                        }
                    }
                }
                return;
            }
        }
    }

    public override function onTouch(e: Entity): Void {
    }

    public override function onTouchGround(): Void {
        var flag: Bool;
        var cx: Int;
        var oldSkill: OldSkill;
        var oldSkill2: OldSkill;
        super.onTouchGround();
        if (this.cd.has("bumpDown")) {
            var anim: AnimManager = this.spr.get_anim();
            flag = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null) != "atkCLand";
        } else {
            flag = false;
        }
        if (flag) {
            this.checkDiveAttackHit();
            this.dy = 0.0;
            this.cd.unset("stompAttack");
            this.cd.unset("bumpDown");
            this.cd.setS("avoidLookTowardHero", 0.5, false);
            var dist: Int = Std.int(cast(super.getOldSkillInfos("topDownShoot").props.distance, Float));
            for (d in 1...dist + 1) {
                cx = this.cx + d * this.dir;
                if (((this._level == null ? null : this._level.map).hasColl(cx, this.cy + 1) ? (this._level == null ? null : this._level.map).hasColl(cx, this.cy) : true)) {
                    break;
                }
                oldSkill = super.getOldSkill("topDownShoot");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "topDownShoot";
                }
                Std.downcast(oldSkill, tool.skill.OldMobSkill).delayer.addS(null, this.shockWaveHit.bind((cx + 0.5) * 24.0, (this._level.map.getGroundY(cx, this.cy) + 1) * 24), d * 0.05);
            }
            for (d in 1...dist + 1) {
                cx = this.cx - d * this.dir;
                if (((this._level == null ? null : this._level.map).hasColl(cx, this.cy + 1) ? (this._level == null ? null : this._level.map).hasColl(cx, this.cy) : true)) {
                    break;
                }
                oldSkill2 = super.getOldSkill("topDownShoot");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "topDownShoot";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).delayer.addS(null, this.shockWaveHit.bind((cx + 0.5) * 24.0, (this._level.map.getGroundY(cx, this.cy) + 1) * 24), d * 0.05);
            }
            this.spr.get_anim().play("atkCLand", null, null).stopOnLastFrame();
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                anim2.stack[anim2.stack.length - 1].speed = 0.5;
            }
            super.lockAiS(0.5);
            this.hasGravity = true;
            this.gravity = 0.065;
            this.baseWeight = 1.0;
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, super.getOldSkillInfos("topDownShoot").fxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, 1.0);
            this._level.fx.landHeavy((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null);
        }
    }

    public function shockWaveHit(x: Float, y: Float): Void {
        this._level.fx.groundExplosion(x, y, 13117457, cast 0);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e: Entity = e.next();
            var eX: Float;
            eX = (e.cx + e.xr) * 24.0;
            var eCenterY: Float;
            eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
            var cd: tool.Cooldown = e.cd;
            var cd2: tool.Cooldown = e.cd;
            var flag: Bool;
            flag = (eX - x) * (eX - x) + (eCenterY - y) * (eCenterY - y) <= 2304.0;
            if (flag && !cd.hasSetF("hitDiveServant", cast(super.getOldSkillInfos("topDownShoot").props.triggerDelay, Float) * cd2.baseFps, false)) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, super.getOldSkillInfos("topDownShoot").power, null);
                a.addTag(7);
                a.addTag(14);
                tool.atk.AttackUtils.hit(a, e);
            }
        }
    }

    public function teleportIf(): Bool {
        if (this.nemesisTarget != null && super.get_pf() != null || this.forcedTp) {
            var aTarget: Entity = this.aTarget;
            var dist: Float;
            if (aTarget == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (aTarget == null) {
                    distSq = 99999.0;
                } else {
                    var dx: Float;
                    dx = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                    var centerY: Float;
                    centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (aTarget.cy + aTarget.yr - 0.020833333333333332 * aTarget.hei);
                    distSq = dx * dx + centerY * centerY;
                }
                dist = Math.sqrt(distSq);
            }
            if (14.0 < dist || this.forcedTp) {
                return true;
            }
        }
        return false;
    }

    public override function getNextIsTpWaitTime(): Float {
        return (this.manager.activeAmazon.length != 1 && super.get_inBossFight() ? 1.2 : 0.35);
    }

    public function holdBeforeShot(): Void {
        var group: String;
        var holdFxId: String;
        var group2: String;
        this.spr.get_anim().stopWithStateAnims();
        this.startHolding = true;
        if (this.airShoot) {
            var holdAnimId: String = (this.airShootIsDownAnim ? "atkBHold_down" : "atkBHold_side");
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                group = anim.stack[0].group;
            } else {
                group = null;
            }
            if (group != holdAnimId) {
                this.spr.get_anim().play(holdAnimId, null, null).loop(null);
            }
            if (this.amazonAirShootArrowFx != null) {
                this.amazonAirShootArrowFx.kill();
                this.amazonAirShootArrowFx.resetAnimCursor();
                holdFxId = (this.airShootIsDownAnim ? "fxServanteBAtkBHold_down" : "fxServanteBAtkBHold_side");
                this.amazonAirShootArrowFx = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, holdFxId, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, false, true, 90, 1.0, 1.0);
                this._level.fx.attachToEntity(this.amazonAirShootArrowFx, this, null, null);
            }
        } else {
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                group2 = anim2.stack[0].group;
            } else {
                group2 = null;
            }
            if (group2 != "atkAHold") {
                this.spr.get_anim().play("atkAHold", null, null).loop(null);
            }
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxServante, "fxServanteBAtkAHold", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1.0, 1.0);
        }
        if (this.airShoot) {
            return;
        }
        var dist: Int = 20;
        var n: Int = this.get_shootStartX() - Std.int(Math.cos(this.angle) * dist);
        var n2: Int = this.get_shootStartY() - Std.int(Math.sin(this.angle) * dist);
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        this._level.fx.tailLineSlash(this.get_shootX(), this.get_shootY(), n, n2, 3355647, 1.0, 2.0, 1.0, this.holdBeforeShootParticleUpdate);
    }

    public function holdBeforeShootParticleUpdate(lineParticle: HParticle): Void {
        lineParticle.rotation = this.angle + 3.141592653589793;
        lineParticle.x = this.get_shootStartX();
        lineParticle.y = this.get_shootStartY();
    }

    public override function inDetectArea(e: Entity): Bool {
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var roundtripScale:Float = 0.020833333333333332;
                var dx: Float;
                dx = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var noColl: Bool;
        if ((cast 15) * (this.affects[33].length > 0 ? 0.5 : 1.0) >= dist) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            noColl = !(levelMap.hasColl(eCx, eCy));
        } else {
            noColl = false;
        }
        var hasColl: Bool;
        if (noColl) {
            var flag2: Bool = false;
            var n: Null<Int> = null;
            var entity: Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                hasColl = levelMap2.hasColl(eCx2, eCy2);
            } else {
                hasColl = false;
            }
        if (hasColl) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>))) {
                return super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            }
            return true;
        }
        var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var eCx: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var eCenterCy: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (n != null) {
            var n6: Int = cx;
            var n7: Int = centerCy;
            var n8: Int = eCx;
            var n9: Int = eCenterCy;
            var levelMap3: LevelMap;
            if ((this : Entity)._level == null) {
                levelMap3 = null;
            } else {
                levelMap3 = (this : Entity)._level.map;
            }
            var levelMap4: LevelMap;
            var flag3: Bool;
            if (!(cx >= 0 && cx < levelMap3.wid && centerCy >= 0 && centerCy < levelMap3.hei) || levelMap3.hasColl(cx, centerCy) && levelMap3.collisions[cx + centerCy * levelMap3.wid] & 4 == 0) {
                if (flag2) {
                    if ((this : Entity)._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = (this : Entity)._level.map;
                    }
                    if (cx >= 0 && cx < levelMap4.wid && centerCy >= 0 && centerCy < levelMap4.hei) {
                        if (levelMap4.collisions[cx + centerCy * levelMap4.wid] & 8 != 0) {
                            if (levelMap4.hasColl(cx, centerCy + 1)) {
                                var rtIndex = centerCy - 1;
                                flag3 = cx >= 0 && cx < levelMap4.wid && rtIndex >= 0 && rtIndex < levelMap4.hei && levelMap4.collisions[cx + (rtIndex) * levelMap4.wid] & 512 != 0;
                            } else {
                                flag3 = true;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = false;
                }
            } else {
                flag3 = true;
            }
            var flag4: Bool;
            if (!flag3) {
                var levelMap5: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap5 = null;
                } else {
                    levelMap5 = (this : Entity)._level.map;
                }
                var n10: Int;
                n10 = cast(n, Int);
                var cellIdx: Int;
                cellIdx = cx + centerCy * levelMap5.wid;
                if (cellIdx >= levelMap5.fastSpots.length) {
                    flag4 = false;
                } else {
                    var fastSpot: SpotFlags;
                    fastSpot = levelMap5.fastSpots[cellIdx];
                    if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                }
            } else {
                flag4 = true;
            }
            var flag5: Bool;
            if (flag4) {
                var levelMap6: LevelMap;
                if ((this : Entity)._level == null) {
                    levelMap6 = null;
                } else {
                    levelMap6 = (this : Entity)._level.map;
                }
                var levelMap7: LevelMap;
                var flag6: Bool;
                if (!(eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) || levelMap6.hasColl(eCx, eCenterCy) && levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 4 == 0) {
                    if (flag2) {
                        if ((this : Entity)._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = (this : Entity)._level.map;
                        }
                        if (eCx >= 0 && eCx < levelMap7.wid && eCenterCy >= 0 && eCenterCy < levelMap7.hei) {
                            if (levelMap7.collisions[eCx + eCenterCy * levelMap7.wid] & 8 != 0) {
                                if (levelMap7.hasColl(eCx, eCenterCy + 1)) {
                                    var rtIndex = eCenterCy - 1;
                                    flag6 = eCx >= 0 && eCx < levelMap7.wid && rtIndex >= 0 && rtIndex < levelMap7.hei && levelMap7.collisions[eCx + (rtIndex) * levelMap7.wid] & 512 != 0;
                                } else {
                                    flag6 = true;
                                }
                            } else {
                                flag6 = false;
                            }
                        } else {
                            flag6 = false;
                        }
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = true;
                }
                var flag7: Bool;
                if (!flag6) {
                    var levelMap8: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap8 = null;
                    } else {
                        levelMap8 = (this : Entity)._level.map;
                    }
                    var n12: Int;
                    n12 = cast(n, Int);
                    var cellIdx: Int;
                    cellIdx = eCx + eCenterCy * levelMap8.wid;
                    if (cellIdx >= levelMap8.fastSpots.length) {
                        flag7 = false;
                    } else {
                        var fastSpot2: SpotFlags;
                        fastSpot2 = levelMap8.fastSpots[cellIdx];
                        if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                    }
                } else {
                    flag7 = true;
                }
                flag5 = !flag7;
            } else {
                flag5 = true;
            }
            if (flag5) {
                return false;
            }
            var diff: Int = eCenterCy - centerCy;
            var diff2: Int = eCx - cx;
            var absDiff: Int = (diff < 0 ? -diff : diff);
            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
            var flag8: Bool = absDiff > absDiff2;
            if (flag8) {
                n6 = centerCy;
                n7 = cx;
                n8 = eCenterCy;
                n9 = eCx;
            }
            if (n8 < n6) {
                var n18: Int;
                n18 = n6;
                n6 = n8;
                n8 = n18;
                var n19: Int;
                n19 = n7;
                n7 = n9;
                n9 = n19;
            }
            var diff3: Int = n8 - n6;
            var diff4: Int = n9 - n7;
            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
            var absDiff4: Int = Math.floor(absDiff3);
            var n24: Int = Math.floor(diff3 / 2.0);
            var n25: Int = n7;
            var n26: Int = (n7 < n9 ? 1 : -1);
            var result: Bool = true;
            if (flag8) {
                var n27: Int;
                for (i in n6...(n8 + 1)) {
                    var levelMap9: LevelMap;
                    if (entity._level == null) {
                        levelMap9 = null;
                    } else {
                        levelMap9 = entity._level.map;
                    }
                    var levelMap10: LevelMap;
                    var flag9: Bool;
                    if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n25 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                        if (flag2) {
                            if (entity._level == null) {
                                levelMap10 = null;
                            } else {
                                levelMap10 = entity._level.map;
                            }
                            if (n25 >= 0 && n25 < levelMap10.wid && i >= 0 && i < levelMap10.hei) {
                                if (levelMap10.collisions[n25 + i * levelMap10.wid] & 8 != 0) {
                                    if (levelMap10.hasColl(n25, i + 1)) {
                                        var rtIndex = i - 1;
                                        flag9 = n25 >= 0 && n25 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n25 + (rtIndex) * levelMap10.wid] & 512 != 0;
                                    } else {
                                        flag9 = true;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = false;
                            }
                        } else {
                            flag9 = false;
                        }
                    } else {
                        flag9 = true;
                    }
                    var flag10: Bool;
                    if (!flag9) {
                        var levelMap11: LevelMap;
                        if (entity._level == null) {
                            levelMap11 = null;
                        } else {
                            levelMap11 = entity._level.map;
                        }
                        var n28: Int;
                        n28 = cast(n, Int);
                        var wid4: Int;
                        var cellIdx: Int;
                        cellIdx = n25 + i * levelMap11.wid;
                        if (cellIdx >= levelMap11.fastSpots.length) {
                            flag10 = false;
                        } else {
                            var fastSpot3: SpotFlags;
                            fastSpot3 = levelMap11.fastSpots[cellIdx];
                            if (fastSpot3 != null && (n28 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n28 != 0) { flag10 = true; } else { flag10 = false; }
                        }
                    } else {
                        flag10 = true;
                    }
                    if (!flag10) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            } else {
                var n31: Int;
                for (i2 in n6...(n8 + 1)) {
                    var levelMap12: LevelMap;
                    if (entity._level == null) {
                        levelMap12 = null;
                    } else {
                        levelMap12 = entity._level.map;
                    }
                    var levelMap13: LevelMap;
                    var flag11: Bool;
                    if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei ? levelMap12.collisions[i2 + n25 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                        if (flag2) {
                            if (entity._level == null) {
                                levelMap13 = null;
                            } else {
                                levelMap13 = entity._level.map;
                            }
                            if (i2 >= 0 && i2 < levelMap13.wid && n25 >= 0 && n25 < levelMap13.hei) {
                                if (levelMap13.collisions[i2 + n25 * levelMap13.wid] & 8 != 0) {
                                    if (levelMap13.hasColl(i2, n25 + 1)) {
                                        var rtIndex = n25 - 1;
                                        flag11 = i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0;
                                    } else {
                                        flag11 = true;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            } else {
                                flag11 = false;
                            }
                        } else {
                            flag11 = false;
                        }
                    } else {
                        flag11 = true;
                    }
                    var flag12: Bool;
                    if (!flag11) {
                        var levelMap14: LevelMap;
                        if (entity._level == null) {
                            levelMap14 = null;
                        } else {
                            levelMap14 = entity._level.map;
                        }
                        var n32: Int;
                        n32 = cast(n, Int);
                        var wid7: Int;
                        var cellIdx: Int;
                        cellIdx = i2 + n25 * levelMap14.wid;
                        if (cellIdx >= levelMap14.fastSpots.length) {
                            flag12 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap14.fastSpots[cellIdx];
                            if (fastSpot4 != null && (n32 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n32 != 0) { flag12 = true; } else { flag12 = false; }
                        }
                    } else {
                        flag12 = true;
                    }
                    if (!flag12) {
                        result = false;
                        break;
                    }
                    var diff: Int;
                    diff = n24 - absDiff4;
                    n24 = diff;
                    if (diff < 0) {
                        n25 += n26;
                        n24 += diff3;
                    }
                }
            }
            return result;
        }
        var n35: Int = cx;
        var n36: Int = centerCy;
        var n37: Int = eCx;
        var n38: Int = eCenterCy;
        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
        if (flag2) {
            isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
        } else {
            isPositionEmptyWithoutOneWay = this.isPositionEmpty;
        }
        var diff: Int;
        var absDiff4: Int;
        if (!(isPositionEmptyWithoutOneWay(cx, centerCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
            return false;
        } else {
            var diff2: Int = eCenterCy - centerCy;
            diff = eCx - cx;
            absDiff4 = (diff2 < 0 ? -diff2 : diff2);
        }
        var absDiff: Int = (diff < 0 ? -diff : diff);
        var flag13: Bool = absDiff4 > absDiff;
        if (flag13) {
            n35 = centerCy;
            n36 = cx;
            n37 = eCenterCy;
            n38 = eCx;
        }
        if (n37 < n35) {
            var n43: Int = n35;
            n35 = n37;
            n37 = n43;
            var n44: Int = n36;
            n36 = n38;
            n38 = n44;
        }
        var diff2: Int = n37 - n35;
        var diff3: Int = n38 - n36;
        var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
        var absDiff3: Int = Math.floor(absDiff2);
        var n49: Int = Math.floor(diff2 / 2.0);
        var n50: Int = n36;
        var n51: Int = (n36 < n38 ? 1 : -1);
        var result2: Bool = true;
        if (flag13) {
            for (i3 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(n50, i3)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        } else {
            for (i4 in n35...(n37 + 1)) {
                if (!isPositionEmptyWithoutOneWay(i4, n50)) {
                    result2 = false;
                    break;
                }
                var diff: Int;
                diff = n49 - absDiff3;
                n49 = diff;
                if (diff < 0) {
                    n50 += n51;
                    n49 += diff2;
                }
            }
        }
        return result2;
        }
        return false;
    }

    public function scream(): Void {
        this._level.lAudio.playEvent(hxd.Res.sfx.enm.enm_amazon_t_yell, cast 1, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.has("forceTelejump") && !this.playingDeathAnim && !this.playingPotionAnim) {
            this.teleJump.updateJump();
        }
        if (!this.cd.has("teleport") && !this.cd.has("outOfBossRoomWait") && !this.cd.has("behindDoor") && !this._level.game.hasCinematic() && !this.playingDeathAnim && !this.playingPotionAnim) {
            if (this.needResetFromPos) {
                this.teleJump.jumpData.jumpFrom.x = (this.cx + this.xr) * 24.0;
                this.teleJump.jumpData.jumpFrom.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                this.needResetFromPos = false;
            }
            this.teleJump.updateJump();
        } else {
            this.needResetFromPos = true;
            if (super.inBossRoom() && !this.acrossBossRoomAirShootForced) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2.unset("teleJumping");
            } else {
                if (!this.cd.has("teleport") && !this.playingDeathAnim && !this.playingPotionAnim) {
                    this.teleJump.updateJump();
                }
            }
        }
        if (!this.get_avoidLookTowardHero()) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
        }
        this.updateShootFxLocations();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.aTarget != null && Std.is(this.aTarget, en.Hero) && this.nemesisTarget != this.aTarget) {
            super.setNemesisTarget(this.aTarget);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("stompAttack") && !this.cd.hasSetS("onion", 0.03, false)) {
            tool.OnionSkin.fromEntity(this, null, 16737860, 0.4, 0.5);
        }
        if (this.cd.has("bumpDown")) {
            this.checkDiveAttackHit();
        }
        var gameHero: en.Hero = this._level.game.hero;
        var dist: Float;
        if (gameHero == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (gameHero == null) {
                distSq = 99999.0;
            } else {
                var dx: Float;
                dx = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        var distToHero: Float = Math.abs(dist);
        if (distToHero > 40.0 && this.didIntroduce && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType != "Boss" && !this.forcedTp && !this.cd.has("teleport") && !this.manager.noChase && !this.cd.has("outOfBossRoomWait") && !this.cd.has("behindDoor") && !this.cd.has("noChaseTpAway") && !this.cd.has("deactivated") && !this._level.game.hasCinematic()) {
            this.forcedTp = true;
            this.teleJump.interrupt();
            var oldSkill: OldSkill = super.getOldSkill("teleport");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "teleport";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
    }

    public override function destroy(): Void {
        this.amazonTargetFxBig = null;
        this.amazonTargetFxMedium = null;
        this.amazonTargetFxLittle = null;
        super.destroy();
    }

    public function getSpotPosition(): { var x: Int; var y: Int; } {
        if (super.inBossRoom()) {
            var targetSpotMarker: Marker = (this.bossRoomJumpAway ? this.acrossBossRoomAirShootStartSpot : this.acrossBossRoomAirShootTargetSpot);
            if (targetSpotMarker != null) {
                var gameHero: en.Hero;
                gameHero = this._level.game.hero;
                var roomAt: Room;
                if (gameHero._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                    roomAt = levelMap.getRoomAt(gameHero.cx, gameHero.cy);
                }
                var x: Int;
                x = roomAt.x + targetSpotMarker.cx;
                var gameHero2: en.Hero;
                gameHero2 = this._level.game.hero;
                this.currentSpot = new tool.CPoint(x, (gameHero2._level == null ? null : (gameHero2._level == null ? null : gameHero2._level.map).getRoomAt(gameHero2.cx, gameHero2.cy)).y + targetSpotMarker.cy);
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var roomAt2: Room;
                if (gameHero3._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (gameHero3._level == null ? null : gameHero3._level.map);
                    roomAt2 = levelMap2.getRoomAt(gameHero3.cx, gameHero3.cy);
                }
                var n2: Int;
                n2 = roomAt2.x + targetSpotMarker.cx;
                var gameHero4: en.Hero;
                gameHero4 = this._level.game.hero;
                return { x: n2, y: (gameHero4._level == null ? null : (gameHero4._level == null ? null : gameHero4._level.map).getRoomAt(gameHero4.cx, gameHero4.cy)).y + targetSpotMarker.cy };
            }
        }
        var minPreferredDistance: Int = 6;
        var maxPreferredDistance: Int = 12;
        var maxPreferredUpDist: Int = 6;
        var heroOnTrajectoryCheckWidth: Int = 120;
        var bestSpotDistanceFromHero: Array<Float> = (untyped [999.0]);
        var bestSpotDistanceUpFromHero: Array<Float> = (untyped [999.0]);
        var bestSpotIndex: Array<Int> = (untyped [-1]);
        var bestSpotHasHeroOnTrajectory: Bool = true;
        var oldSpot: tool.CPoint = this.currentSpot;
        var checkHeroDistToSpot: Float;
        var checkHeroDistUpToSpot: Array<Float> = (untyped [0.0]);
        var checkSpotHasHeroOnTrajectory: Bool = true;
        var checkLine: { var angle: Float; var centerX: Float; var centerY: Float; } = null;
        var isInIdealRange: ((Float) -> Bool) = function(distance: Float): Bool {
            return distance >= minPreferredDistance && distance <= maxPreferredDistance;
        };
        for (i in 0...(this.spawnSpots.length)) {
            var checkSpot: tool.CPoint;
            checkSpot = this.spawnSpots[i];
            if (oldSpot.cx == checkSpot.cx && oldSpot.cy == checkSpot.cy) {
                continue;
            }
            var gameHero5: en.Hero;
            gameHero5 = this._level.game.hero;
            var cx2: Int;
            cx2 = gameHero5.cx;
            var cx3: Float;
            cx3 = gameHero5.cx;
            var xr2: Float;
            xr2 = gameHero5.xr;
            var value: Float;
            value = cx3 + gameHero5.xr;
            var cy2: Int;
            cy2 = gameHero5.cy;
            var cy3: Float;
            cy3 = gameHero5.cy;
            var yr2: Float;
            yr2 = gameHero5.yr;
            var value2: Float;
            value2 = cy3 + gameHero5.yr;
            var hei: Float;
            hei = gameHero5.hei;
            var value3: Float;
            value3 = value2 - 0.020833333333333332 * gameHero5.hei;
            var value4: Float;
            value4 = checkSpot.cx + 0.5;
            var value5: Float;
            value5 = checkSpot.cy + 0.5;
            checkHeroDistToSpot = Math.sqrt((value - value4) * (value - value4) + (value3 - value5) * (value3 - value5));
            var selectSpot: (Void -> Void);
            selectSpot = () -> {
        var bestSpotDistanceFromHero2: Array<Float> = bestSpotDistanceFromHero;
        bestSpotDistanceFromHero2[0] = checkHeroDistToSpot;
        var bestSpotIndex2: Array<Int> = bestSpotIndex;
        bestSpotIndex2[0] = i;
        this.currentSpot = checkSpot;
        var bestSpotDistanceUpFromHero2: Array<Float> = bestSpotDistanceUpFromHero;
        bestSpotDistanceUpFromHero2[0] = checkHeroDistUpToSpot[0];
        return;
    };
            if (bestSpotIndex[0] == -1) {
                selectSpot();
            } else {
                if (isInIdealRange(bestSpotDistanceFromHero[0])) {
                    if (isInIdealRange(checkHeroDistToSpot)) {
                        var ang: Float;
                        ang = Math.atan2(this.cy - 1 - (checkSpot.cy - 1), this.cx - checkSpot.cx);
                        checkLine = { centerX: this.cx, centerY: this.cy - 1, angle: ang };
                        var gameHero6: en.Hero;
                        gameHero6 = this._level.game.hero;
                        var gameHeroX: Float;
                        gameHeroX = (gameHero6.cx + gameHero6.xr) * 24.0;
                        var gameHero7: en.Hero;
                        gameHero7 = this._level.game.hero;
                        var gameHeroCenterY: Float;
                        gameHeroCenterY = (gameHero7.cy + gameHero7.yr) * 24.0 - gameHero7.hei * 0.5;
                        var checkLineCenterX: Float;
                        checkLineCenterX = checkLine.centerX;
                        var checkLineCenterY: Float;
                        checkLineCenterY = checkLine.centerY;
                        var checkLineAngle: Float;
                        checkLineAngle = checkLine.angle;
                        var value8: Float;
                        value8 = checkLineCenterX + Math.cos(checkLineAngle);
                        var value9: Float;
                        value9 = checkLineCenterY + Math.sin(checkLineAngle);
                        var value10: Float;
                        value10 = (gameHeroX - checkLineCenterX) * (value8 - checkLineCenterX) + (gameHeroCenterY - checkLineCenterY) * (value9 - checkLineCenterY);
                        var value11: Float;
                        value11 = checkLineCenterX + ((gameHeroX - checkLineCenterX) * (value8 - checkLineCenterX) + (gameHeroCenterY - checkLineCenterY) * (value9 - checkLineCenterY)) * (value8 - checkLineCenterX);
                        checkSpotHasHeroOnTrajectory = Math.sqrt((gameHeroX - value11) * (gameHeroX - value11) + (gameHeroCenterY - (checkLineCenterY + value10 * (value9 - checkLineCenterY))) * (gameHeroCenterY - (checkLineCenterY + value10 * (value9 - checkLineCenterY)))) <= this._level.game.hero.radius + heroOnTrajectoryCheckWidth;
                        if (checkSpotHasHeroOnTrajectory == bestSpotHasHeroOnTrajectory) {
                            checkHeroDistUpToSpot[0] = -(checkSpot.cy - this._level.game.hero.cy);
                            if (maxPreferredUpDist < checkHeroDistUpToSpot[0] && bestSpotDistanceUpFromHero[0] > 0.0 && bestSpotDistanceUpFromHero[0] < maxPreferredUpDist) {
                                continue;
                            }
                            if (checkSpot.cy < this.currentSpot.cy) {
                                selectSpot();
                            }
                        } else {
                            if (bestSpotHasHeroOnTrajectory) {
                                bestSpotHasHeroOnTrajectory = false;
                                selectSpot();
                            }
                        }
                    }
                } else {
                    if (bestSpotDistanceFromHero[0] < minPreferredDistance) {
                        if (checkHeroDistToSpot < maxPreferredDistance && bestSpotDistanceFromHero[0] < checkHeroDistToSpot) {
                            selectSpot();
                        }
                    } else {
                        if (checkHeroDistToSpot < bestSpotDistanceFromHero[0]) {
                            selectSpot();
                        }
                    }
                }
            }
        }
        if (oldSpot.cx == this.currentSpot.cx && oldSpot.cy == this.currentSpot.cy) {
            return null;
        }
        return { x: this.currentSpot.cx, y: this.currentSpot.cy };
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public function getShootingTarget(): tool.CPoint {
        this.curTargetIsHero = false;
        this.curTargetEntity = null;
        var decisionIsHigh: Bool = Math.random() > 0.5;
        var gameHero: en.Hero = this._level.game.hero;
        var distSelfToHero: Float;
        if (gameHero == null) {
            distSelfToHero = 99999.0;
        } else {
            var xPx: Float = (this.cx + this.xr) * 24.0;
            var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var gameHeroX: Float = (gameHero.cx + gameHero.xr) * 24.0;
            var gameHeroCenterY: Float = (gameHero.cy + gameHero.yr) * 24.0 - gameHero.hei * 0.5;
            distSelfToHero = Math.sqrt((xPx - gameHeroX) * (xPx - gameHeroX) + (centerY - gameHeroCenterY) * (centerY - gameHeroCenterY));
        }
        var skillRange: Null<Int> = super.getOldSkillInfos("shoot").props.range;
        var heroSafeDistanceOffset: Int = 192;
        var checkHeroSafeDist: ((Entity, Float, Bool) -> Bool) = function(entity2: Entity, distSelfToEntity2: Float, isHighZone: Bool): Bool {
            if (distSelfToEntity2 < distSelfToHero) {
                return true;
            }
            var distOffset: Float = distSelfToEntity2 - distSelfToHero;
            return distOffset < heroSafeDistanceOffset;
        };
        var getEntityZone: ((Entity, Int, Int, Int) -> Int) = function(distSelfToEntity2: Entity, lowY: Int, middleY: Int, highY: Int): Int {
        var verticalDistToHero: Int = distSelfToEntity2.cy - this._level.game.hero.cy;
        if (verticalDistToHero < highY) {
            return -2;
        }
        if (verticalDistToHero >= highY && verticalDistToHero < middleY) {
            return -1;
        }
        return (verticalDistToHero >= middleY && lowY >= verticalDistToHero ? 0 : 1);
    };
        var isFarEnough: ((Float, ?Float) -> Bool) = (distSelfToEntity, safeDist = 60.0) -> distSelfToEntity >= safeDist;
        var isAtAttackRange: ((Float, Bool) -> Bool) = (distSelfToEntity, isHighZone) -> distSelfToEntity <= (cast(skillRange, Int) : Int) * 24 * (isHighZone ? 1.5 : 1.0) * (this.insideRoom() ? 1.5 : 1.0);
        var roomAt: Room;
        if (this._level == null) {
            roomAt = null;
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            roomAt = levelMap.getRoomAt(this.cx, this.cy);
        }
        var hero: en.Hero;
        var roomAt2: Room;
        var levelMap2: LevelMap;
        var hero2: en.Hero;
        var roomAt3: Room;
        var levelMap3: LevelMap;
        var hasMarker: Bool;
        if (roomAt == null || !(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).hasMarker("Pulley", null)) {
                hero = this._level.game.hero;
                if (hero._level == null) {
                    roomAt2 = null;
                } else {
                    if (hero._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = hero._level.map;
                    }
                    roomAt2 = levelMap2.getRoomAt(hero.cx, hero.cy);
                }
                if (roomAt2 != null) {
                    hero2 = this._level.game.hero;
                    if (hero2._level == null) {
                        roomAt3 = null;
                    } else {
                        if (hero2._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = hero2._level.map;
                        }
                        roomAt3 = levelMap3.getRoomAt(hero2.cx, hero2.cy);
                    }
                    hasMarker = roomAt3.hasMarker("Pulley", null);
                } else {
                    hasMarker = false;
                }
            } else {
                hasMarker = true;
            }
        if (hasMarker) {
            var arPulley: Array<en.ltrap.Pulley> = cast this._level.entitiesByClass.get(29422);
            var selectedClosePulley: en.ltrap.Pulley = null;
            var selectedClosePulleyMinDist: Float = 0.0;
            var selectedHighPulley: en.ltrap.Pulley = null;
            var selectedHighPulleyMinDist: Float = 0.0;
            var pulleysLowZoneY: Int = 2;
            var pulleysMediumZoneY: Int = -4;
            var pulleysHighZoneY: Int = -8;
            var maxHeroDistanceFromClosePulley: Int = 144;
            var maxHeroDistanceFromHighPulley: Int = 288;
            for (pulley in arPulley) {
                if (pulley.triggered) {
                    continue;
                }
                var pulleyPressurePlate: en.inter.PulleyAttachPoint = pulley.triggerPlate;
                var distSelfToPulley: Float;
                if (pulleyPressurePlate == null) {
                    distSelfToPulley = 99999.0;
                } else {
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var pulleyPressurePlateX: Float = (pulleyPressurePlate.cx + pulleyPressurePlate.xr) * 24.0;
                    var pulleyPressurePlateCenterY: Float = (pulleyPressurePlate.cy + pulleyPressurePlate.yr) * 24.0 - pulleyPressurePlate.hei * 0.5;
                    distSelfToPulley = Math.sqrt((xPx - pulleyPressurePlateX) * (xPx - pulleyPressurePlateX) + (centerY - pulleyPressurePlateCenterY) * (centerY - pulleyPressurePlateCenterY));
                }
            if (!isAtAttackRange(distSelfToPulley, true)) continue;
            if (!isFarEnough(distSelfToPulley)) continue;
                var zone = getEntityZone(pulleyPressurePlate, pulleysLowZoneY, pulleysMediumZoneY, pulleysHighZoneY);
            if (zone < -1 || zone > 0) continue;
                    var safeDistFromHero = checkHeroSafeDist(pulleyPressurePlate, distSelfToPulley, zone == -1);
                    if (!safeDistFromHero) {
                        continue;
                    }
            switch (zone) {
            case -1:
                        var gameHero2: en.Hero = this._level.game.hero;
                        var distHeroToPulley: Float;
                        if (pulleyPressurePlate == null) {
                            distHeroToPulley = 99999.0;
                        } else {
                            var gameHeroX: Float = (gameHero2.cx + gameHero2.xr) * 24.0;
                            var gameHeroCenterY: Float = (gameHero2.cy + gameHero2.yr) * 24.0 - gameHero2.hei * 0.5;
                            var pulleyPressurePlateX: Float = (pulleyPressurePlate.cx + pulleyPressurePlate.xr) * 24.0;
                            var pulleyPressurePlateCenterY: Float = (pulleyPressurePlate.cy + pulleyPressurePlate.yr) * 24.0 - pulleyPressurePlate.hei * 0.5;
                            distHeroToPulley = Math.sqrt((gameHeroX - pulleyPressurePlateX) * (gameHeroX - pulleyPressurePlateX) + (gameHeroCenterY - pulleyPressurePlateCenterY) * (gameHeroCenterY - pulleyPressurePlateCenterY));
                        }
                        if (distHeroToPulley < maxHeroDistanceFromHighPulley && (distHeroToPulley < selectedHighPulleyMinDist || selectedHighPulley == null)) {
                            selectedHighPulley = pulley;
                        }
            case 0:
                        var gameHero3: en.Hero = this._level.game.hero;
                        var value13: Float = (gameHero3.cx + gameHero3.xr) * 24.0 - pulley.get_ballCenterX();
                        var lateralDistHeroToPulley: Float = (value13 < 0.0 ? -value13 : value13);
                        if (lateralDistHeroToPulley < maxHeroDistanceFromClosePulley && (lateralDistHeroToPulley < selectedClosePulleyMinDist || selectedClosePulley == null)) {
                            selectedClosePulley = pulley;
                        }
            }
            }
            var pickedPulley: en.ltrap.Pulley = null;
            if (selectedClosePulley != null && selectedHighPulley != null) {
                var selectedHighPulley2: en.ltrap.Pulley = (decisionIsHigh ? selectedHighPulley : selectedClosePulley);
                pickedPulley = selectedHighPulley2;
            } else {
                if (selectedClosePulley != null) {
                    pickedPulley = selectedClosePulley;
                } else {
                    if (selectedHighPulley != null) {
                        pickedPulley = selectedHighPulley;
                    }
                }
            }
            if (pickedPulley != null) {
                this.curTargetEntity = pickedPulley.triggerPlate;
                var targetPoint: tool.CPoint = new tool.CPoint(pickedPulley.triggerPlate.cx, pickedPulley.triggerPlate.cy);
                return targetPoint;
            }
        }
        var roomAt4: Room;
        if (this._level == null) {
            roomAt4 = null;
        } else {
            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
            roomAt4 = levelMap4.getRoomAt(this.cx, this.cy);
        }
        var hero3: en.Hero;
        var roomAt5: Room;
        var levelMap5: LevelMap;
        var hero4: en.Hero;
        var roomAt6: Room;
        var levelMap6: LevelMap;
        var hasMarker2: Bool;
        if (roomAt4 == null || !(this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).hasMarker("Barrel", null)) {
                hero3 = this._level.game.hero;
                if (hero3._level == null) {
                    roomAt5 = null;
                } else {
                    if (hero3._level == null) {
                        levelMap5 = null;
                    } else {
                        levelMap5 = hero3._level.map;
                    }
                    roomAt5 = levelMap5.getRoomAt(hero3.cx, hero3.cy);
                }
                if (roomAt5 != null) {
                    hero4 = this._level.game.hero;
                    if (hero4._level == null) {
                        roomAt6 = null;
                    } else {
                        if (hero4._level == null) {
                            levelMap6 = null;
                        } else {
                            levelMap6 = hero4._level.map;
                        }
                        roomAt6 = levelMap6.getRoomAt(hero4.cx, hero4.cy);
                    }
                    hasMarker2 = roomAt6.hasMarker("Barrel", null);
                } else {
                    hasMarker2 = false;
                }
            } else {
                hasMarker2 = true;
            }
        if (hasMarker2) {
            var arBarrel: Array<en.inter.ExplosiveBarrel> = cast this._level.entitiesByClass.get(51275);
            var selectedCloseBarrel: en.inter.ExplosiveBarrel = null;
            var selectedCloseBarrelMinDist: Float = 0.0;
            var selectedHighBarrel: en.inter.ExplosiveBarrel = null;
            var selectedHighBarrelMinDist: Float = 0.0;
            var barrelsLowZoneY: Int = 2;
            var barrelsMediumZoneY: Int = -4;
            var barrelsHighZoneY: Int = -8;
            var maxHeroDistanceFromCloseBarrel: Int = 144;
            var maxHeroDistanceFromHighBarrel: Int = 288;
            for (barrel in arBarrel) {
                var distSelfToBarrel: Float;
                if (barrel == null) {
                    distSelfToBarrel = 99999.0;
                } else {
                    var xPx: Float = (this.cx + this.xr) * 24.0;
                    var centerY: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var barrelX: Float = (barrel.cx + barrel.xr) * 24.0;
                    var barrelCenterY: Float = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                    distSelfToBarrel = Math.sqrt((xPx - barrelX) * (xPx - barrelX) + (centerY - barrelCenterY) * (centerY - barrelCenterY));
                }
            if (!isAtAttackRange(distSelfToBarrel, true)) continue;
            if (!isFarEnough(distSelfToBarrel)) continue;
                var zone = getEntityZone(barrel, barrelsLowZoneY, barrelsMediumZoneY, barrelsHighZoneY);
            if (zone < -1 || zone > 0) continue;
                    var safeDistFromHero = checkHeroSafeDist(barrel, distSelfToBarrel, zone == -1);
                    if (!safeDistFromHero) {
                        continue;
                    }
                    var gameHero4: en.Hero = this._level.game.hero;
                    var distHeroToBarrel: Float;
                    if (barrel == null) {
                        distHeroToBarrel = 99999.0;
                    } else {
                        var gameHeroX: Float = (gameHero4.cx + gameHero4.xr) * 24.0;
                        var gameHeroCenterY: Float = (gameHero4.cy + gameHero4.yr) * 24.0 - gameHero4.hei * 0.5;
                        var barrelX: Float = (barrel.cx + barrel.xr) * 24.0;
                        var barrelCenterY: Float = (barrel.cy + barrel.yr) * 24.0 - barrel.hei * 0.5;
                        distHeroToBarrel = Math.sqrt((gameHeroX - barrelX) * (gameHeroX - barrelX) + (gameHeroCenterY - barrelCenterY) * (gameHeroCenterY - barrelCenterY));
                    }
                    var heroMaxDistToBarrel: Int = (zone == 0 ? maxHeroDistanceFromCloseBarrel : maxHeroDistanceFromHighBarrel);
                    if (heroMaxDistToBarrel < distHeroToBarrel) {
                        continue;
                    }
            switch (zone) {
            case -1:
                if (distHeroToBarrel < selectedHighBarrelMinDist || selectedHighBarrel == null) selectedHighBarrel = barrel;
            case 0:
                if (distHeroToBarrel < selectedCloseBarrelMinDist || selectedCloseBarrel == null) selectedCloseBarrel = barrel;
            }
            }
            var pickedBarrel: Entity = null;
            if (selectedCloseBarrel != null && selectedHighBarrel != null) {
                var selectedHighBarrel2: Entity = (decisionIsHigh ? selectedHighBarrel : selectedCloseBarrel);
                pickedBarrel = selectedHighBarrel2;
            } else {
                if (selectedCloseBarrel != null) {
                    pickedBarrel = selectedCloseBarrel;
                } else {
                    if (selectedHighBarrel != null) {
                        pickedBarrel = selectedHighBarrel;
                    }
                }
            }
            if (pickedBarrel != null) {
                this.curTargetEntity = pickedBarrel;
                return new tool.CPoint(pickedBarrel.cx, pickedBarrel.cy);
            }
        }
        if (isAtAttackRange(distSelfToHero, false)) {
            this.curTargetIsHero = true;
            this.curTargetEntity = this._level.game.hero;
            return new tool.CPoint(this.curTargetEntity.cx, this.curTargetEntity.cy - 1);
        }
        return null;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
    }

    public override function behaviourAi(): Void {
        if (this.didIntroduce) {
            if (this.manager.activeAmazon.length == 1) {
                this.behaviourAloneBossFight();
            } else {
                this.defaultBehaviour();
            }
        }
    }

    public function behaviourAloneBossFight(): Void {
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss" && !super.insideRoom() && !this.cd.has("tpInsideRoom") && !this.cd.has("outOfBossRoomWait")) {
            super.tpInsideBossRoom(0.1);
            return;
        }
        if (this.cd.has("behindDoor") && !this.cd.has("drinkPotion")) {
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            if (group != "stun") {
                this.spr.get_anim().play("stun", null, null).stopOnLastFrame();
            }
        }
        this.defaultBehaviour(true);
    }

    public function defaultBehaviour(aloneInBossRoom: Bool = false): Void {
        var flag: Bool;
        if (this.aTarget != null && !super.inBossRoom()) {
            if (this.aTarget.cy > this.cy) {
                var aTargetCx: Float = this.aTarget.cx;
                var cy: Float = this.aTarget.cy;
                var cx2: Float = this.cx;
                var cy2: Float = this.cy;
                flag = Math.sqrt((aTargetCx - cx2) * (aTargetCx - cx2) + (cy - cy2) * (cy - cy2)) < 8.0;
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag && !this.cd.has("noReset") && (this.cd.has("outOfBossRoomWait") || this.cd.has("behindDoor") || this.cd.has("noChaseTpAway"))) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("outOfBossRoomWait");
            var cd3: tool.Cooldown = this.cd;
            cd3.unset("behindDoor");
            var cd4: tool.Cooldown = this.cd;
            cd4.unset("noChaseTpAway");
        }
        if (super.inBossRoom() && !super.insideRoom()) {
            return;
        }
        if (this.didIntroduce == false || this.cd.has("deactivated") && !this.acrossBossRoomAirShootForced || this._level.game.hasCinematic() || this.cd.has("behindDoor") || this.cd.has("outOfBossRoomWait") || this.cd.has("noChaseTpAway")) {
            return;
        }
        if (this.aTarget == null || this.nemesisTarget == null) {
            super.setNemesisTarget(pr.Game.ME.hero);
        }
        var bossFightForcedTelejump: Bool = this.acrossBossRoomAirShootForced || this.bossRoomJumpAway;
        var flag2: Bool;
        if (super.inBossRoom() && !this.manager.noChase && !super.hasSkillCharging() && Math.abs((this._level == null ? null : this._level.map).getGroundY(this.cx, this.cy) - this.cy) > 1.0) {
                if (!this.cd.has("justTpInsideBossRoom")) {
                    var flag3: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                    flag2 = !flag3;
                } else {
                    flag2 = true;
                }
        } else {
            flag2 = false;
        }
        if (flag2 && !bossFightForcedTelejump) {
            var cd5: tool.Cooldown = this.cd;
            cd5.unset("justTpInsideBossRoom");
            this.curTarget = new tool.CPoint(this._level.game.hero.cx, this._level.game.hero.cy);
            var oldSkill: OldSkill = super.getOldSkill("topDownShoot");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "topDownShoot";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
            return;
        }

        var flag4: Bool;
        if (this.aTarget != null && this.cd.has("teleJumping") && !this.bossRoomJumpAway) {
            var aTarget2: Entity = this.aTarget;
            var value: Float;
            {
            var cy2: Float;
            if (aTarget2 == null) {
                value = 99999.0;
            } else {
                if (aTarget2 == null) {
                    cy2 = 99999.0;
                } else {
                    var ctlDistance = 0.020833333333333332;
                    var dx: Float = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                    var centerY: Float = this.cy + this.yr - ctlDistance * this.hei - (aTarget2.cy + aTarget2.yr - ctlDistance * aTarget2.hei);
                    cy2 = dx * dx + centerY * centerY;
                }
                value = Math.sqrt(cy2);
            }
            }
            var flag5: Bool;
            if (value < cast(super.getOldSkillInfos("airShoot").props.range, Int) && this.isOnScreen && !this.cd.has("justTpInsideBossRoom") && Math.abs(this.cy - this.aTarget.cy) <= 8.0) {
                var aTarget3: Entity = this.aTarget;
                var cy2: Float;
                if (aTarget3 == null) {
                    cy2 = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget3 == null) {
                        distSq = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    cy2 = Math.sqrt(distSq);
                }
                flag5 = cy2 > 3.0;
            } else {
                flag5 = false;
            }
            flag4 = flag5 || this.acrossBossRoomAirShootForced;
        } else {
            flag4 = false;
        }
        if (flag4) {
            var gameHero: en.Hero = this._level.game.hero;
            var value7: Float = this.get_shootStartX() / 24.0;
            var cy2: Float = this.get_shootStartY() / 24.0;
            var gameHeroCellX: Float = gameHero.cx + gameHero.xr;
            var gameHeroCenterY: Float = gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei;
            var value9: Float = value7 + 0.5;
            var ctlY = cy2 + 0.5;
            var distToHero: Float = Math.sqrt((gameHeroCellX - value9) * (gameHeroCellX - value9) + (gameHeroCenterY - ctlY) * (gameHeroCenterY - ctlY));
            if (super.inBossRoom() || cast(super.getOldSkillInfos("airShoot").props.triggerDelay, Float) < distToHero) {
                this.curTarget = this.getShootingTarget();
                if (this.curTarget != null && !super.isChargingSkill("airShoot")) {
                    var oldSkill2: OldSkill = super.getOldSkill("airShoot");
                    if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "airShoot";
                    }
                    Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    return;
                }
            }
        }
        var flag6: Bool;
        if (this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType != "Boss" || bossFightForcedTelejump) {
            flag6 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag6 = false;
        }
        var flag7: Bool;
        if (flag6 && this.aTarget != null && !this.cd.has("teleJumping")) {
            var gameHero2: en.Hero = this._level.game.hero;
            var dy: Float = gameHero2.cy + gameHero2.yr - (this.cy + this.yr);
            flag7 = (dy < 0.0 ? -dy : dy) > 4.0 || this.targetedShootRowCounter >= this.targetedShootMaxRow || bossFightForcedTelejump;
        } else {
            flag7 = false;
        }
        if (flag7 && !super.moveBlocked() && !this.cd.has("tJumpLock") && !this.cd.has("tpAway") && this.teleJump.isReady() && !super.hasSkillCharging()) {
            this.startHolding = false;
            this.teleJump.prepare(null);
            return;
        }
        var flag8: Bool;
        if (aloneInBossRoom) {
            flag8 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag8 = false;
        }
        if (flag8 && this.aTarget != null && !super.hasSkillCharging() && this.nextIsTpOnTopOfHero && this.manager.currentHeroRoom != null && this.manager.currentHeroRoom.rType == "Boss") {
            this.nextIsTpOnTopOfHero = false;
            var oldSkill3: OldSkill = super.getOldSkill("teleport");
            if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "teleport";
            }
            Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
        }
        var flag9: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (flag9 && this.aTarget != null && !this.manager.noChase && !super.moveBlocked() && this.isOnScreen && super.canBeDetected() && !super.hasSkillCharging() && !this.cd.has("tpAway") && !this.cd.has("tpAwayFromHero") && !this.cd.has("justTpInsideBossRoom") && !bossFightForcedTelejump) {
            this.curTarget = this.getShootingTarget();
            if (this.curTarget != null) {
                var oldSkill4: OldSkill = super.getOldSkill("shoot");
                if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "shoot";
                }
                Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                if (aloneInBossRoom) {
                    this.nextIsTpOnTopOfHero = true;
                }
                return;
            }
        }
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        super.applyAttackResult(a);
        var flag: Bool;
        if (this.life > 0 && super.inBossRoom() && !this.bossRoomJumpAway && !this.acrossBossRoomAirShootForced && !this.acrossBossRoomAirShootPlayed) {
            if (this._level != null) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                if (levelMap != null) {
                    var levelMap2: LevelMap;
                    if (this._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var belowCy: Int;
                    belowCy = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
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
        } else {
            flag = false;
        }
        if (flag) {
            this.bossRoomHitCount += a.inflictedDmg;
            if (this.manager.inFightAmazon == 1 && this.bossRoomHitCount >= this.bossRoomHitBeforeJump) {
                this.bossRoomJumpAway = true;
                this.bossRoomHitCount = 0;
                var leftMarker: Marker;
                leftMarker = this.manager.currentHeroRoom.getMarker("CustomSpot", "airShootLeft");
                var rightMarker: Marker;
                rightMarker = this.manager.currentHeroRoom.getMarker("CustomSpot", "airShootRight");
                var cellX: Float;
                cellX = this.cx + this.xr;
                var centerY: Float;
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value3: Float;
                value3 = this.manager.currentHeroRoom.x + leftMarker.cx + 0.5;
                var value4: Float;
                value4 = this.manager.currentHeroRoom.y + leftMarker.cy + 0.5;
                var dist: Float;
                dist = Math.sqrt((cellX - value3) * (cellX - value3) + (centerY - value4) * (centerY - value4));
                var cellX2: Float;
                cellX2 = this.cx + this.xr;
                var centerY2: Float;
                centerY2 = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value8: Float;
                value8 = this.manager.currentHeroRoom.x + rightMarker.cx + 0.5;
                var value9: Float;
                value9 = this.manager.currentHeroRoom.y + rightMarker.cy + 0.5;
                var pickLeft: Bool;
                pickLeft = dist < Math.sqrt((cellX2 - value8) * (cellX2 - value8) + (centerY2 - value9) * (centerY2 - value9));
                var leftMarker2: Marker;
                if (pickLeft) {
                    leftMarker2 = leftMarker;
                } else {
                    leftMarker2 = rightMarker;
                }
                this.acrossBossRoomAirShootStartSpot = leftMarker2;
                var rightMarker2: Marker;
                if (pickLeft) {
                    rightMarker2 = rightMarker;
                } else {
                    rightMarker2 = leftMarker;
                }
                this.acrossBossRoomAirShootTargetSpot = rightMarker2;
            }
        }
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var basePrevent: Bool = super.tryToPreventDeath(a, prevLife);
        if (basePrevent) {
            return true;
        }
        this.tryToPreventDeathBool = true;
        this.life = 1;
        super.lockAiS(99999.0);
        this._level.viewport.track(this, null);
        var oldSkill: OldSkill = super.getOldSkill("teleport");
        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
            throw "Not a OldMobSkill: " + "teleport";
        }
        var teleportSkill: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
        teleportSkill.ignoreInterrupt = false;
        super.interruptSkills();
        teleportSkill.ignoreInterrupt = true;
        this.teleJump.interrupt();
        var cd2: tool.Cooldown = this.cd;
        cd2.unset("tpAway");
        var cd3: tool.Cooldown = this.cd;
        cd3.unset("tpAwayFromHero");
        super.cancelVelocities();
        super.setAffectS(5, 99999.0);
        super.setAffectS(27, 99999.0);
        super.setAffectS(80, 99999.0);
        super.setAffectS(76, 99999.0);
        Boot.ME.slowMo(1.5, 0.3, true, false);
        if (this.inSecondBossFight) {
            var flag: Bool;
            if (this.manager.amazonSurvival != null) {
                var managerAmazonSurvival3: en.mob.AmazonSurvival = this.manager.amazonSurvival;
                flag = managerAmazonSurvival3.life > 0 && !managerAmazonSurvival3.destroyed;
            } else {
                flag = false;
            }
            if (flag && !this.manager.amazonSurvival.cd.has("behindDoor")) {
                var gameHero: en.Hero = this._level.game.hero;
                var roomAt: Room;
                if (gameHero._level == null) {
                    roomAt = null;
                } else {
                    var levelMap: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                    roomAt = levelMap.getRoomAt(gameHero.cx, gameHero.cy);
                }
                var markerBehindDoor: Marker = roomAt.getMarker("CustomSpot", "behindDoor");
                if (this.teleportTo == null) {
                    this.teleportTo = new tool.CPoint(0, 0);
                }
                var markerBehindDoorCx: Int = markerBehindDoor.cx;
                var roomAt2: Room;
                if (this._level == null) {
                    roomAt2 = null;
                } else {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cx = markerBehindDoorCx + roomAt2.x;
                var markerBehindDoorCy: Int = markerBehindDoor.cy;
                var roomAt3: Room;
                if (this._level == null) {
                    roomAt3 = null;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    roomAt3 = levelMap3.getRoomAt(this.cx, this.cy);
                }
                this.teleportTo.cy = markerBehindDoorCy + roomAt3.y;
                var cd4: tool.Cooldown = this.cd;
                cd4.setF("noReset", 3.0 * this.cd.baseFps, false);
                var cd5: tool.Cooldown = this.cd;
                cd5.setF("behindDoor", 99999.0 * this.cd.baseFps, false);
                var cd6: tool.Cooldown = this.cd;
                cd6.setF("outOfBossRoomWait", 99999.0 * this.cd.baseFps, false);
                super.interruptSkills();
                this.unlockAi();
                var oldSkill2: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill2, tool.skill.OldMobSkill).resetCoolDown();
                var oldSkill3: OldSkill = super.getOldSkill("teleport");
                if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "teleport";
                }
                Std.downcast(oldSkill3, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                this._level.viewport.track(this._level.game.hero, null);
                this.inSecondBossFight = false;
                this.tryToPreventDeathBool = false;
                this.spr.get_anim().play("weak", null, null).loop(null);
                return false;
            }
        }
        var gc: GameCinematic = new GameCinematic();
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent(hxd.Res.sfx.enm.enm_amazon_defeat, null, null, null); }, 0, null);
        if (this.inSecondBossFight) {
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.setF("outOfBossRoomWait", 99999.0 * this.cd.baseFps, false);
    }, 0, null);
            gc.cm.__add(function(): Void { this.tpAwayFromHeroBool = false; }, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                if (Std.is(this.manager.activeAmazon[0].amazon, en.mob.AmazonTactic)) {
                    gc.cm.__add(function(): Void { this.spr.get_anim().play("death", null, null); }, 0, null);
                    gc.cm.__add(function(): Void { this.startPotionAnim(); }, 0, null);
                    gc.cm.__add(function(): Void { this.gravity = 0.065; }, 0, null);
                    gc.cm.__add(function(): Void {
                    }, 800, null);
                }
            }
            gc.cm.__add(function(): Void { this.drinkPotion(cast 0); }, 0, null);
            gc.cm.__add(function(): Void {
            }, 400, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.inSecondBossFight = false; }, 0, null);
                gc.cm.__add(function(): Void { this.secondBossFightPotionTaken = true; }, 0, null);
            }
            if (this.manager.amazonSurvival != null && this.manager.amazonSurvival.cd != null) {
                if (this.manager.amazonSurvival.cd.has("behindDoor")) {
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.drinkPotion(); }, 0, null);
                    if (this.inSecondBossFight) {
                        gc.cm.__add(function(): Void { this.manager.amazonSurvival.secondBossFightPotionTaken = true; }, 0, null);
                        gc.cm.__add(function(): Void { this.manager.amazonSurvival.inSecondBossFight = false; }, 0, null);
                        gc.cm.__add(function(): Void { this.manager.amazonSurvival.tpAwayFromHeroBool = false; }, 0, null);
                    }
                }
                var amazonSurvivalCx: Float = this.manager.amazonSurvival.cx;
                var amazonSurvivalCy: Float = this.manager.amazonSurvival.cy;
                var cx2: Float = this.cx;
                var cy2: Float = this.cy;
                if (Math.sqrt((amazonSurvivalCx - cx2) * (amazonSurvivalCx - cx2) + (amazonSurvivalCy - cy2) * (amazonSurvivalCy - cy2)) > 16.0) {
                    gc.cm.__add(function(): Void { this._level.viewport.goTo((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null); }, 0, null);
                } else {
                    gc.cm.__add(function() {
        var managerAmazonSurvival: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        var managerAmazonSurvival2: en.mob.AmazonSurvival = this.manager.amazonSurvival;
        this._level.viewport.goTo(((managerAmazonSurvival.cx + managerAmazonSurvival.xr) * 24.0 + (this.cx + this.xr) * 24.0) / 2.0, ((managerAmazonSurvival2.cy + managerAmazonSurvival2.yr) * 24.0 - managerAmazonSurvival2.hei * 0.5 + ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / 2.0, null);
    }, 0, null);
                }
            }
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void {
                }, 500, null);
            }
            gc.cm.__add(function(): Void {
            }, 1000, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.endBossFight(0.1); }, 0, null);
                gc.cm.__add(function(): Void { this.inFirstBossFight = false; }, 0, null);
                if (this.manager.amazonSurvival != null && this.manager.amazonSurvival.cd != null && this.manager.amazonSurvival.cd.has("behindDoor")) {
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.interruptSkills(); }, 0, null);
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.unlockAi(); }, 0, null);
                    gc.cm.__add(function() {
        var amazonSurvivalCd: tool.Cooldown = this.manager.amazonSurvival.cd;
        amazonSurvivalCd.unset("behindDoor");
    }, 0, null);
                    gc.cm.__add(function(): Void { this.manager.amazonSurvival.endBossFight(0.1); }, 0, null);
                }
            }
            gc.cm.__add(function(): Void { this.manager.fireScroll = false; }, 0, null);
            gc.cm.__add(function() {
        var cdInst: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var managerCd: tool.Cooldown = this.manager.cd;
        managerCd.setF("fireRestart", 3.0 * this.manager.cd.baseFps, false);
    }, 0, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.secondBossFightPotionTaken = true; }, 0, null);
            }
            gc.cm.__add(function(): Void {
            }, 500, null);
            if (this.inSecondBossFight) {
                gc.cm.__add(function(): Void { this.inSecondBossFight = false; }, 0, null);
            }
            gc.cm.__add(function(): Void { this._level.viewport.track(this._level.game.hero, null); }, 0, null);
            gc.cm.__add(function() {
        var viewport: Viewport = this._level.viewport;
        viewport.tw.createMs(viewport.zoom, 1.0, 500.0).update(viewport.updateSizes);
    }, 0, null);
            gc.cm.__add(function(): Void { this.tryToPreventDeathBool = false; }, 0, null);
            gc.cm.__add(function(): Void { this.unlockAi(); }, 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
            gc.cm.__add(function(): Void { this.endPotionAnim(); }, 0, null);
        } else {
            gc.cm.__add(function(): Void { this.startDeathAnim(); }, 0, null);
            gc.cm.__add(function(): Void { this.gravity = 0.065; }, 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.unset("stompAttack");
    }, 0, null);
            gc.cm.__add(function() {
        var arg0Cd: tool.Cooldown = this.cd;
        arg0Cd.unset("bumpDown");
    }, 0, null);
            if (this.manager.activeAmazon.length == 1) {
                gc.cm.__add(function(): Void {
                    this.spr.get_anim().play("death", null, null).onEnd(() -> gc.cm.signal("deathAnim")).stopOnLastFrame();
                }, 0, null);
                gc.cm.__add(function(): Void {
                }, 0, "deathAnim");
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.viewport.shakeS(0.1, 1.1, 3.0); }, 1600, null);
                }, 0, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt(hxd.Res.sfx.enm.stomp_floorbreak, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
                }, 0, null);
            } else {
                gc.cm.__add(function(): Void { this.checkForBossRushEnrage(); }, 0, null);
                gc.cm.__add(function(): Void { this.spr.get_anim().play("death", null, null).stopOnLastFrame(); }, 0, null);
                gc.cm.__add(function(): Void {
                }, 1300, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.viewport.shakeS(0.1, 1.1, 3.0); }, 1600, null);
                }, 0, null);
                gc.cm.__add(function(): Void {
                    gc.cm.__addParallel(function(): Void { this._level.lAudio.playEventAt(hxd.Res.sfx.enm.stomp_floorbreak, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); }, 1600, null);
                }, 0, null);
            }
            gc.cm.__add(function(): Void {
            }, 350, null);
            gc.cm.__add(function(): Void { this._level.lAudio.playEvent(hxd.Res.sfx.enm.enm_amazon_die, null, null, null); }, 0, null);
            gc.cm.__add(function(): Void { this.kill(); }, 0, null);
            gc.cm.__add(function(): Void { this._level.viewport.track(this._level.game.hero, null); }, 0, null);
            gc.cm.__add(function(): Void { this.tryToPreventDeathBool = false; }, 0, null);
            gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        }
        return false;
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.fx.heavyMobDeath(this, 6785688);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [5669022], 2.0, null, null, null, null, null, null);
        Boot.ME.slowMo(1.5, 0.35, true, false);
        if (this._level.game.hero != null) {
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd.setF("ViewportTrack", this._level.game.hero.cd.baseFps, false);
        }
    }

    public override function applyBossRushModifier(bossRushProps: Rows.BossRushBossesRowProps): Void {
        super.applyBossRushModifier(bossRushProps);
        super.setColorMap("ServanteB", "bossRushHard", null);
        if (bossRushProps.mul != null) {
            this.tacticBossRushModifiers.shootChargeMultiplier = cast(bossRushProps.mul, Float);
        }
        if (bossRushProps.delay != null) {
            this.tacticBossRushModifiers.shootChargeTriggerDelay = cast(bossRushProps.delay, Float);
        }
        if (bossRushProps.max != null) {
            this.tacticBossRushModifiers.airShootArrowCount = Std.int(cast(bossRushProps.max, Float));
        }
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.sbFx != null) {
            var sbFx: HSpriteBatch = this.sbFx;
            if (sbFx != null && sbFx.parent != null) {
                sbFx.parent.removeChild(sbFx);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.AmazonTactic.__eclids;
    }
}
