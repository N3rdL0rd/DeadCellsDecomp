// This file has been completely decompiled.
package libs.heaps;

class MemoryManagerExtender {
    public static function getTextureMemoryUsed(mem: h3d.impl.ManagedBuffer.MemoryManager): Int {
        var usedMemory: Int = 0;
        for (texture in mem.textures) {
            usedMemory += (texture.width : Int) * (texture.height : Int) * hxd.Pixels.getBytesPerPixel(texture.format);
        }
        return usedMemory;
    }

    public static function getTexturesCount(mem: h3d.impl.ManagedBuffer.MemoryManager): Int {
        if (mem.textures != null) {
            return mem.textures.length;
        }
        return 0;
    }
}
