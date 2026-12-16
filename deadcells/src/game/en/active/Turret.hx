// This file has been completely decompiled.
package en.active;

import light.PointLight;
import tool.Cooldown.Weapon;
import en.Active;
class Turret extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.Turret {
        var e: en.active.Turret = new en.active.Turret(h, cx, cy, i);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [41031, 30318, 38538];

    public var shootCdS: Float;
    public var areaLights: Array<PointLight>;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        this.areaLights = ([] : Array<PointLight>);
        super(h, cx, cy, i);
        this.bumpResistance = 0.6;
        this.dontStopBullets = true;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.Turret);

    public override function initStats(): Void {
        var var3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String = "";
        super.initStats();
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam35):
                        var9 = enumParam35;
                    case Active(enumParam36):
                        var9 = enumParam36;
                    case Talisman(enumParam37):
                        var9 = enumParam37;
                    case BagItem(enumParam38):
                        var9 = enumParam38;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam39):
                        var9 = enumParam39;
                    case PreciousLoot(enumParam40):
                        var9 = enumParam40;
                    case Meta(enumParam41):
                        var9 = enumParam41;
                    case Perk(enumParam42):
                        var9 = enumParam42;
                    case Skin(enumParam43):
                        var9 = enumParam43;
                    case Head(enumParam44):
                        var9 = enumParam44;
                    case Aspect(enumParam45):
                        var9 = enumParam45;
                    case BossRushStatueUnlock(enumParam46):
                        var9 = enumParam46;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = item3._itemData;
        }
        this.shootCdS = cast(var3.props.effectCD, Float) + Math.random() * 0.03;
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_turret_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast 1, null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.areaLights) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.areaLights = null;
    }

    public function canBeGrabbedByHomunculus(): Bool {
        return false;
    }

    public function getAttackTarget(): Entity {
        return null;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public function shoot(e: Entity): Void {
    }

    public override function fixedUpdate(): Void {
        var cd3: tool.Cooldown;
        var var49: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown;
        var var24: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(966787072)) {
            var e: Entity = this.getAttackTarget();
            if (e != null && !this.cd.fastCheck.exists(1872756736)) {
                cd3 = this.cd;
                var49 = Math.ffloor(this.shootCdS * this.cd.baseFps * 1000.0) / 1000.0;
                get3 = cd3.fastCheck.get(966787072);
                if (get3 == null || !(var49 < get3.frames) || !false) {
                    if (var49 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd3.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd3.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var49;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(966787072, var49);
                            cd3.fastCheck.set(966787072, cdInst2);
                            cd3.cdList.push(cdInst2);
                        }
                    }
                }
                this.shoot(e);
            } else {
                cd2 = this.cd;
                var24 = Math.ffloor(0.15 * this.cd.baseFps * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(966787072);
                if (get2 == null || !(var24 < get2.frames) || !false) {
                    if (var24 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var24;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(966787072, var24);
                            cd2.fastCheck.set(966787072, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Turret.__eclids;
    }

    public override function getCLID(): Int {
        return en.active.Turret.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var shootCdS2: Float = this.shootCdS;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), shootCdS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, shootCdS2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("shootCdS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.Turret.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.areaLights = ([] : Array<PointLight>);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shootCdS = float;
    }
}
