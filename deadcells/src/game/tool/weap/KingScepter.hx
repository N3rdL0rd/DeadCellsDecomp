// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager;
class KingScepter extends tool.Cooldown.Weapon {
    public var dashingF: Float;
    public var spinning: Bool;
    public var isFirstSpin: Bool;
    public var spinCount: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.reset();
        if (this.owner != null && this.owner.spr != null && this.owner.spr.get_anim() != null) {
            this.owner.spr.get_anim().registerStateAnim("AtkKingScepterSpin", 17, null, () -> this.spinning, true, null);
        }
        this.owner.heroSignals.dodgeSignal.add(this.onDodge, null, null, null);
        this.owner.heroSignals.touchSignal.add(this.onOwnerTouch, null, null, null);
        this.owner.heroSignals.touchGroundSignal.add(this.onOwnerTouchGround, null, null, null);
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(a, e);
    }

    public function onDodge(): Void {
        this.cancelAll();
    }

    public function cancelAll(): Void {
        if (this.spinning) {
            this.stopSpin();
        }
        this.reset();
    }

    public override function onExecute(): Bool {
        var cdInst: tool.Cooldown.CdInst;
        super.onExecute();
        this.reset();
        this.owner.dy = 0.0;
        this.owner.bdy = 0.0;
        var play2: AnimManager = this.owner.spr.get_anim().play("AtkKingScepterLoad", null, null);
        play2.play("AtkKingScepterImpact", 1, true);
        play2.onEnd(() -> this.owner.spr.get_anim().play("AtkKingScepterLoop", null, null).loop(null));
        this.owner.bump(this.owner.dir * (cast(super.get_curSkillInf().props.bump, Float) * 0.6), 0.0, null);
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var14: Float = Math.ffloor(0.5 * this.owner.cd.baseFps * 1000.0);
        var14 /= 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(69206016);
        if (get2 == null || var14 >= get2.frames || !false) {
            if (var14 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var14;
                } else {
                    cdInst = new tool.Cooldown.CdInst(69206016, var14);
                    ownerCd.fastCheck.set(69206016, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        this.owner.ignoreGround = null;
        this.owner.unlockControls();
        this.owner.lockControlsS(0.3);
        tool.OnionSkin.fromEntity(this.owner, null, 16777011, 1.0, 1.0, false);
        this.dashingF = (this.owner.moveBlocked() ? 0.0 : 10.5);
        this.owner._level.fx.dash(this.owner, this.owner.dir, 5202096);
        return false;
    }

    public function reset(): Void {
        this.dashingF = 0.0;
        this.spinning = false;
        this.skills[0].active = true;
        this.isFirstSpin = true;
        this.spinCount = 0;
    }

    public function push(e: Entity): Void {
        e.setAffectS(17, 3.0, 0.0, null);
        e.cancelVelocities();
        var ownerDir: Int = this.owner.dir;
        var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
        e.bump(ownerDir * propsBump * 0.1, 0.0, null);
    }

    public function jumpAndStartSpin(e: Entity): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var37: Float = Math.ffloor(0.5 * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(69206016);
        if (get2 == null || var37 >= get2.frames || !false) {
            if (var37 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    ownerCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    ownerCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var37;
                } else {
                    cdInst = new tool.Cooldown.CdInst(69206016, var37);
                    ownerCd.fastCheck.set(69206016, cdInst);
                    ownerCd.cdList.push(cdInst);
                }
            }
        }
        this.reset();
        this.owner.mainSkillsManager.cancelMainSkills(tool.mainSkills.Dodge);
        this.owner.mainSkillsManager.cancelMainSkills(tool.mainSkills.DiveAttack);
        this.skills[0].active = false;
        this.spinning = true;
        this.spinCount = Std.int(cast(this.itemInf.props.effectCharge, Float));
        this.owner.spr.get_anim().play("AtkKingScepterSpin", null, null).loop(null);
        this.owner.setAffectS(13, 10.0, 0.0, null);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var78: Float = Math.ffloor(10.0 * this.owner.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(1264582656);
        if (get3 == null || var78 >= get3.frames || !false) {
            if (var78 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    ownerCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    ownerCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var78;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1264582656, var78);
                    ownerCd2.fastCheck.set(1264582656, cdInst2);
                    ownerCd2.cdList.push(cdInst2);
                }
            }
        }
        this.onOwnerTouch(e);
    }

    public function stopSpin(): Void {
        this.owner.spr.get_anim().stopWithStateAnims();
        this.reset();
        this.owner.removeAllAffects(13);
        var ownerCd: tool.Cooldown = this.owner.cd;
        var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1264582656);
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
    }

    public function onOwnerTouchGround(): Void {
        if (this.spinning) {
            this.stopSpin();
        }
    }

    public function onOwnerTouch(e: Entity): Void {
        var var14: Bool;
        var var49: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var62: Bool;
        if (Std.is(e, en.Mob) && this.owner.isOpponent(e) && e._targetable && e.canBeHitBy(this.owner) && this.spinning && this.spinCount > 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var45: Int = 1308622848 | (e.__uid & 2097151);
            var var10: Float = 0.2 * this.owner.cd.baseFps;
            if (ownerCd.fastCheck.exists(var45)) {
                var14 = true;
            } else {
                var49 = Math.ffloor(var10 * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(var45);
                if (get2 == null || var49 >= get2.frames || !false) {
                    if (var49 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var49;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var45, var49);
                            ownerCd.fastCheck.set(var45, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
            var62 = !var14;
        } else {
            var62 = false;
        }
        if (var62) {
            super.playHitSfx(null, null, false, null, null);
            this.spinCount--;
            this.owner.dy = 0.0;
            this.owner.bdy = 0.0;
            var owner2: en.Hero = this.owner;
            owner2.dx *= 0.2;
            tool.OnionSkin.fromEntity(this.owner, null, 16777011, 1.0, 1.0, false);
            this.owner.bump(0.0, cast(this.itemInf.props.bump, Float), null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            if (this.isFirstSpin == false) {
                a.addTag(7);
            }
            a.setTag(2, this.isFirstSpin == false);
            tool.atk.AttackUtils.hit(a, e);
            this.isFirstSpin = false;
            if (this.spinCount <= 0) {
                this.stopSpin();
            }
        }
    }

    public function checkHit(e: Entity): Void {
        var var6: Bool;
        var var7: Float;
        var var78: Float;
        var var86: Float;
        var var92: Float;
        var var100: Float;
        var var23: Bool;
        var var20: LevelMap;
        var eCx: Int;
        var eCy: Int;
        var var142: Bool;
        var var151: Int;
        var var164: Int;
        var var173: Int;
        var var186: Int;
        var var187: Int;
        var var33: Int;
        var var34: Int;
        var var35: Int;
        var var189: LevelMap;
        var var26: LevelMap;
        var var41: Bool;
        var var275: LevelMap;
        var var277: Int;
        var var280: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var285: Int;
        var var291: LevelMap;
        var var39: LevelMap;
        var var48: Bool;
        var var382: LevelMap;
        var var384: Int;
        var var387: Int;
        var var49: Bool;
        var var392: SpotFlags;
        var var396: Int;
        var var401: Bool;
        var var404: Int;
        var var405: Int;
        var var407: Int;
        var var409: Int;
        var var410: Bool;
        var var411: Int;
        var var412: Int;
        var var413: Int;
        var var414: Int;
        var var416: Int;
        var var420: Int;
        var var53: Int;
        var var54: Int;
        var var421: Bool;
        var var56: Int;
        var var424: LevelMap;
        var wid2: Int;
        var var443: Bool;
        var wid3: Int;
        var var457: LevelMap;
        var var62: Bool;
        var var511: LevelMap;
        var var513: Int;
        var wid4: Int;
        var var516: Int;
        var var64: Bool;
        var var521: SpotFlags;
        var var525: Int;
        var var531: Int;
        var var537: Int;
        var var540: LevelMap;
        var wid5: Int;
        var var562: Bool;
        var wid6: Int;
        var var576: LevelMap;
        var var631: Bool;
        var var633: LevelMap;
        var var635: Int;
        var wid7: Int;
        var var638: Int;
        var var641: Bool;
        var var644: SpotFlags;
        var var648: Int;
        var var654: Int;
        var var658: Int;
        var var659: Int;
        var var660: Int;
        var var661: Int;
        var var65: ((Int, Int) -> Bool);
        var var665: Int;
        var var666: Int;
        var var668: Int;
        var var670: Int;
        var var671: Bool;
        var var672: Int;
        var var673: Int;
        var var674: Int;
        var var675: Int;
        var var679: Int;
        var var683: Int;
        var var684: Int;
        var var685: Int;
        var var686: Bool;
        var var689: Int;
        var var693: Int;
        var var699: Int;
        var var703: Int;
        var a: tool.atk.AttackData;
        var ownerCd: tool.Cooldown;
        var var714: Int;
        var var718: Float;
        var var720: Bool;
        var var725: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (e.canBeHitBy(this.owner)) {
            var owner2: en.Hero = this.owner;
            if (e == null) {
                var6 = false;
            } else {
                if (e == null) {
                    var7 = 99999.0;
                } else {
                    var78 = (owner2.cx + owner2.xr) * 24.0;
                    var86 = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
                    var92 = (e.cx + e.xr) * 24.0;
                    var100 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var7 = (var78 - var92) * (var78 - var92) + (var86 - var100) * (var86 - var100);
                }
                var6 = var7 <= (owner2.radius + e.radius) * (owner2.radius + e.radius);
            }
        } else {
            var6 = false;
        }
        if (var6) {
            var owner3: en.Hero = this.owner;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                if (owner3._level == null) {
                    var20 = null;
                } else {
                    var20 = owner3._level.map;
                }
                eCx = e.cx;
                eCy = e.cy;
                var23 = eCx < 0 || eCx >= var20.wid || eCy < 0 || eCy >= var20.hei || var20.collisions[eCx + eCy * var20.wid] & 1 != 0;
            }
            if (var23) {
                var142 = owner3.sightCheckCase(e.cx - 1, e.cy, false, null) || owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var151 = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                var164 = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                var173 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var186 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var187 = var151;
                    var33 = var164;
                    var34 = var173;
                    var35 = var186;
                    if (owner3._level == null) {
                        var189 = null;
                    } else {
                        var189 = owner3._level.map;
                    }
                    if (var151 >= 0 && var151 < var189.wid && var164 >= 0 && var164 < var189.hei) {
                        if (var151 < 0 || var151 >= var189.wid || var164 < 0 || var164 >= var189.hei || var189.collisions[var151 + var164 * var189.wid] & 1 != 0 && var189.collisions[var151 + var164 * var189.wid] & 4 == 0) {
                            if (false) {
                                if (owner3._level == null) {
                                    var26 = null;
                                } else {
                                    var26 = owner3._level.map;
                                }
                                if (var151 >= 0 && var151 < var26.wid && var164 >= 0 && var164 < var26.hei) {
                                    if (var26.collisions[var151 + var164 * var26.wid] & 8 != 0) {
                                        if (var151 < 0 || var151 >= var26.wid || var164 + 1 < 0 || var164 + 1 >= var26.hei || var26.collisions[var151 + (var164 + 1) * var26.wid] & 1 != 0) {
                                            var41 = var151 >= 0 && var151 < var26.wid && var164 - 1 >= 0 && var164 - 1 < var26.hei && var26.collisions[var151 + (var164 - 1) * var26.wid] & 512 != 0;
                                        } else {
                                            var41 = true;
                                        }
                                    } else {
                                        var41 = false;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = true;
                        }
                    } else {
                        if (false) {
                            if (owner3._level == null) {
                                var26 = null;
                            } else {
                                var26 = owner3._level.map;
                            }
                            if (var151 >= 0 && var151 < var26.wid && var164 >= 0 && var164 < var26.hei) {
                                if (var26.collisions[var151 + var164 * var26.wid] & 8 != 0) {
                                    if (var151 < 0 || var151 >= var26.wid || var164 + 1 < 0 || var164 + 1 >= var26.hei || var26.collisions[var151 + (var164 + 1) * var26.wid] & 1 != 0) {
                                        var41 = var151 >= 0 && var151 < var26.wid && var164 - 1 >= 0 && var164 - 1 < var26.hei && var26.collisions[var151 + (var164 - 1) * var26.wid] & 512 != 0;
                                    } else {
                                        var41 = true;
                                    }
                                } else {
                                    var41 = false;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    }
                    if (!var41) {
                        if (owner3._level == null) {
                            var275 = null;
                        } else {
                            var275 = owner3._level.map;
                        }
                        var277 = cast(null, Int);
                        var280 = var151 + var164 * var275.wid;
                        if (var280 >= var275.fastSpots.length) {
                            var44 = false;
                        } else {
                            var45 = var275.fastSpots[var280];
                            if (var45 != null) {
                                if (var277 > 31) {
                                    var285 = var45.high;
                                } else {
                                    var285 = var45.low;
                                }
                                var44 = var285 & 1 << var277 != 0;
                            } else {
                                var44 = false;
                            }
                        }
                    } else {
                        var44 = true;
                    }
                    if (var44) {
                        if (owner3._level == null) {
                            var291 = null;
                        } else {
                            var291 = owner3._level.map;
                        }
                        if (var173 >= 0 && var173 < var291.wid && var186 >= 0 && var186 < var291.hei) {
                            if (var173 < 0 || var173 >= var291.wid || var186 < 0 || var186 >= var291.hei || var291.collisions[var173 + var186 * var291.wid] & 1 != 0 && var291.collisions[var173 + var186 * var291.wid] & 4 == 0) {
                                if (false) {
                                    if (owner3._level == null) {
                                        var39 = null;
                                    } else {
                                        var39 = owner3._level.map;
                                    }
                                    if (var173 >= 0 && var173 < var39.wid && var186 >= 0 && var186 < var39.hei) {
                                        if (var39.collisions[var173 + var186 * var39.wid] & 8 != 0) {
                                            if (var173 < 0 || var173 >= var39.wid || var186 + 1 < 0 || var186 + 1 >= var39.hei || var39.collisions[var173 + (var186 + 1) * var39.wid] & 1 != 0) {
                                                var48 = var173 >= 0 && var173 < var39.wid && var186 - 1 >= 0 && var186 - 1 < var39.hei && var39.collisions[var173 + (var186 - 1) * var39.wid] & 512 != 0;
                                            } else {
                                                var48 = true;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = true;
                            }
                        } else {
                            if (false) {
                                if (owner3._level == null) {
                                    var39 = null;
                                } else {
                                    var39 = owner3._level.map;
                                }
                                if (var173 >= 0 && var173 < var39.wid && var186 >= 0 && var186 < var39.hei) {
                                    if (var39.collisions[var173 + var186 * var39.wid] & 8 != 0) {
                                        if (var173 < 0 || var173 >= var39.wid || var186 + 1 < 0 || var186 + 1 >= var39.hei || var39.collisions[var173 + (var186 + 1) * var39.wid] & 1 != 0) {
                                            var48 = var173 >= 0 && var173 < var39.wid && var186 - 1 >= 0 && var186 - 1 < var39.hei && var39.collisions[var173 + (var186 - 1) * var39.wid] & 512 != 0;
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                } else {
                                    var48 = false;
                                }
                            } else {
                                var48 = false;
                            }
                        }
                        if (!var48) {
                            if (owner3._level == null) {
                                var382 = null;
                            } else {
                                var382 = owner3._level.map;
                            }
                            var384 = cast(null, Int);
                            var387 = var173 + var186 * var382.wid;
                            if (var387 >= var382.fastSpots.length) {
                                var49 = false;
                            } else {
                                var392 = var382.fastSpots[var387];
                                if (var392 != null) {
                                    if (var384 > 31) {
                                        var396 = var392.high;
                                    } else {
                                        var396 = var392.low;
                                    }
                                    var49 = var396 & 1 << var384 != 0;
                                } else {
                                    var49 = false;
                                }
                            }
                        } else {
                            var49 = true;
                        }
                        var401 = !var49;
                    } else {
                        var401 = true;
                    }
                    if (var401) {
                        var142 = false;
                    } else {
                        var404 = var186 - var164;
                        var405 = var173 - var151;
                        var407 = (var404 < 0 ? -var404 : var404);
                        var409 = (var405 < 0 ? -var405 : var405);
                        var410 = var407 > var409;
                        if (var407 > var409) {
                            var187 = var164;
                            var33 = var151;
                            var34 = var186;
                            var35 = var173;
                        }
                        if (var34 < var187) {
                            var411 = var187;
                            var187 = var34;
                            var34 = var411;
                            var412 = var33;
                            var33 = var35;
                            var35 = var412;
                        }
                        var413 = var34 - var187;
                        var414 = var35 - var33;
                        var416 = Math.floor((var35 - var33 < 0 ? -var414 : var414));
                        var420 = Math.floor(var413 / 2.0);
                        var53 = var33;
                        var54 = (var33 < var35 ? 1 : -1);
                        var421 = true;
                        if (var410) {
                            var56 = var34 + 1;
                            for (var422 in var187...var56) {
                                if (owner3._level == null) {
                                    var424 = null;
                                } else {
                                    var424 = owner3._level.map;
                                }
                                if (var53 >= 0 && var53 < var424.wid && var422 >= 0 && var422 < var424.hei) {
                                    if (var53 >= 0 && var53 < var424.wid && var422 >= 0 && var422 < var424.hei) {
                                        wid2 = var424.wid;
                                        var443 = var424.collisions[var53 + var422 * var424.wid] & 1 != 0;
                                    } else {
                                        var443 = true;
                                    }
                                    if (var443) {
                                        wid3 = var424.wid;
                                        if (var424.collisions[var53 + var422 * var424.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner3._level == null) {
                                                    var457 = null;
                                                } else {
                                                    var457 = owner3._level.map;
                                                }
                                                if (var53 >= 0 && var53 < var457.wid && var422 >= 0 && var422 < var457.hei) {
                                                    if (var457.collisions[var53 + var422 * var457.wid] & 8 != 0) {
                                                        if (var53 < 0 || var53 >= var457.wid || var422 + 1 < 0 || var422 + 1 >= var457.hei || var457.collisions[var53 + (var422 + 1) * var457.wid] & 1 != 0) {
                                                            var62 = var53 >= 0 && var53 < var457.wid && var422 - 1 >= 0 && var422 - 1 < var457.hei && var457.collisions[var53 + (var422 - 1) * var457.wid] & 512 != 0;
                                                        } else {
                                                            var62 = true;
                                                        }
                                                    } else {
                                                        var62 = false;
                                                    }
                                                } else {
                                                    var62 = false;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = true;
                                        }
                                    } else {
                                        var62 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var457 = null;
                                        } else {
                                            var457 = owner3._level.map;
                                        }
                                        if (var53 >= 0 && var53 < var457.wid && var422 >= 0 && var422 < var457.hei) {
                                            if (var457.collisions[var53 + var422 * var457.wid] & 8 != 0) {
                                                if (var53 < 0 || var53 >= var457.wid || var422 + 1 < 0 || var422 + 1 >= var457.hei || var457.collisions[var53 + (var422 + 1) * var457.wid] & 1 != 0) {
                                                    var62 = var53 >= 0 && var53 < var457.wid && var422 - 1 >= 0 && var422 - 1 < var457.hei && var457.collisions[var53 + (var422 - 1) * var457.wid] & 512 != 0;
                                                } else {
                                                    var62 = true;
                                                }
                                            } else {
                                                var62 = false;
                                            }
                                        } else {
                                            var62 = false;
                                        }
                                    } else {
                                        var62 = false;
                                    }
                                }
                                if (!var62) {
                                    if (owner3._level == null) {
                                        var511 = null;
                                    } else {
                                        var511 = owner3._level.map;
                                    }
                                    var513 = cast(null, Int);
                                    wid4 = var511.wid;
                                    var516 = var53 + var422 * var511.wid;
                                    if (var516 >= var511.fastSpots.length) {
                                        var64 = false;
                                    } else {
                                        var521 = var511.fastSpots[var516];
                                        if (var521 != null) {
                                            if (var513 > 31) {
                                                var525 = var521.high;
                                            } else {
                                                var525 = var521.low;
                                            }
                                            var64 = var525 & 1 << var513 != 0;
                                        } else {
                                            var64 = false;
                                        }
                                    }
                                } else {
                                    var64 = true;
                                }
                                if (!var64) {
                                    var421 = false;
                                    break;
                                }
                                var531 = var420 - var416;
                                var420 = var531;
                                if (var531 < 0) {
                                    var53 += var54;
                                    var420 += var413;
                                }
                            }
                        } else {
                            var537 = var34 + 1;
                            for (var538 in var187...var537) {
                                if (owner3._level == null) {
                                    var540 = null;
                                } else {
                                    var540 = owner3._level.map;
                                }
                                if (var538 >= 0 && var538 < var540.wid && var53 >= 0 && var53 < var540.hei) {
                                    if (var538 >= 0 && var538 < var540.wid && var53 >= 0 && var53 < var540.hei) {
                                        wid5 = var540.wid;
                                        var562 = var540.collisions[var538 + var53 * var540.wid] & 1 != 0;
                                    } else {
                                        var562 = true;
                                    }
                                    if (var562) {
                                        wid6 = var540.wid;
                                        if (var540.collisions[var538 + var53 * var540.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner3._level == null) {
                                                    var576 = null;
                                                } else {
                                                    var576 = owner3._level.map;
                                                }
                                                if (var538 >= 0 && var538 < var576.wid && var53 >= 0 && var53 < var576.hei) {
                                                    if (var576.collisions[var538 + var53 * var576.wid] & 8 != 0) {
                                                        if (var538 < 0 || var538 >= var576.wid || var53 + 1 < 0 || var53 + 1 >= var576.hei || var576.collisions[var538 + (var53 + 1) * var576.wid] & 1 != 0) {
                                                            var631 = var538 >= 0 && var538 < var576.wid && var53 - 1 >= 0 && var53 - 1 < var576.hei && var576.collisions[var538 + (var53 - 1) * var576.wid] & 512 != 0;
                                                        } else {
                                                            var631 = true;
                                                        }
                                                    } else {
                                                        var631 = false;
                                                    }
                                                } else {
                                                    var631 = false;
                                                }
                                            } else {
                                                var631 = false;
                                            }
                                        } else {
                                            var631 = true;
                                        }
                                    } else {
                                        var631 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner3._level == null) {
                                            var576 = null;
                                        } else {
                                            var576 = owner3._level.map;
                                        }
                                        if (var538 >= 0 && var538 < var576.wid && var53 >= 0 && var53 < var576.hei) {
                                            if (var576.collisions[var538 + var53 * var576.wid] & 8 != 0) {
                                                if (var538 < 0 || var538 >= var576.wid || var53 + 1 < 0 || var53 + 1 >= var576.hei || var576.collisions[var538 + (var53 + 1) * var576.wid] & 1 != 0) {
                                                    var631 = var538 >= 0 && var538 < var576.wid && var53 - 1 >= 0 && var53 - 1 < var576.hei && var576.collisions[var538 + (var53 - 1) * var576.wid] & 512 != 0;
                                                } else {
                                                    var631 = true;
                                                }
                                            } else {
                                                var631 = false;
                                            }
                                        } else {
                                            var631 = false;
                                        }
                                    } else {
                                        var631 = false;
                                    }
                                }
                                if (!var631) {
                                    if (owner3._level == null) {
                                        var633 = null;
                                    } else {
                                        var633 = owner3._level.map;
                                    }
                                    var635 = cast(null, Int);
                                    wid7 = var633.wid;
                                    var638 = var538 + var53 * var633.wid;
                                    if (var638 >= var633.fastSpots.length) {
                                        var641 = false;
                                    } else {
                                        var644 = var633.fastSpots[var638];
                                        if (var644 != null) {
                                            if (var635 > 31) {
                                                var648 = var644.high;
                                            } else {
                                                var648 = var644.low;
                                            }
                                            var641 = var648 & 1 << var635 != 0;
                                        } else {
                                            var641 = false;
                                        }
                                    }
                                } else {
                                    var641 = true;
                                }
                                if (!var641) {
                                    var421 = false;
                                    break;
                                }
                                var654 = var420 - var416;
                                var420 = var654;
                                if (var654 < 0) {
                                    var53 += var54;
                                    var420 += var413;
                                }
                            }
                        }
                        var142 = var421;
                    }
                } else {
                    var658 = var151;
                    var659 = var164;
                    var660 = var173;
                    var661 = var186;
                    if (false) {
                        var65 = owner3.isPositionEmptyWithoutOneWay;
                    } else {
                        var65 = owner3.isPositionEmpty;
                    }
                    if (var65(var151, var164) && var65(var173, var186)) {
                        var665 = var186 - var164;
                        var666 = var173 - var151;
                        var668 = (var665 < 0 ? -var665 : var665);
                        var670 = (var666 < 0 ? -var666 : var666);
                        var671 = var668 > var670;
                        if (var668 > var670) {
                            var658 = var164;
                            var659 = var151;
                            var660 = var186;
                            var661 = var173;
                        }
                        if (var660 < var658) {
                            var672 = var658;
                            var658 = var660;
                            var660 = var672;
                            var673 = var659;
                            var659 = var661;
                            var661 = var673;
                        }
                        var674 = var660 - var658;
                        var675 = var661 - var659;
                        var679 = Math.floor((var661 - var659 < 0 ? -var675 : var675));
                        var683 = Math.floor(var674 / 2.0);
                        var684 = var659;
                        var685 = (var659 < var661 ? 1 : -1);
                        var686 = true;
                        if (var671) {
                            var689 = var660 + 1;
                            for (var690 in var658...var689) {
                                if (!var65(var684, var690)) {
                                    var686 = false;
                                    break;
                                }
                                var693 = var683 - var679;
                                var683 = var693;
                                if (var693 < 0) {
                                    var684 += var685;
                                    var683 += var674;
                                }
                            }
                        } else {
                            var699 = var660 + 1;
                            for (var700 in var658...var699) {
                                if (!var65(var700, var684)) {
                                    var686 = false;
                                    break;
                                }
                                var703 = var683 - var679;
                                var683 = var703;
                                if (var703 < 0) {
                                    var684 += var685;
                                    var683 += var674;
                                }
                            }
                        }
                        var142 = var686;
                    } else {
                        var142 = false;
                    }
                }
            }
        } else {
            var142 = false;
        }
        if (var142) {
            this.push(e);
            if (Std.is(e, en.Interactive)) {
                a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                tool.atk.AttackUtils.hit(a, e);
            } else {
                ownerCd = this.owner.cd;
                var714 = 1371537408 | (e.__uid & 2097151);
                var718 = 0.2 * this.owner.cd.baseFps;
                if (ownerCd.fastCheck.exists(var714)) {
                    var720 = true;
                } else {
                    var725 = Math.ffloor(var718 * 1000.0) / 1000.0;
                    get2 = ownerCd.fastCheck.get(var714);
                    if (get2 == null || var725 >= get2.frames || !false) {
                        if (var725 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                ownerCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                ownerCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var725;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var714, var725);
                                ownerCd.fastCheck.set(var714, cdInst);
                                ownerCd.cdList.push(cdInst);
                            }
                        }
                    }
                    var720 = false;
                }
                if (!var720) {
                    this.jumpAndStartSpin(e);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var17: Bool;
        var var58: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var74: Bool;
        var e: tool.Team.TeamIterator;
        var var93: tool.Team;
        var e1: Entity;
        super.fixedUpdate();
        if (pr.Game.ME != null && pr.Game.ME.hasCinematic()) {
            this.cancelAll();
        }
        if (this.owner.cd.fastCheck.exists(1373634560) || this.owner.moveBlocked()) {
            this.cancelAll();
        }
        if (this.spinning) {
            this.owner.setAffectS(63, 0.5, 0.0, null);
            var owner2: en.Hero = this.owner;
            owner2.dy *= cast(this.itemInf.props.speed, Float);
        }
        if (this.spinning) {
            var cd2: tool.Cooldown = this.cd;
            var var9: Float = cast(this.itemInf.props.tick, Float) * this.cd.baseFps;
            if (cd2.fastCheck.exists(1375731712)) {
                var17 = true;
            } else {
                var58 = Math.ffloor(var9 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1375731712);
                if (get2 == null || var58 >= get2.frames || !false) {
                    if (var58 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var58;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1375731712, var58);
                            cd2.fastCheck.set(1375731712, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var17 = false;
            }
            var74 = !var17;
        } else {
            var74 = false;
        }
        if (var74) {
            if (this.item.hasAffix("SpinToWin")) {
                this.owner.setAffectS(5, cast(this.itemInf.props.tick, Float) * 2.0, 0.0, null);
            }
            this.owner._level.fx.playWeaponFx(this.owner, "fxKingScepterSpin", cast 1, null, null, null);
        }
        if (this.dashingF > 0.0) {
            var owner3: en.Hero = this.owner;
            if (owner3._team == null) {
                e = null;
            } else {
                var93 = owner3._team;
                e = var93.opponentsIterator.reset(var93);
            }
            while (e.hasNext()) {
                e1 = e.next();
                this.checkHit(e1);
            }
            this.dashingF -= 1.0;
            if (this.dashingF <= 0.0) {
                this.dashingF = 0.0;
                if (!this.owner.isChargingSkill() && this.spinning == false) {
                    this.owner.spr.get_anim().stopWithStateAnims();
                }
            }
        }
    }

    public override function dispose(): Void {
        if (this.owner != null && this.owner.spr != null && this.owner.spr.get_anim() != null) {
            this.owner.spr.get_anim().removeStateAnim("AtkKingScepterSpin", 17);
        }
        super.dispose();
        this.owner.heroSignals.dodgeSignal.remove(this.onDodge);
        this.owner.heroSignals.touchSignal.remove(this.onOwnerTouch);
        this.owner.heroSignals.touchGroundSignal.remove(this.onOwnerTouchGround);
    }
}
