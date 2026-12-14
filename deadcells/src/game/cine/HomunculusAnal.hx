// This file has been completely decompiled.
package cine;

import cine.GiantDisapeared;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Delayer;
import libs.heaps.slib.AnimManager;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

enum __ClosureCtx_6641 {
    Ctx(arg0: en.Homunculus, arg1: HomunculusAnal);
}

enum __ClosureCtx_6650 {
    Ctx(arg0: Int, arg1: Int, arg2: HomunculusAnal);
}

enum __ClosureCtx_6654 {
    Ctx(arg0: Array<Dynamic>, arg1: HomunculusAnal);
}

class HomunculusAnal extends GameCinematic {
    public var hom: en.Homunculus;
    public var body: en.UsableBody;
    public var hero: en.Hero;
    public var baseColor: Int;
    public var furyColor: Int;
    public var hasSpawn: Bool;
    public var itemDrop: Bool;
    public var skin: String;
    public var pipePos: tool.FPoint;

    public function new(hom: en.Homunculus, b: en.UsableBody, fromExistingBody: Bool, skin: String) {
        var var39: Bool;
        this.pipePos = null;
        this.furyColor = 16744448;
        this.baseColor = 2001377;
        super();
        this.skin = skin;
        this.hom = hom;
        this.body = b;
        this.pipePos = new tool.FPoint((hom.cx + hom.xr) * 24.0, (hom.cy + hom.yr) * 24.0 - hom.hei * 0.5);
        var deathItemKind: String = pr.Game.ME.user.pickDeathItem();
        var bossCellEntity: Array<en.loot.BossCell> = [null];
        if (deathItemKind != null) {
            var deathInventItem: tool.InventItem = tool.InventItem.fromItem(deathItemKind, null);
            this.itemDrop = false;
        }
        this.hasSpawn = false;
        hom.setDepth(Const.DP_ROOM_BACK);
        if (fromExistingBody) {
            hom.detachFromHero();
        }
        var animSpd: Int = 1;
        var startDurationF: Int = 19;
        this.cm.__beginNewQueue();
        if (!fromExistingBody) {
            this.cm.__add(() -> hom.visible = false, 0, null);
        }
        this.cm.__add(() -> hom.hasGravity = false, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(hom, !fromExistingBody), 0, null);
        this.cm.__add(__anon_14102, 0, null);
        this.cm.__add(__anon_14103, 500, null);
        if (!fromExistingBody) {
            this.cm.__add(() -> hom.visible = true, 0, null);
            this.cm.__add(() -> hom.hasGravity = true, 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/intro_slime_move3.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null), 0, null);
            this.cm.__add(__anon_14107, 0, null);
            this.cm.__add(__anon_14108, 2000, null);
        }
        this.cm.__add((__anon_14109).bind(__ClosureCtx_6641.Ctx(hom, this)), 0, null);
        this.cm.__add(__anon_14111, 0, "move");
        this.cm.__add(() -> hom.cancelVelocities(), 0, null);
        this.cm.__add(() -> hom.disableAllPhysics(), 0, null);
        this.cm.__add((__anon_14114).bind(__ClosureCtx_6641.Ctx(hom, this)), 0, null);
        this.cm.__add((__anon_14117).bind(__ClosureCtx_6641.Ctx(hom, this)), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/intro_slime_penetration.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null), 0, null);
        this.cm.__add(() -> this.cm.__addParallel(__anon_14122, 1000, null), 0, null);
        this.cm.__add(() -> this.body.setDepth(Const.DP_ROOM_MAIN), 0, null);
        this.cm.__add((__anon_14124).bind(__ClosureCtx_6641.Ctx(hom, this)), 0, null);
        this.cm.__add(__anon_14128, 0, "spawn");
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        var var20: Float = Math.ffloor(2.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(805306368);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(805306368, var20);
                    heroCd.fastCheck.set(805306368, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(function() {
        var play2: AnimManager = this.hero.spr.get_anim().play("rebirth", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = 1.25;
        }
        play2.onEnd((__anon_14131).bind(this.cm.signal));
    }, 0, null);
        this.cm.__add(() -> this.cm.__addParallel(() -> pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/intro_alive.wav", hxd.res.Sound) : hxd.res.Sound), 1.0, 1.0, null), 400, null), 0, null);
        this.cm.__add(__anon_14134, 0, "anim");
        this.cm.__add(__anon_14135, 200, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        if (arg0Hero.onDirChange != null && arg0Hero.dir != 1) {
            arg0Hero.onDirChange(1);
        }
        arg0Hero.dir = 1;
    }, 0, null);
        this.cm.__add(__anon_14137, 200, null);
        this.cm.__add(() -> {
        var play2: AnimManager = this.hero.spr.get_anim().play("headPopStart", null, null);
        if (!play2.destroyed && play2.stack.length > 0) {
            play2.stack[play2.stack.length - 1].speed = animSpd;
        }
        play2.play("headPopLoop", 99999, true);
        return;
    }, 0, null);
        this.cm.__add(() -> {
        var var2: HomunculusAnal = this;
        var var4: Int = startDurationF;
        var var12: Float = 1.0 / animSpd;
        var framesToSec2: Float = var2.framesToSec(2 * var4 * var12);
        this.repeat(this.headCharge, framesToSec2, 0.03);
        return;
    }, 0, null);
        this.cm.__add((__anon_14140).bind(__ClosureCtx_6650.Ctx(animSpd, startDurationF, this)), 0, null);
        this.cm.__add(__anon_14142, 0, "pop");
        this.cm.__add(() -> this.hero.pushScarf(2.0), 0, null);
        this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var arg0Hero2: en.Hero = this.hero;
        FlashLight.create(this.hero._level, (arg0Hero.cx + arg0Hero.xr) * 24.0, (arg0Hero2.cy + arg0Hero2.yr) * 24.0 - arg0Hero2.hei * 0.5, this.furyColor, 240.0, cast 2, 0.5, null);
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.fx.heroHeadPopFinal(this.hero, this.furyColor, null, null), 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.3, 1.0, 1.0), 0, null);
        this.cm.__add(() -> this.hero.heroHead.cineHeadMode = null, 0, null);
        this.cm.__add(() -> this.hero.setHeadMode(tool.HeadMode.Electric(16742656, 15213312), 1.5, null), 0, null);
        this.cm.__add(__anon_14149, 800, null);
        this.cm.__add(() -> this.hero.spr.get_anim().play("headPopEnd", null, null), 0, null);
        this.cm.__add(function() {
        var cdInst: tool.Cooldown.CdInst;
        var heroCd: tool.Cooldown = this.hero.cd;
        var var20: Float = Math.ffloor(0.5 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(809500672);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(809500672, var20);
                    heroCd.fastCheck.set(809500672, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
    }, 0, null);
        this.cm.__add(() -> pr.Game.ME.curLevel.viewport.track(this.hero, null), 0, null);
        this.cm.__add(__anon_14153, 400, null);
        if (deathItemKind != null) {
            var get4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(deathItemKind);
            var39 = get4.group == 9 && (get4.id == "BossRune1" || get4.id == "BossRune2" || get4.id == "BossRune3" || get4.id == "BossRune4" || get4.id == "BossRune5");
        } else {
            var39 = false;
        }
        if (var39 && !this.itemDrop) {
            this.cm.__add(() -> this.itemDrop = true, 0, null);
            this.cm.__add(() -> {
        var bossCell: en.loot.BossCell = new en.loot.BossCell(pr.Game.ME.curLevel, Std.int(this.pipePos.x / 24.0) + 1, Std.int(this.pipePos.y / 24.0) + 8, deathItemKind);
        bossCell.init();
        var var16: Array<en.loot.BossCell> = bossCellEntity;
        var16[0] = bossCell;
        return;
    }, 0, null);
            this.cm.__add(() -> bossCellEntity[0].hasGravity = false, 0, null);
            this.cm.__add(() -> bossCellEntity[0].hasGravity = true, 0, null);
            this.cm.__add(__anon_14158, 950, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.viewport.shakeS(0.3, 0.5, 0.4), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.homunculusLand((bossCellEntity[0].cx + bossCellEntity[0].xr) * 24.0, (bossCellEntity[0].cy + bossCellEntity[0].yr) * 24.0, 4473924), 0, null);
            this.cm.__add(() -> pr.Game.ME.curLevel.fx.landDirt((bossCellEntity[0].cx + bossCellEntity[0].xr) * 24.0, (bossCellEntity[0].cy + bossCellEntity[0].yr) * 24.0), 0, null);
            this.cm.__add(__anon_14162, 50, null);
            this.cm.__add(function() {
        var arg0Hero: en.Hero = this.hero;
        var var8: Int = (arg0Hero.dir * -1 >= 0 ? 1 : -1);
        if (arg0Hero.onDirChange != null && arg0Hero.dir != var8) {
            arg0Hero.onDirChange(var8);
        }
        arg0Hero.dir = var8;
    }, 0, null);
            this.cm.__add(__anon_14164, 200, null);
            this.cm.__add((__anon_14165).bind(__ClosureCtx_6654.Ctx(bossCellEntity, this)), 0, null);
            this.cm.__add(__anon_14167, 0, "pick");
            this.cm.__add(() -> this.activateSwitchBossRune(), 0, null);
        }
        this.cm.__add(() -> this.destroyed = true, 0, null);
        this.onSkip = () -> {
        var cdInst: tool.Cooldown.CdInst;
        var var30: Bool;
        if (!this.hasSpawn) {
            this.spawnHero();
        }
        this.hero.spr.get_anim().stopWithStateAnims();
        var hero2: en.Hero = this.hero;
        if (hero2.onDirChange != null && hero2.dir != 1) {
            hero2.onDirChange(1);
        }
        hero2.dir = 1;
        pr.Game.ME.curLevel.viewport.track(this.hero, null);
        var heroCd: tool.Cooldown = this.hero.cd;
        var var49: Float = Math.ffloor(0.5 * this.hero.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(809500672);
        if (get2 == null || var49 >= get2.frames || !false) {
            if (var49 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    heroCd.cdList.remove(get2);
                    get2.frames = 0.0;
                    heroCd.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var49;
                } else {
                    cdInst = new tool.Cooldown.CdInst(809500672, var49);
                    heroCd.fastCheck.set(809500672, cdInst);
                    heroCd.cdList.push(cdInst);
                }
            }
        }
        if (deathItemKind != null) {
            var get3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get(deathItemKind);
            var30 = get3.group == 9 && (get3.id == "BossRune1" || get3.id == "BossRune2" || get3.id == "BossRune3" || get3.id == "BossRune4" || get3.id == "BossRune5");
        } else {
            var30 = false;
        }
        if (var30 && !this.itemDrop) {
            this.itemDrop = true;
            var bossCell: en.loot.BossCell = new en.loot.BossCell(pr.Game.ME.curLevel, this.hero.cx, this.hero.cy, deathItemKind);
            bossCell.init();
            var var91: Array<en.loot.BossCell> = bossCellEntity;
            var91[0] = bossCell;
            this.activateSwitchBossRune();
        }
        this.destroyed = true;
        return;
    };
    }

    public function activateSwitchBossRune(): Void {
        if (pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.numBossCells != -1) {
            return;
        }
        var switchBR: en.inter.SwitchBossRune = (pr.Level.inlineL41(pr.Game.ME.curLevel.entitiesByClass, 11020) : Array<Dynamic>)[0];
        switchBR.hasBossRune = true;
    }

    public function spawnHero(): Void {
        var var35: Float;
        var var39: Float;
        var var45: Float;
        var var50: Float;
        this.hasSpawn = true;
        var user2: User = pr.Game.ME.user;
        var var6: String = this.skin;
        if (var6 == null) {
            var6 = "PrisonerDefault";
        }
        try {
            var get2: Dynamic = Data.item.byId.get(var6);
            if (get2 == null) {
                var6 = "PrisonerDefault";
            }
        } catch (get2:Dynamic) {
            var6 = "PrisonerDefault";
        }
        var group2: Int = (cast Data.item.byId.get(var6) : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).group;
        if (group2 != 13) {
            throw var6 + " is not a Skin ID !";
        }
        user2.heroSkin = var6;
        pr.Game.ME.hero.clean();
        this.hero = pr.Game.ME.initHero(this.hom._level, 0, 0, this.body, true, null);
        this.hero.heroHead.cineHeadMode = tool.HeadMode.None;
        this.hero.setPosCase(this.body.cx, this.body.cy, this.body.xr, this.body.yr);
        var hero2: Entity = this.hero;
        var lColor: h3d.Vector = this.hero.cachedLights[0].l.color;
        var w2: Float = lColor.w;
        if (w2 < 0.0) {
            var35 = 0.0;
        } else {
            if (w2 > 1.0) {
                var35 = 1.0;
            } else {
                var35 = w2;
            }
        }
        var var93: Int = Std.int(var35 * 255.0 + 0.499) << 24;
        var x2: Float = lColor.x;
        if (x2 < 0.0) {
            var39 = 0.0;
        } else {
            if (x2 > 1.0) {
                var39 = 1.0;
            } else {
                var39 = x2;
            }
        }
        var var99: Int = var93 | Std.int(var39 * 255.0 + 0.499) << 16;
        var y2: Float = lColor.y;
        if (y2 < 0.0) {
            var45 = 0.0;
        } else {
            if (y2 > 1.0) {
                var45 = 1.0;
            } else {
                var45 = y2;
            }
        }
        var var106: Int = var99 | Std.int(var45 * 255.0 + 0.499) << 8;
        var z2: Float = lColor.z;
        if (z2 < 0.0) {
            var50 = 0.0;
        } else {
            if (z2 > 1.0) {
                var50 = 1.0;
            } else {
                var50 = z2;
            }
        }
        var var114: Int = var106 | Std.int(var50 * 255.0 + 0.499) & 16777215;
        var var116: Null<Float> = 1.6;
        if (var116 == null) {
            var116 = 1.0;
        }
        FlashLight.create(hero2._level, (hero2.cx + hero2.xr) * 24.0, (hero2.cy + hero2.yr) * 24.0 - hero2.hei * 0.5, var114, 240.0, var116, null, null);
        this.body.destroy();
        this.hom.destroy();
        this.body.destroy();
        this.cm.signal("spawn");
    }

    public function headCharge(r: Float): Void {
        pr.Game.ME.curLevel.fx.heroHeadCharge(this.hero, r, this.furyColor);
        var var10: Null<Float> = 0.05;
        var var11: Null<Float> = 0.03;
        if (var11 == null) {
            var11 = 0.1;
        }
        if (var10 == null) {
            var10 = 0.35;
        }
        pr.Game.ME.curLevel.fx.customMask(this.baseColor, cast(var10, Float), 0.04, cast(var11, Float), cast(var11, Float) * 1.5, null);
        var var46: pr.Level = this.hero._level;
        var hero7: en.Hero = this.hero;
        var var66: Float = (hero7.cx + hero7.xr) * 24.0 + (10.0 + Math.random() * 90.0) * (Std.random(2) * 2 - 1);
        var hero2: en.Hero = this.hero;
        var hero3: en.Hero = this.hero;
        FlashLight.create(var46, var66, (hero2.cy + hero2.yr) * 24.0 - ((hero3.cy + hero3.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor, 144.0, 0.35, 0.2, null);
        var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
        var hero8: en.Hero = this.hero;
        var hero4: en.Hero = this.hero;
        var var118: Float = (hero4.cx + hero4.xr) * 24.0 + (40.0 + Math.random() * (40.0 + 150.0 * (1.0 - r) - 40.0)) * (Std.random(2) * 2 - 1);
        var hero5: en.Hero = this.hero;
        var var122: Float = hero5.cy + hero5.yr;
        var headX: Float = this.hero.get_headX();
        var hero9: en.Hero = this.hero;
        var hero6: en.Hero = this.hero;
        curLevelFx.heroHeadLightnings(hero8, var118, var122 * 24.0, headX, (hero9.cy + hero9.yr) * 24.0 - ((hero6.cy + hero6.yr) * 24.0 - this.hero.get_headY()) * r, this.baseColor);
    }

    public override function onDispose(): Void {
        var var7: Null<Int>;
        var var42: Null<Int>;
        var var46: Bool;
        var var56: Null<Int>;
        var var60: Bool;
        super.onDispose();
        var userStory: tool.StoryManager = pr.Game.ME.curLevel.game.user.story;
        if (userStory.counters.exists("kingKilled")) {
            var7 = userStory.counters.get("kingKilled");
        } else {
            var7 = 0;
        }
        if (var7 == 1) {
            var userStory2: tool.StoryManager = pr.Game.ME.user.story;
            if (userStory2.counters.exists("sawGiantDisapeared")) {
                var42 = userStory2.counters.get("sawGiantDisapeared");
            } else {
                var42 = 0;
            }
            var46 = var42 != 1;
        } else {
            var46 = false;
        }
        if (var46) {
            var userStory3: tool.StoryManager = pr.Game.ME.user.story;
            if (userStory3.counters.exists("cavernDoorOpened")) {
                var56 = userStory3.counters.get("cavernDoorOpened");
            } else {
                var56 = 0;
            }
            var60 = var56 != 1;
        } else {
            var60 = false;
        }
        if (var60 && pr.Game.ME.curLevel.map.id == "PrisonStart") {
            new GiantDisapeared(this.hero);
        }
        var courtyardReached: Int = 0;
        for (biomeStat in pr.Game.ME.user.userStats.biomes) {
            if (biomeStat.id == "PrisonCourtyard") {
                courtyardReached = biomeStat.reached;
            }
        }
        if (!pr.Game.ME.user.itemMeta.hasPermanentItem("TrainingUnlock") && pr.Game.ME.user.story.getNpcProgress(NpcId.Knight) == 4 && courtyardReached > 1 && pr.Game.ME.user.userStats.runs > 10) {
            pr.Game.ME.user.itemMeta.addPermanentItem("TrainingUnlock");
        }
    }

    public override function update(): Void {
        super.update();
    }

    public static function __anon_6276(var0: (Void -> Dynamic)): Float {
        return cast(var0(), Float);
    }

    public static function __anon_6278(var0: ((Dynamic) -> Void), var1: Float): Void {
        var0(var1);
    }

    public static function __anon_14102(): Void {
        var var0: pr.Game = pr.Game.ME;
        var var4: Null<Int> = 0;
        if (var4 == null) {
            var4 = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = var0.outlineColor;
            var var13: Null<Float> = cast 0;
            if (var13 == null) {
                var13 = 1.0;
            }
            var var26: Int = Std.int(cast(var13, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (var26 >> 16 & 255) / 255.0;
            outlineColor2.y = (var26 >> 8 & 255) / 255.0;
            outlineColor2.z = (var26 & 255) / 255.0;
            outlineColor2.w = (var26 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = var0.outlineColor;
            var var52: Null<Float> = 0.85;
            if (var52 == null) {
                var52 = 1.0;
            }
            var var62: Int = Std.int(cast(var52, Float) * 255.0) << 24 | cast(var4, Int);
            outlineColor3.x = (var62 >> 16 & 255) / 255.0;
            outlineColor3.y = (var62 >> 8 & 255) / 255.0;
            outlineColor3.z = (var62 & 255) / 255.0;
            outlineColor3.w = (var62 >>> 24) / 255.0;
        }
    }

    public static function __anon_14103(): Void {
    }

    public static function __anon_14107(): Void {
        var var41: CdInst;
        var curLevelViewport: Viewport = pr.Game.ME.curLevel.viewport;
        var cd2: Cooldown = curLevelViewport.cd;
        var var25: Float = Math.ffloor(curLevelViewport.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(226492416);
        if (var11 == null || var25 >= var11.frames || !false) {
            if (var25 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(226492416, true);
                if (var11 != null) {
                    var11.frames = var25;
                } else {
                    cd2.cdList.push(new CdInst(226492416, var25));
                }
            }
            if (null != null) {
                if (var25 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var41 = cd2._getCdObject(226492416);
                    if (var41 == null) {
                        throw 'cannot bind onComplete(${226492416}): cooldown ${226492416} isn\'t running';
                    }
                    var41.cb = null;
                }
            }
        }
    }

    public static function __anon_14108(): Void {
    }

    public static function __anon_14109(hom: __ClosureCtx_6641): Void {
        var body2: en.UsableBody = (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).body;
        (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).walkUntil((switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }), (body2.cx + body2.xr) * 24.0 + (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).body.dir * 25, -(switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).body.dir, 0.21, false, () -> (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).cm.signal("move"));
    }

    public static function __anon_14111(): Void {
    }

    public static function __anon_14114(hom: __ClosureCtx_6641): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).xr;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).xr = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, ((switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).body.dir == 1 ? 0.1 : 0.9), TType.TEaseIn, 1500.0);
    }

    public static function __anon_14117(hom: __ClosureCtx_6641): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).rotation;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).rotation = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).rotation + (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).dir * 0.5, TType.TEaseIn, 1500.0);
    }

    public static function __anon_14122(): Void {
        var var0: pr.Game = pr.Game.ME;
        var var4: Null<Int> = 0;
        if (var4 == null) {
            var4 = 16711680;
        }
        if (ui.Console.ME.flags.exists("noVignette")) {
            var outlineColor2: h3d.Vector = var0.outlineColor;
            var var13: Null<Float> = cast 0;
            if (var13 == null) {
                var13 = 1.0;
            }
            var var26: Int = Std.int(cast(var13, Float) * 255.0) << 24 | 0;
            outlineColor2.x = (var26 >> 16 & 255) / 255.0;
            outlineColor2.y = (var26 >> 8 & 255) / 255.0;
            outlineColor2.z = (var26 & 255) / 255.0;
            outlineColor2.w = (var26 >>> 24) / 255.0;
        } else {
            var outlineColor3: h3d.Vector = var0.outlineColor;
            var var53: Null<Float> = cast 0;
            if (var53 == null) {
                var53 = 1.0;
            }
            var var63: Int = Std.int(cast(var53, Float) * 255.0) << 24 | cast(var4, Int);
            outlineColor3.x = (var63 >> 16 & 255) / 255.0;
            outlineColor3.y = (var63 >> 8 & 255) / 255.0;
            outlineColor3.z = (var63 & 255) / 255.0;
            outlineColor3.w = (var63 >>> 24) / 255.0;
        }
    }

    public static function __anon_14124(hom: __ClosureCtx_6641): Void {
        var var5: (Void -> Float);
        var var7: ((Float) -> Void);
        var tw2: Tweenie = (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).tw;
        var var4: (Void -> Dynamic) = () -> (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).bodyScale;
        if (var4 == null) {
            var5 = null;
        } else {
            var5 = () -> cast(var4(), Float);
        }
        var var6: ((Dynamic) -> Void) = (this_) -> (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).bodyScale = cast(this_, Float);
        var7 = var6;
        var _tween: Tween = tw2.create_(var5, var7, null, 0.0, TType.TEaseIn, 1500.0);
        _tween.updateT(function(this_: Float) {
        var var24: Bool;
        var var170: CdInst;
        var var206: Float;
        var var45: Float;
        var var212: Float;
        var var218: Float;
        var var224: Float;
        var var57: Int;
        var var245: Int;
        var var246: Int;
        var var247: Int;
        var var249: Float;
        var var250: Int;
        var var252: Float;
        var var254: Float;
        var var260: Float;
        var var262: Float;
        var var263: Float;
        var var264: Float;
        var var69: Bool;
        var var320: CdInst;
        var var367: Float;
        var var368: Float;
        var var381: Float;
        var var388: Float;
        var var395: Float;
        var var418: Int;
        var var419: Int;
        var var420: Int;
        var var421: Int;
        var var423: Float;
        var var424: Int;
        var var427: Float;
        var var433: Float;
        var var440: Float;
        var var443: Float;
        var var444: Float;
        var var445: Float;
        var var74: Float = 0.03 * Math.sin((switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).ftime * (0.5 - this_ * 0.3));
        (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).body.sprScaleX = 1.0 + var74;
        var var86: Float = 0.06 * Math.cos((switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).ftime * (0.5 - this_ * 0.3));
        (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).body.sprScaleY = 1.0 + var86;
        FlashLight.create((switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; })._level, ((switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).cx + (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), ((switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).cy + (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).yr) * 24.0 - (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).hei * 0.5 + Math.random() * 10.0 * (Std.random(2) * 2 - 1), (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).color, 72.0 * (1.0 - this_), 0.05, null, null);
        var cd2: Cooldown = (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).cd;
        var var145: Float = 0.05 * (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).cd.baseFps;
        if (cd2.fastCheck.exists(230686720)) {
            var24 = true;
        } else {
            var var151: Float = Math.ffloor(var145 * 1000.0) / 1000.0;
            var var26: CdInst = cd2._getCdObject(230686720);
            if (var26 == null || var151 >= var26.frames || !false) {
                if (var151 <= 0.0) {
                    if (var26 != null) {
                        cd2.cdList.remove(var26);
                        var26.frames = 0.0;
                        var26.cb = null;
                        cd2.fastCheck.remove(var26.k);
                    }
                } else {
                    cd2.fastCheck.set(230686720, true);
                    if (var26 != null) {
                        var26.frames = var151;
                    } else {
                        cd2.cdList.push(new CdInst(230686720, var151));
                    }
                }
                if (null != null) {
                    if (var151 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var170 = cd2._getCdObject(230686720);
                        if (var170 == null) {
                            throw 'cannot bind onComplete(${230686720}): cooldown ${230686720} isn\'t running';
                        }
                        var170.cb = null;
                    }
                }
            }
            var24 = false;
        }
        if (!var24) {
            var curLevelFx: Fx = pr.Game.ME.curLevel.fx;
            var sprX: Float = (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).spr.x;
            var sprY: Float = (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).spr.y;
            var bodyDir: Int = (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).body.dir;
            var color2: Int = (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).color;
            var var201: Float = (color2 >> 16 & 255) / 255.0;
            var var203: Float = (color2 >> 8 & 255) / 255.0;
            var var205: Float = (color2 & 255) / 255.0;
            if (var203 >= var201 && var205 >= var201) {
                var206 = var201;
            } else {
                if (var205 >= var203) {
                    var206 = var203;
                } else {
                    var206 = var205;
                }
            }
            if (var201 >= var203 && var201 >= var205) {
                var45 = var201;
            } else {
                if (var203 >= var205) {
                    var45 = var203;
                } else {
                    var45 = var205;
                }
            }
            var var46: Float = var45 - var206;
            var var47: Float = 0.0;
            var var48: Float = 0.0;
            if (var46 != 0.0) {
                var48 = var46 / var45;
                var212 = ((var45 - var201) / 6.0 + var46 / 2.0) / var46;
                var218 = ((var45 - var203) / 6.0 + var46 / 2.0) / var46;
                var224 = ((var45 - var205) / 6.0 + var46 / 2.0) / var46;
                if (var201 == var45) {
                    var47 = var224 - var218;
                } else {
                    if (var203 == var45) {
                        var47 = 0.3333333333333333 + var212 - var224;
                    } else {
                        if (var205 == var45) {
                            var47 = 0.6666666666666666 + var218 - var212;
                        }
                    }
                }
                if (var47 < 0.0) {
                    var47 += 1.0;
                }
                if (var47 > 1.0) {
                    var47 -= 1.0;
                }
            }
            if (var48 == 0.0) {
                var57 = Math.round(0.4 * 255.0);
                var245 = var57;
                var246 = var57;
                var247 = var57;
            } else {
                var249 = var47 * 6.0;
                var250 = Math.floor(var47 * 6.0);
                var252 = 0.4 * (1.0 - var48);
                var254 = 0.4 * (1.0 - var48 * (var249 - var250));
                var260 = 0.4 * (1.0 - var48 * (1.0 - (var249 - var250)));
                if (var250 != 0 && var250 != 6) {
                    switch (var250) {
                        case 1:
                            var262 = var254;
                            var263 = 0.4;
                            var264 = var252;
                        case 2:
                            var262 = var252;
                            var263 = 0.4;
                            var264 = var260;
                        case 3:
                            var262 = var252;
                            var263 = var254;
                            var264 = 0.4;
                        case 4:
                            var262 = var260;
                            var263 = var252;
                            var264 = 0.4;
                        default:
                            var262 = 0.4;
                            var263 = var252;
                            var264 = var254;
                    }
                } else {
                    var262 = 0.4;
                    var263 = var260;
                    var264 = var252;
                }
                var247 = Math.round(var262 * 255.0);
                var246 = Math.round(var263 * 255.0);
                var245 = Math.round(var264 * 255.0);
            }
            curLevelFx.homunculusIntrospect(sprX, sprY, -bodyDir, var247 << 16 | var246 << 8 | var245);
        }
        var cd3: Cooldown = (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).cd;
        var var287: Float = 0.05 * (switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).cd.baseFps;
        if (cd3.fastCheck.exists(234881024)) {
            var69 = true;
        } else {
            var var296: Float = Math.ffloor(var287 * 1000.0) / 1000.0;
            var var299: CdInst = cd3._getCdObject(234881024);
            if (var299 == null || var296 >= var299.frames || !false) {
                if (var296 <= 0.0) {
                    if (var299 != null) {
                        cd3.cdList.remove(var299);
                        var299.frames = 0.0;
                        var299.cb = null;
                        cd3.fastCheck.remove(var299.k);
                    }
                } else {
                    cd3.fastCheck.set(234881024, true);
                    if (var299 != null) {
                        var299.frames = var296;
                    } else {
                        cd3.cdList.push(new CdInst(234881024, var296));
                    }
                }
                if (null != null) {
                    if (var296 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var320 = cd3._getCdObject(234881024);
                        if (var320 == null) {
                            throw 'cannot bind onComplete(${234881024}): cooldown ${234881024} isn\'t running';
                        }
                        var320.cb = null;
                    }
                }
            }
            var69 = false;
        }
        if (!var69) {
            var curLevelFx2: Fx = pr.Game.ME.curLevel.fx;
            var sprX2: Float = (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).spr.x;
            var sprY2: Float = (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).spr.y;
            var color3: Int = (switch (hom) { case __ClosureCtx_6641.Ctx(__param, _): __param; }).color;
            var var360: Float = (color3 >> 16 & 255) / 255.0;
            var var363: Float = (color3 >> 8 & 255) / 255.0;
            var var366: Float = (color3 & 255) / 255.0;
            if (var363 >= var360 && var366 >= var360) {
                var367 = var360;
            } else {
                if (var366 >= var363) {
                    var367 = var363;
                } else {
                    var367 = var366;
                }
            }
            if (var360 >= var363 && var360 >= var366) {
                var368 = var360;
            } else {
                if (var363 >= var366) {
                    var368 = var363;
                } else {
                    var368 = var366;
                }
            }
            var var369: Float = var368 - var367;
            var var370: Float = 0.0;
            var var371: Float = 0.0;
            if (var369 != 0.0) {
                var371 = var369 / var368;
                var381 = ((var368 - var360) / 6.0 + var369 / 2.0) / var369;
                var388 = ((var368 - var363) / 6.0 + var369 / 2.0) / var369;
                var395 = ((var368 - var366) / 6.0 + var369 / 2.0) / var369;
                if (var360 == var368) {
                    var370 = var395 - var388;
                } else {
                    if (var363 == var368) {
                        var370 = 0.3333333333333333 + var381 - var395;
                    } else {
                        if (var366 == var368) {
                            var370 = 0.6666666666666666 + var388 - var381;
                        }
                    }
                }
                if (var370 < 0.0) {
                    var370 += 1.0;
                }
                if (var370 > 1.0) {
                    var370 -= 1.0;
                }
            }
            if (var371 == 0.0) {
                var418 = Math.round(0.4 * 255.0);
                var419 = var418;
                var420 = var418;
                var421 = var418;
            } else {
                var423 = var370 * 6.0;
                var424 = Math.floor(var370 * 6.0);
                var427 = 0.4 * (1.0 - var371);
                var433 = 0.4 * (1.0 - var371 * (var423 - var424));
                var440 = 0.4 * (1.0 - var371 * (1.0 - (var423 - var424)));
                if (var424 != 0 && var424 != 6) {
                    switch (var424) {
                        case 1:
                            var443 = var433;
                            var444 = 0.4;
                            var445 = var427;
                        case 2:
                            var443 = var427;
                            var444 = 0.4;
                            var445 = var440;
                        case 3:
                            var443 = var427;
                            var444 = var433;
                            var445 = 0.4;
                        case 4:
                            var443 = var440;
                            var444 = var427;
                            var445 = 0.4;
                        default:
                            var443 = 0.4;
                            var444 = var427;
                            var445 = var433;
                    }
                } else {
                    var443 = 0.4;
                    var444 = var440;
                    var445 = var427;
                }
                var421 = Math.round(var443 * 255.0);
                var420 = Math.round(var444 * 255.0);
                var419 = Math.round(var445 * 255.0);
            }
            curLevelFx2.homunculusEntrance(sprX2, sprY2, var421 << 16 | var420 << 8 | var419);
        }
    }).end((switch (hom) { case __ClosureCtx_6641.Ctx(_, __param): __param; }).spawnHero);
    }

    public static function __anon_14128(): Void {
    }

    public static function __anon_14131(f: ((String) -> Void)): Void {
        f("anim");
    }

    public static function __anon_14134(): Void {
    }

    public static function __anon_14135(): Void {
    }

    public static function __anon_14137(): Void {
    }

    public static function __anon_14140(animSpd: __ClosureCtx_6650): Void {
        var delayer2: Delayer = (switch (animSpd) { case __ClosureCtx_6650.Ctx(_, _, __param): __param; }).delayer;
        var var5: (Void -> Void) = () -> (switch (animSpd) { case __ClosureCtx_6650.Ctx(_, _, __param): __param; }).cm.signal("pop");
        var var11: HomunculusAnal = (switch (animSpd) { case __ClosureCtx_6650.Ctx(_, _, __param): __param; });
        var var8: Int = (switch (animSpd) { case __ClosureCtx_6650.Ctx(_, __param, _): __param; });
        var var14: Float = 1.0 / (switch (animSpd) { case __ClosureCtx_6650.Ctx(__param, _, _): __param; });
        delayer2.addS(null, var5, var11.framesToSec(2 * var8 * var14));
    }

    public static function __anon_14142(): Void {
    }

    public static function __anon_14149(): Void {
    }

    public static function __anon_14153(): Void {
    }

    public static function __anon_14158(): Void {
    }

    public static function __anon_14162(): Void {
    }

    public static function __anon_14164(): Void {
    }

    public static function __anon_14165(bossCellEntity: __ClosureCtx_6654): Void {
        (switch (bossCellEntity) { case __ClosureCtx_6654.Ctx(_, __param): __param; }).heroWalkUntilEntity((switch (bossCellEntity) { case __ClosureCtx_6654.Ctx(_, __param): __param; }).hero, (switch (bossCellEntity) { case __ClosureCtx_6654.Ctx(__param, _): __param; })[0], cast 40, () -> (switch (bossCellEntity) { case __ClosureCtx_6654.Ctx(_, __param): __param; }).cm.signal("pick"));
    }

    public static function __anon_14167(): Void {
    }
}
