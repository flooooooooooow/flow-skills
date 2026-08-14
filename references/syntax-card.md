# Flow syntax card

Everything an assistant needs to write correct Flow, on one page. Verified
against Flow 0.11.1. When this disagrees with the repository, the repository
wins.

Host marks: **[A]** works on the default `flowc` host. **[P]** needs
`FLOW_HOST=python`.

---

## Comments and literals

```flow
# Comments start with a hash. Slashes are not comments.

42          # i32
42.0        # f64
"text"      # string
true false  # bool
```

## Variables **[A]**

```flow
let x: i32 = 42                 # immutable
let mut count: i32 = 0          # mutable
count = count + 1

const GRAVITY: f64 = 9.81       # file level
```

Types are always explicit in `let` and in signatures.

## Scalar types

`i32` `i64` `f32` `f64` `u8` `bool` `string` `void` `ptr<T>`

Cast with `as`: `count as f64`.

## Functions **[A]**

```flow
function add(a: i32, b: i32) -> i32 {
    return a + b
}

function greet(name: string) -> void {
    println(name)
}

export function shared(x: f64) -> f64 {   # visible to importers
    return x
}
```

`main` returns `i32`. Zero is success; any other value is a failure code you
choose.

## Control flow **[A]**

```flow
if x > 0 {
} elif x < 0 {
} else {
}

for i in 0 to 10 { }        # 0 up to but not including 10
while cond { }
break
continue
```

Boolean operators are `and`, `or`, `!`. Comparison is `==` `!=` `<` `<=` `>`
`>=`. Arithmetic is `+` `-` `*` `/` `%`.

## Structs **[A]**

```flow
struct Point {
    x: f64,
    y: f64
}

let p: Point = Point { x: 1.0, y: 2.0 }
println(p.x)
```

## Arrays **[A]**

```flow
let values: array<f64, 4> = [1.0, 2.0, 3.0, 4.0]
println(values[2])
```

Fixed size, size in the type. Row-major when used as a matrix.

## Enums and match **[A]**

```flow
enum TrafficLight {
    Red,
    Yellow,
    Green
}

function wait_seconds(light: TrafficLight) -> i32 {
    match light.tag {
        TrafficLight_Red => { return 30 }
        TrafficLight_Yellow => { return 5 }
        TrafficLight_Green => { return 25 }
    }
    return -1
}

let stop: TrafficLight = TrafficLight { tag: TrafficLight_Red }
```

Match on `.tag`. Variant constants are `EnumName_VariantName`.

## Printing **[P]**

```flow
println("text")
println(value)                        # exactly one value

printf("  [%d] INFO  %s\n", t, m)     # variadic, available on the Python host

extern {
    function printf(fmt: string, val: f64) -> i32   # or declare a fixed arity
}
printf("%.4f m\n", height)
```

`println` takes one value and is outside the Stage-A subset. For formatted
output, either call `printf` directly, as `examples/effects/showcase.flow`
does, or declare a fixed-arity `printf` in an `extern` block, as
`examples/evolution/bouncing_ball.flow` does. Declaring it with one argument
type and then calling it with another prints garbage, so pick one form per
file.

Inside a `capability` body, bind a string parameter to a local before
formatting it:

```flow
function info(msg: string) -> void {
    let m: string = msg
    printf("  log: %s\n", m)
}
```

## Imports **[P]**

```flow
import "stdlib/math.flow"
import "stdlib/audio/oscillators.flow"
import "stdlib/dynamics/state_space.flow"
```

Quoted path rooted at `stdlib/`, resolving to `lib/stdlib/`.

## C interop **[A]**

```flow
extern {
    function sqrt(x: f64) -> f64
    function fabs(x: f64) -> f64
    function malloc(size: i64) -> ptr<void>
}
```

Declare only what you use. A parsed `extern` is not a linked symbol.

## Pipelines **[P]**

```flow
let y: i32 = n |> twice |> square

let s: Stats = n |> Stats {          # fork one value through several pipelines
    doubled  = twice,
    squared  = square,
    plus_ten = add(_, 10),           # _ is the placeholder
}
```

Branches in a fork use `=` for a pipeline, keeping them distinct from the `:`
of a struct literal. The source is evaluated once and shared.

## Evolution **[P]**

```flow
flow Ball {
    state height      : f64 = 2.0
    state velocity    : f64 = 0.0
    param gravity     : f64 = 9.81
    param restitution : f64 = 0.8

    height evolves as velocity
    velocity evolves as -gravity

    when height reaches 0.0 {
        velocity becomes -restitution * velocity
        height becomes 0.0
    }
}

let mut ball: Ball = Ball_new()
Ball_step(&ball, dt)
println(ball.height)
```

`state` carries an initial condition, `param` is a model constant, `evolves as`
gives a derivative, `when ... reaches` is an event, `becomes` assigns inside an
event body. The compiler generates `X_new()` and `X_step(&x, dt)`.

Derivatives read the pre-step state. Event assignments are staged and applied
together. Zero crossing is detected at step granularity, so event times carry
O(dt) error.

## Effects **[P]**

```flow
effect Log {
    info(msg: string) -> void,
    warn(msg: string) -> void,
}

capability OpsLogger {
    effect Log,
    function info(msg: string) -> void {
        printf("INFO %s\n", msg)
    },
    function warn(msg: string) -> void {
    },
}

handle Log with OpsLogger {
    place_order(1001, 2)
}
```

One `capability` may list several effects: `effect Inventory, Notify,`. Note
the commas after each member. With no handler installed, operations fall back
to zeroed defaults silently; run with `FLOW_STRICT_EFFECTS=1` to abort instead.

Do not pass handlers as parameters. Dispatch goes through the installed
handler.

## Self-checking main

```flow
function main() -> i32 {
    if add(2, 2) != 4 {
        println("FAIL: add")
        return 1
    }
    if result != result {
        println("FAIL: NaN")
        return 2
    }
    println("OK")
    return 0
}
```

A distinct code per check is the house style, and it turns an example into a
test.

---

## Things Flow does not have

- `//` comments.
- Range syntax with `..`. Use `0 to n`.
- Implicit types in signatures.
- Reassignment of a plain `let`.
- `println` with several arguments.
- A garbage collector. Manual memory goes through `stdlib/memory.flow` and
  `ptr<T>`.
