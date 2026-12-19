// This file has been completely decompiled.
class Power implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(Power);

    public var owner: Entity;
    public var tier: Int;
    public var cd: tool.Cooldown;
    public var destroyed: Bool;
    public var item: tool.InventItem;
    public var accu: Float;
    public var __uid: Int;

    public function new(owner: Entity, item: tool.InventItem) {
        var var13: Int = hxbit.Serializer.SEQ << 24;
        var var16: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var16;
        this.__uid = var13 | var16;
        this.destroyed = false;
        owner._level.registerPower(this);
        this.accu = 0.0;
        var var25: Int;
        if (item == null) {
            var25 = Std.int((owner.brutalityTier + owner.survivalTier + owner.tacticTier) / 3.0);
        } else {
            var25 = owner.getRelevantTierFor(item);
        }
        this.tier = var25;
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
        var owner2: Entity = this.owner;
        if (owner2.life > 0 && !owner2.destroyed && this.item != null) {
            (cast this.owner : en.Hero).triggerOnStopAffixes(this.item);
            return;
        }
    }

    public function getModifiedDuration(d: Float): Float {
        if (this.item.hasAffix("ExtendedDuration")) {
            return d * (1.0 + cast((cast Data.affix.byId.get("ExtendedDuration") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.prct, Float));
        }
        return d;
    }

    public function setDurationS(v: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        var var18: Float = Math.ffloor(v * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(241172480);
        if (get2 != null && var18 < get2.frames && false) {
        } else {
            if (var18 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var18;
                } else {
                    var cdInst: tool.Cooldown.CdInst;
                    cdInst = new tool.Cooldown.CdInst(241172480, var18);
                    cd2.fastCheck.set(241172480, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var owner2: Entity = this.owner;
        if (owner2.life > 0 && !owner2.destroyed) {
            this.cd.update(this.owner._level.tmod);
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(241172480);
            var var22: Float;
            if (get2 == null) {
                var22 = 0.0;
            } else {
                var22 = get2.frames;
            }
            if (var22 / this.cd.baseFps <= 0.0) {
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

    public function getCLID(): Int {
        return Power.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.owner);
        var tier2: Int = this.tier;
        if (tier2 >= 0 && tier2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = tier2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), tier2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.cd);
        var var44: Int = (this.destroyed ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var44;
        __ctx.addKnownRef(this.item);
        var accu2: Float = this.accu;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), accu2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, accu2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("owner");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.fieldsNames.push("tier");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("cd");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.Cooldown"));
        schema.fieldsNames.push("destroyed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("accu");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(Power.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
        this.destroyed = false;
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.owner = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var8: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var21: Int = input2.get(inPos2);
        if (var21 == 128) {
            var21 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.tier = var21;
        this.cd = (cast __ctx.getRef(tool.Cooldown, tool.Cooldown.__clid) : tool.Cooldown);
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.destroyed = input3.get(inPos3) != 0;
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.accu = float;
    }
}
