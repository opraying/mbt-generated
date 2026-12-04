// Generated FFI declarations by scripts/gen-ui.mjs for UiHtml. Do not edit.

///|
extern "js" fn ffi_opts_browser_host_options(warn : @ffi.Js) -> @ffi.Js =
  #| (warn) => {
  #|   const _o = {};
  #|   if (warn !== undefined) _o["warn"] = warn;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_make_host(
  document : DomDocument,
  options : @ffi.Js,
) -> BrowserHostMakeHostOut = "makeHost"

///|
extern "js" fn ffi_opts_browser_host_options_2(document : @ffi.Js) -> @ffi.Js =
  #| (document) => {
  #|   const _o = {};
  #|   if (document !== undefined) _o["document"] = document;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_browser_host_options_3(
  query : @ffi.Js,
  head : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (query, head, key) => {
  #|   const _o = {};
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (head !== undefined) _o["head"] = head;
  #|   if (key !== undefined) _o["key"] = key;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_mount(
  component : Members,
  props : PropsInput,
  container : Element,
  options : @ffi.Js,
) -> @ffi.Js = "mount"

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_mount_effect(
  component : Members,
  props : PropsInput,
  container : Element,
  options : @ffi.Js,
) -> @ffi.Js = "mountEffect"

///|
extern "js" fn ffi_opts_browser_host_options_4(
  props : @ffi.Js,
  query : @ffi.Js,
  document : @ffi.Js,
) -> @ffi.Js =
  #| (props, query, document) => {
  #|   const _o = {};
  #|   if (props !== undefined) _o["props"] = props;
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (document !== undefined) _o["document"] = document;
  #|   return _o;
  #| }

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_define_element(
  tag : String,
  component : Members,
  options : @ffi.Js,
) -> @ffi.Js = "defineElement"

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_instances_at(
  root : Controllable,
  nodes : @ffi.Js,
) -> @ffi.Js = "instancesAt"

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_instance_at(
  root : Controllable,
  node : Node,
) -> @ffi.Js = "instanceAt"

///|
#module("effect/ui/html/BrowserHost")
extern "js" fn ffi_browser_host_nodes_of(
  root : Controllable,
  instance : Double,
) -> @ffi.Js = "nodesOf"

///|
#module("effect/ui/html/BrowserRouter")
extern "js" fn ffi_browser_router_layer(
  options : BrowserRouterOptionsHandle,
) -> @ffi.Js = "layer"

///|
#module("effect/ui/html/BrowserRouter")
extern "js" fn ffi_browser_router_layer_hash(
  options : BrowserRouterOptionsHandle,
) -> @ffi.Js = "layerHash"

///|
extern "js" fn ffi_opts_canvas_fields(
  x : @ffi.Js,
  y : @ffi.Js,
  width : @ffi.Js,
  height : @ffi.Js,
  fill : @ffi.Js,
  stroke : @ffi.Js,
  line_width : @ffi.Js,
) -> @ffi.Js =
  #| (x, y, width, height, fill, stroke, lineWidth) => {
  #|   const _o = {};
  #|   if (x !== undefined) _o["x"] = x;
  #|   if (y !== undefined) _o["y"] = y;
  #|   if (width !== undefined) _o["width"] = width;
  #|   if (height !== undefined) _o["height"] = height;
  #|   if (fill !== undefined) _o["fill"] = fill;
  #|   if (stroke !== undefined) _o["stroke"] = stroke;
  #|   if (lineWidth !== undefined) _o["lineWidth"] = lineWidth;
  #|   return _o;
  #| }

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_rect(fields : @ffi.Js) -> Rect = "Rect"

///|
extern "js" fn ffi_opts_canvas_fields_2(
  x : @ffi.Js,
  y : @ffi.Js,
  radius : @ffi.Js,
  fill : @ffi.Js,
  stroke : @ffi.Js,
  line_width : @ffi.Js,
) -> @ffi.Js =
  #| (x, y, radius, fill, stroke, lineWidth) => {
  #|   const _o = {};
  #|   if (x !== undefined) _o["x"] = x;
  #|   if (y !== undefined) _o["y"] = y;
  #|   if (radius !== undefined) _o["radius"] = radius;
  #|   if (fill !== undefined) _o["fill"] = fill;
  #|   if (stroke !== undefined) _o["stroke"] = stroke;
  #|   if (lineWidth !== undefined) _o["lineWidth"] = lineWidth;
  #|   return _o;
  #| }

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_circle(fields : @ffi.Js) -> Circle = "Circle"

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_path(fields : CanvasFields) -> UiHtmlPath = "Path"

