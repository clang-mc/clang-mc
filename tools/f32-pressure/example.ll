; Small, hand-verifiable LLVM IR for pressure.py --self-test.
declare float @external(float)
declare float @llvm.fabs.f32(float)

define float @tree(float %a, float %b, float %c, float %d) {
  %p = fmul float %a, %b
  %q = fmul float %c, %d
  %sum = fadd float %p, %q
  ret float %sum
}

define float @diamond(i1 %choose, ptr %p, ptr %q) {
entry:
  br i1 %choose, label %left, label %right
left:
  %a = load float, ptr %p
  %x = fmul float %a, 2.0
  br label %join
right:
  %b = load float, ptr %q
  %y = fmul float %b, 3.0
  br label %join
join:
  %z = phi float [ %x, %left ], [ %y, %right ]
  %r = fadd float %z, 1.0
  ret float %r
}

define float @loop(float %seed, float %delta, i1 %stop) {
entry:
  br label %body
body:
  %sum = phi float [ %seed, %entry ], [ %next, %body ]
  %next = fadd float %sum, %delta
  br i1 %stop, label %exit, label %body
exit:
  ret float %next
}

define float @call(float %x, float %y) {
  %keep = fmul float %x, %x
  %result = call float @external(float %y)
  %r = fadd float %keep, %result
  ret float %r
}

define float @store(float %x, ptr %p) {
  %a = fmul float %x, %x
  store volatile i32 1, ptr %p
  %b = fadd float %a, 2.0
  ret float %b
}

define float @shared(float %x) {
  %a = fmul float %x, %x
  %b = fadd float %a, %a
  ret float %b
}

define float @intrinsic(float %x) {
  %keep = fmul float %x, %x
  %abs = call float @llvm.fabs.f32(float %x)
  %r = fadd float %keep, %abs
  ret float %r
}

define float @unreachable(float %x) {
entry:
  ret float %x
dead:
  %a = fmul float %x, %x
  ret float %a
}
