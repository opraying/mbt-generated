// Generated FFI declarations by scripts/gen-ui.mjs for UiKit. Do not edit.

///|
#module("effect/ui/kit/Autocomplete")
extern "js" fn ffi_autocomplete_make_autocomplete_filter(
  locale : @ffi.Js,
) -> AutocompleteFilter = "makeAutocompleteFilter"

///|
#module("effect/ui/kit/CheckboxGroup")
extern "js" fn ffi_checkbox_group(
  h : HelperBase,
  options : CheckboxGroupOptionsHandle,
) -> Child = "CheckboxGroup"

///|
#module("effect/ui/kit/Combobox")
extern "js" fn ffi_combobox_make_combobox_filter(
  locale : @ffi.Js,
) -> ComboboxFilter = "makeComboboxFilter"

///|
extern "js" fn ffi_opts_combobox_options(value : @ffi.Js) -> @ffi.Js =
  #| (value) => {
  #|   const _o = {};
  #|   if (value !== undefined) _o["value"] = value;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Combobox")
extern "js" fn ffi_combobox_make_combobox(options : @ffi.Js) -> Headless = "makeCombobox"

///|
extern "js" fn ffi_opts_dialog_options(props : @ffi.Js) -> @ffi.Js =
  #| (props) => {
  #|   const _o = {};
  #|   if (props !== undefined) _o["props"] = props;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Dialog")
extern "js" fn ffi_dialog_trigger(
  h : DialogH,
  options : @ffi.Js,
) -> DialogTriggerElement = "DialogTrigger"

///|
#module("effect/ui/kit/DirectionProvider")
extern "js" fn ffi_direction_provider(
  h : HelperBase,
  options : DirectionProviderOptionsHandle,
) -> Child = "DirectionProvider"

///|
extern "js" fn ffi_opts_dismissal_args(
  inside_selector : @ffi.Js,
  reasons : @ffi.Js,
) -> @ffi.Js =
  #| (insideSelector, reasons) => {
  #|   const _o = {};
  #|   if (insideSelector !== undefined) _o["insideSelector"] = insideSelector;
  #|   if (reasons !== undefined) _o["reasons"] = reasons;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/kit/Dismissal")
extern "js" fn ffi_dismissal_track_dismissal(
  node : @ffi.Js,
  args : @ffi.Js,
  changes : @ffi.Js,
) -> @ffi.Js = "trackDismissal"

///|
#module("effect/ui/kit/Drawer")
extern "js" fn ffi_drawer_provider(
  h : HelperBase,
  options : DrawerOptionsHandle,
) -> Child = "DrawerProvider"

///|
#module("effect/ui/kit/Field")
extern "js" fn ffi_field_validation_props(
  field : Field,
) -> FieldFieldValidationPropsOut = "fieldValidationProps"

///|
#module("effect/ui/kit/FileDrop")
extern "js" fn ffi_file_drop(
  h : HelperBase,
  options : FileDropOptionsHandle,
) -> Child = "FileDrop"

///|
extern "js" fn ffi_opts_list_navigation_item(disabled : @ffi.Js) -> @ffi.Js =
  #| (disabled) => {
  #|   const _o = {};
  #|   if (disabled !== undefined) _o["disabled"] = disabled;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/kit/ListNavigation")
extern "js" fn ffi_list_navigation_available(item : @ffi.Js) -> Bool = "available"

///|
#module("effect/ui/kit/ListNavigation")
extern "js" fn ffi_list_navigation_arrow_keys(
  orientation : String,
  rtl : @ffi.Js,
) -> ArrowKeys = "arrowKeys"

///|
#module("effect/ui/kit/ListNavigation")
extern "js" fn ffi_list_navigation_step(
  at : Double,
  last : Double,
  direction : Int32,
  loop_ : @ffi.Js,
) -> Double = "step"

