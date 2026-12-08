///|
/// Builders for composable layout elements that can be combined together to create renderable UI layouts.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders>
/// java: androidx.wear.tiles.LayoutElementBuilders
pub struct LayoutElementBuilders(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders with fn from_jobject(
  obj,
) {
  LayoutElementBuilders(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders with fn static_class_name() {
  Some(b"androidx/wear/tiles/LayoutElementBuilders")
}

///|
pub impl Eq for LayoutElementBuilders with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders {
  fn as_layout_element_builders(Self) -> LayoutElementBuilders
}

///|
pub impl IsLayoutElementBuilders for LayoutElementBuilders with fn as_layout_element_builders(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders with IsLayoutElementBuilders::{
  as_layout_element_builders,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#ARC_ANCHOR_CENTER>
pub const LayoutElementBuilders_ARC_ANCHOR_CENTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#ARC_ANCHOR_END>
pub const LayoutElementBuilders_ARC_ANCHOR_END : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#ARC_ANCHOR_START>
pub const LayoutElementBuilders_ARC_ANCHOR_START : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#ARC_ANCHOR_UNDEFINED>
pub const LayoutElementBuilders_ARC_ANCHOR_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#CONTENT_SCALE_MODE_CROP>
pub const LayoutElementBuilders_CONTENT_SCALE_MODE_CROP : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#CONTENT_SCALE_MODE_FILL_BOUNDS>
pub const LayoutElementBuilders_CONTENT_SCALE_MODE_FILL_BOUNDS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#CONTENT_SCALE_MODE_FIT>
pub const LayoutElementBuilders_CONTENT_SCALE_MODE_FIT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#CONTENT_SCALE_MODE_UNDEFINED>
pub const LayoutElementBuilders_CONTENT_SCALE_MODE_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#FONT_VARIANT_BODY>
pub const LayoutElementBuilders_FONT_VARIANT_BODY : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#FONT_VARIANT_TITLE>
pub const LayoutElementBuilders_FONT_VARIANT_TITLE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#FONT_VARIANT_UNDEFINED>
pub const LayoutElementBuilders_FONT_VARIANT_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#FONT_WEIGHT_BOLD>
pub const LayoutElementBuilders_FONT_WEIGHT_BOLD : Int32 = 700

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#FONT_WEIGHT_MEDIUM>
pub const LayoutElementBuilders_FONT_WEIGHT_MEDIUM : Int32 = 500

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#FONT_WEIGHT_NORMAL>
pub const LayoutElementBuilders_FONT_WEIGHT_NORMAL : Int32 = 400

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#FONT_WEIGHT_UNDEFINED>
pub const LayoutElementBuilders_FONT_WEIGHT_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#HORIZONTAL_ALIGN_CENTER>
pub const LayoutElementBuilders_HORIZONTAL_ALIGN_CENTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#HORIZONTAL_ALIGN_END>
pub const LayoutElementBuilders_HORIZONTAL_ALIGN_END : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#HORIZONTAL_ALIGN_LEFT>
pub const LayoutElementBuilders_HORIZONTAL_ALIGN_LEFT : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#HORIZONTAL_ALIGN_RIGHT>
pub const LayoutElementBuilders_HORIZONTAL_ALIGN_RIGHT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#HORIZONTAL_ALIGN_START>
pub const LayoutElementBuilders_HORIZONTAL_ALIGN_START : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#HORIZONTAL_ALIGN_UNDEFINED>
pub const LayoutElementBuilders_HORIZONTAL_ALIGN_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#SPAN_VERTICAL_ALIGN_BOTTOM>
pub const LayoutElementBuilders_SPAN_VERTICAL_ALIGN_BOTTOM : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#SPAN_VERTICAL_ALIGN_TEXT_BASELINE>
pub const LayoutElementBuilders_SPAN_VERTICAL_ALIGN_TEXT_BASELINE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#SPAN_VERTICAL_ALIGN_UNDEFINED>
pub const LayoutElementBuilders_SPAN_VERTICAL_ALIGN_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#TEXT_ALIGN_CENTER>
pub const LayoutElementBuilders_TEXT_ALIGN_CENTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#TEXT_ALIGN_END>
pub const LayoutElementBuilders_TEXT_ALIGN_END : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#TEXT_ALIGN_START>
pub const LayoutElementBuilders_TEXT_ALIGN_START : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#TEXT_ALIGN_UNDEFINED>
pub const LayoutElementBuilders_TEXT_ALIGN_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#TEXT_OVERFLOW_ELLIPSIZE_END>
pub const LayoutElementBuilders_TEXT_OVERFLOW_ELLIPSIZE_END : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#TEXT_OVERFLOW_TRUNCATE>
pub const LayoutElementBuilders_TEXT_OVERFLOW_TRUNCATE : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#TEXT_OVERFLOW_UNDEFINED>
pub const LayoutElementBuilders_TEXT_OVERFLOW_UNDEFINED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#VERTICAL_ALIGN_BOTTOM>
pub const LayoutElementBuilders_VERTICAL_ALIGN_BOTTOM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#VERTICAL_ALIGN_CENTER>
pub const LayoutElementBuilders_VERTICAL_ALIGN_CENTER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#VERTICAL_ALIGN_TOP>
pub const LayoutElementBuilders_VERTICAL_ALIGN_TOP : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#VERTICAL_ALIGN_UNDEFINED>
pub const LayoutElementBuilders_VERTICAL_ALIGN_UNDEFINED : Int32 = 0

///|
let m_layout_element_builders__layout_element_from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/tiles/LayoutElementBuilders", b"layoutElementFromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$LayoutElement;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/tiles/LayoutElementBuilders$LayoutElement;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/tiles/LayoutElementBuilders#layoutElementFromProto(androidx.wear.protolayout.proto.LayoutElementProto.LayoutElement,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_LayoutElement,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders::layout_element_from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_LayoutElement {
  let args = m_layout_element_builders__layout_element_from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_layout_element().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders__layout_element_from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders__layout_element_from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_LayoutElement::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) => LayoutElementBuilders_LayoutElement::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders::cast(
  obj : T,
) -> LayoutElementBuilders? {
  @JniRuntime.cast(obj.as_jobject())
}
