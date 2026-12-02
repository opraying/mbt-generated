// Generated FFI declarations by scripts/gen-ui.mjs for UiNativeKit. Do not edit.

///|
#module("@effect/ui-native/kit/AccessibilityInfo")
extern "js" fn ffi_accessibility_info_is_enabled(setting : String) -> @ffi.Js = "isEnabled"

///|
#module("@effect/ui-native/kit/AccessibilityInfo")
extern "js" fn ffi_accessibility_info_on_change(
  setting : String,
  handler : Handler,
) -> @ffi.Js = "onChange"

///|
#module("@effect/ui-native/kit/AccessibilityInfo")
extern "js" fn ffi_accessibility_info_changes(setting : String) -> @ffi.Js = "changes"

///|
extern "js" fn ffi_opts_accessibility_info_options(
  queue : @ffi.Js,
  priority : @ffi.Js,
) -> @ffi.Js =
  #| (queue, priority) => {
  #|   const _o = {};
  #|   if (queue !== undefined) _o["queue"] = queue;
  #|   if (priority !== undefined) _o["priority"] = priority;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/AccessibilityInfo")
extern "js" fn ffi_accessibility_info_announce(
  announcement : String,
  options : @ffi.Js,
) -> @ffi.Js = "announce"

///|
#module("@effect/ui-native/kit/AccessibilityInfo")
extern "js" fn ffi_accessibility_info_on_announcement_finished(
  handler : Handler,
) -> @ffi.Js = "onAnnouncementFinished"

///|
#module("@effect/ui-native/kit/AccessibilityInfo")
extern "js" fn ffi_accessibility_info_focus(ref_ : @ffi.Js) -> @ffi.Js = "focus"

///|
#module("@effect/ui-native/kit/AccessibilityInfo")
extern "js" fn ffi_accessibility_info_recommended_timeout(
  milliseconds : Double,
) -> @ffi.Js = "recommendedTimeout"

///|
extern "js" fn ffi_opts_alert_options(
  title : @ffi.Js,
  message : @ffi.Js,
  cancelable : @ffi.Js,
  user_interface_style : @ffi.Js,
) -> @ffi.Js =
  #| (title, message, cancelable, userInterfaceStyle) => {
  #|   const _o = {};
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (cancelable !== undefined) _o["cancelable"] = cancelable;
  #|   if (userInterfaceStyle !== undefined) _o["userInterfaceStyle"] = userInterfaceStyle;
  #|   return _o;
  #| }

///|
#module("@effect/ui-native/kit/Alert")
extern "js" fn ffi_alert(options : @ffi.Js) -> @ffi.Js = "alert"

///|
extern "js" fn ffi_opts_alert_options_2(
  type_ : @ffi.Js,
  default_value : @ffi.Js,
  keyboard_type : @ffi.Js,
  title : @ffi.Js,
  message : @ffi.Js,
  user_interface_style : @ffi.Js,
) -> @ffi.Js =
  #| (opt_type, defaultValue, keyboardType, title, message, userInterfaceStyle) => {
  #|   const _o = {};
  #|   if (opt_type !== undefined) _o["type"] = opt_type;
  #|   if (defaultValue !== undefined) _o["defaultValue"] = defaultValue;
  #|   if (keyboardType !== undefined) _o["keyboardType"] = keyboardType;
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (userInterfaceStyle !== undefined) _o["userInterfaceStyle"] = userInterfaceStyle;
  #|   return _o;
  #| }

///|
#module("@effect/ui-native/kit/Alert")
extern "js" fn ffi_alert_prompt(options : @ffi.Js) -> @ffi.Js = "prompt"

///|
extern "js" fn ffi_opts_animation_from(opacity : @ffi.Js) -> @ffi.Js =
  #| (opacity) => {
  #|   const _o = {};
  #|   if (opacity !== undefined) _o["opacity"] = opacity;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/Animation")
extern "js" fn ffi_animation_style(
  self_ : @ffi.Js,
  style : Style,
  transition : @ffi.Js,
  from : @ffi.Js,
) -> @ffi.Js = "style"

