///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout>
/// java: android.content.pm.ActivityInfo$WindowLayout
pub struct ActivityInfo_WindowLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActivityInfo_WindowLayout with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActivityInfo_WindowLayout with fn from_jobject(
  obj,
) {
  ActivityInfo_WindowLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActivityInfo_WindowLayout with fn static_class_name() {
  Some(b"android/content/pm/ActivityInfo$WindowLayout")
}

///|
pub impl Eq for ActivityInfo_WindowLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActivityInfo_WindowLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActivityInfo_WindowLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityInfo_WindowLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityInfo_WindowLayout with Eq::{equal, not_equal}

///|
pub extend ActivityInfo_WindowLayout with Hash::{hash_combine, hash}

///|
pub extend ActivityInfo_WindowLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for ActivityInfo_WindowLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActivityInfo_WindowLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityInfo_WindowLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityInfo_WindowLayout {
  fn as_activity_info_window_layout(Self) -> ActivityInfo_WindowLayout
}

///|
pub impl IsActivityInfo_WindowLayout for ActivityInfo_WindowLayout with fn as_activity_info_window_layout(
  self,
) {
  self
}

///|
pub extend ActivityInfo_WindowLayout with IsActivityInfo_WindowLayout::{
  as_activity_info_window_layout,
}

///|
pub impl @JavaLang.IsObject for ActivityInfo_WindowLayout with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityInfo_WindowLayout with @JavaLang.IsObject::{as_object}

///|
let f_activity_info_window_layout__gravity : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"gravity", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#gravity>
pub fn ActivityInfo_WindowLayout::get_gravity(
  self : ActivityInfo_WindowLayout,
) -> Int32 {
  f_activity_info_window_layout__gravity.get_i32(self.0)
}

///|
let f_activity_info_window_layout__height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"height", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#height>
pub fn ActivityInfo_WindowLayout::get_height(
  self : ActivityInfo_WindowLayout,
) -> Int32 {
  f_activity_info_window_layout__height.get_i32(self.0)
}

///|
let f_activity_info_window_layout__height_fraction : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"heightFraction", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#heightFraction>
pub fn ActivityInfo_WindowLayout::get_height_fraction(
  self : ActivityInfo_WindowLayout,
) -> Float {
  f_activity_info_window_layout__height_fraction.get_f32(self.0)
}

///|
let f_activity_info_window_layout__min_height : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"minHeight", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#minHeight>
pub fn ActivityInfo_WindowLayout::get_min_height(
  self : ActivityInfo_WindowLayout,
) -> Int32 {
  f_activity_info_window_layout__min_height.get_i32(self.0)
}

///|
let f_activity_info_window_layout__min_width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"minWidth", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#minWidth>
pub fn ActivityInfo_WindowLayout::get_min_width(
  self : ActivityInfo_WindowLayout,
) -> Int32 {
  f_activity_info_window_layout__min_width.get_i32(self.0)
}

///|
let f_activity_info_window_layout__width : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"width", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#width>
pub fn ActivityInfo_WindowLayout::get_width(
  self : ActivityInfo_WindowLayout,
) -> Int32 {
  f_activity_info_window_layout__width.get_i32(self.0)
}

///|
let f_activity_info_window_layout__width_fraction : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"widthFraction", b"F", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#widthFraction>
pub fn ActivityInfo_WindowLayout::get_width_fraction(
  self : ActivityInfo_WindowLayout,
) -> Float {
  f_activity_info_window_layout__width_fraction.get_f32(self.0)
}

///|
let m_activity_info_window_layout__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/pm/ActivityInfo$WindowLayout", b"<init>", b"(IFIFIII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/pm/ActivityInfo.WindowLayout#WindowLayout(int,%20float,%20int,%20float,%20int,%20int,%20int)>
pub fn ActivityInfo_WindowLayout::new(
  width : Int32,
  width_fraction : Float,
  height : Int32,
  height_fraction : Float,
  gravity : Int32,
  min_width : Int32,
  min_height : Int32,
) -> ActivityInfo_WindowLayout {
  let args = m_activity_info_window_layout__new.borrow_args(7)
  args.set_i32(0, width)
  args.set_f32(1, width_fraction)
  args.set_i32(2, height)
  args.set_f32(3, height_fraction)
  args.set_i32(4, gravity)
  args.set_i32(5, min_width)
  args.set_i32(6, min_height)
  let made = m_activity_info_window_layout__new.invoke_new(args)
  m_activity_info_window_layout__new.release_args()
  match made {
    Some(obj) => ActivityInfo_WindowLayout::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityInfo_WindowLayout::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ActivityInfo_WindowLayout::cast(
  obj : T,
) -> ActivityInfo_WindowLayout? {
  @JniRuntime.cast(obj.as_jobject())
}
