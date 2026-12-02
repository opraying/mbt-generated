// Generated FFI declarations by scripts/gen-agent.mjs for AgentAiDecision. Do not edit.

///|
extern "js" fn ffi_svc_selection_store_get_or_create(
  self_ : SelectionStore,
  thread_id : String,
  select : @ffi.Js,
) -> @ffi.Js =
  #| (self_, threadId, select) => self_.getOrCreate(threadId, select)

///|
extern "js" fn ffi_opts_auto_model_options(capacity : @ffi.Js) -> @ffi.Js =
  #| (capacity) => {
  #|   const _o = {};
  #|   if (capacity !== undefined) _o["capacity"] = capacity;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@yielded/agent-ai-decision/auto-model")
extern "js" fn ffi_auto_model_layer_memory(options : @ffi.Js) -> @ffi.Js = "layerMemory"

///|
#module("@yielded/agent-ai-decision/auto-model")
extern "js" fn ffi_auto_model_make(
  options : AutoModelOptionsHandle,
) -> AutoModel = "make"

///|
extern "js" fn ffi_language_model_decision_model_layer() -> @ffi.Js =
  #| () => import("@yielded/agent-ai-decision/language-model-decision-model").then((m) => m.layer)
