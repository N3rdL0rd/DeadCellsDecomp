package hxsl;

private enum __ClosureCtx_17362 {
    Ctx(arg0: Array<Dynamic>, arg1: Array<Dynamic>);
}

class CacheFile extends hxsl.Flatten.Cache {
    public static var FILENAME: String = "res/shaders.cache";
    public static var USE_RESOURCE: Bool = false;

    public var allowCompile: Bool;
    public var recompileRT: Bool;
    public var waitCount: Int;
    public var isLoading: Bool;
    public var file: String;
    public var sourceFile: String;
    public var shaders: haxe.ds.StringMap<Dynamic>;
    public var runtimeShaders: Array<hxsl.RuntimeShader>;
    public var linkers: Array<{ var shader: hxsl.Shader; var vars: Array<hxsl.Output>; }>;
    public var compiledSources: haxe.ds.StringMap<Dynamic>;
    public var allSources: haxe.ds.StringMap<String>;

    public function new(allowCompile: Bool, recompileRT: Bool = false) {
        this.allSources = new haxe.ds.StringMap<String>();
        this.compiledSources = new haxe.ds.StringMap<Dynamic>();
        this.linkers = ([] : Array<{ var shader: hxsl.Shader; var vars: Array<hxsl.Output>; }>);
        this.runtimeShaders = ([] : Array<hxsl.RuntimeShader>);
        this.shaders = new haxe.ds.StringMap<Dynamic>();
        this.waitCount = 0;
        super();
        this.allowCompile = allowCompile;
        this.recompileRT = recompileRT;
        this.file = hxsl.CacheFile.FILENAME;
        this.sourceFile = this.file + "." + this.getPlatformTag();
        this.load();
    }

    public static function fileBytes(file: String): haxe.io.Bytes {
        if (hxsl.CacheFile.USE_RESOURCE) {
            return hxd.Res.load(file).entry.getBytes();
        }
        return sys.io.File.getBytes(file);
    }

    public static function fileExists(file: String): Bool {
        if (hxsl.CacheFile.USE_RESOURCE) {
            return hxd.Res.get_loader().exists(file);
        }
        return sys.FileSystem.exists(file);
    }

    public function getPlatformTag(): String {
        return "gl";
    }

    public override function getLinkShader(vars: Array<hxsl.Output>): hxsl.Shader {
        var shader_: hxsl.Shader = super.getLinkShader(vars);
        for (l in this.linkers) {
            if (l.shader == shader_) {
                return shader_;
            }
        }
        this.linkers.push(cast { shader: shader_, vars: vars.copy() });
        return shader_;
    }

    public function load(): Void {
        var change: Bool;
        this.isLoading = true;
        var t0: Float = Sys.time();
        if (hxsl.CacheFile.fileExists(this.file)) {
            this.loadShaders();
            if (hxsl.CacheFile.fileExists(this.sourceFile)) {
                this.loadSources();
            } else {
                if (!this.allowCompile) {
                    throw "Missing " + this.sourceFile;
                }
            }
            if (this.allowCompile) {
                change = false;
                for (r in this.runtimeShaders) {
                    if (r.vertex.code != null && r.fragment.code != null) {
                        continue;
                    }
                    change = true;
                    this.addSource(r);
                }
                if (change) {
                    this.save();
                }
            }
            this.log(this.runtimeShaders.length + " shaders loaded in " + hxd.Math.fmt(Sys.time() - t0) + "s");
        } else {
            if (!this.allowCompile) {
                throw "Missing " + this.file;
            }
        }
        if (this.linkCache.linked == null) {
            var makeDefaultShader2: hxsl.ShaderList = this.makeDefaultShader();
            this.linkCache.linked = super.link(makeDefaultShader2);
        }
        this.isLoading = false;
    }

    public function readString(f: haxe.io.Input): String {
        var len: Int = f.readByte();
        if (len == 0) {
            return null;
        }
        if (len == 255) {
            len = f.readInt32();
        }
        return f.readString(len - 1, null);
    }

