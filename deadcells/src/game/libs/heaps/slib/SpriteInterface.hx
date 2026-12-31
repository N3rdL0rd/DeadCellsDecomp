// From deepnightLibs (dn/heaps/slib/SpriteInterface.hx), Copyright (c) 2019 Sébastien Bénard, MIT License.
// Adapted to the version of Motion Twin's library that Dead Cells was built with.
package libs.heaps.slib;

import libs.heaps.slib.SpriteLib;

interface SpriteInterface {

	public var lib : SpriteLib;
	public var groupName : Null<String>;
	public var frame(default,null) : Int;
	public var destroyed : Bool;

	public var animAllocated : Bool;
	public var anim(get,never) : AnimManager;



	private function toString() : String;
	public function remove() : Void;

	public function set(?l:SpriteLib, ?g:String, frame:Int=0, stopAllAnims:Bool=false) : Void;
	public function setFrame(f:Int) : Void;

	public function totalFrames() : Int;
}
