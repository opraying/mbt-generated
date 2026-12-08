///|
/// Strategy for determining whether a text segment is inside a rectangle area.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.TextInclusionStrategy>
/// java: android.text.Layout$TextInclusionStrategy
pub struct Layout_TextInclusionStrategy(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Layout_TextInclusionStrategy with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Layout_TextInclusionStrategy with fn from_jobject(
  obj,
) {
  Layout_TextInclusionStrategy(obj)
}

///|
pub impl @JniRuntime.JavaObject for Layout_TextInclusionStrategy with fn static_class_name() {
  Some(b"android/text/Layout$TextInclusionStrategy")
}

///|
pub impl Eq for Layout_TextInclusionStrategy with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Layout_TextInclusionStrategy with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Layout_TextInclusionStrategy with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Layout_TextInclusionStrategy with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Layout_TextInclusionStrategy with Eq::{equal, not_equal}

///|
pub extend Layout_TextInclusionStrategy with Hash::{hash_combine, hash}

///|
pub extend Layout_TextInclusionStrategy with Show::{output, to_string}

///|
pub impl @debug.Debug for Layout_TextInclusionStrategy with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Layout_TextInclusionStrategy",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Layout_TextInclusionStrategy with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayout_TextInclusionStrategy {
  fn as_layout_text_inclusion_strategy(Self) -> Layout_TextInclusionStrategy
}

///|
pub impl IsLayout_TextInclusionStrategy for Layout_TextInclusionStrategy with fn as_layout_text_inclusion_strategy(
  self,
) {
  self
}

///|
pub extend Layout_TextInclusionStrategy with IsLayout_TextInclusionStrategy::{
  as_layout_text_inclusion_strategy,
}

///|
pub impl @JavaLang.IsObject for Layout_TextInclusionStrategy with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Layout_TextInclusionStrategy with @JavaLang.IsObject::{as_object}

///|
let m_layout_text_inclusion_strategy__is_segment_inside : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/text/Layout$TextInclusionStrategy", b"isSegmentInside", b"(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z",
  false,
)

///|
/// Returns true if this `TextInclusionStrategy` considers the segment with bounds `segmentBounds` to be inside `area`.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/text/Layout.TextInclusionStrategy#isSegmentInside(android.graphics.RectF,%20android.graphics.RectF)>
pub fn[T0 : @AndroidGraphics.IsRectF, T1 : @AndroidGraphics.IsRectF] Layout_TextInclusionStrategy::is_segment_inside(
  self : Layout_TextInclusionStrategy,
  segment_bounds : T0,
  area : T1,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_layout_text_inclusion_strategy__is_segment_inside.borrow_args(2)
  let held0 = segment_bounds.as_rect_f().as_jobject()
  args.set_obj(0, held0)
  let held1 = area.as_rect_f().as_jobject()
  args.set_obj(1, held1)
  let value = m_layout_text_inclusion_strategy__is_segment_inside.invoke_bool(
    self.0,
    args,
  )
  m_layout_text_inclusion_strategy__is_segment_inside.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn Layout_TextInclusionStrategy::is_segment_inside_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] Layout_TextInclusionStrategy::cast(
  obj : T,
) -> Layout_TextInclusionStrategy? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.text.Layout$TextInclusionStrategy.isSegmentInside`.
pub fn Layout_TextInclusionStrategy::implement(
  is_segment_inside : (@AndroidGraphics.RectF, @AndroidGraphics.RectF) -> Bool raise?,
) -> Layout_TextInclusionStrategy raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/text/Layout$TextInclusionStrategy"],
    (__sig, __args) => {
      if __sig ==
        "isSegmentInside(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z" &&
        __args.length() >= 2 {
        let __a0 : @AndroidGraphics.RectF = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
        }
        let __a1 : @AndroidGraphics.RectF = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @AndroidGraphics.RectF::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @AndroidGraphics.RectF::from_jobject(obj)
        }
        Some(@JniRuntime.box_bool(is_segment_inside(__a0, __a1)))
      } else {
        None
      }
    },
  )
  Layout_TextInclusionStrategy::from_jobject(__proxy)
}
