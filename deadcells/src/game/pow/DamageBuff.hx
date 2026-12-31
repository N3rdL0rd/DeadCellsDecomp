// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class DamageBuff extends Power {
    @:s public var color: Int = 8859647;

    public function new(o: Entity, i: tool.InventItem) {
        super(o, i);
        var spd: Float = 3.0;
        var play: AnimManager = this.owner.spr.get_anim().play("headPopStart", null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame();
        var d: Float = this.owner.spr.get_anim().getDurationS(30.0) / spd - 0.05;
        var itemData: Rows.ItemRow2;
        var cdInst: tool.Cooldown.ToolCdInst;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            if (item._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind: tool.InventItemKind = item.kind;
                var enumParam: String;
                switch (kind) {
                    case Weapon(enumParam111):
                        enumParam = enumParam111;
                    case Active(enumParam112):
                        enumParam = enumParam112;
                    case Talisman(enumParam113):
                        enumParam = enumParam113;
                    case BagItem(enumParam114):
                        enumParam = enumParam114;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam115):
                        enumParam = enumParam115;
                    case PreciousLoot(enumParam116):
                        enumParam = enumParam116;
                    case Meta(enumParam117):
                        enumParam = enumParam117;
                    case Perk(enumParam118):
                        enumParam = enumParam118;
                    case Skin(enumParam119):
                        enumParam = enumParam119;
                    case Head(enumParam120):
                        enumParam = enumParam120;
                    case Aspect(enumParam121):
                        enumParam = enumParam121;
                    case BossRushStatueUnlock(enumParam122):
                        enumParam = enumParam122;
                }
                item._itemData = dataItem.byId.get(enumParam);
            }
            itemData = (cast item._itemData);
        }
        super.setDurationS(d + super.getModifiedDuration(cast(itemData.props.duration, Float)));
        (cast this.owner : en.Hero).lockControlsS(d + 0.03);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(257949696, d * this.cd.baseFps, false);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_corruptdmg.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        var enumParam: String = "casting";
        if (k == "casting") {
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam154):
                            enumParam = enumParam154;
                        case Active(enumParam155):
                            enumParam = enumParam155;
                        case Talisman(enumParam156):
                            enumParam = enumParam156;
                        case BagItem(enumParam157):
                            enumParam = enumParam157;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam158):
                            enumParam = enumParam158;
                        case PreciousLoot(enumParam159):
                            enumParam = enumParam159;
                        case Meta(enumParam160):
                            enumParam = enumParam160;
                        case Perk(enumParam161):
                            enumParam = enumParam161;
                        case Skin(enumParam162):
                            enumParam = enumParam162;
                        case Head(enumParam163):
                            enumParam = enumParam163;
                        case Aspect(enumParam164):
                            enumParam = enumParam164;
                        case BossRushStatueUnlock(enumParam165):
                            enumParam = enumParam165;
                    }
                    item3._itemData = dataItem.byId.get(enumParam);
                }
                itemData = (cast item3._itemData);
            }
            var duration: Float = super.getModifiedDuration(cast(itemData.props.duration, Float));
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem2 = Data.item;
                    var kind3: tool.InventItemKind;
                    kind3 = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam166):
                            enumParam = enumParam166;
                        case Active(enumParam167):
                            enumParam = enumParam167;
                        case Talisman(enumParam168):
                            enumParam = enumParam168;
                        case BagItem(enumParam169):
                            enumParam = enumParam169;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam170):
                            enumParam = enumParam170;
                        case PreciousLoot(enumParam171):
                            enumParam = enumParam171;
                        case Meta(enumParam172):
                            enumParam = enumParam172;
                        case Perk(enumParam173):
                            enumParam = enumParam173;
                        case Skin(enumParam174):
                            enumParam = enumParam174;
                        case Head(enumParam175):
                            enumParam = enumParam175;
                        case Aspect(enumParam176):
                            enumParam = enumParam176;
                        case BossRushStatueUnlock(enumParam177):
                            enumParam = enumParam177;
                    }
                    item4._itemData = dataItem2.byId.get(enumParam);
                }
                itemData2 = (cast item4._itemData);
            }
            var dmgPrct: Float = cast(itemData2.props.prct2, Float) * (1.0 + this.item.getDamageBonus());
            this.owner.setAffectS(95, duration, dmgPrct, null);
            var anim: AnimManager = this.owner.spr.get_anim();
            var secToFrames: Float = super.secToFrames(0.2);
            if (secToFrames > 0.0) {
                anim.play("headPopLoop", null, null).loop(null);
                if (!anim.destroyed && anim.stack.length > 0) {
                    anim.stack[anim.stack.length - 1].playDuration = secToFrames;
                }
            }
            (cast this.owner : en.Hero).setHeadMode(tool.HeadMode.Electric(this.color, this.color), duration, null);
            this.owner._level.fx.customMask(this.color, 0.35, 0.04, 0.1, 0.15000000000000002, null);
            var owner3: Entity = this.owner;
            var owner2: Entity = this.owner;
            FlashLight.create(this.owner._level, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.color, 192.0, cast 2, cast 2, null);
            this.owner._level.fx.heroHeadPopFinal((cast this.owner : en.Hero), this.color, null, null);
            this.owner._level.viewport.shakeS(0.2, 0.8, 1.0);
        }
    }

    public override function onEnd(): Void {
        super.onEnd();
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.5;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this.owner._level.fx.customMask(this.color, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        this.owner._level.fx.headDotsExplosion(this.owner.get_headX(), this.owner.get_headY(), this.color);
        var lAudio = this.owner._level.lAudio;
        var loader = hxd.Res.get_loader();
        lAudio.playEvent((cast loader.loadCache("sfx/active/active_orb.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.destroyed) {
            return;
        }
        if (!this.cd.fastCheck.exists(257949696)) {
            var cd2: tool.Cooldown = this.cd;
            var value: Float = 0.06 * this.cd.baseFps;
            var flag: Bool;
            if (cd2.fastCheck.exists(423624704)) {
                flag = true;
            } else {
                var value2: Float;
                cd2._setF(423624704, value, false);
                flag = false;
            }
            if (!flag) {
                this.owner._level.fx.superPower(this.owner, 9726645);
            }
        }
    }
}
