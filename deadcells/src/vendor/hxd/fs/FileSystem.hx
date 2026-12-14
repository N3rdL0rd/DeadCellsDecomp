package hxd.fs;

interface FileSystem {
    function get(a0: String): hxd.fs.FileEntry;
    function exists(a0: String): Bool;
}