///|
#module("@effect/ui-native/kit/Animation")
extern "js" fn ffi_animation_source(self_ : @ffi.Js, name : String) -> @ffi.Js = "source"

///|
extern "js" fn ffi_opts_animation_options(
  hidden_on_scroll : @ffi.Js,
  inverted : @ffi.Js,
) -> @ffi.Js =
  #| (hiddenOnScroll, inverted) => {
  #|   const _o = {};
  #|   if (hiddenOnScroll !== undefined) _o["hiddenOnScroll"] = hiddenOnScroll;
  #|   if (inverted !== undefined) _o["inverted"] = inverted;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/Animation")
extern "js" fn ffi_animation_sticky_headers(
  self_ : @ffi.Js,
  indices : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "stickyHeaders"

///|
#module("@effect/ui-native/kit/Animation")
extern "js" fn ffi_animation_named(self_ : @ffi.Js, name : String) -> @ffi.Js = "named"

///|
#module("@effect/ui-native/kit/Animation")
extern "js" fn ffi_animation_set(
  name : String,
  style : @ffi.Js,
  transition : @ffi.Js,
) -> Unit = "set"

///|
#module("@effect/ui-native/kit/AppState")
extern "js" fn ffi_app_state_on_change(handler : Handler) -> @ffi.Js = "onChange"

///|
#module("@effect/ui-native/kit/AppState")
extern "js" fn ffi_app_state_on_memory_warning(
  message : AppStateMessage,
) -> @ffi.Js = "onMemoryWarning"

///|
#module("@effect/ui-native/kit/AppState")
extern "js" fn ffi_app_state_on_focus_change(handler : Handler) -> @ffi.Js = "onFocusChange"

///|
extern "js" fn ffi_app_state_layer_visibility() -> @ffi.Js =
  #| () => import("@effect/ui-native/kit/AppState").then((m) => m.layerVisibility)

///|
#module("@effect/ui-native/kit/Appearance")
extern "js" fn ffi_appearance_on_change(handler : Handler) -> @ffi.Js = "onChange"

///|
#module("@effect/ui-native/kit/Appearance")
extern "js" fn ffi_appearance_set_color_scheme(
  color_scheme : String,
) -> @ffi.Js = "setColorScheme"

///|
extern "js" fn ffi_css_color_run(color : @ffi.Js) -> @ffi.Js =
  #| (color) => import("@effect/ui-native/kit/Css").then((m) => m.color(color))

///|
extern "js" fn ffi_css_transform_run(transform : @ffi.Js) -> @ffi.Js =
  #| (transform) => import("@effect/ui-native/kit/Css").then((m) => m.transform(transform))

///|
extern "js" fn ffi_css_transform_origin_run(origin : @ffi.Js) -> @ffi.Js =
  #| (origin) => import("@effect/ui-native/kit/Css").then((m) => m.transformOrigin(origin))

///|
extern "js" fn ffi_css_box_shadow_run(shadow : @ffi.Js) -> @ffi.Js =
  #| (shadow) => import("@effect/ui-native/kit/Css").then((m) => m.boxShadow(shadow))

///|
extern "js" fn ffi_css_filter_run(filter : @ffi.Js) -> @ffi.Js =
  #| (filter) => import("@effect/ui-native/kit/Css").then((m) => m.filter(filter))

///|
extern "js" fn ffi_css_background_image_run(image : @ffi.Js) -> @ffi.Js =
  #| (image) => import("@effect/ui-native/kit/Css").then((m) => m.backgroundImage(image))

///|
extern "js" fn ffi_css_background_size_run(size : @ffi.Js) -> @ffi.Js =
  #| (size) => import("@effect/ui-native/kit/Css").then((m) => m.backgroundSize(size))

///|
extern "js" fn ffi_css_background_position_run(position : @ffi.Js) -> @ffi.Js =
  #| (position) => import("@effect/ui-native/kit/Css").then((m) => m.backgroundPosition(position))

///|
extern "js" fn ffi_css_background_repeat_run(repeat : @ffi.Js) -> @ffi.Js =
  #| (repeat) => import("@effect/ui-native/kit/Css").then((m) => m.backgroundRepeat(repeat))

///|
#module("@effect/ui-native/kit/Dimensions")
extern "js" fn ffi_dimensions_on_change(handler : Handler) -> @ffi.Js = "onChange"

///|
#module("@effect/ui-native/kit/Dimensions")
extern "js" fn ffi_dimensions_round_to_pixel(
  points : Double,
  scale : Double,
) -> Double = "roundToPixel"

///|
#module("@effect/ui-native/kit/Dimensions")
extern "js" fn ffi_dimensions_to_pixels(
  points : Double,
  scale : Double,
) -> Double = "toPixels"

///|
#module("@effect/ui-native/kit/I18nManager")
extern "js" fn ffi_i18n_manager_allow_rtl(allow : Bool) -> @ffi.Js = "allowRTL"

///|
#module("@effect/ui-native/kit/I18nManager")
extern "js" fn ffi_i18n_manager_force_rtl(force : Bool) -> @ffi.Js = "forceRTL"

///|
#module("@effect/ui-native/kit/I18nManager")
extern "js" fn ffi_i18n_manager_swap_left_and_right_in_rtl(
  swap : Bool,
) -> @ffi.Js = "swapLeftAndRightInRTL"

///|
extern "js" fn ffi_image_background_run(
  h : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (h, options) => import("@effect/ui-native/kit/ImageBackground").then((m) => m.ImageBackground(h, options))

///|
extern "js" fn ffi_opts_input_accessory_options(native_id : @ffi.Js) -> @ffi.Js =
  #| (nativeID) => {
  #|   const _o = {};
  #|   if (nativeID !== undefined) _o["nativeID"] = nativeID;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/InputAccessory")
extern "js" fn ffi_input_accessory(
  h : InputAccessoryH,
  options : @ffi.Js,
) -> InputAccessoryElement = "InputAccessory"

///|
#module("@effect/ui-native/kit/Keyboard")
extern "js" fn ffi_keyboard_on_change(handler : Handler) -> @ffi.Js = "onChange"

///|
#module("@effect/ui-native/kit/KeyboardAvoidingView")
extern "js" fn ffi_keyboard_avoiding_view(
  h : HelperBase,
  options : KeyboardAvoidingViewOptionsHandle,
) -> Child = "KeyboardAvoidingView"

///|
extern "js" fn ffi_opts_layout_animation_config(
  duration : @ffi.Js,
  create : @ffi.Js,
  update : @ffi.Js,
  delete_ : @ffi.Js,
) -> @ffi.Js =
  #| (duration, create, update, opt_delete) => {
  #|   const _o = {};
  #|   if (duration !== undefined) _o["duration"] = duration;
  #|   if (create !== undefined) _o["create"] = create;
  #|   if (update !== undefined) _o["update"] = update;
  #|   if (opt_delete !== undefined) _o["delete"] = opt_delete;
  #|   return _o;
  #| }

///|
#module("@effect/ui-native/kit/LayoutAnimation")
extern "js" fn ffi_layout_animation_define(
  name : String,
  config : @ffi.Js,
) -> String = "define"

///|
extern "js" fn ffi_opts_link_options(
  element : @ffi.Js,
  props : @ffi.Js,
  href : @ffi.Js,
) -> @ffi.Js =
  #| (element, props, href) => {
  #|   const _o = {};
  #|   if (element !== undefined) _o["element"] = element;
  #|   if (props !== undefined) _o["props"] = props;
  #|   if (href !== undefined) _o["href"] = href;
  #|   return _o;
  #| }

///|
#module("@effect/ui-native/kit/Link")
extern "js" fn ffi_link(h : LinkH, options : @ffi.Js) -> WithRequirements = "Link"

///|
#module("@effect/ui-native/kit/Linking")
extern "js" fn ffi_linking_can_open_url(url : String) -> @ffi.Js = "canOpenURL"

///|
#module("@effect/ui-native/kit/Linking")
extern "js" fn ffi_linking_send_intent(
  action : String,
  extras : @ffi.Js,
) -> @ffi.Js = "sendIntent"

///|
#module("@effect/ui-native/kit/Linking")
extern "js" fn ffi_linking_on_url(handler : Handler) -> @ffi.Js = "onURL"

///|
#module("@effect/ui-native/kit/PermissionsAndroid")
extern "js" fn ffi_permissions_android_check(permission : String) -> @ffi.Js = "check"

///|
#module("@effect/ui-native/kit/PermissionsAndroid")
extern "js" fn ffi_permissions_android_request(
  permission : String,
  rationale : @ffi.Js,
) -> @ffi.Js = "request"

///|
#module("@effect/ui-native/kit/PermissionsAndroid")
extern "js" fn ffi_permissions_android_request_multiple(
  permissions : @ffi.Js,
) -> @ffi.Js = "requestMultiple"

///|
extern "js" fn ffi_opts_platform_color_colour(
  ios : @ffi.Js,
  android : @ffi.Js,
  fallback : @ffi.Js,
) -> @ffi.Js =
  #| (ios, android, fallback) => {
  #|   const _o = {};
  #|   if (ios !== undefined) _o["ios"] = ios;
  #|   if (android !== undefined) _o["android"] = android;
  #|   if (fallback !== undefined) _o["fallback"] = fallback;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/PlatformColor")
extern "js" fn ffi_platform_color_make(colour : @ffi.Js) -> NativeColor = "make"

///|
#module("@effect/ui-native/kit/PlatformColor")
extern "js" fn ffi_platform_color_dynamic(colors : Dynamic) -> NativeColor = "dynamic"

///|
#module("@effect/ui-native/kit/Share")
extern "js" fn ffi_share(options : ShareOptions) -> @ffi.Js = "share"

///|
extern "js" fn ffi_opts_stack_swipe_options(edge : @ffi.Js) -> @ffi.Js =
  #| (edge) => {
  #|   const _o = {};
  #|   if (edge !== undefined) _o["edge"] = edge;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/StackSwipe")
extern "js" fn ffi_stack_swipe_swipe_back(options : @ffi.Js) -> SwipeBack = "swipeBack"

///|
#module("@effect/ui-native/kit/StackTransition")
extern "js" fn ffi_stack_transition_slide(options : @ffi.Js) -> StackTransition = "slide"

///|
extern "js" fn ffi_opts_status_bar_options(animated : @ffi.Js) -> @ffi.Js =
  #| (animated) => {
  #|   const _o = {};
  #|   if (animated !== undefined) _o["animated"] = animated;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/StatusBar")
extern "js" fn ffi_status_bar_set_style(
  value : String,
  options : @ffi.Js,
) -> @ffi.Js = "setStyle"

///|
extern "js" fn ffi_opts_status_bar_options_2(animation : @ffi.Js) -> @ffi.Js =
  #| (animation) => {
  #|   const _o = {};
  #|   if (animation !== undefined) _o["animation"] = animation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/StatusBar")
extern "js" fn ffi_status_bar_set_hidden(
  hidden : Bool,
  options : @ffi.Js,
) -> @ffi.Js = "setHidden"

///|
extern "js" fn ffi_opts_status_bar_options_3(
  style : @ffi.Js,
  hidden : @ffi.Js,
  animated : @ffi.Js,
  animation : @ffi.Js,
) -> @ffi.Js =
  #| (style, hidden, animated, animation) => {
  #|   const _o = {};
  #|   if (style !== undefined) _o["style"] = style;
  #|   if (hidden !== undefined) _o["hidden"] = hidden;
  #|   if (animated !== undefined) _o["animated"] = animated;
  #|   if (animation !== undefined) _o["animation"] = animation;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/StatusBar")
extern "js" fn ffi_status_bar_configure(options : @ffi.Js) -> @ffi.Js = "configure"

///|
extern "js" fn ffi_opts_vibration_options(repeat : @ffi.Js) -> @ffi.Js =
  #| (repeat) => {
  #|   const _o = {};
  #|   if (repeat !== undefined) _o["repeat"] = repeat;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("@effect/ui-native/kit/Vibration")
extern "js" fn ffi_vibration_pattern(
  pattern : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js = "pattern"

///|
extern "js" fn ffi_opts_virtual_view_options(
  hidden : @ffi.Js,
  children : () -> @ffi.Js,
) -> @ffi.Js =
  #| (hidden, children) => {
  #|   const _o = {};
  #|   if (hidden !== undefined) _o["hidden"] = hidden;
  #|   if (children !== undefined) _o["children"] = children;
  #|   return _o;
  #| }

///|
#module("@effect/ui-native/kit/VirtualView")
extern "js" fn ffi_virtual_view(h : HelperBase, options : @ffi.Js) -> Element = "VirtualView"

///|
extern "js" fn ffi_make_link_h(view_ : @ffi.Js) -> @ffi.Js =
  #| (opt_view) => {
  #|   const _o = {};
  #|   if (opt_view !== undefined) _o["view"] = opt_view;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_rationale(
  title : @ffi.Js,
  message : @ffi.Js,
  button_positive : @ffi.Js,
  button_negative : @ffi.Js,
  button_neutral : @ffi.Js,
) -> @ffi.Js =
  #| (title, message, buttonPositive, buttonNegative, buttonNeutral) => {
  #|   const _o = {};
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (message !== undefined) _o["message"] = message;
  #|   if (buttonPositive !== undefined) _o["buttonPositive"] = buttonPositive;
  #|   if (buttonNegative !== undefined) _o["buttonNegative"] = buttonNegative;
  #|   if (buttonNeutral !== undefined) _o["buttonNeutral"] = buttonNeutral;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_stack_transition_options_handle(
  transition : @ffi.Js,
  swipe_back : @ffi.Js,
) -> @ffi.Js =
  #| (transition, swipeBack) => {
  #|   const _o = {};
  #|   if (transition !== undefined) _o["transition"] = transition;
  #|   if (swipeBack !== undefined) _o["swipeBack"] = swipeBack;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_box_shadow_offset_x(self_ : BoxShadow) -> Double =
  #| (self_) => self_.offsetX

///|
extern "js" fn ffi_get_box_shadow_offset_y(self_ : BoxShadow) -> Double =
  #| (self_) => self_.offsetY

///|
extern "js" fn ffi_get_box_shadow_blur_radius(self_ : BoxShadow) -> @ffi.Js =
  #| (self_) => self_.blurRadius

///|
extern "js" fn ffi_get_box_shadow_spread_distance(self_ : BoxShadow) -> @ffi.Js =
  #| (self_) => self_.spreadDistance

///|
extern "js" fn ffi_get_box_shadow_inset(self_ : BoxShadow) -> @ffi.Js =
  #| (self_) => self_.inset

///|
extern "js" fn ffi_get_box_shadow_color(self_ : BoxShadow) -> @ffi.Js =
  #| (self_) => self_.color

///|
extern "js" fn ffi_get_css_background_repeat_out_item_x(
  self_ : CssBackgroundRepeatOutItem,
) -> String =
  #| (self_) => self_.x

///|
extern "js" fn ffi_get_css_background_repeat_out_item_y(
  self_ : CssBackgroundRepeatOutItem,
) -> String =
  #| (self_) => self_.y

///|
extern "js" fn ffi_get_prompted_id(self_ : Prompted) -> Pressed =
  #| (self_) => self_.id

///|
extern "js" fn ffi_get_prompted_text(self_ : Prompted) -> String =
  #| (self_) => self_.text

///|
extern "js" fn ffi_get_prompted_login(self_ : Prompted) -> @ffi.Js =
  #| (self_) => self_.login
