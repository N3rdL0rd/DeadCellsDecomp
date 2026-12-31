// This file has been completely decompiled.
package tool.weap.sh;

import tool.Cooldown.Weapon;
import en.Active;

class Rampart extends tool.weap.BaseShield {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.holdAnimId = "blockRampart";
        this.parryAnimId = "blockEndRampart";
    }

    public override function onShieldCounterSuccessful(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldCounterSuccessful(sourceAtk, fullParry);
        if (fullParry) {
            var item2: tool.InventItem = this.item;
            var d: Null<Float> = item2.getItemData().props.duration;
            this.owner.setAffectS(28, cast(d, Float));
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("rampartBubble", cast(d, Float) * this.owner.cd.baseFps, false);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var item3: tool.InventItem = this.item;
            ownerCd2.setF("beforeWarnEndRampartBubble", (cast(d, Float) - cast(item3.getItemData().props.duration2, Float)) * ownerCd3.baseFps, false);
            this.owner.bdx = 0.0;
            this.owner.dx = 0.0;
        }
    }

    public override function onOwnerAttackResultReceived(a: tool.atk.AttackData): Void {
        super.onOwnerAttackResultReceived(a);
        if (!this.item.hasAffix("MirrorCoating")) {
            return;
        }
        if (a.isBlocked()) {
            if (this.owner.affects[28].length > 0 && this.owner.cd.has("rampartBubble")) {
                var aSourceAlive: Bool;
                if (!a.hasTag(18) && (a.source == null || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
                    aSourceAlive = false;
                } else {
                    var aSource: Entity;
                    aSource = a.source;
                    aSourceAlive = aSource.life > 0 && !aSource.destroyed;
                }
                if (aSourceAlive) {
                    super.onShieldBlock(a, false);
                    this.owner._level.fx.frontShieldHit(this.owner, 6921449);
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var owner2: en.Hero;
                    owner2 = this.owner;
                    this.owner._level.fx.hitLines((owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, this.owner.dir, 16777215, null);
                    this.playHitSfx(null, null);
                    super.shieldCounterAttack(a, false);
                }
            }
        }
    }

    public override function onOwnerCooldownEnd(k: String, idx: Int): Void {
        var enumParam: String = "beforeWarnEndRampartBubble";
        if (k == "beforeWarnEndRampartBubble") {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var item: tool.InventItem = this.item;
            ownerCd.setF("warnEndRampartBubble", cast(item.getItemData().props.duration2, Float) * ownerCd2.baseFps, false);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var flag: Bool;
        if (this.owner.cd.has("warnEndRampartBubble")) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var ownerCd: tool.Cooldown = this.owner.cd;
            var item2: tool.InventItem = this.item;
            var frames: Float = cast(item2.getItemData().props.tick, Float) * ownerCd.baseFps;
            var flag2: Bool;
            if (ownerCd2.has("warnEndRampartBubbleTick")) {
                flag2 = true;
            } else {
                ownerCd2.setF("warnEndRampartBubbleTick", frames, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.owner.cd.fastCheck.get(this.owner.cd.key("warnEndRampartBubble"));
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
            var value2: Float = frames / this.owner.cd.baseFps;
            var item3: tool.InventItem = this.item;
            var lastWarning: Bool = value2 < cast(item3.getItemData().props.tick, Float);
            this.owner._level.fx.shieldWarning(this.owner, (lastWarning ? 16711680 : 16737792), 1.0);
        }
    }
}
