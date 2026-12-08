///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout>
/// java: androidx.constraintlayout.widget.ConstraintSet$Layout
pub struct ConstraintSet_Layout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Layout with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Layout with fn from_jobject(
  obj,
) {
  ConstraintSet_Layout(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConstraintSet_Layout with fn static_class_name() {
  Some(b"androidx/constraintlayout/widget/ConstraintSet$Layout")
}

///|
pub impl Eq for ConstraintSet_Layout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConstraintSet_Layout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConstraintSet_Layout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConstraintSet_Layout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConstraintSet_Layout with Eq::{equal, not_equal}

///|
pub extend ConstraintSet_Layout with Hash::{hash_combine, hash}

///|
pub extend ConstraintSet_Layout with Show::{output, to_string}

///|
pub impl @debug.Debug for ConstraintSet_Layout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ConstraintSet_Layout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConstraintSet_Layout with @debug.Debug::{to_repr}

///|
pub(open) trait IsConstraintSet_Layout {
  fn as_constraint_set_layout(Self) -> ConstraintSet_Layout
}

///|
pub impl IsConstraintSet_Layout for ConstraintSet_Layout with fn as_constraint_set_layout(
  self,
) {
  self
}

///|
pub extend ConstraintSet_Layout with IsConstraintSet_Layout::{
  as_constraint_set_layout,
}

///|
pub impl @JavaLang.IsObject for ConstraintSet_Layout with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConstraintSet_Layout with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#UNSET>
pub const ConstraintSet_Layout_UNSET : Int32 = -1

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#UNSET_GONE_MARGIN>
pub const ConstraintSet_Layout_UNSET_GONE_MARGIN : Int32 = -2147483648

///|
let f_constraint_set_layout__baseline_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"baselineMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#baselineMargin>
pub fn ConstraintSet_Layout::get_baseline_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__baseline_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_baseline_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__baseline_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__baseline_to_baseline : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"baselineToBaseline",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#baselineToBaseline>
pub fn ConstraintSet_Layout::get_baseline_to_baseline(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__baseline_to_baseline.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_baseline_to_baseline(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__baseline_to_baseline.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__baseline_to_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"baselineToBottom",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#baselineToBottom>
pub fn ConstraintSet_Layout::get_baseline_to_bottom(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__baseline_to_bottom.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_baseline_to_bottom(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__baseline_to_bottom.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__baseline_to_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"baselineToTop", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#baselineToTop>
pub fn ConstraintSet_Layout::get_baseline_to_top(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__baseline_to_top.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_baseline_to_top(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__baseline_to_top.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__bottom_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"bottomMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#bottomMargin>
pub fn ConstraintSet_Layout::get_bottom_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__bottom_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_bottom_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__bottom_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__bottom_to_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"bottomToBottom", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#bottomToBottom>
pub fn ConstraintSet_Layout::get_bottom_to_bottom(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__bottom_to_bottom.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_bottom_to_bottom(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__bottom_to_bottom.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__bottom_to_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"bottomToTop", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#bottomToTop>
pub fn ConstraintSet_Layout::get_bottom_to_top(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__bottom_to_top.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_bottom_to_top(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__bottom_to_top.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__circle_angle : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"circleAngle", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#circleAngle>
pub fn ConstraintSet_Layout::get_circle_angle(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__circle_angle.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_circle_angle(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__circle_angle.set_f32(self.0, value)
}

///|
let f_constraint_set_layout__circle_constraint : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"circleConstraint",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#circleConstraint>
pub fn ConstraintSet_Layout::get_circle_constraint(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__circle_constraint.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_circle_constraint(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__circle_constraint.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__circle_radius : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"circleRadius", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#circleRadius>
pub fn ConstraintSet_Layout::get_circle_radius(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__circle_radius.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_circle_radius(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__circle_radius.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__constrained_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"constrainedHeight",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#constrainedHeight>
pub fn ConstraintSet_Layout::get_constrained_height(
  self : ConstraintSet_Layout,
) -> Bool {
  f_constraint_set_layout__constrained_height.get_bool(self.0)
}

///|
pub fn ConstraintSet_Layout::set_constrained_height(
  self : ConstraintSet_Layout,
  value : Bool,
) -> Unit {
  f_constraint_set_layout__constrained_height.set_bool(self.0, value)
}

///|
let f_constraint_set_layout__constrained_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"constrainedWidth",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#constrainedWidth>
pub fn ConstraintSet_Layout::get_constrained_width(
  self : ConstraintSet_Layout,
) -> Bool {
  f_constraint_set_layout__constrained_width.get_bool(self.0)
}

///|
pub fn ConstraintSet_Layout::set_constrained_width(
  self : ConstraintSet_Layout,
  value : Bool,
) -> Unit {
  f_constraint_set_layout__constrained_width.set_bool(self.0, value)
}

///|
let f_constraint_set_layout__dimension_ratio : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"dimensionRatio", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#dimensionRatio>
pub fn ConstraintSet_Layout::get_dimension_ratio(
  self : ConstraintSet_Layout,
) -> String? {
  match f_constraint_set_layout__dimension_ratio.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ConstraintSet_Layout::set_dimension_ratio(
  self : ConstraintSet_Layout,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_set_layout__dimension_ratio.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_constraint_set_layout__editor_absolute_x : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"editorAbsoluteX", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#editorAbsoluteX>
pub fn ConstraintSet_Layout::get_editor_absolute_x(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__editor_absolute_x.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_editor_absolute_x(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__editor_absolute_x.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__editor_absolute_y : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"editorAbsoluteY", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#editorAbsoluteY>
pub fn ConstraintSet_Layout::get_editor_absolute_y(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__editor_absolute_y.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_editor_absolute_y(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__editor_absolute_y.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__end_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"endMargin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#endMargin>
pub fn ConstraintSet_Layout::get_end_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__end_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_end_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__end_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__end_to_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"endToEnd", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#endToEnd>
pub fn ConstraintSet_Layout::get_end_to_end(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__end_to_end.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_end_to_end(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__end_to_end.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__end_to_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"endToStart", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#endToStart>
pub fn ConstraintSet_Layout::get_end_to_start(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__end_to_start.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_end_to_start(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__end_to_start.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__gone_baseline_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"goneBaselineMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#goneBaselineMargin>
pub fn ConstraintSet_Layout::get_gone_baseline_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__gone_baseline_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_gone_baseline_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__gone_baseline_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__gone_bottom_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"goneBottomMargin",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#goneBottomMargin>
pub fn ConstraintSet_Layout::get_gone_bottom_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__gone_bottom_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_gone_bottom_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__gone_bottom_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__gone_end_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"goneEndMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#goneEndMargin>
pub fn ConstraintSet_Layout::get_gone_end_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__gone_end_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_gone_end_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__gone_end_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__gone_left_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"goneLeftMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#goneLeftMargin>
pub fn ConstraintSet_Layout::get_gone_left_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__gone_left_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_gone_left_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__gone_left_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__gone_right_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"goneRightMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#goneRightMargin>
pub fn ConstraintSet_Layout::get_gone_right_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__gone_right_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_gone_right_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__gone_right_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__gone_start_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"goneStartMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#goneStartMargin>
pub fn ConstraintSet_Layout::get_gone_start_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__gone_start_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_gone_start_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__gone_start_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__gone_top_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"goneTopMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#goneTopMargin>
pub fn ConstraintSet_Layout::get_gone_top_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__gone_top_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_gone_top_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__gone_top_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__guide_begin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"guideBegin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#guideBegin>
pub fn ConstraintSet_Layout::get_guide_begin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__guide_begin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_guide_begin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__guide_begin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__guide_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"guideEnd", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#guideEnd>
pub fn ConstraintSet_Layout::get_guide_end(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__guide_end.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_guide_end(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__guide_end.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__guide_percent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"guidePercent", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#guidePercent>
pub fn ConstraintSet_Layout::get_guide_percent(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__guide_percent.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_guide_percent(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__guide_percent.set_f32(self.0, value)
}

///|
let f_constraint_set_layout__guideline_use_rtl : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"guidelineUseRtl", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#guidelineUseRtl>
pub fn ConstraintSet_Layout::get_guideline_use_rtl(
  self : ConstraintSet_Layout,
) -> Bool {
  f_constraint_set_layout__guideline_use_rtl.get_bool(self.0)
}

///|
pub fn ConstraintSet_Layout::set_guideline_use_rtl(
  self : ConstraintSet_Layout,
  value : Bool,
) -> Unit {
  f_constraint_set_layout__guideline_use_rtl.set_bool(self.0, value)
}

///|
let f_constraint_set_layout__height_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"heightDefault", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#heightDefault>
pub fn ConstraintSet_Layout::get_height_default(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__height_default.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_height_default(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__height_default.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__height_max : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"heightMax", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#heightMax>
pub fn ConstraintSet_Layout::get_height_max(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__height_max.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_height_max(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__height_max.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__height_min : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"heightMin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#heightMin>
pub fn ConstraintSet_Layout::get_height_min(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__height_min.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_height_min(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__height_min.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__height_percent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"heightPercent", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#heightPercent>
pub fn ConstraintSet_Layout::get_height_percent(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__height_percent.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_height_percent(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__height_percent.set_f32(self.0, value)
}

///|
let f_constraint_set_layout__horizontal_bias : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"horizontalBias", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#horizontalBias>
pub fn ConstraintSet_Layout::get_horizontal_bias(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__horizontal_bias.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_horizontal_bias(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__horizontal_bias.set_f32(self.0, value)
}

///|
let f_constraint_set_layout__horizontal_chain_style : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"horizontalChainStyle",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#horizontalChainStyle>
pub fn ConstraintSet_Layout::get_horizontal_chain_style(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__horizontal_chain_style.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_horizontal_chain_style(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__horizontal_chain_style.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__horizontal_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"horizontalWeight",
  b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#horizontalWeight>
pub fn ConstraintSet_Layout::get_horizontal_weight(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__horizontal_weight.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_horizontal_weight(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__horizontal_weight.set_f32(self.0, value)
}

///|
let f_constraint_set_layout__left_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"leftMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#leftMargin>
pub fn ConstraintSet_Layout::get_left_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__left_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_left_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__left_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__left_to_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"leftToLeft", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#leftToLeft>
pub fn ConstraintSet_Layout::get_left_to_left(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__left_to_left.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_left_to_left(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__left_to_left.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__left_to_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"leftToRight", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#leftToRight>
pub fn ConstraintSet_Layout::get_left_to_right(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__left_to_right.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_left_to_right(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__left_to_right.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__m_apply : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mApply", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mApply>
pub fn ConstraintSet_Layout::get_m_apply(self : ConstraintSet_Layout) -> Bool {
  f_constraint_set_layout__m_apply.get_bool(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_apply(
  self : ConstraintSet_Layout,
  value : Bool,
) -> Unit {
  f_constraint_set_layout__m_apply.set_bool(self.0, value)
}

///|
let f_constraint_set_layout__m_barrier_allows_gone_widgets : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mBarrierAllowsGoneWidgets",
  b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mBarrierAllowsGoneWidgets>
pub fn ConstraintSet_Layout::get_m_barrier_allows_gone_widgets(
  self : ConstraintSet_Layout,
) -> Bool {
  f_constraint_set_layout__m_barrier_allows_gone_widgets.get_bool(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_barrier_allows_gone_widgets(
  self : ConstraintSet_Layout,
  value : Bool,
) -> Unit {
  f_constraint_set_layout__m_barrier_allows_gone_widgets.set_bool(self.0, value)
}

///|
let f_constraint_set_layout__m_barrier_direction : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mBarrierDirection",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mBarrierDirection>
pub fn ConstraintSet_Layout::get_m_barrier_direction(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__m_barrier_direction.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_barrier_direction(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__m_barrier_direction.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__m_barrier_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mBarrierMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mBarrierMargin>
pub fn ConstraintSet_Layout::get_m_barrier_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__m_barrier_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_barrier_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__m_barrier_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__m_constraint_tag : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mConstraintTag", b"Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mConstraintTag>
pub fn ConstraintSet_Layout::get_m_constraint_tag(
  self : ConstraintSet_Layout,
) -> String? {
  match f_constraint_set_layout__m_constraint_tag.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ConstraintSet_Layout::set_m_constraint_tag(
  self : ConstraintSet_Layout,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_set_layout__m_constraint_tag.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_constraint_set_layout__m_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mHeight", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mHeight>
pub fn ConstraintSet_Layout::get_m_height(self : ConstraintSet_Layout) -> Int32 {
  f_constraint_set_layout__m_height.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_height(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__m_height.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__m_helper_type : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mHelperType", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mHelperType>
pub fn ConstraintSet_Layout::get_m_helper_type(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__m_helper_type.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_helper_type(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__m_helper_type.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__m_is_guideline : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mIsGuideline", b"Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mIsGuideline>
pub fn ConstraintSet_Layout::get_m_is_guideline(
  self : ConstraintSet_Layout,
) -> Bool {
  f_constraint_set_layout__m_is_guideline.get_bool(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_is_guideline(
  self : ConstraintSet_Layout,
  value : Bool,
) -> Unit {
  f_constraint_set_layout__m_is_guideline.set_bool(self.0, value)
}

///|
let f_constraint_set_layout__m_override : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mOverride", b"Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mOverride>
pub fn ConstraintSet_Layout::get_m_override(
  self : ConstraintSet_Layout,
) -> Bool {
  f_constraint_set_layout__m_override.get_bool(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_override(
  self : ConstraintSet_Layout,
  value : Bool,
) -> Unit {
  f_constraint_set_layout__m_override.set_bool(self.0, value)
}

///|
let f_constraint_set_layout__m_reference_id_string : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mReferenceIdString",
  b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mReferenceIdString>
pub fn ConstraintSet_Layout::get_m_reference_id_string(
  self : ConstraintSet_Layout,
) -> String? {
  match f_constraint_set_layout__m_reference_id_string.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn ConstraintSet_Layout::set_m_reference_id_string(
  self : ConstraintSet_Layout,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_constraint_set_layout__m_reference_id_string.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_constraint_set_layout__m_reference_ids : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mReferenceIds", b"[I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mReferenceIds>
pub fn ConstraintSet_Layout::get_m_reference_ids(
  self : ConstraintSet_Layout,
) -> @JniRuntime.JIntArray? {
  match f_constraint_set_layout__m_reference_ids.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
pub fn ConstraintSet_Layout::set_m_reference_ids(
  self : ConstraintSet_Layout,
  value : @JniRuntime.JIntArray,
) -> Unit {
  f_constraint_set_layout__m_reference_ids.set_obj(
    self.0,
    Some(value.as_jobject()),
  )
}

///|
let f_constraint_set_layout__m_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mWidth", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mWidth>
pub fn ConstraintSet_Layout::get_m_width(self : ConstraintSet_Layout) -> Int32 {
  f_constraint_set_layout__m_width.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_width(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__m_width.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__m_wrap_behavior : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"mWrapBehavior", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#mWrapBehavior>
pub fn ConstraintSet_Layout::get_m_wrap_behavior(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__m_wrap_behavior.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_m_wrap_behavior(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__m_wrap_behavior.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__orientation : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"orientation", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#orientation>
pub fn ConstraintSet_Layout::get_orientation(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__orientation.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_orientation(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__orientation.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__right_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"rightMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#rightMargin>
pub fn ConstraintSet_Layout::get_right_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__right_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_right_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__right_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__right_to_left : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"rightToLeft", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#rightToLeft>
pub fn ConstraintSet_Layout::get_right_to_left(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__right_to_left.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_right_to_left(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__right_to_left.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__right_to_right : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"rightToRight", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#rightToRight>
pub fn ConstraintSet_Layout::get_right_to_right(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__right_to_right.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_right_to_right(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__right_to_right.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__start_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"startMargin", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#startMargin>
pub fn ConstraintSet_Layout::get_start_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__start_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_start_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__start_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__start_to_end : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"startToEnd", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#startToEnd>
pub fn ConstraintSet_Layout::get_start_to_end(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__start_to_end.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_start_to_end(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__start_to_end.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__start_to_start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"startToStart", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#startToStart>
pub fn ConstraintSet_Layout::get_start_to_start(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__start_to_start.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_start_to_start(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__start_to_start.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__top_margin : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"topMargin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#topMargin>
pub fn ConstraintSet_Layout::get_top_margin(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__top_margin.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_top_margin(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__top_margin.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__top_to_bottom : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"topToBottom", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#topToBottom>
pub fn ConstraintSet_Layout::get_top_to_bottom(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__top_to_bottom.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_top_to_bottom(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__top_to_bottom.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__top_to_top : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"topToTop", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#topToTop>
pub fn ConstraintSet_Layout::get_top_to_top(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__top_to_top.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_top_to_top(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__top_to_top.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__vertical_bias : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"verticalBias", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#verticalBias>
pub fn ConstraintSet_Layout::get_vertical_bias(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__vertical_bias.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_vertical_bias(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__vertical_bias.set_f32(self.0, value)
}

///|
let f_constraint_set_layout__vertical_chain_style : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"verticalChainStyle",
  b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#verticalChainStyle>
pub fn ConstraintSet_Layout::get_vertical_chain_style(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__vertical_chain_style.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_vertical_chain_style(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__vertical_chain_style.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__vertical_weight : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"verticalWeight", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#verticalWeight>
pub fn ConstraintSet_Layout::get_vertical_weight(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__vertical_weight.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_vertical_weight(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__vertical_weight.set_f32(self.0, value)
}

///|
let f_constraint_set_layout__width_default : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"widthDefault", b"I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#widthDefault>
pub fn ConstraintSet_Layout::get_width_default(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__width_default.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_width_default(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__width_default.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__width_max : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"widthMax", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#widthMax>
pub fn ConstraintSet_Layout::get_width_max(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__width_max.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_width_max(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__width_max.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__width_min : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"widthMin", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#widthMin>
pub fn ConstraintSet_Layout::get_width_min(
  self : ConstraintSet_Layout,
) -> Int32 {
  f_constraint_set_layout__width_min.get_i32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_width_min(
  self : ConstraintSet_Layout,
  value : Int32,
) -> Unit {
  f_constraint_set_layout__width_min.set_i32(self.0, value)
}

///|
let f_constraint_set_layout__width_percent : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"widthPercent", b"F",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#widthPercent>
pub fn ConstraintSet_Layout::get_width_percent(
  self : ConstraintSet_Layout,
) -> Float {
  f_constraint_set_layout__width_percent.get_f32(self.0)
}

///|
pub fn ConstraintSet_Layout::set_width_percent(
  self : ConstraintSet_Layout,
  value : Float,
) -> Unit {
  f_constraint_set_layout__width_percent.set_f32(self.0, value)
}

///|
let m_constraint_set_layout__copy_from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"copyFrom", b"(Landroidx/constraintlayout/widget/ConstraintSet$Layout;)V",
  false,
)

///|
/// Copy from Layout
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#copyFrom(androidx.constraintlayout.widget.ConstraintSet.Layout)>
pub fn[T : IsConstraintSet_Layout] ConstraintSet_Layout::copy_from(
  self : ConstraintSet_Layout,
  src : T,
) -> Unit {
  m_constraint_set_layout__copy_from.invoke_void_obj(
    self.0,
    src.as_constraint_set_layout().as_jobject(),
  )
}

///|
let m_constraint_set_layout__dump : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"dump", b"(Landroidx/constraintlayout/motion/widget/MotionScene;Ljava/lang/StringBuilder;)V",
  false,
)

///|
/// Print the content to a string
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#dump(androidx.constraintlayout.motion.widget.MotionScene,%20java.lang.StringBuilder)>
pub fn[
  T0 : @AndroidxConstraintlayoutMotionWidget.IsMotionScene,
  T1 : @JavaLang.IsStringBuilder,
] ConstraintSet_Layout::dump(
  self : ConstraintSet_Layout,
  scene : T0,
  string_builder : T1,
) -> Unit {
  m_constraint_set_layout__dump.invoke_void_obj_obj(
    self.0,
    scene.as_motion_scene().as_jobject(),
    string_builder.as_string_builder().as_jobject(),
  )
}

///|
let m_constraint_set_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/constraintlayout/widget/ConstraintSet$Layout", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/constraintlayout/widget/ConstraintSet.Layout#Layout()>
pub fn ConstraintSet_Layout::new() -> ConstraintSet_Layout {
  let made = m_constraint_set_layout__new.invoke_new_0()
  match made {
    Some(obj) => ConstraintSet_Layout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ConstraintSet_Layout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ConstraintSet_Layout::cast(
  obj : T,
) -> ConstraintSet_Layout? {
  @JniRuntime.cast(obj.as_jobject())
}
