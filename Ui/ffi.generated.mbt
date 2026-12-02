// Generated FFI declarations by scripts/gen-ui.mjs for Ui. Do not edit.

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_is_command(u : @ffi.Js) -> Bool = "isCommand"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_is_unmatched(u : @ffi.Js) -> Bool = "isUnmatched"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_is_definition(u : @ffi.Js) -> Bool = "isDefinition"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_name_of(definition : UiAny) -> String = "nameOf"

///|
extern "js" fn ffi_opts_command_options(
  mode : @ffi.Js,
  group : @ffi.Js,
) -> @ffi.Js =
  #| (mode, group) => {
  #|   const _o = {};
  #|   if (mode !== undefined) _o["mode"] = mode;
  #|   if (group !== undefined) _o["group"] = group;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_make_2(
  name : String,
  options : @ffi.Js,
  run : (@ffi.Js) -> @ffi.Js,
) -> Factory = "make"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_map_2(self_ : @ffi.Js, f : CommandF) -> Mapped = "map"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_as_(self_ : @ffi.Js, message : @ffi.Js) -> Mapped = "as"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_as_noop(self_ : @ffi.Js) -> Mapped = "asNoop"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_after_refetch(
  self_ : CommandSelf,
  budget : @ffi.Js,
) -> @ffi.Js = "afterRefetch"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_with_parent_span(
  self_ : @ffi.Js,
  span : @ffi.Js,
) -> @ffi.Js = "withParentSpan"

///|
#module("effect/ui/Command")
extern "js" fn ffi_command_skip_on_restore(self_ : @ffi.Js) -> @ffi.Js = "skipOnRestore"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_is_noop(u : @ffi.Js) -> Bool = "isNoop"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_shared_key(
  options : ComponentOptionsHandle,
) -> SharedKey = "sharedKey"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_is_step(u : @ffi.Js) -> Bool = "isStep"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_is_component(u : @ffi.Js) -> Bool = "isComponent"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_is_headless(u : @ffi.Js) -> Bool = "isHeadless"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_with_elements(elements : Vocabulary) -> Define = "withElements"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_is_lazy(u : @ffi.Js) -> Bool = "isLazy"

///|
#module("effect/ui/Component")
extern "js" fn ffi_component_lazy_(name : String, load : ComponentLoad) -> Lazy = "lazy"

///|
#module("effect/ui/Head")
extern "js" fn ffi_head_title(text : String) -> Title = "title"

///|
#module("effect/ui/Head")
extern "js" fn ffi_head_title_template(
  apply : (@ffi.Js) -> @ffi.Js,
) -> TitleTemplate = "titleTemplate"

///|
#module("effect/ui/Head")
extern "js" fn ffi_head_reduce(f : (@ffi.Js) -> @ffi.Js) -> Reduce = "reduce"

///|
#module("effect/ui/Head")
extern "js" fn ffi_head_conflict(slot : String, paths : @ffi.Js) -> Conflict = "conflict"

///|
#module("effect/ui/Head")
extern "js" fn ffi_head_resolve_title(
  node : HeadNode,
  below : @ffi.Js,
) -> @ffi.Js = "resolveTitle"

///|
extern "js" fn ffi_opts_head_options(on_conflict : @ffi.Js) -> @ffi.Js =
  #| (onConflict) => {
  #|   const _o = {};
  #|   if (onConflict !== undefined) _o["onConflict"] = onConflict;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/Head")
extern "js" fn ffi_head_merge(tree : Tree, options : @ffi.Js) -> Head = "merge"

///|
extern "js" fn ffi_opts_message_log_options(size : @ffi.Js) -> @ffi.Js =
  #| (size) => {
  #|   const _o = {};
  #|   if (size !== undefined) _o["size"] = size;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_make_memory(options : @ffi.Js) -> Memory = "makeMemory"

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_memory(options : @ffi.Js) -> @ffi.Js = "memory"

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_fanout_all(logs : @ffi.Js) -> @ffi.Js = "fanoutAll"

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_fanout(layers : @ffi.Js) -> @ffi.Js = "fanout"

