## Reading the listings
- A line is the opcode name run together with its first operand, then the rest separated by '. '. `JSGter4. r1. 1` is JSGte, a=r4, b=r1, offset=1.
- rN is a register; in a method r0 is `this`. field#N is a field or method slot, named after ';' on original lines.
- Jump offsets count from the following instruction. A backward jump lands on a Label, which marks a loop.
- For comparison jumps: jump if `a OP b`. S is signed, U unsigned, Not is the negation (different from the opposite test when a float is NaN).

## How Haxe 4.0.5 compiles (observed with this compiler)
Fields and locals
- `f = f + x`, `f += x` and `f++` on a field of `this` read it with `Field rN. r0` and write with `SetField r0`. Other reads and writes of own fields use GetThis/SetThis. So `x = x * k` and `x = k * x` differ.
- `f += x` and `f = f + x` are identical. `n++` emits Incr; `n += 1` emits Int 1 and Add.
- `var o = this.other;` loads once. `other.n = other.n + other.hp` loads `other` twice, each with its own NullCheck.
- `var v; if (c) v = 1 else v = 2;` compiles like the ternary. `var v = 2; if (c) v = 1;` adds a Mov.
Branches
- A condition jumps past the block when it is false, often with operands swapped: `if (a > 0)` emits JSGte 0, a.
- Int `a < b` emits JSGte a, b. Float `a < b` emits JNotLt a, b, while float `!(a >= b)` emits JSGte.
- `if (c) return; rest;` and `if (!c) rest;` compile differently.
- `&&` and `||` short-circuit as separate jumps.
Loops
- `for (i in 0...m)` evaluates the bound once, then each pass copies the counter (Mov) and Incr's it before the body. A `while` increments where you write it.
- `for (v in arr)` keeps an index, checks it against the length, loads the element with a bounds check, and increments before the body.
Calls and arguments
- An omitted optional argument is passed as Null even when its default is not null; passing the default explicitly emits the value and ToDyn. The callee guards each default with JNotNull.
- Call0..CallN invoke one fixed function (including `super.f()`); CallThis and CallMethod dispatch through a method slot.
Conversions
- Int to Float is ToSFloat; `Std.int` is ToInt; Int into Null<Int> is ToDyn; Null<Int> into Int is SafeCast.
- `cast x` and `cast(x, T)` to a subclass both emit SafeCast. Casting the result of a generic `f<T>(c:Class<T>):T` emits UnsafeCast, so SafeCast where the original has UnsafeCast often means the callee's type parameter was lost.
Constants, inlining, strings, arrays
- Inline functions are expanded and their constants folded: `rnd(0.8, 1.2)`, written `min + Math.random() * (max - min)`, leaves 0.8 and 0.3999999999999999. Odd constants like that mean an inline call; call the function instead of writing them.
- `"a" + n` calls std.itos through a Ref, String.__alloc__, then String.__add__.
- `arr[i]` checks JULt i, length and yields a default when out of range; Int arrays read with Shl and GetMem, object arrays with GetArray. A literal `[1, 2]` is alloc_bytes, SetMem per element, then ArrayBase.allocI32.
Switch and closures
- An Int switch is one Switch with an offset for every value from 0 to the highest case. An enum switch is NullCheck, EnumIndex, Switch, then EnumField for bound parameters.
- A lambda that captures locals moves them into an enum (EnumAlloc, SetEnumField) and makes an InstanceClosure. A method used as a value is an InstanceClosure of that method; `.bind()` adds a second, anonymous one.

