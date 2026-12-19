// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.GamePad;
import libs.heaps.slib.AnimManager;
class PureNail extends tool.Cooldown.Weapon {
    public var currentNailAttackType: tool.weap.PureNailAttackType;
    public var anyRecoilHit: Bool;
    public var hitObjectSounds: Array<hxd.res.Sound>;
    public var jumpStreakCount: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.jumpStreakCount = 0;
        super(o, i);
        this.hitObjectSounds = (cast hl.types.ArrayBase.allocI32(new hl.Bytes(0), 0) : Array<hxd.res.Sound>);
        for (cinf in this.wInfos.strikeChain) {
            this.hitObjectSounds.push(hxd.Res.load(cinf.props.hitFx).toSound());
        }
        for (s in this.skills) {
            s.dynOnCharging = function(_arg): Void { this.owner.cancelSkillControlLock(); };
            s.lockControlsAfterUseS = 0.0;
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var anyHit: Bool = false;
        this.anyRecoilHit = false;
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var32: tool.Team = owner2._team;
            e = var32.opponentsIterator.reset(var32);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (this.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        if (!this.anyRecoilHit) {
            this.checkLevelTrapsHit();
        }
        if (!this.anyRecoilHit) {
            this.checkLevelCollisionsHit();
        }
        if (this.anyRecoilHit) {
            var var41: Int = Type.enumIndex(this.currentNailAttackType);
            var owner3: en.Hero;
            var ownerDir: Int;
            var propsThreshold: Float;
            var ownerDy: Float;
            var ownerBdy: Float;
            switch (var41) {
                case 0:
                    owner3 = this.owner;
                    ownerDir = this.owner.dir;
                    propsThreshold = cast(super.get_curSkillInf().props.threshold, Float);
                    owner3.bump(-ownerDir * propsThreshold, 0.0, null);
                case 1:
                    ownerDy = this.owner.dy;
                    if (ownerDy < 0.0) {
                        var owner4: en.Hero;
                        owner4 = this.owner;
                        owner4.dy *= 0.01;
                    }
                    ownerBdy = this.owner.bdy;
                    if (ownerBdy < 0.0) {
                        var owner5: en.Hero;
                        owner5 = this.owner;
                        owner5.bdy *= 0.01;
                    }
                    this.owner.bump(0.0, cast(super.get_curSkillInf().props.threshold, Float), null);
                case 2:
                    this.owner.dy = 0.0;
                    this.owner.bdy = 0.0;
                    this.owner.bump(0.0, -cast(super.get_curSkillInf().props.threshold, Float), null);
            }
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        ownerCd._setF(1421869056, super.get_curSkillInf().lockCtrlAfter * ownerCd2.baseFps, false);
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, super.get_curSkillInf().canCrit);
        var propsFullCharge: Float = cast(super.get_curSkillInf().props.fullCharge, Float);
        if (propsFullCharge > 0.0) {
            atk.addTag(7);
        }
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.hitResult != HitResult.Miss) {
            this.anyRecoilHit = true;
            if (this.currentNailAttackType != null) {
                var var24: Int;
                var24 = Type.enumIndex(this.currentNailAttackType);
                var ownerDir: Int;
                var propsBump: Float;
                switch (var24) {
                    case 0:
                        ownerDir = this.owner.dir;
                        propsBump = cast(super.get_curSkillInf().props.bump, Float);
                        e.bump(ownerDir * propsBump, 0.0, null);
                    case 1:
                        e.bump(0.0, -cast(super.get_curSkillInf().props.bump, Float), null);
                    case 2:
                        this.jumpStreakCount++;
                        this.checkFriendSkinUnlock();
                        e.bump(0.0, cast(super.get_curSkillInf().props.bump, Float), null);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var20: Bool;
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            if (owner2._level != null) {
                var var4: LevelMap;
                if (owner2._level == null) {
                    var4 = null;
                } else {
                    var4 = owner2._level.map;
                }
                if (var4 != null) {
                    var var27: LevelMap;
                    if (owner2._level == null) {
                        var27 = null;
                    } else {
                        var27 = owner2._level.map;
                    }
                    var cx2: Int;
                    cx2 = owner2.cx;
                    var var29: Int;
                    var29 = owner2.cy + 1;
                    var var52: LevelMap;
                    var var54: Int;
                    var var55: Int;
                    if (cx2 < 0 || cx2 >= var27.wid || var29 < 0 || var29 >= var27.hei || var27.collisions[cx2 + var29 * var27.wid] & 1 != 0) {
                        var yr2: Float;
                        yr2 = owner2.yr;
                        var var10: LevelMap;
                        if (owner2._level == null) {
                            var10 = null;
                        } else {
                            var10 = owner2._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var10.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                        if (yr2 >= groundYr && owner2.dy == 0.0) {
                            var20 = true;
                        } else {
                            if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    var52 = null;
                                } else {
                                    var52 = owner2._level.map;
                                }
                                var54 = owner2.cx;
                                var55 = owner2.cy;
                                var20 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
                            } else {
                                var20 = false;
                            }
                        }
                    } else {
                        if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                            if (owner2._level == null) {
                                var52 = null;
                            } else {
                                var52 = owner2._level.map;
                            }
                            var54 = owner2.cx;
                            var55 = owner2.cy;
                            var20 = var54 >= 0 && var54 < var52.wid && var55 >= 0 && var55 < var52.hei && var52.collisions[var54 + var55 * var52.wid] & 512 != 0;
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
        } else {
            var20 = false;
        }
        if (var20) {
            this.jumpStreakCount = 0;
        }
    }

    public function checkLevelTrapsHit(): Void {
        var area: tool.Area;
        if (this.areas != null) {
            area = this.areas[super.get_cycle()];
        } else {
            area = null;
        }
        for (e in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 41441) : Array<en.LevelTrap>)) {
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf = super.get_curSkillInf();
            var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props2 = curSkillInf.props;
            var throughOneWays: Bool;
            throughOneWays = cast(curSkillInf.props.limit, Float) > 0.0;
            var var95: Bool;
            if (!this.destroyed) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var95 = owner2.life > 0 && !owner2.destroyed;
            } else {
                var95 = false;
            }
            var var99: Bool;
            if (var95 && area != null) {
                if (e.life > 0 && !e.destroyed) {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            var var102: Float;
                            if (area.relativeTo == null) {
                                var102 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                var cx2: Int;
                                cx2 = areaRelativeTo2.cx;
                                var cx3: Float;
                                cx3 = areaRelativeTo2.cx;
                                var xr2: Float;
                                xr2 = areaRelativeTo2.xr;
                                var var108: Float;
                                var108 = (cx3 + areaRelativeTo2.xr) * 24.0;
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                var102 = var108 + area.x * area.relativeTo.dir;
                            }
                            var eCx: Int;
                            eCx = e.cx;
                            var eCx2: Float;
                            eCx2 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var117: Float;
                            var117 = (eCx2 + e.xr) * 24.0;
                            var eRadius: Float;
                            eRadius = e.radius;
                            var var119: Float;
                            var119 = var117 - e.radius;
                            var areaWidPx: Float;
                            areaWidPx = area.widPx;
                            var var28: Bool;
                            if (var102 >= var119 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var130: Float;
                                if (area.relativeTo == null) {
                                    var130 = area.x;
                                } else {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    var cx4: Int;
                                    cx4 = areaRelativeTo3.cx;
                                    var cx5: Float;
                                    cx5 = areaRelativeTo3.cx;
                                    var xr3: Float;
                                    xr3 = areaRelativeTo3.xr;
                                    var var137: Float;
                                    var137 = (cx5 + areaRelativeTo3.xr) * 24.0;
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    var130 = var137 + area.x * area.relativeTo.dir;
                                }
                                var eCx3: Int;
                                eCx3 = e.cx;
                                var eCx4: Float;
                                eCx4 = e.cx;
                                var eXr2: Float;
                                eXr2 = e.xr;
                                var var148: Float;
                                var148 = (eCx4 + e.xr) * 24.0;
                                var eRadius2: Float;
                                eRadius2 = e.radius;
                                var var150: Float;
                                var150 = var148 + e.radius;
                                var areaWidPx2: Float;
                                areaWidPx2 = area.widPx;
                                var28 = var130 < var150 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var28 = false;
                            }
                            var var30: Bool;
                            if (var28) {
                                var var161: Float;
                                if (area.relativeTo == null) {
                                    var161 = area.y;
                                } else {
                                    var areaRelativeTo5: Entity;
                                    areaRelativeTo5 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo6: Entity;
                                        areaRelativeTo6 = area.relativeTo;
                                        var cy2: Int;
                                        cy2 = areaRelativeTo6.cy;
                                        var cy3: Float;
                                        cy3 = areaRelativeTo6.cy;
                                        var yr2: Float;
                                        yr2 = areaRelativeTo6.yr;
                                        var var176: Float;
                                        var176 = (cy3 + areaRelativeTo6.yr) * 24.0;
                                        var areaRelativeTo7: Entity;
                                        areaRelativeTo7 = area.relativeTo;
                                        var161 = var176 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo8: Entity;
                                        areaRelativeTo8 = area.relativeTo;
                                        var cy4: Int;
                                        cy4 = areaRelativeTo8.cy;
                                        var cy5: Float;
                                        cy5 = areaRelativeTo8.cy;
                                        var yr3: Float;
                                        yr3 = areaRelativeTo8.yr;
                                        var var189: Float;
                                        var189 = (cy5 + areaRelativeTo8.yr) * 24.0;
                                        var hei2: Float;
                                        hei2 = areaRelativeTo8.hei;
                                        var161 = var189 - areaRelativeTo8.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy: Int;
                                eCy = e.cy;
                                var eCy2: Float;
                                eCy2 = e.cy;
                                var eYr: Float;
                                eYr = e.yr;
                                var var200: Float;
                                var200 = (eCy2 + e.yr) * 24.0;
                                var eHei: Float;
                                eHei = e.hei;
                                var var204: Float;
                                var204 = var200 - e.hei * 0.5;
                                var eHei2: Float;
                                eHei2 = e.hei;
                                var var208: Float;
                                var208 = var204 - e.hei * 0.5;
                                var areaWidPx3: Float;
                                areaWidPx3 = area.widPx;
                                var30 = var161 >= var208 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var30 = false;
                            }
                            if (var30) {
                                var var220: Float;
                                if (area.relativeTo == null) {
                                    var220 = area.y;
                                } else {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo10: Entity;
                                        areaRelativeTo10 = area.relativeTo;
                                        var cy6: Int;
                                        cy6 = areaRelativeTo10.cy;
                                        var cy7: Float;
                                        cy7 = areaRelativeTo10.cy;
                                        var yr4: Float;
                                        yr4 = areaRelativeTo10.yr;
                                        var var236: Float;
                                        var236 = (cy7 + areaRelativeTo10.yr) * 24.0;
                                        var areaRelativeTo11: Entity;
                                        areaRelativeTo11 = area.relativeTo;
                                        var220 = var236 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo12: Entity;
                                        areaRelativeTo12 = area.relativeTo;
                                        var cy8: Int;
                                        cy8 = areaRelativeTo12.cy;
                                        var cy9: Float;
                                        cy9 = areaRelativeTo12.cy;
                                        var yr5: Float;
                                        yr5 = areaRelativeTo12.yr;
                                        var var249: Float;
                                        var249 = (cy9 + areaRelativeTo12.yr) * 24.0;
                                        var hei3: Float;
                                        hei3 = areaRelativeTo12.hei;
                                        var220 = var249 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy3: Int;
                                eCy3 = e.cy;
                                var eCy4: Float;
                                eCy4 = e.cy;
                                var eYr2: Float;
                                eYr2 = e.yr;
                                var var260: Float;
                                var260 = (eCy4 + e.yr) * 24.0;
                                var eHei3: Float;
                                eHei3 = e.hei;
                                var var264: Float;
                                var264 = var260 - e.hei * 0.5;
                                var eHei4: Float;
                                eHei4 = e.hei;
                                var var268: Float;
                                var268 = var264 + e.hei * 0.5;
                                var areaWidPx4: Float;
                                areaWidPx4 = area.widPx;
                                var99 = var220 < var268 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var99 = false;
                            }
                        } else {
                            var var282: Float;
                            if (area.relativeTo == null) {
                                var282 = area.x;
                            } else {
                                var areaRelativeTo13: Entity;
                                areaRelativeTo13 = area.relativeTo;
                                var cx6: Int;
                                cx6 = areaRelativeTo13.cx;
                                var cx7: Float;
                                cx7 = areaRelativeTo13.cx;
                                var xr4: Float;
                                xr4 = areaRelativeTo13.xr;
                                var var289: Float;
                                var289 = (cx7 + areaRelativeTo13.xr) * 24.0;
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                var282 = var289 + area.x * area.relativeTo.dir;
                            }
                            var eCx5: Int;
                            eCx5 = e.cx;
                            var eCx6: Float;
                            eCx6 = e.cx;
                            var eXr3: Float;
                            eXr3 = e.xr;
                            var var300: Float;
                            var300 = (eCx6 + e.xr) * 24.0;
                            var eRadius3: Float;
                            eRadius3 = e.radius;
                            var var302: Float;
                            var302 = var300 - e.radius;
                            var areaWidPx5: Float;
                            areaWidPx5 = area.widPx;
                            var var333: Bool;
                            if (var282 >= var302 - area.widPx * 0.5) {
                                var var308: Float;
                                if (area.relativeTo == null) {
                                    var308 = area.x;
                                } else {
                                    var areaRelativeTo15: Entity;
                                    areaRelativeTo15 = area.relativeTo;
                                    var cx8: Int;
                                    cx8 = areaRelativeTo15.cx;
                                    var cx9: Float;
                                    cx9 = areaRelativeTo15.cx;
                                    var xr5: Float;
                                    xr5 = areaRelativeTo15.xr;
                                    var var315: Float;
                                    var315 = (cx9 + areaRelativeTo15.xr) * 24.0;
                                    var areaRelativeTo16: Entity;
                                    areaRelativeTo16 = area.relativeTo;
                                    var308 = var315 + area.x * area.relativeTo.dir;
                                }
                                var eCx7: Int;
                                eCx7 = e.cx;
                                var eCx8: Float;
                                eCx8 = e.cx;
                                var eXr4: Float;
                                eXr4 = e.xr;
                                var var326: Float;
                                var326 = (eCx8 + e.xr) * 24.0;
                                var eRadius4: Float;
                                eRadius4 = e.radius;
                                var var328: Float;
                                var328 = var326 + e.radius;
                                var areaWidPx6: Float;
                                areaWidPx6 = area.widPx;
                                var333 = var308 < var328 + area.widPx * 0.5;
                            } else {
                                var333 = false;
                            }
                            var var388: Bool;
                            if (var333) {
                                var var335: Float;
                                if (area.relativeTo == null) {
                                    var335 = area.y;
                                } else {
                                    var areaRelativeTo17: Entity;
                                    areaRelativeTo17 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo18: Entity;
                                        areaRelativeTo18 = area.relativeTo;
                                        var cy10: Int;
                                        cy10 = areaRelativeTo18.cy;
                                        var cy11: Float;
                                        cy11 = areaRelativeTo18.cy;
                                        var yr6: Float;
                                        yr6 = areaRelativeTo18.yr;
                                        var var351: Float;
                                        var351 = (cy11 + areaRelativeTo18.yr) * 24.0;
                                        var areaRelativeTo19: Entity;
                                        areaRelativeTo19 = area.relativeTo;
                                        var335 = var351 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo20: Entity;
                                        areaRelativeTo20 = area.relativeTo;
                                        var cy12: Int;
                                        cy12 = areaRelativeTo20.cy;
                                        var cy13: Float;
                                        cy13 = areaRelativeTo20.cy;
                                        var yr7: Float;
                                        yr7 = areaRelativeTo20.yr;
                                        var var364: Float;
                                        var364 = (cy13 + areaRelativeTo20.yr) * 24.0;
                                        var hei4: Float;
                                        hei4 = areaRelativeTo20.hei;
                                        var335 = var364 - areaRelativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy5: Int;
                                eCy5 = e.cy;
                                var eCy6: Float;
                                eCy6 = e.cy;
                                var eYr3: Float;
                                eYr3 = e.yr;
                                var var375: Float;
                                var375 = (eCy6 + e.yr) * 24.0;
                                var eHei5: Float;
                                eHei5 = e.hei;
                                var var379: Float;
                                var379 = var375 - e.hei * 0.5;
                                var eHei6: Float;
                                eHei6 = e.hei;
                                var var383: Float;
                                var383 = var379 - e.hei * 0.5;
                                var areaHeiPx: Float;
                                areaHeiPx = area.heiPx;
                                var388 = var335 >= var383 - area.heiPx * 0.5;
                            } else {
                                var388 = false;
                            }
                            if (var388) {
                                var var390: Float;
                                if (area.relativeTo == null) {
                                    var390 = area.y;
                                } else {
                                    var areaRelativeTo21: Entity;
                                    areaRelativeTo21 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo22: Entity;
                                        areaRelativeTo22 = area.relativeTo;
                                        var cy14: Int;
                                        cy14 = areaRelativeTo22.cy;
                                        var cy15: Float;
                                        cy15 = areaRelativeTo22.cy;
                                        var yr8: Float;
                                        yr8 = areaRelativeTo22.yr;
                                        var var406: Float;
                                        var406 = (cy15 + areaRelativeTo22.yr) * 24.0;
                                        var areaRelativeTo23: Entity;
                                        areaRelativeTo23 = area.relativeTo;
                                        var390 = var406 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo24: Entity;
                                        areaRelativeTo24 = area.relativeTo;
                                        var cy16: Int;
                                        cy16 = areaRelativeTo24.cy;
                                        var cy17: Float;
                                        cy17 = areaRelativeTo24.cy;
                                        var yr9: Float;
                                        yr9 = areaRelativeTo24.yr;
                                        var var419: Float;
                                        var419 = (cy17 + areaRelativeTo24.yr) * 24.0;
                                        var hei5: Float;
                                        hei5 = areaRelativeTo24.hei;
                                        var390 = var419 - areaRelativeTo24.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy7: Int;
                                eCy7 = e.cy;
                                var eCy8: Float;
                                eCy8 = e.cy;
                                var eYr4: Float;
                                eYr4 = e.yr;
                                var var430: Float;
                                var430 = (eCy8 + e.yr) * 24.0;
                                var eHei7: Float;
                                eHei7 = e.hei;
                                var var434: Float;
                                var434 = var430 - e.hei * 0.5;
                                var eHei8: Float;
                                eHei8 = e.hei;
                                var var438: Float;
                                var438 = var434 + e.hei * 0.5;
                                var areaHeiPx2: Float;
                                areaHeiPx2 = area.heiPx;
                                var99 = var390 < var438 + area.heiPx * 0.5;
                            } else {
                                var99 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var var448: Float;
                            if (area.relativeTo == null) {
                                var448 = area.x;
                            } else {
                                var areaRelativeTo25: Entity;
                                areaRelativeTo25 = area.relativeTo;
                                var cx10: Int;
                                cx10 = areaRelativeTo25.cx;
                                var cx11: Float;
                                cx11 = areaRelativeTo25.cx;
                                var xr6: Float;
                                xr6 = areaRelativeTo25.xr;
                                var var453: Float;
                                var453 = cx11 + areaRelativeTo25.xr;
                                var areaRelativeTo26: Entity;
                                areaRelativeTo26 = area.relativeTo;
                                var448 = var453 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var var464: Float;
                            if (area.relativeTo == null) {
                                var464 = area.y;
                            } else {
                                var areaRelativeTo27: Entity;
                                areaRelativeTo27 = area.relativeTo;
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo28: Entity;
                                    areaRelativeTo28 = area.relativeTo;
                                    var cy18: Int;
                                    cy18 = areaRelativeTo28.cy;
                                    var cy19: Float;
                                    cy19 = areaRelativeTo28.cy;
                                    var yr10: Float;
                                    yr10 = areaRelativeTo28.yr;
                                    var var478: Float;
                                    var478 = cy19 + areaRelativeTo28.yr;
                                    var areaRelativeTo29: Entity;
                                    areaRelativeTo29 = area.relativeTo;
                                    var464 = var478 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo30: Entity;
                                    areaRelativeTo30 = area.relativeTo;
                                    var cy20: Int;
                                    cy20 = areaRelativeTo30.cy;
                                    var cy21: Float;
                                    cy21 = areaRelativeTo30.cy;
                                    var yr11: Float;
                                    yr11 = areaRelativeTo30.yr;
                                    var var492: Float;
                                    var492 = cy21 + areaRelativeTo30.yr;
                                    var hei6: Float;
                                    hei6 = areaRelativeTo30.hei;
                                    var464 = var492 * 24.0 - areaRelativeTo30.hei * 0.5 + area.y;
                                }
                            }
                            var eCx9: Int;
                            eCx9 = e.cx;
                            var eCx10: Float;
                            eCx10 = e.cx;
                            var eXr5: Float;
                            eXr5 = e.xr;
                            var var506: Float;
                            var506 = (eCx10 + e.xr) * 24.0;
                            var eCy9: Int;
                            eCy9 = e.cy;
                            var eCy10: Float;
                            eCy10 = e.cy;
                            var eYr5: Float;
                            eYr5 = e.yr;
                            var var512: Float;
                            var512 = (eCy10 + e.yr) * 24.0;
                            var eHei9: Float;
                            eHei9 = e.hei;
                            var var516: Float;
                            var516 = var512 - e.hei * 0.5;
                            var areaWidPx7: Float;
                            areaWidPx7 = area.widPx;
                            var var529: Float;
                            var529 = area.widPx / 24.0 * 24.0 * 0.5;
                            var eRadius5: Float;
                            eRadius5 = e.radius;
                            var var531: Float;
                            var531 = var529 + e.radius;
                            var areaWidPx8: Float;
                            areaWidPx8 = area.widPx;
                            var var533: Float;
                            var533 = area.widPx / 24.0;
                            var eRadius6: Float;
                            eRadius6 = e.radius;
                            var99 = (var448 - var506) * (var448 - var506) + (var464 - var516) * (var464 - var516) <= var531 * (var533 * 24.0 * 0.5 + e.radius);
                        } else {
                            var var544: Float;
                            if (area.relativeTo == null) {
                                var544 = area.x;
                            } else {
                                var areaRelativeTo31: Entity;
                                areaRelativeTo31 = area.relativeTo;
                                var cx12: Int;
                                cx12 = areaRelativeTo31.cx;
                                var cx13: Float;
                                cx13 = areaRelativeTo31.cx;
                                var xr7: Float;
                                xr7 = areaRelativeTo31.xr;
                                var var549: Float;
                                var549 = cx13 + areaRelativeTo31.xr;
                                var areaRelativeTo32: Entity;
                                areaRelativeTo32 = area.relativeTo;
                                var544 = var549 * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var eCx11: Int;
                            eCx11 = e.cx;
                            var eCx12: Float;
                            eCx12 = e.cx;
                            var eXr6: Float;
                            eXr6 = e.xr;
                            var var563: Float;
                            var563 = (eCx12 + e.xr) * 24.0;
                            var areaWidPx9: Float;
                            areaWidPx9 = area.widPx;
                            var var567: Float;
                            var567 = var544 - area.widPx * 0.5;
                            var eRadius7: Float;
                            eRadius7 = e.radius;
                            var var602: Bool;
                            if (var563 >= var567 - e.radius * 0.75) {
                                var var574: Float;
                                if (area.relativeTo == null) {
                                    var574 = area.x;
                                } else {
                                    var areaRelativeTo33: Entity;
                                    areaRelativeTo33 = area.relativeTo;
                                    var cx14: Int;
                                    cx14 = areaRelativeTo33.cx;
                                    var cx15: Float;
                                    cx15 = areaRelativeTo33.cx;
                                    var xr8: Float;
                                    xr8 = areaRelativeTo33.xr;
                                    var var579: Float;
                                    var579 = cx15 + areaRelativeTo33.xr;
                                    var areaRelativeTo34: Entity;
                                    areaRelativeTo34 = area.relativeTo;
                                    var574 = var579 * 24.0 + area.x * area.relativeTo.dir;
                                }
                                var eCx13: Int;
                                eCx13 = e.cx;
                                var eCx14: Float;
                                eCx14 = e.cx;
                                var eXr7: Float;
                                eXr7 = e.xr;
                                var var591: Float;
                                var591 = eCx14 + e.xr;
                                var areaWidPx10: Float;
                                areaWidPx10 = area.widPx;
                                var var597: Float;
                                var597 = var574 + area.widPx * 0.5;
                                var eRadius8: Float;
                                eRadius8 = e.radius;
                                var602 = var591 * 24.0 < var597 + e.radius * 0.75;
                            } else {
                                var602 = false;
                            }
                            var var660: Bool;
                            if (var602) {
                                var var605: Float;
                                if (area.relativeTo == null) {
                                    var605 = area.y;
                                } else {
                                    var areaRelativeTo35: Entity;
                                    areaRelativeTo35 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo36: Entity;
                                        areaRelativeTo36 = area.relativeTo;
                                        var cy22: Int;
                                        cy22 = areaRelativeTo36.cy;
                                        var cy23: Float;
                                        cy23 = areaRelativeTo36.cy;
                                        var yr12: Float;
                                        yr12 = areaRelativeTo36.yr;
                                        var var619: Float;
                                        var619 = cy23 + areaRelativeTo36.yr;
                                        var areaRelativeTo37: Entity;
                                        areaRelativeTo37 = area.relativeTo;
                                        var605 = var619 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo38: Entity;
                                        areaRelativeTo38 = area.relativeTo;
                                        var cy24: Int;
                                        cy24 = areaRelativeTo38.cy;
                                        var cy25: Float;
                                        cy25 = areaRelativeTo38.cy;
                                        var yr13: Float;
                                        yr13 = areaRelativeTo38.yr;
                                        var var633: Float;
                                        var633 = cy25 + areaRelativeTo38.yr;
                                        var hei7: Float;
                                        hei7 = areaRelativeTo38.hei;
                                        var605 = var633 * 24.0 - areaRelativeTo38.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy11: Int;
                                eCy11 = e.cy;
                                var eCy12: Float;
                                eCy12 = e.cy;
                                var eYr6: Float;
                                eYr6 = e.yr;
                                var var647: Float;
                                var647 = (eCy12 + e.yr) * 24.0;
                                var eHei10: Float;
                                eHei10 = e.hei;
                                var var651: Float;
                                var651 = var647 - e.hei * 0.5;
                                var areaHeiPx3: Float;
                                areaHeiPx3 = area.heiPx;
                                var var655: Float;
                                var655 = var605 - area.heiPx * 0.5;
                                var eRadius9: Float;
                                eRadius9 = e.radius;
                                var660 = var651 >= var655 - e.radius * 0.75;
                            } else {
                                var660 = false;
                            }
                            if (var660) {
                                var var663: Float;
                                if (area.relativeTo == null) {
                                    var663 = area.y;
                                } else {
                                    var areaRelativeTo39: Entity;
                                    areaRelativeTo39 = area.relativeTo;
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo40: Entity;
                                        areaRelativeTo40 = area.relativeTo;
                                        var cy26: Int;
                                        cy26 = areaRelativeTo40.cy;
                                        var cy27: Float;
                                        cy27 = areaRelativeTo40.cy;
                                        var yr14: Float;
                                        yr14 = areaRelativeTo40.yr;
                                        var var677: Float;
                                        var677 = cy27 + areaRelativeTo40.yr;
                                        var areaRelativeTo41: Entity;
                                        areaRelativeTo41 = area.relativeTo;
                                        var663 = var677 * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo42: Entity;
                                        areaRelativeTo42 = area.relativeTo;
                                        var cy28: Int;
                                        cy28 = areaRelativeTo42.cy;
                                        var cy29: Float;
                                        cy29 = areaRelativeTo42.cy;
                                        var yr15: Float;
                                        yr15 = areaRelativeTo42.yr;
                                        var var691: Float;
                                        var691 = cy29 + areaRelativeTo42.yr;
                                        var hei8: Float;
                                        hei8 = areaRelativeTo42.hei;
                                        var663 = var691 * 24.0 - areaRelativeTo42.hei * 0.5 + area.y;
                                    }
                                }
                                var eCy13: Int;
                                eCy13 = e.cy;
                                var eCy14: Float;
                                eCy14 = e.cy;
                                var eYr7: Float;
                                eYr7 = e.yr;
                                var var705: Float;
                                var705 = (eCy14 + e.yr) * 24.0;
                                var eHei11: Float;
                                eHei11 = e.hei;
                                var var709: Float;
                                var709 = var705 - e.hei * 0.5;
                                var areaHeiPx4: Float;
                                areaHeiPx4 = area.heiPx;
                                var var713: Float;
                                var713 = var663 + area.heiPx * 0.5;
                                var eRadius10: Float;
                                eRadius10 = e.radius;
                                var99 = var709 < var713 + e.radius * 0.75;
                            } else {
                                var99 = false;
                            }
                        }
                    }
                } else {
                    var99 = false;
                }
            } else {
                var99 = false;
            }
            var levelTrapsHit: Bool;
            if (var99) {
                var owner3: en.Hero;
                owner3 = this.owner;
                var map2: LevelMap;
                map2 = this.owner._level.map;
                var eCx15: Int;
                eCx15 = e.cx;
                var eCy15: Int;
                eCy15 = e.cy;
                var var736: Bool;
                if (eCx15 >= 0 && eCx15 < map2.wid && eCy15 >= 0 && eCy15 < map2.hei) {
                    var wid2: Int;
                    wid2 = map2.wid;
                    var736 = map2.collisions[eCx15 + eCy15 * map2.wid] & 1 != 0;
                } else {
                    var736 = true;
                }
                if (!var736) {
                    var owner4: en.Hero;
                    owner4 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e, en.inter.Door);
                    var var760: Bool;
                    if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var760 = false;
                    } else {
                        var var36: LevelMap;
                        if (owner4._level == null) {
                            var36 = null;
                        } else {
                            var36 = owner4._level.map;
                        }
                        var eCx16: Int;
                        eCx16 = e.cx;
                        var eCy16: Int;
                        eCy16 = e.cy;
                        if (eCx16 >= 0 && eCx16 < var36.wid && eCy16 >= 0 && eCy16 < var36.hei) {
                            var wid3: Int;
                            wid3 = var36.wid;
                            var760 = var36.collisions[eCx16 + eCy16 * var36.wid] & 1 != 0;
                        } else {
                            var760 = true;
                        }
                    }
                    if (var760) {
                        var eCx17: Int;
                        eCx17 = e.cx;
                        var var763: Int;
                        var763 = e.cx - 1;
                        var eCy17: Int;
                        eCy17 = e.cy;
                        levelTrapsHit = owner4.sightCheckCase(var763, e.cy, false, null) || owner4.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx16: Int;
                        cx16 = owner4.cx;
                        var cx17: Float;
                        cx17 = owner4.cx;
                        var xr9: Float;
                        xr9 = owner4.xr;
                        var var781: Int;
                        var781 = Std.int((cx17 + owner4.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner4.cy;
                        var cy31: Float;
                        cy31 = owner4.cy;
                        var yr16: Float;
                        yr16 = owner4.yr;
                        var var787: Float;
                        var787 = (cy31 + owner4.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner4.hei;
                        var var794: Int;
                        var794 = Std.int((var787 - owner4.hei * 0.5) / 24.0);
                        var eCx18: Int;
                        eCx18 = e.cx;
                        var eCx19: Float;
                        eCx19 = e.cx;
                        var eXr8: Float;
                        eXr8 = e.xr;
                        var var803: Int;
                        var803 = Std.int((eCx19 + e.xr) * 24.0 / 24.0);
                        var eCy18: Int;
                        eCy18 = e.cy;
                        var eCy19: Float;
                        eCy19 = e.cy;
                        var eYr8: Float;
                        eYr8 = e.yr;
                        var var809: Float;
                        var809 = (eCy19 + e.yr) * 24.0;
                        var eHei12: Float;
                        eHei12 = e.hei;
                        var var816: Int;
                        var816 = Std.int((var809 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var817: Int;
                            var817 = var781;
                            var var49: Int;
                            var49 = var794;
                            var var50: Int;
                            var50 = var803;
                            var var51: Int;
                            var51 = var816;
                            var var819: LevelMap;
                            if (owner4._level == null) {
                                var819 = null;
                            } else {
                                var819 = owner4._level.map;
                            }
                            var var44: LevelMap;
                            var var857: Array<Int>;
                            var var858: Int;
                            var var860: Int;
                            var var862: Int;
                            var var57: Bool;
                            if (var781 >= 0 && var781 < var819.wid && var794 >= 0 && var794 < var819.hei) {
                                var var838: Bool;
                                if (var781 >= 0 && var781 < var819.wid && var794 >= 0 && var794 < var819.hei) {
                                    var wid4: Int;
                                    wid4 = var819.wid;
                                    var838 = var819.collisions[var781 + var794 * var819.wid] & 1 != 0;
                                } else {
                                    var838 = true;
                                }
                                if (var838) {
                                    var wid6: Int;
                                    wid6 = var819.wid;
                                    if (var819.collisions[var781 + var794 * var819.wid] & 4 == 0) {
                                        if (throughOneWays) {
                                            if (owner4._level == null) {
                                                var44 = null;
                                            } else {
                                                var44 = owner4._level.map;
                                            }
                                            if (var781 >= 0 && var781 < var44.wid && var794 >= 0 && var794 < var44.hei) {
                                                var857 = var44.collisions;
                                                var858 = var44.wid;
                                                var860 = var781 + var794 * var858;
                                                var862 = var857[var860];
                                                if (var862 & 8 != 0) {
                                                    if (var781 < 0 || var781 >= var44.wid || var794 + 1 < 0 || var794 + 1 >= var44.hei || var44.collisions[var781 + (var794 + 1) * var44.wid] & 1 != 0) {
                                                        var57 = var781 >= 0 && var781 < var44.wid && var794 - 1 >= 0 && var794 - 1 < var44.hei && var44.collisions[var781 + (var794 - 1) * var44.wid] & 512 != 0;
                                                    } else {
                                                        var57 = true;
                                                    }
                                                } else {
                                                    var57 = false;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = true;
                                    }
                                } else {
                                    var57 = true;
                                }
                            } else {
                                if (throughOneWays) {
                                    if (owner4._level == null) {
                                        var44 = null;
                                    } else {
                                        var44 = owner4._level.map;
                                    }
                                    if (var781 >= 0 && var781 < var44.wid && var794 >= 0 && var794 < var44.hei) {
                                        var857 = var44.collisions;
                                        var858 = var44.wid;
                                        var860 = var781 + var794 * var858;
                                        var862 = var857[var860];
                                        if (var862 & 8 != 0) {
                                            if (var781 < 0 || var781 >= var44.wid || var794 + 1 < 0 || var794 + 1 >= var44.hei || var44.collisions[var781 + (var794 + 1) * var44.wid] & 1 != 0) {
                                                var57 = var781 >= 0 && var781 < var44.wid && var794 - 1 >= 0 && var794 - 1 < var44.hei && var44.collisions[var781 + (var794 - 1) * var44.wid] & 512 != 0;
                                            } else {
                                                var57 = true;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = false;
                                }
                            }
                            var var59: Bool;
                            if (!var57) {
                                var var905: LevelMap;
                                if (owner4._level == null) {
                                    var905 = null;
                                } else {
                                    var905 = owner4._level.map;
                                }
                                var var907: Int;
                                var907 = cast(null, Int);
                                var wid7: Int;
                                wid7 = var905.wid;
                                var var910: Int;
                                var910 = var781 + var794 * var905.wid;
                                if (var910 >= var905.fastSpots.length) {
                                    var59 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var905.fastSpots;
                                    var var60: SpotFlags;
                                    var60 = var905.fastSpots[var910];
                                    if (var60 != null) {
                                        var var918: Int;
                                        if (var907 > 31) {
                                            var918 = var60.high;
                                        } else {
                                            var918 = var60.low;
                                        }
                                        var59 = var918 & 1 << var907 != 0;
                                    } else {
                                        var59 = false;
                                    }
                                }
                            } else {
                                var59 = true;
                            }
                            var var1034: Bool;
                            if (var59) {
                                var var924: LevelMap;
                                if (owner4._level == null) {
                                    var924 = null;
                                } else {
                                    var924 = owner4._level.map;
                                }
                                var var55: LevelMap;
                                var var965: Array<Int>;
                                var var966: Int;
                                var var968: Int;
                                var var970: Int;
                                var var61: Bool;
                                if (var803 >= 0 && var803 < var924.wid && var816 >= 0 && var816 < var924.hei) {
                                    var var946: Bool;
                                    if (var803 >= 0 && var803 < var924.wid && var816 >= 0 && var816 < var924.hei) {
                                        var wid8: Int;
                                        wid8 = var924.wid;
                                        var946 = var924.collisions[var803 + var816 * var924.wid] & 1 != 0;
                                    } else {
                                        var946 = true;
                                    }
                                    if (var946) {
                                        var wid9: Int;
                                        wid9 = var924.wid;
                                        if (var924.collisions[var803 + var816 * var924.wid] & 4 == 0) {
                                            if (throughOneWays) {
                                                if (owner4._level == null) {
                                                    var55 = null;
                                                } else {
                                                    var55 = owner4._level.map;
                                                }
                                                if (var803 >= 0 && var803 < var55.wid && var816 >= 0 && var816 < var55.hei) {
                                                    var965 = var55.collisions;
                                                    var966 = var55.wid;
                                                    var968 = var803 + var816 * var966;
                                                    var970 = var965[var968];
                                                    if (var970 & 8 != 0) {
                                                        if (var803 < 0 || var803 >= var55.wid || var816 + 1 < 0 || var816 + 1 >= var55.hei || var55.collisions[var803 + (var816 + 1) * var55.wid] & 1 != 0) {
                                                            var61 = var803 >= 0 && var803 < var55.wid && var816 - 1 >= 0 && var816 - 1 < var55.hei && var55.collisions[var803 + (var816 - 1) * var55.wid] & 512 != 0;
                                                        } else {
                                                            var61 = true;
                                                        }
                                                    } else {
                                                        var61 = false;
                                                    }
                                                } else {
                                                    var61 = false;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = true;
                                        }
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    if (throughOneWays) {
                                        if (owner4._level == null) {
                                            var55 = null;
                                        } else {
                                            var55 = owner4._level.map;
                                        }
                                        if (var803 >= 0 && var803 < var55.wid && var816 >= 0 && var816 < var55.hei) {
                                            var965 = var55.collisions;
                                            var966 = var55.wid;
                                            var968 = var803 + var816 * var966;
                                            var970 = var965[var968];
                                            if (var970 & 8 != 0) {
                                                if (var803 < 0 || var803 >= var55.wid || var816 + 1 < 0 || var816 + 1 >= var55.hei || var55.collisions[var803 + (var816 + 1) * var55.wid] & 1 != 0) {
                                                    var61 = var803 >= 0 && var803 < var55.wid && var816 - 1 >= 0 && var816 - 1 < var55.hei && var55.collisions[var803 + (var816 - 1) * var55.wid] & 512 != 0;
                                                } else {
                                                    var61 = true;
                                                }
                                            } else {
                                                var61 = false;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                }
                                var var62: Bool;
                                if (!var61) {
                                    var var1015: LevelMap;
                                    if (owner4._level == null) {
                                        var1015 = null;
                                    } else {
                                        var1015 = owner4._level.map;
                                    }
                                    var var1017: Int;
                                    var1017 = cast(null, Int);
                                    var wid10: Int;
                                    wid10 = var1015.wid;
                                    var var1020: Int;
                                    var1020 = var803 + var816 * var1015.wid;
                                    if (var1020 >= var1015.fastSpots.length) {
                                        var62 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var1015.fastSpots;
                                        var var1025: SpotFlags;
                                        var1025 = var1015.fastSpots[var1020];
                                        if (var1025 != null) {
                                            var var1029: Int;
                                            if (var1017 > 31) {
                                                var1029 = var1025.high;
                                            } else {
                                                var1029 = var1025.low;
                                            }
                                            var62 = var1029 & 1 << var1017 != 0;
                                        } else {
                                            var62 = false;
                                        }
                                    }
                                } else {
                                    var62 = true;
                                }
                                var1034 = !var62;
                            } else {
                                var1034 = true;
                            }
                            if (var1034) {
                                levelTrapsHit = false;
                            } else {
                                var var1037: Int;
                                var1037 = var816 - var794;
                                var var1038: Int;
                                var1038 = var803 - var781;
                                var var1040: Int;
                                var1040 = (var1037 < 0 ? -var1037 : var1037);
                                var var1042: Int;
                                var1042 = (var1038 < 0 ? -var1038 : var1038);
                                var var1043: Bool;
                                var1043 = var1040 > var1042;
                                if (var1040 > var1042) {
                                    var817 = var794;
                                    var49 = var781;
                                    var50 = var816;
                                    var51 = var803;
                                }
                                if (var50 < var817) {
                                    var var1044: Int;
                                    var1044 = var817;
                                    var817 = var50;
                                    var50 = var1044;
                                    var var1045: Int;
                                    var1045 = var49;
                                    var49 = var51;
                                    var51 = var1045;
                                }
                                var var1046: Int;
                                var1046 = var50 - var817;
                                var var1047: Int;
                                var1047 = var51 - var49;
                                var var1049: Int;
                                var1049 = Math.floor((var51 - var49 < 0 ? -var1047 : var1047));
                                var var1053: Int;
                                var1053 = Math.floor(var1046 / 2.0);
                                var var66: Int;
                                var66 = var49;
                                var var67: Int;
                                var67 = (var49 < var51 ? 1 : -1);
                                var var1054: Bool;
                                var1054 = true;
                                if (var1043) {
                                    var var69: Int;
                                    var69 = var50 + 1;
                                    for (var1055 in var817...var69) {
                                        var var1057: LevelMap;
                                        if (owner4._level == null) {
                                            var1057 = null;
                                        } else {
                                            var1057 = owner4._level.map;
                                        }
                                        var var1090: LevelMap;
                                        var var1096: Array<Int>;
                                        var var1097: Int;
                                        var var1099: Int;
                                        var var1101: Int;
                                        var var75: Bool;
                                        if (var66 >= 0 && var66 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                            var var1076: Bool;
                                            if (var66 >= 0 && var66 < var1057.wid && var1055 >= 0 && var1055 < var1057.hei) {
                                                var wid5: Int;
                                                wid5 = var1057.wid;
                                                var1076 = var1057.collisions[var66 + var1055 * var1057.wid] & 1 != 0;
                                            } else {
                                                var1076 = true;
                                            }
                                            if (var1076) {
                                                var wid11: Int;
                                                wid11 = var1057.wid;
                                                if (var1057.collisions[var66 + var1055 * var1057.wid] & 4 == 0) {
                                                    if (throughOneWays) {
                                                        if (owner4._level == null) {
                                                            var1090 = null;
                                                        } else {
                                                            var1090 = owner4._level.map;
                                                        }
                                                        if (var66 >= 0 && var66 < var1090.wid && var1055 >= 0 && var1055 < var1090.hei) {
                                                            var1096 = var1090.collisions;
                                                            var1097 = var1090.wid;
                                                            var1099 = var66 + var1055 * var1097;
                                                            var1101 = var1096[var1099];
                                                            if (var1101 & 8 != 0) {
                                                                if (var66 < 0 || var66 >= var1090.wid || var1055 + 1 < 0 || var1055 + 1 >= var1090.hei || var1090.collisions[var66 + (var1055 + 1) * var1090.wid] & 1 != 0) {
                                                                    var75 = var66 >= 0 && var66 < var1090.wid && var1055 - 1 >= 0 && var1055 - 1 < var1090.hei && var1090.collisions[var66 + (var1055 - 1) * var1090.wid] & 512 != 0;
                                                                } else {
                                                                    var75 = true;
                                                                }
                                                            } else {
                                                                var75 = false;
                                                            }
                                                        } else {
                                                            var75 = false;
                                                        }
                                                    } else {
                                                        var75 = false;
                                                    }
                                                } else {
                                                    var75 = true;
                                                }
                                            } else {
                                                var75 = true;
                                            }
                                        } else {
                                            if (throughOneWays) {
                                                if (owner4._level == null) {
                                                    var1090 = null;
                                                } else {
                                                    var1090 = owner4._level.map;
                                                }
                                                if (var66 >= 0 && var66 < var1090.wid && var1055 >= 0 && var1055 < var1090.hei) {
                                                    var1096 = var1090.collisions;
                                                    var1097 = var1090.wid;
                                                    var1099 = var66 + var1055 * var1097;
                                                    var1101 = var1096[var1099];
                                                    if (var1101 & 8 != 0) {
                                                        if (var66 < 0 || var66 >= var1090.wid || var1055 + 1 < 0 || var1055 + 1 >= var1090.hei || var1090.collisions[var66 + (var1055 + 1) * var1090.wid] & 1 != 0) {
                                                            var75 = var66 >= 0 && var66 < var1090.wid && var1055 - 1 >= 0 && var1055 - 1 < var1090.hei && var1090.collisions[var66 + (var1055 - 1) * var1090.wid] & 512 != 0;
                                                        } else {
                                                            var75 = true;
                                                        }
                                                    } else {
                                                        var75 = false;
                                                    }
                                                } else {
                                                    var75 = false;
                                                }
                                            } else {
                                                var75 = false;
                                            }
                                        }
                                        var var77: Bool;
                                        if (!var75) {
                                            var var1144: LevelMap;
                                            if (owner4._level == null) {
                                                var1144 = null;
                                            } else {
                                                var1144 = owner4._level.map;
                                            }
                                            var var1146: Int;
                                            var1146 = cast(null, Int);
                                            var wid12: Int;
                                            wid12 = var1144.wid;
                                            var var1149: Int;
                                            var1149 = var66 + var1055 * var1144.wid;
                                            if (var1149 >= var1144.fastSpots.length) {
                                                var77 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var1144.fastSpots;
                                                var var1154: SpotFlags;
                                                var1154 = var1144.fastSpots[var1149];
                                                if (var1154 != null) {
                                                    var var1158: Int;
                                                    if (var1146 > 31) {
                                                        var1158 = var1154.high;
                                                    } else {
                                                        var1158 = var1154.low;
                                                    }
                                                    var77 = var1158 & 1 << var1146 != 0;
                                                } else {
                                                    var77 = false;
                                                }
                                            }
                                        } else {
                                            var77 = true;
                                        }
                                        if (!var77) {
                                            var1054 = false;
                                            break;
                                        }
                                        var var1164: Int;
                                        var1164 = var1053 - var1049;
                                        var1053 = var1164;
                                        if (var1164 < 0) {
                                            var66 += var67;
                                            var1053 += var1046;
                                        }
                                    }
                                } else {
                                    var var1170: Int;
                                    var1170 = var50 + 1;
                                    for (var1171 in var817...var1170) {
                                        var var1173: LevelMap;
                                        if (owner4._level == null) {
                                            var1173 = null;
                                        } else {
                                            var1173 = owner4._level.map;
                                        }
                                        var var1209: LevelMap;
                                        var var1215: Array<Int>;
                                        var var1216: Int;
                                        var var1218: Int;
                                        var var1220: Int;
                                        var var1264: Bool;
                                        if (var1171 >= 0 && var1171 < var1173.wid && var66 >= 0 && var66 < var1173.hei) {
                                            var var1195: Bool;
                                            if (var1171 >= 0 && var1171 < var1173.wid && var66 >= 0 && var66 < var1173.hei) {
                                                var wid13: Int;
                                                wid13 = var1173.wid;
                                                var1195 = var1173.collisions[var1171 + var66 * var1173.wid] & 1 != 0;
                                            } else {
                                                var1195 = true;
                                            }
                                            if (var1195) {
                                                var wid14: Int;
                                                wid14 = var1173.wid;
                                                if (var1173.collisions[var1171 + var66 * var1173.wid] & 4 == 0) {
                                                    if (throughOneWays) {
                                                        if (owner4._level == null) {
                                                            var1209 = null;
                                                        } else {
                                                            var1209 = owner4._level.map;
                                                        }
                                                        if (var1171 >= 0 && var1171 < var1209.wid && var66 >= 0 && var66 < var1209.hei) {
                                                            var1215 = var1209.collisions;
                                                            var1216 = var1209.wid;
                                                            var1218 = var1171 + var66 * var1216;
                                                            var1220 = var1215[var1218];
                                                            if (var1220 & 8 != 0) {
                                                                if (var1171 < 0 || var1171 >= var1209.wid || var66 + 1 < 0 || var66 + 1 >= var1209.hei || var1209.collisions[var1171 + (var66 + 1) * var1209.wid] & 1 != 0) {
                                                                    var1264 = var1171 >= 0 && var1171 < var1209.wid && var66 - 1 >= 0 && var66 - 1 < var1209.hei && var1209.collisions[var1171 + (var66 - 1) * var1209.wid] & 512 != 0;
                                                                } else {
                                                                    var1264 = true;
                                                                }
                                                            } else {
                                                                var1264 = false;
                                                            }
                                                        } else {
                                                            var1264 = false;
                                                        }
                                                    } else {
                                                        var1264 = false;
                                                    }
                                                } else {
                                                    var1264 = true;
                                                }
                                            } else {
                                                var1264 = true;
                                            }
                                        } else {
                                            if (throughOneWays) {
                                                if (owner4._level == null) {
                                                    var1209 = null;
                                                } else {
                                                    var1209 = owner4._level.map;
                                                }
                                                if (var1171 >= 0 && var1171 < var1209.wid && var66 >= 0 && var66 < var1209.hei) {
                                                    var1215 = var1209.collisions;
                                                    var1216 = var1209.wid;
                                                    var1218 = var1171 + var66 * var1216;
                                                    var1220 = var1215[var1218];
                                                    if (var1220 & 8 != 0) {
                                                        if (var1171 < 0 || var1171 >= var1209.wid || var66 + 1 < 0 || var66 + 1 >= var1209.hei || var1209.collisions[var1171 + (var66 + 1) * var1209.wid] & 1 != 0) {
                                                            var1264 = var1171 >= 0 && var1171 < var1209.wid && var66 - 1 >= 0 && var66 - 1 < var1209.hei && var1209.collisions[var1171 + (var66 - 1) * var1209.wid] & 512 != 0;
                                                        } else {
                                                            var1264 = true;
                                                        }
                                                    } else {
                                                        var1264 = false;
                                                    }
                                                } else {
                                                    var1264 = false;
                                                }
                                            } else {
                                                var1264 = false;
                                            }
                                        }
                                        var var1274: Bool;
                                        if (!var1264) {
                                            var var1266: LevelMap;
                                            if (owner4._level == null) {
                                                var1266 = null;
                                            } else {
                                                var1266 = owner4._level.map;
                                            }
                                            var var1268: Int;
                                            var1268 = cast(null, Int);
                                            var wid15: Int;
                                            wid15 = var1266.wid;
                                            var var1271: Int;
                                            var1271 = var1171 + var66 * var1266.wid;
                                            if (var1271 >= var1266.fastSpots.length) {
                                                var1274 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1266.fastSpots;
                                                var var1277: SpotFlags;
                                                var1277 = var1266.fastSpots[var1271];
                                                if (var1277 != null) {
                                                    var var1281: Int;
                                                    if (var1268 > 31) {
                                                        var1281 = var1277.high;
                                                    } else {
                                                        var1281 = var1277.low;
                                                    }
                                                    var1274 = var1281 & 1 << var1268 != 0;
                                                } else {
                                                    var1274 = false;
                                                }
                                            }
                                        } else {
                                            var1274 = true;
                                        }
                                        if (!var1274) {
                                            var1054 = false;
                                            break;
                                        }
                                        var var1287: Int;
                                        var1287 = var1053 - var1049;
                                        var1053 = var1287;
                                        if (var1287 < 0) {
                                            var66 += var67;
                                            var1053 += var1046;
                                        }
                                    }
                                }
                                levelTrapsHit = var1054;
                            }
                        } else {
                            var var1291: Int;
                            var1291 = var781;
                            var var1292: Int;
                            var1292 = var794;
                            var var1293: Int;
                            var1293 = var803;
                            var var1294: Int;
                            var1294 = var816;
                            var var78: ((Int, Int) -> Bool);
                            if (throughOneWays) {
                                var78 = owner4.isPositionEmptyWithoutOneWay;
                            } else {
                                var78 = owner4.isPositionEmpty;
                            }
                            if (var78(var781, var794) && var78(var803, var816)) {
                                var var1298: Int;
                                var1298 = var816 - var794;
                                var var1299: Int;
                                var1299 = var803 - var781;
                                var var1301: Int;
                                var1301 = (var1298 < 0 ? -var1298 : var1298);
                                var var1303: Int;
                                var1303 = (var1299 < 0 ? -var1299 : var1299);
                                var var1304: Bool;
                                var1304 = var1301 > var1303;
                                if (var1301 > var1303) {
                                    var1291 = var794;
                                    var1292 = var781;
                                    var1293 = var816;
                                    var1294 = var803;
                                }
                                if (var1293 < var1291) {
                                    var var1305: Int;
                                    var1305 = var1291;
                                    var1291 = var1293;
                                    var1293 = var1305;
                                    var var1306: Int;
                                    var1306 = var1292;
                                    var1292 = var1294;
                                    var1294 = var1306;
                                }
                                var var1307: Int;
                                var1307 = var1293 - var1291;
                                var var1308: Int;
                                var1308 = var1294 - var1292;
                                var var1312: Int;
                                var1312 = Math.floor((var1294 - var1292 < 0 ? -var1308 : var1308));
                                var var1316: Int;
                                var1316 = Math.floor(var1307 / 2.0);
                                var var1317: Int;
                                var1317 = var1292;
                                var var1318: Int;
                                var1318 = (var1292 < var1294 ? 1 : -1);
                                var var1319: Bool;
                                var1319 = true;
                                if (var1304) {
                                    var var1322: Int;
                                    var1322 = var1293 + 1;
                                    for (var1323 in var1291...var1322) {
                                        var var1324: Bool;
                                        var1324 = var78(var1317, var1323);
                                        if (!var1324) {
                                            var1319 = false;
                                            break;
                                        }
                                        var var1326: Int;
                                        var1326 = var1316 - var1312;
                                        var1316 = var1326;
                                        if (var1326 < 0) {
                                            var1317 += var1318;
                                            var1316 += var1307;
                                        }
                                    }
                                } else {
                                    var var1332: Int;
                                    var1332 = var1293 + 1;
                                    for (var1333 in var1291...var1332) {
                                        var var1334: Bool;
                                        var1334 = var78(var1333, var1317);
                                        if (!var1334) {
                                            var1319 = false;
                                            break;
                                        }
                                        var var1336: Int;
                                        var1336 = var1316 - var1312;
                                        var1316 = var1336;
                                        if (var1336 < 0) {
                                            var1317 += var1318;
                                            var1316 += var1307;
                                        }
                                    }
                                }
                                levelTrapsHit = var1319;
                            } else {
                                levelTrapsHit = false;
                            }
                        }
                    }
                } else {
                    levelTrapsHit = true;
                }
            } else {
                levelTrapsHit = false;
            }
            if (levelTrapsHit) {
                this.anyRecoilHit = true;
                var jumpStreakCount2: Int;
                jumpStreakCount2 = this.jumpStreakCount;
                this.jumpStreakCount++;
                this.checkFriendSkinUnlock();
                if (!this.disableSounds && !this.customSoundManagement) {
                    var hitObjectSounds2: Array<hxd.res.Sound>;
                    hitObjectSounds2 = cast this.hitObjectSounds;
                    var cycle: Int;
                    cycle = super.get_cycle();
                    var sfx: hxd.res.Sound;
                    sfx = hitObjectSounds2[cycle];
                    if (sfx != null) {
                        var owner5: en.Hero;
                        owner5 = this.owner;
                        this.owner._level.lAudio.playEvent(sfx, null, null, null);
                    }
                }
                return;
            }
        }
    }

    public function checkFriendSkinUnlock(): Void {
        var jumpStreakCount2: Float = this.jumpStreakCount;
        var value02: Float = cast((cast Data.truelle.byId.get("PureNailSkinUnlock") : { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var value0: Dynamic; @:optional var value1: Dynamic; }).value0, Float);
        if (jumpStreakCount2 >= value02 && !this.owner._level.game.user.itemMeta.hasRevealedItem("HollowKnight") && !this.owner._level.game.hero.hasBlueprint("HollowKnight")) {
            this.owner._level.game.user.itemMeta.unlockItem("HollowKnight");
            this.owner._level.game.log.blueprint("HollowKnight", "Enigma", true, false);
            this.owner._level.viewport.shakeS(0.4, 0.4, 0.4);
            var owner3: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            this.owner._level.fx.dust((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 48.0, 60, 16777215);
            var var27: Null<Float> = 0.3;
            var var28: Null<Float> = cast 1;
            if (var28 == null) {
                var28 = 0.1;
            }
            if (var27 == null) {
                var27 = 0.35;
            }
            this.owner._level.fx.customMask(16777215, cast(var27, Float), 0.04, cast(var28, Float), cast(var28, Float) * 1.5, null);
        }
    }

    public function checkLevelCollisionsHit(): Void {
        var checkForCollision: Bool = false;
        var horEndC: Int;
        var verStartC: Int;
        var var21: Int;
        var owner2: en.Hero;
        var var24: LevelMap;
        var var32: Bool;
        var var183: Bool;
        var sfx: hxd.res.Sound;
        var area: tool.Area;
        if (this.areas != null) {
            area = this.areas[super.get_cycle()];
        } else {
            area = null;
        }
        var var42: Int = Type.enumIndex(this.currentNailAttackType);
        switch (var42) {
            case 0:
                checkForCollision = true;
            case 1:
                checkForCollision = true;
            case 2:
                checkForCollision = false;
        }
        if (!checkForCollision) {
            return;
        }
        var var46: Int = Type.enumIndex(this.currentNailAttackType);
        var horStartC: Int = switch (var46) {
            case 0: this.owner.cx + this.owner.dir;
            case 1: this.owner.cx + (this.owner.xr < 0.7 ? -1 : 0);
            default: 0;
        }
        var var57: Int = Type.enumIndex(this.currentNailAttackType);
        switch (var57) {
            case 0:
                var var61: Float = area.widPx / 24.0;
                horEndC = this.owner.cx + Std.int((var61 > 0.0 ? var61 + 0.5 : (var61 < 0.0 ? var61 - 0.5 : 0.0))) * this.owner.dir;
            case 1:
                horEndC = this.owner.cx + (this.owner.xr > 0.3 ? 1 : 0);
            default:
                horEndC = 0;
        }
        var var79: Int = Type.enumIndex(this.currentNailAttackType);
        switch (var79) {
            case 0:
                verStartC = this.owner.cy - 1 - (this.owner.yr < 0.9 ? 1 : 0);
            case 1:
                var var92: Float = area.heiPx / 24.0;
                verStartC = this.owner.cy - 1 - Std.int((var92 > 0.0 ? var92 + 0.5 : (var92 < 0.0 ? var92 - 0.5 : 0.0)));
            default:
                verStartC = 0;
        }
        var var105: Int = Type.enumIndex(this.currentNailAttackType);
        var verEndC: Int = switch (var105) {
            case 0: this.owner.cy;
            case 1: this.owner.cy - 2;
            default: 0;
        }
        if (horEndC < horStartC) {
            var t: Int = horStartC;
            horStartC = horEndC;
            horEndC = t;
        }
        var var113: Int = horEndC + 1;
        for (cx in horStartC...var113) {
            var21 = verEndC + 1;
            for (cy in verStartC...var21) {
                owner2 = this.owner;
                if (owner2._level == null) {
                    var24 = null;
                } else {
                    var24 = owner2._level.map;
                }
                if (cx >= 0 && cx < var24.wid && cy >= 0 && cy < var24.hei) {
                    if (cx < 0 || cx >= var24.wid || cy < 0 || cy >= var24.hei || var24.collisions[cx + cy * var24.wid] & 225 == 1) {
                        if (cx >= 0 && cx < var24.wid && cy >= 0 && cy < var24.hei) {
                            if (var24.collisions[cx + cy * var24.wid] & 8 != 0) {
                                if (cx < 0 || cx >= var24.wid || cy + 1 < 0 || cy + 1 >= var24.hei || var24.collisions[cx + (cy + 1) * var24.wid] & 1 != 0) {
                                    var32 = cx >= 0 && cx < var24.wid && cy - 1 >= 0 && cy - 1 < var24.hei && var24.collisions[cx + (cy - 1) * var24.wid] & 512 != 0;
                                } else {
                                    var32 = true;
                                }
                            } else {
                                var32 = false;
                            }
                        } else {
                            var32 = false;
                        }
                        var183 = !var32;
                    } else {
                        var183 = false;
                    }
                } else {
                    var183 = false;
                }
                if (var183) {
                    this.anyRecoilHit = true;
                    if (!this.disableSounds && !this.customSoundManagement) {
                        sfx = this.hitObjectSounds[super.get_cycle()];
                        if (sfx != null) {
                            this.owner._level.lAudio.playEvent(sfx, null, null, null);
                        }
                    }
                    return;
                }
            }
        }
    }

    public override function canHit(e: Entity, area: tool.Area): Bool {
        if (area == null) {
            var var3: tool.Area;
            if (this.areas != null) {
                var3 = this.areas[super.get_cycle()];
            } else {
                var3 = null;
            }
            area = var3;
        }
        var throughOneWays: Bool = cast(super.get_curSkillInf().props.limit, Float) > 0.0;
        var var82: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed && e.canBeHit()) {
            var owner2: en.Hero = this.owner;
            var82 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var82 = false;
        }
        var var86: Bool;
        if (var82 && area != null) {
            if (e.life > 0 && !e.destroyed) {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        var var89: Float;
                        if (area.relativeTo == null) {
                            var89 = area.x;
                        } else {
                            var areaRelativeTo: Entity;
                            areaRelativeTo = area.relativeTo;
                            var89 = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var24: Bool;
                        if (var89 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var117: Float;
                            if (area.relativeTo == null) {
                                var117 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                var117 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var24 = var117 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        var var26: Bool;
                        if (var24) {
                            var var148: Float;
                            if (area.relativeTo == null) {
                                var148 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    var148 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    var148 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                }
                            }
                            var26 = var148 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var26 = false;
                        }
                        if (var26) {
                            var var208: Float;
                            if (area.relativeTo == null) {
                                var208 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo5: Entity;
                                    areaRelativeTo5 = area.relativeTo;
                                    var208 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    var208 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            var86 = var208 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var86 = false;
                        }
                    } else {
                        var var270: Float;
                        if (area.relativeTo == null) {
                            var270 = area.x;
                        } else {
                            var areaRelativeTo7: Entity;
                            areaRelativeTo7 = area.relativeTo;
                            var270 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var321: Bool;
                        if (var270 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var var296: Float;
                            if (area.relativeTo == null) {
                                var296 = area.x;
                            } else {
                                var areaRelativeTo8: Entity;
                                areaRelativeTo8 = area.relativeTo;
                                var296 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var321 = var296 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            var321 = false;
                        }
                        var var376: Bool;
                        if (var321) {
                            var var323: Float;
                            if (area.relativeTo == null) {
                                var323 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    var323 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    var323 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            var376 = var323 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            var376 = false;
                        }
                        if (var376) {
                            var var378: Float;
                            if (area.relativeTo == null) {
                                var378 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    var378 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    var378 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            var86 = var378 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            var86 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var var436: Float;
                        if (area.relativeTo == null) {
                            var436 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            var436 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var452: Float;
                        if (area.relativeTo == null) {
                            var452 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                var452 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                var452 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var var494: Float;
                        var494 = (e.cx + e.xr) * 24.0;
                        var var504: Float;
                        var504 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var86 = (var436 - var494) * (var436 - var494) + (var452 - var504) * (var452 - var504) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var var532: Float;
                        if (area.relativeTo == null) {
                            var532 = area.x;
                        } else {
                            var areaRelativeTo16: Entity;
                            areaRelativeTo16 = area.relativeTo;
                            var532 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var var590: Bool;
                        if ((e.cx + e.xr) * 24.0 >= var532 - area.widPx * 0.5 - e.radius * 0.75) {
                            var var562: Float;
                            if (area.relativeTo == null) {
                                var562 = area.x;
                            } else {
                                var areaRelativeTo17: Entity;
                                areaRelativeTo17 = area.relativeTo;
                                var562 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var590 = (e.cx + e.xr) * 24.0 < var562 + area.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            var590 = false;
                        }
                        var var648: Bool;
                        if (var590) {
                            var var593: Float;
                            if (area.relativeTo == null) {
                                var593 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    var593 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo19: Entity;
                                    areaRelativeTo19 = area.relativeTo;
                                    var593 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                }
                            }
                            var648 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= var593 - area.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            var648 = false;
                        }
                        if (var648) {
                            var var651: Float;
                            if (area.relativeTo == null) {
                                var651 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    var651 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo21: Entity;
                                    areaRelativeTo21 = area.relativeTo;
                                    var651 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                }
                            }
                            var86 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < var651 + area.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            var86 = false;
                        }
                    }
                }
            } else {
                var86 = false;
            }
        } else {
            var86 = false;
        }
        var var723: Bool;
        if (var86) {
            var map2: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            var723 = eCx < 0 || eCx >= map2.wid || eCy < 0 || eCy >= map2.hei || map2.collisions[eCx + eCy * map2.wid] & 1 != 0;
        } else {
            return false;
        }
        var owner3: en.Hero;
        var var725: Bool;
        var var37: Null<Int>;
        var var726: Entity;
        var var747: Bool;
        if (!var723) {
            owner3 = this.owner;
            var725 = throughOneWays;
            var37 = null;
            var726 = owner3;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var747 = false;
            } else {
                var var33: LevelMap;
                if (owner3._level == null) {
                    var33 = null;
                } else {
                    var33 = owner3._level.map;
                }
                var eCx2: Int;
                eCx2 = e.cx;
                var eCy2: Int;
                eCy2 = e.cy;
                var747 = eCx2 < 0 || eCx2 >= var33.wid || eCy2 < 0 || eCy2 >= var33.hei || var33.collisions[eCx2 + eCy2 * var33.wid] & 1 != 0;
            }
        } else {
            return true;
        }
        if (var747) {
            if (!owner3.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return owner3.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var769: Int = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
        var var782: Int = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
        var var791: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var804: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var37 != null) {
            var var805: Int = var769;
            var var45: Int = var782;
            var var46: Int = var791;
            var var47: Int = var804;
            var var807: LevelMap;
            if (owner3._level == null) {
                var807 = null;
            } else {
                var807 = owner3._level.map;
            }
            var var41: LevelMap;
            var var53: Bool;
            if (var769 >= 0 && var769 < var807.wid && var782 >= 0 && var782 < var807.hei) {
                if (var769 < 0 || var769 >= var807.wid || var782 < 0 || var782 >= var807.hei || var807.collisions[var769 + var782 * var807.wid] & 1 != 0 && var807.collisions[var769 + var782 * var807.wid] & 4 == 0) {
                    if (throughOneWays) {
                        if (owner3._level == null) {
                            var41 = null;
                        } else {
                            var41 = owner3._level.map;
                        }
                        if (var769 >= 0 && var769 < var41.wid && var782 >= 0 && var782 < var41.hei) {
                            if (var41.collisions[var769 + var782 * var41.wid] & 8 != 0) {
                                if (var769 < 0 || var769 >= var41.wid || var782 + 1 < 0 || var782 + 1 >= var41.hei || var41.collisions[var769 + (var782 + 1) * var41.wid] & 1 != 0) {
                                    var53 = var769 >= 0 && var769 < var41.wid && var782 - 1 >= 0 && var782 - 1 < var41.hei && var41.collisions[var769 + (var782 - 1) * var41.wid] & 512 != 0;
                                } else {
                                    var53 = true;
                                }
                            } else {
                                var53 = false;
                            }
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = false;
                    }
                } else {
                    var53 = true;
                }
            } else {
                if (throughOneWays) {
                    if (owner3._level == null) {
                        var41 = null;
                    } else {
                        var41 = owner3._level.map;
                    }
                    if (var769 >= 0 && var769 < var41.wid && var782 >= 0 && var782 < var41.hei) {
                        if (var41.collisions[var769 + var782 * var41.wid] & 8 != 0) {
                            if (var769 < 0 || var769 >= var41.wid || var782 + 1 < 0 || var782 + 1 >= var41.hei || var41.collisions[var769 + (var782 + 1) * var41.wid] & 1 != 0) {
                                var53 = var769 >= 0 && var769 < var41.wid && var782 - 1 >= 0 && var782 - 1 < var41.hei && var41.collisions[var769 + (var782 - 1) * var41.wid] & 512 != 0;
                            } else {
                                var53 = true;
                            }
                        } else {
                            var53 = false;
                        }
                    } else {
                        var53 = false;
                    }
                } else {
                    var53 = false;
                }
            }
            var var55: Bool;
            if (!var53) {
                var var893: LevelMap;
                if (owner3._level == null) {
                    var893 = null;
                } else {
                    var893 = owner3._level.map;
                }
                var var895: Int;
                var895 = cast(var37, Int);
                var var898: Int;
                var898 = var769 + var782 * var893.wid;
                if (var898 >= var893.fastSpots.length) {
                    var55 = false;
                } else {
                    var var56: SpotFlags;
                    var56 = var893.fastSpots[var898];
                    if (var56 != null) {
                        var var906: Int;
                        if (var895 > 31) {
                            var906 = var56.high;
                        } else {
                            var906 = var56.low;
                        }
                        var55 = var906 & 1 << var895 != 0;
                    } else {
                        var55 = false;
                    }
                }
            } else {
                var55 = true;
            }
            var var1022: Bool;
            if (var55) {
                var var912: LevelMap;
                if (owner3._level == null) {
                    var912 = null;
                } else {
                    var912 = owner3._level.map;
                }
                var var51: LevelMap;
                var var57: Bool;
                if (var791 >= 0 && var791 < var912.wid && var804 >= 0 && var804 < var912.hei) {
                    if (var791 < 0 || var791 >= var912.wid || var804 < 0 || var804 >= var912.hei || var912.collisions[var791 + var804 * var912.wid] & 1 != 0 && var912.collisions[var791 + var804 * var912.wid] & 4 == 0) {
                        if (throughOneWays) {
                            if (owner3._level == null) {
                                var51 = null;
                            } else {
                                var51 = owner3._level.map;
                            }
                            if (var791 >= 0 && var791 < var51.wid && var804 >= 0 && var804 < var51.hei) {
                                if (var51.collisions[var791 + var804 * var51.wid] & 8 != 0) {
                                    if (var791 < 0 || var791 >= var51.wid || var804 + 1 < 0 || var804 + 1 >= var51.hei || var51.collisions[var791 + (var804 + 1) * var51.wid] & 1 != 0) {
                                        var57 = var791 >= 0 && var791 < var51.wid && var804 - 1 >= 0 && var804 - 1 < var51.hei && var51.collisions[var791 + (var804 - 1) * var51.wid] & 512 != 0;
                                    } else {
                                        var57 = true;
                                    }
                                } else {
                                    var57 = false;
                                }
                            } else {
                                var57 = false;
                            }
                        } else {
                            var57 = false;
                        }
                    } else {
                        var57 = true;
                    }
                } else {
                    if (throughOneWays) {
                        if (owner3._level == null) {
                            var51 = null;
                        } else {
                            var51 = owner3._level.map;
                        }
                        if (var791 >= 0 && var791 < var51.wid && var804 >= 0 && var804 < var51.hei) {
                            if (var51.collisions[var791 + var804 * var51.wid] & 8 != 0) {
                                if (var791 < 0 || var791 >= var51.wid || var804 + 1 < 0 || var804 + 1 >= var51.hei || var51.collisions[var791 + (var804 + 1) * var51.wid] & 1 != 0) {
                                    var57 = var791 >= 0 && var791 < var51.wid && var804 - 1 >= 0 && var804 - 1 < var51.hei && var51.collisions[var791 + (var804 - 1) * var51.wid] & 512 != 0;
                                } else {
                                    var57 = true;
                                }
                            } else {
                                var57 = false;
                            }
                        } else {
                            var57 = false;
                        }
                    } else {
                        var57 = false;
                    }
                }
                var var58: Bool;
                if (!var57) {
                    var var1003: LevelMap;
                    if (owner3._level == null) {
                        var1003 = null;
                    } else {
                        var1003 = owner3._level.map;
                    }
                    var var1005: Int;
                    var1005 = cast(var37, Int);
                    var var1008: Int;
                    var1008 = var791 + var804 * var1003.wid;
                    if (var1008 >= var1003.fastSpots.length) {
                        var58 = false;
                    } else {
                        var var1013: SpotFlags;
                        var1013 = var1003.fastSpots[var1008];
                        if (var1013 != null) {
                            var var1017: Int;
                            if (var1005 > 31) {
                                var1017 = var1013.high;
                            } else {
                                var1017 = var1013.low;
                            }
                            var58 = var1017 & 1 << var1005 != 0;
                        } else {
                            var58 = false;
                        }
                    }
                } else {
                    var58 = true;
                }
                var1022 = !var58;
            } else {
                var1022 = true;
            }
            if (var1022) {
                return false;
            }
            var var1025: Int = var804 - var782;
            var var1026: Int = var791 - var769;
            var var1028: Int = (var1025 < 0 ? -var1025 : var1025);
            var var1030: Int = (var1026 < 0 ? -var1026 : var1026);
            var var1031: Bool = var1028 > var1030;
            if (var1028 > var1030) {
                var805 = var782;
                var45 = var769;
                var46 = var804;
                var47 = var791;
            }
            if (var46 < var805) {
                var var1032: Int;
                var1032 = var805;
                var805 = var46;
                var46 = var1032;
                var var1033: Int;
                var1033 = var45;
                var45 = var47;
                var47 = var1033;
            }
            var var1034: Int = var46 - var805;
            var var1035: Int = var47 - var45;
            var var1037: Int = Math.floor((var47 - var45 < 0 ? -var1035 : var1035));
            var var1041: Int = Math.floor(var1034 / 2.0);
            var var62: Int = var45;
            var var63: Int = (var45 < var47 ? 1 : -1);
            var var1042: Bool = true;
            if (var1031) {
                var var65: Int;
                var65 = var46 + 1;
                for (var1043 in var805...var65) {
                    var var1045: LevelMap;
                    if (var726._level == null) {
                        var1045 = null;
                    } else {
                        var1045 = var726._level.map;
                    }
                    var var1078: LevelMap;
                    var var1084: Array<Int>;
                    var var1085: Int;
                    var var1087: Int;
                    var var1089: Int;
                    var var71: Bool;
                    if (var62 >= 0 && var62 < var1045.wid && var1043 >= 0 && var1043 < var1045.hei) {
                        var var1064: Bool;
                        if (var62 >= 0 && var62 < var1045.wid && var1043 >= 0 && var1043 < var1045.hei) {
                            var wid2: Int;
                            wid2 = var1045.wid;
                            var1064 = var1045.collisions[var62 + var1043 * var1045.wid] & 1 != 0;
                        } else {
                            var1064 = true;
                        }
                        if (var1064) {
                            var wid3: Int;
                            wid3 = var1045.wid;
                            if (var1045.collisions[var62 + var1043 * var1045.wid] & 4 == 0) {
                                if (var725) {
                                    if (var726._level == null) {
                                        var1078 = null;
                                    } else {
                                        var1078 = var726._level.map;
                                    }
                                    if (var62 >= 0 && var62 < var1078.wid && var1043 >= 0 && var1043 < var1078.hei) {
                                        var1084 = var1078.collisions;
                                        var1085 = var1078.wid;
                                        var1087 = var62 + var1043 * var1085;
                                        var1089 = var1084[var1087];
                                        if (var1089 & 8 != 0) {
                                            if (var62 < 0 || var62 >= var1078.wid || var1043 + 1 < 0 || var1043 + 1 >= var1078.hei || var1078.collisions[var62 + (var1043 + 1) * var1078.wid] & 1 != 0) {
                                                var71 = var62 >= 0 && var62 < var1078.wid && var1043 - 1 >= 0 && var1043 - 1 < var1078.hei && var1078.collisions[var62 + (var1043 - 1) * var1078.wid] & 512 != 0;
                                            } else {
                                                var71 = true;
                                            }
                                        } else {
                                            var71 = false;
                                        }
                                    } else {
                                        var71 = false;
                                    }
                                } else {
                                    var71 = false;
                                }
                            } else {
                                var71 = true;
                            }
                        } else {
                            var71 = true;
                        }
                    } else {
                        if (var725) {
                            if (var726._level == null) {
                                var1078 = null;
                            } else {
                                var1078 = var726._level.map;
                            }
                            if (var62 >= 0 && var62 < var1078.wid && var1043 >= 0 && var1043 < var1078.hei) {
                                var1084 = var1078.collisions;
                                var1085 = var1078.wid;
                                var1087 = var62 + var1043 * var1085;
                                var1089 = var1084[var1087];
                                if (var1089 & 8 != 0) {
                                    if (var62 < 0 || var62 >= var1078.wid || var1043 + 1 < 0 || var1043 + 1 >= var1078.hei || var1078.collisions[var62 + (var1043 + 1) * var1078.wid] & 1 != 0) {
                                        var71 = var62 >= 0 && var62 < var1078.wid && var1043 - 1 >= 0 && var1043 - 1 < var1078.hei && var1078.collisions[var62 + (var1043 - 1) * var1078.wid] & 512 != 0;
                                    } else {
                                        var71 = true;
                                    }
                                } else {
                                    var71 = false;
                                }
                            } else {
                                var71 = false;
                            }
                        } else {
                            var71 = false;
                        }
                    }
                    var var73: Bool;
                    if (!var71) {
                        var var1132: LevelMap;
                        if (var726._level == null) {
                            var1132 = null;
                        } else {
                            var1132 = var726._level.map;
                        }
                        var var1134: Int;
                        var1134 = cast(var37, Int);
                        var wid4: Int;
                        wid4 = var1132.wid;
                        var var1137: Int;
                        var1137 = var62 + var1043 * var1132.wid;
                        if (var1137 >= var1132.fastSpots.length) {
                            var73 = false;
                        } else {
                            var fastSpots2: Array<SpotFlags>;
                            fastSpots2 = cast var1132.fastSpots;
                            var var1142: SpotFlags;
                            var1142 = var1132.fastSpots[var1137];
                            if (var1142 != null) {
                                var var1146: Int;
                                if (var1134 > 31) {
                                    var1146 = var1142.high;
                                } else {
                                    var1146 = var1142.low;
                                }
                                var73 = var1146 & 1 << var1134 != 0;
                            } else {
                                var73 = false;
                            }
                        }
                    } else {
                        var73 = true;
                    }
                    if (!var73) {
                        var1042 = false;
                        break;
                    }
                    var var1152: Int;
                    var1152 = var1041 - var1037;
                    var1041 = var1152;
                    if (var1152 < 0) {
                        var62 += var63;
                        var1041 += var1034;
                    }
                }
            } else {
                var var1158: Int;
                var1158 = var46 + 1;
                for (var1159 in var805...var1158) {
                    var var1161: LevelMap;
                    if (var726._level == null) {
                        var1161 = null;
                    } else {
                        var1161 = var726._level.map;
                    }
                    var var1197: LevelMap;
                    var var1203: Array<Int>;
                    var var1204: Int;
                    var var1206: Int;
                    var var1208: Int;
                    var var1252: Bool;
                    if (var1159 >= 0 && var1159 < var1161.wid && var62 >= 0 && var62 < var1161.hei) {
                        var var1183: Bool;
                        if (var1159 >= 0 && var1159 < var1161.wid && var62 >= 0 && var62 < var1161.hei) {
                            var wid5: Int;
                            wid5 = var1161.wid;
                            var1183 = var1161.collisions[var1159 + var62 * var1161.wid] & 1 != 0;
                        } else {
                            var1183 = true;
                        }
                        if (var1183) {
                            var wid6: Int;
                            wid6 = var1161.wid;
                            if (var1161.collisions[var1159 + var62 * var1161.wid] & 4 == 0) {
                                if (var725) {
                                    if (var726._level == null) {
                                        var1197 = null;
                                    } else {
                                        var1197 = var726._level.map;
                                    }
                                    if (var1159 >= 0 && var1159 < var1197.wid && var62 >= 0 && var62 < var1197.hei) {
                                        var1203 = var1197.collisions;
                                        var1204 = var1197.wid;
                                        var1206 = var1159 + var62 * var1204;
                                        var1208 = var1203[var1206];
                                        if (var1208 & 8 != 0) {
                                            if (var1159 < 0 || var1159 >= var1197.wid || var62 + 1 < 0 || var62 + 1 >= var1197.hei || var1197.collisions[var1159 + (var62 + 1) * var1197.wid] & 1 != 0) {
                                                var1252 = var1159 >= 0 && var1159 < var1197.wid && var62 - 1 >= 0 && var62 - 1 < var1197.hei && var1197.collisions[var1159 + (var62 - 1) * var1197.wid] & 512 != 0;
                                            } else {
                                                var1252 = true;
                                            }
                                        } else {
                                            var1252 = false;
                                        }
                                    } else {
                                        var1252 = false;
                                    }
                                } else {
                                    var1252 = false;
                                }
                            } else {
                                var1252 = true;
                            }
                        } else {
                            var1252 = true;
                        }
                    } else {
                        if (var725) {
                            if (var726._level == null) {
                                var1197 = null;
                            } else {
                                var1197 = var726._level.map;
                            }
                            if (var1159 >= 0 && var1159 < var1197.wid && var62 >= 0 && var62 < var1197.hei) {
                                var1203 = var1197.collisions;
                                var1204 = var1197.wid;
                                var1206 = var1159 + var62 * var1204;
                                var1208 = var1203[var1206];
                                if (var1208 & 8 != 0) {
                                    if (var1159 < 0 || var1159 >= var1197.wid || var62 + 1 < 0 || var62 + 1 >= var1197.hei || var1197.collisions[var1159 + (var62 + 1) * var1197.wid] & 1 != 0) {
                                        var1252 = var1159 >= 0 && var1159 < var1197.wid && var62 - 1 >= 0 && var62 - 1 < var1197.hei && var1197.collisions[var1159 + (var62 - 1) * var1197.wid] & 512 != 0;
                                    } else {
                                        var1252 = true;
                                    }
                                } else {
                                    var1252 = false;
                                }
                            } else {
                                var1252 = false;
                            }
                        } else {
                            var1252 = false;
                        }
                    }
                    var var1262: Bool;
                    if (!var1252) {
                        var var1254: LevelMap;
                        if (var726._level == null) {
                            var1254 = null;
                        } else {
                            var1254 = var726._level.map;
                        }
                        var var1256: Int;
                        var1256 = cast(var37, Int);
                        var wid7: Int;
                        wid7 = var1254.wid;
                        var var1259: Int;
                        var1259 = var1159 + var62 * var1254.wid;
                        if (var1259 >= var1254.fastSpots.length) {
                            var1262 = false;
                        } else {
                            var fastSpots3: Array<SpotFlags>;
                            fastSpots3 = cast var1254.fastSpots;
                            var var1265: SpotFlags;
                            var1265 = var1254.fastSpots[var1259];
                            if (var1265 != null) {
                                var var1269: Int;
                                if (var1256 > 31) {
                                    var1269 = var1265.high;
                                } else {
                                    var1269 = var1265.low;
                                }
                                var1262 = var1269 & 1 << var1256 != 0;
                            } else {
                                var1262 = false;
                            }
                        }
                    } else {
                        var1262 = true;
                    }
                    if (!var1262) {
                        var1042 = false;
                        break;
                    }
                    var var1275: Int;
                    var1275 = var1041 - var1037;
                    var1041 = var1275;
                    if (var1275 < 0) {
                        var62 += var63;
                        var1041 += var1034;
                    }
                }
            }
            return var1042;
        }
        var var1279: Int = var769;
        var var1280: Int = var782;
        var var1281: Int = var791;
        var var1282: Int = var804;
        var var74: ((Int, Int) -> Bool);
        if (throughOneWays) {
            var74 = owner3.isPositionEmptyWithoutOneWay;
        } else {
            var74 = owner3.isPositionEmpty;
        }
        var var1287: Int;
        var var1289: Int;
        if (var74(var769, var782) && var74(var791, var804)) {
            var var1286: Int = var804 - var782;
            var1287 = var791 - var769;
            var1289 = (var1286 < 0 ? -var1286 : var1286);
        } else {
            return false;
        }
        var var1291: Int = (var1287 < 0 ? -var1287 : var1287);
        var var1292: Bool = var1289 > var1291;
        if (var1289 > var1291) {
            var1279 = var782;
            var1280 = var769;
            var1281 = var804;
            var1282 = var791;
        }
        if (var1281 < var1279) {
            var var1293: Int = var1279;
            var1279 = var1281;
            var1281 = var1293;
            var var1294: Int = var1280;
            var1280 = var1282;
            var1282 = var1294;
        }
        var var1295: Int = var1281 - var1279;
        var var1296: Int = var1282 - var1280;
        var var1300: Int = Math.floor((var1282 - var1280 < 0 ? -var1296 : var1296));
        var var1304: Int = Math.floor(var1295 / 2.0);
        var var1305: Int = var1280;
        var var1306: Int = (var1280 < var1282 ? 1 : -1);
        var var1307: Bool = true;
        if (var1292) {
            var var1310: Int = var1281 + 1;
            for (var1311 in var1279...var1310) {
                var var1312: Bool;
                var1312 = var74(var1305, var1311);
                if (!var1312) {
                    var1307 = false;
                    break;
                }
                var var1314: Int;
                var1314 = var1304 - var1300;
                var1304 = var1314;
                if (var1314 < 0) {
                    var1305 += var1306;
                    var1304 += var1295;
                }
            }
        } else {
            var var1320: Int = var1281 + 1;
            for (var1321 in var1279...var1320) {
                var var1322: Bool;
                var1322 = var74(var1321, var1305);
                if (!var1322) {
                    var1307 = false;
                    break;
                }
                var var1324: Int;
                var1324 = var1304 - var1300;
                var1304 = var1324;
                if (var1324 < 0) {
                    var1305 += var1306;
                    var1304 += var1295;
                }
            }
        }
        return var1307;
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        var animId: String = null;
        var var5: Int = Type.enumIndex(this.currentNailAttackType);
        var var25: Bool;
        var walkOnGround: Bool;
        var var174: Bool;
        switch (var5) {
            case 0:
                var owner2: en.Hero = this.owner;
                if (owner2._level != null) {
                    var var10: LevelMap;
                    if (owner2._level == null) {
                        var10 = null;
                    } else {
                        var10 = owner2._level.map;
                    }
                    if (var10 != null) {
                        var var52: LevelMap;
                        if (owner2._level == null) {
                            var52 = null;
                        } else {
                            var52 = owner2._level.map;
                        }
                        var cx2: Int;
                        cx2 = owner2.cx;
                        var var55: Int;
                        var55 = owner2.cy + 1;
                        var var77: LevelMap;
                        var var79: Int;
                        var var80: Int;
                        if (cx2 < 0 || cx2 >= var52.wid || var55 < 0 || var55 >= var52.hei || var52.collisions[cx2 + var55 * var52.wid] & 1 != 0) {
                            var yr2: Float;
                            yr2 = owner2.yr;
                            var var15: LevelMap;
                            if (owner2._level == null) {
                                var15 = null;
                            } else {
                                var15 = owner2._level.map;
                            }
                            var groundYr: Float;
                            groundYr = var15.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                            if (yr2 >= groundYr && owner2.dy == 0.0) {
                                var25 = true;
                            } else {
                                if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                    if (owner2._level == null) {
                                        var77 = null;
                                    } else {
                                        var77 = owner2._level.map;
                                    }
                                    var79 = owner2.cx;
                                    var80 = owner2.cy;
                                    var25 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                                } else {
                                    var25 = false;
                                }
                            }
                        } else {
                            if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    var77 = null;
                                } else {
                                    var77 = owner2._level.map;
                                }
                                var79 = owner2.cx;
                                var80 = owner2.cy;
                                var25 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                            } else {
                                var25 = false;
                            }
                        }
                    } else {
                        var25 = false;
                    }
                } else {
                    var25 = false;
                }
                if (var25) {
                    var ownerDx: Float;
                    ownerDx = this.owner.dx;
                    walkOnGround = (ownerDx < 0.0 ? -ownerDx : ownerDx) <= this.owner.runSpd * 0.25;
                } else {
                    walkOnGround = false;
                }
                animId = '${cinf.animId}_${(walkOnGround ? "stand" : "run")}';
            case 1:
                var var108: String = "" + cinf.animId + "_";
                var owner3: en.Hero = this.owner;
                if (owner3._level != null) {
                    var var112: LevelMap;
                    if (owner3._level == null) {
                        var112 = null;
                    } else {
                        var112 = owner3._level.map;
                    }
                    if (var112 != null) {
                        var var115: LevelMap;
                        if (owner3._level == null) {
                            var115 = null;
                        } else {
                            var115 = owner3._level.map;
                        }
                        var cx3: Int;
                        cx3 = owner3.cx;
                        var var120: Int;
                        var120 = owner3.cy + 1;
                        var var154: LevelMap;
                        var var156: Int;
                        var var157: Int;
                        if (cx3 < 0 || cx3 >= var115.wid || var120 < 0 || var120 >= var115.hei || var115.collisions[cx3 + var120 * var115.wid] & 1 != 0) {
                            var yr3: Float;
                            yr3 = owner3.yr;
                            var var140: LevelMap;
                            if (owner3._level == null) {
                                var140 = null;
                            } else {
                                var140 = owner3._level.map;
                            }
                            var groundYr2: Float;
                            groundYr2 = var140.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                            if (yr3 >= groundYr2 && owner3.dy == 0.0) {
                                var174 = true;
                            } else {
                                if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                    if (owner3._level == null) {
                                        var154 = null;
                                    } else {
                                        var154 = owner3._level.map;
                                    }
                                    var156 = owner3.cx;
                                    var157 = owner3.cy;
                                    var174 = var156 >= 0 && var156 < var154.wid && var157 >= 0 && var157 < var154.hei && var154.collisions[var156 + var157 * var154.wid] & 512 != 0;
                                } else {
                                    var174 = false;
                                }
                            }
                        } else {
                            if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                if (owner3._level == null) {
                                    var154 = null;
                                } else {
                                    var154 = owner3._level.map;
                                }
                                var156 = owner3.cx;
                                var157 = owner3.cy;
                                var174 = var156 >= 0 && var156 < var154.wid && var157 >= 0 && var157 < var154.hei && var154.collisions[var156 + var157 * var154.wid] & 512 != 0;
                            } else {
                                var174 = false;
                            }
                        }
                    } else {
                        var174 = false;
                    }
                } else {
                    var174 = false;
                }
                animId = var108 + (var174 ? "ground" : "air");
            case 2:
                animId = cinf.animId;
        }
        if (animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(animId, null, null).stopOnLastFrame();
            var var181: Float;
            if (cinf.animSpd != null) {
                var cinfAnimSpd: Float;
                cinfAnimSpd = cast(cinf.animSpd, Float);
                var181 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
            } else {
                var181 = 1.0;
            }
            var var184: Float = var181 * super.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = var184;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; }): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null, false, null, null);
        }
        if (cinf.fxId != null) {
            var fxId: String = null;
            var var11: Int = Type.enumIndex(this.currentNailAttackType);
            var owner2: en.Hero;
            var var30: Bool;
            var walkOnGround: Bool;
            var var105: String;
            var owner3: en.Hero;
            var var171: Bool;
            switch (var11) {
                case 0:
                    owner2 = this.owner;
                    if (owner2._level != null) {
                        var var16: LevelMap;
                        if (owner2._level == null) {
                            var16 = null;
                        } else {
                            var16 = owner2._level.map;
                        }
                        if (var16 != null) {
                            var var48: LevelMap;
                            if (owner2._level == null) {
                                var48 = null;
                            } else {
                                var48 = owner2._level.map;
                            }
                            var cx2: Int;
                            cx2 = owner2.cx;
                            var var51: Int;
                            var51 = owner2.cy + 1;
                            var var74: LevelMap;
                            var var76: Int;
                            var var77: Int;
                            if (cx2 < 0 || cx2 >= var48.wid || var51 < 0 || var51 >= var48.hei || var48.collisions[cx2 + var51 * var48.wid] & 1 != 0) {
                                var yr2: Float;
                                yr2 = owner2.yr;
                                var var20: LevelMap;
                                if (owner2._level == null) {
                                    var20 = null;
                                } else {
                                    var20 = owner2._level.map;
                                }
                                var groundYr: Float;
                                groundYr = var20.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                                if (yr2 >= groundYr && owner2.dy == 0.0) {
                                    var30 = true;
                                } else {
                                    if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                        if (owner2._level == null) {
                                            var74 = null;
                                        } else {
                                            var74 = owner2._level.map;
                                        }
                                        var76 = owner2.cx;
                                        var77 = owner2.cy;
                                        var30 = var76 >= 0 && var76 < var74.wid && var77 >= 0 && var77 < var74.hei && var74.collisions[var76 + var77 * var74.wid] & 512 != 0;
                                    } else {
                                        var30 = false;
                                    }
                                }
                            } else {
                                if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                    if (owner2._level == null) {
                                        var74 = null;
                                    } else {
                                        var74 = owner2._level.map;
                                    }
                                    var76 = owner2.cx;
                                    var77 = owner2.cy;
                                    var30 = var76 >= 0 && var76 < var74.wid && var77 >= 0 && var77 < var74.hei && var74.collisions[var76 + var77 * var74.wid] & 512 != 0;
                                } else {
                                    var30 = false;
                                }
                            }
                        } else {
                            var30 = false;
                        }
                    } else {
                        var30 = false;
                    }
                    if (var30) {
                        var ownerDx: Float;
                        ownerDx = this.owner.dx;
                        walkOnGround = (ownerDx < 0.0 ? -ownerDx : ownerDx) <= this.owner.runSpd * 0.25;
                    } else {
                        walkOnGround = false;
                    }
                    fxId = '${cinf.fxId}_${(walkOnGround ? "stand" : "run")}';
                case 1:
                    var105 = "" + cinf.fxId + "_";
                    owner3 = this.owner;
                    if (owner3._level != null) {
                        var var109: LevelMap;
                        if (owner3._level == null) {
                            var109 = null;
                        } else {
                            var109 = owner3._level.map;
                        }
                        if (var109 != null) {
                            var var112: LevelMap;
                            if (owner3._level == null) {
                                var112 = null;
                            } else {
                                var112 = owner3._level.map;
                            }
                            var cx3: Int;
                            cx3 = owner3.cx;
                            var var117: Int;
                            var117 = owner3.cy + 1;
                            var var151: LevelMap;
                            var var153: Int;
                            var var154: Int;
                            if (cx3 < 0 || cx3 >= var112.wid || var117 < 0 || var117 >= var112.hei || var112.collisions[cx3 + var117 * var112.wid] & 1 != 0) {
                                var yr3: Float;
                                yr3 = owner3.yr;
                                var var137: LevelMap;
                                if (owner3._level == null) {
                                    var137 = null;
                                } else {
                                    var137 = owner3._level.map;
                                }
                                var groundYr2: Float;
                                groundYr2 = var137.getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr);
                                if (yr3 >= groundYr2 && owner3.dy == 0.0) {
                                    var171 = true;
                                } else {
                                    if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                        if (owner3._level == null) {
                                            var151 = null;
                                        } else {
                                            var151 = owner3._level.map;
                                        }
                                        var153 = owner3.cx;
                                        var154 = owner3.cy;
                                        var171 = var153 >= 0 && var153 < var151.wid && var154 >= 0 && var154 < var151.hei && var151.collisions[var153 + var154 * var151.wid] & 512 != 0;
                                    } else {
                                        var171 = false;
                                    }
                                }
                            } else {
                                if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                                    if (owner3._level == null) {
                                        var151 = null;
                                    } else {
                                        var151 = owner3._level.map;
                                    }
                                    var153 = owner3.cx;
                                    var154 = owner3.cy;
                                    var171 = var153 >= 0 && var153 < var151.wid && var154 >= 0 && var154 < var151.hei && var151.collisions[var153 + var154 * var151.wid] & 512 != 0;
                                } else {
                                    var171 = false;
                                }
                            }
                        } else {
                            var171 = false;
                        }
                    } else {
                        var171 = false;
                    }
                    fxId = var105 + (var171 ? "ground" : "air");
                case 2:
                    fxId = cinf.fxId;
            }
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), fxId, null, null);
        }
    }

    public override function isPlayingAttackAnim(): Bool {
        return false;
    }

    public function dirInputValueHorizontal(): Float {
        var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
        var var3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(null);
        var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
        var var52: Float;
        if (!ownerController.manualLock && !ownerController.parent.isLocked && (ownerController.parent.exclusiveId == null || ownerController.parent.exclusiveId == ownerController.id) && !(Sys.time() < ownerController.parent.suspendTimer)) {
            var parent3: tool.Controller = ownerController.parent;
            var var21: Int = parent3.get_bindings().primary[11];
            var var60: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var21 >= 0) {
                var60 = hxd.Key.isDown(var21);
            } else {
                var60 = false;
            }
            var var26: Bool;
            if (!var60) {
                var var64: Int;
                var64 = parent3.get_bindings().secondary[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var64 >= 0) {
                    var26 = hxd.Key.isDown(var64);
                } else {
                    var26 = false;
                }
            } else {
                var26 = true;
            }
            var var28: Bool;
            if (!var26) {
                var var76: Int;
                var76 = parent3.get_bindings().third[11];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var76 >= 0) {
                    var28 = hxd.Key.isDown(var76);
                } else {
                    var28 = false;
                }
            } else {
                var28 = true;
            }
            if (!(!var28 && !parent3.padIsDown(parent3.get_bindings().padA[11]) && !parent3.padIsDown(parent3.get_bindings().padB[11])) || parent3.padIsDown(parent3.get_bindings().padC[11])) {
                var52 = -1.0 * var3;
            } else {
                var parent2: tool.Controller;
                parent2 = ownerController.parent;
                var var115: Int;
                var115 = parent2.get_bindings().primary[13];
                var var125: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var115 >= 0) {
                    var125 = hxd.Key.isDown(var115);
                } else {
                    var125 = false;
                }
                var var31: Bool;
                if (!var125) {
                    var var129: Int;
                    var129 = parent2.get_bindings().secondary[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var129 >= 0) {
                        var31 = hxd.Key.isDown(var129);
                    } else {
                        var31 = false;
                    }
                } else {
                    var31 = true;
                }
                var var33: Bool;
                if (!var31) {
                    var var141: Int;
                    var141 = parent2.get_bindings().third[13];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var141 >= 0) {
                        var33 = hxd.Key.isDown(var141);
                    } else {
                        var33 = false;
                    }
                } else {
                    var33 = true;
                }
                if (!(!var33 && !parent2.padIsDown(parent2.get_bindings().padA[13]) && !parent2.padIsDown(parent2.get_bindings().padB[13])) || parent2.padIsDown(parent2.get_bindings().padC[13])) {
                    var52 = 1.0 * var3;
                } else {
                    if (ownerController.parent.gc == null) {
                        var52 = 0.0;
                    } else {
                        var var179: Float;
                        var179 = 0.0;
                        for (var183 in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = ownerController.parent.gc;
                            var var189: Float;
                            if (leftDeadZone2 == null) {
                                var189 = -1.0;
                            } else {
                                var var190: Float;
                                var190 = cast(leftDeadZone2, Float);
                                var189 = (var190 < 0.0 ? 0.0 : (var190 > 1.0 ? 1.0 : var190));
                            }
                            var var208: Float;
                            if (parentGc.device != null) {
                                var var193: Int;
                                var193 = GamePad.MAPPING[var183];
                                var var202: Float;
                                if (var193 > -1 && var193 < parentGc.device.values.length) {
                                    var202 = parentGc.device.values[var193];
                                } else {
                                    var202 = 0.0;
                                }
                                var var207: Float;
                                if (var189 < 0.0) {
                                    var207 = parentGc.deadZone;
                                } else {
                                    var207 = var189;
                                }
                                var208 = (-var207 < var202 && var202 < var207 ? 0.0 : var202);
                            } else {
                                var208 = 0.0;
                            }
                            var179 += var208;
                        }
                        var52 = var179 * var3;
                    }
                }
            }
        } else {
            var52 = 0.0;
        }
        return var52;
    }

    public function dirInputValueVertical(): Float {
        var ownerController: tool.Controller.ControllerAccess = this.owner.controller;
        var var3: Int = (Main.ME.options.invertPlayerMovements ? -1 : 1);
        var movementSticks: Array<Int> = ownerController.getMovementSticks(true);
        var leftDeadZone2: Null<Float> = ownerController.leftDeadZone;
        var var53: Float;
        if (!ownerController.manualLock && !ownerController.parent.isLocked && (ownerController.parent.exclusiveId == null || ownerController.parent.exclusiveId == ownerController.id) && !(Sys.time() < ownerController.parent.suspendTimer)) {
            var parent3: tool.Controller = ownerController.parent;
            var var21: Int = parent3.get_bindings().primary[12];
            var var61: Bool;
            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var21 >= 0) {
                var61 = hxd.Key.isDown(var21);
            } else {
                var61 = false;
            }
            var var26: Bool;
            if (!var61) {
                var var65: Int;
                var65 = parent3.get_bindings().secondary[12];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var65 >= 0) {
                    var26 = hxd.Key.isDown(var65);
                } else {
                    var26 = false;
                }
            } else {
                var26 = true;
            }
            var var28: Bool;
            if (!var26) {
                var var77: Int;
                var77 = parent3.get_bindings().third[12];
                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var77 >= 0) {
                    var28 = hxd.Key.isDown(var77);
                } else {
                    var28 = false;
                }
            } else {
                var28 = true;
            }
            if (!(!var28 && !parent3.padIsDown(parent3.get_bindings().padA[12]) && !parent3.padIsDown(parent3.get_bindings().padB[12])) || parent3.padIsDown(parent3.get_bindings().padC[12])) {
                var53 = -1.0 * var3;
            } else {
                var parent2: tool.Controller;
                parent2 = ownerController.parent;
                var var116: Int;
                var116 = parent2.get_bindings().primary[10];
                var var126: Bool;
                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var116 >= 0) {
                    var126 = hxd.Key.isDown(var116);
                } else {
                    var126 = false;
                }
                var var31: Bool;
                if (!var126) {
                    var var130: Int;
                    var130 = parent2.get_bindings().secondary[10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var130 >= 0) {
                        var31 = hxd.Key.isDown(var130);
                    } else {
                        var31 = false;
                    }
                } else {
                    var31 = true;
                }
                var var33: Bool;
                if (!var31) {
                    var var142: Int;
                    var142 = parent2.get_bindings().third[10];
                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var142 >= 0) {
                        var33 = hxd.Key.isDown(var142);
                    } else {
                        var33 = false;
                    }
                } else {
                    var33 = true;
                }
                if (!(!var33 && !parent2.padIsDown(parent2.get_bindings().padA[10]) && !parent2.padIsDown(parent2.get_bindings().padB[10])) || parent2.padIsDown(parent2.get_bindings().padC[10])) {
                    var53 = 1.0 * var3;
                } else {
                    if (ownerController.parent.gc == null) {
                        var53 = 0.0;
                    } else {
                        var var180: Float;
                        var180 = 0.0;
                        for (var184 in movementSticks) {
                            var parentGc: GamePad;
                            parentGc = ownerController.parent.gc;
                            var var190: Float;
                            if (leftDeadZone2 == null) {
                                var190 = -1.0;
                            } else {
                                var var191: Float;
                                var191 = cast(leftDeadZone2, Float);
                                var190 = (var191 < 0.0 ? 0.0 : (var191 > 1.0 ? 1.0 : var191));
                            }
                            var var209: Float;
                            if (parentGc.device != null) {
                                var var194: Int;
                                var194 = GamePad.MAPPING[var184];
                                var var203: Float;
                                if (var194 > -1 && var194 < parentGc.device.values.length) {
                                    var203 = parentGc.device.values[var194];
                                } else {
                                    var203 = 0.0;
                                }
                                var var208: Float;
                                if (var190 < 0.0) {
                                    var208 = parentGc.deadZone;
                                } else {
                                    var208 = var190;
                                }
                                var209 = (-var208 < var203 && var203 < var208 ? 0.0 : var203);
                            } else {
                                var209 = 0.0;
                            }
                            var180 += var209;
                        }
                        var53 = var180 * var3;
                    }
                }
            }
        } else {
            var53 = 0.0;
        }
        return var53;
    }

    public override function onBeforeCurSkillPrepare(): Void {
        var horInputValue: Float = this.dirInputValueHorizontal();
        var verInputValue: Float = this.dirInputValueVertical();
        var isHorizontalInput: Bool = (verInputValue < 0.0 ? -verInputValue : verInputValue) < cast(this.itemInf.props.ang, Float);
        var attackType: tool.weap.PureNailAttackType = tool.weap.PureNailAttackType.PureNailHorizontal;
        if (!isHorizontalInput) {
            if (verInputValue > 0.0) {
                attackType = tool.weap.PureNailAttackType.PureNailUp;
            } else {
                var owner2: en.Hero;
                owner2 = this.owner;
                var var28: Bool;
                if (owner2._level != null) {
                    var var15: LevelMap;
                    if (owner2._level == null) {
                        var15 = null;
                    } else {
                        var15 = owner2._level.map;
                    }
                    if (var15 != null) {
                        var var34: LevelMap;
                        if (owner2._level == null) {
                            var34 = null;
                        } else {
                            var34 = owner2._level.map;
                        }
                        var cx2: Int;
                        cx2 = owner2.cx;
                        var var36: Int;
                        var36 = owner2.cy + 1;
                        var var60: LevelMap;
                        var var62: Int;
                        var var63: Int;
                        if (cx2 < 0 || cx2 >= var34.wid || var36 < 0 || var36 >= var34.hei || var34.collisions[cx2 + var36 * var34.wid] & 1 != 0) {
                            var yr2: Float;
                            yr2 = owner2.yr;
                            var var20: LevelMap;
                            if (owner2._level == null) {
                                var20 = null;
                            } else {
                                var20 = owner2._level.map;
                            }
                            var groundYr: Float;
                            groundYr = var20.getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr);
                            if (yr2 >= groundYr && owner2.dy == 0.0) {
                                var28 = true;
                            } else {
                                if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                    if (owner2._level == null) {
                                        var60 = null;
                                    } else {
                                        var60 = owner2._level.map;
                                    }
                                    var62 = owner2.cx;
                                    var63 = owner2.cy;
                                    var28 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                                } else {
                                    var28 = false;
                                }
                            }
                        } else {
                            if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                                if (owner2._level == null) {
                                    var60 = null;
                                } else {
                                    var60 = owner2._level.map;
                                }
                                var62 = owner2.cx;
                                var63 = owner2.cy;
                                var28 = var62 >= 0 && var62 < var60.wid && var63 >= 0 && var63 < var60.hei && var60.collisions[var62 + var63 * var60.wid] & 512 != 0;
                            } else {
                                var28 = false;
                            }
                        }
                    } else {
                        var28 = false;
                    }
                } else {
                    var28 = false;
                }
                if (!var28) {
                    attackType = tool.weap.PureNailAttackType.PureNailDown;
                }
            }
        }
        var var79: Int = Type.enumIndex(attackType);
        switch (var79) {
            case 0:
                var79 = (super.get_cycle() <= 1 && super.get_cycle() != 0 ? 1 : 0);
            case 1:
                var79 = 2;
            case 2:
                var79 = 3;
        }
        super.set_cycle(var79);
        this.currentNailAttackType = attackType;
    }

    public override function airControlOwner(): Void {
        var ok: Bool = this.wInfos.airControlAlways;
        if (ok) {
            this.owner.airControl();
        }
    }

    public override function isReady(): Bool {
        if (super.isReady()) {
            return !this.owner.cd.fastCheck.exists(1421869056);
        }
        return false;
    }
}
