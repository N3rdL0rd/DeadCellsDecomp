// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.Mob as Pkg_level_LevelTypes_Mob;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class EliteShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [53571, 47977, 38538];

    @:s public var used: Bool;
    @:s public var lMob: Pkg_level_LevelTypes_Mob;
    public var sprAdd: HSprite;
    public var glowAdd: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, m: Pkg_level_LevelTypes_Mob) {
        super(lvl, x, y);
        if (m == null) {
        }
        this.hei = 72.0;
        this.radius = this.hei * 0.5;
        this.used = false;
        super.set_team(this._level.teamHero);
        this.lMob = m;
        var levelMap: LevelMap = this.getLevelMap();
        var n: Null<Int> = 3;
        var infosFlagsProps: Data.Level_flagsProps = levelMap.infos.flagsProps;
        var hasFlag: Bool = null != null ? infosFlagsProps.genFlags.toInt() & 1 << cast(null, Int) != 0 : null != null ? infosFlagsProps.lootFlags.toInt() & 1 << cast(null, Int) != 0 : n != null ? infosFlagsProps.gameplayFlags.toInt() & 1 << cast(n, Int) != 0 : null != null ? infosFlagsProps.metaFlags.toInt() & 1 << cast(null, Int) != 0 : null == null
            || infosFlagsProps.visualFlags.toInt() & 1 << cast(null, Int) != 0;
        if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != Data.Level_group.Challenge && levelMap.infos.group != Data.Level_group.Transition) {
            var perma: Null<Bool> = true;
            if (perma == null) {
                perma = false;
            }
            (new en.inter.DarknessRemover(this._level, this.cx + 3, this.cy, cast 7, perma)).init();
        }
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        super.initSprite(Assets.common, "EliteTombstone", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var hSprite: HSprite = Assets.common.h_get("EliteTombstoneLight", 0, 0.5, 1.0, __dcNs, this.spr);
        this.sprAdd = hSprite;
        var hSprite2: HSprite = Assets.fx.h_get("fxGlowRed", 0, 0.5, 0.5, __dcNs, this.spr);
        this.glowAdd = hSprite2;
        var glowAdd2: HSprite = this.glowAdd;
        glowAdd2.scaleX = 2.0;
        var glowAdd3: HSprite = this.glowAdd;
        glowAdd3.scaleY = 2.0;
        this.glowAdd.blendMode = h2d.BlendMode.Add;
        var glowAdd4: HSprite = this.glowAdd;
        glowAdd4.y = -48.0;
        if (!this.used) {
            super.createConfLight("EliteShrine");
        } else {
            var sprAdd: HSprite = this.sprAdd;
            if (sprAdd != null && sprAdd.parent != null) {
                sprAdd.parent.removeChild(sprAdd);
            }
            this.sprAdd = null;
            var glowAdd5: HSprite = this.glowAdd;
            if (glowAdd5 != null && glowAdd5.parent != null) {
                glowAdd5.parent.removeChild(glowAdd5);
            }
            this.glowAdd = null;
        }
        Assets.getSprMob(this.lMob.kind);
        en.mob.EliteSideKick.preloadGfx();
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.glowAdd != null) {
            this.glowAdd.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.sprAdd != null) {
            this.sprAdd.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public function trigger(by: Entity): Void {
        var popJingle: hxd.snd.Channel;
        var r: Room;
        var rType: String;

        this.used = true;
        if (!this._level.game.isScoring() || this.getRoom().rType != "Boss") {
            var audioRecv = Audio.ME;
            popJingle = audioRecv.playJingle(hxd.Res.sfx.gpfeedback.jingle_elite_pop, 1.0, 0.25, 1.0);
            r = this._level.lDisp.lmap.getRoomAt(this.cx, this.cy);
            rType = r.rType;
            var overrideMusic: Bool;
            overrideMusic = switch (rType) {
                case "MetaBreakableGroundKey": true;
                case "MetaLadderKey": true;
                case "MetaTeleportKey": true;
                case "MetaWallJumpKey": true;
                default: false;
            }
            if (overrideMusic) {
        Audio.ME.overrideMusic(tool.MusicManager.get("dc_eliteloops", null), null, popJingle.duration);
            }
        }
        this._level.fx.eliteShrineSpawn((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 13132599, 1.6);
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("spawn", 1.6 * this.cd.baseFps, false);
        super.removeAllLights(false);
        this._level.viewport.shakeS(0.3, 0.3, 1.6);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16711680, 360.0, cast 4, cast 3, null);

        var _tween: Tween = this.tw.createMs(this.sprAdd.alpha, 0.0, TType.TZigZag, 1600.0);
        var t: Tween = _tween;
        _tween.onEnd = function() {
        if (this.sprAdd != null) {
            var arg0SprAdd: HSprite = this.sprAdd;
            if (arg0SprAdd != null && arg0SprAdd.parent != null) {
                arg0SprAdd.parent.removeChild(arg0SprAdd);
            }
            this.sprAdd = null;
            var arg0GlowAdd: HSprite = this.glowAdd;
            if (arg0GlowAdd != null && arg0GlowAdd.parent != null) {
                arg0GlowAdd.parent.removeChild(arg0GlowAdd);
            }
            this.glowAdd = null;
        }
    };
        _tween.onUpdate = function(): Void { this.glowAdd.alpha = this.sprAdd.alpha * 0.5; };
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "spawn") {
            this._level.viewport.shakeS(0.3, 0.7, 0.6);
            var value: Null<Float> = 0.35;
            var value2: Null<Float> = 0.3;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this._level.fx.customMask(5071283, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
            var e: en.Mob = this._level.attachMob(this.lMob);
            if (e != null) {
                var user: User = this.getUser();
                var canSpawnEvents: Bool;
                canSpawnEvents = user.game.canSpawnEvents();
                if (canSpawnEvents) {
                    var user2: User = this.getUser();
                    var hasRevealedItem: Bool;
                    hasRevealedItem = user2.itemMeta.hasRevealedItem("SlayTheSpire");
                    if (!hasRevealedItem) {
                        var user3: User = this.getUser();
                        var hasBlueprint: Bool;
                        hasBlueprint = user3.game.hero.hasBlueprint("SlayTheSpire");
                        if (!hasBlueprint) {
                            var user4: User = this.getUser();
                            if (user4.game.hero.inventory.countItemKind("STSEliteKey") <= 0) {
                                e.addToLoot(LootType.InvItem(tool.InventItem.fromItem("STSEliteKey", null)));
                            }
                        }
                    }
                }
                e.removeAllAffects(33);
                e.lookAt(this._level.game.hero);
                e.spr.alpha = 0.0;
                e.setAffectS(5, 1.2);
                e.setAffectS(8, 1.6);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.used) {
            for (e in this._team.members) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx2: Int = this.cx;
                        var cx3: Float = this.cx;
                        var xr2: Float = this.xr;
                        var value3: Float = cx3 + this.xr;
                        var eCx: Int = e.cx;
                        var eCx2: Float = e.cx;
                        var eXr: Float = e.xr;
                        var value4: Float = value3 - (eCx2 + e.xr);
                        var cy2: Int = this.cy;
                        var cy3: Float = this.cy;
                        var yr2: Float = this.yr;
                        var value5: Float = cy3 + this.yr;
                        var hei: Float;
                        hei = this.hei;
                        var value6: Float = value5 - 0.020833333333333332 * this.hei;
                        var eCy: Int = e.cy;
                        var eCy2: Float = e.cy;
                        var eYr: Float = e.yr;
                        var value7: Float = eCy2 + e.yr;
                        var eHei: Float = e.hei;
                        var value8: Float = value6 - (value7 - 0.020833333333333332 * e.hei);
                        distSq = value4 * value4 + value8 * value8;
                    }
                    dist = Math.sqrt(distSq);
                }
                var tr0Var397_2: Bool;
                if (dist <= 8.0) {
                    tr0Var397_2 = this.sightCheck(e);
                } else {
                    tr0Var397_2 = false;
                }
                if (tr0Var397_2) {
                    this.trigger(e);
                    break;
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.used) {
            var minDist: Float = Math.POSITIVE_INFINITY;
            for (e in this._team.members) {
                var ray0Var397_2: Bool;
                ray0Var397_2 = this.sightCheck(e);
                if (!ray0Var397_2) {
                    continue;
                }
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var cx4: Int = this.cx;
                        var cx5: Float = this.cx;
                        var xr3: Float = this.xr;
                        var value3: Float = cx5 + this.xr;
                        var eCx5: Int = e.cx;
                        var eCx6: Float = e.cx;
                        var eXr: Float = e.xr;
                        var value4: Float = value3 - (eCx6 + e.xr);
                        var cy4: Int = this.cy;
                        var cy5: Float = this.cy;
                        var yr3: Float = this.yr;
                        var value5: Float = cy5 + this.yr;
                        var hei: Float;
                        hei = this.hei;
                        var value6: Float = value5 - 0.020833333333333332 * this.hei;
                        var eCy5: Int = e.cy;
                        var eCy6: Float = e.cy;
                        var eYr: Float = e.yr;
                        var value7: Float = eCy6 + e.yr;
                        var eHei: Float = e.hei;
                        var value8: Float = value6 - (value7 - 0.020833333333333332 * e.hei);
                        distSq = value4 * value4 + value8 * value8;
                    }
                    dist = Math.sqrt(distSq);
                }
                minDist = dist - 4.0;
            }
            if (minDist > 10.0) {
                minDist = 10.0;
            }
            if (minDist < 0.0) {
                minDist = 0.0;
            }
            this.sprAdd.alpha = 1.0 - minDist / 10.0;
            this.glowAdd.alpha = this.sprAdd.alpha * 0.5;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.EliteShrine.__eclids;
    }
}
