// Generated FFI declarations by scripts/gen-ui.mjs for UiTesting. Do not edit.

///|
#module("effect/ui/testing/Case")
extern "js" fn ffi_case_is_case(u : @ffi.Js) -> Bool = "isCase"

///|
extern "js" fn ffi_opts_locator_node(
  tag : @ffi.Js,
  attrs : @ffi.Js,
  text : @ffi.Js,
) -> @ffi.Js =
  #| (tag, attrs, text) => {
  #|   const _o = {};
  #|   if (tag !== undefined) _o["tag"] = tag;
  #|   if (attrs !== undefined) _o["attrs"] = attrs;
  #|   if (text !== undefined) _o["text"] = text;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_text_of(node : @ffi.Js) -> String = "textOf"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_elements(root : @ffi.Js) -> @ffi.Js = "elements"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_make(description : String, all : @ffi.Js) -> Locator = "make"

///|
extern "js" fn ffi_opts_locator_options(exact : @ffi.Js) -> @ffi.Js =
  #| (exact) => {
  #|   const _o = {};
  #|   if (exact !== undefined) _o["exact"] = exact;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_text(text : String, options : @ffi.Js) -> Locator = "text"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_attr(name : String, value : @ffi.Js) -> Locator = "attr"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_class_name(name : String) -> Locator = "className"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_test_id(id : String) -> Locator = "testId"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_tag(tag : String) -> Locator = "tag"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_inside(
  container : Locator,
  locator : Locator,
) -> Locator = "inside"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_not_(locator : Locator) -> Locator = "not"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_all(root : @ffi.Js, locator : Locator) -> @ffi.Js = "all"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_query(root : @ffi.Js, locator : Locator) -> @ffi.Js = "query"

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_get(root : @ffi.Js, locator : Locator) -> @ffi.Js = "get"

///|
extern "js" fn ffi_opts_locator_node_2(
  fire : (@ffi.Js, @ffi.Js) -> @ffi.Js,
  tag : @ffi.Js,
  attrs : @ffi.Js,
  text : @ffi.Js,
) -> @ffi.Js =
  #| (fire, tag, attrs, text) => {
  #|   const _o = {};
  #|   if (fire !== undefined) _o["fire"] = fire;
  #|   if (tag !== undefined) _o["tag"] = tag;
  #|   if (attrs !== undefined) _o["attrs"] = attrs;
  #|   if (text !== undefined) _o["text"] = text;
  #|   return _o;
  #| }

///|
#module("effect/ui/testing/Locator")
extern "js" fn ffi_locator_fire(
  node : @ffi.Js,
  event : String,
  payload : @ffi.Js,
) -> Unit = "fire"

///|
#module("effect/ui/testing/Play")
extern "js" fn ffi_play_make(
  component : Members,
  props : PropsInput,
) -> @ffi.Js = "make"

///|
fn _gen_try_decode_union_d5185a1d(_raw : @Effect.RawError) -> Error? {
  match _raw.tag() {
    "SettleError" => {
      let _e : Error = SettleError::from_raw(_raw)
      Some(_e)
    }
    "RootCrashed" => {
      let _e : Error = RootCrashed::from_raw(_raw)
      Some(_e)
    }
    "ChildFailed" => {
      let _e : Error = ChildFailed::from_raw(_raw)
      Some(_e)
    }
    "ProblemsError" => {
      let _e : Error = ProblemsError::from_raw(_raw)
      Some(_e)
    }
    _ => None
  }
}

///|
#module("effect/ui/testing/Scene")
extern "js" fn ffi_scene_children(view_ : Node, component : @ffi.Js) -> @ffi.Js = "children"

///|
#module("effect/ui/testing/Scene")
extern "js" fn ffi_scene_fallback(
  view_ : Node,
  child : ChildTarget,
  result : UiTestingFailure,
) -> @ffi.Js = "fallback"

///|
#module("effect/ui/testing/Story")
extern "js" fn ffi_story_make(component : @ffi.Js, props : Props) -> @ffi.Js = "make"

///|
extern "js" fn ffi_opts_story_options(
  runs : @ffi.Js,
  concurrency : @ffi.Js,
  size : @ffi.Js,
  max_discards : @ffi.Js,
  max_shrinks : @ffi.Js,
  replay : @ffi.Js,
) -> @ffi.Js =
  #| (runs, concurrency, size, maxDiscards, maxShrinks, replay) => {
  #|   const _o = {};
  #|   if (runs !== undefined) _o["runs"] = runs;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (size !== undefined) _o["size"] = size;
  #|   if (maxDiscards !== undefined) _o["maxDiscards"] = maxDiscards;
  #|   if (maxShrinks !== undefined) _o["maxShrinks"] = maxShrinks;
  #|   if (replay !== undefined) _o["replay"] = replay;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/testing/Story")
extern "js" fn ffi_story_check(
  component : @ffi.Js,
  props : Props,
  options : @ffi.Js,
) -> @ffi.Js = "check"

