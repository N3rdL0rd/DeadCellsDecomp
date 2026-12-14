package hxd.snd;

interface Driver {
    function update(): Void;
    function unqueueBuffer(a0: hxd.snd.openal.AudioTypes.SourceHandle, a1: hxd.snd.openal.AudioTypes.BufferHandle): Void;
    function stopSource(a0: hxd.snd.openal.AudioTypes.SourceHandle): Void;
    function setSourceVolume(a0: hxd.snd.openal.AudioTypes.SourceHandle, a1: Float): Void;
    function setMasterVolume(a0: Float): Void;
    function setListenerParams(a0: h3d.Vector, a1: h3d.Vector, a2: h3d.Vector, a3: h3d.Vector): Void;
    function setBufferData(a0: hxd.snd.openal.AudioTypes.BufferHandle, a1: haxe.io.Bytes, a2: Int, a3: hxd.snd.SampleFormat, a4: Int, a5: Int): Void;
    function queueBuffer(a0: hxd.snd.openal.AudioTypes.SourceHandle, a1: hxd.snd.openal.AudioTypes.BufferHandle, a2: Int, a3: Bool): Void;
    function playSource(a0: hxd.snd.openal.AudioTypes.SourceHandle): Void;
    function getProcessedBuffers(a0: hxd.snd.openal.AudioTypes.SourceHandle): Int;
    function getPlayedSampleCount(a0: hxd.snd.openal.AudioTypes.SourceHandle): Int;
    function getEffectDriver(a0: String): hxd.snd.Driver.EffectDriver;
    function destroyBuffer(a0: hxd.snd.openal.AudioTypes.BufferHandle): Void;
    function createSource(): hxd.snd.openal.AudioTypes.SourceHandle;
    function createBuffer(): hxd.snd.openal.AudioTypes.BufferHandle;
}

class EffectDriver {
    public function new() {
    }

    public function acquire(): Void {
    }

    public function release(): Void {
    }

    public function update(e: Dynamic): Void {
    }

    public function bind(e: Dynamic, source: hxd.snd.openal.AudioTypes.SourceHandle): Void {
    }

    public function apply(e: Dynamic, source: hxd.snd.openal.AudioTypes.SourceHandle): Void {
    }

    public function unbind(e: Dynamic, source: hxd.snd.openal.AudioTypes.SourceHandle): Void {
    }
}
