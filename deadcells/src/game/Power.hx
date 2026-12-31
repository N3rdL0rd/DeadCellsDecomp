// This file has been completely decompiled.
class Power implements hxbit.Serializable {
    @:s public var owner: Entity;
    @:s public var tier: Int;
    @:s public var cd: tool.Cooldown;
    @:s public var destroyed: Bool = false;
    @:s public var item: tool.InventItem;
    @:s public var accu: Float;

    public function new(owner: Entity, item: tool.InventItem) {
        owner._level.registerPower(this);
        this.accu = 0.0;
        var relevantTierFor: Int = (item == null ? Std.int((owner.brutalityTier + owner.survivalTier + owner.tacticTier) / 3.0) : owner.getRelevantTierFor(item));
        this.tier = relevantTierFor;
        this.owner = owner;
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        if (item != null) {
            this.item = item;
        }
    }

    public function shouldChangeLevelWithHero(): Bool {
        return false;
    }

    public function onReload(): Void {
        this.cd.init(this.onCooldownEnd);
    }

    public function onHeroLevelChanged(oldLevel: pr.Level): Void {
        if (this.shouldChangeLevelWithHero()) {
            oldLevel.unregisterPower(this);
            this.owner._level.registerPower(this);
        }
    }

    public function onEnd(): Void {
        var owner: Entity = this.owner;
        if (owner.life > 0 && !owner.destroyed && this.item != null) {
            (cast this.owner : en.Hero).triggerOnStopAffixes(this.item);
            return;
        }
    }

    public function getModifiedDuration(d: Float): Float {
        if (this.item.hasAffix("ExtendedDuration")) {
            return d * (1.0 + cast((cast Data.affix.byId.get("ExtendedDuration") : Rows.AffixRow).props.prct, Float));
        }
        return d;
    }

    public function setDurationS(v: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("duration", v * this.cd.baseFps, false);
    }

    public function destroy(): Void {
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public function onDispose(): Void {
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
    }

    public function preUpdate(): Void {
        var owner: Entity = this.owner;
        if (owner.life > 0 && !owner.destroyed) {
            this.cd.update(this.owner._level.tmod);
            var toolCdInst: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(this.cd.key("duration"));
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
            if (frames / this.cd.baseFps <= 0.0) {
                this.onDurationEnd();
                if (!this.destroyed) {
                    this.destroyed = true;
                    if (!this.owner.destroyed && this.owner._level != null) {
                        this.onEnd();
                    }
                }
            }
            return;
        }
        this.onOwnerDeath();
        if (!this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public function update(): Void {
        this.accu += this.owner._level.tmod;
        while (this.accu >= 2.0) {
            this.accu -= 2.0;
            if (!this.destroyed) {
                this.fixedUpdate();
            }
        }
    }

    public function fixedUpdate(): Void {
    }

    public function postUpdate(): Void {
    }

    public function onOwnerDeath(): Void {
    }

    public function onDurationEnd(): Void {
    }

    public function secToFrames(v: Float): Float {
        return v * hxd.Timer.wantedFPS;
    }

    public function framesToSec(v: Float): Float {
        return v / hxd.Timer.wantedFPS;
    }
}
