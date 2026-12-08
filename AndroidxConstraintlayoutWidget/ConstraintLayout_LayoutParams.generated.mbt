///|
/// This class contains the different attributes specifying how a view want to be laid out inside a `ConstraintLayout`.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams>
/// java: androidx.constraintlayout.widget.ConstraintLayout$LayoutParams
pub struct ConstraintLayout_LayoutParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintLayout_LayoutParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayout_LayoutParams with fn from_jobject(
  obj,
) {
  ConstraintLayout_LayoutParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintLayout_LayoutParams with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams")
}

///|
pub impl Eq for ConstraintLayout_LayoutParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintLayout_LayoutParams with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintLayout_LayoutParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintLayout_LayoutParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintLayout_LayoutParams with Eq::{equal, not_equal}

///|
pub extend ConstraintLayout_LayoutParams with Hash::{hash_combine, hash}

///|
pub extend ConstraintLayout_LayoutParams with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintLayout_LayoutParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintLayout_LayoutParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintLayout_LayoutParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintLayout_LayoutParams {
  fn as_constraint_layout_layout_params(Self) -> ConstraintLayout_LayoutParams
}

///|
pub impl IsConstraintLayout_LayoutParams for ConstraintLayout_LayoutParams with fn as_constraint_layout_layout_params(
  self,
) {
  self
}

