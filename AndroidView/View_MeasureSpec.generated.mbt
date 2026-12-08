///|
/// A MeasureSpec encapsulates the layout requirements passed from parent to child.
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec>
/// java: android.view.View$MeasureSpec
pub struct View_MeasureSpec(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for View_MeasureSpec with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for View_MeasureSpec with fn from_jobject(obj) {
  View_MeasureSpec(obj)
}

///|
pub impl @JniRuntime.JavaObject for View_MeasureSpec with fn static_class_name() {
  Some(b"android/view/View$MeasureSpec")
}

///|
pub impl Eq for View_MeasureSpec with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for View_MeasureSpec with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for View_MeasureSpec with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend View_MeasureSpec with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend View_MeasureSpec with Eq::{equal, not_equal}

///|
pub extend View_MeasureSpec with Hash::{hash_combine, hash}

///|
pub extend View_MeasureSpec with Show::{output, to_string}

///|
pub impl @debug.Debug for View_MeasureSpec with fn to_repr(self) {
  @debug.Repr::opaque_(
    "View_MeasureSpec",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend View_MeasureSpec with @debug.Debug::{to_repr}

///|
pub(open) trait IsView_MeasureSpec {
  fn as_view_measure_spec(Self) -> View_MeasureSpec
}

///|
pub impl IsView_MeasureSpec for View_MeasureSpec with fn as_view_measure_spec(
  self,
) {
  self
}

///|
pub extend View_MeasureSpec with IsView_MeasureSpec::{as_view_measure_spec}

///|
pub impl @JavaLang.IsObject for View_MeasureSpec with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend View_MeasureSpec with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#AT_MOST>
pub const View_MeasureSpec_AT_MOST : Int32 = -2147483648

///|
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#EXACTLY>
pub const View_MeasureSpec_EXACTLY : Int32 = 1073741824

///|
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#UNSPECIFIED>
pub const View_MeasureSpec_UNSPECIFIED : Int32 = 0

///|
let m_view_measure_spec__get_mode : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$MeasureSpec", b"getMode", b"(I)I", true,
)

///|
/// Extracts the mode from the supplied measure specification.
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#getMode(int)>
pub fn View_MeasureSpec::get_mode(measure_spec : Int32) -> Int32 {
  let args = m_view_measure_spec__get_mode.borrow_args(1)
  args.set_i32(0, measure_spec)
  let value = m_view_measure_spec__get_mode.invoke_static_i32(args)
  m_view_measure_spec__get_mode.release_args()
  value
}

///|
let m_view_measure_spec__get_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$MeasureSpec", b"getSize", b"(I)I", true,
)

///|
/// Extracts the size from the supplied measure specification.
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#getSize(int)>
pub fn View_MeasureSpec::get_size(measure_spec : Int32) -> Int32 {
  let args = m_view_measure_spec__get_size.borrow_args(1)
  args.set_i32(0, measure_spec)
  let value = m_view_measure_spec__get_size.invoke_static_i32(args)
  m_view_measure_spec__get_size.release_args()
  value
}

///|
let m_view_measure_spec__make_measure_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$MeasureSpec", b"makeMeasureSpec", b"(II)I", true,
)

///|
/// Creates a measure specification based on the supplied size and mode.
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#makeMeasureSpec(int,%20int)>
pub fn View_MeasureSpec::make_measure_spec(size : Int32, mode : Int32) -> Int32 {
  let args = m_view_measure_spec__make_measure_spec.borrow_args(2)
  args.set_i32(0, size)
  args.set_i32(1, mode)
  let value = m_view_measure_spec__make_measure_spec.invoke_static_i32(args)
  m_view_measure_spec__make_measure_spec.release_args()
  value
}

///|
let m_view_measure_spec__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$MeasureSpec", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#MeasureSpec()>
pub fn View_MeasureSpec::new() -> View_MeasureSpec {
  let made = m_view_measure_spec__new.invoke_new_0()
  match made {
    Some(obj) => View_MeasureSpec::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      View_MeasureSpec::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_view_measure_spec__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/View$MeasureSpec", b"toString", b"(I)Ljava/lang/String;", true,
)

///|
/// Returns a String representation of the specified measure specification.
/// Docs: <https://developer.android.com/reference/android/view/View.MeasureSpec#toString(int)>
pub fn View_MeasureSpec::to_string_(measure_spec : Int32) -> String? {
  let value = m_view_measure_spec__to_string_.invoke_static_string_i32(
    measure_spec,
  )
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] View_MeasureSpec::cast(
  obj : T,
) -> View_MeasureSpec? {
  @JniRuntime.cast(obj.as_jobject())
}