///|
extern "js" fn ffi_opts_canvas_fields_3(
  x : @ffi.Js,
  y : @ffi.Js,
  content : @ffi.Js,
  font : @ffi.Js,
  fill : @ffi.Js,
  stroke : @ffi.Js,
  line_width : @ffi.Js,
  align : @ffi.Js,
  baseline : @ffi.Js,
) -> @ffi.Js =
  #| (x, y, content, font, fill, stroke, lineWidth, align, baseline) => {
  #|   const _o = {};
  #|   if (x !== undefined) _o["x"] = x;
  #|   if (y !== undefined) _o["y"] = y;
  #|   if (content !== undefined) _o["content"] = content;
  #|   if (font !== undefined) _o["font"] = font;
  #|   if (fill !== undefined) _o["fill"] = fill;
  #|   if (stroke !== undefined) _o["stroke"] = stroke;
  #|   if (lineWidth !== undefined) _o["lineWidth"] = lineWidth;
  #|   if (align !== undefined) _o["align"] = align;
  #|   if (baseline !== undefined) _o["baseline"] = baseline;
  #|   return _o;
  #| }

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_text(fields : @ffi.Js) -> Text = "Text"

///|
extern "js" fn ffi_opts_canvas_fields_4(
  src : @ffi.Js,
  x : @ffi.Js,
  y : @ffi.Js,
  width : @ffi.Js,
  height : @ffi.Js,
  crop : @ffi.Js,
  smoothing : @ffi.Js,
) -> @ffi.Js =
  #| (src, x, y, width, height, crop, smoothing) => {
  #|   const _o = {};
  #|   if (src !== undefined) _o["src"] = src;
  #|   if (x !== undefined) _o["x"] = x;
  #|   if (y !== undefined) _o["y"] = y;
  #|   if (width !== undefined) _o["width"] = width;
  #|   if (height !== undefined) _o["height"] = height;
  #|   if (crop !== undefined) _o["crop"] = crop;
  #|   if (smoothing !== undefined) _o["smoothing"] = smoothing;
  #|   return _o;
  #| }

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_image(fields : @ffi.Js) -> Image = "Image"

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_group(fields : CanvasFields) -> Group = "Group"

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_paint(
  context : Context2D,
  scene : CanvasScene,
  images : @ffi.Js,
) -> Unit = "paint"

///|
#module("effect/ui/html/Canvas")
extern "js" fn ffi_canvas_view_(
  h : CanvasH,
  options : ViewOptions,
) -> CanvasElement = "view"

///|
extern "js" fn ffi_opts_host_options(prevent_scroll : @ffi.Js) -> @ffi.Js =
  #| (preventScroll) => {
  #|   const _o = {};
  #|   if (preventScroll !== undefined) _o["preventScroll"] = preventScroll;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_host_focus(
  self_ : Host,
  element : Element,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, element, options) => self_.focus(element, options)

///|
extern "js" fn ffi_svc_host_blur(self_ : Host, element : Element) -> @ffi.Js =
  #| (self_, element) => self_.blur(element)

///|
extern "js" fn ffi_opts_host_options_2(
  behavior : @ffi.Js,
  block : @ffi.Js,
  inline_ : @ffi.Js,
) -> @ffi.Js =
  #| (behavior, block, opt_inline) => {
  #|   const _o = {};
  #|   if (behavior !== undefined) _o["behavior"] = behavior;
  #|   if (block !== undefined) _o["block"] = block;
  #|   if (opt_inline !== undefined) _o["inline"] = opt_inline;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
extern "js" fn ffi_svc_host_scroll_into_view(
  self_ : Host,
  element : Element,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, element, options) => self_.scrollIntoView(element, options)

///|
extern "js" fn ffi_svc_host_measure(self_ : Host, element : Element) -> @ffi.Js =
  #| (self_, element) => self_.measure(element)