    public function resolveShader(name: String): hxsl.Shader {
        var cl: Class<Dynamic> = std.Type.resolveClass(name);
        if (cl == null) {
            return null;
        }
        var shader_: hxsl.Shader = (cast std.Type.createEmptyInstance(cl) : hxsl.Shader);
        shader_.initialize();
        return shader_;
    }

    public function loadShaders(): Void {
        var name: String;
        var version1: String;
        var shader_1: hxsl.SharedShader;
        var missingShader: Bool;
        var shader_2: { var shader: hxsl.SharedShader; var version: String; };
        var shaderList: hxsl.ShaderList;
        var s: hxsl.Shader;
        var shaderShader: hxsl.SharedShader;
        var iBits: Int;
        var instanceCache2: haxe.ds.IntMap<hxsl.SharedShader.ShaderInstance>;
        var get2: hxsl.SharedShader.ShaderInstance;
        var var39: hxsl.SharedShader.ShaderInstance;
        var rt: hxsl.RuntimeShader;
        var rtSpec: { var instances: Array<Dynamic>; var signature: String; };
        var sdata: String;
        var r1: hxsl.RuntimeShader;
        var spec: { var inst: Array<Dynamic>; var signature: String; var specSign: String; };
        var scache: haxe.ds.IntMap<hxsl.SharedShader.ShaderInstance>;
        var inst: hxsl.SharedShader.ShaderInstance;
        var f: haxe.io.BytesInput = new haxe.io.BytesInput(hxsl.CacheFile.fileBytes(this.file), null, null);
        var version: Int = f.readInt32();
        var readString: (Void -> String) = () -> this.readString(f);
        var unserialize: (Void -> Array<Dynamic>) = () -> haxe.Unserializer.run(readString());
        var readIntHex: (Void -> Int) = function(): Int {
        var c: Int;
        var len: Int = f.readByte();
        if (len == 0) {
            return 0;
        }
        var x: Int = 0;
        for (i in 0...len) {
            c = f.readByte();
            if (c >= 48 && c <= 57) {
                c -= 48;
            } else {
                if (c >= 97 && c <= 102) {
                    c -= 87;
                } else {
                    c -= 55;
                }
            }
            x = x | c << (len - 1 - i) * 4;
        }
        return x;
    };
        var skip: (Void -> Void) = function() {
        if (f.readByte() != 10) {
            throw "assert";
        }
    };
        this.linkers = ([] : Array<{ var shader: hxsl.Shader; var vars: Array<hxsl.Output>; }>);
        var linkMap: haxe.ds.StringMap<hxsl.Shader> = new haxe.ds.StringMap<hxsl.Shader>();
        while (true) {
            skip();
            name = readString();
            if (name == null) {
                break;
            }
            var vars: Array<hxsl.Output> = cast unserialize();
            linkMap.set(name, this.getLinkShader(vars));
        }
        this.shaders = new haxe.ds.StringMap<Dynamic>();
        while (true) {
            skip();
            name = readString();
            if (name == null) {
                break;
            }
            version1 = readString();
            var shader_: hxsl.Shader = linkMap.get(name);
            if (shader_ == null) {
                var resolveShader2: hxsl.Shader = this.resolveShader(name);
                shader_ = resolveShader2;
                if (resolveShader2 == null) {
                    this.log("Missing shader " + name);
                    continue;
                }
            }
            shader_1 = shader_.shader;
            if (this.getShaderVersion(shader_1) != version1) {
                Sys.println("Shader " + name + " version differs");
            } else {
                this.shaders.set(name, { shader: shader_1, version: version1 });
            }
        }
        var runtimes: Array<{ var inst: Array<Dynamic>; var signature: String; var specSign: String; }> = ([] : Array<{ var inst: Array<Dynamic>; var signature: String; var specSign: String; }>);
        while (true) {
            skip();
            var specSign: String = readString();
            if (specSign == null) {
                break;
            }
            missingShader = false;
            var inst1: Array<{ var bits: Int; var index: Int; var shader: { var shader: hxsl.SharedShader; var version: String; }; }> = ([] : Array<{ var bits: Int; var index: Int; var shader: { var shader: hxsl.SharedShader; var version: String; }; }>);
            var i1: Int = 0;
            var readByte2: Int = f.readByte();
            while (i1 < readByte2) {
                i1++;
                name = readString();
                var get3: Dynamic = this.shaders.get(name);
                shader_2 = get3;
                if (shader_2 == null) {
                    missingShader = true;
                }
                inst1.push({ shader: shader_2, bits: readIntHex(), index: f.readByte() });
            }
            var sign: String = readString();
            if (missingShader) {
                continue;
            }
            runtimes.push({ signature: sign, specSign: specSign, inst: inst1 });
        }
        this.runtimeShaders = ([] : Array<hxsl.RuntimeShader>);
        if (this.recompileRT) {
            for (r in runtimes) {
                shaderList = null;
                r.inst.reverse();
                for (i in r.inst) {
                    s = (cast std.Type.createEmptyInstance(hxsl.Shader) : hxsl.Shader);
                    s.constBits = i.bits;
                    s.shader = i.shader.shader;
                    shaderShader = i.shader.shader;
                    iBits = i.bits;
                    instanceCache2 = shaderShader.instanceCache;
                    get2 = shaderShader.instanceCache.get(iBits);
                    if (get2 == null) {
                        var39 = shaderShader.makeInstance(iBits);
                    } else {
                        var39 = get2;
                    }
                    s.instance = var39;
                    s.priority = i.index;
                    shaderList = new hxsl.ShaderList(s, shaderList);
                }
                rt = super.link(shaderList);
                rtSpec = rt.spec;
                if (rt.spec.signature != r.specSign) {
                    throw "assert";
                }
                this.runtimeShaders.push(rt);
            }
        } else {
            var rtMap: haxe.ds.StringMap<{ var inst: Array<Dynamic>; var signature: String; var specSign: String; }> = new haxe.ds.StringMap<{ var inst: Array<Dynamic>; var signature: String; var specSign: String; }>();
            for (r in runtimes) {
                rtMap.set(r.specSign, r);
            }
            while (true) {
                skip();
                sdata = readString();
                if (sdata == null) {
                    break;
                }
                r1 = (cast haxe.Unserializer.run(sdata) : hxsl.RuntimeShader);
                spec = rtMap.get(r1.signature);
                if (spec == null) {
                    continue;
                }
                r1.signature = spec.signature;
                shaderList = null;
                spec.inst.reverse();
                for (i in spec.inst) {
                    s = (cast std.Type.createEmptyInstance(hxsl.Shader) : hxsl.Shader);
                    scache = i.shader.shader.instanceCache;
                    inst = scache.get(i.bits);
                    if (inst == null) {
                        inst = new hxsl.SharedShader.ShaderInstance(i.shader.shader.data);
                        scache.set(i.bits, inst);
                    }
                    s.constBits = i.bits;
                    s.shader = i.shader.shader;
                    s.instance = inst;
                    s.priority = i.index;
                    shaderList = new hxsl.ShaderList(s, shaderList);
                }
                this.addToCache(r1, shaderList);
                this.reviveRuntime(r1);
                this.runtimeShaders.push(r1);
            }
        }
    }