///|
fn _gen_try_decode_union_none(_raw : @Effect.RawError) -> Error? {
  None
}

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_is_placeholder(value : @ffi.Js) -> Bool = "isPlaceholder"

///|
extern "js" fn ffi_opts_message_log_options_2(
  max_entry_bytes : @ffi.Js,
  on_warning : @ffi.Js,
) -> @ffi.Js =
  #| (maxEntryBytes, onWarning) => {
  #|   const _o = {};
  #|   if (maxEntryBytes !== undefined) _o["maxEntryBytes"] = maxEntryBytes;
  #|   if (onWarning !== undefined) _o["onWarning"] = onWarning;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_make_encoder(options : @ffi.Js) -> Encoder = "makeEncoder"

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_encode_command(
  command : Command,
) -> MessageLogEncodeCommandOut = "encodeCommand"

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_encode_send(
  send : Send,
) -> MessageLogEncodeSendOut = "encodeSend"

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_redact_schema(schema : Top) -> Top = "redactSchema"

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_structural(
  value : @ffi.Js,
  seen : @ffi.Js,
) -> @ffi.Js = "structural"

///|
extern "js" fn ffi_opts_message_log_options_3(
  max_entry_bytes : @ffi.Js,
) -> @ffi.Js =
  #| (maxEntryBytes) => {
  #|   const _o = {};
  #|   if (maxEntryBytes !== undefined) _o["maxEntryBytes"] = maxEntryBytes;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_make_encoded(
  on_batch : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "makeEncoded"

///|
extern "js" fn ffi_opts_message_log_options_4(
  buffer : @ffi.Js,
  max_entry_bytes : @ffi.Js,
  host : @ffi.Js,
) -> @ffi.Js =
  #| (buffer, maxEntryBytes, host) => {
  #|   const _o = {};
  #|   if (buffer !== undefined) _o["buffer"] = buffer;
  #|   if (maxEntryBytes !== undefined) _o["maxEntryBytes"] = maxEntryBytes;
  #|   if (host !== undefined) _o["host"] = host;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/MessageLog")
extern "js" fn ffi_message_log_socket(
  url : String,
  options : @ffi.Js,
) -> @ffi.Js = "socket"

///|
#module("effect/ui/Mount")
extern "js" fn ffi_mount_is_mount(u : @ffi.Js) -> Bool = "isMount"

///|
#module("effect/ui/Mount")
extern "js" fn ffi_mount_is_definition(u : @ffi.Js) -> Bool = "isDefinition"

///|
#module("effect/ui/Mount")
extern "js" fn ffi_mount_make(
  name : String,
  options : MountOptionsHandle,
  run : MountRun,
) -> Factory = "make"

///|
#module("effect/ui/Mount")
extern "js" fn ffi_mount_make_stream(
  name : String,
  options : MountOptionsHandle,
  run : MountRun,
) -> Factory = "makeStream"