///|
extern "js" fn ffi_opts_list_navigation_options(
  at : @ffi.Js,
  last : @ffi.Js,
  orientation : @ffi.Js,
  rtl : @ffi.Js,
  loop_ : @ffi.Js,
) -> @ffi.Js =
  #| (at, last, orientation, rtl, opt_loop) => {
  #|   const _o = {};
  #|   if (at !== undefined) _o["at"] = at;
  #|   if (last !== undefined) _o["last"] = last;
  #|   if (orientation !== undefined) _o["orientation"] = orientation;
  #|   if (rtl !== undefined) _o["rtl"] = rtl;
  #|   if (opt_loop !== undefined) _o["loop"] = opt_loop;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/ListNavigation")
extern "js" fn ffi_list_navigation_target(
  key : String,
  options : @ffi.Js,
) -> @ffi.Js = "target"

///|
extern "js" fn ffi_opts_list_navigation_event(
  key : @ffi.Js,
  shift : @ffi.Js,
  ctrl : @ffi.Js,
  alt : @ffi.Js,
  meta : @ffi.Js,
  composing : @ffi.Js,
) -> @ffi.Js =
  #| (key, shift, ctrl, alt, meta, composing) => {
  #|   const _o = {};
  #|   if (key !== undefined) _o["key"] = key;
  #|   if (shift !== undefined) _o["shift"] = shift;
  #|   if (ctrl !== undefined) _o["ctrl"] = ctrl;
  #|   if (alt !== undefined) _o["alt"] = alt;
  #|   if (meta !== undefined) _o["meta"] = meta;
  #|   if (composing !== undefined) _o["composing"] = composing;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/ListNavigation")
extern "js" fn ffi_list_navigation_is_key(
  event : @ffi.Js,
  orientation : @ffi.Js,
) -> Bool = "isKey"

///|
#module("effect/ui/kit/Menu")
extern "js" fn ffi_menu_trigger(
  h : MenuH,
  options : @ffi.Js,
) -> MenuTriggerElement = "MenuTrigger"

///|
extern "js" fn ffi_opts_menu_options(
  usage : @ffi.Js,
  locale_matcher : @ffi.Js,
  numeric : @ffi.Js,
  case_first : @ffi.Js,
  sensitivity : @ffi.Js,
  collation : @ffi.Js,
  ignore_punctuation : @ffi.Js,
  locale : @ffi.Js,
) -> @ffi.Js =
  #| (usage, localeMatcher, numeric, caseFirst, sensitivity, collation, ignorePunctuation, locale) => {
  #|   const _o = {};
  #|   if (usage !== undefined) _o["usage"] = usage;
  #|   if (localeMatcher !== undefined) _o["localeMatcher"] = localeMatcher;
  #|   if (numeric !== undefined) _o["numeric"] = numeric;
  #|   if (caseFirst !== undefined) _o["caseFirst"] = caseFirst;
  #|   if (sensitivity !== undefined) _o["sensitivity"] = sensitivity;
  #|   if (collation !== undefined) _o["collation"] = collation;
  #|   if (ignorePunctuation !== undefined) _o["ignorePunctuation"] = ignorePunctuation;
  #|   if (locale !== undefined) _o["locale"] = locale;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/kit/Menu")
extern "js" fn ffi_menu_filter(options : @ffi.Js) -> MenuFilter = "menuFilter"

///|
#module("effect/ui/kit/NavigationLinks")
extern "js" fn ffi_navigation_links(
  h : HelperBase,
  options : NavigationLinksOptionsHandle,
) -> Child = "NavigationLinks"

///|
#module("effect/ui/kit/Popover")
extern "js" fn ffi_popover_trigger(
  h : PopoverH,
  options : @ffi.Js,
) -> DialogTriggerElement = "PopoverTrigger"