## Opcodes (name operands: meaning)
Mov dst. src: Copy value from src into dst register (dst = src)
Int dst. ptr: Load i32 constant from pool into dst (dst = @ptr)
Float dst. ptr: Load f64 constant from pool into dst (dst = @ptr)
Bool dst. value: Set boolean value in dst (dst = true/false)
Bytes dst. ptr: Load byte array from constant pool into dst (dst = @ptr)
String dst. ptr: Load string from constant pool into dst (dst = @ptr)
Null dst: Set dst register to null (dst = null)
Add dst. a. b: Add two numbers (dst = a + b)
Sub dst. a. b: Subtract two numbers (dst = a - b)
Mul dst. a. b: Multiply two numbers (dst = a * b)
SDiv dst. a. b: Signed division (dst = a / b)
UDiv dst. a. b: Unsigned division (dst = a / b)
SMod dst. a. b: Signed modulo (dst = a % b)
UMod dst. a. b: Unsigned modulo (dst = a % b)
Shl dst. a. b: Left shift (dst = a << b)
SShr dst. a. b: Signed right shift (dst = a >> b)
UShr dst. a. b: Unsigned right shift (dst = a >>> b)
And dst. a. b: Bitwise AND (dst = a & b)
Or dst. a. b: Bitwise OR (dst = a | b)
Xor dst. a. b: Bitwise XOR (dst = a ^ b)
Neg dst. src: Negate value (dst = -src)
Not dst. src: Boolean NOT (dst = !src)
Incr dst: Increment value (dst++)
Decr dst: Decrement value (dst--)
Call0 dst. fun: Call function with no args (dst = fun())
Call1 dst. fun. arg0: Call function with 1 arg (dst = fun(arg0))
Call2 dst. fun. arg0. arg1: Call function with 2 args (dst = fun(arg0, arg1))
Call3 dst. fun. arg0. arg1. arg2: Call function with 3 args (dst = fun(arg0, arg1, arg2))
Call4 dst. fun. arg0. arg1. arg2. arg3: Call function with 4 args (dst = fun(arg0, arg1, arg2, arg3))
CallN dst. fun. args: Call function with N args (dst = fun(args...))
CallMethod dst. field. args: Call method with N args (dst = obj.field(args...))
CallThis dst. field. args: Call this method with N args (dst = this.field(args...))
CallClosure dst. fun. args: Call closure with N args (dst = fun(args...))
StaticClosure dst. fun: Create closure from function (dst = fun)
InstanceClosure dst. fun. obj: Create closure from object method (dst = obj.fun)
VirtualClosure dst. obj. field: Create closure from object field (dst = obj.field)
GetGlobal dst. global: Get global value (dst = @global)
SetGlobal global. src: Set global value (@global = src)
Field dst. obj. field: Get object field (dst = obj.field)
SetField obj. field. src: Set object field (obj.field = src)
GetThis dst. field: Get this field (dst = this.field)
SetThis field. src: Set this field (this.field = src)
DynGet dst. obj. field: Get dynamic field (dst = obj[field])
DynSet obj. field. src: Set dynamic field (obj[field] = src)
JTrue cond. offset: Jump if true (if cond jump by offset)
JFalse cond. offset: Jump if false (if !cond jump by offset)
JNull reg. offset: Jump if null (if reg == null jump by offset)
JNotNull reg. offset: Jump if not null (if reg != null jump by offset)
JSLt a. b. offset: Signed comparison jump (less than)
JSGte a. b. offset: Signed comparison jump (greater than or equal)
JSGt a. b. offset: Signed comparison jump (greater than)
JSLte a. b. offset: Signed comparison jump (less than or equal)
JULt a. b. offset: Unsigned comparison jump (less than)
JUGte a. b. offset: Unsigned comparison jump (greater than or equal)
JNotLt a. b. offset: Negated comparison jump (not less than)
JNotGte a. b. offset: Negated comparison jump (not greater than or equal)
JEq a. b. offset: Jump if equal (if a == b jump by offset)
JNotEq a. b. offset: Jump if not equal (if a != b jump by offset)
JAlways offset: Unconditional jump
ToDyn dst. src: Convert to dynamic type (dst = (dyn)src)
ToSFloat dst. src: Convert to signed float (dst = (float)src)
ToUFloat dst. src: Convert to unsigned float (dst = (float)src)
ToInt dst. src: Convert to int (dst = (int)src)
SafeCast dst. src: Safe type cast with runtime check
UnsafeCast dst. src: Unchecked type cast
ToVirtual dst. src: Convert to virtual type
Label: Target for backward jumps (loops)
Ret ret: Return from function (return ret)
Throw exc: Throw exception
Rethrow exc: Rethrow exception
Switch reg. offsets. end: Multi-way branch based on integer value
NullCheck reg: Throw if null (if reg == null throw)
Trap exc. offset: Setup try-catch block
EndTrap exc: End try-catch block
GetI8 dst. bytes. index: Read i8 from bytes (dst = bytes[index])
GetI16 dst. bytes. index: Read i16 from bytes (dst = bytes[index])
GetMem dst. bytes. index: Read from memory (dst = bytes[index])
GetArray dst. array. index: Get array element (dst = array[index])
SetI8 bytes. index. src: Write i8 to bytes (bytes[index] = src)
SetI16 bytes. index. src: Write i16 to bytes (bytes[index] = src)
SetMem bytes. index. src: Write to memory (bytes[index] = src)
SetArray array. index. src: Set array element (array[index] = src)
New dst: Allocate new object (dst = new typeof(dst))
ArraySize dst. array: Get array length (dst = len(array))
Type dst. ty: Get type object (dst = type ty)
GetType dst. src: Get value's type (dst = typeof src)
GetTID dst. src: Get type ID (dst = typeof src)
Ref dst. src: Create reference (dst = &src)
Unref dst. src: Read reference (dst = *src)
Setref dst. value: Write reference (*dst = src)
MakeEnum dst. construct. args: Create enum variant (dst = construct(args...))
EnumAlloc dst. construct: Create enum with defaults (dst = construct())
EnumIndex dst. value: Get enum tag (dst = variant of value)
EnumField dst. value. construct. field: Get enum field (dst = (value as construct).field)
SetEnumField value. field. src: Set enum field (value.field = src)
Assert: Debug break
RefData dst. src: Get reference data
RefOffset dst. reg. offset: Get reference with offset
Nop: No operation
Prefetch value. field. mode: CPU memory prefetch hint
Asm mode. value. reg: Inline x86 assembly
Catch global: Catch exception handler (global register)
