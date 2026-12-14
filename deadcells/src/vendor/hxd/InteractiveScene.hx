package hxd;

interface InteractiveScene extends h3d.IDrawable {
    function setEvents(a0: hxd.SceneEvents): Void;
    function isInteractiveVisible(a0: CrashlinkStructs.Rec281): Bool;
    function handleEvent(a0: hxd.Event, a1: CrashlinkStructs.Rec281): CrashlinkStructs.Rec281;
    function dispatchListeners(a0: hxd.Event): Void;
    function dispatchEvent(a0: hxd.Event, a1: CrashlinkStructs.Rec281): Void;
}
