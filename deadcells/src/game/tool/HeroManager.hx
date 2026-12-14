// This file has been completely decompiled.
package tool;

class HeroManager implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(tool.HeroManager);

    public var hero: en.Hero;
    public var __uid: Int;

    public function new(h: en.Hero) {
        var var6: Int = hxbit.Serializer.SEQ << 24;
        var var9: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var9;
        this.__uid = var6 | var9;
        this.hero = h;
    }

    public function init(): Void {
    }

    public function preUpdate(): Void {
    }

    public function fixedUpdate(): Void {
    }

    public function postUpdate(): Void {
    }

    public function dispose(): Void {
    }

    public function onOwnerCooldownEnd(k: String, subIndex: Int): Void {
    }

    public function getCLID(): Int {
        return tool.HeroManager.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.hero);
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.isFinal = hxbit.Serializer.isClassFinal(tool.HeroManager.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
    }
}