///|
#module("effect/ui/testing/Story")
extern "js" fn ffi_story_parts(
  component : Headless,
  record : StoryRecord,
) -> @ffi.Js = "parts"

///|
extern "js" fn ffi_opts_story_options_2(path : @ffi.Js) -> @ffi.Js =
  #| (path) => {
  #|   const _o = {};
  #|   if (path !== undefined) _o["path"] = path;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/testing/Story")
extern "js" fn ffi_story_from_log(
  component : Headless,
  entries : @ffi.Js,
  options : @ffi.Js,
) -> Replay = "fromLog"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_make_host() -> TestHostMakeHostOut = "makeHost"

///|
extern "js" fn ffi_svc_test_host_drain(
  self_ : TestHost,
  budget : Double,
) -> @ffi.Js =
  #| (self_, budget) => self_.drain(budget)

///|
extern "js" fn ffi_svc_test_host_busy(self_ : TestHost) -> @ffi.Js =
  #| (self_) => self_.busy()

///|
extern "js" fn ffi_svc_test_host_ran(self_ : TestHost) -> @ffi.Js =
  #| (self_) => self_.ran()

///|
extern "js" fn ffi_svc_test_host_pending(self_ : TestHost) -> @ffi.Js =
  #| (self_) => self_.pending()

///|
extern "js" fn ffi_opts_test_host_tree(
  pending : () -> @ffi.Js,
  crashed : () -> @ffi.Js,
  path : @ffi.Js,
) -> @ffi.Js =
  #| (pending, crashed, path) => {
  #|   const _o = {};
  #|   if (pending !== undefined) _o["pending"] = pending;
  #|   if (crashed !== undefined) _o["crashed"] = crashed;
  #|   if (path !== undefined) _o["path"] = path;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_test_host_register(
  self_ : TestHost,
  tree : @ffi.Js,
) -> @ffi.Js =
  #| (self_, tree) => self_.register(tree)

///|
extern "js" fn ffi_svc_test_host_problems(self_ : TestHost) -> @ffi.Js =
  #| (self_) => self_.problems()

///|
extern "js" fn ffi_opts_test_host_problem(
  tag : @ffi.Js,
  message : @ffi.Js,
) -> @ffi.Js =
  #| (_tag, message) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   if (message !== undefined) _o["message"] = message;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_test_host_report(
  self_ : TestHost,
  problem : @ffi.Js,
) -> @ffi.Js =
  #| (self_, problem) => self_.report(problem)

///|
extern "js" fn ffi_svc_test_host_expect_problem(
  self_ : TestHost,
  tag : String,
) -> @ffi.Js =
  #| (self_, tag) => self_.expectProblem(tag)

///|
extern "js" fn ffi_svc_test_host_failures(self_ : TestHost) -> @ffi.Js =
  #| (self_) => self_.failures()

///|
extern "js" fn ffi_svc_test_host_expect_failure(
  self_ : TestHost,
  path : String,
) -> @ffi.Js =
  #| (self_, path) => self_.expectFailure(path)

///|
extern "js" fn ffi_opts_test_host_clock(
  current_time_millis_unsafe : () -> @ffi.Js,
  current_time_millis : @ffi.Js,
  current_time_nanos_unsafe : () -> @ffi.Js,
  current_time_nanos : @ffi.Js,
  monotonic_time_nanos_unsafe : () -> @ffi.Js,
  monotonic_time_nanos : @ffi.Js,
  sleep : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (currentTimeMillisUnsafe, currentTimeMillis, currentTimeNanosUnsafe, currentTimeNanos, monotonicTimeNanosUnsafe, monotonicTimeNanos, sleep) => {
  #|   const _o = {};
  #|   if (currentTimeMillisUnsafe !== undefined) _o["currentTimeMillisUnsafe"] = currentTimeMillisUnsafe;
  #|   if (currentTimeMillis !== undefined) _o["currentTimeMillis"] = currentTimeMillis;
  #|   if (currentTimeNanosUnsafe !== undefined) _o["currentTimeNanosUnsafe"] = currentTimeNanosUnsafe;
  #|   if (currentTimeNanos !== undefined) _o["currentTimeNanos"] = currentTimeNanos;
  #|   if (monotonicTimeNanosUnsafe !== undefined) _o["monotonicTimeNanosUnsafe"] = monotonicTimeNanosUnsafe;
  #|   if (monotonicTimeNanos !== undefined) _o["monotonicTimeNanos"] = monotonicTimeNanos;
  #|   if (sleep !== undefined) _o["sleep"] = sleep;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_test_host_draining_clock(
  self_ : TestHost,
  clock : @ffi.Js,
  context : @ffi.Js,
) -> @ffi.Js =
  #| (self_, clock, context) => self_.drainingClock(clock, context)

///|
extern "js" fn ffi_svc_test_host_trees(self_ : TestHost) -> @ffi.Js =
  #| (self_) => self_.trees()

///|
extern "js" fn ffi_opts_test_host_options(
  budget : @ffi.Js,
  log_size : @ffi.Js,
) -> @ffi.Js =
  #| (budget, logSize) => {
  #|   const _o = {};
  #|   if (budget !== undefined) _o["budget"] = budget;
  #|   if (logSize !== undefined) _o["logSize"] = logSize;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_test_host_options_2(query : @ffi.Js) -> @ffi.Js =
  #| (query) => {
  #|   const _o = {};
  #|   if (query !== undefined) _o["query"] = query;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_mount(
  component : Members,
  props : PropsInput,
  options : @ffi.Js,
) -> @ffi.Js = "mount"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_set_visible(visible : Bool) -> @ffi.Js = "setVisible"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_set_online(online : Bool) -> @ffi.Js = "setOnline"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_expect_problem(tag : String) -> @ffi.Js = "expectProblem"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_expect_failure(path : String) -> @ffi.Js = "expectFailure"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_format_log(entries : @ffi.Js) -> String = "formatLog"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_format_timeline(entries : @ffi.Js) -> String = "formatTimeline"

