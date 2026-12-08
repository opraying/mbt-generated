///|
/// Interface for a widget which knows it is being rendered inside an arc, and will draw itself accordingly.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.Widget>
/// java: androidx.wear.widget.ArcLayout$Widget
pub struct ArcLayout_Widget(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ArcLayout_Widget with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_Widget with fn from_jobject(obj) {
  ArcLayout_Widget(obj)
}

///|
pub impl @JniRuntime.JavaObject for ArcLayout_Widget with fn static_class_name() {
  Some(b"androidx/wear/widget/ArcLayout$Widget")
}

///|
pub impl Eq for ArcLayout_Widget with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ArcLayout_Widget with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ArcLayout_Widget with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ArcLayout_Widget with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ArcLayout_Widget with Eq::{equal, not_equal}

///|
pub extend ArcLayout_Widget with Hash::{hash_combine, hash}

///|
pub extend ArcLayout_Widget with Show::{output, to_string}

///|
pub impl @debug.Debug for ArcLayout_Widget with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ArcLayout_Widget",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ArcLayout_Widget with @debug.Debug::{to_repr}

///|
pub(open) trait IsArcLayout_Widget {
  fn as_arc_layout_widget(Self) -> ArcLayout_Widget
}

///|
pub impl IsArcLayout_Widget for ArcLayout_Widget with fn as_arc_layout_widget(
  self,
) {
  self
}

///|
pub extend ArcLayout_Widget with IsArcLayout_Widget::{as_arc_layout_widget}

///|
pub impl @JavaLang.IsObject for ArcLayout_Widget with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ArcLayout_Widget with @JavaLang.IsObject::{as_object}

///|
let m_arc_layout_widget__check_invalid_attribute_as_child : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$Widget", b"checkInvalidAttributeAsChild", b"()V",
  false,
)

///|
/// Check whether the widget contains invalid attributes as a child of ArcLayout, throwing a Exception if something is wrong.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.Widget#checkInvalidAttributeAsChild()>
pub fn ArcLayout_Widget::check_invalid_attribute_as_child(
  self : ArcLayout_Widget,
) -> Unit {
  m_arc_layout_widget__check_invalid_attribute_as_child.invoke_void_0(self.0)
}

///|
let m_arc_layout_widget__is_point_inside_click_area : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$Widget", b"isPointInsideClickArea", b"(FF)Z",
  false,
)

///|
/// Return true when the given point is in the clickable area of the child widget.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.Widget#isPointInsideClickArea(float,%20float)>
pub fn ArcLayout_Widget::is_point_inside_click_area(
  self : ArcLayout_Widget,
  x : Float,
  y : Float,
) -> Bool {
  let args = m_arc_layout_widget__is_point_inside_click_area.borrow_args(2)
  args.set_f32(0, x)
  args.set_f32(1, y)
  let value = m_arc_layout_widget__is_point_inside_click_area.invoke_bool(
    self.0,
    args,
  )
  m_arc_layout_widget__is_point_inside_click_area.release_args()
  value
}

///|
let m_arc_layout_widget__set_sweep_angle_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$Widget", b"setSweepAngleDegrees", b"(F)V", false,
)

///|
/// Set the sweep angle that this widget is drawn with.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.Widget#setSweepAngleDegrees(float)>
pub fn ArcLayout_Widget::set_sweep_angle_degrees(
  self : ArcLayout_Widget,
  sweep_angle_degrees : Float,
) -> Unit {
  m_arc_layout_widget__set_sweep_angle_degrees.invoke_void_f32(
    self.0,
    sweep_angle_degrees,
  )
}

///|
let m_arc_layout_widget__sweep_angle_degrees : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$Widget", b"getSweepAngleDegrees", b"()F", false,
)

///|
/// Returns the sweep angle that this widget is drawn with.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.Widget#getSweepAngleDegrees()>
pub fn ArcLayout_Widget::sweep_angle_degrees(self : ArcLayout_Widget) -> Float {
  let value = m_arc_layout_widget__sweep_angle_degrees.invoke_f32_0(self.0)
  value
}

///|
let m_arc_layout_widget__thickness : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/widget/ArcLayout$Widget", b"getThickness", b"()I", false,
)

///|
/// Returns the thickness of this widget inside the arc.
/// Docs: <https://developer.android.com/reference/androidx/wear/widget/ArcLayout.Widget#getThickness()>
pub fn ArcLayout_Widget::thickness(self : ArcLayout_Widget) -> Int32 {
  let value = m_arc_layout_widget__thickness.invoke_i32_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ArcLayout_Widget::cast(
  obj : T,
) -> ArcLayout_Widget? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.widget.ArcLayout$Widget`.
pub fn ArcLayout_Widget::implement(
  sweep_angle_degrees? : () -> Float raise?,
  thickness? : () -> Int32 raise?,
  check_invalid_attribute_as_child? : () -> Unit raise?,
  is_point_inside_click_area? : (Float, Float) -> Bool raise?,
) -> ArcLayout_Widget raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/widget/ArcLayout$Widget"],
    (__sig, __args) => {
      if __sig == "getSweepAngleDegrees()F" {
        match sweep_angle_degrees {
          None => Some(@JniRuntime.box_float((0.0 : Float)))
          Some(__cb) => Some(@JniRuntime.box_float(__cb()))
        }
      } else if __sig == "getThickness()I" {
        match thickness {
          None => Some(@JniRuntime.box_int(0))
          Some(__cb) => Some(@JniRuntime.box_int(__cb()))
        }
      } else if __sig == "checkInvalidAttributeAsChild()V" {
        match check_invalid_attribute_as_child {
          None => None
          Some(__cb) => {
            __cb()
            None
          }
        }
      } else if __sig == "isPointInsideClickArea(FF)Z" && __args.length() >= 2 {
        match is_point_inside_click_area {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_float(__args[0])
            let __a1 = @JniRuntime.unbox_float(__args[1])
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else {
        None
      }
    },
  )
  ArcLayout_Widget::from_jobject(__proxy)
}