///|
#module("effect/ui/Mount")
extern "js" fn ffi_mount_map(
  self_ : Issued,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "map"

///|
#module("effect/ui/Query")
extern "js" fn ffi_query_infinite_service() -> QueryInfiniteServiceOut = "InfiniteService"

///|
#module("effect/ui/Query")
extern "js" fn ffi_query_tag(name : String) -> Tag = "Tag"

///|
#module("effect/ui/Query")
extern "js" fn ffi_query_apply_patches(
  patches : @ffi.Js,
  query : @ffi.Js,
  args : Args,
  value : Success,
) -> Success = "applyPatches"

///|
#module("effect/ui/Query")
extern "js" fn ffi_query_invalidates_entry(
  run : QueryRun,
  query : @ffi.Js,
  args : Args,
) -> Bool = "invalidatesEntry"

///|
#module("effect/ui/Renderer")
extern "js" fn ffi_renderer_layer(host : Host) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_svc_refs_lookup(self_ : Refs, ref_ : @ffi.Js) -> @ffi.Js =
  #| (self_, arg_ref) => self_.lookup(arg_ref)

///|
extern "js" fn ffi_opts_renderer_root(
  path : @ffi.Js,
  session : @ffi.Js,
  model : () -> @ffi.Js,
  send : (@ffi.Js) -> @ffi.Js,
  set_props : (@ffi.Js) -> @ffi.Js,
  adopted : @ffi.Js,
) -> @ffi.Js =
  #| (path, session, model, send, setProps, adopted) => {
  #|   const _o = {};
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (session !== undefined) _o["session"] = session;
  #|   if (model !== undefined) _o["model"] = model;
  #|   if (send !== undefined) _o["send"] = send;
  #|   if (setProps !== undefined) _o["setProps"] = setProps;
  #|   if (adopted !== undefined) _o["adopted"] = adopted;
  #|   return _o;
  #| }

///|
#module("effect/ui/Renderer")
extern "js" fn ffi_renderer_instance_at(
  root : @ffi.Js,
  node : @ffi.Js,
) -> @ffi.Js = "instanceAt"

///|
extern "js" fn ffi_opts_renderer_options(
  key : @ffi.Js,
  query : @ffi.Js,
  head : @ffi.Js,
) -> @ffi.Js =
  #| (key, query, head) => {
  #|   const _o = {};
  #|   if (key !== undefined) _o["key"] = key;
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (head !== undefined) _o["head"] = head;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/Renderer")
extern "js" fn ffi_renderer_mount(
  component : Members,
  props : PropsInput,
  container : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "mount"

///|
extern "js" fn ffi_opts_renderer_options_2(
  budget : @ffi.Js,
  key : @ffi.Js,
  static_ : @ffi.Js,
  include_props : @ffi.Js,
) -> @ffi.Js =
  #| (budget, key, opt_static, includeProps) => {
  #|   const _o = {};
  #|   if (budget !== undefined) _o["budget"] = budget;
  #|   if (key !== undefined) _o["key"] = key;
  #|   if (opt_static !== undefined) _o["static"] = opt_static;
  #|   if (includeProps !== undefined) _o["includeProps"] = includeProps;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/Renderer")
extern "js" fn ffi_renderer_prerender(
  component : Members,
  props : PropsInput,
  options : @ffi.Js,
) -> @ffi.Js = "prerender"

///|
#module("effect/ui/Route")
extern "js" fn ffi_route_redirect(path : String, to : RouteTo) -> Redirect = "redirect"

///|
extern "js" fn ffi_svc_router_location(self_ : Router) -> @ffi.Js =
  #| (self_) => self_.location()

///|
extern "js" fn ffi_opts_router_options(replace : @ffi.Js) -> @ffi.Js =
  #| (replace) => {
  #|   const _o = {};
  #|   if (replace !== undefined) _o["replace"] = replace;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_router_navigate(
  self_ : Router,
  href : String,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, href, options) => self_.navigate(href, options)

///|
extern "js" fn ffi_opts_router_route(tag : @ffi.Js) -> @ffi.Js =
  #| (_tag) => {
  #|   const _o = {};
  #|   if (_tag !== undefined) _o["_tag"] = _tag;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_router_push(self_ : Router, route : @ffi.Js) -> @ffi.Js =
  #| (self_, route) => self_.push(route)

///|
extern "js" fn ffi_svc_router_replace(
  self_ : Router,
  route : @ffi.Js,
) -> @ffi.Js =
  #| (self_, route) => self_.replace(route)

///|
extern "js" fn ffi_opts_router_options_2(
  history : @ffi.Js,
  scroll : @ffi.Js,
) -> @ffi.Js =
  #| (history, scroll) => {
  #|   const _o = {};
  #|   if (history !== undefined) _o["history"] = history;
  #|   if (scroll !== undefined) _o["scroll"] = scroll;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_router_patch_search(
  self_ : Router,
  route : @ffi.Js,
  patch : RouterPatch,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, route, patch, options) => self_.patchSearch(route, patch, options)

