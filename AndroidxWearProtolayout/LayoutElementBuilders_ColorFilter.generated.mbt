///|
/// Filtering parameters used for images.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter>
/// java: androidx.wear.protolayout.LayoutElementBuilders$ColorFilter
pub struct LayoutElementBuilders_ColorFilter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_ColorFilter(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_ColorFilter with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter")
}

///|
pub impl Eq for LayoutElementBuilders_ColorFilter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_ColorFilter with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_ColorFilter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_ColorFilter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_ColorFilter with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_ColorFilter with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_ColorFilter with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_ColorFilter with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_ColorFilter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_ColorFilter with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_ColorFilter {
  fn as_layout_element_builders_color_filter(Self) -> LayoutElementBuilders_ColorFilter
}

///|
pub impl IsLayoutElementBuilders_ColorFilter for LayoutElementBuilders_ColorFilter with fn as_layout_element_builders_color_filter(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_ColorFilter with IsLayoutElementBuilders_ColorFilter::{
  as_layout_element_builders_color_filter,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_ColorFilter with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_ColorFilter with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_color_filter__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object, or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter#getFingerprint()>
pub fn LayoutElementBuilders_ColorFilter::fingerprint(
  self : LayoutElementBuilders_ColorFilter,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_color_filter__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_color_filter__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$ColorFilter;Landroidx/wear/protolayout/expression/Fingerprint;)Landroidx/wear/protolayout/LayoutElementBuilders$ColorFilter;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.ColorFilter,%20androidx.wear.protolayout.expression.Fingerprint)>
pub fn[
  T0 : @AndroidxWearProtolayoutProto.IsLayoutElementProto_ColorFilter,
  T1 : @AndroidxWearProtolayoutExpression.IsFingerprint,
] LayoutElementBuilders_ColorFilter::from_proto(
  proto : T0,
  fingerprint : T1?,
) -> LayoutElementBuilders_ColorFilter {
  let args = m_layout_element_builders_color_filter__from_proto.borrow_args(2)
  let held0 = proto.as_layout_element_proto_color_filter().as_jobject()
  args.set_obj(0, held0)
  let held1 = match fingerprint {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_fingerprint().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_layout_element_builders_color_filter__from_proto.invoke_static_obj(
    args,
  )
  m_layout_element_builders_color_filter__from_proto.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_ColorFilter::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_ColorFilter::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_color_filter__tint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter", b"getTint", b"()Landroidx/wear/protolayout/ColorBuilders$ColorProp;",
  false,
)

///|
/// Gets the tint color to use.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter#getTint()>
pub fn LayoutElementBuilders_ColorFilter::tint(
  self : LayoutElementBuilders_ColorFilter,
) -> ColorBuilders_ColorProp? {
  let value = m_layout_element_builders_color_filter__tint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(ColorBuilders_ColorProp::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_color_filter__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter", b"toProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$ColorFilter;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter#toProto()>
pub fn LayoutElementBuilders_ColorFilter::to_proto(
  self : LayoutElementBuilders_ColorFilter,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_ColorFilter {
  let value = m_layout_element_builders_color_filter__to_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_ColorFilter::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_ColorFilter::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_color_filter__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$ColorFilter", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.ColorFilter#toString()>
pub fn LayoutElementBuilders_ColorFilter::to_string_(
  self : LayoutElementBuilders_ColorFilter,
) -> String {
  let value = m_layout_element_builders_color_filter__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_ColorFilter::cast(
  obj : T,
) -> LayoutElementBuilders_ColorFilter? {
  @JniRuntime.cast(obj.as_jobject())
}