///|
extern "js" fn ffi_opts_positioning_defaults(
  side : @ffi.Js,
  collision_avoidance : @ffi.Js,
  shift_cross_axis : @ffi.Js,
) -> @ffi.Js =
  #| (side, collisionAvoidance, shiftCrossAxis) => {
  #|   const _o = {};
  #|   if (side !== undefined) _o["side"] = side;
  #|   if (collisionAvoidance !== undefined) _o["collisionAvoidance"] = collisionAvoidance;
  #|   if (shiftCrossAxis !== undefined) _o["shiftCrossAxis"] = shiftCrossAxis;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Positioning")
extern "js" fn ffi_positioning_resolve_options(
  options : PositioningOptions,
  defaults : @ffi.Js,
) -> PositioningResolveOptionsOut = "resolveOptions"

///|
extern "js" fn ffi_opts_positioning_input(
  anchor : @ffi.Js,
  popup : @ffi.Js,
  arrow : @ffi.Js,
  boundary : @ffi.Js,
  anchor_clip : @ffi.Js,
  rtl : @ffi.Js,
  options : @ffi.Js,
) -> @ffi.Js =
  #| (anchor, popup, arrow, boundary, anchorClip, rtl, options) => {
  #|   const _o = {};
  #|   if (anchor !== undefined) _o["anchor"] = anchor;
  #|   if (popup !== undefined) _o["popup"] = popup;
  #|   if (arrow !== undefined) _o["arrow"] = arrow;
  #|   if (boundary !== undefined) _o["boundary"] = boundary;
  #|   if (anchorClip !== undefined) _o["anchorClip"] = anchorClip;
  #|   if (rtl !== undefined) _o["rtl"] = rtl;
  #|   if (options !== undefined) _o["options"] = options;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Positioning")
extern "js" fn ffi_positioning_place(input : @ffi.Js) -> PlaceResult = "place"

///|
extern "js" fn ffi_opts_positioning_popup(
  side : @ffi.Js,
  collision_avoidance : @ffi.Js,
  anchor_selector : @ffi.Js,
  anchor_rect : @ffi.Js,
  shift_cross_axis : @ffi.Js,
  arrow_id : @ffi.Js,
  offset_as_padding : @ffi.Js,
  leave_coordinates : @ffi.Js,
  inline_ : @ffi.Js,
  inline_hit : @ffi.Js,
) -> @ffi.Js =
  #| (side, collisionAvoidance, anchorSelector, anchorRect, shiftCrossAxis, arrowId, offsetAsPadding, leaveCoordinates, opt_inline, inlineHit) => {
  #|   const _o = {};
  #|   if (side !== undefined) _o["side"] = side;
  #|   if (collisionAvoidance !== undefined) _o["collisionAvoidance"] = collisionAvoidance;
  #|   if (anchorSelector !== undefined) _o["anchorSelector"] = anchorSelector;
  #|   if (anchorRect !== undefined) _o["anchorRect"] = anchorRect;
  #|   if (shiftCrossAxis !== undefined) _o["shiftCrossAxis"] = shiftCrossAxis;
  #|   if (arrowId !== undefined) _o["arrowId"] = arrowId;
  #|   if (offsetAsPadding !== undefined) _o["offsetAsPadding"] = offsetAsPadding;
  #|   if (leaveCoordinates !== undefined) _o["leaveCoordinates"] = leaveCoordinates;
  #|   if (opt_inline !== undefined) _o["inline"] = opt_inline;
  #|   if (inlineHit !== undefined) _o["inlineHit"] = inlineHit;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Positioning")
extern "js" fn ffi_positioning_track_args(
  props : PositioningProps,
  popup : @ffi.Js,
) -> PositioningTrackArgsOut = "trackArgs"

///|
#module("effect/ui/kit/Positioning")
extern "js" fn ffi_positioning_positioner_style(
  position_method : String,
) -> String = "positionerStyle"

///|
#module("effect/ui/kit/Positioning")
extern "js" fn ffi_positioning_arrow_style(side : String) -> String = "arrowStyle"

///|
#module("effect/ui/kit/Positioning")
extern "js" fn ffi_positioning_track_position(
  node : @ffi.Js,
  args : PositioningArgs,
  changes : @ffi.Js,
) -> @ffi.Js = "trackPosition"

