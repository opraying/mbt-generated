///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RoundRectComplicationTapFilter>
/// java: androidx.wear.watchface.RoundRectComplicationTapFilter
pub struct RoundRectComplicationTapFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RoundRectComplicationTapFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RoundRectComplicationTapFilter with fn from_jobject(
  obj,
) {
  RoundRectComplicationTapFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for RoundRectComplicationTapFilter with fn static_class_name() {
  Some(b"androidx/wear/watchface/RoundRectComplicationTapFilter")
}

///|
pub impl Eq for RoundRectComplicationTapFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RoundRectComplicationTapFilter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RoundRectComplicationTapFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RoundRectComplicationTapFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RoundRectComplicationTapFilter with Eq::{equal, not_equal}

///|
pub extend RoundRectComplicationTapFilter with Hash::{hash_combine, hash}

///|
pub extend RoundRectComplicationTapFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for RoundRectComplicationTapFilter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "RoundRectComplicationTapFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RoundRectComplicationTapFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsRoundRectComplicationTapFilter {
  fn as_round_rect_complication_tap_filter(Self) -> RoundRectComplicationTapFilter
}

///|
pub impl IsRoundRectComplicationTapFilter for RoundRectComplicationTapFilter with fn as_round_rect_complication_tap_filter(
  self,
) {
  self
}

///|
pub extend RoundRectComplicationTapFilter with IsRoundRectComplicationTapFilter::{
  as_round_rect_complication_tap_filter,
}

///|
pub impl IsComplicationTapFilter for RoundRectComplicationTapFilter with fn as_complication_tap_filter(
  self,
) {
  ComplicationTapFilter::from_jobject(self.0)
}

///|
pub extend RoundRectComplicationTapFilter with IsComplicationTapFilter::{
  as_complication_tap_filter,
}

///|
pub impl @JavaLang.IsObject for RoundRectComplicationTapFilter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RoundRectComplicationTapFilter with @JavaLang.IsObject::{as_object}

///|
let m_round_rect_complication_tap_filter__hit_test_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RoundRectComplicationTapFilter", b"hitTest", b"(Landroidx/wear/watchface/ComplicationSlot;Landroid/graphics/Rect;IIZ)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RoundRectComplicationTapFilter#hitTest(androidx.wear.watchface.ComplicationSlot,%20android.graphics.Rect,%20int,%20int,%20boolean)>
pub fn[T0 : IsComplicationSlot, T1 : @AndroidGraphics.IsRect] RoundRectComplicationTapFilter::hit_test_bool(
  self : RoundRectComplicationTapFilter,
  complication_slot : T0,
  screen_bounds : T1,
  x : Int32,
  y : Int32,
  include_margins : Bool,
) -> Bool {
  let args = m_round_rect_complication_tap_filter__hit_test_bool.borrow_args(5)
  let held0 = complication_slot.as_complication_slot().as_jobject()
  args.set_obj(0, held0)
  let held1 = screen_bounds.as_rect().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, x)
  args.set_i32(3, y)
  args.set_bool(4, include_margins)
  let value = m_round_rect_complication_tap_filter__hit_test_bool.invoke_bool(
    self.0,
    args,
  )
  m_round_rect_complication_tap_filter__hit_test_bool.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_round_rect_complication_tap_filter__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/RoundRectComplicationTapFilter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/RoundRectComplicationTapFilter#RoundRectComplicationTapFilter()>
pub fn RoundRectComplicationTapFilter::new() -> RoundRectComplicationTapFilter {
  let made = m_round_rect_complication_tap_filter__new.invoke_new_0()
  match made {
    Some(obj) => RoundRectComplicationTapFilter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      RoundRectComplicationTapFilter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] RoundRectComplicationTapFilter::cast(
  obj : T,
) -> RoundRectComplicationTapFilter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/ComplicationTapFilter#hitTest(androidx.wear.watchface.ComplicationSlot,%20android.graphics.Rect,%20int,%20int)>
pub fn[T0 : IsComplicationSlot, T1 : @AndroidGraphics.IsRect] RoundRectComplicationTapFilter::hit_test(
  self : RoundRectComplicationTapFilter,
  complication_slot : T0,
  screen_bounds : T1,
  x : Int32,
  y : Int32,
) -> Bool {
  self
  .as_complication_tap_filter()
  .hit_test(complication_slot, screen_bounds, x, y)
}
