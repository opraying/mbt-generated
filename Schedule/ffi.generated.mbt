// Generated FFI declarations by scripts/gen-effect.mjs for Schedule. Do not edit.

///|
#module("effect/Schedule")
extern "js" fn ffi_is_schedule(u : @ffi.Js) -> Bool = "isSchedule"

///|
#module("effect/Schedule")
extern "js" fn ffi_to_step_with_metadata(schedule : @ffi.Js) -> @ffi.Js = "toStepWithMetadata"

///|
#module("effect/Schedule")
extern "js" fn ffi_to_step_with_sleep(schedule : @ffi.Js) -> @ffi.Js = "toStepWithSleep"

///|
#module("effect/Schedule")
extern "js" fn ffi_set_input_type() -> ScheduleSetInputTypeOut = "setInputType"
