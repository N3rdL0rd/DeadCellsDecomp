// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class EnemyGrenadeWorm extends en.Grenade {
    public static var __eclids: Array<Int> = [26129, 27931, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.EnemyGrenadeWorm);

    public function new(from: Entity, timerS: Null<Float> = 3.0) {
        super(from, timerS);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "eggGrenade") {
            spr2.groupName = "eggGrenade";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        var e: en.mob.S_HeroWorm;
        var var33: String = "";
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        if (playSound) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventOn((cast loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        var hero: en.Hero = pr.Game.ME.hero;
        var existings: Int = 0;
        var e: en.mob.S_HeroWorm = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43454) : Array<en.mob.S_HeroWorm>)) {
            e = e_it;
            if (e.parent == hero && e.cd.fastCheck.exists(-2071986176) && e.life > 0 && !e.destroyed) {
                existings++;
            }
        }
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(enumParam356):
                var33 = enumParam356;
            case Active(enumParam357):
                var33 = enumParam357;
            case Talisman(enumParam358):
                var33 = enumParam358;
            case BagItem(enumParam359):
                var33 = enumParam359;
            case __D_Passive:
                var33 = null;
            case Consumable(enumParam360):
                var33 = enumParam360;
            case PreciousLoot(enumParam361):
                var33 = enumParam361;
            case Meta(enumParam362):
                var33 = enumParam362;
            case Perk(enumParam363):
                var33 = enumParam363;
            case Skin(enumParam364):
                var33 = enumParam364;
            case Head(enumParam365):
                var33 = enumParam365;
            case Aspect(enumParam366):
                var33 = enumParam366;
            case BossRushStatueUnlock(enumParam367):
                var33 = enumParam367;
        }
        var limit: Int = (var33 == "ParryShield" ? 6 : 3);
        while (limit - 3 < existings) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43454) : Array<en.mob.S_HeroWorm>)) {
                if (e.parent == hero && e.cd.fastCheck.exists(-2071986176) && e.life > 0 && !e.destroyed) {
                    e.depop();
                    existings--;
                    break;
                }
            }
        }
        var mInf: { var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; } = Data.mob.byId.get("S_HeroWorm");
        var created: Array<Entity> = ([] : Array<Entity>);
        e = (cast en.Mob.createSideKick(hero, "S_HeroWorm", this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroWorm);
        var eCd: tool.Cooldown = e.cd;
        var var115: Float = Math.ffloor(99999.0 * e.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = eCd.fastCheck.get(-2071986176);
        if (get2 == null || !(var115 < get2.frames) || !false) {
            if (var115 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    eCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    eCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var115;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-2071986176, var115);
                    eCd.fastCheck.set(-2071986176, cdInst);
                    eCd.cdList.push(cdInst);
                }
            }
        }
        e.xr = this.xr;
        e.yr = this.yr;
        e.initLife(hero.maxLife * 0.3, null);
        e.maxParentDist = 20.0;
        e.setDurationS(30.0 * (0.85 + Math.random() * 0.15000000000000002));
        e.bump(hero.dir * 0.5, 0.0, null);
        this._level.fx.wormGrenadeParry(e);
        this._level.fx.dirtExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        created.push(e);
        e = (cast en.Mob.createSideKick(hero, "S_HeroWorm", this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroWorm);
        var eCd2: tool.Cooldown = e.cd;
        var var197: Float = Math.ffloor(99999.0 * e.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = eCd2.fastCheck.get(-2071986176);
        if (get3 == null || !(var197 < get3.frames) || !false) {
            if (var197 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    eCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    eCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var197;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(-2071986176, var197);
                    eCd2.fastCheck.set(-2071986176, cdInst2);
                    eCd2.cdList.push(cdInst2);
                }
            }
        }
        e.xr = this.xr;
        e.yr = this.yr;
        e.initLife(hero.maxLife * 0.3, null);
        e.maxParentDist = 20.0;
        e.setDurationS(30.0 * (0.85 + Math.random() * 0.15000000000000002));
        e.bump(hero.dir * 0.5, -0.2, null);
        this._level.fx.wormGrenadeParry(e);
        this._level.fx.dirtExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        created.push(e);
        e = (cast en.Mob.createSideKick(hero, "S_HeroWorm", this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroWorm);
        var eCd3: tool.Cooldown = e.cd;
        var var286: Float = Math.ffloor(99999.0 * e.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = eCd3.fastCheck.get(-2071986176);
        if (get4 == null || !(var286 < get4.frames) || !false) {
            if (var286 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    eCd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    eCd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var286;
                } else {
                    cdInst3 = new tool.Cooldown.CdInst(-2071986176, var286);
                    eCd3.fastCheck.set(-2071986176, cdInst3);
                    eCd3.cdList.push(cdInst3);
                }
            }
        }
        e.xr = this.xr;
        e.yr = this.yr;
        e.initLife(hero.maxLife * 0.3, null);
        e.maxParentDist = 20.0;
        e.setDurationS(30.0 * (0.85 + Math.random() * 0.15000000000000002));
        e.bump(hero.dir * 0.5, -0.4, null);
        this._level.fx.wormGrenadeParry(e);
        this._level.fx.dirtExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        created.push(e);
        super.destroy();
        return created;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.EnemyGrenadeWorm.__eclids;
    }

    public override function getCLID(): Int {
        return en.gr.EnemyGrenadeWorm.__clid;
    }
}
