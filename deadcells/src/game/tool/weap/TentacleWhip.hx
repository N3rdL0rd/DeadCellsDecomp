// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.AnimInstance;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.DefLighted;
import shader.DirLighted;
import shader.NormalMap;

class TentacleWhip extends tool.Cooldown.Weapon {
    public var hookX: Null<Float>;
    public var spr: HSprite;
    public var cinf: Rows.StrikeRow;
    public var chain: tool.HookChain;
    public var lastGrapX: Float;
    public var sprLevel: pr.Level;
    public var lastX: Float;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.lastX = 0.0;
        this.lastGrapX = -1.0;
        this.hookX = null;
        super(o, i);
        var get2: SpriteLib = Assets.lib.get("atlas/TentacleWhip.atlas");
        var dpRoomFrontHero: Int = Const.DP_ROOM_FRONT_HERO;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        this.initSprite(get2, null, 0.5, 0.5, dpRoomFrontHero, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/TentacleWhip0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprLevel = this.owner._level;
        this.spr.set_visible(false);
    }

    public override function prepare(attackSpeed: Float): Void {
        if (super.get_cycle() != 2 && (this.owner.cd.fastCheck.exists(1241513984 | (this.item.permanentId & 2097151)) || this.owner.cd.fastCheck.exists(1455423488 | (this.item.permanentId & 2097151)))) {
            super.set_cycle(2);
            this.stopPull();
        }
        super.prepare(attackSpeed);
    }

