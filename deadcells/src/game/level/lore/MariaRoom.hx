// This file has been completely decompiled.
package level.lore;

import level.LoreManager;
import level.Room;
import libs.heaps.slib.HSprite;
class MariaRoom extends LoreManager {
    public static var __clid: Int = hxbit.Serializer.registerClass(level.lore.MariaRoom);

    public var catExam: en.inter.Examinable;

    public function new(l: pr.Level, r: Room) {
        super(l, r);
    }

    public function unlockCatExaminable(): Void {
        if (this.catExam != null && !pr.Game.ME.user.itemMeta.hasRevealedItem("SpawnCat") && !this.level.game.hero.hasBlueprint("SpawnCat")) {
            this.catExam.visible = true;
        }
    }

    public override function onCreateExaminable(custId: String, exam: en.inter.Examinable): Bool {
        if (!pr.Game.ME.user.itemMeta.hasRevealedItem("Maria") && !this.level.game.hero.hasBlueprint("Maria") || pr.Game.ME.user.itemMeta.hasRevealedItem("SpawnCat") && this.level.game.hero.hasBlueprint("SpawnCat")) {
            this.catExam = exam;
            this.catExam.visible = false;
        }
        return true;
    }

    public override function onCustomEvent(id: String, e: en.inter.Examinable): Void {
        var e1: en.inter.ItemDrop;
        var catEntityCd: tool.Cooldown;
        var var91: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onCustomEvent(id, e);
        var h: en.Hero = pr.Game.ME.hero;
        if (id == "unlockCat") {
            for (c in (cast pr.Level.inlineL41(this.level.entitiesByClass, 64573) : Array<en.mob.MariaCat>)) {
                c.destroy();
            }
            var cat: HSprite = super.getSprite("maria_chair");
            if (cat != null && cat != null && cat.parent != null) {
                cat.parent.removeChild(cat);
            }
            var activeItem: tool.InventItem = h.inventory.getActiveOn(0);
            if (activeItem != null) {
                e1 = new en.inter.ItemDrop(this.level, h.cx, h.cy, activeItem, false, false);
                e1.init();
                e1.dx = this.hero.dir * 0.2;
                e1.dy = -0.2;
                h.inventory.remove(activeItem);
            }
            var itemDrop: en.inter.ItemDrop = tool.utils.ItemUtils.dropAndUnlockItem(pr.Game.ME, "SpawnCat", e.cx, e.cy - 1);
            h.inventory.add(itemDrop.item);
            itemDrop.destroy();
            h.onEquipedItemsChange(true);
            this.level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/pick_active.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            h.activeSkillsManager.onActiveSkill(0, 0.0);
            for (catEntity in (cast pr.Level.inlineL41(this.level.entitiesByClass, 39194) : Array<en.mob.S_Cat>)) {
                catEntityCd = catEntity.cd;
                var91 = Math.ffloor(0.5 * catEntity.cd.baseFps * 1000.0) / 1000.0;
                fastCheck2 = catEntityCd.fastCheck;
                get2 = catEntityCd.fastCheck.get(490733568);
                if (get2 == null || !(var91 < get2.frames) || !false) {
                    if (var91 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            catEntityCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            catEntityCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var91;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(490733568, var91);
                            catEntityCd.fastCheck.set(490733568, cdInst);
                            catEntityCd.cdList.push(cdInst);
                        }
                    }
                }
                catEntity.mariaCineEnd();
            }
        }
    }

    public override function getCLID(): Int {
        return MariaRoom.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.catExam);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("catExam");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.inter.Examinable"));
        schema.isFinal = hxbit.Serializer.isClassFinal(MariaRoom.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.catExam = (cast __ctx.getRef(en.inter.Examinable, en.inter.Examinable.__clid) : en.inter.Examinable);
    }
}