    public function addToCache(r: hxsl.RuntimeShader, shaders: hxsl.ShaderList): Void {
        var cs: hxsl.Cache.SearchMap;
        var c: hxsl.Cache.SearchMap = this.linkCache;
        var var5: hxsl.ShaderList = shaders;
        while (var5 != null) {
            var s: hxsl.Shader = var5.s;
            var next2: hxsl.ShaderList = var5.next;
            var5 = var5.next;
            var i: hxsl.SharedShader.ShaderInstance = s.instance;
            if (c.next == null) {
                c.next = new haxe.ds.IntMap<hxsl.Cache.SearchMap>();
            }
            var cNext: haxe.ds.IntMap<hxsl.Cache.SearchMap> = c.next;
            var get2: Dynamic = c.next.get(i.id);
            cs = get2;
            if (cs == null) {
                cs = new hxsl.Cache.SearchMap();
                c.next.set(i.id, cs);
            }
            c = cs;
        }
        c.linked = r;
    }

    public function loadSources(): Void {
        var sign: String;
        var s: { var fragment: String; var vertex: String; };
        var get2: String;
        var get3: String;
        var f: haxe.io.BytesInput = new haxe.io.BytesInput(hxsl.CacheFile.fileBytes(this.sourceFile), null, null);
        var version: Int = f.readInt32();
        var runtimeMap: haxe.ds.StringMap<hxsl.RuntimeShader> = new haxe.ds.StringMap<hxsl.RuntimeShader>();
        var r: hxsl.RuntimeShader = null;
        for (r_it in this.runtimeShaders) {
            r = r_it;
            runtimeMap.set(r.signature, r);
        }
        var readString: (Void -> String) = () -> this.readString(f);
        var skip: (Void -> Void) = function() {
        if (f.readByte() != 10) {
            throw "assert";
        }
    };
        this.compiledSources = new haxe.ds.StringMap<Dynamic>();
        var allSigns: haxe.ds.StringMap<Bool> = new haxe.ds.StringMap<Bool>();
        while (true) {
            skip();
            sign = readString();
            if (sign == null) {
                break;
            }
            var vertex: String = readString();
            var fragment: String = readString();
            if (this.compiledSources.exists(sign)) {
                throw "assert";
            }
            if (!runtimeMap.exists(sign)) {
                continue;
            }
            allSigns.set(vertex, true);
            allSigns.set(fragment, true);
            this.compiledSources.set(sign, { vertex: vertex, fragment: fragment });
        }
        this.allSources = new haxe.ds.StringMap<String>();
        var sourceMap: haxe.ds.StringMap<String> = new haxe.ds.StringMap<String>();
        while (true) {
            skip();
            var src: String = readString();
            if (src == null) {
                break;
            }
            sign = this.getSourceSign(src);
            if (!allSigns.exists(sign)) {
                continue;
            }
            this.allSources.set(src, sign);
            sourceMap.set(sign, src);
        }
        for (r in this.runtimeShaders) {
            s = this.compiledSources.get(r.signature);
            if (s == null) {
                if (!this.recompileRT) {
                    throw "Shader " + r.signature + " is missing source";
                }
            } else {
                get2 = sourceMap.get(s.vertex);
                r.vertex.code = get2;
                get3 = sourceMap.get(s.fragment);
                r.fragment.code = get3;
                if (r.vertex.code == null) {
                    throw 'Source ${r.signature} is missing code ${s.vertex}';
                }
                if (r.fragment.code == null) {
                    throw 'Source ${r.signature} is missing code ${s.fragment}';
                }
            }
        }
    }