///|
#module("effect/ui/kit/PreviewCard")
extern "js" fn ffi_preview_card_trigger(
  h : PreviewCardH,
  options : @ffi.Js,
) -> PreviewCardTriggerElement = "PreviewCardTrigger"

///|
#module("effect/ui/kit/PreviewCard")
extern "js" fn ffi_preview_card(
  h : HelperBase,
  options : PreviewCardOptionsHandle,
) -> Child = "PreviewCard"

///|
#module("effect/ui/kit/RadioGroup")
extern "js" fn ffi_radio_group_make_radio_group(options : @ffi.Js) -> Headless = "makeRadioGroup"

///|
#module("effect/ui/kit/Select")
extern "js" fn ffi_select_make_select(options : @ffi.Js) -> Headless = "makeSelect"

///|
extern "js" fn ffi_opts_swipe_args(
  directions : @ffi.Js,
  distance : @ffi.Js,
  velocity : @ffi.Js,
) -> @ffi.Js =
  #| (directions, distance, velocity) => {
  #|   const _o = {};
  #|   if (directions !== undefined) _o["directions"] = directions;
  #|   if (distance !== undefined) _o["distance"] = distance;
  #|   if (velocity !== undefined) _o["velocity"] = velocity;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Swipe")
extern "js" fn ffi_swipe_track_swipe(
  node : @ffi.Js,
  args : @ffi.Js,
  changes : @ffi.Js,
) -> @ffi.Js = "trackSwipe"

///|
#module("effect/ui/kit/Tabs")
extern "js" fn ffi_tabs_make_tabs(options : @ffi.Js) -> Headless = "makeTabs"

///|
#module("effect/ui/kit/TimeField")
extern "js" fn ffi_time_field_time_of_day_parts(
  time : String,
) -> TimeFieldTimeOfDayPartsOut = "timeOfDayParts"

///|
extern "js" fn ffi_opts_time_field_options(
  hour_cycle : @ffi.Js,
  seconds : @ffi.Js,
) -> @ffi.Js =
  #| (hourCycle, seconds) => {
  #|   const _o = {};
  #|   if (hourCycle !== undefined) _o["hourCycle"] = hourCycle;
  #|   if (seconds !== undefined) _o["seconds"] = seconds;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/kit/TimeField")
extern "js" fn ffi_time_field_format_time_of_day(
  time : String,
  options : @ffi.Js,
) -> String = "formatTimeOfDay"

///|
extern "js" fn ffi_opts_toaster_toast(
  id : @ffi.Js,
  title : @ffi.Js,
  description : @ffi.Js,
  type_ : @ffi.Js,
  timeout : @ffi.Js,
  priority : @ffi.Js,
) -> @ffi.Js =
  #| (id, title, description, opt_type, timeout, priority) => {
  #|   const _o = {};
  #|   if (id !== undefined) _o["id"] = id;
  #|   if (title !== undefined) _o["title"] = title;
  #|   if (description !== undefined) _o["description"] = description;
  #|   if (opt_type !== undefined) _o["type"] = opt_type;
  #|   if (timeout !== undefined) _o["timeout"] = timeout;
  #|   if (priority !== undefined) _o["priority"] = priority;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_svc_toaster_add(self_ : Toaster, toast : @ffi.Js) -> @ffi.Js =
  #| (self_, toast) => self_.add(toast)

///|
extern "js" fn ffi_svc_toaster_update(
  self_ : Toaster,
  changes : @ffi.Js,
) -> @ffi.Js =
  #| (self_, changes) => self_.update(changes)

///|
extern "js" fn ffi_svc_toaster_close(self_ : Toaster, id : String) -> @ffi.Js =
  #| (self_, id) => self_.close(id)

///|
extern "js" fn ffi_opts_toaster_options(
  key : @ffi.Js,
  slots : @ffi.Js,
) -> @ffi.Js =
  #| (key, slots) => {
  #|   const _o = {};
  #|   if (key !== undefined) _o["key"] = key;
  #|   if (slots !== undefined) _o["slots"] = slots;
  #|   return Object.keys(_o).length ? _o : undefined;
  #| }

