// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import tool.Cooldown.Weapon;
import en.Active;
class KingsSpear extends tool.Cooldown.Weapon {
    public var recentDeaths: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.recentDeaths = 0;
        super(o, i);
    }

    public override function onExecute(): Bool {
        var var41: Int;
        var var49: Float;
        var var51: Float;
        var var55: Float;
        var var57: Int;
        var pf: Platform;
        var var64: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
        if (props2.bump != null) {
            var owner2: en.Hero = this.owner;
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            var var38: Float = ownerDir * propsBump;
            if (owner2.life > 0 && !owner2.destroyed) {
                var41 = (var38 > 0.0 ? 1 : -1);
                var49 = 0.5 + (owner2.dx + owner2.bdx + (var38 < 0.0 ? -var38 : var38)) * 5.0;
                if (owner2.get_pf() == null) {
                    var51 = 0.0;
                } else {
                    var55 = owner2.cx + owner2.xr;
                    if (var41 == -1) {
                        var57 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var57 = pf.left + pf.wid - 1 + 1;
                    }
                    var64 = var55 - var57;
                    var51 = (var64 < 0.0 ? -var64 : var64);
                }
                if (var49 < var51) {
                    owner2.bump(var38, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var69: tool.Team = owner3._team;
            e = var69.opponentsIterator.reset(var69);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var var13: String;
        var cdInst: tool.Cooldown.CdInst;
        var ownerCd2: tool.Cooldown;
        var var97: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.hitFromWeapon(e, _cycle);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam122):
                    var13 = enumParam122;
                case Active(enumParam123):
                    var13 = enumParam123;
                case Talisman(enumParam124):
                    var13 = enumParam124;
                case BagItem(enumParam125):
                    var13 = enumParam125;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam126):
                    var13 = enumParam126;
                case PreciousLoot(enumParam127):
                    var13 = enumParam127;
                case Meta(enumParam128):
                    var13 = enumParam128;
                case Perk(enumParam129):
                    var13 = enumParam129;
                case Skin(enumParam130):
                    var13 = enumParam130;
                case Head(enumParam131):
                    var13 = enumParam131;
                case Aspect(enumParam132):
                    var13 = enumParam132;
                case BossRushStatueUnlock(enumParam133):
                    var13 = enumParam133;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.owner.cd.fastCheck.exists(1543503872));
        tool.atk.AttackUtils.hit(atk, e);
        if (e.life <= 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var60: Float = Math.ffloor(cast(inf.props.duration2, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1545601024);
            if (get2 == null || !(var60 < get2.frames) || !false) {
                if (var60 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var60;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1545601024, var60);
                        ownerCd.fastCheck.set(1545601024, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            if (Std.is(e, en.Mob)) {
                this.recentDeaths++;
            }
            var recentDeaths2: Null<Int> = this.recentDeaths;
            if (recentDeaths2 == inf.props.count) {
                this.owner._level.fx.kingsSpearPowerUp(this.owner);
                ownerCd2 = this.owner.cd;
                var97 = Math.ffloor(cast(inf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
                get3 = ownerCd2.fastCheck.get(1543503872);
                if (get3 == null || !(var97 < get3.frames) || !false) {
                    if (var97 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            ownerCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            ownerCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var97;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1543503872, var97);
                            ownerCd2.fastCheck.set(1543503872, cdInst2);
                            ownerCd2.cdList.push(cdInst2);
                        }
                    }
                }
                this.setWeaponGlow();
                super.setCritFeedback(inf.props.duration);
                this.recentDeaths = 0;
            }
        }
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        super.onOwnerCooldownEnd(k, idx);
        switch (k) {
            case "spearDeathReset":
                this.recentDeaths = 0;
            case "spearForceCrit":
                this.setWeaponGlow();
                this.owner.onBuffEnds();
        }
    }

    public override function setWeaponGlow(): Void {
        if (this.owner.cd.fastCheck.exists(1543503872)) {
            var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
            colorsData.push({ key: tool.Cooldown.Weapon.WEAPON_GLOW_KEY, inner: 16665857 });
            this.owner.setGlowDatas(colorsData, null);
        } else {
            super.setWeaponGlow();
        }
    }
}