    public function save(): Void {
        var var17: ((Dynamic, Dynamic) -> Int);
        var shaderShader: hxsl.SharedShader;
        var data2: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
        var s1: { var shader: hxsl.SharedShader; var version: String; };
        var var62: ((Dynamic, Dynamic) -> Int);
        var shaderData: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
        var name2: String;
        var var73: ((Dynamic, Dynamic) -> Int);
        var r: hxsl.RuntimeShader;
        var specInstances: Array<Dynamic>;
        var length2: Int;
        var shaderData2: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
        var name3: String;
        var src: { var fragment: String; var vertex: String; };
        var srcVertex: String;
        var s5: String;
        if (hxsl.CacheFile.USE_RESOURCE) {
            return;
        }
        var out: haxe.io.BytesOutput = new haxe.io.BytesOutput();
        out.writeInt32(1);
        var separator: (Void -> Void) = () -> out.writeByte(10);
        var writeString: ((String) -> Void) = function(str: String) {
        if (str == null) {
            out.writeByte(0);
            return;
        }
        var bytes: haxe.io.Bytes = haxe.io.Bytes.ofString(str, null);
        if (bytes.length < 254) {
            out.writeByte(bytes.length + 1);
        } else {
            out.writeByte(255);
            out.writeInt32(bytes.length + 1);
        }
        out.write(bytes);
    };
        var serialize: ((Dynamic) -> Void) = function(v: Dynamic) {
        var s: haxe.Serializer = new haxe.Serializer();
        s.useCache = true;
        s.useEnumIndex = true;
        s.serialize(v);
        writeString(s.toString());
    };
        var writeIntHex: ((Int) -> Void) = function(i: Int) {
        if (i == 0) {
            out.writeByte(0);
            return;
        }
        var str: String = StringTools.hex(i, null);
        out.writeByte(str.length);
        out.writeString(str, null);
    };
        var linkers2: Array<{ var shader: hxsl.Shader; var vars: Array<hxsl.Output>; }> = cast this.linkers;
        if (((l1, l2) -> Reflect.compare(l1.shader.shader.data.name, l2.shader.shader.data.name)) == null) {
            var17 = null;
        } else {
            var17 = (l1, l2) -> Reflect.compare(l1.shader.shader.data.name, l2.shader.shader.data.name);
        }
        linkers2.sort(var17);
        for (l in this.linkers) {
            separator();
            shaderShader = l.shader.shader;
            data2 = shaderShader.data;
            writeString(shaderShader.data.name);
            serialize(l.vars);
        }
        separator();
        writeString(null);
        var var59: Array<{ var shader: hxsl.SharedShader; var version: String; }> = ([] : Array<{ var shader: hxsl.SharedShader; var version: String; }>);
        var s: { function hasNext(): Bool; function next(): { var shader: hxsl.SharedShader; var version: String; }; } = this.shaders.iterator();
        while (s.hasNext()) {
            s1 = s.next();
            var59.push(s1);
        }
        var shaders: Array<{ var shader: hxsl.SharedShader; var version: String; }> = var59;
        if (((s1, s2) -> Reflect.compare(s1.version, s2.version)) == null) {
            var62 = null;
        } else {
            var62 = (s1, s2) -> Reflect.compare(s1.version, s2.version);
        }
        shaders.sort(var62);
        for (s1 in shaders) {
            separator();
            shaderData = s1.shader.data;
            name2 = shaderData.name;
            writeString(shaderData.name);
            writeString(s1.version);
        }
        separator();
        writeString(null);
        var runtimeShaders2: Array<hxsl.RuntimeShader> = cast this.runtimeShaders;
        var sortBySpec2: ((hxsl.RuntimeShader, hxsl.RuntimeShader) -> Int) = this.sortBySpec;
        var73 = sortBySpec2;
        runtimeShaders2.sort(var73);
        var r: hxsl.RuntimeShader = null;
        for (r_it in this.runtimeShaders) {
            r = r_it;
            separator();
            writeString(r.spec.signature);
            if (r.spec.instances.length >= 255) {
                throw "assert";
            }
            specInstances = r.spec.instances;
            length2 = specInstances.length;
            out.writeByte(specInstances.length);
            for (s2 in (cast r.spec.instances : Array<hxsl.RuntimeShader.ShaderInstanceDesc>)) {
                shaderData2 = s2.shader.data;
                name3 = shaderData2.name;
                writeString(shaderData2.name);
                writeIntHex(s2.bits);
                out.writeByte(s2.index);
            }
            writeString(r.signature);
        }
        separator();
        writeString(null);
        var var111: Int = 0;
        var runtimeShaders3: Array<hxsl.RuntimeShader> = cast this.runtimeShaders;
        while (var111 < runtimeShaders3.length) {
            r = runtimeShaders3[var111];
            var111++;
            separator();
            r = this.cleanRuntime(r);
            var s3: haxe.Serializer = new haxe.Serializer();
            s3.useCache = true;
            s3.useEnumIndex = true;
            s3.serialize(r);
            writeString(s3.toString());
        }
        separator();
        writeString(null);
        sys.io.File.saveBytes(this.file, out.getBytes());
        var bytesOutput: haxe.io.BytesOutput = new haxe.io.BytesOutput();
        out = bytesOutput;
        out.writeInt32(1);
        var var140: Array<String> = ([] : Array<String>);
        var k: { function hasNext(): Bool; function next(): String; } = this.compiledSources.keys();
        while (k.hasNext()) {
            var k1: String = k.next();
            var140.push(k1);
        }
        var sources: Array<String> = var140;
        sources.sort(Reflect.compare);
        for (s41 in sources) {
            separator();
            writeString(s41);
            src = this.compiledSources.get(s41);
            srcVertex = src.vertex;
            writeString(src.vertex);
            writeString(src.fragment);
        }
        separator();
        writeString(null);
        var var37: Array<String> = ([] : Array<String>);
        var s4: { function hasNext(): Bool; function next(): String; } = this.allSources.keys();
        while (s4.hasNext()) {
            s5 = s4.next();
            var37.push(s5);
        }
        sources = var37;
        sources.sort(Reflect.compare);
        for (s5 in sources) {
            separator();
            writeString(s5);
        }
        separator();
        writeString(null);
        sys.io.File.saveBytes(this.sourceFile, out.getBytes());
    }