///|
#module("effect/ui/kit/Toaster")
extern "js" fn ffi_toaster_relay(h : HelperBase, options : @ffi.Js) -> Child = "ToasterRelay"

///|
#module("effect/ui/kit/ToggleGroup")
extern "js" fn ffi_toggle_group_make_toggle_group(
  options : @ffi.Js,
) -> Headless = "makeToggleGroup"

///|
#module("effect/ui/kit/Tooltip")
extern "js" fn ffi_tooltip_provider(
  h : HelperBase,
  options : TooltipOptionsHandle,
) -> Child = "TooltipProvider"

///|
extern "js" fn ffi_opts_typeahead_state(
  typed : @ffi.Js,
  typed_from : @ffi.Js,
  matched : @ffi.Js,
) -> @ffi.Js =
  #| (typed, typedFrom, matched) => {
  #|   const _o = {};
  #|   if (typed !== undefined) _o["typed"] = typed;
  #|   if (typedFrom !== undefined) _o["typedFrom"] = typedFrom;
  #|   if (matched !== undefined) _o["matched"] = matched;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Typeahead")
extern "js" fn ffi_typeahead_step(
  state : @ffi.Js,
  key : String,
  items : @ffi.Js,
  from : @ffi.Js,
) -> Step = "step"

///|
#module("effect/ui/kit/Typeahead")
extern "js" fn ffi_typeahead_reset(state : @ffi.Js) -> TypeaheadResetOut = "reset"

///|
#module("effect/ui/kit/Typeahead")
extern "js" fn ffi_typeahead_is_typing(state : @ffi.Js) -> Bool = "isTyping"

///|
extern "js" fn ffi_opts_typeahead_event(
  key : @ffi.Js,
  ctrl : @ffi.Js,
  alt : @ffi.Js,
  meta : @ffi.Js,
  composing : @ffi.Js,
) -> @ffi.Js =
  #| (key, ctrl, alt, meta, composing) => {
  #|   const _o = {};
  #|   if (key !== undefined) _o["key"] = key;
  #|   if (ctrl !== undefined) _o["ctrl"] = ctrl;
  #|   if (alt !== undefined) _o["alt"] = alt;
  #|   if (meta !== undefined) _o["meta"] = meta;
  #|   if (composing !== undefined) _o["composing"] = composing;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/Typeahead")
extern "js" fn ffi_typeahead_is_printable(event : @ffi.Js) -> Bool = "isPrintable"

///|
#module("effect/ui/kit/Typeahead")
extern "js" fn ffi_typeahead_wait_reset(
  on_complete : () -> @ffi.Js,
  delay : @ffi.Js,
) -> Issued = "waitReset"

///|
extern "js" fn ffi_opts_virtual_keyboard_layout(
  layout_width : @ffi.Js,
  layout_height : @ffi.Js,
) -> @ffi.Js =
  #| (layoutWidth, layoutHeight) => {
  #|   const _o = {};
  #|   if (layoutWidth !== undefined) _o["layoutWidth"] = layoutWidth;
  #|   if (layoutHeight !== undefined) _o["layoutHeight"] = layoutHeight;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/VirtualKeyboard")
extern "js" fn ffi_virtual_keyboard_initial_state(
  layout : @ffi.Js,
) -> UiKitState = "initialState"

///|
extern "js" fn ffi_opts_virtual_keyboard_state(
  layout_width : @ffi.Js,
  tallest_layout_height : @ffi.Js,
  keyboard_height : @ffi.Js,
) -> @ffi.Js =
  #| (layoutWidth, tallestLayoutHeight, keyboardHeight) => {
  #|   const _o = {};
  #|   if (layoutWidth !== undefined) _o["layoutWidth"] = layoutWidth;
  #|   if (tallestLayoutHeight !== undefined) _o["tallestLayoutHeight"] = tallestLayoutHeight;
  #|   if (keyboardHeight !== undefined) _o["keyboardHeight"] = keyboardHeight;
  #|   return _o;
  #| }

