// Generated FFI declarations by scripts/gen-effect.mjs for Workers. Do not edit.

///|
#module("effect/workers/SharedMemory")
extern "js" fn ffi_shared_memory_is_available() -> Bool = "isAvailable"

///|
extern "js" fn ffi_svc_collector_add_all(
  self_ : Collector,
  arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, _) => self_.addAll(_)

///|
extern "js" fn ffi_svc_collector_add_all_unsafe(
  self_ : Collector,
  arg : @ffi.Js,
) -> @ffi.Js =
  #| (self_, _) => self_.addAllUnsafe(_)

///|
extern "js" fn ffi_svc_collector_read_unsafe(self_ : Collector) -> @ffi.Js =
  #| (self_) => self_.readUnsafe()

///|
extern "js" fn ffi_svc_collector_clear_unsafe(self_ : Collector) -> @ffi.Js =
  #| (self_) => self_.clearUnsafe()

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_add_all(tranferables : @ffi.Js) -> @ffi.Js = "addAll"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_getter_add_all(
  f : (@ffi.Js) -> @ffi.Js,
) -> Getter = "getterAddAll"

///|
#module("effect/workers/Transferable")
extern "js" fn ffi_transferable_schema(
  self_ : @ffi.Js,
  f : TransferableF,
) -> Transferable = "schema"

///|
#module("effect/workers/WorkerError")
extern "js" fn ffi_worker_error_is_worker_error(u : @ffi.Js) -> Bool = "isWorkerError"

///|
extern "js" fn ffi_svc_worker_runner_platform_start(
  self_ : WorkerRunnerPlatform,
) -> @ffi.Js =
  #| (self_) => self_.start()
