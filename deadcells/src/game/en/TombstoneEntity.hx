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
        var var48: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var48) {
            this.onDirChange(var48);
        }
        @:bypassAccessor this.dir = var48;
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
        var var23: Bool;
        if (this.targetMobs != null && (this.cd.fastCheck.exists(1426063360) || this.cd.fastCheck.exists(1430257664))) {
            if (this._level != null) {
                var var9: LevelMap;
                if (this._level == null) {
                    var9 = null;
                } else {
                    var9 = this._level.map;
                }
                if (var9 != null) {
                    var var37: LevelMap;
                    if (this._level == null) {
                        var37 = null;
                    } else {
                        var37 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var40: Int;
                    var40 = this.cy + 1;
                    var var64: LevelMap;
                    var var66: Int;
                    var var67: Int;
                    if ((var37.hasColl(cx2, var40)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        var23 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var64 = null;
                            } else {
                                var64 = this._level.map;
                            }
                            var66 = this.cx;
                            var67 = this.cy;
                            var23 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
        } else {
            var23 = true;
        }
        if (var23) {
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
        var var15: Null<Float> = 0.5;
        var var16: Null<Float> = 0.9;
        var var17: Null<Int> = depth;
        super.initSprite(assetsGameElements, spriteName, var15, var16, var17, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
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
        var var41: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap2: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap2.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    var41 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    var41 = false;
                }
            } else {
                var41 = true;
            }
        } else {
            var41 = false;
        }
        groundSprite3.set_visible(var41);
        this.setGlowColor(cast(this.get_itemInf().props.color, Int), this.get_itemInf().props.color2, null, null);
        super.enableBar(16776960, true);
        if (this.etheral) {
            super.colorize(4456635, 0.5);
        }
        var var48: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var groundMap: LevelMap = (this._level == null ? null : this._level.map);
            var groundX: Int = this.cx;
            var groundY: Int = this.cy + 1;
            if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                    var slopeX: Int = this.cx;
                    var slopeY: Int = this.cy;
                    var48 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                } else {
                    var48 = false;
                }
            } else {
                var48 = true;
            }
        } else {
            var48 = false;
        }
        if (var48) {
            var spr2: HSprite = this.spr;
            var var200: Int = -this.dir;
            var var204: Float = 0.15 + Math.random() * 0.05000000000000002;
            spr2.rotation = var200 * var204;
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
        var var20: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var var23: { @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = { inner: inner, outer: outer, power: power, animationTextureMask: glowAnimationMask, animationSpeed: this.get_itemInf().props.speed, animationScale: new h3d.Vector(cast(scale, Float) / glowAnimationMask.width, cast(scale, Float) / glowAnimationMask.height) };
        var20[0] = var23;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var20);
        if (glowShader == null) {
            glowShader = new GlowKey(colorsData);
            (cast sspr.addShader(glowShader) : GlowKey);
        } else {
            glowShader.setGlowDatas(colorsData);
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var spr2: HSprite = this.spr;
        var var43: Int = -this.dir;
        var var45: Float = 0.15 + Math.random() * 0.05000000000000002;
        spr2.rotation = var43 * var45;
        this.groundSprite.set_visible(true);
        var groundSprite2: HSprite = this.groundSprite;
        groundSprite2.rotation = -this.spr.rotation;
        if (this.cd.fastCheck.exists(1430257664)) {
            this.glasDamage();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1430257664);
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_tombstone_hit3.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        var parent2: Entity = this.parent;
        if (parent2.life > 0 && !parent2.destroyed && !this.parent.cd._hasSetF(1434451968, 0.1 * this.parent.cd.baseFps, false)) {
            this._level.viewport.bumpAng(-Math.PI * 0.5, 1.5);
            this._level.viewport.shakeS(0.3, 1.1, 0.3);
        }
        var var139: Bool;
        if (!this.killOnLand) {
            var map2: LevelMap = this._level.map;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var139 = map2.hasColl(cx2, cy2);
        } else {
            var139 = true;
        }
        if (var139) {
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
        var var40: Bool;
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var40 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var40 = true;
        }
        if (var40) {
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
                var var21: tool.Team.TeamMobIterator;
                if (pHero._team == null) {
                    var21 = null;
                } else {
                    var var50: tool.Team;
                    var50 = pHero._team;
                    var21 = var50.opponentMobsIterator.reset(var50);
                }
                while (var21.team.opposingTeams != null && var21.teamIdx < var21.team.opposingTeams.length && var21.team.opposingTeams[var21.teamIdx] != null && var21.memberIdx < var21.team.opposingTeams[var21.teamIdx].asMobs.length) {
                    var mob: en.Mob;
                    mob = var21.next();
                    var var35: Bool;
                    if (mob != this.doomedMob) {
                        var doomedMob2: Entity = this.doomedMob;
                        var var27: Float;
                        if (doomedMob2 == null) {
                            var27 = 99999.0;
                        } else {
                            var var80: Float;
                            var80 = (mob.cx + mob.xr) * 24.0;
                            var var88: Float;
                            var88 = (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5;
                            var var94: Float;
                            var94 = (doomedMob2.cx + doomedMob2.xr) * 24.0;
                            var var102: Float;
                            var102 = (doomedMob2.cy + doomedMob2.yr) * 24.0 - doomedMob2.hei * 0.5;
                            var27 = Math.sqrt((var80 - var94) * (var80 - var94) + (var88 - var102) * (var88 - var102));
                        }
                        var35 = var27 <= cast(weaponSkillInf.props.range, Float) * 24.0;
                    } else {
                        var35 = false;
                    }
                    if (var35) {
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
        var var47: Bool;
        if (this.doomedMob != null) {
            var doomedMob2: en.Mob = this.doomedMob;
            var47 = !(doomedMob2.life > 0 && !doomedMob2.destroyed);
        } else {
            var47 = true;
        }
        if (var47) {
            super.kill();
            return;
        }
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var weaponItem2: tool.InventItem = this.weaponItem;
        var propsPower: Dynamic = this.get_itemInf().props.power;
        var var12: libs.Rand = null;
        var var48: Bool = false;
        var var14: Float;
        if (propsPower == null) {
            var14 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var14 = cast(propsPower, Float);
                case TBool:
                    var14 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var var23: Array<Float>;
                    var23 = propsPower;
                    if (var23.length == 1) {
                        if (var48 || Cdb.NO_RANDOM) {
                            var14 = var23[0];
                        } else {
                            var var64: Float = var23[0];
                            var var26: Float;
                            if (var12 == null) {
                                var26 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var74: Float = (var12.seed * 16807.0) % 2147483647.0;
                                var12.seed = var74;
                                var26 = 0.9 + ((Std.int(var74) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var86: Float = var64 * var26;
                            var14 = (Type.typeof(var23[0]) == Type.ValueType.TInt ? Std.int((var86 > 0.0 ? var86 + 0.5 : (var86 < 0.0 ? var86 - 0.5 : 0.0))) : var86);
                        }
                    } else {
                        if (var48) {
                            var14 = (var23[0] + var23[1]) * 0.5;
                        } else {
                            if (var12 == null) {
                                var var117: Float = var23[0];
                                var var123: Float = var23[1];
                                var14 = var117 + Math.random() * (var123 - var117);
                            } else {
                                var var133: Float = var23[0];
                                var var141: Float = (var12.seed * 16807.0) % 2147483647.0;
                                var12.seed = var141;
                                var14 = var133 + ((Std.int(var141) & 1073741823) : Int) % 10007 / 10007.0 * (var23[1] - var133);
                            }
                        }
                    }
                case TClass(String):
                    var14 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                default:
                    var14 = 0.0;
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent2, weaponItem2, var14 * this.dmgRatio);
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
                var var202: Float;
                var202 = Math.ffloor(0.3 * this.parent.cd.baseFps * 1000.0) / 1000.0;
                var get3: tool.Cooldown.ToolCdInst;
                get3 = parentCd.fastCheck.get(1432354816);
                if (get3 == null || !(var202 < get3.frames) || !false) {
                    if (var202 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            parentCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            parentCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var202;
                        } else {
                            var cdInst: tool.Cooldown.ToolCdInst;
                            cdInst = new tool.Cooldown.ToolCdInst(1432354816, var202);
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
        var var19: Bool;
        if (this._level != null && (this._level == null ? null : this._level.map) != null) {
            var var42: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var var44: Int = this.cy + 1;
            if (!((cx2 >= 0 && cx2 < var42.wid && var44 >= 0 && var44 < var42.hei ? var42.collisions[cx2 + var44 * var42.wid] & 1 != 0 : true) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var63: LevelMap = (this._level == null ? null : this._level.map);
                    var var65: Int = this.cx;
                    var var66: Int = this.cy;
                    var19 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                } else {
                    var19 = false;
                }
            } else {
                var19 = true;
            }
        } else {
            var19 = false;
        }
        if (!var19 && this.etheral && !this.cd.fastCheck.exists(1426063360) && !this.cd._hasSetF(1436549120, 0.1 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 4456635, 0.25, 0.4);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.TombstoneEntity.__eclids;
    }
}