///|
#module("effect/ui/kit/VirtualKeyboard")
extern "js" fn ffi_virtual_keyboard_step(
  state : @ffi.Js,
  sample : Sample,
) -> Step = "step"

///|
#module("effect/ui/kit/VirtualKeyboard")
extern "js" fn ffi_virtual_keyboard_text_field_of(target : @ffi.Js) -> @ffi.Js = "textFieldOf"

///|
#module("effect/ui/kit/VirtualKeyboard")
extern "js" fn ffi_virtual_keyboard_watch(node : Node) -> @ffi.Js = "watch"

///|
extern "js" fn ffi_make_dialog_h(button : @ffi.Js) -> @ffi.Js =
  #| (button) => {
  #|   const _o = {};
  #|   if (button !== undefined) _o["button"] = button;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_positioning_options(
  side : @ffi.Js,
  align : @ffi.Js,
  side_offset : @ffi.Js,
  align_offset : @ffi.Js,
  collision_avoidance : @ffi.Js,
  collision_padding : @ffi.Js,
  sticky : @ffi.Js,
  arrow_padding : @ffi.Js,
  position_method : @ffi.Js,
  disable_anchor_tracking : @ffi.Js,
  top_layer : @ffi.Js,
) -> @ffi.Js =
  #| (side, align, sideOffset, alignOffset, collisionAvoidance, collisionPadding, sticky, arrowPadding, positionMethod, disableAnchorTracking, topLayer) => {
  #|   const _o = {};
  #|   if (side !== undefined) _o["side"] = side;
  #|   if (align !== undefined) _o["align"] = align;
  #|   if (sideOffset !== undefined) _o["sideOffset"] = sideOffset;
  #|   if (alignOffset !== undefined) _o["alignOffset"] = alignOffset;
  #|   if (collisionAvoidance !== undefined) _o["collisionAvoidance"] = collisionAvoidance;
  #|   if (collisionPadding !== undefined) _o["collisionPadding"] = collisionPadding;
  #|   if (sticky !== undefined) _o["sticky"] = sticky;
  #|   if (arrowPadding !== undefined) _o["arrowPadding"] = arrowPadding;
  #|   if (positionMethod !== undefined) _o["positionMethod"] = positionMethod;
  #|   if (disableAnchorTracking !== undefined) _o["disableAnchorTracking"] = disableAnchorTracking;
  #|   if (topLayer !== undefined) _o["topLayer"] = topLayer;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_preview_card_h(a : @ffi.Js) -> @ffi.Js =
  #| (a) => {
  #|   const _o = {};
  #|   if (a !== undefined) _o["a"] = a;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_make_sample(
  layout_width : @ffi.Js,
  layout_height : @ffi.Js,
  visual_width : @ffi.Js,
  visual_height : @ffi.Js,
  visual_top : @ffi.Js,
  scale : @ffi.Js,
  small_viewport_height : @ffi.Js,
  android : @ffi.Js,
  focused : @ffi.Js,
) -> @ffi.Js =
  #| (layoutWidth, layoutHeight, visualWidth, visualHeight, visualTop, scale, smallViewportHeight, android, focused) => {
  #|   const _o = {};
  #|   if (layoutWidth !== undefined) _o["layoutWidth"] = layoutWidth;
  #|   if (layoutHeight !== undefined) _o["layoutHeight"] = layoutHeight;
  #|   if (visualWidth !== undefined) _o["visualWidth"] = visualWidth;
  #|   if (visualHeight !== undefined) _o["visualHeight"] = visualHeight;
  #|   if (visualTop !== undefined) _o["visualTop"] = visualTop;
  #|   if (scale !== undefined) _o["scale"] = scale;
  #|   if (smallViewportHeight !== undefined) _o["smallViewportHeight"] = smallViewportHeight;
  #|   if (android !== undefined) _o["android"] = android;
  #|   if (focused !== undefined) _o["focused"] = focused;
  #|   return _o;
  #| }