    public function cleanRuntime(r: hxsl.RuntimeShader): hxsl.RuntimeShader {
        var rc: hxsl.RuntimeShader = new hxsl.RuntimeShader();
        rc.id = 0;
        rc.signature = r.spec.signature;
        rc.vertex = this.cleanRuntimeData(r.vertex);
        rc.fragment = this.cleanRuntimeData(r.fragment);
        return rc;
    }

    public function cleanRuntimeData(r: hxsl.RuntimeShader.RuntimeShaderData): hxsl.RuntimeShader.RuntimeShaderData {
        var vKind: hxsl.VarKind;
        var var17: hxsl.VarKind;
        var rc: hxsl.RuntimeShader.RuntimeShaderData = new hxsl.RuntimeShader.RuntimeShaderData();
        rc.vertex = r.vertex;
        rc.data = { name: null, vars: ([] : Array<CrashlinkStructs.Rec179>), funs: null };
        for (v in r.data.vars) {
            vKind = v.kind;
            if (r.vertex) {
                var17 = hxsl.VarKind.Input;
            } else {
                var17 = hxsl.VarKind.Output;
            }
            if (vKind == var17) {
                rc.data.vars.push(cast { id: v.id, name: v.name, kind: v.kind, type: v.type });
            }
        }
        rc.paramsSize = r.paramsSize;
        rc.globalsSize = r.globalsSize;
        rc.texturesCount = r.texturesCount;
        if (r.params != null) {
            rc.params = r.params.clone(true);
        }
        if (r.globals != null) {
            rc.globals = r.globals.clone(true);
        }
        if (r.textures != null) {
            rc.textures = r.textures.clone(true);
        }
        return rc;
    }

