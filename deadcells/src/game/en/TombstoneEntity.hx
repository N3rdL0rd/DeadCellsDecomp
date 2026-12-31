// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class TombstoneEntity extends Entity {
    @:generated public static var __eclids: Array<Int> = [16736, 38538];

    @:s public var modelNum: Int = 1;
    @:s public var weaponItem: tool.InventItem;
    public var groundSprite: HSprite;
    @:s public var killOnLand: Bool = false;
    @:s public var etheral: Bool = false;
    @:s public var doomedMob: en.Mob = null;
    @:s public var wave: Int;
    @:s public var targetMobs: Array<en.Mob>;
    @:s public var dmgRatio: Float;

    public function new(lvl: pr.Level, cx: Int, cy: Int, item: tool.InventItem, owner: en.Hero, modelNum: Int, dir: Int, doomedMob: en.Mob, dmgRatio: Float = 0.0, wave: Int = -1, targetMobs: Array<en.Mob>) {
        super(lvl, cx, cy);
        var mapMobLifeTier: Int = lvl.map.mobLifeTier;
        super.setBrutalityTier(mapMobLifeTier);
        super.setSurvivalTier(mapMobLifeTier);
        super.setTacticTier(mapMobLifeTier);
        this.hei = 72.0;
        this.radius = 18.0;
        this.useRectHitbox = true;
        super.set_targetable(true);
        this.weaponItem = item;
        this.parent = owner;
        super.set_team(this._level.teamMob);
        this.modelNum = modelNum;
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.wave = wave;
        this.targetMobs = targetMobs;
        this.dmgRatio = dmgRatio;
        if (doomedMob != null) {
            this.doomedMob = doomedMob;
            super.setPosPixel((doomedMob.cx + doomedMob.xr) * 24.0, (doomedMob.cy + doomedMob.yr) * 24.0 - doomedMob.hei * 0.5 - 24.0 * cast(this.get_itemInf().props.height, Float));
            this.killOnLand = true;
            this.etheral = true;
            super.disableAllPhysics();
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1426063360, cast(this.get_itemInf().props.duration, Float) * cd2.baseFps, false);
            super.setAffectS(5, cast(this.get_itemInf().props.duration, Float) + cast(this.get_itemInf().props.duration2, Float));
        } else {
            super.setAffectS(5, 0.5);
        }
        var life: Float = Const.scaleMobLifeToTier(this.get_itemInf().props.life, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        super.initLife(life, null);
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(80, 99999.0);
    }

    public function get_itemInf(): Rows.ItemRow2 {
        return cast Data.item.byId.get("Tombstone");
    }

    public function get_weaponInf(): Rows.WeaponRow {
        return Cdb.getWeapon("Tombstone");
    }

    public function addTargetedMobs(array: Array<en.Mob>): Void {
        var flag: Bool;
        if (this.targetMobs != null && (this.cd.fastCheck.exists(1426063360) || this.cd.fastCheck.exists(1430257664))) {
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
                    var n: Int;
                    n = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            flag = true;
        }
        if (flag) {
            return;
        }
        for (mob in this.targetMobs) {
            if (array.indexOf(mob, null) == -1) {
                array.push(mob);
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spriteName: String = "Weapon_Tombstone" + (this.modelNum * 10);
        var depth: Int = (this.etheral ? Const.DP_FOREGROUND : Const.DP_ROOM_MAIN_BACK);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var value: Null<Float> = 0.5;
        var value2: Null<Float> = 0.9;
        var depth2: Null<Int> = depth;
        super.initSprite(assetsGameElements, spriteName, value, value2, depth2, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = -1.0;
        super.set_sprAlpha((this.etheral ? 0.5 : 1.0));
        super.set_easeSpritePos(true);
        var sprName: String = (Math.random() > 0.5 ? "earthClodA" : "earthClodB");
        this.groundSprite = new HSprite(Assets.gameElements, sprName, this.spr);
        var groundSpritePivot: SpritePivot = this.groundSprite.pivot;
        groundSpritePivot.centerFactorX = 0.5;
        groundSpritePivot.centerFactorY = 0.5;
        groundSpritePivot.usingFactor = true;
        groundSpritePivot.isUndefined = false;
        var groundSprite2: HSprite = this.groundSprite;
        groundSprite2.x = 0.0;
        groundSprite2.y = 0.0;
        var groundSprite3: HSprite = this.groundSprite;
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap2: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        groundSprite3.set_visible(flag);
        this.setGlowColor(cast(this.get_itemInf().props.color, Int), this.get_itemInf().props.color2, null, null);
        super.enableBar(16776960, true);
        if (this.etheral) {
            super.colorize(4456635, 0.5);
        }
        var flag2: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    flag2 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            var spr: HSprite = this.spr;
            var n: Int = -this.dir;
            var value3: Float = 0.15 + Math.random() * 0.05000000000000002;
            spr.rotation = n * value3;
            var groundSprite4: HSprite = this.groundSprite;
            groundSprite4.rotation = -this.spr.rotation;
        }
    }

    public override function setGlowColor(inner: Int, outer: Null<Int>, power: Null<Float>, sspr: HSprite): Void {
        if (sspr == null) {
            sspr = this.spr;
        }
        var glowShader: GlowKey = (cast sspr.getShader(GlowKey) : GlowKey);
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var scale: Null<Float> = this.get_itemInf().props.size;
        var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var info: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = { inner: inner, outer: outer, power: power, animationTextureMask: glowAnimationMask, animationSpeed: this.get_itemInf().props.speed, animationScale: new h3d.Vector(cast(scale, Float) / glowAnimationMask.width, cast(scale, Float) / glowAnimationMask.height) };
        nativeArray[0] = info;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(nativeArray);
        if (glowShader == null) {
            glowShader = new GlowKey(colorsData);
            (cast sspr.addShader(glowShader) : GlowKey);
        } else {
            glowShader.setGlowDatas(colorsData);
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var spr: HSprite = this.spr;
        var n: Int = -this.dir;
        var value: Float = 0.15 + Math.random() * 0.05000000000000002;
        spr.rotation = n * value;
        this.groundSprite.set_visible(true);
        var groundSprite: HSprite = this.groundSprite;
        groundSprite.rotation = -this.spr.rotation;
        if (this.cd.fastCheck.exists(1430257664)) {
            this.glasDamage();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1430257664);
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_tombstone_hit3.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        var parent: Entity = this.parent;
        if (parent.life > 0 && !parent.destroyed && !this.parent.cd._hasSetF(1434451968, 0.1 * this.parent.cd.baseFps, false)) {
            this._level.viewport.bumpAng(-Math.PI * 0.5, 1.5);
            this._level.viewport.shakeS(0.3, 1.1, 0.3);
        }
        var hasColl: Bool;
        if (!this.killOnLand) {
            var map: LevelMap = this._level.map;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            hasColl = map.hasColl(cx2, cy2);
        } else {
            hasColl = true;
        }
        if (hasColl) {
            super.kill();
        } else {
            this._level.fx.groundStones((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, 1.33);
            if (this.etheral) {
                super.uncolorize();
                super.set_sprAlpha(1.0);
                super.setDepth(Const.DP_ROOM_MAIN_BACK);
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return Std.is(by, en.Hero);
        }
        return false;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            return;
        }
        super.applyAttackResult(a);
    }

    public override function onDie(): Void {
        super.onDie();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_depop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        if (this.etheral) {
            tool.OnionSkin.fromEntity(this, null, 4456635, 0.5);
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4456635, 5587165, 0.6, 0.3);
        } else {
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4678275, 8672070, 0.7);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "kill") {
            super.kill();
        } else {
            if (k == "hover") {
                tool.OnionSkin.fromEntity(this, null, 4456635, 0.5, 0.2);
                var cd2 = this.cd;
                cd2._setF(1430257664, cast(this.get_itemInf().props.duration2, Float) * cd2.baseFps, false);
                var cd3 = this.cd;
                cd3._setF(1035993088, cd3.baseFps, false);
                this.hasGravity = true;
                this.collisionMode = CollisionMode.Normal;
                this.ignoreGround = { cx: this.doomedMob.cx, untilY: this.doomedMob.cy };
            } else {
                if (k == "glasDamage") {
                    this.glasDamage();
                }
            }
        }
    }

    public function doWeaponGlas(): Void {
        var flag: Bool;
        if (this.parent != null) {
            var parent: Entity = this.parent;
            flag = !(parent.life > 0 && !parent.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            return;
        }
        var pHero: en.Hero = (cast this.parent : en.Hero);
        var parentItem: tool.InventItem = pHero.inventory.getByPermanentId(this.weaponItem.permanentId);
        var parentWeapon: tool.Cooldown.Weapon = pHero.weaponsManager.findItemInMain(parentItem);
        if (parentWeapon == null) {
            parentWeapon = pHero.weaponsManager.findItemInBackpack(parentItem);
        }
        if (parentWeapon != null) {
            var tombstone: tool.weap.Tombstone = (cast parentWeapon : tool.weap.Tombstone);
            if (parentItem.hasAffix("CascadingTomb")) {
                var weaponSkillInf = this.get_weaponInf().strikeChain[this.get_weaponInf().strikeChain.length - 1];
                var reset: tool.Team.TeamMobIterator;
                if (pHero._team == null) {
                    reset = null;
                } else {
                    var team: tool.Team;
                    team = pHero._team;
                    reset = team.opponentMobsIterator.reset(team);
                }
                while (reset.team.opposingTeams != null && reset.teamIdx < reset.team.opposingTeams.length && reset.team.opposingTeams[reset.teamIdx] != null && reset.memberIdx < reset.team.opposingTeams[reset.teamIdx].asMobs.length) {
                    var mob: en.Mob;
                    mob = reset.next();
                    var flag2: Bool;
                    if (mob != this.doomedMob) {
                        var doomedMob: Entity = this.doomedMob;
                        var value: Float;
                        if (doomedMob == null) {
                            value = 99999.0;
                        } else {
                            var value2: Float;
                            value2 = (mob.cx + mob.xr) * 24.0;
                            var value3: Float;
                            value3 = (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5;
                            var value4: Float;
                            value4 = (doomedMob.cx + doomedMob.xr) * 24.0;
                            var value5: Float;
                            value5 = (doomedMob.cy + doomedMob.yr) * 24.0 - doomedMob.hei * 0.5;
                            value = Math.sqrt((value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5));
                        }
                        flag2 = value <= cast(weaponSkillInf.props.range, Float) * 24.0;
                    } else {
                        flag2 = false;
                    }
                    if (flag2) {
                        this.targetMobs.push(mob);
                        mob.customStatuses.remove("affectTombstone");
                        mob.refreshIcons();
                        mob.customStatuses.push("affectTombstone");
                        mob.refreshIcons();
                    }
                }
            }
            tombstone.doGlas(this.wave + 1, cast this.targetMobs);
        }
    }

    public function glasDamage(): Void {
        var flag: Bool;
        if (this.doomedMob != null) {
            var doomedMob: en.Mob = this.doomedMob;
            flag = !(doomedMob.life > 0 && !doomedMob.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            super.kill();
            return;
        }
        var parent: en.Hero = (cast this.parent : en.Hero);
        var weaponItem: tool.InventItem = this.weaponItem;
        var propsPower: Dynamic = this.get_itemInf().props.power;
        var rand: libs.Rand = null;
        var flag2: Bool = false;
        var propsPower2: Float;
        if (propsPower == null) {
            propsPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(propsPower);
            switch (typeof) {
                case TInt, TFloat:
                    propsPower2 = cast(propsPower, Float);
                case TBool:
                    propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var propsPower3: Array<Float>;
                    propsPower3 = propsPower;
                    if (propsPower3.length == 1) {
                        if (flag2 || Cdb.NO_RANDOM) {
                            propsPower2 = propsPower3[0];
                        } else {
                            var propsPower4: Float = propsPower3[0];
                            var value: Float;
                            if (rand == null) {
                                value = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value2: Float = propsPower4 * value;
                            propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2);
                        }
                    } else {
                        if (flag2) {
                            propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var propsPower5: Float = propsPower3[0];
                                var propsPower6: Float = propsPower3[1];
                                propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                            } else {
                                var propsPower7: Float = propsPower3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                            }
                        }
                    }
                case TClass(String):
                    propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    propsPower2 = 0.0;
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent, weaponItem, propsPower2 * this.dmgRatio);
        atk.addTag(14);
        atk.addTag(7);
        this.doomedMob.setAffectS(8, cast(this.get_itemInf().props.duration3, Float));
        tool.atk.AttackUtils.hit(atk, this.doomedMob);
        super.removeAllAffects(5);
        if (this.doomedMob.life <= 0) {
            this.killOnLand = false;
            var cd2: tool.Cooldown = this.cd;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1035993088);
            if (get2 != null) {
                cd2.cdList.remove(get2);
                get2.frames = 0.0;
                cd2.fastCheck.remove(get2.k);
            }
            this.doWeaponGlas();
        } else {
            if (this.parent != null && !this.parent.destroyed) {
                var parentCd: tool.Cooldown;
                parentCd = this.parent.cd;
                var frames: Float;
                frames = Math.ffloor(0.3 * this.parent.cd.baseFps * 1000.0) / 1000.0;
                var get3: tool.Cooldown.ToolCdInst;
                get3 = parentCd.fastCheck.get(1432354816);
                if (get3 == null || !(frames < get3.frames) || !false) {
                    if (frames <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            parentCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            parentCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = frames;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(1432354816, frames);
                            parentCd.fastCheck.set(1432354816, cdInst);
                            parentCd.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public function setPosFluid(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(1430257664)) {
            this.dy = cast(this.get_itemInf().props.bump, Float);
        }
        super.fixedUpdate();
        if (this.etheral && this.doomedMob != null && (this.cd.fastCheck.exists(1426063360) || this.cd.fastCheck.exists(1430257664))) {
            var doomedMob3: en.Mob = this.doomedMob;
            if (doomedMob3.life > 0 && !doomedMob3.destroyed) {
                var posY: Float;
                posY = (this.cy + this.yr) * 24.0;
                if (this.cd.fastCheck.exists(1426063360)) {
                    var doomedMob2: en.Mob;
                    doomedMob2 = this.doomedMob;
                    posY = (doomedMob2.cy + doomedMob2.yr) * 24.0 - doomedMob2.hei * 0.5 - 24.0 * (cast(this.get_itemInf().props.height, Float) + cast(this.get_itemInf().props.distance, Float) * (1.0 - this.cd._getRatio(1426063360)));
                }
                var doomedMob4: en.Mob;
                doomedMob4 = this.doomedMob;
                this.setPosFluid((doomedMob4.cx + doomedMob4.xr) * 24.0, posY);
            } else {
                super.destroy();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var n: Int = this.cy + 1;
            if (!((cx2 >= 0 && cx2 < levelMap.wid && n >= 0 && n < levelMap.hei ? levelMap.collisions[cx2 + n * levelMap.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx: Int = this.cx;
                    var cy: Int = this.cy;
                    flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (!flag && this.etheral && !this.cd.fastCheck.exists(1426063360) && !this.cd._hasSetF(1436549120, 0.1 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 4456635, 0.25, 0.4);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.TombstoneEntity.__eclids;
    }
}
