///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BackgroundComplicationTapFilter>
/// java: androidx.wear.watchface.BackgroundComplicationTapFilter
pub struct BackgroundComplicationTapFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BackgroundComplicationTapFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BackgroundComplicationTapFilter with fn from_jobject(
  obj,
) {
  BackgroundComplicationTapFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BackgroundComplicationTapFilter with fn static_class_name() {
  Some(b"androidx/wear/watchface/BackgroundComplicationTapFilter")
}

///|
pub impl Eq for BackgroundComplicationTapFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BackgroundComplicationTapFilter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BackgroundComplicationTapFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BackgroundComplicationTapFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BackgroundComplicationTapFilter with Eq::{equal, not_equal}

///|
pub extend BackgroundComplicationTapFilter with Hash::{hash_combine, hash}

///|
pub extend BackgroundComplicationTapFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for BackgroundComplicationTapFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BackgroundComplicationTapFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BackgroundComplicationTapFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBackgroundComplicationTapFilter {
  fn as_background_complication_tap_filter(Self) -> BackgroundComplicationTapFilter
}

///|
pub impl IsBackgroundComplicationTapFilter for BackgroundComplicationTapFilter with fn as_background_complication_tap_filter(
  self,
) {
  self
}

///|
pub extend BackgroundComplicationTapFilter with IsBackgroundComplicationTapFilter::{
  as_background_complication_tap_filter,
}

///|
pub impl IsComplicationTapFilter for BackgroundComplicationTapFilter with fn as_complication_tap_filter(
  self,
) {
  ComplicationTapFilter::from_jobject(self.0)
}

///|
pub extend BackgroundComplicationTapFilter with IsComplicationTapFilter::{
  as_complication_tap_filter,
}

///|
pub impl @JavaLang.IsObject for BackgroundComplicationTapFilter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BackgroundComplicationTapFilter with @JavaLang.IsObject::{as_object}

///|
let m_background_complication_tap_filter__hit_test_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BackgroundComplicationTapFilter", b"hitTest", b"(Landroidx/wear/watchface/ComplicationSlot;Landroid/graphics/Rect;IIZ)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BackgroundComplicationTapFilter#hitTest(androidx.wear.watchface.ComplicationSlot,%20android.graphics.Rect,%20int,%20int,%20boolean)>
pub fn[T0 : IsComplicationSlot, T1 : @AndroidGraphics.IsRect] BackgroundComplicationTapFilter::hit_test_bool(
  self : BackgroundComplicationTapFilter,
  complication_slot : T0,
  screen_bounds : T1,
  x : Int32,
  y : Int32,
  include_margins : Bool,
) -> Bool {
  let args = m_background_complication_tap_filter__hit_test_bool.borrow_args(5)
  let held0 = complication_slot.as_complication_slot().as_jobject()
  args.set_obj(0, held0)
  let held1 = screen_bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, y)
  args.set_bool(4, include_margins)
  let value = m_background_complication_tap_filter__hit_test_bool.invoke_bool(
    self.0,
    args,
  )
  m_background_complication_tap_filter__hit_test_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_background_complication_tap_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/BackgroundComplicationTapFilter", b"<init>", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/BackgroundComplicationTapFilter#BackgroundComplicationTapFilter()>
pub fn BackgroundComplicationTapFilter::new() -> BackgroundComplicationTapFilter {
  let made = m_background_complication_tap_filter__new.invoke_new_0()
  match made {
    Some(obj) => BackgroundComplicationTapFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BackgroundComplicationTapFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] BackgroundComplicationTapFilter::cast(
  obj : T,
) -> BackgroundComplicationTapFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationTapFilter#hitTest(androidx.wear.watchface.ComplicationSlot,%20android.graphics.Rect,%20int,%20int)>
pub fn[T0 : IsComplicationSlot, T1 : @AndroidGraphics.IsRect] BackgroundComplicationTapFilter::hit_test(
  self : BackgroundComplicationTapFilter,
  complication_slot : T0,
  screen_bounds : T1,
  x : Int32,
  y : Int32,
) -> Bool {
  self
  .as_complication_tap_filter()
  .hit_test(complication_slot, screen_bounds, x, y)
}
