///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationTapFilter>
/// java: androidx.wear.watchface.ComplicationTapFilter
pub struct ComplicationTapFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationTapFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationTapFilter with fn from_jobject(
  obj,
) {
  ComplicationTapFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationTapFilter with fn static_class_name() {
  Some(b"androidx/wear/watchface/ComplicationTapFilter")
}

///|
pub impl Eq for ComplicationTapFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationTapFilter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationTapFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationTapFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationTapFilter with Eq::{equal, not_equal}

///|
pub extend ComplicationTapFilter with Hash::{hash_combine, hash}

///|
pub extend ComplicationTapFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationTapFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationTapFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationTapFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationTapFilter {
  fn as_complication_tap_filter(Self) -> ComplicationTapFilter
}

///|
pub impl IsComplicationTapFilter for ComplicationTapFilter with fn as_complication_tap_filter(
  self,
) {
  self
}

///|
pub extend ComplicationTapFilter with IsComplicationTapFilter::{
  as_complication_tap_filter,
}

///|
pub impl @JavaLang.IsObject for ComplicationTapFilter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationTapFilter with @JavaLang.IsObject::{as_object}

///|
let m_complication_tap_filter__hit_test : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationTapFilter", b"hitTest", b"(Landroidx/wear/watchface/ComplicationSlot;Landroid/graphics/Rect;II)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationTapFilter#hitTest(androidx.wear.watchface.ComplicationSlot,%20android.graphics.Rect,%20int,%20int)>
pub fn[T0 : IsComplicationSlot, T1 : @AndroidGraphics.IsRect] ComplicationTapFilter::hit_test(
  self : ComplicationTapFilter,
  complication_slot : T0,
  screen_bounds : T1,
  x : Int32,
  y : Int32,
) -> Bool {
  let args = m_complication_tap_filter__hit_test.borrow_args(4)
  let held0 = complication_slot.as_complication_slot().as_jobject()
  args.set_obj(0, held0)
  let held1 = screen_bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, y)
  let value = m_complication_tap_filter__hit_test.invoke_bool(self.0, args)
  m_complication_tap_filter__hit_test.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_complication_tap_filter__hit_test_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/ComplicationTapFilter", b"hitTest", b"(Landroidx/wear/watchface/ComplicationSlot;Landroid/graphics/Rect;IIZ)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationTapFilter#hitTest(androidx.wear.watchface.ComplicationSlot,%20android.graphics.Rect,%20int,%20int,%20boolean)>
pub fn[T0 : IsComplicationSlot, T1 : @AndroidGraphics.IsRect] ComplicationTapFilter::hit_test_bool(
  self : ComplicationTapFilter,
  complication_slot : T0,
  screen_bounds : T1,
  x : Int32,
  y : Int32,
  include_margins : Bool,
) -> Bool {
  let args = m_complication_tap_filter__hit_test_bool.borrow_args(5)
  let held0 = complication_slot.as_complication_slot().as_jobject()
  args.set_obj(0, held0)
  let held1 = screen_bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, y)
  args.set_bool(4, include_margins)
  let value = m_complication_tap_filter__hit_test_bool.invoke_bool(self.0, args)
  m_complication_tap_filter__hit_test_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationTapFilter::cast(
  obj : T,
) -> ComplicationTapFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