///|
extern "js" fn ffi_svc_router_load(self_ : Router, href : String) -> @ffi.Js =
  #| (self_, href) => self_.load(href)

///|
extern "js" fn ffi_svc_router_retry(
  self_ : Router,
  attempt : RouterAttempt,
) -> @ffi.Js =
  #| (self_, attempt) => self_.retry(attempt)

///|
extern "js" fn ffi_svc_router_block(
  self_ : Router,
  key : String,
  on_attempt : @ffi.Js,
) -> @ffi.Js =
  #| (self_, key, onAttempt) => self_.block(key, onAttempt)

///|
extern "js" fn ffi_svc_router_blocked(self_ : Router) -> @ffi.Js =
  #| (self_) => self_.blocked()

///|
extern "js" fn ffi_svc_router_reporting(self_ : Router) -> @ffi.Js =
  #| (self_) => self_.reporting()

///|
extern "js" fn ffi_svc_router_intent(self_ : Router, href : String) -> @ffi.Js =
  #| (self_, href) => self_.intent(href)

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_replace(routes : @ffi.Js, route : @ffi.Js) -> Issued = "replace"

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_navigable(routes : Union) -> Navigable = "navigable"

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_patch_search(
  routes : @ffi.Js,
  route : @ffi.Js,
  patch : SearchPatch,
  options : @ffi.Js,
) -> Issued = "patchSearch"

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_props(routes : @ffi.Js) -> @ffi.Js = "props"

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_subscription(
  routes : @ffi.Js,
  held : @ffi.Js,
  f : RouterF,
) -> @ffi.Js = "subscription"

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_make(options : RouterOptionsHandle) -> @ffi.Js = "make"

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_memory_history(
  url : @ffi.Js,
) -> RouterMemoryHistoryOut = "memoryHistory"

