///|
/// A complete layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout>
/// java: androidx.wear.protolayout.LayoutElementBuilders$Layout
pub struct LayoutElementBuilders_Layout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Layout with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Layout with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_Layout(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_Layout with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$Layout")
}

///|
pub impl Eq for LayoutElementBuilders_Layout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_Layout with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_Layout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_Layout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_Layout with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_Layout with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_Layout with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_Layout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_Layout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_Layout with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_Layout {
  fn as_layout_element_builders_layout(Self) -> LayoutElementBuilders_Layout
}

///|
pub impl IsLayoutElementBuilders_Layout for LayoutElementBuilders_Layout with fn as_layout_element_builders_layout(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_Layout with IsLayoutElementBuilders_Layout::{
  as_layout_element_builders_layout,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_Layout with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_Layout with @JavaLang.IsObject::{as_object}

///|
let m_layout_element_builders_layout__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout", b"fromByteArray", b"([B)Landroidx/wear/protolayout/LayoutElementBuilders$Layout;",
  true,
)

///|
/// Converts from byte array representation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout#fromByteArray(byte[])>
pub fn LayoutElementBuilders_Layout::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> LayoutElementBuilders_Layout? {
  let value = m_layout_element_builders_layout__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_Layout::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_layout__from_layout_element : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout", b"fromLayoutElement",
  b"(Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;)Landroidx/wear/protolayout/LayoutElementBuilders$Layout;",
  true,
)

///|
/// Creates a `Layout` object containing the given layout element.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout#fromLayoutElement(androidx.wear.protolayout.LayoutElementBuilders.LayoutElement)>
pub fn[T : IsLayoutElementBuilders_LayoutElement] LayoutElementBuilders_Layout::from_layout_element(
  layout_element : T,
) -> LayoutElementBuilders_Layout {
  let value = m_layout_element_builders_layout__from_layout_element.invoke_static_obj_obj(
    layout_element.as_layout_element_builders_layout_element().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Layout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Layout::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_layout__from_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout", b"fromProto", b"(Landroidx/wear/protolayout/proto/LayoutElementProto$Layout;)Landroidx/wear/protolayout/LayoutElementBuilders$Layout;",
  true,
)

///|
/// Creates a new wrapper instance from the proto.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout#fromProto(androidx.wear.protolayout.proto.LayoutElementProto.Layout)>
pub fn[T : @AndroidxWearProtolayoutProto.IsLayoutElementProto_Layout] LayoutElementBuilders_Layout::from_proto(
  proto : T,
) -> LayoutElementBuilders_Layout {
  let value = m_layout_element_builders_layout__from_proto.invoke_static_obj_obj(
    proto.as_layout_element_proto_layout().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_Layout::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_Layout::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_layout__root : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout", b"getRoot", b"()Landroidx/wear/protolayout/LayoutElementBuilders$LayoutElement;",
  false,
)

///|
/// Gets the root element in the layout.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout#getRoot()>
pub fn LayoutElementBuilders_Layout::root(
  self : LayoutElementBuilders_Layout,
) -> LayoutElementBuilders_LayoutElement? {
  let value = m_layout_element_builders_layout__root.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(LayoutElementBuilders_LayoutElement::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_layout__to_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout", b"toByteArray", b"()[B",
  false,
)

///|
/// Converts to byte array representation.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout#toByteArray()>
pub fn LayoutElementBuilders_Layout::to_byte_array(
  self : LayoutElementBuilders_Layout,
) -> @JniRuntime.JByteArray {
  let value = m_layout_element_builders_layout__to_byte_array.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_layout__to_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout", b"toProto", b"()Landroidx/wear/protolayout/proto/LayoutElementProto$Layout;",
  false,
)

///|
/// Returns the internal proto instance.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout#toProto()>
pub fn LayoutElementBuilders_Layout::to_proto(
  self : LayoutElementBuilders_Layout,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_Layout {
  let value = m_layout_element_builders_layout__to_proto.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_Layout::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_Layout::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_layout__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$Layout", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.Layout#toString()>
pub fn LayoutElementBuilders_Layout::to_string_(
  self : LayoutElementBuilders_Layout,
) -> String {
  let value = m_layout_element_builders_layout__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_Layout::cast(
  obj : T,
) -> LayoutElementBuilders_Layout? {
  @JniRuntime.cast(obj.as_jobject())
}