///|
extern "js" fn ffi_svc_host_select(
  self_ : Host,
  element : Element,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (self_, element, options) => self_.select(element, options)

///|
extern "js" fn ffi_svc_host_request_submit(
  self_ : Host,
  element : Element,
) -> @ffi.Js =
  #| (self_, element) => self_.requestSubmit(element)

///|
extern "js" fn ffi_svc_host_show_picker(
  self_ : Host,
  element : Element,
) -> @ffi.Js =
  #| (self_, element) => self_.showPicker(element)

///|
#module("effect/ui/html/Html")
extern "js" fn ffi_html_ref_(name : String, tag : @ffi.Js) -> @ffi.Js = "ref"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_focus(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> Issued = "focus"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_blur(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "blur"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_scroll_into_view(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> Issued = "scrollIntoView"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_measure(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "measure"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_request_submit(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "requestSubmit"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_show_picker(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "showPicker"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_wait_for_paint(f : () -> @ffi.Js) -> Issued = "waitForPaint"

///|
#module("effect/ui/html/HtmlCommand")
extern "js" fn ffi_html_command_wait_for_animations(
  ref_ : @ffi.Js,
  f : (@ffi.Js) -> @ffi.Js,
) -> Issued = "waitForAnimations"

///|
#module("effect/ui/html/HtmlFiles")
extern "js" fn ffi_html_files_read_as_bytes(blob : WebBlob) -> @ffi.Js = "readAsBytes"

///|
#module("effect/ui/html/HtmlFiles")
extern "js" fn ffi_html_files_read_as_text(
  blob : WebBlob,
  encoding : @ffi.Js,
) -> @ffi.Js = "readAsText"

///|
#module("effect/ui/html/HtmlFiles")
extern "js" fn ffi_html_files_read_as_data_url(blob : WebBlob) -> @ffi.Js = "readAsDataUrl"

///|
extern "js" fn ffi_opts_html_files_options(
  accept : @ffi.Js,
  multiple : @ffi.Js,
  capture : @ffi.Js,
) -> @ffi.Js =
  #| (accept, multiple, capture) => {
  #|   const _o = {};
  #|   if (accept !== undefined) _o["accept"] = accept;
  #|   if (multiple !== undefined) _o["multiple"] = multiple;
  #|   if (capture !== undefined) _o["capture"] = capture;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/HtmlFiles")
extern "js" fn ffi_html_files_pick(
  f : (@ffi.Js) -> @ffi.Js,
  options : @ffi.Js,
) -> Issued = "pick"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_meta(options : HtmlHeadOptions) -> Meta = "meta"

///|
extern "js" fn ffi_opts_html_head_options(
  rel : @ffi.Js,
  href : @ffi.Js,
  hreflang : @ffi.Js,
  type_ : @ffi.Js,
  media : @ffi.Js,
  as_ : @ffi.Js,
  sizes : @ffi.Js,
  crossorigin : @ffi.Js,
  imagesrcset : @ffi.Js,
  imagesizes : @ffi.Js,
  key : @ffi.Js,
) -> @ffi.Js =
  #| (rel, href, hreflang, opt_type, media, opt_as, sizes, crossorigin, imagesrcset, imagesizes, key) => {
  #|   const _o = {};
  #|   if (rel !== undefined) _o["rel"] = rel;
  #|   if (href !== undefined) _o["href"] = href;
  #|   if (hreflang !== undefined) _o["hreflang"] = hreflang;
  #|   if (opt_type !== undefined) _o["type"] = opt_type;
  #|   if (media !== undefined) _o["media"] = media;
  #|   if (opt_as !== undefined) _o["as"] = opt_as;
  #|   if (sizes !== undefined) _o["sizes"] = sizes;
  #|   if (crossorigin !== undefined) _o["crossorigin"] = crossorigin;
  #|   if (imagesrcset !== undefined) _o["imagesrcset"] = imagesrcset;
  #|   if (imagesizes !== undefined) _o["imagesizes"] = imagesizes;
  #|   if (key !== undefined) _o["key"] = key;
  #|   return _o;
  #| }

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_link(options : @ffi.Js) -> Link = "link"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_lang(code : String) -> Lang = "lang"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_dir(dir : String) -> Dir = "dir"

///|
extern "js" fn ffi_opts_html_head_options_2(key : @ffi.Js) -> @ffi.Js =
  #| (key) => {
  #|   const _o = {};
  #|   if (key !== undefined) _o["key"] = key;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_json_ld(
  value : JsonLdValue,
  options : @ffi.Js,
) -> JsonLd = "jsonLd"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_html_class(tokens : @ffi.Js) -> HtmlClass = "htmlClass"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_body_class(tokens : @ffi.Js) -> BodyClass = "bodyClass"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_html_data(
  name : String,
  value : String,
) -> HtmlData = "htmlData"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_body_data(
  name : String,
  value : String,
) -> BodyData = "bodyData"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_canonical_json(value : UiHtmlObject) -> String = "canonicalJson"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_reduce(apply : (@ffi.Js) -> @ffi.Js) -> Reduce = "reduce"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_identity(entry : HtmlHeadEntry) -> String = "identity"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_attributes(entry : HtmlHeadEntry) -> @ffi.Js = "attributes"

///|
#module("effect/ui/html/HtmlHead")
extern "js" fn ffi_html_head_merge(tree : Tree, options : @ffi.Js) -> HtmlHead = "merge"

///|
extern "js" fn ffi_opts_html_hydrate_options(
  query : @ffi.Js,
  head : @ffi.Js,
) -> @ffi.Js =
  #| (query, head) => {
  #|   const _o = {};
  #|   if (query !== undefined) _o["query"] = query;
  #|   if (head !== undefined) _o["head"] = head;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/HtmlHydrate")
extern "js" fn ffi_html_hydrate_hydrate_effect(
  component : Members,
  props : PropsInput,
  container : Element,
  state : UiHtmlState,
  options : @ffi.Js,
) -> @ffi.Js = "hydrateEffect"

///|
#module("effect/ui/html/HtmlHydrate")
extern "js" fn ffi_html_hydrate_hydrate(
  component : Members,
  props : PropsInput,
  container : Element,
  state : UiHtmlState,
  options : @ffi.Js,
) -> @ffi.Js = "hydrate"

///|
#module("effect/ui/html/HtmlHydrate")
extern "js" fn ffi_html_hydrate_decode_props(
  component : HtmlHydrateComponent,
  state : UiHtmlState,
) -> @ffi.Js = "decodeProps"

///|
#module("effect/ui/html/HtmlKeyboard")
extern "js" fn ffi_html_keyboard_shortcuts(table : @ffi.Js) -> @ffi.Js = "shortcuts"

///|
extern "js" fn ffi_opts_html_scheduler_options(budget : @ffi.Js) -> @ffi.Js =
  #| (budget) => {
  #|   const _o = {};
  #|   if (budget !== undefined) _o["budget"] = budget;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/HtmlScheduler")
extern "js" fn ffi_scheduler_make(options : @ffi.Js) -> Scheduler = "make"

///|
#module("effect/ui/html/HtmlScheduler")
extern "js" fn ffi_html_scheduler_layer(options : @ffi.Js) -> @ffi.Js = "layer"

///|
extern "js" fn ffi_opts_html_server_options(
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
#module("effect/ui/html/HtmlServer")
extern "js" fn ffi_html_server_render_to_html(
  component : Members,
  props : PropsInput,
  options : @ffi.Js,
) -> @ffi.Js = "renderToHtml"

///|
#module("effect/ui/html/HtmlServer")
extern "js" fn ffi_html_server_document(
  template : String,
  rendered : Rendered,
) -> String = "document"

///|
extern "js" fn ffi_opts_html_server_http_options(
  routes : @ffi.Js,
  base : @ffi.Js,
  document : (@ffi.Js) -> @ffi.Js,
  budget : @ffi.Js,
  static_ : @ffi.Js,
) -> @ffi.Js =
  #| (routes, base, document, budget, opt_static) => {
  #|   const _o = {};
  #|   if (routes !== undefined) _o["routes"] = routes;
  #|   if (base !== undefined) _o["base"] = base;
  #|   if (document !== undefined) _o["document"] = document;
  #|   if (budget !== undefined) _o["budget"] = budget;
  #|   if (opt_static !== undefined) _o["static"] = opt_static;
  #|   return _o;
  #| }

///|
#module("effect/ui/html/HtmlServerHttp")
extern "js" fn ffi_html_server_http_layer_http(
  component : Members,
  options : @ffi.Js,
) -> @ffi.Js = "layerHttp"

///|
extern "js" fn ffi_opts_html_subscription_options(capture : @ffi.Js) -> @ffi.Js =
  #| (capture) => {
  #|   const _o = {};
  #|   if (capture !== undefined) _o["capture"] = capture;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_on_document(
  event : @ffi.Js,
  handler : Handler,
  options : @ffi.Js,
) -> @ffi.Js = "onDocument"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_shortcuts(
  table : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "shortcuts"

///|
extern "js" fn ffi_opts_html_subscription_options_2(
  timeout : @ffi.Js,
  capture : @ffi.Js,
) -> @ffi.Js =
  #| (timeout, capture) => {
  #|   const _o = {};
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (capture !== undefined) _o["capture"] = capture;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_key_sequences(
  table : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "keySequences"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_hold_modal(
  element : Element,
) -> HtmlSubscriptionHoldModalOut = "holdModal"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_on_window(
  event : @ffi.Js,
  handler : Handler,
  options : @ffi.Js,
) -> @ffi.Js = "onWindow"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_on_custom_event(
  event : String,
  handler : Handler,
  options : @ffi.Js,
) -> @ffi.Js = "onCustomEvent"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_on_animation_frame(
  handler : Handler,
) -> @ffi.Js = "onAnimationFrame"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_on_media_query(
  query : String,
  handler : Handler,
) -> @ffi.Js = "onMediaQuery"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_on_visibility(
  handler : Handler,
) -> @ffi.Js = "onVisibility"

///|
#module("effect/ui/html/HtmlSubscription")
extern "js" fn ffi_html_subscription_on_connectivity(
  handler : Handler,
) -> @ffi.Js = "onConnectivity"

///|
#module("effect/ui/html/Markdown")
extern "js" fn ffi_markdown_is_allowed_url(url : String) -> Bool = "isAllowedUrl"

///|
extern "js" fn ffi_opts_markdown_options(
  errors : @ffi.Js,
  on_excess_property : @ffi.Js,
  disable_checks : @ffi.Js,
  concurrency : @ffi.Js,
  report_input : @ffi.Js,
) -> @ffi.Js =
  #| (errors, onExcessProperty, disableChecks, concurrency, reportInput) => {
  #|   const _o = {};
  #|   if (errors !== undefined) _o["errors"] = errors;
  #|   if (onExcessProperty !== undefined) _o["onExcessProperty"] = onExcessProperty;
  #|   if (disableChecks !== undefined) _o["disableChecks"] = disableChecks;
  #|   if (concurrency !== undefined) _o["concurrency"] = concurrency;
  #|   if (reportInput !== undefined) _o["reportInput"] = reportInput;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/html/Markdown")
extern "js" fn ffi_markdown_decode_document(
  input : @ffi.Js,
  options : @ffi.Js,
) -> DomDocument = "decodeDocument"

///|
#module("effect/ui/html/Markdown")
extern "js" fn ffi_markdown_encode_document(
  document : DomDocument,
) -> MarkdownEncodeDocumentOut = "encodeDocument"

///|
#module("effect/ui/html/Markdown")
extern "js" fn ffi_markdown_islands_for(
  definitions : Definitions,
  views : ViewsByName,
) -> MarkdownIslandsForOut = "islandsFor"

///|
#module("effect/ui/html/Markdown")
extern "js" fn ffi_markdown_view_blocks(
  h : MarkdownH,
  document : DomDocument,
  config : @ffi.Js,
) -> @ffi.Js = "viewBlocks"

///|
#module("effect/ui/html/Markdown")
extern "js" fn ffi_markdown_view_(
  h : MarkdownH,
  document : DomDocument,
  config : @ffi.Js,
) -> Element = "view"

///|
#module("effect/ui/html/MarkdownParser")
extern "js" fn ffi_markdown_parser_parse_markdown_lenient(
  input : String,
  options : @ffi.Js,
) -> LenientParsed = "parseMarkdownLenient"

///|
#module("effect/ui/html/MarkdownParser")
extern "js" fn ffi_markdown_parser_parse_markdown_with_frontmatter(
  input : String,
  options : @ffi.Js,
) -> Parsed = "parseMarkdownWithFrontmatter"

///|
#module("effect/ui/html/MarkdownParser")
extern "js" fn ffi_markdown_parser_parse_markdown(
  source : String,
  options : @ffi.Js,
) -> DomDocument = "parseMarkdown"

///|
extern "js" fn ffi_make_canvas_h(canvas : @ffi.Js) -> @ffi.Js =
  #| (canvas) => {
  #|   const _o = {};
  #|   if (canvas !== undefined) _o["canvas"] = canvas;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_body_class_tag(self_ : BodyClass) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_body_class_tokens(self_ : BodyClass) -> @ffi.Js =
  #| (self_) => self_.tokens

///|
extern "js" fn ffi_get_body_data_tag(self_ : BodyData) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_body_data_value(self_ : BodyData) -> String =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_circle_tag(self_ : Circle) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_circle_x(self_ : Circle) -> Double =
  #| (self_) => self_.x

///|
extern "js" fn ffi_get_circle_y(self_ : Circle) -> Double =
  #| (self_) => self_.y

///|
extern "js" fn ffi_get_circle_radius(self_ : Circle) -> Double =
  #| (self_) => self_.radius

///|
extern "js" fn ffi_get_circle_fill(self_ : Circle) -> @ffi.Js =
  #| (self_) => self_.fill

///|
extern "js" fn ffi_get_circle_stroke(self_ : Circle) -> @ffi.Js =
  #| (self_) => self_.stroke

///|
extern "js" fn ffi_get_circle_line_width(self_ : Circle) -> @ffi.Js =
  #| (self_) => self_.lineWidth

///|
extern "js" fn ffi_get_dir_tag(self_ : Dir) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_dir_dir(self_ : Dir) -> String =
  #| (self_) => self_.dir

///|
extern "js" fn ffi_get_group_tag(self_ : Group) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_group_rotate(self_ : Group) -> @ffi.Js =
  #| (self_) => self_.rotate

///|
extern "js" fn ffi_get_group_opacity(self_ : Group) -> @ffi.Js =
  #| (self_) => self_.opacity

///|
extern "js" fn ffi_get_html_class_tag(self_ : HtmlClass) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_html_class_tokens(self_ : HtmlClass) -> @ffi.Js =
  #| (self_) => self_.tokens

///|
extern "js" fn ffi_get_html_data_tag(self_ : HtmlData) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_html_data_value(self_ : HtmlData) -> String =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_html_head_title(self_ : HtmlHead) -> @ffi.Js =
  #| (self_) => self_.title

///|
extern "js" fn ffi_get_html_head_meta(self_ : HtmlHead) -> @ffi.Js =
  #| (self_) => self_.meta

///|
extern "js" fn ffi_get_html_head_links(self_ : HtmlHead) -> @ffi.Js =
  #| (self_) => self_.links

///|
extern "js" fn ffi_get_html_head_json_ld(self_ : HtmlHead) -> @ffi.Js =
  #| (self_) => self_.jsonLd

///|
extern "js" fn ffi_get_image_tag(self_ : Image) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_image_src(self_ : Image) -> String =
  #| (self_) => self_.src

///|
extern "js" fn ffi_get_image_x(self_ : Image) -> Double =
  #| (self_) => self_.x

///|
extern "js" fn ffi_get_image_y(self_ : Image) -> Double =
  #| (self_) => self_.y

///|
extern "js" fn ffi_get_image_width(self_ : Image) -> @ffi.Js =
  #| (self_) => self_.width

///|
extern "js" fn ffi_get_image_height(self_ : Image) -> @ffi.Js =
  #| (self_) => self_.height

///|
extern "js" fn ffi_get_image_smoothing(self_ : Image) -> @ffi.Js =
  #| (self_) => self_.smoothing

///|
extern "js" fn ffi_get_json_ld_tag(self_ : JsonLd) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_json_ld_value(self_ : JsonLd) -> UiHtmlObject =
  #| (self_) => self_.value

///|
extern "js" fn ffi_get_json_ld_json(self_ : JsonLd) -> String =
  #| (self_) => self_.json

///|
extern "js" fn ffi_get_json_ld_key(self_ : JsonLd) -> @ffi.Js =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_lang_tag(self_ : Lang) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_lang_code(self_ : Lang) -> String =
  #| (self_) => self_.code

///|
extern "js" fn ffi_get_lenient_parsed_document(
  self_ : LenientParsed,
) -> DomDocument =
  #| (self_) => self_.document

///|
extern "js" fn ffi_get_link_tag(self_ : Link) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_link_key(self_ : Link) -> @ffi.Js =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_meta_tag(self_ : Meta) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_meta_name(self_ : Meta) -> @ffi.Js =
  #| (self_) => self_.name

///|
extern "js" fn ffi_get_meta_property(self_ : Meta) -> @ffi.Js =
  #| (self_) => self_.property

///|
extern "js" fn ffi_get_meta_content(self_ : Meta) -> String =
  #| (self_) => self_.content

///|
extern "js" fn ffi_get_meta_key(self_ : Meta) -> @ffi.Js =
  #| (self_) => self_.key

///|
extern "js" fn ffi_get_parsed_document(self_ : Parsed) -> DomDocument =
  #| (self_) => self_.document

///|
extern "js" fn ffi_get_rect_x(self_ : Rect) -> Double =
  #| (self_) => self_.x

///|
extern "js" fn ffi_get_rect_y(self_ : Rect) -> Double =
  #| (self_) => self_.y

///|
extern "js" fn ffi_get_rect_width(self_ : Rect) -> Double =
  #| (self_) => self_.width

///|
extern "js" fn ffi_get_rect_height(self_ : Rect) -> Double =
  #| (self_) => self_.height

///|
extern "js" fn ffi_get_rendered_html(self_ : Rendered) -> String =
  #| (self_) => self_.html

///|
extern "js" fn ffi_get_rendered_state(self_ : Rendered) -> UiHtmlState =
  #| (self_) => self_.state

///|
extern "js" fn ffi_get_rendered_head(self_ : Rendered) -> String =
  #| (self_) => self_.head

///|
extern "js" fn ffi_get_rendered_html_attributes(self_ : Rendered) -> String =
  #| (self_) => self_.htmlAttributes

///|
extern "js" fn ffi_get_rendered_body_attributes(self_ : Rendered) -> String =
  #| (self_) => self_.bodyAttributes

///|
extern "js" fn ffi_get_text_tag(self_ : Text) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_text_x(self_ : Text) -> Double =
  #| (self_) => self_.x

///|
extern "js" fn ffi_get_text_y(self_ : Text) -> Double =
  #| (self_) => self_.y

///|
extern "js" fn ffi_get_text_content(self_ : Text) -> String =
  #| (self_) => self_.content

///|
extern "js" fn ffi_get_text_font(self_ : Text) -> @ffi.Js =
  #| (self_) => self_.font

///|
extern "js" fn ffi_get_text_fill(self_ : Text) -> @ffi.Js =
  #| (self_) => self_.fill

///|
extern "js" fn ffi_get_text_stroke(self_ : Text) -> @ffi.Js =
  #| (self_) => self_.stroke

///|
extern "js" fn ffi_get_text_line_width(self_ : Text) -> @ffi.Js =
  #| (self_) => self_.lineWidth

///|
extern "js" fn ffi_get_text_align(self_ : Text) -> @ffi.Js =
  #| (self_) => self_.align

///|
extern "js" fn ffi_get_text_baseline(self_ : Text) -> @ffi.Js =
  #| (self_) => self_.baseline

///|
extern "js" fn ffi_get_ui_html_path_tag(self_ : UiHtmlPath) -> String =
  #| (self_) => self_._tag

///|
extern "js" fn ffi_get_ui_html_path_fill(self_ : UiHtmlPath) -> @ffi.Js =
  #| (self_) => self_.fill

///|
extern "js" fn ffi_get_ui_html_path_stroke(self_ : UiHtmlPath) -> @ffi.Js =
  #| (self_) => self_.stroke

///|
extern "js" fn ffi_get_ui_html_path_line_width(self_ : UiHtmlPath) -> @ffi.Js =
  #| (self_) => self_.lineWidth

///|
extern "js" fn ffi_get_ui_html_path_line_cap(self_ : UiHtmlPath) -> @ffi.Js =
  #| (self_) => self_.lineCap

///|
extern "js" fn ffi_get_ui_html_path_line_join(self_ : UiHtmlPath) -> @ffi.Js =
  #| (self_) => self_.lineJoin