///|
#module("effect/ui/Router")
extern "js" fn ffi_router_static_(options : RouterOptionsHandle) -> @ffi.Js = "static"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_entry(route : @ffi.Js) -> Struct = "Entry"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_stack(routes : @ffi.Js) -> @ffi.Js = "Stack"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_navigation(routes : @ffi.Js) -> Struct = "Navigation"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_layer(
  options : RouterStackOptionsHandle,
) -> @ffi.Js = "layer"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_props(routes : @ffi.Js) -> @ffi.Js = "props"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_subscription(
  routes : @ffi.Js,
  held : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> @ffi.Js = "subscription"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_follow(
  routes : @ffi.Js,
  stack : @ffi.Js,
  navigation : Navigation,
) -> @ffi.Js = "follow"

///|
#module("effect/ui/RouterStack")
extern "js" fn ffi_router_stack_screens(
  h : HelperBase,
  options : ScreensOptions,
) -> Child = "Screens"

///|
#module("effect/ui/Subscription")
extern "js" fn ffi_subscription_key_of(name : String, deps : @ffi.Js) -> String = "keyOf"

///|
#module("effect/ui/Subscription")
extern "js" fn ffi_subscription_direct(
  name : String,
  deps : @ffi.Js,
  state : @ffi.Js,
  attach : SubscriptionAttach,
) -> @ffi.Js = "direct"

///|
#module("effect/ui/UiSchema")
extern "js" fn ffi_schema_tagged_enum(
  cases_by_tag : UiSchemaCasesByTag,
) -> TaggedEnum = "TaggedEnum"

///|
#module("effect/ui/UiStruct")
extern "js" fn ffi_struct_evolve(
  self_ : @ffi.Js,
  fields : EvolveFields,
) -> @ffi.Js = "evolve"

///|
#module("effect/ui/View")
extern "js" fn ffi_view_children(inputs : @ffi.Js) -> @ffi.Js = "children"

///|
#module("effect/ui/View")
extern "js" fn ffi_view_is_element_builder(u : @ffi.Js) -> Bool = "isElementBuilder"

///|
#module("effect/ui/View")
extern "js" fn ffi_view_build(
  builder : ElementBuilder,
  inputs : @ffi.Js,
) -> Element = "build"

///|
#module("effect/ui/View")
extern "js" fn ffi_view_with_content(
  builder : @ffi.Js,
  inputs : @ffi.Js,
) -> @ffi.Js = "withContent"

///|
extern "js" fn ffi_opts_view_vocabulary(
  name : @ffi.Js,
  text_parents : @ffi.Js,
) -> @ffi.Js =
  #| (name, textParents) => {
  #|   const _o = {};
  #|   if (name !== undefined) _o["name"] = name;
  #|   if (textParents !== undefined) _o["textParents"] = textParents;
  #|   return _o;
  #| }

///|
#module("effect/ui/View")
extern "js" fn ffi_view_with_no_text_content(
  builder : @ffi.Js,
  inputs : @ffi.Js,
  vocabulary : @ffi.Js,
) -> @ffi.Js = "withNoTextContent"

///|
extern "js" fn ffi_opts_view_fields(
  element_key : @ffi.Js,
  element_attrs : @ffi.Js,
  event_options : @ffi.Js,
  ref_key : @ffi.Js,
) -> @ffi.Js =
  #| (elementKey, elementAttrs, eventOptions, refKey) => {
  #|   const _o = {};
  #|   if (elementKey !== undefined) _o["elementKey"] = elementKey;
  #|   if (elementAttrs !== undefined) _o["elementAttrs"] = elementAttrs;
  #|   if (eventOptions !== undefined) _o["eventOptions"] = eventOptions;
  #|   if (refKey !== undefined) _o["refKey"] = refKey;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/View")
extern "js" fn ffi_view_with_fields(
  builder : @ffi.Js,
  fields : @ffi.Js,
) -> @ffi.Js = "withFields"

///|
#module("effect/ui/View")
extern "js" fn ffi_view_wrap_part(
  part : @ffi.Js,
  wrapper : @ffi.Js,
) -> ViewWrapPartOut = "wrapPart"

///|
#module("effect/ui/View")
extern "js" fn ffi_view_shorthand(builder : @ffi.Js) -> Shorthand = "shorthand"

///|
#module("effect/ui/View")
extern "js" fn ffi_view_nodes(node : Node) -> Generator = "nodes"

///|
extern "js" fn ffi_opts_virtualizer_bounds(
  start : @ffi.Js,
  end : @ffi.Js,
) -> @ffi.Js =
  #| (start, end) => {
  #|   const _o = {};
  #|   if (start !== undefined) _o["start"] = start;
  #|   if (end !== undefined) _o["end"] = end;
  #|   return _o;
  #| }

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_within(
  bounds : @ffi.Js,
  offset : Double,
) -> Bool = "within"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_same(a : Double, b : Double) -> Bool = "same"

///|
extern "js" fn ffi_opts_virtualizer_a(
  offset : @ffi.Js,
  height : @ffi.Js,
  length : @ffi.Js,
) -> @ffi.Js =
  #| (offset, height, length) => {
  #|   const _o = {};
  #|   if (offset !== undefined) _o["offset"] = offset;
  #|   if (height !== undefined) _o["height"] = height;
  #|   if (length !== undefined) _o["length"] = length;
  #|   return _o;
  #| }

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_same_tracked(
  a : @ffi.Js,
  b : VirtualizerB,
) -> Bool = "sameTracked"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_key_of(
  props : VirtualizerProps,
  index : Double,
) -> @ffi.Js = "keyOf"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_size_key(
  props : VirtualizerProps,
  index : Double,
) -> String = "sizeKey"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_end_threshold(
  props : VirtualizerProps,
) -> @ffi.Js = "endThreshold"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_fresh_of(
  model : VirtualizerModel,
  props : VirtualizerProps,
) -> @ffi.Js = "freshOf"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_waiting_of(
  model : VirtualizerModel,
  props : VirtualizerProps,
) -> @ffi.Js = "waitingOf"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_aligned_start(
  top : Double,
  bottom : Double,
  view_ : Double,
  height : Double,
  align : String,
) -> Double = "alignedStart"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_restore(model : @ffi.Js) -> @ffi.Js = "restore"

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_update(
  stored : @ffi.Js,
  props : VirtualizerProps,
  message : VirtualizerMessage,
) -> Updated = "update"

///|
extern "js" fn ffi_opts_virtualizer_scroll_to(
  target : @ffi.Js,
  align : @ffi.Js,
  behavior : @ffi.Js,
) -> @ffi.Js =
  #| (target, align, behavior) => {
  #|   const _o = {};
  #|   if (target !== undefined) _o["target"] = target;
  #|   if (align !== undefined) _o["align"] = align;
  #|   if (behavior !== undefined) _o["behavior"] = behavior;
  #|   return _o;
  #| }

///|
#module("effect/ui/Virtualizer")
extern "js" fn ffi_virtualizer_target_of(
  stored : VirtualizerStored,
  props : VirtualizerProps,
  scroll_to : @ffi.Js,
) -> @ffi.Js = "targetOf"

///|
extern "js" fn ffi_make_command_span(
  trace_id : @ffi.Js,
  span_id : @ffi.Js,
  sampled : @ffi.Js,
) -> @ffi.Js =
  #| (traceId, spanId, sampled) => {
  #|   const _o = {};
  #|   if (traceId !== undefined) _o["traceId"] = traceId;
  #|   if (spanId !== undefined) _o["spanId"] = spanId;
  #|   if (sampled !== undefined) _o["sampled"] = sampled;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_mount_options_handle(paint : @ffi.Js) -> @ffi.Js =
  #| (paint) => {
  #|   const _o = {};
  #|   if (paint !== undefined) _o["paint"] = paint;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_screens_options(
  entries : @ffi.Js,
  screen : (@ffi.Js, @ffi.Js) -> @ffi.Js,
) -> @ffi.Js =
  #| (entries, screen) => {
  #|   const _o = {};
  #|   if (entries !== undefined) _o["entries"] = entries;
  #|   if (screen !== undefined) _o["screen"] = screen;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_tree(
  path : @ffi.Js,
  entries : @ffi.Js,
  children : @ffi.Js,
) -> @ffi.Js =
  #| (path, entries, children) => {
  #|   const _o = {};
  #|   if (path !== undefined) _o["path"] = path;
  #|   if (entries !== undefined) _o["entries"] = entries;
  #|   if (children !== undefined) _o["children"] = children;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_virtualizer_stored(
  position : @ffi.Js,
  height : @ffi.Js,
  at_start : @ffi.Js,
  at_end : @ffi.Js,
  overflowing : @ffi.Js,
  lanes : @ffi.Js,
  gap : @ffi.Js,
  width : @ffi.Js,
  sizes : @ffi.Js,
  dataset : @ffi.Js,
  epoch : @ffi.Js,
  focused : @ffi.Js,
  scroll : @ffi.Js,
  offset : @ffi.Js,
  length : @ffi.Js,
  scrolling : @ffi.Js,
  announced : @ffi.Js,
  lead : @ffi.Js,
) -> @ffi.Js =
  #| (position, height, atStart, atEnd, overflowing, lanes, gap, width, sizes, dataset, epoch, focused, scroll, offset, length, scrolling, announced, lead) => {
  #|   const _o = {};
  #|   if (position !== undefined) _o["position"] = position;
  #|   if (height !== undefined) _o["height"] = height;
  #|   if (atStart !== undefined) _o["atStart"] = atStart;
  #|   if (atEnd !== undefined) _o["atEnd"] = atEnd;
  #|   if (overflowing !== undefined) _o["overflowing"] = overflowing;
  #|   if (lanes !== undefined) _o["lanes"] = lanes;
  #|   if (gap !== undefined) _o["gap"] = gap;
  #|   if (width !== undefined) _o["width"] = width;
  #|   if (sizes !== undefined) _o["sizes"] = sizes;
  #|   if (dataset !== undefined) _o["dataset"] = dataset;
  #|   if (epoch !== undefined) _o["epoch"] = epoch;
  #|   if (focused !== undefined) _o["focused"] = focused;
  #|   if (scroll !== undefined) _o["scroll"] = scroll;
  #|   if (offset !== undefined) _o["offset"] = offset;
  #|   if (length !== undefined) _o["length"] = length;
  #|   if (scrolling !== undefined) _o["scrolling"] = scrolling;
  #|   if (announced !== undefined) _o["announced"] = announced;
  #|   if (lead !== undefined) _o["lead"] = lead;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_conflict_tag(self_ : Conflict) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_conflict_message(self_ : Conflict) -> String =
  #| (self_) => self_.message