///|
extern "js" fn ffi_get_arrow_keys_next(self_ : ArrowKeys) -> String =
  #| (self_) => self_.next

///|
extern "js" fn ffi_get_arrow_keys_previous(self_ : ArrowKeys) -> String =
  #| (self_) => self_.previous

///|
extern "js" fn ffi_get_dismissal_track_dismissal_elem_reason(
  self_ : DismissalTrackDismissalElem,
) -> String =
  #| (self_) => self_.reason

///|
extern "js" fn ffi_get_dismissal_track_dismissal_elem_pointer_type(
  self_ : DismissalTrackDismissalElem,
) -> String =
  #| (self_) => self_.pointerType

///|
extern "js" fn ffi_get_field_field_validation_props_out_invalid(
  self_ : FieldFieldValidationPropsOut,
) -> @ffi.Js =
  #| (self_) => self_.invalid

///|
extern "js" fn ffi_get_field_field_validation_props_out_filled(
  self_ : FieldFieldValidationPropsOut,
) -> @ffi.Js =
  #| (self_) => self_.filled

///|
extern "js" fn ffi_get_place_result_x(self_ : PlaceResult) -> Double =
  #| (self_) => self_.x

///|
extern "js" fn ffi_get_place_result_y(self_ : PlaceResult) -> Double =
  #| (self_) => self_.y

///|
extern "js" fn ffi_get_place_result_side(self_ : PlaceResult) -> String =
  #| (self_) => self_.side

///|
extern "js" fn ffi_get_place_result_align(self_ : PlaceResult) -> String =
  #| (self_) => self_.align

///|
extern "js" fn ffi_get_place_result_available_width(
  self_ : PlaceResult,
) -> Double =
  #| (self_) => self_.availableWidth

///|
extern "js" fn ffi_get_place_result_available_height(
  self_ : PlaceResult,
) -> Double =
  #| (self_) => self_.availableHeight

///|
extern "js" fn ffi_get_place_result_anchor_hidden(
  self_ : PlaceResult,
) -> @ffi.Js =
  #| (self_) => self_.anchorHidden

///|
extern "js" fn ffi_get_place_result_transform_origin(
  self_ : PlaceResult,
) -> String =
  #| (self_) => self_.transformOrigin

///|
extern "js" fn ffi_get_positioning_resolve_options_out_side(
  self_ : PositioningResolveOptionsOut,
) -> String =
  #| (self_) => self_.side

///|
extern "js" fn ffi_get_positioning_resolve_options_out_align(
  self_ : PositioningResolveOptionsOut,
) -> String =
  #| (self_) => self_.align

///|
extern "js" fn ffi_get_positioning_resolve_options_out_side_offset(
  self_ : PositioningResolveOptionsOut,
) -> Double =
  #| (self_) => self_.sideOffset

///|
extern "js" fn ffi_get_positioning_resolve_options_out_align_offset(
  self_ : PositioningResolveOptionsOut,
) -> Double =
  #| (self_) => self_.alignOffset

///|
extern "js" fn ffi_get_positioning_resolve_options_out_sticky(
  self_ : PositioningResolveOptionsOut,
) -> @ffi.Js =
  #| (self_) => self_.sticky

///|
extern "js" fn ffi_get_positioning_resolve_options_out_arrow_padding(
  self_ : PositioningResolveOptionsOut,
) -> Double =
  #| (self_) => self_.arrowPadding

///|
extern "js" fn ffi_get_positioning_resolve_options_out_shift_cross_axis(
  self_ : PositioningResolveOptionsOut,
) -> @ffi.Js =
  #| (self_) => self_.shiftCrossAxis

///|
extern "js" fn ffi_get_positioning_track_args_out_position_method(
  self_ : PositioningTrackArgsOut,
) -> String =
  #| (self_) => self_.positionMethod