    public override function isReady(): Bool {
        var castingTentacle: Bool = this.skills[0].chargeF > 0.0 || this.chain != null;
        return (super.isReady() ? !castingTentacle : false);
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            super.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        } else {
            this.cinf = cinf;
            this.spr.set_visible(true);
            var spr2: HSprite = this.spr;
            spr2.scaleX = this.owner.dir;
            this.owner.spr.get_anim().pauseCurrentAnim();
            var spr3: HSprite = this.spr;
            var owner2: en.Hero = this.owner;
            var x: Float = (owner2.cx + owner2.xr) * 24.0 + cast(cinf.fxProps.fxOffset[0], Float) * this.owner.dir;
            var owner3: en.Hero = this.owner;
            var y: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 + cast(cinf.fxProps.fxOffset[1], Float);
            spr3.x = x;
            spr3.y = y;
            var play: AnimManager = this.spr.get_anim().play("TentacleOut", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                var stack: AnimInstance;
                stack = play.stack[play.stack.length - 1];
                var propsSpeed: Null<Float>;
                propsSpeed = cinf.props.speed;
                stack.speed = cast(propsSpeed, Float);
            }
        }
    }

    public override function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        super.dynOnInterrupt(s, r);
        this.spr.set_visible(false);
        if (this.chain != null) {
            this.chain.destroyed = true;
        }
        this.chain = null;
    }

    public function launchTentacle(cinf: Rows.StrikeRow): Void {
        this.chain = new tool.HookChain(this.owner, "hookChain", "kunai", cast(cinf.props.range, Float) * 24.0, () -> pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068));
        this.chain.item = this.item;
        this.chain.visible = false;
        this.chain.audible = false;
        this.chain.hookRadius = 7.0;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.addTag(7);
        a.addTag(14);
        var value: LevelMap;
        this.chain.onUpdateCb = function() {
        var e: tool.Team.TeamIterator;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        if (this.chain == null) {
            this.lastGrapX = -1.0;
            return;
        }
        var arg0Owner: en.Hero = this.owner;
        if (arg0Owner._team == null) {
            e = null;
        } else {
            var team: tool.Team = arg0Owner._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if ((!Std.is(e1, en.Mob) && e1.canBeHitBy(this.owner) && this.owner.isOpponent(e1)) && (e1.affects[3].length <= 0)) {
                var cdInst: Float = e1.cx - this.owner.cx;
                flag = (cdInst < 0.0 ? -cdInst : cdInst) < 15.0;
            } else {
                flag = false;
            }
            if (flag) {
                var value2: Float = e1.cy - this.owner.cy;
                flag2 = (value2 < 0.0 ? -value2 : value2) < 5.0;
            } else {
                flag2 = false;
            }
            if (flag2) {
                var arg0Chain: tool.HookChain = this.chain;
                var value3: Float = arg0Chain.owner.get_shootX() + arg0Chain.dir * arg0Chain.maxChainLength * arg0Chain.ratio;
                var shootY: Float = this.chain.owner.get_shootY();
                var value4: Float = (e1.cx + e1.xr) * 24.0;
                var value: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                if (!(Math.sqrt((value4 - value3) * (value4 - value3) + (value - shootY) * (value - shootY)) <= e1.radius + this.chain.hookRadius)) {
                    var arg0Chain2: tool.HookChain = this.chain;
                    var value5: Float = (e1.cx + e1.xr) * 24.0 - (arg0Chain2.owner.get_shootX() + arg0Chain2.dir * arg0Chain2.maxChainLength * arg0Chain2.ratio);
                    var value6: Float = (e1.cx + e1.xr) * 24.0 - this.lastGrapX;
                    flag3 = (value5 > 0.0 ? 1 : (value5 < 0.0 ? -1 : 0)) != (value6 > 0.0 ? 1 : (value6 < 0.0 ? -1 : 0)) && this.chain.owner.get_shootY() >= (e1.cy + e1.yr) * 24.0 - e1.hei && this.chain.owner.get_shootY() <= (e1.cy + e1.yr) * 24.0;
                } else {
                    flag3 = true;
                }
            } else {
                flag3 = false;
            }
            if (flag3) {
                tool.atk.AttackUtils.hit(tool.atk.AttackUtils.createFromHeroWeapon(this, null), e1);
            }
        }
        var arg0Chain3: tool.HookChain = this.chain;
        this.lastGrapX = arg0Chain3.owner.get_shootX() + arg0Chain3.dir * arg0Chain3.maxChainLength * arg0Chain3.ratio;
    };
        this.chain.onHook = function(entity: Entity): Void {
            if (this.chain == null) {
                return;
            }
            this.owner._level.fx.hooked(this.chain, true);
            this.owner.spr.get_anim().resumeCurrentAnim();
            var setPlayRatio: AnimManager = this.spr.get_anim().play("TentacleIn", null, null).setPlayRatio(1.0 - this.chain.ratio);
            if (!setPlayRatio.destroyed && setPlayRatio.stack.length > 0) {
                setPlayRatio.stack[setPlayRatio.stack.length - 1].speed = cast((cinf.props.speed : Null<Float>), Float);
            }
            setPlayRatio.onEnd(() -> this.spr.set_visible(false));
            this.playHitSfx(null, null, (null : Null<Bool>), null, null);
            if (Std.is(entity, en.Mob)) {
                var owner3: en.Hero = this.owner;
                var value7: Float;
                var value8: Float;
                if (entity == null) {
                    value7 = 99999.0;
                } else {
                    var value9: Float;
                    if (entity == null) {
                        value9 = 99999.0;
                    } else {
                        var value10: Float = owner3.cx + owner3.xr - (entity.cx + entity.xr);
                        value8 = owner3.cy + owner3.yr - 0.020833333333333332 * owner3.hei - (entity.cy + entity.yr - 0.020833333333333332 * entity.hei);
                        value9 = value10 * value10 + value8 * value8;
                    }
                    value7 = Math.sqrt(value9);
                }
                var team: Float = cast(cinf.props.limit, Float);
                var flag4: Bool;
                if (!(team < value7)) {
                    var owner2: en.Hero = this.owner;
                    var flag5: Bool;
                    flag5 = (owner2._level != null) && ((owner2._level == null ? null : owner2._level.map) != null) && (((owner2._level == null ? null : owner2._level.map)).hasColl(owner2.cx, owner2.cy + 1) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0 || !owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1 && ({ var levelMap: LevelMap = (owner2._level == null ? null : owner2._level.map); var cx: Int = owner2.cx; var cy: Int = owner2.cy; cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0; }));
                    flag4 = !flag5;
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    var owner4: en.Hero = this.owner;
                    var flag6: Bool;
                    flag6 = (owner4._level != null) && ((owner4._level == null ? null : owner4._level.map) != null) && ((owner4._level == null ? null : owner4._level.map).hasColl(owner4.cx, owner4.cy + 1) && owner4.yr >= (owner4._level == null ? null : owner4._level.map).getGroundYr(owner4.cx, owner4.cy, owner4.xr, owner4.yr) && owner4.dy == 0.0 || !owner4.ignoreSlopes && Math.abs(owner4.dy) < 0.1 && ({ var levelMap2: LevelMap = (owner4._level == null ? null : owner4._level.map); var cx2: Int = owner4.cx; var cy2: Int = owner4.cy; cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0; }));
                    if (!flag6) {
                        this.owner.setPosCase(this.owner.cx, entity.cy, this.owner.xr, 0.9);
                    }
                    this.pullOwnerTo(entity.cx - this.owner.dir, true);
                }
            } else {
                this.anticipateNext = false;
            }
            if (this.chain != null) {
                this.chain.destroyed = true;
            }
            this.chain = null;
        };
        this.chain.onReachWall = function(): Void {
            if (this.chain == null) {
                return;
            }
            this.owner._level.fx.hooked(this.chain, false);
            this.owner.spr.get_anim().resumeCurrentAnim();
            var setPlayRatio: AnimManager = this.spr.get_anim().play("TentacleIn", null, null).setPlayRatio(1.0 - this.chain.ratio);
            if (!setPlayRatio.destroyed && setPlayRatio.stack.length > 0) {
                setPlayRatio.stack[setPlayRatio.stack.length - 1].speed = cast((cinf.props.speed : Null<Float>), Float);
            }
            setPlayRatio.onEnd(() -> this.spr.set_visible(false));
            var chain: tool.HookChain = this.chain;
            this.pullOwnerTo(Std.int((chain.owner.get_shootX() + chain.dir * chain.maxChainLength * chain.ratio) / 24.0), false);
            this.playHitSfx(null, null, (null : Null<Bool>), null, null);
            this.anticipateNext = false;
            if (this.chain != null) {
                this.chain.destroyed = true;
            }
            this.chain = null;
        };
        this.chain.onReachNothing = function(): Void {
            if (this.chain == null) {
                return;
            }
            this.owner.spr.get_anim().resumeCurrentAnim();
            var play: AnimManager = this.spr.get_anim().play("TentacleIn", null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast((cinf.props.speed : Null<Float>), Float);
            }
            play.onEnd(() -> this.spr.set_visible(false));
            this.anticipateNext = false;
            this.chain.destroyed = true;
            this.chain = null;
            this.cancelChain();
        };
        this.chain.onRetractStart = this.chain.onReachNothing;
        this.chain.onRetractComplete = function(_arg: Bool) {
        if (this.chain != null) {
            this.chain.onReachNothing();
        }
    };
        this.chain.onBlockedBy = function(e: Entity) {
        if (this.chain != null) {
            this.chain.onReachNothing();
        }
    };
        var chain: tool.HookChain = this.chain;
        this.lastGrapX = chain.owner.get_shootX() + chain.dir * chain.maxChainLength * chain.ratio;
        var owner2: en.Hero = this.owner;
        var flag7: Bool;
        flag7 = (owner2._level != null) && ((owner2._level == null ? null : owner2._level.map) != null) && (((owner2._level == null ? null : owner2._level.map).hasColl(owner2.cx, owner2.cy + 1)) && ((owner2.yr : Float) >= ((owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) : Float) && owner2.dy == 0.0) || !owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1 && ({ var levelMap3: LevelMap = (owner2._level == null ? null : owner2._level.map); var cx3: Int = owner2.cx; var cy3: Int = owner2.cy; cx3 >= 0 && cx3 < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei && levelMap3.collisions[cx3 + cy3 * levelMap3.wid] & 512 != 0; }));
        if (!flag7) {
            this.owner.setAffectS(4, super.get_curSkillInf().charge + super.get_curSkillInf().lockCtrlAfter);
        }
        var cd2: tool.Cooldown = this.owner.cd;
        var cdFps: tool.Cooldown = this.owner.cd;
        cd2._setF(1231028224, (super.get_curSkillInf().charge + super.get_curSkillInf().lockCtrlAfter) * cdFps.baseFps, false);
        this.chain.launch(a, null);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var ownerCd: tool.Cooldown = this.owner.cd;
        var get2: tool.Cooldown.ToolCdInst = ownerCd.fastCheck.get(1241513984 | (this.item.permanentId & 2097151));
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() == 0) {
            this.launchTentacle(super.get_curSkillInf());
            return false;
        }
        if (super.get_cycle() == 1) {
            var anyHit: Bool = false;
            var owner: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                if (super.canHit(e1, null)) {
                    this.hitFromWeapon(e1);
                    anyHit = true;
                }
            }
            this.anticipateNext = false;
            return anyHit;
        }
        if (super.get_cycle() == 2) {
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var n: Int = 1327497216 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd3._setF(n, cast(super.get_curSkillInf().props.duration, Float) * ownerCd2.baseFps, false);
        } else {
            return false;
        }
        this.owner.bump(this.owner.dir * cast(this.itemInf.props.bump, Float), 0.0, null);
        this.owner.setAffectS(4, cast(super.get_curSkillInf().props.duration, Float));
        return false;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            e.bump(cast(super.get_curSkillInf().props.bump, Float) * this.owner.dir, -0.37, null);
        }
    }

    public override function incrementCycle(): Void {
        if (super.isLastCycle() || super.get_cycle() == 1) {
            super.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        var curLayer: Null<Int> = (layer == null ? Const.DP_ROOM_MAIN : layer);
        if (this.spr != null) {
            var spr2: HSprite = this.spr;
            if (spr2 != null && spr2.parent != null) {
                spr2.parent.removeChild(spr2);
            }
        }
        this.spr = new HSprite(lib, group);
        var nrmShader: NormalMap = null;
        if (cast(lighted, Bool)) {
            if (depth == null) {
                (cast this.spr.addShader(new DirLighted()) : DirLighted);
            } else {
                (cast this.spr.addShader(new DefLighted(depth)) : DefLighted);
                this.spr.blendMode = h2d.BlendMode.None;
            }
            if (nrmTex != null) {
                nrmShader = new NormalMap(nrmTex);
                (cast this.spr.addShader(nrmShader) : NormalMap);
            }
        }
        this.owner._level.scroller.addChildAt(this.spr, cast(curLayer, Int));
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = cast(xr, Float);
        sprPivot.centerFactorY = cast(yr, Float);
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.spr.onAnimManAlloc = function(a) { a.genSpeed = 0.5; };
        var spr3: HSprite = this.spr;
        var owner3: en.Hero = this.owner;
        var owner2: en.Hero = this.owner;
        spr3.x = (owner3.cx + owner3.xr) * 24.0;
        spr3.y = (owner2.cy + owner2.yr) * 24.0;
        if (this.spr.lib.pages.length > 1 && nrmShader != null) {
            this.spr.onFrameChange = () -> {
                if (this.spr != null && nrmShader != null) {
                    var spr2: HSprite = this.spr;
                    if (spr2.frameData != null) {
                        var curPage: Int = this.spr.frameData.page;
                        var normalMapFromSprite: h3d.mat.Texture = this.spr.lib.getNormalMapFromSprite(this.spr);
                        nrmShader.texture = normalMapFromSprite;
                    }
                }
            };
            this.spr.onFrameChange();
        }
    }

    public function punchHit(): Void {
        var inf: Rows.StrikeRow = this.wInfos.strikeChain[2];
        var e: tool.Team.TeamIterator;
        var canHit: ((Entity) -> Bool) = function(e: Entity): Bool {
        var flag: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed) {
            var arg0Owner: en.Hero = this.owner;
            flag = arg0Owner.life > 0 && !arg0Owner.destroyed;
        } else {
            flag = false;
        }
        var flag2: Bool;
            if (flag && this.areas[2] != null) {
                var area: tool.Area = this.areas[2];
                    if (e.life <= 0 || e.destroyed) {
                        flag2 = false;
                    } else {
                    if (e.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var relativeTo2: Entity = area.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag3: Bool;
                            if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (area.relativeTo == null) {
                                    value2 = area.x;
                                } else {
                                    var relativeTo3: Entity = area.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag3 = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            var flag4: Bool;
                            if (flag3) {
                                var value3: Float;
                                if (area.relativeTo == null) {
                                    value3 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity = area.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo5: Entity = area.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                    }
                                }
                                flag4 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag4 = false;
                            }
                            if (flag4) {
                                var value4: Float;
                                if (area.relativeTo == null) {
                                    value4 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity = area.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo7: Entity = area.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                    }
                                }
                                flag2 = value4 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                        } else {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.x;
                            } else {
                                var relativeTo8: Entity = area.relativeTo;
                                value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag5: Bool;
                            if (value5 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                                var value6: Float;
                                if (area.relativeTo == null) {
                                    value6 = area.x;
                                } else {
                                    var relativeTo9: Entity = area.relativeTo;
                                    value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag5 = value6 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            var flag6: Bool;
                            if (flag5) {
                                var value7: Float;
                                if (area.relativeTo == null) {
                                    value7 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity = area.relativeTo;
                                        value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo11: Entity = area.relativeTo;
                                        value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                    }
                                }
                                flag6 = value7 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                flag6 = false;
                            }
                            if (flag6) {
                                var value8: Float;
                                if (area.relativeTo == null) {
                                    value8 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity = area.relativeTo;
                                        value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo13: Entity = area.relativeTo;
                                        value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                    }
                                }
                                flag2 = value8 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                flag2 = false;
                            }
                        }
                    } else {
                        if (area.isCircle) {
                            var value9: Float;
                            if (area.relativeTo == null) {
                                value9 = area.x;
                            } else {
                                var relativeTo14: Entity = area.relativeTo;
                                value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value10: Float;
                            if (area.relativeTo == null) {
                                value10 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity = area.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo16: Entity = area.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                                }
                            }
                            var value11: Float = (e.cx + e.xr) * 24.0;
                            var value12: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                            flag2 = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                        } else {
                            var value13: Float;
                            if (area.relativeTo == null) {
                                value13 = area.x;
                            } else {
                                var relativeTo17: Entity = area.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag7: Bool;
                            if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                                var value14: Float;
                                if (area.relativeTo == null) {
                                    value14 = area.x;
                                } else {
                                    var relativeTo18: Entity = area.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag7 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            var flag8: Bool;
                            if (flag7) {
                                var value15: Float;
                                if (area.relativeTo == null) {
                                    value15 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity = area.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo20: Entity = area.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                    }
                                }
                                flag8 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                            } else {
                                flag8 = false;
                            }
                            if (flag8) {
                                var value16: Float;
                                if (area.relativeTo == null) {
                                    value16 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity = area.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var relativeTo22: Entity = area.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                    }
                                }
                                flag2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                            } else {
                                flag2 = false;
                            }
                        }
                    }
                }
        } else {
            flag2 = false;
        }
        if (flag2 && e.canBeHit()) {
            var map: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            if (!map.hasColl(eCx, eCy)) {
                var g: Entity = this.owner;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = g;
                var tr0_var13: Bool;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (g._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = g._level.map;
                    }
                    var tr0_eCx: Int = e.cx;
                    var tr0_eCy: Int = e.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    return g.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || g.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((g.cx + g.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((g.cy + g.yr) * 24.0 - g.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if (tr0_rtOwner0._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = tr0_rtOwner0._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = tr0_rtOwner0._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var tr0_var215: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if (tr0_rtOwner0._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = tr0_rtOwner0._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = tr0_rtOwner0._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var tr0_var322: level.LevelMap;
                                if (tr0_rtOwner0._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = tr0_rtOwner0._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            return false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            return tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? g.isPositionEmptyWithoutOneWay : g.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            return false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            return tr0_var626;
                        }
                    }
                }
            }
            return true;
            }
            return false;
    };
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (canHit(e1) && !e1.cd._hasSetF(1457520640, cast(inf.props.duration, Float) * e1.cd.baseFps, false)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                atk.addTag(7);
                atk.addTag(2);
                tool.atk.AttackUtils.hit(atk, e1);
                if (atk.isSuccess()) {
                    if (e1.life > 0 && !e1.destroyed) {
                        e1.bump(this.owner.dir * cast(inf.props.bump, Float), 0.0, null);
                    } else {
                        var owner3: en.Hero = this.owner;
                        var value17: Float = this.owner.dir * cast(inf.props.bump, Float);
                        if (owner3.life > 0 && !owner3.destroyed) {
                            var n: Int = (value17 > 0.0 ? 1 : -1);
                            var value18: Float = 0.5 + (owner3.dx + owner3.bdx + (value17 < 0.0 ? -value17 : value17)) * 5.0;
                            var value19: Float;
                            if (owner3.get_pf() == null) {
                                value19 = 0.0;
                            } else {
                                var value20: Float = owner3.cx + owner3.xr;
                                var left: Int;
                                if (n == -1) {
                                    left = owner3.get_pf().left;
                                } else {
                                    var pf: Platform = owner3.get_pf();
                                    left = pf.left + pf.wid - 1 + 1;
                                }
                                var value21: Float = value20 - left;
                                value19 = (value21 < 0.0 ? -value21 : value21);
                            }
                            if (value18 < value19) {
                                (owner3 : Entity).bump(value17, 0.0, true);
                            }
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var sprLevel: pr.Level = this.sprLevel;
        if (sprLevel != this.owner._level) {
            var get2: SpriteLib = Assets.lib.get("atlas/TentacleWhip.atlas");
            var dpRoomFrontHero: Int = Const.DP_ROOM_FRONT_HERO;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            this.initSprite(get2, null, 0.5, 0.5, dpRoomFrontHero, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/TentacleWhip0_n.png", hxd.res.Image) : hxd.res.Image)));
            this.sprLevel = this.owner._level;
        }
        var otherPlaying1: Bool = false;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            var otherPlaying: Bool;
            otherPlaying = weapon != null && weapon != this && weapon.get_curSkill().chargeF > 0.0;
        }
        if (this.spr.visible) {
            var flag: Bool;
            if (this.cinf != null && !otherPlaying1) {
                var anim: AnimManager;
                anim = this.owner.spr.get_anim();
                var anim2: AnimManager;
                if (!anim.destroyed && anim.stack.length > 0) {
                    if (anim.stack[0].group != this.cinf.animId) {
                        anim2 = this.owner.spr.get_anim();
                        flag = !(!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "PullTentacleWhip");
                    } else {
                        flag = false;
                    }
                } else {
                    anim2 = this.owner.spr.get_anim();
                    flag = !(!anim2.destroyed && anim2.stack.length > 0 && anim2.stack[0].group == "PullTentacleWhip");
                }
            } else {
                flag = true;
            }
            if (flag) {
                this.spr.set_visible(false);
            } else {
                if (this.cinf != null) {
                    var spr2: HSprite;
                    spr2 = this.spr;
                    spr2.scaleX = this.owner.dir;
                    var spr3: HSprite;
                    spr3 = this.spr;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    var x: Float;
                    x = (owner2.cx + owner2.xr) * 24.0 + cast(this.cinf.fxProps.fxOffset[0], Float) * this.owner.dir;
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var y: Float;
                    y = (owner3.cy + owner3.yr) * 24.0 + cast(this.cinf.fxProps.fxOffset[1], Float);
                    spr3.x = x;
                    spr3.y = y;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (this.owner.cd.fastCheck.exists(1241513984 | (this.item.permanentId & 2097151))) {
            var flag: Bool;
            if (this.hookX != null && Math.abs(this.owner.cx - cast(this.hookX, Float)) > 1.0) {
                var owner3: en.Hero;
                owner3 = this.owner;
                flag = Math.abs((owner3.cx + owner3.xr) * 24.0 - this.lastX) > 5.0;
            } else {
                flag = false;
            }
            if (flag) {
                var dir: Int;
                dir = (cast(this.hookX, Float) < this.owner.cx ? -1 : 1);
                var owner4: en.Hero;
                owner4 = this.owner;
                this.lastX = (owner4.cx + owner4.xr) * 24.0;
                var owner2: en.Hero;
                owner2 = this.owner;
                var dir2: Int;
                dir2 = (dir >= 0 ? 1 : -1);
                if (owner2.onDirChange != null && owner2.dir != dir2) {
                    owner2.onDirChange(dir2);
                }
                @:bypassAccessor owner2.dir = dir2;
                this.owner.dx = dir * cast(this.itemInf.props.speed, Float);
                this.owner.dy = 0.0;
                var owner5: en.Hero;
                owner5 = this.owner;
                owner5.bdx *= 0.1;
                this.owner.bdy = 0.0;
            } else {
                this.stopPull();
            }
        } else {
            if (this.owner.cd.fastCheck.exists(1327497216 | (this.item.permanentId & 2097151))) {
                this.punchHit();
            } else {
                if (!this.owner.cd.fastCheck.exists(1455423488 | (this.item.permanentId & 2097151))) {
                    super.stopCritFeedback();
                }
            }
        }
        super.fixedUpdate();
    }

    public function stopPull(): Void {
        if (!this.owner.cd.fastCheck.exists(1241513984 | (this.item.permanentId & 2097151))) {
            return;
        }
        this.hookX = null;
        this.owner.removeAllAffects(4);
        this.owner.spr.get_anim().stopWithStateAnims();
        var ownerCd: tool.Cooldown = this.owner.cd;
        var get2: tool.Cooldown.ToolCdInst = ownerCd.fastCheck.get(1241513984 | (this.item.permanentId & 2097151));
        if (get2 != null) {
            ownerCd.cdList.remove(get2);
            get2.frames = 0.0;
            ownerCd.fastCheck.remove(get2.k);
        }
        if (super.get_cycle() != 2) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var n: Int = 1455423488 | (this.item.permanentId & 2097151);
            ownerCd2._setF(n, cast(this.wInfos.strikeChain[2].props.duration2, Float) * this.owner.cd.baseFps, false);
        }
    }

    public function pullOwnerTo(hookX: Int, canChainWithCrit: Bool): Void {
        var dir: Int = (hookX < this.owner.cx ? -1 : 1);
        var owner3: en.Hero = this.owner;
        this.lastX = (owner3.cx + owner3.xr) * 24.0 - 6 * dir;
        this.hookX = (hookX : Float);
        var t: Float = 1.0 / cast(this.itemInf.props.speed, Float);
        var owner2: en.Hero = this.owner;
        var flag: Bool;
        if (owner2._level != null) {
            var levelMap: LevelMap = (owner2._level == null ? null : owner2._level.map);
            if (levelMap != null) {
                var levelMap2: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var cx2: Int;
                cx2 = owner2.cx;
                var n: Int;
                n = owner2.cy + 1;
                var levelMap3: LevelMap;
                var cx: Int;
                var cy: Int;
                if ((cx2 >= 0 && cx2 < levelMap2.wid && n >= 0 && n < levelMap2.hei ? levelMap2.collisions[cx2 + n * levelMap2.wid] & 1 != 0 : true) && owner2.yr >= (owner2._level == null ? null : owner2._level.map).getGroundYr(owner2.cx, owner2.cy, owner2.xr, owner2.yr) && owner2.dy == 0.0) {
                    flag = true;
                } else {
                    if (!owner2.ignoreSlopes && Math.abs(owner2.dy) < 0.1) {
                        if (owner2._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = owner2._level.map;
                        }
                        cx = owner2.cx;
                        cy = owner2.cy;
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
        if (!flag) {
            this.owner.setAffectS(4, t);
        }
        this.owner.setAffectS(5, t);
        var anim: AnimManager = this.owner.spr.get_anim();
        if (60.0 * t > 0.0) {
            anim.play("PullTentacleWhip", null, null).loop(null);
            if (!anim.destroyed && anim.stack.length > 0) {
                anim.stack[anim.stack.length - 1].playDuration = 60.0 * t;
            }
        }
        var ownerCd: tool.Cooldown = this.owner.cd;
        var n2: Int = 1241513984 | (this.item.permanentId & 2097151);
        ownerCd._setF(n2, t * this.owner.cd.baseFps, false);
        if (canChainWithCrit) {
            super.setCritFeedback(t + cast(super.get_curSkillInf().props.duration, Float));
        }
    }
}
