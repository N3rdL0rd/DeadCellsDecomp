// This file has been completely decompiled.
package tool;

import light.LightedLayers.DeferredSprite;

class ObjectHelper {
    public static function getChildOfType(t: Class<Dynamic>, it: hxd.impl.ArrayIterator<h2d.Object>): h2d.Object {
        while (it.i < it.l) {
            var item: h2d.Object = it.a[it.i++];
            if (Std.is(item, t)) {
                return item;
            }
            var result: h2d.Object;
            result = tool.ObjectHelper.getChildOfType(t, new hxd.impl.ArrayIterator<h2d.Object>(cast item.children));
            if (result != null) {
                return result;
            }
        }
        return null;
    }

    public static function getChildren(objects: Array<h2d.Object>, results: Array<h2d.Object>): Array<h2d.Object> {
        for (object in objects) {
            results.push(object);
            tool.ObjectHelper.getChildren(object.children, results);
        }
        return results;
    }

    public static function getVisibleObjectsCount(objects: Array<h2d.Object>): Int {
        var totalVisible: Int = 0;
        for (object in objects) {
            var isVisible: Bool = (Std.is(object, DeferredSprite) ? !(cast object : DeferredSprite).culled : object.visible);
            if (isVisible) {
                totalVisible++;
            }
        }
        return totalVisible;
    }
}