///|
#module("effect/ui/testing/TestHost")
extern "js" fn ffi_test_host_stub(feature : Service) -> Stub = "stub"

///|
extern "js" fn ffi_svc_test_query_set_visible(
  self_ : TestQuery,
  visible : Bool,
) -> @ffi.Js =
  #| (self_, visible) => self_.setVisible(visible)

///|
extern "js" fn ffi_svc_test_query_set_online(
  self_ : TestQuery,
  online : Bool,
) -> @ffi.Js =
  #| (self_, online) => self_.setOnline(online)

///|
extern "js" fn ffi_svc_test_query_fetches(self_ : TestQuery) -> @ffi.Js =
  #| (self_) => self_.fetches()

///|
extern "js" fn ffi_svc_test_query_entry(
  self_ : TestQuery,
  read : @ffi.Js,
  args : Args,
) -> @ffi.Js =
  #| (self_, read, args) => self_.entry(read, args)

///|
extern "js" fn ffi_svc_test_query_problems(self_ : TestQuery) -> @ffi.Js =
  #| (self_) => self_.problems()

///|
extern "js" fn ffi_svc_test_query_expect_problem(
  self_ : TestQuery,
  tag : String,
) -> @ffi.Js =
  #| (self_, tag) => self_.expectProblem(tag)

///|
extern "js" fn ffi_opts_test_query_options(
  idle_time_to_live : @ffi.Js,
) -> @ffi.Js =
  #| (idleTimeToLive) => {
  #|   const _o = {};
  #|   if (idleTimeToLive !== undefined) _o["idleTimeToLive"] = idleTimeToLive;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/testing/TestQuery")
extern "js" fn ffi_test_query_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
#module("effect/ui/testing/TestQuery")
extern "js" fn ffi_test_query_set_visible(visible : Bool) -> @ffi.Js = "setVisible"

///|
#module("effect/ui/testing/TestQuery")
extern "js" fn ffi_test_query_set_online(online : Bool) -> @ffi.Js = "setOnline"

///|
#module("effect/ui/testing/TestQuery")
extern "js" fn ffi_test_query_entry(read : @ffi.Js, args : Args) -> @ffi.Js = "entry"

///|
#module("effect/ui/testing/TestQuery")
extern "js" fn ffi_test_query_expect_problem(tag : String) -> @ffi.Js = "expectProblem"

///|
extern "js" fn ffi_get_child_failure_path(self_ : ChildFailure) -> String =
  #| (self_) => self_.path

///|
extern "js" fn ffi_get_child_failure_in_(self_ : ChildFailure) -> String =
  #| (self_) => self_.in

///|
extern "js" fn ffi_get_child_failure_cause(self_ : ChildFailure) -> @ffi.Js =
  #| (self_) => self_.cause

///|
extern "js" fn ffi_get_fetch_query(self_ : Fetch) -> String =
  #| (self_) => self_.query

///|
extern "js" fn ffi_get_fetch_log_key(self_ : Fetch) -> String =
  #| (self_) => self_.logKey

///|
extern "js" fn ffi_get_fetch_trigger(self_ : Fetch) -> String =
  #| (self_) => self_.trigger

///|
extern "js" fn ffi_get_fetch_restart(self_ : Fetch) -> @ffi.Js =
  #| (self_) => self_.restart

///|
extern "js" fn ffi_get_fetch_stored(self_ : Fetch) -> @ffi.Js =
  #| (self_) => self_.stored

///|
extern "js" fn ffi_get_fetch_page(self_ : Fetch) -> @ffi.Js =
  #| (self_) => self_.page

///|
extern "js" fn ffi_get_ui_testing_any_tag(self_ : UiTestingAny) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_ui_testing_any_message(self_ : UiTestingAny) -> String =
  #| (self_) => self_.message