///|
extern "js" fn ffi_get_conflict_slot(self_ : Conflict) -> String =
  #| (self_) => self_.slot

///|
extern "js" fn ffi_get_conflict_paths(self_ : Conflict) -> @ffi.Js =
  #| (self_) => self_.paths

///|
extern "js" fn ffi_get_element_tag(self_ : Element) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_element_element_key(self_ : Element) -> @ffi.Js =
  #| (self_) => self_.elementKey

///|
extern "js" fn ffi_get_element_ref_key(self_ : Element) -> @ffi.Js =
  #| (self_) => self_.refKey

///|
extern "js" fn ffi_get_head_title(self_ : Head) -> @ffi.Js =
  #| (self_) => self_.title

///|
extern "js" fn ffi_get_issued_name(self_ : Issued) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_location_url(self_ : Location) -> String =
  #| (self_) => self_.url

///|
extern "js" fn ffi_get_location_hash(self_ : Location) -> String =
  #| (self_) => self_.hash

///|
extern "js" fn ffi_get_location_action(self_ : Location) -> String =
  #| (self_) => self_.action

///|
extern "js" fn ffi_get_location_seq(self_ : Location) -> Double =
  #| (self_) => self_.seq

///|
extern "js" fn ffi_get_location_index(self_ : Location) -> Double =
  #| (self_) => self_.index