    public function reviveRuntime(r: hxsl.RuntimeShader): Void {
        r.id = hxsl.RuntimeShader.UID++;
        r.globals = new haxe.ds.IntMap<Dynamic>();
        this.reviveRuntimeData(r, r.vertex);
        this.reviveRuntimeData(r, r.fragment);
    }

    public function reviveRuntimeData(r: hxsl.RuntimeShader, rd: hxsl.RuntimeShader.RuntimeShaderData): Void {
        var rvGlobal: Array<((hxsl.RuntimeShader.AllocGlobal) -> Void)> = [null];
        var var18: ((hxsl.RuntimeShader.AllocGlobal) -> Void) = function(g: hxsl.RuntimeShader.AllocGlobal) {
        if (g == null) {
            return;
        }
        g.gid = cast(hxsl.Globals.allocID(g.path), Int);
        rvGlobal[0](g.next);
    };
        rvGlobal[0] = var18;
        var rvParam: Array<((hxsl.RuntimeShader.AllocParam) -> Void)> = [null];
        var var25: ((hxsl.RuntimeShader.AllocParam) -> Void) = (__anon_31432).bind(__ClosureCtx_17362.Ctx(rvGlobal, rvParam), _);
        rvParam[0] = var25;
        rvParam[0](rd.params);
        rvParam[0](rd.textures);
        rvGlobal[0](rd.globals);
        super.initGlobals(r, rd);
    }