///|
extern "js" fn ffi_get_positioning_track_args_out_disable_anchor_tracking(
  self_ : PositioningTrackArgsOut,
) -> @ffi.Js =
  #| (self_) => self_.disableAnchorTracking

///|
extern "js" fn ffi_get_positioning_track_args_out_anchor_selector(
  self_ : PositioningTrackArgsOut,
) -> String =
  #| (self_) => self_.anchorSelector

///|
extern "js" fn ffi_get_positioning_track_args_out_arrow_id(
  self_ : PositioningTrackArgsOut,
) -> @ffi.Js =
  #| (self_) => self_.arrowId

///|
extern "js" fn ffi_get_positioning_track_args_out_offset_as_padding(
  self_ : PositioningTrackArgsOut,
) -> @ffi.Js =
  #| (self_) => self_.offsetAsPadding

///|
extern "js" fn ffi_get_positioning_track_args_out_leave_coordinates(
  self_ : PositioningTrackArgsOut,
) -> @ffi.Js =
  #| (self_) => self_.leaveCoordinates

///|
extern "js" fn ffi_get_positioning_track_args_out_inline_(
  self_ : PositioningTrackArgsOut,
) -> @ffi.Js =
  #| (self_) => self_.inline

///|
extern "js" fn ffi_get_positioning_track_args_out_top_layer(
  self_ : PositioningTrackArgsOut,
) -> @ffi.Js =
  #| (self_) => self_.topLayer

///|
extern "js" fn ffi_get_positioning_track_position_elem_side(
  self_ : PositioningTrackPositionElem,
) -> String =
  #| (self_) => self_.side

///|
extern "js" fn ffi_get_positioning_track_position_elem_align(
  self_ : PositioningTrackPositionElem,
) -> String =
  #| (self_) => self_.align

///|
extern "js" fn ffi_get_positioning_track_position_elem_anchor_hidden(
  self_ : PositioningTrackPositionElem,
) -> @ffi.Js =
  #| (self_) => self_.anchorHidden

///|
extern "js" fn ffi_get_positioning_track_position_elem_arrow_uncentered(
  self_ : PositioningTrackPositionElem,
) -> @ffi.Js =
  #| (self_) => self_.arrowUncentered

///|
extern "js" fn ffi_get_time_field_time_of_day_parts_out_hour(
  self_ : TimeFieldTimeOfDayPartsOut,
) -> Double =
  #| (self_) => self_.hour

///|
extern "js" fn ffi_get_time_field_time_of_day_parts_out_minute(
  self_ : TimeFieldTimeOfDayPartsOut,
) -> Double =
  #| (self_) => self_.minute

///|
extern "js" fn ffi_get_time_field_time_of_day_parts_out_second(
  self_ : TimeFieldTimeOfDayPartsOut,
) -> Double =
  #| (self_) => self_.second

///|
extern "js" fn ffi_get_typeahead_reset_out_typed(
  self_ : TypeaheadResetOut,
) -> String =
  #| (self_) => self_.typed

///|
extern "js" fn ffi_get_typeahead_reset_out_typed_from(
  self_ : TypeaheadResetOut,
) -> Double =
  #| (self_) => self_.typedFrom

///|
extern "js" fn ffi_get_typeahead_reset_out_matched(
  self_ : TypeaheadResetOut,
) -> Double =
  #| (self_) => self_.matched

///|
extern "js" fn ffi_get_ui_kit_state_layout_width(self_ : UiKitState) -> Double =
  #| (self_) => self_.layoutWidth

///|
extern "js" fn ffi_get_ui_kit_state_tallest_layout_height(
  self_ : UiKitState,
) -> Double =
  #| (self_) => self_.tallestLayoutHeight

///|
extern "js" fn ffi_get_ui_kit_state_keyboard_height(
  self_ : UiKitState,
) -> @ffi.Js =
  #| (self_) => self_.keyboardHeight