///|
pub extend ConstraintLayout_LayoutParams with IsConstraintLayout_LayoutParams::{
  as_constraint_layout_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_LayoutParams for ConstraintLayout_LayoutParams with fn as_view_group_layout_params(
  self,
) {
  @AndroidView.ViewGroup_LayoutParams::from_jobject(self.0)
}

///|
pub extend ConstraintLayout_LayoutParams with @AndroidView.IsViewGroup_LayoutParams::{
  as_view_group_layout_params,
}

///|
pub impl @AndroidView.IsViewGroup_MarginLayoutParams for ConstraintLayout_LayoutParams with fn as_view_group_margin_layout_params(
  self,
) {
  @AndroidView.ViewGroup_MarginLayoutParams::from_jobject(self.0)
}

///|
pub extend ConstraintLayout_LayoutParams with @AndroidView.IsViewGroup_MarginLayoutParams::{
  as_view_group_margin_layout_params,
}

///|
pub impl @JavaLang.IsObject for ConstraintLayout_LayoutParams with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintLayout_LayoutParams with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#BASELINE>
pub const ConstraintLayout_LayoutParams_BASELINE : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#BOTTOM>
pub const ConstraintLayout_LayoutParams_BOTTOM : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#CHAIN_PACKED>
pub const ConstraintLayout_LayoutParams_CHAIN_PACKED : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#CHAIN_SPREAD>
pub const ConstraintLayout_LayoutParams_CHAIN_SPREAD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#CHAIN_SPREAD_INSIDE>
pub const ConstraintLayout_LayoutParams_CHAIN_SPREAD_INSIDE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#CIRCLE>
pub const ConstraintLayout_LayoutParams_CIRCLE : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#END>
pub const ConstraintLayout_LayoutParams_END : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#GONE_UNSET>
pub const ConstraintLayout_LayoutParams_GONE_UNSET : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#HORIZONTAL>
pub const ConstraintLayout_LayoutParams_HORIZONTAL : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#LEFT>
pub const ConstraintLayout_LayoutParams_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#MATCH_CONSTRAINT>
pub const ConstraintLayout_LayoutParams_MATCH_CONSTRAINT : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#MATCH_CONSTRAINT_PERCENT>
pub const ConstraintLayout_LayoutParams_MATCH_CONSTRAINT_PERCENT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#MATCH_CONSTRAINT_SPREAD>
pub const ConstraintLayout_LayoutParams_MATCH_CONSTRAINT_SPREAD : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#MATCH_CONSTRAINT_WRAP>
pub const ConstraintLayout_LayoutParams_MATCH_CONSTRAINT_WRAP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#PARENT_ID>
pub const ConstraintLayout_LayoutParams_PARENT_ID : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#RIGHT>
pub const ConstraintLayout_LayoutParams_RIGHT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#START>
pub const ConstraintLayout_LayoutParams_START : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#TOP>
pub const ConstraintLayout_LayoutParams_TOP : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#UNSET>
pub const ConstraintLayout_LayoutParams_UNSET : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#VERTICAL>
pub const ConstraintLayout_LayoutParams_VERTICAL : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#WRAP_BEHAVIOR_HORIZONTAL_ONLY>
pub const ConstraintLayout_LayoutParams_WRAP_BEHAVIOR_HORIZONTAL_ONLY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#WRAP_BEHAVIOR_INCLUDED>
pub const ConstraintLayout_LayoutParams_WRAP_BEHAVIOR_INCLUDED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#WRAP_BEHAVIOR_SKIPPED>
pub const ConstraintLayout_LayoutParams_WRAP_BEHAVIOR_SKIPPED : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#WRAP_BEHAVIOR_VERTICAL_ONLY>
pub const ConstraintLayout_LayoutParams_WRAP_BEHAVIOR_VERTICAL_ONLY : Int32 = 2

///|
let f_constraint_layout_layout_params__baseline_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"baselineMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#baselineMargin>
pub fn ConstraintLayout_LayoutParams::get_baseline_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__baseline_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_baseline_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__baseline_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__baseline_to_baseline : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"baselineToBaseline",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#baselineToBaseline>
pub fn ConstraintLayout_LayoutParams::get_baseline_to_baseline(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__baseline_to_baseline.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_baseline_to_baseline(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__baseline_to_baseline.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__baseline_to_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"baselineToBottom",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#baselineToBottom>
pub fn ConstraintLayout_LayoutParams::get_baseline_to_bottom(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__baseline_to_bottom.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_baseline_to_bottom(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__baseline_to_bottom.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__baseline_to_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"baselineToTop",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#baselineToTop>
pub fn ConstraintLayout_LayoutParams::get_baseline_to_top(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__baseline_to_top.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_baseline_to_top(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__baseline_to_top.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__bottom_to_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"bottomToBottom",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#bottomToBottom>
pub fn ConstraintLayout_LayoutParams::get_bottom_to_bottom(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__bottom_to_bottom.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_bottom_to_bottom(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__bottom_to_bottom.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__bottom_to_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"bottomToTop",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#bottomToTop>
pub fn ConstraintLayout_LayoutParams::get_bottom_to_top(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__bottom_to_top.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_bottom_to_top(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__bottom_to_top.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__circle_angle : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"circleAngle",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#circleAngle>
pub fn ConstraintLayout_LayoutParams::get_circle_angle(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__circle_angle.get_f32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_circle_angle(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__circle_angle.set_f32(self.0, value)
}

///|
let f_constraint_layout_layout_params__circle_constraint : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"circleConstraint",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#circleConstraint>
pub fn ConstraintLayout_LayoutParams::get_circle_constraint(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__circle_constraint.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_circle_constraint(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__circle_constraint.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__circle_radius : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"circleRadius",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#circleRadius>
pub fn ConstraintLayout_LayoutParams::get_circle_radius(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__circle_radius.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_circle_radius(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__circle_radius.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__constrained_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"constrainedHeight",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#constrainedHeight>
pub fn ConstraintLayout_LayoutParams::get_constrained_height(
  self : ConstraintLayout_LayoutParams,
) -> Bool {
  f_constraint_layout_layout_params__constrained_height.get_bool(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_constrained_height(
  self : ConstraintLayout_LayoutParams,
  value : Bool,
) -> Unit {
  f_constraint_layout_layout_params__constrained_height.set_bool(self.0, value)
}

///|
let f_constraint_layout_layout_params__constrained_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"constrainedWidth",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#constrainedWidth>
pub fn ConstraintLayout_LayoutParams::get_constrained_width(
  self : ConstraintLayout_LayoutParams,
) -> Bool {
  f_constraint_layout_layout_params__constrained_width.get_bool(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_constrained_width(
  self : ConstraintLayout_LayoutParams,
  value : Bool,
) -> Unit {
  f_constraint_layout_layout_params__constrained_width.set_bool(self.0, value)
}

///|
let f_constraint_layout_layout_params__constraint_tag : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"constraintTag",
  b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#constraintTag>
pub fn ConstraintLayout_LayoutParams::get_constraint_tag(
  self : ConstraintLayout_LayoutParams,
) -> String? {
  match f_constraint_layout_layout_params__constraint_tag.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ConstraintLayout_LayoutParams::set_constraint_tag(
  self : ConstraintLayout_LayoutParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_layout_layout_params__constraint_tag.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_constraint_layout_layout_params__dimension_ratio : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"dimensionRatio",
  b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#dimensionRatio>
pub fn ConstraintLayout_LayoutParams::get_dimension_ratio(
  self : ConstraintLayout_LayoutParams,
) -> String? {
  match f_constraint_layout_layout_params__dimension_ratio.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ConstraintLayout_LayoutParams::set_dimension_ratio(
  self : ConstraintLayout_LayoutParams,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_layout_layout_params__dimension_ratio.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_constraint_layout_layout_params__editor_absolute_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"editorAbsoluteX",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#editorAbsoluteX>
pub fn ConstraintLayout_LayoutParams::get_editor_absolute_x(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__editor_absolute_x.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_editor_absolute_x(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__editor_absolute_x.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__editor_absolute_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"editorAbsoluteY",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#editorAbsoluteY>
pub fn ConstraintLayout_LayoutParams::get_editor_absolute_y(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__editor_absolute_y.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_editor_absolute_y(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__editor_absolute_y.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__end_to_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"endToEnd",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#endToEnd>
pub fn ConstraintLayout_LayoutParams::get_end_to_end(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__end_to_end.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_end_to_end(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__end_to_end.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__end_to_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"endToStart",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#endToStart>
pub fn ConstraintLayout_LayoutParams::get_end_to_start(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__end_to_start.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_end_to_start(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__end_to_start.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__gone_baseline_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"goneBaselineMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#goneBaselineMargin>
pub fn ConstraintLayout_LayoutParams::get_gone_baseline_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__gone_baseline_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_gone_baseline_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__gone_baseline_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__gone_bottom_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"goneBottomMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#goneBottomMargin>
pub fn ConstraintLayout_LayoutParams::get_gone_bottom_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__gone_bottom_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_gone_bottom_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__gone_bottom_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__gone_end_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"goneEndMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#goneEndMargin>
pub fn ConstraintLayout_LayoutParams::get_gone_end_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__gone_end_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_gone_end_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__gone_end_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__gone_left_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"goneLeftMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#goneLeftMargin>
pub fn ConstraintLayout_LayoutParams::get_gone_left_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__gone_left_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_gone_left_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__gone_left_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__gone_right_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"goneRightMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#goneRightMargin>
pub fn ConstraintLayout_LayoutParams::get_gone_right_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__gone_right_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_gone_right_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__gone_right_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__gone_start_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"goneStartMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#goneStartMargin>
pub fn ConstraintLayout_LayoutParams::get_gone_start_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__gone_start_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_gone_start_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__gone_start_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__gone_top_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"goneTopMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#goneTopMargin>
pub fn ConstraintLayout_LayoutParams::get_gone_top_margin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__gone_top_margin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_gone_top_margin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__gone_top_margin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__guide_begin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"guideBegin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#guideBegin>
pub fn ConstraintLayout_LayoutParams::get_guide_begin(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__guide_begin.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_guide_begin(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__guide_begin.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__guide_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"guideEnd",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#guideEnd>
pub fn ConstraintLayout_LayoutParams::get_guide_end(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__guide_end.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_guide_end(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__guide_end.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__guide_percent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"guidePercent",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#guidePercent>
pub fn ConstraintLayout_LayoutParams::get_guide_percent(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__guide_percent.get_f32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_guide_percent(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__guide_percent.set_f32(self.0, value)
}

///|
let f_constraint_layout_layout_params__guideline_use_rtl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"guidelineUseRtl",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#guidelineUseRtl>
pub fn ConstraintLayout_LayoutParams::get_guideline_use_rtl(
  self : ConstraintLayout_LayoutParams,
) -> Bool {
  f_constraint_layout_layout_params__guideline_use_rtl.get_bool(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_guideline_use_rtl(
  self : ConstraintLayout_LayoutParams,
  value : Bool,
) -> Unit {
  f_constraint_layout_layout_params__guideline_use_rtl.set_bool(self.0, value)
}

///|
let f_constraint_layout_layout_params__helped : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"helped", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#helped>
pub fn ConstraintLayout_LayoutParams::get_helped(
  self : ConstraintLayout_LayoutParams,
) -> Bool {
  f_constraint_layout_layout_params__helped.get_bool(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_helped(
  self : ConstraintLayout_LayoutParams,
  value : Bool,
) -> Unit {
  f_constraint_layout_layout_params__helped.set_bool(self.0, value)
}

///|
let f_constraint_layout_layout_params__horizontal_bias : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"horizontalBias",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#horizontalBias>
pub fn ConstraintLayout_LayoutParams::get_horizontal_bias(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__horizontal_bias.get_f32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_horizontal_bias(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__horizontal_bias.set_f32(self.0, value)
}

///|
let f_constraint_layout_layout_params__horizontal_chain_style : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"horizontalChainStyle",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#horizontalChainStyle>
pub fn ConstraintLayout_LayoutParams::get_horizontal_chain_style(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__horizontal_chain_style.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_horizontal_chain_style(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__horizontal_chain_style.set_i32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__horizontal_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"horizontalWeight",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#horizontalWeight>
pub fn ConstraintLayout_LayoutParams::get_horizontal_weight(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__horizontal_weight.get_f32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_horizontal_weight(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__horizontal_weight.set_f32(self.0, value)
}

///|
let f_constraint_layout_layout_params__left_to_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"leftToLeft",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#leftToLeft>
pub fn ConstraintLayout_LayoutParams::get_left_to_left(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__left_to_left.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_left_to_left(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__left_to_left.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__left_to_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"leftToRight",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#leftToRight>
pub fn ConstraintLayout_LayoutParams::get_left_to_right(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__left_to_right.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_left_to_right(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__left_to_right.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__match_constraint_default_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintDefaultHeight",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintDefaultHeight>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_default_height(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__match_constraint_default_height.get_i32(
    self.0,
  )
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_default_height(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_default_height.set_i32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__match_constraint_default_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintDefaultWidth",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintDefaultWidth>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_default_width(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__match_constraint_default_width.get_i32(
    self.0,
  )
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_default_width(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_default_width.set_i32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__match_constraint_max_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintMaxHeight",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintMaxHeight>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_max_height(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__match_constraint_max_height.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_max_height(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_max_height.set_i32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__match_constraint_max_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintMaxWidth",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintMaxWidth>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_max_width(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__match_constraint_max_width.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_max_width(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_max_width.set_i32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__match_constraint_min_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintMinHeight",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintMinHeight>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_min_height(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__match_constraint_min_height.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_min_height(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_min_height.set_i32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__match_constraint_min_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintMinWidth",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintMinWidth>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_min_width(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__match_constraint_min_width.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_min_width(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_min_width.set_i32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__match_constraint_percent_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintPercentHeight",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintPercentHeight>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_percent_height(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__match_constraint_percent_height.get_f32(
    self.0,
  )
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_percent_height(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_percent_height.set_f32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__match_constraint_percent_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"matchConstraintPercentWidth",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#matchConstraintPercentWidth>
pub fn ConstraintLayout_LayoutParams::get_match_constraint_percent_width(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__match_constraint_percent_width.get_f32(
    self.0,
  )
}

///|
pub fn ConstraintLayout_LayoutParams::set_match_constraint_percent_width(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__match_constraint_percent_width.set_f32(
    self.0,
    value,
  )
}

///|
let f_constraint_layout_layout_params__orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"orientation",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#orientation>
pub fn ConstraintLayout_LayoutParams::get_orientation(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__orientation.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_orientation(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__orientation.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__right_to_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"rightToLeft",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#rightToLeft>
pub fn ConstraintLayout_LayoutParams::get_right_to_left(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__right_to_left.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_right_to_left(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__right_to_left.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__right_to_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"rightToRight",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#rightToRight>
pub fn ConstraintLayout_LayoutParams::get_right_to_right(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__right_to_right.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_right_to_right(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__right_to_right.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__start_to_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"startToEnd",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#startToEnd>
pub fn ConstraintLayout_LayoutParams::get_start_to_end(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__start_to_end.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_start_to_end(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__start_to_end.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__start_to_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"startToStart",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#startToStart>
pub fn ConstraintLayout_LayoutParams::get_start_to_start(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__start_to_start.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_start_to_start(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__start_to_start.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__top_to_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"topToBottom",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#topToBottom>
pub fn ConstraintLayout_LayoutParams::get_top_to_bottom(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__top_to_bottom.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_top_to_bottom(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__top_to_bottom.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__top_to_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"topToTop",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#topToTop>
pub fn ConstraintLayout_LayoutParams::get_top_to_top(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__top_to_top.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_top_to_top(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__top_to_top.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__vertical_bias : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"verticalBias",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#verticalBias>
pub fn ConstraintLayout_LayoutParams::get_vertical_bias(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__vertical_bias.get_f32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_vertical_bias(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__vertical_bias.set_f32(self.0, value)
}

///|
let f_constraint_layout_layout_params__vertical_chain_style : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"verticalChainStyle",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#verticalChainStyle>
pub fn ConstraintLayout_LayoutParams::get_vertical_chain_style(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__vertical_chain_style.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_vertical_chain_style(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__vertical_chain_style.set_i32(self.0, value)
}

///|
let f_constraint_layout_layout_params__vertical_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"verticalWeight",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#verticalWeight>
pub fn ConstraintLayout_LayoutParams::get_vertical_weight(
  self : ConstraintLayout_LayoutParams,
) -> Float {
  f_constraint_layout_layout_params__vertical_weight.get_f32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_vertical_weight(
  self : ConstraintLayout_LayoutParams,
  value : Float,
) -> Unit {
  f_constraint_layout_layout_params__vertical_weight.set_f32(self.0, value)
}

///|
let f_constraint_layout_layout_params__wrap_behavior_in_parent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"wrapBehaviorInParent",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#wrapBehaviorInParent>
pub fn ConstraintLayout_LayoutParams::get_wrap_behavior_in_parent(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  f_constraint_layout_layout_params__wrap_behavior_in_parent.get_i32(self.0)
}

///|
pub fn ConstraintLayout_LayoutParams::set_wrap_behavior_in_parent(
  self : ConstraintLayout_LayoutParams,
  value : Int32,
) -> Unit {
  f_constraint_layout_layout_params__wrap_behavior_in_parent.set_i32(
    self.0,
    value,
  )
}

///|
let m_constraint_layout_layout_params__constraint_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"getConstraintTag",
  b"()Ljava/lang/String;", false,
)

///|
/// Tag that can be used to identify a view as being a member of a group.
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#getConstraintTag()>
pub fn ConstraintLayout_LayoutParams::constraint_tag(
  self : ConstraintLayout_LayoutParams,
) -> String? {
  let value = m_constraint_layout_layout_params__constraint_tag.invoke_string_0(
    self.0,
  )
  value
}

///|
let m_constraint_layout_layout_params__constraint_widget : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"getConstraintWidget",
  b"()Landroidx/constraintlayout/core/widgets/ConstraintWidget;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#getConstraintWidget()>
pub fn ConstraintLayout_LayoutParams::constraint_widget(
  self : ConstraintLayout_LayoutParams,
) -> @AndroidxConstraintlayoutCoreWidgets.ConstraintWidget? {
  let value = m_constraint_layout_layout_params__constraint_widget.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(
        @AndroidxConstraintlayoutCoreWidgets.ConstraintWidget::from_jobject(obj),
      )
  }
}

///|
let m_constraint_layout_layout_params__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"<init>", b"(Landroid/view/ViewGroup$LayoutParams;)V",
  false,
)

///|
/// Create a LayoutParams base on an existing layout Params
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#LayoutParams(android.view.ViewGroup.LayoutParams)>
pub fn[T : @AndroidView.IsViewGroup_LayoutParams] ConstraintLayout_LayoutParams::new(
  params : T,
) -> ConstraintLayout_LayoutParams {
  let made = m_constraint_layout_layout_params__new.invoke_new_obj(
    params.as_view_group_layout_params().as_jobject(),
  )
  match made {
    Some(obj) => ConstraintLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_layout_layout_params__new_context_attribute_set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"<init>", b"(Landroid/content/Context;Landroid/util/AttributeSet;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#LayoutParams(android.content.Context,%20android.util.AttributeSet)>
pub fn[T0 : @AndroidContent.IsContext, T1 : @AndroidUtil.IsAttributeSet] ConstraintLayout_LayoutParams::new_context_attribute_set(
  c : T0,
  attrs : T1,
) -> ConstraintLayout_LayoutParams {
  let args = m_constraint_layout_layout_params__new_context_attribute_set.borrow_args(
    2,
  )
  let held0 = c.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = attrs.as_attribute_set().as_jobject()
  args.set_obj(1, held1)
  let made = m_constraint_layout_layout_params__new_context_attribute_set.invoke_new(
    args,
  )
  m_constraint_layout_layout_params__new_context_attribute_set.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => ConstraintLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_layout_layout_params__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"<init>", b"(II)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#LayoutParams(int,%20int)>
pub fn ConstraintLayout_LayoutParams::new_int_int(
  width : Int32,
  height : Int32,
) -> ConstraintLayout_LayoutParams {
  let args = m_constraint_layout_layout_params__new_int_int.borrow_args(2)
  args.set_i32(0, width)
  args.set_i32(1, height)
  let made = m_constraint_layout_layout_params__new_int_int.invoke_new(args)
  m_constraint_layout_layout_params__new_int_int.release_args()
  match made {
    Some(obj) => ConstraintLayout_LayoutParams::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintLayout_LayoutParams::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_constraint_layout_layout_params__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"reset", b"()V",
  false,
)

///|
/// Reset the ConstraintWidget
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#reset()>
pub fn ConstraintLayout_LayoutParams::reset(
  self : ConstraintLayout_LayoutParams,
) -> Unit {
  m_constraint_layout_layout_params__reset.invoke_void_0(self.0)
}

///|
let m_constraint_layout_layout_params__resolve_layout_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"resolveLayoutDirection",
  b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#resolveLayoutDirection(int)>
pub fn ConstraintLayout_LayoutParams::resolve_layout_direction(
  self : ConstraintLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  m_constraint_layout_layout_params__resolve_layout_direction.invoke_void_i32(
    self.0,
    layout_direction,
  )
}

///|
let m_constraint_layout_layout_params__set_widget_debug_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"setWidgetDebugName",
  b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#setWidgetDebugName(java.lang.String)>
pub fn ConstraintLayout_LayoutParams::set_widget_debug_name(
  self : ConstraintLayout_LayoutParams,
  text : String,
) -> Unit {
  let args = m_constraint_layout_layout_params__set_widget_debug_name.borrow_args(
    1,
  )
  args.set_string(0, text)
  m_constraint_layout_layout_params__set_widget_debug_name.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_constraint_layout_layout_params__set_widget_debug_name.release_args()
}

///|
let m_constraint_layout_layout_params__validate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintLayout$LayoutParams", b"validate",
  b"()V", false,
)

///|
/// validate the layout
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintLayout.LayoutParams#validate()>
pub fn ConstraintLayout_LayoutParams::validate(
  self : ConstraintLayout_LayoutParams,
) -> Unit {
  m_constraint_layout_layout_params__validate.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintLayout_LayoutParams::cast(
  obj : T,
) -> ConstraintLayout_LayoutParams? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Sets the margins, in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMargins(int,%20int,%20int,%20int)>
pub fn ConstraintLayout_LayoutParams::set_margins(
  self : ConstraintLayout_LayoutParams,
  left : Int32,
  top : Int32,
  right : Int32,
  bottom : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_margins(left, top, right, bottom)
}

///|
/// Sets the relative start margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginStart(int)>
pub fn ConstraintLayout_LayoutParams::set_margin_start(
  self : ConstraintLayout_LayoutParams,
  start : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_start(start)
}

///|
/// Returns the start margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginStart()>
pub fn ConstraintLayout_LayoutParams::margin_start(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_start()
}

///|
/// Sets the relative end margin.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setMarginEnd(int)>
pub fn ConstraintLayout_LayoutParams::set_margin_end(
  self : ConstraintLayout_LayoutParams,
  end : Int32,
) -> Unit {
  self.as_view_group_margin_layout_params().set_margin_end(end)
}

///|
/// Returns the end margin in pixels.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getMarginEnd()>
pub fn ConstraintLayout_LayoutParams::margin_end(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().margin_end()
}

///|
/// Check if margins are relative.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#isMarginRelative()>
pub fn ConstraintLayout_LayoutParams::is_margin_relative(
  self : ConstraintLayout_LayoutParams,
) -> Bool {
  self.as_view_group_margin_layout_params().is_margin_relative()
}

///|
/// Set the layout direction
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#setLayoutDirection(int)>
pub fn ConstraintLayout_LayoutParams::set_layout_direction(
  self : ConstraintLayout_LayoutParams,
  layout_direction : Int32,
) -> Unit {
  self
  .as_view_group_margin_layout_params()
  .set_layout_direction(layout_direction)
}

///|
/// Retuns the layout direction.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.MarginLayoutParams#getLayoutDirection()>
pub fn ConstraintLayout_LayoutParams::layout_direction(
  self : ConstraintLayout_LayoutParams,
) -> Int32 {
  self.as_view_group_margin_layout_params().layout_direction()
}

///|
/// Extracts the layout parameters from the supplied attributes.
/// Docs: <https://developer.android.com/reference/android/view/ViewGroup.LayoutParams#setBaseAttributes(android.content.res.TypedArray,%20int,%20int)>
pub fn[T : @AndroidContentRes.IsTypedArray] ConstraintLayout_LayoutParams::set_base_attributes(
  self : ConstraintLayout_LayoutParams,
  a : T,
  width_attr : Int32,
  height_attr : Int32,
) -> Unit {
  self
  .as_view_group_layout_params()
  .set_base_attributes(a, width_attr, height_attr)
}
