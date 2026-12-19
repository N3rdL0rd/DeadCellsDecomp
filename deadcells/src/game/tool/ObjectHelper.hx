// This file has been completely decompiled.
package tool;

import light.LightedLayers.DeferredSprite;

class ObjectHelper {
    public static function getChildOfType(t: Class<Dynamic>, it: hxd.impl.ArrayIterator.ArrayIterator_h2d_Object): h2d.Object<Dynamic> {
        while (it.i < it.l) {
            var item: h2d.Object<Dynamic> = it.a[it.i++];
            if (Std.is(item, t)) {
                return item;
            }
            var result: h2d.Object<Dynamic>;
            result = tool.ObjectHelper.getChildOfType(t, new hxd.impl.ArrayIterator.ArrayIterator_h2d_Object(cast item.children));
            if (result != null) {
                return result;
            }
        }
        return null;
    }

    public static function getChildren(objects: Array<h2d.Object<Dynamic>>, results: Array<h2d.Object<Dynamic>>): Array<h2d.Object<Dynamic>> {
        for (object in objects) {
            results.push(object);
            tool.ObjectHelper.getChildren(object.children, results);
        }
        return results;
    }

    public static function getVisibleObjectsCount(objects: Array<h2d.Object<Dynamic>>): Int {
        var totalVisible: Int = 0;
        for (object in objects) {
            var isVisible: Bool;
            if (Std.is(object, DeferredSprite)) {
                isVisible = !(cast object : DeferredSprite).culled;
            } else {
                isVisible = object.visible;
            }
            if (isVisible) {
                totalVisible++;
            }
        }
        return totalVisible;
    }
}
