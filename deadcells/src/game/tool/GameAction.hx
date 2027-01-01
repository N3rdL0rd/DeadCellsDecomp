package tool;

/**
 * Ids of the bindable actions: indices into the binding tables of `tool.Controller`,
 * named like their keys in the controller config file.
 */
@:enum abstract GameAction(Int) from Int to Int {
    var JUMP = 0;
    var DODGE = 1;
    var MAIN_WEAPON = 2;
    var SIDE_WEAPON = 3;
    var RIGHT_SKILL = 4;
    var LEFT_SKILL = 5;
    var ACTIVATE = 6;
    var HEAL = 7;
    var MENU = 8;
    var MAP = 9;
    var UP = 10;
    var LEFT = 11;
    var DOWN = 12;
    var RIGHT = 13;
    var VALIDATE = 14;
    var MENU_SECONDARY = 15;
    var CANCEL = 16;
    var MAP_ZOOM_IN = 17;
    var MAP_ZOOM_OUT = 18;
    var MAP_FOCUS = 19;
    var UI_SWAP = 20;
    var UI_SWAP_ALT = 21;
    var UI_PREV = 22;
    var UI_NEXT = 23;
    var MAP_LEFT = 24;
    var MAP_RIGHT = 25;
    var MAP_UP = 26;
    var MAP_DOWN = 27;
    var HOMUNCULUS = 28;
    var CAM_UP = 29;
    var CAM_LEFT = 30;
    var CAM_DOWN = 31;
    var CAM_RIGHT = 32;
    var MAP_SWITCH = 33;
    var UI_SWAP_BP = 34;
    var LONG_ACTIVATE = 35;
    var DIVE_ATTACK = 36;
    var JUMP_DOWN = 37;
}