    public function sortBySpec(r1: hxsl.RuntimeShader, r2: hxsl.RuntimeShader): Int {
        var minLen: Int;
        var i1: hxsl.RuntimeShader.ShaderInstanceDesc;
        var i2: hxsl.RuntimeShader.ShaderInstanceDesc;
        var instancesLength: Int = r1.spec.instances.length;
        var instancesLength2: Int = r2.spec.instances.length;
        if (instancesLength2 < instancesLength) {
            minLen = instancesLength2;
        } else {
            minLen = instancesLength;
        }
        for (i in 0...minLen) {
            i1 = r1.spec.instances[i];
            i2 = r1.spec.instances[i];
            if (i1.shader != i2.shader) {
                return Reflect.compare(i1.shader.data.name, i2.shader.data.name);
            }
        }
        for (i in 0...minLen) {
            i1 = r1.spec.instances[i];
            i2 = r1.spec.instances[i];
            if (i1.bits != i2.bits) {
                return i1.bits - i2.bits;
            }
        }
        return r1.spec.instances.length - r2.spec.instances.length;
    }

    public function makeDefaultShader(): hxsl.ShaderList {
        var link: hxsl.Shader = this.getLinkShader([hxsl.Output.Value("output.frag", null)]);
        var def: NullShader = new NullShader();
        def.updateConstants(null);
        return new hxsl.ShaderList(link, new hxsl.ShaderList(def, null));
    }

    public function log(str: String): Void {
        Sys.println(str);
    }

    public override function compileRuntimeShader(shaders: hxsl.ShaderList): hxsl.RuntimeShader {
        if (this.isLoading) {
            return super.compileRuntimeShader(shaders);
        }
        if (this.allowCompile) {
            var s: hxsl.RuntimeShader = super.compileRuntimeShader(shaders);
            this.onNewShader(s);
            this.waitCount++;
            haxe.Timer.delay(() -> this.addNewShader(s), 0);
            return s;
        }
        return this.onMissingShader(shaders);
    }

    public function getShaderVersion(s: hxsl.SharedShader): String {
        return haxe.crypto.Md5.encode(hxsl.Printer.shaderToString(s.data));
    }

    public function addNewShader(s: hxsl.RuntimeShader): Void {
        var shaderData: { var funs: Array<{ var args: Array<CrashlinkStructs.Rec179>; var expr: { var e: hxsl.TExprDef; var p: { var file: String; var max: Int; var min: Int; }; var t: hxsl.Type; }; var kind: hxsl.FunctionKind; var ref: CrashlinkStructs.Rec179; var ret: hxsl.Type; }>; var name: String; var vars: Array<CrashlinkStructs.Rec179>; };
        var name2: String;
        var inst: { var shader: hxsl.SharedShader; var version: String; };
        var version: String;
        this.runtimeShaders.push(s);
        this.addSource(s);
        for (i in s.spec.instances) {
            shaderData = i.shader.data;
            name2 = shaderData.name;
            inst = this.shaders.get(shaderData.name);
            if (inst == null) {
                version = this.getShaderVersion(i.shader);
                inst = { shader: i.shader, version: version };
                this.shaders.set(i.shader.data.name, inst);
            }
        }
        this.waitCount--;
        if (this.waitCount == 0) {
            this.save();
        }
    }

    public function allocSource(s: String): String {
        var sign: String = this.allSources.get(s);
        if (sign == null) {
            sign = this.getSourceSign(s);
            this.allSources.set(s, sign);
        }
        return sign;
    }

    public function getSourceSign(s: String): String {
        return haxe.crypto.Md5.encode(s).substr(0, 8);
    }

    public function addSource(s: hxsl.RuntimeShader): Void {
        var engine: h3d.Engine;
        if (!this.compiledSources.exists(s.signature)) {
            if (s.vertex.code == null || s.fragment.code == null) {
                engine = h3d.Engine.CURRENT;
                if (engine == null) {
                    engine = new h3d.Engine();
                }
                engine.driver.selectShader(s);
            }
            if (s.vertex.code == null || s.fragment.code == null) {
                throw "Missing shader code";
            }
            this.compiledSources.set(s.signature, { vertex: this.allocSource(s.vertex.code), fragment: this.allocSource(s.fragment.code) });
        }
    }

