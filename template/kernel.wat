;; The starter module: OUT = IN * AMOUNT + OFFSET, kept within -1..1.
;; Change tick() to make it yours. See README.md.
(module
  (import "env" "memory" (memory 1))

  (global $in (mut f32) (f32.const 0))
  (global $amount (mut f32) (f32.const 0.5))
  (global $offset (mut f32) (f32.const 0))

  (func (export "init") (param $sampleRate f32) (param $seed i32))

  ;; params in manifest order: 0 AMOUNT, 1 OFFSET
  (func (export "set_param") (param $i i32) (param $v f32)
    (if (i32.eq (local.get $i) (i32.const 0)) (then (global.set $amount (local.get $v))))
    (if (i32.eq (local.get $i) (i32.const 1)) (then (global.set $offset (local.get $v)))))

  ;; cv_in ports in manifest order: 0 IN
  (func (export "set_cv") (param $i i32) (param $v f32)
    (if (i32.eq (local.get $i) (i32.const 0)) (then (global.set $in (local.get $v)))))

  ;; one control step, dt seconds long; write each cv_out as an f32 from out_ptr()
  (func (export "tick") (param $dt f32)
    (f32.store (i32.const 0)
      (f32.max (f32.const -1)
        (f32.min (f32.const 1)
          (f32.add (f32.mul (global.get $in) (global.get $amount)) (global.get $offset))))))

  (func (export "release"))
  (func (export "out_ptr") (result i32) (i32.const 0)))