///|
extern "js" fn ffi_get_message_log_encode_command_out_tag(
  self_ : MessageLogEncodeCommandOut,
) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_message_log_encode_command_out_name(
  self_ : MessageLogEncodeCommandOut,
) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_message_log_encode_command_out_group(
  self_ : MessageLogEncodeCommandOut,
) -> @ffi.Js =
  #| (self_) => self_.group

///|
extern "js" fn ffi_get_message_log_encode_command_out_args(
  self_ : MessageLogEncodeCommandOut,
) -> @ffi.Js =
  #| (self_) => self_.args

///|
extern "js" fn ffi_get_message_log_encode_send_out_owner(
  self_ : MessageLogEncodeSendOut,
) -> String =
  #| (self_) => self_.owner

///|
extern "js" fn ffi_get_message_log_encode_send_out_message(
  self_ : MessageLogEncodeSendOut,
) -> @ffi.Js =
  #| (self_) => self_.message

///|
extern "js" fn ffi_get_router_stack_props_result_stack(
  self_ : RouterStackPropsResult,
) -> @ffi.Js =
  #| (self_) => self_.stack

///|
extern "js" fn ffi_get_tag_tag(self_ : Tag) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_tag_name(self_ : Tag) -> String =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_title_tag(self_ : Title) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_title_text(self_ : Title) -> String =
  #| (self_) => self_.text