    public dynamic function onMissingShader(shaders: hxsl.ShaderList): hxsl.RuntimeShader {
        var var2: Array<String> = ([] : Array<String>);
        var var7: hxsl.ShaderList = shaders;
        while (var7 != null) {
            var s: hxsl.Shader = var7.s;
            var next2: hxsl.ShaderList = var7.next;
            var7 = var7.next;
            var2.push(s.instance.shader.name + ":" + s.priority);
        }
        this.log("Missing shader " + Std.string(var2));
        return super.link(null);
    }

    public dynamic function onNewShader(r: hxsl.RuntimeShader): Void {
        var dataName: String;
        var var16: String;
        var var2: Array<String> = ([] : Array<String>);
        for (i in r.spec.instances) {
            dataName = i.shader.data.name;
            if (i.bits == 0) {
                var16 = "";
            } else {
                var16 = ":" + StringTools.hex(i.bits, null);
            }
            var2.push(dataName + var16);
        }
        this.log("Compiled " + var2.join(" "));
    }

    public static function __anon_31432(rvGlobal: __ClosureCtx_17362, rvParam: hxsl.RuntimeShader.AllocParam): Void {
        if (rvParam == null) {
            return;
        }
        (switch (rvGlobal) { case __ClosureCtx_17362.Ctx(__param, _): __param; })[0](rvParam.perObjectGlobal);
        (switch (rvGlobal) { case __ClosureCtx_17362.Ctx(_, __param): __param; })[0](rvParam.next);
    }
}

private class NullShader extends hxsl.Shader {
    public static var SRC: String = "oy4:namey26:hxsl._CacheFile.NullShadery4:funsaoy3:retjy9:hxsl.Type:0:0y4:kindjy17:hxsl.FunctionKind:0:0y3:refoR0y6:vertexy2:idi-1129R5jy12:hxsl.VarKind:6:0y4:typejR4:14:1aoR3r3y4:argsahghgy4:exproy1:poy3:mini200y3:maxi238y4:filey129:%2Fhome%2Fplaydibuild%2FDocuments%2Fdc-mp2c%2Fclient_20260616_101923%2F.haxelib%2Fheaps%2Fgit-haxe4%2C0%2C2%2Fhxsl%2FCacheFile.hxgy1:tr3y1:ejy13:hxsl.TExprDef:4:1aoR14oR15i206R16i232R17R18gR19jR4:5:2i4jy12:hxsl.VecType:1:0R20jR21:5:3jy16:haxe.macro.Binop:4:0oR14oR15i206R16i221R17R18gR19r17R20jR21:1:1oR0y8:positionR9i-1127y6:parentoR0y6:outputR9i-1126R5jR10:4:0R11jR4:13:1ar21oR0y4:fragR9i-1128R25r22R5r23R11jR4:5:2i4r16ghgR5r23R11r17ggoR14oR15i224R16i232R17R18gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i224R16i228R17R18gR19jR4:14:1ahR20jR21:2:1jy12:hxsl.TGlobal:40:0gaoR14oR15i229R16i231R17R18gR19jR4:3:0R20jR21:0:1jy10:hxsl.Const:3:1d0ghgghgR12ahgoR3r3R5jR6:1:0R7oR0y8:fragmentR9i-1130R5r6R11jR4:14:1aoR3r3R12ahghgR13oR14oR15i262R16i296R17R18gR19r3R20jR21:4:1aoR14oR15i268R16i290R17R18gR19r26R20jR21:5:3r18oR14oR15i268R16i279R17R18gR19r26R20jR21:1:1r25goR14oR15i282R16i290R17R18gR19jR4:5:2i4r16R20jR21:8:2oR14oR15i282R16i286R17R18gR19r35R20jR21:2:1r36gaoR14oR15i287R16i289R17R18gR19r41R20jR21:0:1jR29:3:1d0ghgghgR12ahghy4:varsar22r5r50hg";
    public static var _SHADER: hxsl.SharedShader;

    public function new() {
        super();
    }

    public override function updateConstants(globals: hxsl.Globals): Void {
        this.constBits = 0;
        super.updateConstantsFinal(globals);
    }

    public override function getParamValue(index: Int): Dynamic {
        return null;
    }

    public override function getParamFloatValue(index: Int): Float {
        return 0.0;
    }
}
