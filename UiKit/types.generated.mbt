// Generated auxiliary types and named string-union enums by scripts/gen-ui.mjs for UiKit. Do not edit.

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type ArrowKeys

///|
/// Read the `next` field of `ArrowKeys`.
///
/// - **Upstream**: `effect/ui/kit/ListNavigation.ArrowKeys.next`
/// - **TS Signature**: `next: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/ListNavigation#ArrowKeys
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/ListNavigation.ts#L91
pub fn ArrowKeys::next(self : ArrowKeys) -> String {
  ffi_get_arrow_keys_next(self)
}

///|
/// Read the `previous` field of `ArrowKeys`.
///
/// - **Upstream**: `effect/ui/kit/ListNavigation.ArrowKeys.previous`
/// - **TS Signature**: `previous: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/ListNavigation#ArrowKeys
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/ListNavigation.ts#L92
pub fn ArrowKeys::previous(self : ArrowKeys) -> String {
  ffi_get_arrow_keys_previous(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type AutocompleteFilter

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type CheckboxGroupOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Child

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type ComboboxFilter

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type DialogH

///|
/// Construct a `DialogH` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `DialogH`.
pub fn DialogH::make(button~ : DialogTriggerElement) -> DialogH {
  ffi_make_dialog_h(@ffi.js(button)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type DialogTriggerElement

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type DirectionProviderOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type DismissalChanges

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type DismissalTrackDismissalElem

///|
/// Read the `reason` field of `DismissalTrackDismissalElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Dismissal.trackDismissal` (`reason: "close-watcher" | "escape-key" | "focus-out" | "outside-press"`).
pub fn DismissalTrackDismissalElem::reason(
  self : DismissalTrackDismissalElem,
) -> String {
  ffi_get_dismissal_track_dismissal_elem_reason(self)
}

///|
/// Read the `pointerType` field of `DismissalTrackDismissalElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Dismissal.trackDismissal` (`pointerType: string`).
pub fn DismissalTrackDismissalElem::pointer_type(
  self : DismissalTrackDismissalElem,
) -> String {
  ffi_get_dismissal_track_dismissal_elem_pointer_type(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type DrawerOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type EventTarget

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Field

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type FieldFieldValidationPropsOut

///|
/// Read the `invalid` field of `FieldFieldValidationPropsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Field.fieldValidationProps` (`invalid?: boolean | undefined`).
pub fn FieldFieldValidationPropsOut::invalid(
  self : FieldFieldValidationPropsOut,
) -> Bool? {
  let _jb0 = ffi_get_field_field_validation_props_out_invalid(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `filled` field of `FieldFieldValidationPropsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Field.fieldValidationProps` (`filled: boolean`).
pub fn FieldFieldValidationPropsOut::filled(
  self : FieldFieldValidationPropsOut,
) -> Bool {
  @ffi.ffi_to_bool(ffi_get_field_field_validation_props_out_filled(self))
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type FileDropOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Headless

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type HelperBase

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Issued

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Item

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type MenuFilter

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type MenuH

///|
/// Construct a `MenuH` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `MenuH`.
pub fn MenuH::make(button~ : MenuTriggerElement) -> MenuH {
  ffi_make_dialog_h(@ffi.js(button)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type MenuTriggerElement

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type NavigationLinksOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Node

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PlaceResult

///|
/// Read the `x` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.x`
/// - **TS Signature**: `x: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L584
pub fn PlaceResult::x(self : PlaceResult) -> Double {
  ffi_get_place_result_x(self)
}

///|
/// Read the `y` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.y`
/// - **TS Signature**: `y: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L585
pub fn PlaceResult::y(self : PlaceResult) -> Double {
  ffi_get_place_result_y(self)
}

///|
/// Read the `side` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.side`
/// - **TS Signature**: `side: "bottom" | "inline-end" | "inline-start" | "left" | "right" | "top"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L586
pub fn PlaceResult::side(self : PlaceResult) -> String {
  ffi_get_place_result_side(self)
}

///|
/// Read the `align` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.align`
/// - **TS Signature**: `align: "center" | "end" | "start"`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L587
pub fn PlaceResult::align(self : PlaceResult) -> String {
  ffi_get_place_result_align(self)
}

///|
/// Read the `availableWidth` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.availableWidth`
/// - **TS Signature**: `availableWidth: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L588
pub fn PlaceResult::available_width(self : PlaceResult) -> Double {
  ffi_get_place_result_available_width(self)
}

///|
/// Read the `availableHeight` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.availableHeight`
/// - **TS Signature**: `availableHeight: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L589
pub fn PlaceResult::available_height(self : PlaceResult) -> Double {
  ffi_get_place_result_available_height(self)
}

///|
/// Read the `anchorHidden` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.anchorHidden`
/// - **TS Signature**: `anchorHidden: boolean`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L590
pub fn PlaceResult::anchor_hidden(self : PlaceResult) -> Bool {
  @ffi.ffi_to_bool(ffi_get_place_result_anchor_hidden(self))
}

///|
/// Read the `transformOrigin` field of `PlaceResult`.
///
/// - **Upstream**: `effect/ui/kit/Positioning.PlaceResult.transformOrigin`
/// - **TS Signature**: `transformOrigin: string`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/Positioning#PlaceResult
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/Positioning.ts#L596
pub fn PlaceResult::transform_origin(self : PlaceResult) -> String {
  ffi_get_place_result_transform_origin(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PopoverH

///|
/// Construct a `PopoverH` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `PopoverH`.
pub fn PopoverH::make(button~ : DialogTriggerElement) -> PopoverH {
  ffi_make_dialog_h(@ffi.js(button)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PositioningArgs

///|
/// Construct a `PositioningArgs` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PositioningArgs::from_json(json : Json) -> PositioningArgs {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PositioningChanges

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PositioningOptions

///|
/// Construct a `PositioningOptions` option/configuration handle.
///
/// - **Allowed `side`**: `"bottom"` | `"inline-end"` | `"inline-start"` | `"left"` | `"right"` | `"top"`
/// - **Allowed `align`**: `"center"` | `"end"` | `"start"`
/// - **Allowed `position_method`**: `"absolute"` | `"fixed"`
///
/// - **Extension**: Generated typed constructor for opaque handle `PositioningOptions`.
pub fn PositioningOptions::make(
  side? : String,
  align? : String,
  side_offset? : Double,
  align_offset? : Double,
  collision_avoidance? : Json,
  collision_padding? : Double,
  sticky? : Bool,
  arrow_padding? : Double,
  position_method? : String,
  disable_anchor_tracking? : Bool,
  top_layer? : Bool,
) -> PositioningOptions {
  ffi_make_positioning_options(
    match side {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match align {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match side_offset {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match align_offset {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match collision_avoidance {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match collision_padding {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match sticky {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match arrow_padding {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match position_method {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match disable_anchor_tracking {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match top_layer {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `PositioningOptions` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PositioningOptions::from_json(json : Json) -> PositioningOptions {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PositioningProps

///|
/// Construct a `PositioningProps` option/configuration handle.
///
/// - **Allowed `side`**: `"bottom"` | `"inline-end"` | `"inline-start"` | `"left"` | `"right"` | `"top"`
/// - **Allowed `align`**: `"center"` | `"end"` | `"start"`
/// - **Allowed `position_method`**: `"absolute"` | `"fixed"`
///
/// - **Extension**: Generated typed constructor for opaque handle `PositioningProps`.
pub fn PositioningProps::make(
  side? : String,
  align? : String,
  side_offset? : Double,
  align_offset? : Double,
  collision_avoidance? : Json,
  collision_padding? : Double,
  sticky? : Bool,
  arrow_padding? : Double,
  position_method? : String,
  disable_anchor_tracking? : Bool,
  top_layer? : Bool,
) -> PositioningProps {
  ffi_make_positioning_options(
    match side {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match align {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match side_offset {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match align_offset {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match collision_avoidance {
      Some(_ov) => @ffi.ffi_json_to_js(_ov)
      None => @ffi.ffi_undefined()
    },
    match collision_padding {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match sticky {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match arrow_padding {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match position_method {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match disable_anchor_tracking {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    match top_layer {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Construct a `PositioningProps` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn PositioningProps::from_json(json : Json) -> PositioningProps {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PositioningResolveOptionsOut

///|
/// Read the `side` field of `PositioningResolveOptionsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.resolveOptions` (`side: "bottom" | "inline-end" | "inline-start" | "left" | "right" | "top"`).
pub fn PositioningResolveOptionsOut::side(
  self : PositioningResolveOptionsOut,
) -> String {
  ffi_get_positioning_resolve_options_out_side(self)
}

///|
/// Read the `align` field of `PositioningResolveOptionsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.resolveOptions` (`align: "center" | "end" | "start"`).
pub fn PositioningResolveOptionsOut::align(
  self : PositioningResolveOptionsOut,
) -> String {
  ffi_get_positioning_resolve_options_out_align(self)
}

///|
/// Read the `sideOffset` field of `PositioningResolveOptionsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.resolveOptions` (`sideOffset: number`).
pub fn PositioningResolveOptionsOut::side_offset(
  self : PositioningResolveOptionsOut,
) -> Double {
  ffi_get_positioning_resolve_options_out_side_offset(self)
}

///|
/// Read the `alignOffset` field of `PositioningResolveOptionsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.resolveOptions` (`alignOffset: number`).
pub fn PositioningResolveOptionsOut::align_offset(
  self : PositioningResolveOptionsOut,
) -> Double {
  ffi_get_positioning_resolve_options_out_align_offset(self)
}

///|
/// Read the `sticky` field of `PositioningResolveOptionsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.resolveOptions` (`sticky: boolean`).
pub fn PositioningResolveOptionsOut::sticky(
  self : PositioningResolveOptionsOut,
) -> Bool {
  @ffi.ffi_to_bool(ffi_get_positioning_resolve_options_out_sticky(self))
}

///|
/// Read the `arrowPadding` field of `PositioningResolveOptionsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.resolveOptions` (`arrowPadding: number`).
pub fn PositioningResolveOptionsOut::arrow_padding(
  self : PositioningResolveOptionsOut,
) -> Double {
  ffi_get_positioning_resolve_options_out_arrow_padding(self)
}

///|
/// Read the `shiftCrossAxis` field of `PositioningResolveOptionsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.resolveOptions` (`shiftCrossAxis: boolean`).
pub fn PositioningResolveOptionsOut::shift_cross_axis(
  self : PositioningResolveOptionsOut,
) -> Bool {
  @ffi.ffi_to_bool(
    ffi_get_positioning_resolve_options_out_shift_cross_axis(self),
  )
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PositioningTrackArgsOut

///|
/// Read the `positionMethod` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`positionMethod: "absolute" | "fixed"`).
pub fn PositioningTrackArgsOut::position_method(
  self : PositioningTrackArgsOut,
) -> String {
  ffi_get_positioning_track_args_out_position_method(self)
}

///|
/// Read the `disableAnchorTracking` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`disableAnchorTracking: boolean`).
pub fn PositioningTrackArgsOut::disable_anchor_tracking(
  self : PositioningTrackArgsOut,
) -> Bool {
  @ffi.ffi_to_bool(
    ffi_get_positioning_track_args_out_disable_anchor_tracking(self),
  )
}

///|
/// Read the `anchorSelector` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`anchorSelector: string`).
pub fn PositioningTrackArgsOut::anchor_selector(
  self : PositioningTrackArgsOut,
) -> String {
  ffi_get_positioning_track_args_out_anchor_selector(self)
}

///|
/// Read the `arrowId` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`arrowId: string | null`).
pub fn PositioningTrackArgsOut::arrow_id(
  self : PositioningTrackArgsOut,
) -> String? {
  let _jo0 = ffi_get_positioning_track_args_out_arrow_id(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// Read the `offsetAsPadding` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`offsetAsPadding: boolean`).
pub fn PositioningTrackArgsOut::offset_as_padding(
  self : PositioningTrackArgsOut,
) -> Bool {
  @ffi.ffi_to_bool(ffi_get_positioning_track_args_out_offset_as_padding(self))
}

///|
/// Read the `leaveCoordinates` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`leaveCoordinates?: boolean | undefined`).
pub fn PositioningTrackArgsOut::leave_coordinates(
  self : PositioningTrackArgsOut,
) -> Bool? {
  let _jb0 = ffi_get_positioning_track_args_out_leave_coordinates(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `inline` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`inline?: boolean | undefined`).
pub fn PositioningTrackArgsOut::inline_(
  self : PositioningTrackArgsOut,
) -> Bool? {
  let _jb0 = ffi_get_positioning_track_args_out_inline_(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// Read the `topLayer` field of `PositioningTrackArgsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackArgs` (`topLayer?: boolean | undefined`).
pub fn PositioningTrackArgsOut::top_layer(
  self : PositioningTrackArgsOut,
) -> Bool? {
  let _jb0 = ffi_get_positioning_track_args_out_top_layer(self)
  if @ffi.ffi_is_nullish(_jb0) {
    None
  } else {
    Some(@ffi.ffi_to_bool(_jb0))
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PositioningTrackPositionElem

///|
/// Read the `side` field of `PositioningTrackPositionElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackPosition` (`side: "bottom" | "inline-end" | "inline-start" | "left" | "right" | "top"`).
pub fn PositioningTrackPositionElem::side(
  self : PositioningTrackPositionElem,
) -> String {
  ffi_get_positioning_track_position_elem_side(self)
}

///|
/// Read the `align` field of `PositioningTrackPositionElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackPosition` (`align: "center" | "end" | "start"`).
pub fn PositioningTrackPositionElem::align(
  self : PositioningTrackPositionElem,
) -> String {
  ffi_get_positioning_track_position_elem_align(self)
}

///|
/// Read the `anchorHidden` field of `PositioningTrackPositionElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackPosition` (`anchorHidden: boolean`).
pub fn PositioningTrackPositionElem::anchor_hidden(
  self : PositioningTrackPositionElem,
) -> Bool {
  @ffi.ffi_to_bool(ffi_get_positioning_track_position_elem_anchor_hidden(self))
}

///|
/// Read the `arrowUncentered` field of `PositioningTrackPositionElem`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Positioning.trackPosition` (`arrowUncentered: boolean`).
pub fn PositioningTrackPositionElem::arrow_uncentered(
  self : PositioningTrackPositionElem,
) -> Bool {
  @ffi.ffi_to_bool(
    ffi_get_positioning_track_position_elem_arrow_uncentered(self),
  )
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PreviewCardH

///|
/// Construct a `PreviewCardH` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `PreviewCardH`.
pub fn PreviewCardH::make(a~ : PreviewCardTriggerElement) -> PreviewCardH {
  ffi_make_preview_card_h(@ffi.js(a)).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PreviewCardOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type PreviewCardTriggerElement

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Sample

///|
/// Construct a `Sample` option/configuration handle.
///
/// - **Extension**: Generated typed constructor for opaque handle `Sample`.
pub fn Sample::make(
  layout_width~ : Double,
  layout_height~ : Double,
  visual_width? : Double,
  visual_height~ : Double,
  visual_top~ : Double,
  scale~ : Double,
  small_viewport_height~ : Double,
  android~ : Bool,
  focused~ : Bool,
) -> Sample {
  ffi_make_sample(
    @ffi.js(layout_width),
    @ffi.js(layout_height),
    match visual_width {
      Some(_ov) => @ffi.js(_ov)
      None => @ffi.ffi_undefined()
    },
    @ffi.js(visual_height),
    @ffi.js(visual_top),
    @ffi.js(scale),
    @ffi.js(small_viewport_height),
    @ffi.js(android),
    @ffi.js(focused),
  ).cast()
}

///|
/// Construct a `Sample` handle from a MoonBit `Json` object/value.
///
/// - **Extension**: Generated JSON constructor for plain-object opaque handle.
pub fn Sample::from_json(json : Json) -> Sample {
  @ffi.ffi_json_to_js(json).cast()
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type Step

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type SwipeChanges

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type SwipeTrackSwipeElem

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type TimeFieldTimeOfDayPartsOut

///|
/// Read the `hour` field of `TimeFieldTimeOfDayPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/TimeField.timeOfDayParts` (`hour: number`).
pub fn TimeFieldTimeOfDayPartsOut::hour(
  self : TimeFieldTimeOfDayPartsOut,
) -> Double {
  ffi_get_time_field_time_of_day_parts_out_hour(self)
}

///|
/// Read the `minute` field of `TimeFieldTimeOfDayPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/TimeField.timeOfDayParts` (`minute: number`).
pub fn TimeFieldTimeOfDayPartsOut::minute(
  self : TimeFieldTimeOfDayPartsOut,
) -> Double {
  ffi_get_time_field_time_of_day_parts_out_minute(self)
}

///|
/// Read the `second` field of `TimeFieldTimeOfDayPartsOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/TimeField.timeOfDayParts` (`second: number`).
pub fn TimeFieldTimeOfDayPartsOut::second(
  self : TimeFieldTimeOfDayPartsOut,
) -> Double {
  ffi_get_time_field_time_of_day_parts_out_second(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type ToasterH

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type TooltipOptionsHandle

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type TypeaheadResetOut

///|
/// Read the `typed` field of `TypeaheadResetOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Typeahead.reset` (`typed: string`).
pub fn TypeaheadResetOut::typed(self : TypeaheadResetOut) -> String {
  ffi_get_typeahead_reset_out_typed(self)
}

///|
/// Read the `typedFrom` field of `TypeaheadResetOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Typeahead.reset` (`typedFrom: number`).
pub fn TypeaheadResetOut::typed_from(self : TypeaheadResetOut) -> Double {
  ffi_get_typeahead_reset_out_typed_from(self)
}

///|
/// Read the `matched` field of `TypeaheadResetOut`.
///
/// - **Extension**: Generated data-record field getter for `effect/ui/kit/Typeahead.reset` (`matched: number`).
pub fn TypeaheadResetOut::matched(self : TypeaheadResetOut) -> Double {
  ffi_get_typeahead_reset_out_matched(self)
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type UiKitState

///|
/// Read the `layoutWidth` field of `UiKitState`.
///
/// - **Upstream**: `effect/ui/kit/VirtualKeyboard.State.layoutWidth`
/// - **TS Signature**: `layoutWidth: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/VirtualKeyboard#State
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/VirtualKeyboard.ts#L148
pub fn UiKitState::layout_width(self : UiKitState) -> Double {
  ffi_get_ui_kit_state_layout_width(self)
}

///|
/// Read the `tallestLayoutHeight` field of `UiKitState`.
///
/// - **Upstream**: `effect/ui/kit/VirtualKeyboard.State.tallestLayoutHeight`
/// - **TS Signature**: `tallestLayoutHeight: number`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/VirtualKeyboard#State
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/VirtualKeyboard.ts#L177
pub fn UiKitState::tallest_layout_height(self : UiKitState) -> Double {
  ffi_get_ui_kit_state_tallest_layout_height(self)
}

///|
/// Read the `keyboardHeight` field of `UiKitState`.
///
/// - **Upstream**: `effect/ui/kit/VirtualKeyboard.State.keyboardHeight`
/// - **TS Signature**: `keyboardHeight: number | null`
/// - **API Docs**: https://effect.website/docs/v4/api/effect/ui/kit/VirtualKeyboard#State
/// - **Source**: https://github.com/Effect-TS/effect/blob/main/packages/effect/src/ui/kit/VirtualKeyboard.ts#L178
pub fn UiKitState::keyboard_height(self : UiKitState) -> Double? {
  let _jo0 = ffi_get_ui_kit_state_keyboard_height(self)
  if @ffi.ffi_is_nullish(_jo0) {
    None
  } else {
    Some(_jo0.cast())
  }
}

///|
/// - **Extension**: Generated opaque handle for `UiKit`.
#external
pub type VirtualKeyboardWatchElem
